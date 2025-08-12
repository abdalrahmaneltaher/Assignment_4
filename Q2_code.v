module dff(q_ff,d_ff,clk_ff,rst_n_ff);
parameter size=18;
input [size-1:0]d_ff;
input clk_ff,rst_n_ff;
output reg [size-1:0]q_ff;
always @(posedge clk_ff) begin
    if(~rst_n_ff)
        q_ff<=0;
    else 
        q_ff<=d_ff;    
end
endmodule
module DSB(A,B,C,D,clk_dsb,rst_n_dsp,P);
parameter OPERATION="ADD";
input rst_n_dsp,clk_dsb;
input [17:0]A,B,D;
input[47:0]C;
output [47:0] P;
wire [17:0] add_sub_d,add_sub_q,A1_reg,B_reg,D_reg,A2_reg;
wire [47:0]P_reg,C1_reg,multiplier_out_d,multiplier_out_q ,C2_reg,C3_reg;
// part_1 
dff  ff1(.clk_ff(clk_dsb),.rst_n_ff(rst_n_dsp),.d_ff(D),.q_ff(D_reg));
dff  ff2(.clk_ff(clk_dsb),.rst_n_ff(rst_n_dsp),.d_ff(B),.q_ff(B_reg));
dff  ff3(.clk_ff(clk_dsb),.rst_n_ff(rst_n_dsp),.d_ff(A),.q_ff(A1_reg));
dff  #(48)ff4(.clk_ff(clk_dsb),.rst_n_ff(rst_n_dsp),.d_ff(C),.q_ff(C1_reg));
assign add_sub_d = (OPERATION=="ADD")? (D_reg +B_reg):(D_reg-B_reg);
//part_2
dff  ff5(.clk_ff(clk_dsb),.rst_n_ff(rst_n_dsp),.d_ff(add_sub_d),.q_ff(add_sub_q));
dff  ff6(.clk_ff(clk_dsb),.rst_n_ff(rst_n_dsp),.d_ff(A1_reg),.q_ff(A2_reg));
dff  #(48)ff7(.clk_ff(clk_dsb),.rst_n_ff(rst_n_dsp),.d_ff(C1_reg),.q_ff(C2_reg));
assign multiplier_out_d = add_sub_q*A2_reg;
//part_3
dff #(48) ff8(.clk_ff(clk_dsb),.rst_n_ff(rst_n_dsp),.d_ff(multiplier_out_d),.q_ff(multiplier_out_q));
dff  #(48)ff9(.clk_ff(clk_dsb),.rst_n_ff(rst_n_dsp),.d_ff(C2_reg),.q_ff(C3_reg));
assign P_reg =(OPERATION=="ADD")? (multiplier_out_q+C3_reg):(multiplier_out_q-C3_reg);
//part_4
dff #(48) ff10(.clk_ff(clk_dsb),.rst_n_ff(rst_n_dsp),.d_ff(P_reg),.q_ff(P));
endmodule
