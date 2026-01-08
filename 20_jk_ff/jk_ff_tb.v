`timescale 1ns/1ps

module tb_jk_ff;
    reg j, k, clk, rst;
    wire q;

    // Instantiate JK Flip-Flop
    jk_ff uut (j, k, clk, rst, q);

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Clock period = 10 ns
    end

    // Reset
    initial begin
        rst = 1'b1;
        #12.5 rst = 1'b0;
    end

    // Waveform dump
    initial begin
        $dumpfile("jk_ff.vcd");
        $dumpvars(0, tb_jk_ff);
    end

    // Monitor and stimulus
    initial begin
        $monitor("Time=%0t | J=%b K=%b | Q=%b", $time, j, k, q);

        // Initialize
        j = 0; k = 0;

        // Apply inputs on different clock edges
        #10 j = 0; k = 0;  // Hold
        #10 j = 0; k = 1;  // Reset
        #10 j = 1; k = 0;  // Set
        #10 j = 1; k = 1;  // Toggle
        #10 j = 1; k = 1;  // Toggle again
        #10 j = 0; k = 1;  // Reset
        #10 j = 1; k = 0;  // Set

        #20 $finish;
    end
endmodule