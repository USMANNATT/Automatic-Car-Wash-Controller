module 3_to_8_decoder
(
    input  logic [2:0] select,
    output logic [7:0] anode
);

    assign anode[0] =  select[2] |  select[1] |  select[0];
    assign anode[1] =  select[2] |  select[1] | ~select[0];
    assign anode[2] =  select[2] | ~select[1] |  select[0];
    assign anode[3] =  select[2] | ~select[1] | ~select[0];

    assign anode[4] = ~select[2] |  select[1] |  select[0];
    assign anode[5] = ~select[2] |  select[1] | ~select[0];
    assign anode[6] = ~select[2] | ~select[1] |  select[0];
    assign anode[7] = ~select[2] | ~select[1] | ~select[0];

endmodule
