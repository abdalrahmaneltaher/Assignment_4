module ALSN_tb();
parameter INPUT_PRIORITY_tb = "A" ,FULL_ADDER_tb="ON";
reg cin_tb,serial_in_tb,direction_tb,red_op_A_tb,red_op_B_tb,baypass_A_tb,baypass_B_tb,clk_tb,rst_tb;
reg [2:0]A_tb,B_tb,opcode_tb;
reg [5:0] out_expect;
reg [15:0]leds_expect; 
wire [5:0]out_dut;
wire [15:0]leds_dut;
ALSN dut(A_tb,B_tb,opcode_tb,cin_tb,serial_in_tb,direction_tb,red_op_A_tb,red_op_B_tb,baypass_A_tb,baypass_B_tb,clk_tb,rst_tb,out_dut,leds_dut);
initial begin
    clk_tb=0;
    forever 
    #1 clk_tb=~clk_tb;  
end
initial begin
    rst_tb =1;
    out_expect=0;
    leds_expect=0;
    cin_tb=0;serial_in_tb=0;direction_tb=0;red_op_A_tb=0;red_op_B_tb=0;baypass_A_tb=0;baypass_B_tb=0;A_tb=0;B_tb=0;opcode_tb=0;
    // Verify Asynchronous rst Functionality.
    repeat(20) begin
    @(negedge clk_tb);
    if(out_dut!=out_expect || leds_dut!=leds_expect)begin
        $display("Error : out_dut =%h ,leds_dut =%h,out_expect=%h,leds_expect=%h ",out_dut,leds_dut,out_expect,leds_expect);
        $stop;
    end
    end
    // Verify Bypass Functionality.
    rst_tb=0;baypass_A_tb=1;baypass_B_tb=1;
    repeat (20)begin
        A_tb=$random;B_tb=$random;opcode_tb=$urandom_range(0,5);
        @(negedge clk_tb);
        @(negedge clk_tb);
        if(INPUT_PRIORITY_tb == "A")
            out_expect = A_tb;
        else
            out_expect=B_tb;
        if(out_dut!=out_expect )begin
            $display("Error : out_dut =%h ,leds_dut =%h,out_expect=%h,leds_expect=%h ",out_dut,leds_dut,out_expect,leds_expect);
            $stop;
            end
        end
    //check invalid cases.
    
    red_op_A_tb=1;red_op_B_tb=1;
    repeat(20)begin
        opcode_tb=$urandom_range(6,7);A_tb=$random;B_tb=$random;baypass_A_tb=$random;baypass_B_tb=$random;
        @(negedge clk_tb);
        @(negedge clk_tb); 
        leds_expect=~leds_expect;
        if(baypass_A_tb  && baypass_B_tb)begin
            if(INPUT_PRIORITY_tb == "A")
                out_expect=A_tb;
            else 
                out_expect=B_tb;    
        end
        else if(baypass_A_tb)
            out_expect=A_tb;
        else if(baypass_B_tb)
            out_expect=B_tb;
        else 
            out_expect=0; 
    end
    //Verify opcode 0 Functionality.
    baypass_A_tb=0;baypass_B_tb=0;opcode_tb=3'b000;
    repeat(20) begin
        A_tb=$random;B_tb=$random;red_op_A_tb=$random;red_op_B_tb=$random;
        @(negedge clk_tb);
        @(negedge clk_tb);
        if(red_op_A_tb)
            out_expect= & A_tb; 
        else 
            out_expect=A_tb & B_tb;
    if(out_dut!=out_expect )begin
        $display("Error : out_dut =%h ,leds_dut =%h,out_expect=%h,leds_expect=%h ",out_dut,leds_dut,out_expect,leds_expect);
        $stop;
    end       
    end
    //Verify opcode 1 Functionality.
    opcode_tb=3'b001;
    repeat(20) begin
    A_tb=$random;B_tb=$random;red_op_A_tb=$random;red_op_B_tb=$random;
    @(negedge clk_tb);
    @(negedge clk_tb);
        if(red_op_A_tb)
            out_expect= ^ A_tb;  
        else 
            out_expect=A_tb ^ B_tb;   
    if(out_dut!=out_expect)begin
        $display("Error : out_dut =%h ,leds_dut =%h,out_expect=%h,leds_expect=%h ",out_dut,leds_dut,out_expect,leds_expect);
        $stop;
    end 
    end
    //Verify opcode 2 Functionality.
    opcode_tb=3'b010;red_op_A_tb=0;red_op_B_tb=0;
    repeat(20)begin
        A_tb=$random;B_tb=$random;cin_tb=$random;
        @(negedge clk_tb);
        @(negedge clk_tb);
        if(FULL_ADDER_tb =="ON")
           out_expect= A_tb +B_tb+cin_tb;
        else 
           out_expect=A_tb+B_tb; 
        if(out_dut!=out_expect )begin
        $display("Error : out_dut =%h ,leds_dut =%h,out_expect=%h,leds_expect=%h ",out_dut,leds_dut,out_expect,leds_expect);
        $stop;
    end        
    end
    //Verify opcode 3 Functionality.
    opcode_tb=3'b011;
    repeat(20)begin
        A_tb=$random;B_tb=$random;
        @(negedge clk_tb);
        @(negedge clk_tb);
        out_expect=A_tb*B_tb;
        if(out_dut!=out_expect )begin
        $display("Error : out_dut =%h ,leds_dut =%h,out_expect=%h,leds_expect=%h ",out_dut,leds_dut,out_expect,leds_expect);
        $stop;            
        end
    end
    // Verify opcode 4 Functionality.
    opcode_tb=3'b100;
    repeat(20) begin
    A_tb=$random;B_tb=$random;direction_tb=$random;serial_in_tb=$random;
        @(negedge clk_tb);
        @(negedge clk_tb);
        if(direction_tb)
           out_expect={out_expect[4:0],serial_in_tb};
        else
           out_expect={serial_in_tb,out_expect[5:1]};
    end    
    //Verify opcode 5 Functionality.
    opcode_tb = 3'b101;
    repeat(20) begin
    A_tb=$random;B_tb=$random;direction_tb=$random;serial_in_tb=$random;
        @(negedge clk_tb);
        @(negedge clk_tb);
        if(direction_tb)
            out_expect={out_expect[4:0],out_expect[5]};
        else 
            out_expect={out_expect[0],out_expect[5:1]};
    end 
    $display("testbench is correct");  
    $stop;
end
endmodule
