module controller #(parameter integer DIVISOR = 50000000)
(
    input  logic       clk, reset,
    input  logic       start, car, FS, water_ok, P,
    input  logic       done,          // DONE from datapath
    output logic [2:0] state,         // to datapath select_signal
    output logic       internal_clk,  // datapath must use this clock
    output logic [5:0] light          // [5] = wax, [4:0] = L4..L0
);

logic slow_clk;

frequency_divider #(.DIVISOR(DIVISOR)) FD (
    .clk(clk),
    .reset(reset),
    .slow_clk(slow_clk)
);

`ifdef SIM
  assign internal_clk = clk;
`else
  assign internal_clk = slow_clk;
`endif

// Encoding MUST match the duration MUX input order
typedef enum logic [2:0]
{
    S_IDLE  = 3'd0,
    S_WAIT  = 3'd1,
    S_WATER = 3'd2,
    S_SOAP  = 3'd3,
    S_BRUSH = 3'd4,
    S_RINSE = 3'd5,
    S_WAX   = 3'd6,
    S_DRY   = 3'd7
} state_t;

state_t current_state, next_state, previous_state;

logic [1:0] passes;
logic       premium;     // P, frozen once the wash starts
logic       dry_again;   // 1 during the second premium dry

assign state = current_state;

// 1. STATE REGISTER
always_ff @(posedge internal_clk or posedge reset) begin
    if (reset) begin
        current_state  <= S_IDLE;
        previous_state <= S_IDLE;
        passes         <= 2'd0;
        premium        <= 1'b0;
        dry_again      <= 1'b0;
    end
    else begin
        current_state <= next_state;

        if (current_state != S_WAIT)
            previous_state <= current_state;

        if (current_state == S_IDLE) begin
            passes    <= 2'd0;
            premium   <= P;
            dry_again <= 1'b0;
        end
        else if (current_state == S_RINSE && done)
            passes <= passes + 2'd1;
        else if (current_state == S_DRY && done)
            dry_again <= 1'b1;
    end
end

// 2. NEXT STATE LOGIC + 3. OUTPUT LOGIC
always_comb begin
    next_state = current_state;   // defaults prevent latches
    light      = 6'b000000;

    case (current_state)
        S_IDLE: begin
            if (start && car && !FS && water_ok)
                next_state = S_WATER;
        end

        S_WATER: begin
            light = 6'b000001;
            if (done) next_state = S_WAIT;
        end

        S_SOAP: begin
            light = 6'b000010;
            if (done) next_state = S_WAIT;
        end

        S_BRUSH: begin
            light = 6'b000100;
            if (done) next_state = S_WAIT;
        end

        S_RINSE: begin
            light = 6'b001000;
            if (done) next_state = S_WAIT;
        end

        S_WAX: begin
            light = 6'b100000;
            if (done) next_state = S_WAIT;
        end

        S_DRY: begin
            light = 6'b010000;
            if (done) begin
                if (premium && !dry_again)
                    next_state = S_DRY;    // second 10 s
                else
                    next_state = S_IDLE;
            end
        end

        S_WAIT: begin
            light = 6'b011111;             // 6'b111111 to include wax LED
            if (done) begin
                case (previous_state)
                    S_WATER: next_state = S_SOAP;
                    S_SOAP:  next_state = S_BRUSH;
                    S_BRUSH: next_state = S_RINSE;
                    S_RINSE: begin
                        if (!premium)            next_state = S_DRY;
                        else if (passes < 2'd2)  next_state = S_SOAP;
                        else                     next_state = S_WAX;
                    end
                    S_WAX:   next_state = S_DRY;
                    default: next_state = S_IDLE;
                endcase
            end
        end

        default: next_state = S_IDLE;
    endcase
end
endmodule