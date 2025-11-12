`timescale 1ns / 1ps

module regfile(
                input clk, 
                input rst,
                input regwrite,
                input [4:0] rs,            // Read register 1
                input [4:0] rt,            // Read register 2
                input [4:0] rd,            // Write register
                input [31:0] writedata,    // Data to write
                output reg [31:0] A_readdat1,   // Data read from rs
                output reg [31:0] B_readdat2    //Data read from rt
                
               );
               
               reg [31:0] rf [31:0];
               integer i;
               
               initial begin
                    rf[0] = 32'h002300AA;
                    rf[1] = 32'h10654321;
                    rf[2] = 32'h00100022;
                    rf[3] = 32'h8C123456;
                    rf[4] = 32'h8F123456;
                    rf[5] = 32'hAD654321;
                    rf[6] = 32'h60000066;
                    rf[7] = 32'h13012345;
                    rf[8] = 32'hAC654321;
                    rf[9] = 32'h12012345;
                    
                    for(i = 10; i < 32; i = i + 1)
                        rf[i] = 32'b0;
               end
               
               always @(posedge clk or posedge rst) begin
                    if (rst) begin
                        A_readdat1 <= 32'b0;
                        B_readdat2 <= 32'b0;
                    end
                    else begin
                        if(regwrite == 1'b1) begin
                            rf[rd] <= writedata;
                        end
                        else begin
                            if (rs == 5'd0) A_readdat1 <= 32'b0;
                            else A_readdat1 <= rf[rs];
                            
                            if(rt == 5'd0) B_readdat2 <= 32'b0;
                            else B_readdat2 <= rf[rt];
                            
                        end
                    end
               end
                  
endmodule