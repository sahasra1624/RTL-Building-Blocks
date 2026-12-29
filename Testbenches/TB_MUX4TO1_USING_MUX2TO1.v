module TB_MUX4TO1_USING_MUX2TO1;

    reg a, b, c, d;
    reg s0, s1;
    wire y;

    MUX4TO1_USING_MUX2TO1 uut (
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .s0(s0),
        .s1(s1),
        .y(y)
    );

    initial begin
        a = 1; b = 0; c = 1; d = 0;
        s1 = 0; s0 = 0; #10;
        s1 = 0; s0 = 1; #10;
        s1 = 1; s0 = 0; #10;
        s1 = 1; s0 = 1; #10;

        a = 0; b = 1; c = 0; d = 1;
        s1 = 0; s0 = 0; #10;
        s1 = 0; s0 = 1; #10;
        s1 = 1; s0 = 0; #10;
        s1 = 1; s0 = 1; #10;
    end

endmodule
