module tb;
    reg T, P, O;
    wire F;

    fan_controller m1(F, T, P, O);

    initial begin
        $dumpfile("fan_controller.vcd");
        $dumpvars(0, tb);
    end

    initial begin
        $monitor($time, "T=%b, P=%b, O=%b => F=%b", T, P, O, F);

        // Test all input combinations
        T = 1'b0; P = 1'b0; O = 1'b0;
        #10
        T = 1'b0; P = 1'b0; O = 1'b1;
        #10
        T = 1'b0; P = 1'b1; O = 1'b0;
        #10
        T = 1'b0; P = 1'b1; O = 1'b1;
        #10
        T = 1'b1; P = 1'b0; O = 1'b0;
        #10
        T = 1'b1; P = 1'b0; O = 1'b1;
        #10
        T = 1'b1; P = 1'b1; O = 1'b0;
        #10
        T = 1'b1; P = 1'b1; O = 1'b1;
    end

endmodule