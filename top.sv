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

    controller #(50000000) fsm (clk, reset, START, CAR, FS, WATER_OK, P, done, state, internal_clk, STATE_LEDs );

    datapath #(5) UUT(internal_clk, reset, state, counter, done); 

    assign result = counter[3:0];

    decoder DEC (result, SEL_ANODE, seg, an); /// SEL ANODE IS STILL PENDING

    // leds 
    // frequency divider
endmodule