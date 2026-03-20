module top (
    input  logic       sysclk,
    output logic [3:0] led
);
    
    logic [7:0] cnt_8bit = 8'd0;
    logic [3:0] cnt_4bit = 4'd0;
    logic [9:0] cnt_10bit = 10'd0;
    logic [11:0] cnt_12bit = 12'd0;
    
    always_ff @(posedge sysclk) begin
        cnt_8bit  <= cnt_8bit + 1;
        cnt_4bit  <= cnt_4bit + 1;
        cnt_10bit <= cnt_10bit + 1;
        cnt_12bit <= cnt_12bit + 1;
    end
    
    logic [7:0] duty_8bit = 8'd128;
    logic [3:0] duty_4bit = 4'd8;
    logic [9:0] duty_10bit = 10'd512;
    logic [11:0] duty_12bit = 12'd2048;

    pwm_param #(.BITS(8)) u0 (.sysclk(sysclk), .counter(cnt_8bit), .duty(duty_8bit), .pwm_out(led[0]));
    pwm_param #(.BITS(4)) u1 (.sysclk(sysclk), .counter(cnt_4bit), .duty(duty_4bit), .pwm_out(led[1]));
    pwm_param #(.BITS(10)) u2 (.sysclk(sysclk), .counter(cnt_10bit), .duty(duty_10bit), .pwm_out(led[2]));
    pwm_param #(.BITS(12)) u3 (.sysclk(sysclk), .counter(cnt_12bit), .duty(duty_12bit), .pwm_out(led[3]));
    
endmodule