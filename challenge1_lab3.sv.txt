module top (
    input  logic       sysclk,
    output logic [3:0] led
);
    logic [7:0] fade_duty;
    logic [15:0] slow_counter = 16'd0;
    logic direction_up = 1'b1;
    logic [7:0] duty1 = 8'd32;
    logic [7:0] duty2 = 8'd128;
    logic [7:0] duty3 = 8'd255;

    always_ff @(posedge sysclk) begin
        slow_counter <= slow_counter + 1;
        if (slow_counter == 16'd0) begin
            if (direction_up) begin
                if (fade_duty < 8'd255)
                    fade_duty <= fade_duty + 1;
                else
                    direction_up <= 1'b0;
            end else begin
                if (fade_duty > 8'd0)
                    fade_duty <= fade_duty - 1;
                else
                    direction_up <= 1'b1;
            end
        end
    end

    pwm_basic u0 (.sysclk(sysclk), .duty(fade_duty), .pwm_out(led[0]));
    pwm_basic u1 (.sysclk(sysclk), .duty(duty1), .pwm_out(led[1]));
    pwm_basic u2 (.sysclk(sysclk), .duty(duty2), .pwm_out(led[2]));
    pwm_basic u3 (.sysclk(sysclk), .duty(duty3), .pwm_out(led[3]));

endmodule