module PRIORITY_ENCODER_4TO2_GATELEVEL(
    input d0, d1, d2, d3,
    output y0, y1, v
);

wire nd2, w1;

not (nd2, d2);
and (w1, nd2, d1);

or (y1, d2, d3);
or (y0, d3, w1);
or (v, d0, d1, d2, d3);

endmodule
