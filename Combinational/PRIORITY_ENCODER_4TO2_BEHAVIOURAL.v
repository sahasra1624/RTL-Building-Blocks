module PRIORITY_ENCODER_4TO2_BEHAVIOURAL(
    input d0, d1, d2, d3,
    output reg y0, y1, v
);

always @(*)
begin
    v = 1'b1;
    if (d3)
        {y1, y0} = 2'b11;
    else if (d2)
        {y1, y0} = 2'b10;
    else if (d1)
        {y1, y0} = 2'b01;
    else if (d0)
        {y1, y0} = 2'b00;
    else begin
        {y1, y0} = 2'b00;
        v = 1'b0;
    end
end

endmodule
