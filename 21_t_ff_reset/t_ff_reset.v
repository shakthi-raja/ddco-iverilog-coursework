module t_ff (
    input  wire T,
    input  wire clk,
    input  wire reset,   // active-high reset
    output reg  Q
);

always @(posedge clk or posedge reset) begin
    if (reset)
        Q <= 1'b0;       // force known state
    else if (T)
        Q <= ~Q;         // toggle
    else
        Q <= Q;          // hold
end

endmodule