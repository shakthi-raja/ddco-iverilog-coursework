module tb;
    reg a, b, c;
    wire y;

    circuit_02 m1(y, a, b, c);

    initial begin
        $dumpfile("circuit_02.vcd");
        $dumpvars(0, tb);
    end

    initial begin
        $monitor($time, "a=%b, b=%b, c=%b, y=%b", a, b, c, y);

        // Test all input combinations
        a = 1'b0; b = 1'b0; c = 1'b0;
        #10
        a = 1'b0; b = 1'b0; c = 1'b1;
        #10
        a = 1'b0; b = 1'b1; c = 1'b0;
        #10
        a = 1'b0; b = 1'b1; c = 1'b1;
        #10
        a = 1'b1; b = 1'b0; c = 1'b0;
        #10
        a = 1'b1; b = 1'b0; c = 1'b1;
        #10
        a = 1'b1; b = 1'b1; c = 1'b0;
        #10
        a = 1'b1; b = 1'b1; c = 1'b1;
    end

endmodule