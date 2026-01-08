module tb;
    reg a;
    wire y;

    not_gate m1(y, a);

    initial begin
        $dumpfile("not_gate.vcd");
        $dumpvars(0, tb);
    end

    initial begin
        $monitor($time, "a=%b, y=%b", a, y);

        // Test all input combinations
        a = 1'b0;
        #10
        a = 1'b1;
    end

endmodule