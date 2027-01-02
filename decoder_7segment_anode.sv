 module seven_segment_decoder
(
    input  logic [3:0] result,
    output logic [6:0] segment
);

    // CA
    assign segment[6] =
        (~result[3] & ~result[2] & ~result[1] &  result[0]) |
        (~result[3] &  result[2] & ~result[1] & ~result[0]) |
        ( result[3] & ~result[2] &  result[1] &  result[0]) |
        ( result[3] &  result[2] & ~result[1] &  result[0]);

    // CB
    assign segment[5] =
        (~result[3] &  result[2] & ~result[1] &  result[0]) |
        (~result[3] &  result[2] &  result[1] & ~result[0]) |
        ( result[3] & ~result[2] &  result[1] &  result[0]) |
        ( result[3] &  result[2] & ~result[1] & ~result[0]) |
        ( result[3] &  result[2] &  result[1] & ~result[0]) |
        ( result[3] &  result[2] &  result[1] &  result[0]);

    // CC
    assign segment[4] =
        (~result[3] & ~result[2] &  result[1] & ~result[0]) |
        ( result[3] &  result[2] & ~result[1] & ~result[0]) |
        ( result[3] &  result[2] &  result[1] & ~result[0]) |
        ( result[3] &  result[2] &  result[1] &  result[0]);

    // CD
    assign segment[3] =
        (~result[3] & ~result[2] & ~result[1] &  result[0]) |
        (~result[3] &  result[2] & ~result[1] & ~result[0]) |
        (~result[3] &  result[2] &  result[1] &  result[0]) |
        ( result[3] & ~result[2] &  result[1] & ~result[0]) |
        ( result[3] &  result[2] &  result[1] &  result[0]);

    // CE
    assign segment[2] =
        (~result[3] & ~result[2] & ~result[1] &  result[0]) |
        (~result[3] & ~result[2] &  result[1] &  result[0]) |
        (~result[3] &  result[2] & ~result[1] & ~result[0]) |
        (~result[3] &  result[2] & ~result[1] &  result[0]) |
        (~result[3] &  result[2] &  result[1] &  result[0]) |
        ( result[3] & ~result[2] & ~result[1] &  result[0]);

    // CF
    assign segment[1] =
        (~result[3] & ~result[2] & ~result[1] &  result[0]) |
        (~result[3] & ~result[2] &  result[1] & ~result[0]) |
        (~result[3] & ~result[2] &  result[1] &  result[0]) |
        (~result[3] &  result[2] &  result[1] &  result[0]) |
        ( result[3] &  result[2] & ~result[1] &  result[0]);

    // CG
    assign segment[0] =
        (~result[3] & ~result[2] & ~result[1] & ~result[0]) |
        (~result[3] & ~result[2] & ~result[1] &  result[0]) |
        (~result[3] &  result[2] &  result[1] &  result[0]) |
        ( result[3] &  result[2] & ~result[1] & ~result[0]);

endmodule


module anode_decoder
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


module decoder
(
    input  logic [3:0] result,
    input  logic [2:0] sel,
    output logic [6:0] seg,
    output logic [7:0] an
);

    seven_segment_decoder D1 (
        .result(result),
        .segment(seg)
    );

    anode_decoder D2 (
        .select(sel),
        .anode(an)
    );

endmodule