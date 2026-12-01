`timescale 1ns/1ps

module tb;
        reg rst;
        reg clk;
        reg gnd_floor;
        reg first_floor;
        reg second_floor;
        reg third_floor;
        reg door_close;
        reg [3:0] up_call;
        reg [3:0] down_call;
        wire [1:0] floor;  

        floor_elevator dut(
                .rst(rst),
                .clk(clk),
                .gnd_floor(gnd_floor),
                .first_floor(first_floor),
                .second_floor(second_floor),
                .third_floor(third_floor),
                .door_close(door_close),
                .floor(floor),
                .up_call(up_call),
                .down_call(down_call)
                );
        
        initial begin
            clk = 1'b0;
            forever #5 clk = ~clk;
        end

        initial begin
                    gnd_floor = 1'b0;
                    first_floor = 1'b0;
                    second_floor = 1'b0;
                    third_floor = 1'b0;
                    door_close = 1'b0;
                    up_call = 4'd0;
                    down_call = 4'd0;
                    
                    rst = 1'b1;
                    repeat(2) @(negedge clk);
                    rst = 1'b0;

                    @(negedge clk); 
                        up_call[3]   = 1'b1; 
                        third_floor = 1'b1;
                        door_close = 1'b1;
                    wait(floor == dut.T)
                    @(negedge clk); 
                        up_call[3]   = 1'b0; 
                        third_floor = 1'b0;
                        door_close = 1'b0;         

                    @(negedge clk); 
                        down_call[1] = 1'd1;
                        first_floor = 1'b1;
                        door_close = 1'b1;
                    wait(floor == dut.F)
                    
                    @(negedge clk); 
                        down_call[1] = 1'd0;
                        first_floor = 1'b0;
                        door_close = 1'b1;

                     @(negedge clk);
                        up_call[3]   = 1'b1; 
                        third_floor = 1'b1;
                        down_call[2] = 1'd1;
                        second_floor = 1'b1;
                        door_close = 1'b1;
                    
                     @(negedge clk);
                        third_floor = 1'b0;
                        second_floor = 1'b0;
                        down_call[2] = 1'b0;      
                        up_call[3]   = 1'b0;                     
                    

            #200 $finish;
        end
endmodule
