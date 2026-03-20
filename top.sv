module top (
    input  logic       sysclk,
    output logic [3:0] led
);
    
    logic [7:0] duty0 = 8'd8;
    logic [7:0] duty1 = 8'd32;
    logic [7:0] duty2 = 8'd128;
    logic [7:0] duty3 = 8'd255;
    pwm u0 (.sysclk(sysclk), .duty(duty0), .pwm_out(led[0]));
    pwm u1 (.sysclk(sysclk), .duty(duty1), .pwm_out(led[1]));
    pwm u2 (.sysclk(sysclk), .duty(duty2), .pwm_out(led[2]));
    pwm u3 (.sysclk(sysclk), .duty(duty3), .pwm_out(led[3]));

endmodule