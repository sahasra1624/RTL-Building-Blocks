
module FA_DATA_FLOW(
    input a, b, c,
    output s, cout
);
    assign s    = a ^ b ^ c;
    assign cout = (a & b) | (b & c) | (a & c);
endmodule
