module top (
    input  logic       sysclk,
    input  logic [1:0] btn,
    output logic [3:0] led
);
    logic [7:0] gamma_lut [0:3];
    
    initial begin
        gamma_lut[0] = 8'd0;
        gamma_lut[1] = 8'd2;
        gamma_lut[2] = 8'd5;
        gamma_lut[3] = 8'd10;
    end

    logic [1:0] brightness_idx = 2'd0;
    
    logic btn0_up, btn1_up;
    
    debounce db0 (.clk(sysclk), .in(btn[0]), .out(), .onup(btn0_up));
    debounce db1 (.clk(sysclk), .in(btn[1]), .out(), .onup(btn1_up));
    
    always_ff @(posedge sysclk) begin
        if (btn0_up && brightness_idx < 3)
            brightness_idx <= brightness_idx + 1;
        if (btn1_up && brightness_idx > 0)
            brightness_idx <= brightness_idx - 1;
    end
    
    logic [7:0] gamma_duty;
    assign gamma_duty = gamma_lut[brightness_idx];
    
    logic [7:0] shared_cnt = 8'd0;
    
    always_ff @(posedge sysclk)
        shared_cnt <= shared_cnt + 1;
    pwm_shared u0 (.sysclk(sysclk), .counter(shared_cnt), .duty(gamma_duty), .pwm_out(led[0]));
    
    logic [7:0] linear_duty;
    
    assign linear_duty = (brightness_idx == 0) ? 8'd0 :
                         (brightness_idx == 1) ? 8'd85 :
                         (brightness_idx == 2) ? 8'd170 :
                         8'd255;
    pwm_shared u1 (.sysclk(sysclk), .counter(shared_cnt), .duty(linear_duty), .pwm_out(led[1]));
    assign led[3:2] = 2'b00;

endmodule