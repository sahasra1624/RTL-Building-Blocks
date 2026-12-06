module FS_DATA_FLOW(
    input A,
    input B,
    input Bin,
    output D,
    output Bout
    );
    
    assign D=A^B^Bin;
    assign Bout=((~A)&B)|((~(A^B))&Bin); //assign Bout = (~A & B) | (~A & Bin) | (B & Bin);
    
endmodule
