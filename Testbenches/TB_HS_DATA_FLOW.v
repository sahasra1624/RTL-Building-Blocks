module TB_HS_DATA_FLOW;
reg A,B;
wire D,Br;

HS_DATA_FLOW uut(
.A(A),
.B(B),
.D(D),
.Br(Br)
);

initial begin 
       A = 0; B = 0; #10;
       A = 0; B = 1; #10;
       A = 1; B = 0; #10;
       A = 1; B = 1; #10; 
end
       
endmodule
