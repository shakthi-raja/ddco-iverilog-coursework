// 3-bit Ring Counter (rotate-right) : 100 -> 010 -> 001 -> 100 ...
`timescale 1ns/1ps

// D flip-flop with async reset to INIT
module dff_init #(
    parameter INIT = 1'b0
) (
    input  wire clk,
    input  wire rst,   // async reset, active-high
    input  wire d,
    output reg  q
);
    always @(posedge clk or posedge rst) begin
        if (rst) q <= INIT;
        else     q <= d;
    end
endmodule

module ring_counter_3bit_rr (
    input  wire clk,
    input  wire rst,           // async reset loads 100
    output wire [2:0] q        // q = {q2,q1,q0}
);
    wire q0, q1, q2;

    // Rotate-right wiring: new q = {q0, q2, q1}
    dff_init #(.INIT(1'b0)) ff0 (.clk(clk), .rst(rst), .d(q1), .q(q0)); // LSB gets previous q1
    dff_init #(.INIT(1'b0)) ff1 (.clk(clk), .rst(rst), .d(q2), .q(q1)); // mid gets previous q2
    dff_init #(.INIT(1'b1)) ff2 (.clk(clk), .rst(rst), .d(q0), .q(q2)); // MSB gets previous q0 (starts 1)

    assign q = {q2, q1, q0};
endmodule