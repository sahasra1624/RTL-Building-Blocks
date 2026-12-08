module ALL_GATES_GATE_LEVEL (
    input A,
    input B,
    output N, An, O, Na, No, X, Xn
);
    not  (N,  A);
    and  (An, A, B);
    or   (O,  A, B);
    nand (Na, A, B);
    nor  (No, A, B);
    xor  (X,  A, B);
    xnor (Xn, A, B);
endmodule
