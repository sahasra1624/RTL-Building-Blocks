module TB_PRIORITY_ENCODER_4TO2;

    reg d0, d1, d2, d3;
    wire y0, y1, v;

    PRIORITY_ENCODER_4TO2_DATAFLOW uut (
        .d0(d0),
        .d1(d1),
        .d2(d2),
        .d3(d3),
        .y0(y0),
        .y1(y1),
        .v(v)
    );

    initial begin
        d3 = 0; d2 = 0; d1 = 0; d0 = 0; #10;
        d3 = 0; d2 = 0; d1 = 0; d0 = 1; #10;
        d3 = 0; d2 = 0; d1 = 1; d0 = 1; #10;
        d3 = 0; d2 = 1; d1 = 0; d0 = 1; #10;
        d3 = 1; d2 = 0; d1 = 1; d0 = 0; #10;
    end

endmodule
