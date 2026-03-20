module pwm (
    input  logic       sysclk,
    input  logic [7:0] duty,
    output logic       pwm_out
);
    logic [7:0] cnt = 8'd0;
    always_ff @(posedge sysclk)
        cnt <= cnt + 1;
    always_comb
        pwm_out = (cnt < duty);
endmodule