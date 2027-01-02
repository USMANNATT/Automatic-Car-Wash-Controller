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

