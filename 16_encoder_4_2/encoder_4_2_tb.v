module TB;
    reg [3:0] D;
    wire [1:0] Y;

    initial begin
        $dumpfile("encoder_4_2.vcd");
        $dumpvars(0, TB);
        $monitor("Time=%0t | D=%b | Y=%b", $time, D, Y);
    end

    // Instantiate encoder
    enc4to2 newENC(.d(D), .y(Y));

    initial begin
        D = 4'b0001; #5;  // input 1 → output 00
        D = 4'b0010; #5;  // input 2 → output 01
        D = 4'b0100; #5;  // input 4 → output 10
        D = 4'b1000; #5;  // input 8 → output 11
    end
endmodule