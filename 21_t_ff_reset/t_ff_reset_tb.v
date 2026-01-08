module TB_T;
    reg T, CLK, RESET;
    wire Q;

    // DUT instantiation
    t_ff dut (
        .T(T),
        .clk(CLK),
        .reset(RESET),
        .Q(Q)
    );

    // Clock: 10-unit period
    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    // VCD + monitor
    initial begin
        $dumpfile("t_ff_reset.vcd");
        $dumpvars(0, TB_T);
    end

    always @(posedge CLK or posedge RESET) begin
        $display("Time=%0t | RESET=%b | T=%b | Q=%b", $time, RESET, T, Q);
    end

    // Stimulus
    initial begin
        RESET = 1;  T = 0;   // apply reset at start
        #12 RESET = 0;       // release reset before 2nd clock edge
        #7  T = 1;           // toggle on clock edges
        #50 T = 0;           // hold state
        #20 RESET = 1;       // assert reset again
        #10 RESET = 0;       // release reset
        #20 $finish;
    end

endmodule