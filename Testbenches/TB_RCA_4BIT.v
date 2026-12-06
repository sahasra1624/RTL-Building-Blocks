module TB_RCA_4BIT;
reg [3:0] A;
reg [3:0] B;
reg C0;
wire Cout;
wire [3:0] S;

RCA_4BIT uut(
        .A(A),
        .B(B),
        .C0(C0),
        .S(S),
        .Cout(Cout)
    );
    
    initial begin 
            A = 4'd0;  B = 4'd0;  C0 = 0; #10; // 0 + 0 + 0 = 0 (Cout=0, S=0); A = 4'b0000; B = 4'b0000; Cin = 0; #10;
            A = 4'd3;  B = 4'd5;  C0 = 0; #10; // 3 + 5 + 0 = 8 (Cout=0, S=8);A = 4'b0011; B = 4'b0101; Cin = 0; #10;
            A = 4'd7;  B = 4'd6;  C0 = 1; #10; // 7 + 6 + 1 = 14 (Cout=0, S=14);A = 4'b0111; B = 4'b0110; Cin = 1; #10;
            A = 4'd10; B = 4'd6;  C0 = 0; #10; // 10 + 6 + 0 = 16 (Cout=1, S=0);A = 4'b1010; B = 4'b0110; Cin = 0; #10;
            A = 4'd15; B = 4'd15; C0 = 1; #10; // 15 + 15 + 1 = 31 (Cout=1, S=15);A = 4'b1111; B = 4'b1111; Cin = 1; #10;
    end 
endmodule
