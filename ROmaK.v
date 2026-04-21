// Karl Deejay Q. Omandac S13
/*
    Model Type: Dataflow
    Boolean Function: F(W, X, Y, Z) = ∑m(0, 1, 3, 4, 5, 8, 9, 11, 12, 13)
                                    = Y' + X'Z
*/
module dataflow(F, W, X, Y, Z);
    input W, X, Y, Z;
    output F;

    assign F = ~Y | ~X&Z;
endmodule