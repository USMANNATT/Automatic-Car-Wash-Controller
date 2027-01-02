module datapath #(parameter  N = 5)
(
    input logic clk,reset,
    input logic [2:0]select_signal,
    output logic [N-1:0]Counter,
    output logic DONE 

);
    logic [N-1:0]timer, C, C_plus_1, MUX_O;

    
    logic cout,LT;
    mux_8_bus #(N) duration_mux (5'd0, 5'd2, 5'd5, 5'd4, 5'd8, 5'd6, 5'd4, 5'd10, select_signal, timer);

    register #(N) counter_Register(clk, reset, MUX_O, C);

    adder #(N) incrementer(C, N'(1), '0, C_plus_1, cout );
    assign Counter = (select_signal == 3'b000) ? '0 : C_plus_1;
    
    CMP #(N) camparator(C_plus_1, timer, LT); // lT: INPUT TO CONTROLLER 
    assign DONE = ~LT;

    mux_2_bus #(N) reset_mux('0, C_plus_1, LT, MUX_O);


endmodule