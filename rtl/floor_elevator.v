module floor_elevator(
                        input clk,
                        input rst,
                        input gnd_floor,
                        input first_floor,
                        input second_floor,
                        input third_floor,
                        input door_close,
                        input [3:0] up_call,
                        input [3:0] down_call,
                        output reg [1:0] floor
);

        localparam G = 2'd0,
                   F = 2'd1,
                   S = 2'd2,
                   T = 2'd3;
        
        reg [1:0] ns, ps;
        reg moving;
        reg stop;
        reg above;
        reg below;
        reg dir_up;
        reg [3:0] request;
        reg [3:0] req_up;
        reg [3:0] req_down;
        reg [3:0] all;

        always@(*) begin
            moving = (ns != ps);
            floor = ps;

            all = request | req_up | req_down;
            above = (ps == G && |all[3:1]) || (ps == F && |all[3:2]) || (ps == S && |all[3]) ;
            below = (ps == T && |all[2:0]) || (ps == S && |all[1:0]) || (ps == F && |all[0]) ;
        
            stop = moving && (request[ps] || (dir_up ? req_up[ps] : req_down[ps]));
        end

        always@(posedge clk)  begin
            if(rst) begin
                request  <= 4'b0000;
                req_up   <= 4'b0000;
                req_down <= 4'b0000;
                ps <= G;
                ns <= G;
                dir_up <= 1'b0;
            end
            else begin

                 request <= request | {third_floor, second_floor, first_floor, gnd_floor};
                 req_up <= req_up | up_call;
                 req_down <= req_down | down_call;

                 if(!moving) begin
                    request[ps] <= 1'b0;
                    if(dir_up) req_up[ps] <= 1'b0;
                    else req_down[ps] <= 1'b0;

                    if(dir_up ? !above : !below) begin
                        req_up[ps] <= 1'b0;
                        req_down[ps] <= 1'b0;
                    end
                 end
                 

                 if(!moving && door_close) begin
                        if(dir_up) begin
                            if(all[3] && ps < T) ns <= T;
                            else if(all[2] && ps < S) ns <= S;
                            else if(all[1] && ps < F) ns <= F;
                            else if(below) dir_up <= 1'b0;
                        end
                 

                        else begin
                            if(all[0] && ps > G) ns <= G;
                            else if(all[1] && ps > F) ns <= F;
                            else if(all[2] && ps > S) ns <= S;
                            else if(above) dir_up <= 1'b1;
                        end
                end
                
                 if(stop) ns <= ps;
                 else if(moving && door_close) begin
                    if (ps < ns ) ps <= ps + 1;
                    if (ps > ns ) ps <= ps - 1;
                 end
                 
            end
        end

endmodule