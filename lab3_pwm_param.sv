module pwm(
    parameter int BITS = 8
) (
    input  logic              sysclk,
    input  logic [BITS-1:0]   counter,
    input  logic [BITS-1:0]   duty,
    output logic              pwm_out
);

    always_comb
        pwm_out = (counter < duty);

endmodule