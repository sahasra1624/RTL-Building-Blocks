module TB_FA_GATE_LEVEL;
    reg A, B, C;
    wire S, Cout;

    FA_GATE_LEVEL uut (
        .A(A),
        .B(B),
        .C(C),
        .S(S),
        .Cout(Cout)
    );

    initial begin
        A = 0; B = 0; C = 0; #10;
        A = 0; B = 0; C = 1; #10;
        A = 0; B = 1; C = 0; #10;
        A = 0; B = 1; C = 1; #10;
        A = 1; B = 0; C = 0; #10;
        A = 1; B = 0; C = 1; #10;
        A = 1; B = 1; C = 0; #10;
        A = 1; B = 1; C = 1; #10;
    end
endmodule
