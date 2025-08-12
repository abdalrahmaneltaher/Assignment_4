module TDM(clk,rst,in0,in1,in2,in3,out);
input clk ,rst;
input [1:0]in0,in1,in2,in3;
output reg [1:0] out;
reg [1:0]q;
always @(posedge clk or posedge rst) begin
    if(rst) begin
        q<=0;
    end 
    else
        q<=q+1;      
end
always @(*) begin
    case (q)
        0:out=in0;
        1:out=in1;
        2:out=in2;
        default:out=in3;  
    endcase
end
endmodule