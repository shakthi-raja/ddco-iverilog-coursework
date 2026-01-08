module tb;
    reg a2, b2, c2;
    wire z;

    circuit_03 m1(z, a2, b2, c2);

    initial begin
        $dumpfile("circuit_03.vcd");
        $dumpvars(0, tb);
    end

    initial begin
        $monitor($time, "a2=%b, b2=%b, c2=%b, z=%b", a2, b2, c2, z);

        // Test all input combinations
        a2 = 1'b0; b2 = 1'b0; c2 = 1'b0;
        #10
        a2 = 1'b0; b2 = 1'b0; c2 = 1'b1;
        #10
        a2 = 1'b0; b2 = 1'b1; c2 = 1'b0;
        #10
        a2 = 1'b0; b2 = 1'b1; c2 = 1'b1;
        #10
        a2 = 1'b1; b2 = 1'b0; c2 = 1'b0;
        #10
        a2 = 1'b1; b2 = 1'b0; c2 = 1'b1;
        #10
        a2 = 1'b1; b2 = 1'b1; c2 = 1'b0;
        #10
        a2 = 1'b1; b2 = 1'b1; c2 = 1'b1;
    end

endmodule