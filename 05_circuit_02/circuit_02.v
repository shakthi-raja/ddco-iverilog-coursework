module and_gate(output y, input a, b);
    assign y = a & b;
endmodule

module or_gate(output y, input a, b);
    assign y = a | b;
endmodule

module circuit_02(output y, input a, b, c);
    wire x;

    // AND gate: x = b & c
    and_gate g1(x, b, c);

    // OR gate: y = a | x
    or_gate g2(y, a, x);
endmodule