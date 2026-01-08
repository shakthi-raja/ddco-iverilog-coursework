module tb;
    reg a, b;
    wire y;

    and_gate m1(y, a, b);

    initial begin
        $dumpfile("and_gate.vcd");
        $dumpvars(0, tb);
    end

    initial begin
        $monitor($time, "a=%b, b=%b, y=%b", a, b, y);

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