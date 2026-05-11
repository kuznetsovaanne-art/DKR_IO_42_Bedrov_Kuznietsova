module ALB (
input [3:0] R,
input [3:0] S,
input CI,
input [1:0] I, // I4 I3
output reg [3:0] Y,
output reg [3:0] Y_norm,
output reg CO,
output reg VO,
output reg NO,
output reg ZO
);

wire [3:0] add_res;
wire add_co;
wire [3:0] sub_res;
wire sub_co;
my_sum my_block(R, S, CI, add_res, add_co, vo2);
wire [3:0] and_res = R ^ S;
wire [3:0] or_res = R | S;
my_sub sub_block(R, S, CI, sub_res, sub_co, vo1);
always @(*) begin
case (I)
2'b00: begin
Y = add_res[3:0];
CO = add_co;
VO = vo2;
end
2'b01: begin
Y = and_res;
CO = 0;
VO = 0;
end
2'b10: begin
Y = or_res;
CO = 0;
VO = 0;
end
2'b11: begin
Y = sub_res[3:0];
CO = sub_co;
VO = vo1;
end
default: begin
Y = 4'b0000;
CO = 0;
VO = 0;
end
endcase

ZO = (Y == 4'b0000);

if ({CO && !VO} || {!CO && VO} || {CO && VO && Y[3]}) begin
Y_norm = {CO, Y[3:1]};
end

else if (Y[2] == 0) begin
Y_norm = {Y[3], Y[1:0], 1'b0};
    if (Y[2] == 0)
    Y_norm = {Y[3], Y[1:0], 1'b0};
end

else
Y_norm = Y;

NO = Y_norm[3];
end
endmodule

