module DSB_tb();
reg rst_n_dsp_tb,clk_dsb_tb;
reg [17:0]A_tb,B_tb,D_tb;
reg [47:0]C_tb,P_expect;
wire [47:0]P_dut;
DSB dut(A_tb,B_tb,C_tb,D_tb,clk_dsb_tb,rst_n_dsp_tb,P_dut);
initial begin
    clk_dsb_tb=0;
    forever 
    #5 clk_dsb_tb=~clk_dsb_tb;
end
initial begin
    //check reset.
    rst_n_dsp_tb=0; P_expect=0;A_tb = 18'h02319;B_tb=18'h02f3a;C_tb=48'h012febcd;D_tb=18'h02fdc;
    @(negedge clk_dsb_tb)
    P_expect=0;
    if(P_dut!=P_expect)begin
       $display("error:P_expect=%h,P_dut=%h ",P_expect,P_dut);
       $stop; 
    end
    // check cycle_1
    rst_n_dsp_tb=1;
    A_tb = 18'h02319;B_tb=18'h02f3a;C_tb=48'h012febcd;D_tb=18'h02fdc;
    @(negedge clk_dsb_tb);
    P_expect=0;
    if(P_dut!=P_expect)begin
       $display("error:P_expect=%h,P_dut=%h ",P_expect,P_dut);
       $stop; 
    end
    //check cycle_2
     A_tb = 18'h02319;B_tb=18'h02f3a;C_tb=48'h012febcd;D_tb=18'h02fdc;
    @(negedge clk_dsb_tb);
    P_expect=0;
    if(P_dut!=P_expect)begin
       $display("error:P_expect=%h,P_dut=%h ",P_expect,P_dut);
       $stop; 
    end
    //check cycle_3
     A_tb = 18'h02319;B_tb=18'h02f3a;C_tb=48'h012febcd;D_tb=18'h02fdc;
    @(negedge clk_dsb_tb);
    P_expect=0;
    if(P_dut!=P_expect)begin
       $display("error:P_expect=%h,P_dut=%h ",P_expect,P_dut);
       $stop; 
    end
    //check cycle_4
    A_tb = 18'h02319;B_tb=18'h02f3a;C_tb=48'h012febcd;D_tb=18'h02fdc; 
    @(negedge clk_dsb_tb);
    P_expect=((A_tb*(D_tb+B_tb))+C_tb);
    if(P_dut!=P_expect)begin
       $display("error:P_expect=%h,P_dut=%h ",P_expect,P_dut);
       $stop; 
    end
    #10;
    $stop; 
end
endmodule
