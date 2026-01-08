module tb;
    reg a, b, c;
    wire d, e;

    circuit_01 m1(d, e, a, b, c);

    initial begin
        $dumpfile("circuit_01.vcd");
        $dumpvars(0, tb);
    end

    initial begin
        $monitor($time, "a=%b, b=%b, c=%b => d=%b, e=%b", a, b, c, d, e);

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