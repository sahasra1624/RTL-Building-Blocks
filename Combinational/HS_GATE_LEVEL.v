module HS_GATE_LEVEL(
    input A,
    input B,
    output D,
    output Br
    );
    wire A_bar;
    xor(D,A,B);
    not(A_bar,A);
    and (Br,A_bar,B);
endmodule
