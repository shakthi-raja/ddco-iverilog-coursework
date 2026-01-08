// JK Flip-Flop with synchronous reset
module jkff (
    input clk,
    input reset,
    input j,
    input k,
    output reg q
);
    always @(posedge clk) begin
        if (reset)
            q <= 1'b0;
        else begin
            case ({j, k})
                2'b00: q <= q;        // No change
                2'b01: q <= 1'b0;     // Reset
                2'b10: q <= 1'b1;     // Set
                2'b11: q <= ~q;       // Toggle
            endcase
        end
    end
endmodule


// 2-bit synchronous up counter using JK flip-flops
module up_counter_2bit (
    input clk,
    input reset,
    output [1:0] q
);
    // JK inputs for two flip-flops
    wire j0, k0, j1, k1;

    assign j0 = 1'b1;        // LSB always toggles
    assign k0 = 1'b1;

    assign j1 = q[0];        // MSB toggles when q0=1
    assign k1 = q[0];

    // Instantiate two JK flip-flops
    jkff jkff0 (.clk(clk), .reset(reset), .j(j0), .k(k0), .q(q[0]));
    jkff jkff1 (.clk(clk), .reset(reset), .j(j1), .k(k1), .q(q[1]));
endmodule