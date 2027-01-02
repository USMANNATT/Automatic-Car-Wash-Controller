module mux_2to1
(
    input logic I0,
    input logic I1,
    input logic S,
    output logic Y
    
);
    always_comb begin 
        
        if (S)
            Y = I1;
        else
            Y = I0;
    end  
endmodule
// mux 2 by 1 (5 bit)
module mux_2_bus #(parameter  N = 5)
(
    input logic [N-1:0]I0,
    input logic [N-1:0]I1,
    input logic select_signal,
    output logic [N-1:0]Y
);

    generate
        for (genvar k = 0; k < N; k = k + 1) begin
            mux_2to1 MUX
            (
                I0[k],
                I1[k],
                select_signal,
                Y[k]
            );
        end
    endgenerate
endmodule

module mux_8to1
(
    input logic I0,
    input logic I1,
    input logic I2,
    input logic I3,
    input logic I4,
    input logic I5,
    input logic I6,
    input logic I7,
    input logic [2:0]S,
    output logic Y
    
);
    always_comb begin 
        
        case (S)
            3'b000: Y = I0;
            3'b001: Y = I1;
            3'b010: Y = I2;
            3'b011: Y = I3;
            3'b100: Y = I4;
            3'b101: Y = I5;
            3'b110: Y = I6;
            3'b111: Y = I7;
        endcase
    end  
endmodule

module mux_8_bus #(parameter  N = 5)
(
    input logic [N-1:0]I0,
    input logic [N-1:0]I1,
    input logic [N-1:0]I2,
    input logic [N-1:0]I3,
    input logic [N-1:0]I4,
    input logic [N-1:0]I5,
    input logic [N-1:0]I6,
    input logic [N-1:0]I7,
    input logic [2:0]select_signal,
    output logic [N-1:0]Y
);

    generate
        for (genvar k = 0; k < N; k = k + 1) begin
            mux_8to1 MUX
            (
                I0[k],
                I1[k],
                I2[k],
                I3[k],
                I4[k],
                I5[k],
                I6[k],
                I7[k],
                select_signal,
                Y[k]
            );
        end
    endgenerate
endmodule

// CMP
module CMP #(parameter N = 5)(
    input logic [N - 1 : 0]A,
    input logic [N - 1 : 0]B,
    output logic LT
);
    
    always_comb begin
        if(A < B)
            LT = 1'b1;
        else
            LT = 1'b0;
    end
endmodule

module adder #(parameter N = 5)
(
    input logic [N - 1 : 0]A,
    input logic [N - 1 : 0]B,
    input logic Cin,
    output logic [N - 1 : 0]Sum,
    output logic Cout
);
    always_comb begin
        {Cout, Sum} = {1'b0, A} + {1'b0 ,B} + Cin;
    end
endmodule

module register #(parameter N = 5)
(
    input logic clk,
    input logic reset,
    input logic [N - 1 : 0]D,
    output logic [N - 1 : 0]Q
);
    always_ff @( posedge clk or posedge reset ) begin 
        if (reset)  
            Q <= 5'b00000;
        else
            Q <= D;
    end
endmodule