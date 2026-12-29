module MUX4TO1_GATELEVEL(
    input a, b, c, d,
    input s0, s1,
    output y
);

wire ns0, ns1;
wire w1, w2, w3, w4;

not (ns0, s0);
not (ns1, s1);

and (w1, a, ns1, ns0);
and (w2, b, ns1, s0);
and (w3, c, s1, ns0);
and (w4, d, s1, s0);

or (y, w1, w2, w3, w4);

endmodule
