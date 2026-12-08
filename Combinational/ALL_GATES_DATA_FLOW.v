module ALL_GATES_DATA_FLOW (
    input A,
    input B,
    output N, An, O, Na, No, X, Xn
);
    assign N  = ~A;
    assign An = A & B;
    assign O  = A | B;
    assign Na = ~(A & B);
    assign No = ~(A | B);
    assign X  = A ^ B;
    assign Xn = ~(A ^ B);
endmodule
