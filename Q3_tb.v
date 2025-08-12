module TDM_tb();
reg clk_tb,rst_tb;
reg [1:0]in0_tb,in1_tb,in2_tb,in3_tb,out_expect,count_tb;
wire [1:0]out_dut;
TDM dut (clk_tb,rst_tb,in0_tb,in1_tb,in2_tb,in3_tb,out_dut);
initial begin
    clk_tb=0;
    forever 
    #5 clk_tb=~clk_tb;
end
initial begin
    //reset
    rst_tb=1;count_tb=0;out_expect=0;in0_tb=0;in1_tb=0;in2_tb=0;in3_tb=0;
    @(negedge clk_tb);
    if(out_dut!=out_expect)begin
        $display("error : out_dut=%h,out_expect=%h",out_dut,out_expect);
        $stop;
    end
    //cases
    rst_tb=0;
    repeat(100)begin
        in0_tb=$random;in1_tb=$random;in2_tb=$random;in3_tb=$random;
        count_tb=count_tb+1;
        case (count_tb)
            0:out_expect=in0_tb;
            1:out_expect=in1_tb; 
            2:out_expect=in2_tb; 
            default:out_expect=in3_tb;  
        endcase
        @(negedge clk_tb)
        if(out_dut!=out_expect)begin
            $display("error : out_dut=%h,out_expect=%h",out_dut,out_expect);
            $stop;
        end        
    end
    $display("testbench is correct");
    $stop;
end
endmodule

