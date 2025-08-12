
module ALSN(A,B,opcode,cin,serial_in,direction,red_op_A,red_op_B,baypass_A,baypass_B,clk,rst,out,leds);
parameter INPUT_PRIORITY = "A" ,FULL_ADDER="ON";
input [2:0]A,B ,opcode;
input cin,serial_in,direction,red_op_A,red_op_B,baypass_A,baypass_B,clk,rst;
output reg [5:0]out;
output reg [15:0]leds;
reg [2:0]A_reg,B_reg,opcode_reg;
reg cin_reg,serial_in_reg,direction_reg,red_op_A_reg,red_op_B_reg,baypass_A_reg,baypass_B_reg;
always @(posedge clk or posedge rst) begin
    if(rst) begin
        cin_reg<=0;serial_in_reg<=0;direction_reg<=0;red_op_A_reg<=0;red_op_B_reg<=0;
        baypass_A_reg<=0;baypass_B_reg<=0;A_reg<=0;B_reg<=0;opcode_reg=0;
    end
    else begin
        cin_reg<=cin;serial_in_reg<=serial_in;direction_reg<=direction;red_op_A_reg<=red_op_A;
        red_op_B_reg<=red_op_B;baypass_A_reg<=baypass_A;baypass_B_reg<=baypass_B;
        A_reg<=A;B_reg<=B;opcode_reg<=opcode;
    end
end
always @(posedge clk or posedge rst) begin
    if(rst) begin
        out<=0;
        leds<=0;
    end 
    else begin
        // baypass
        if(baypass_A_reg  && baypass_B_reg)begin
            if(INPUT_PRIORITY == "A")
                out<=A;
            else 
                out<=B;    
        end
        else if(baypass_A_reg)
            out<=A_reg;
        else if(baypass_B_reg)
            out<=B_reg;
        // invalid and valid.   
        else begin
            //invalid.
            if((opcode_reg==3'b110 || opcode_reg == 3'b111 ) || ((red_op_A_reg || red_op_B_reg) && !(opcode_reg==3'b000 || opcode_reg ==3'b001) )) begin
                  leds<=~leds;  
                if(baypass_A_reg  && baypass_B_reg)begin
                    if(INPUT_PRIORITY == "A")
                        out<=A;
                    else 
                        out<=B;    
                end
                else if(baypass_A_reg)
                    out<=A_reg;
                else if(baypass_B_reg)
                    out<=B_reg;
                else 
                    out<=0;
            end
            //valid and    
            else begin 
                if(opcode_reg == 3'b000 ) begin
                    if(INPUT_PRIORITY == "A") begin
                        if(red_op_A_reg)
                            out<=(&A_reg);
                        else 
                            out<=A_reg & B_reg;      
                    end 
                    else begin
                        if(red_op_B_reg)
                            out<=(&B_reg);
                        else  
                            out<=A_reg &B_reg;    
                    end      
                end
                //valid xor
                else if (opcode_reg ==3'b001) begin
                    if(INPUT_PRIORITY == "A") begin
                        if(red_op_A_reg)
                            out<=(^A_reg);
                        else 
                            out<=A_reg ^ B_reg;      
                    end 
                    else begin
                        if(red_op_B_reg)
                            out<=(^B_reg);
                        else  
                            out<=A_reg ^B_reg;    
                    end      
                end
                //valid addition
                else if (opcode_reg==3'b010) begin
                    if(FULL_ADDER =="ON")
                        out<= A_reg +B_reg+cin_reg;
                    else 
                        out<=A_reg+B_reg;     
                end
                //valid multiper
                else if(opcode_reg == 3'b011) begin
                    out<= A_reg*B_reg;
                end
                // valid shift
                else if(opcode_reg==3'b100 )begin
                    if(direction_reg)
                        out <={out[4:0],serial_in_reg};
                    else
                        out<=  {serial_in_reg,out[5:1]};
                end
                //valid rotate.
                else begin
                    if(direction_reg)
                        out<={out[4:0],out[5]};
                    else 
                        out<={out[0],out[5:1]};
                end 
            end    
        end
    end    
end
endmodule
