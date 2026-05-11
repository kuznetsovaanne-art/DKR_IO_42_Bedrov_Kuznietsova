module my_sub (Ain, Bin, Ci, Sout, Co, vo);
input Ain, Bin, Ci;
output Sout, Co, vo;

wire [3:0] Ain, Bin, Sout, C, out;
wire Ci, Co, vo;
wire [3:0] Adk;
wire [3:0] Bdk;
wire [3:0] B_inv;

assign Adk = Ain[3] ? (~{1'b0, Ain[2:0]} + 1'b1) : {1'b0, Ain[2:0]};
assign Bdk = Bin[3] ? (~{1'b0, Bin[2:0]} + 1'b1) : {1'b0, Bin[2:0]};
assign B_inv = ~Bdk; 

bitsum sum1(Adk[0], B_inv[0], out[0], Ci, C[0]);
bitsum sum2(Adk[1], B_inv[1], out[1], C[0], C[1]);
bitsum sum3(Adk[2], B_inv[2], out[2], C[1], C[2]);
bitsum sum4(Adk[3], B_inv[3], out[3], C[2], C[3]);

assign Co = C[3];
assign vo = C[2];

assign Sout = {{out[3] && !C[3] && C[2]} || {!out[3] && C[3] && !C[2]}} ? {{C[3]} ? {~{out[3:0] - 1'b1}} : {out[3:0]}} : {{out[3]} ? {out[3], ~{out[2:0] - 1'b1}} : {out[3:0]}};

endmodule

module bitsum (A, B, S, Cin, Cout);
input A, B, Cin;
output S, Cout;

wire A, B, S, Res;
wire c1, c2, Cin, Cout;

xor(Res, A, B);
and(c1, A, B);
xor(S, Cin, Res);
and(c2, Cin, Res);
or(Cout, c1, c2);

endmodule
