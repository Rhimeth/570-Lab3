module top (
    input  logic       sysclk,
    input  logic [1:0] btn,
    output logic [3:0] led
);
    logic [7:0] duty = 8'd128;
    logic btn0_up, btn1_up;
    debounce db0 (.clk(sysclk), .in(btn[0]), .out(), .onup(btn0_up));
    debounce db1 (.clk(sysclk), .in(btn[1]), .out(), .onup(btn1_up));
    always_ff @(posedge sysclk) begin
        if (btn0_up && duty < 8'd255)
            duty <= duty + 1;
        if (btn1_up && duty > 8'd0)
            duty <= duty - 1;
    end
    pwm u0 (.sysclk(sysclk), .duty(duty), .pwm_out(led[0]));
    assign led[3:1] = duty[7:5];
endmodule