// 2-bit synchronous up/down counter using JK flip-flops
// up_down = 1 -> count up; up_down = 0 -> count down
`timescale 1ns/1ps

// Positive-edge JK flip-flop with synchronous reset
module jkff (
    input  wire clk,
    input  wire rst,   // synchronous reset (active high)
    input  wire j,
    input  wire k,
    output reg  q
);
    always @(posedge clk) begin
        if (rst)        q <= 1'b0;
        else case ({j,k})
        2'b00:        q <= q;      // hold
        2'b01:        q <= 1'b0;   // reset
        2'b10:        q <= 1'b1;   // set
        2'b11:        q <= ~q;     // toggle
        endcase
    end
endmodule

module updown_counter_2bit (
    input  wire       clk,
    input  wire       rst,       // synchronous reset
    input  wire       up_down,   // 1: up, 0: down
    output wire [1:0] q
);
    // LSB toggles every clock
    wire j0 = 1'b1;
    wire k0 = 1'b1;

    // MSB toggles when q0 == up_down (XNOR)
    // Equivalent forms:
    // wire t1 = ~(q[0] ^ up_down);
    wire t1 = (up_down & q[0]) | (~up_down & ~q[0]);
    wire j1 = t1;
    wire k1 = t1;

    // Flip-flops
    jkff ff0 (.clk(clk), .rst(rst), .j(j0), .k(k0), .q(q[0])); // LSB
    jkff ff1 (.clk(clk), .rst(rst), .j(j1), .k(k1), .q(q[1])); // MSB
endmodule