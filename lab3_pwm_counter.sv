module pwm (
    input  logic       sysclk,
    input  logic [7:0] counter,
    input  logic [7:0] duty,
    output logic       pwm_out
);
    always_comb
        pwm_out = (counter < duty);
endmodule