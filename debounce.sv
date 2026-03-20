module debounce (
    input  logic       clk,
    input  logic       in,
    output logic       out,
    output logic       onup
);
    logic [19:0] cnt = 20'd0;
    logic s0, s1;
    always_ff @(posedge clk) begin
        s0 <= in;
        s1 <= s0;
        cnt <= cnt + 1;
        if (cnt == 20'd0) begin
            if (s1 != out) begin
                out <= s1;
                onup <= s1;
            end else
                onup <= 1'b0;
        end else
            onup <= 1'b0;
    end
endmodule