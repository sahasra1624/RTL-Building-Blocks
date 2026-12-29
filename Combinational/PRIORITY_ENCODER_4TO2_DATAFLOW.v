module PRIORITY_ENCODER_4TO2_DATAFLOW(
    input d0, d1, d2, d3,
    output y0, y1, v
);

assign y1 = d2 | d3;
assign y0 = d3 | (~d2 & d1);
assign v  = d0 | d1 | d2 | d3;

endmodule
