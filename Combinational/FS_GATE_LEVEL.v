module FS_GATE_LEVEL(
    input A,
    input B,
    input Bin,
    output D,
    output Bout
    );
    wire A_bar, W1, W2, W3, W4;
    xor (D,A, B, Bin);
    not (A_bar, A);
    and (W1, A_bar, B);
    xor (W2, A, B);
    not (W3, W2);
    and (W4, W3, Bin);
    or (Bout, W1, W4);
    // xor (D, A, B, Bin);
    //not (A_bar, A);
    //and (w1, A_bar, B);
    //and (w2, A_bar, Bin);
    //and (w3, B, Bin);
    //or  (Bout, w1, w2, w3);
        
endmodule
