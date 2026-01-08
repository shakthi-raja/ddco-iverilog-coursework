module tb;
    reg a, b;
    wire s, c;

    half_adder m1(s, c, a, b);

    initial begin
        $dumpfile("half_adder.vcd");
        $dumpvars(0, tb);
    end

    initial begin
        $monitor($time, "a=%b, b=%b, s=%b, c=%b", s, c, a, b);

        // Test all input combinations
        a = 1'b0; b = 1'b0;
        #10
        a = 1'b0; b = 1'b1;
        #10
        a = 1'b1; b = 1'b0;
        #10
        a = 1'b1; b = 1'b1;
    end

endmodule