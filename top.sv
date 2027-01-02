module top #(parameter N = 5)(
    input  logic clk, reset, START, CAR, FS, WATER_OK, P,
    output logic [5:0] STATE_LEDs,
    output logic [6:0] seg,             // seg[6]=CA ... seg[0]=CG (active low)
    output logic [7:0] an,              // active low
    output logic       dp ////////// WHY USE DP ////////
    );
    logic [N-1:0]counter;
    logic [3:0] result;
    logic [2:0] state;
    logic done,  internal_clk;
    logic [2:0]sel; 

    controller #(50000000) fsm (clk, reset, START, CAR, FS, WATER_OK, P, done, state, internal_clk, STATE_LEDs );

    datapath #(5) UUT(internal_clk, reset, state, counter, done); 

    assign result = counter[3:0];
    assign sel = 3'b000;

    seven_segment_decoder D1 (.result(counter[3:0]), .segment(seg));
    assign an = 8'b11111110;
    assign dp = 1'b1;

    // frequency divider
endmodule