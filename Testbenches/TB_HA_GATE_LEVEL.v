module TB_HA_GATE_LEVEL;
    reg A, B;
    wire S, C;

    HA_GATE_LEVEL uut (
        .A(A),
        .B(B),
        .S(S),
        .C(C)
    );

    initial begin

        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;

    end
endmodule
