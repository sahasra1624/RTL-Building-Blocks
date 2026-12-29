module ENCODER_4TO2_BEHAVIOURAL(
    input d0, d1, d2, d3,
    output reg y0, y1
);

always @(*)
begin
    case({d3, d2, d1, d0})
        4'b0001: {y1, y0} = 2'b00;
        4'b0010: {y1, y0} = 2'b01;
        4'b0100: {y1, y0} = 2'b10;
        4'b1000: {y1, y0} = 2'b11;
        default: {y1, y0} = 2'b00;
    endcase
end

endmodule
