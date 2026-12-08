module TB_ALL_GATES_GATE_LEVEL;
    reg A, B;
    wire N, An, O, Na, No, X, Xn;

    ALL_GATES_GATE_LEVEL uut (
        .A(A),
        .B(B),
        .N(N),
        .An(An),
        .O(O),
        .Na(Na),
        .No(No),
        .X(X),
        .Xn(Xn)
    );

    initial begin
        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;
    end
endmodule
