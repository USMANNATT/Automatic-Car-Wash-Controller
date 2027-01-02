module frequency_divider #(
    parameter integer DIVISOR = 50000000
)(
    input  logic clk,
    input  logic reset,
    output logic slow_clk
);

    logic [31:0] count;

    
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            count    <= 0;
            slow_clk <= 0;
        end
        else begin
            if (count == DIVISOR - 1) begin
                count    <= 0;
                slow_clk <= ~slow_clk;
            end
            else begin
                count <= count + 1;
            end
        end
    end

endmodule