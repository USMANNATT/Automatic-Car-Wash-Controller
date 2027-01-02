module datapath #(parameter  N = 5)
(
    input logic clk,reset,
    input logic [2:0]select_signal;
    output logic [N-1:0]Counter,
    output logic CMP 

);
    logic [N-1:0]timer, state_timer;
    mux_8_bus #(N) duration_mux (  5'd0, 5'd2, 5'd5, 5'd4, 5'd8, 5'd6, 5'd4, 5'd10, select_signal, timer);

    ///register #(N) timer_Register(clk, reset, timer, state_timer);

endmodule