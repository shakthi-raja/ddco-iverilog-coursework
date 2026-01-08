module TB_T;
    reg T, CLK;
    wire Q;

    // Instantiate T Flip-Flop
    t_ff dut (T, CLK, Q);

    // 10-unit clock: posedges at 5,15,25,35,45,55,65,...
    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    // VCD + monitor (print only at posedges to see the action)
    initial begin
        $dumpfile("t_ff.vcd");
        $dumpvars(0, TB_T);
    end

    always @(posedge CLK)
        $display("Time=%0t | T=%b | Q=%b", $time, T, Q);

    // Stimulus
    initial begin
        T = 1'b0;     // ensure the 1st posedge (at t=5) makes Q=0
        #7  T = 1'b1; // T high before t=15 → will toggle at 15,25,35,45,55
        #50 T = 1'b0; // goes low before t=65 → Q holds at 65
        #20 $finish;
    end
endmodule