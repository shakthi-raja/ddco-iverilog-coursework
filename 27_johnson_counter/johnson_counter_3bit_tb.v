`timescale 1ns/1ps

module tb_johnson;
    reg clk = 0, rst = 1;
    wire [2:0] q;

    johnson_counter_3bit dut (.clk(clk), .rst(rst), .q(q));

    always #5 clk = ~clk;

    always @(posedge clk) $display("%0t  rst=%b  Q=%b", $time, rst, q);

    initial begin
        $dumpfile("johnson_counter_3bit.vcd");
        $dumpvars(0, tb_johnson);
        repeat(2) @(posedge clk);
        rst = 0;
        repeat(12) @(posedge clk);
        $finish;
    end
endmodule