module TB_D;
    reg D;
    reg CLK;
    wire Q;

    // Instantiate D Flip-Flop
    d_ff newD (D, CLK, Q);

    // Clock generation
    initial begin
        CLK = 1'b0;
        forever #5 CLK = ~CLK;
    end

    // Waveform dump
    initial begin
        $dumpfile("d_ff.vcd");
        $dumpvars(0, TB_D);
    end

    // Stimulus
    initial begin
        D = 1'b1; #7;
        D = 1'b0; #9;
        D = 1'b1; #11;
        D = 1'b0; #6;
        D = 1'b1; #12;
        D = 1'b0; #8;
        $finish;
    end

    // Safety guard
    initial begin
        #200 $finish;
    end
endmodule