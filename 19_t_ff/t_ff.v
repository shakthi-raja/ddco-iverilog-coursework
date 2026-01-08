module t_ff (
    input wire T,
    input wire clk,
    output reg Q
);

always @(posedge clk) begin
    Q = 1'b0;  // gives Q a known start value

    if (T)
        Q <= ~Q;  // toggle
    else
        Q <= Q;   // hold
end

endmodule