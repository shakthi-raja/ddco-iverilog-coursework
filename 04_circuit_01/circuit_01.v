module and_gate(output y, input a, b);
    assign y = a & b;
endmodule

module or_gate(output y, input a, b);
    assign y = a | b;
endmodule

module not_gate(output y, input a);
    assign y = ~a;
endmodule

module circuit_01(output d, output e, input a, b, c);
    wire w1, nC;

    // AND gate for A & B
    and_gate g1(w1, a, b);

    // NOT gate for C
    not_gate g2(nC, c);

    // Output E = ~C
    assign e = nC;

    // OR gate: (A & B) | ~C
    or_gate g3(d, w1, nC);

endmodule