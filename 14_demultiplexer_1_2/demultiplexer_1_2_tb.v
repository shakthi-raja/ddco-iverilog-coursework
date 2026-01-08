module TB;

    reg in, sel;
    wire y0, y1;

    initial begin
        $dumpfile("demultiplexer_1_2.vcd");
        $dumpvars(0, TB);
    end

    demux2 demu2_1 (.i(in), .j(sel), .o0(y0), .o1(y1));

    initial begin
        in  = 1'b0; sel = 1'b0;
        #5
        in  = 1'b1; sel = 1'b0;
        #5
        in  = 1'b0; sel = 1'b1;
        #5
        in  = 1'b1; sel = 1'b1;
        #5
        in  = 1'b0; sel = 1'b0;
        #5
        in  = 1'b1; sel = 1'b0;
        #5
        in  = 1'b0; sel = 1'b1;
        #5
        in  = 1'b1; sel = 1'b1;
    end

endmodule