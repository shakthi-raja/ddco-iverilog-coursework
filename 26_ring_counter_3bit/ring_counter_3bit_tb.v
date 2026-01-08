`timescale 1ns/1ps

module tb_ring_counter_3bit_rr;
    reg clk = 0, rst = 1;
    wire [2:0] q;

    ring_counter_3bit_rr dut (.clk(clk), .rst(rst), .q(q));

    // 10 ns clock
    always #5 clk = ~clk;

    // Show state each clock (after FFs update)
    always @(posedge clk) begin
        $display("%0t  Q=%b", $time, q);
    end

    initial begin
        $dumpfile("ring_counter_3bit.vcd");
        $dumpvars(0, tb_ring_counter_3bit_rr);

        // Hold reset for two rising edges -> loads 100
        repeat (2) @(posedge clk);
        rst = 0;

        // Run a few cycles
        repeat (10) @(posedge clk);
        $finish;
    end
endmodule