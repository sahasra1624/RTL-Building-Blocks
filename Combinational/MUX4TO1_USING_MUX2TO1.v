module MUX4TO1_USING_MUX2TO1(
    input a, b, c, d,
    input s0, s1,
    output y
);

wire w1, w2;

MUX2to1_DATAFLOW M1(
    .a(a),
    .b(b),
    .sel(s0),
    .y(w1)
);

MUX2to1_DATAFLOW M2(
    .a(c),
    .b(d),
    .sel(s0),
    .y(w2)
);

MUX2to1_DATAFLOW M3(
    .a(w1),
    .b(w2),
    .sel(s1),
    .y(y)
);

endmodule
