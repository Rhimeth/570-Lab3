module top (
    input  logic       sysclk,
    output logic [3:0] led
);
    
    logic [7:0] pwm_cnt = 8'd0;
    logic [19:0] pattern_cnt = 20'd0;
    logic [1:0] scan_pos = 2'd0;
    
    always_ff @(posedge sysclk)
        pwm_cnt <= pwm_cnt + 1;

    always_ff @(posedge sysclk) begin
        pattern_cnt <= pattern_cnt + 1;
        if (pattern_cnt == 20'd0) begin
            if (scan_pos == 2'd3)
                scan_pos <= 2'd0;
            else
                scan_pos <= scan_pos + 1;
        end
    end

    logic [7:0] brightness [0:3];

    assign brightness[0] = 8'd255;
    assign brightness[1] = 8'd128;
    assign brightness[2] = 8'd64;
    assign brightness[3] = 8'd32;
    assign led[0] = (scan_pos == 2'd0) ? (pwm_cnt < brightness[0]) : 1'b0;
    assign led[1] = (scan_pos == 2'd1) ? (pwm_cnt < brightness[1]) : 1'b0;
    assign led[2] = (scan_pos == 2'd2) ? (pwm_cnt < brightness[2]) : 1'b0;
    assign led[3] = (scan_pos == 2'd3) ? (pwm_cnt < brightness[3]) : 1'b0;

endmodule