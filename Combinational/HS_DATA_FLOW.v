module HS_DATA_FLOW(
    input A,
    input B,
    output D,
    output Br
    );
    assign D = A^B;
    assign Br = (~A)&B;
endmodule
