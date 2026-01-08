// 3-bit Johnson (Twisted Ring) Counter
`timescale 1ns/1ps

module dff(input wire clk, input wire rst, input wire d, output reg q);
    always @(posedge clk or posedge rst) begin
        if (rst) q <= 1'b0;
        else     q <= d;
    end
endmodule

module johnson_counter_3bit(
    input  wire clk,
    input  wire rst,
    output wire [2:0] q           // q = {q2,q1,q0}
);
    wire q0, q1, q2;

    // next-state: {q2,q1,q0} <= { q1, q0, ~q2 }
    dff ff0 (.clk(clk), .rst(rst), .d(~q2), .q(q0)); // LSB
    dff ff1 (.clk(clk), .rst(rst), .d( q0), .q(q1));
    dff ff2 (.clk(clk), .rst(rst), .d( q1), .q(q2)); // MSB

    assign q = {q2, q1, q0};
endmodule