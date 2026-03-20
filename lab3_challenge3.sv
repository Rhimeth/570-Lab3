module top (
    input  logic       sysclk,
    output logic [3:0] led
);
    logic [7:0] shared_cnt = 8'd0;
    always_ff @(posedge sysclk)
        shared_cnt <= shared_cnt + 1;
    logic [7:0] duty0 = 8'd8;
    logic [7:0] duty1 = 8'd32;
    logic [7:0] duty2 = 8'd128;
    logic [7:0] duty3 = 8'd255;
    pwm_shared u0 (.sysclk(sysclk), .counter(shared_cnt), .duty(duty0), .pwm_out(led[0]));
    pwm_shared u1 (.sysclk(sysclk), .counter(shared_cnt), .duty(duty1), .pwm_out(led[1]));
    pwm_shared u2 (.sysclk(sysclk), .counter(shared_cnt), .duty(duty2), .pwm_out(led[2]));
    pwm_shared u3 (.sysclk(sysclk), .counter(shared_cnt), .duty(duty3), .pwm_out(led[3]));
endmodule