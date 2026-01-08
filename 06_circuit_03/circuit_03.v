module and_gate(output y, input a, b);
    assign y = a & b;
endmodule

module or_gate(output y, input a, b);
    assign y = a | b;
endmodule

module circuit_03(output z, input a2, b2, c2);
    wire x1, x2, x3;

    // First AND gate: B2 & C2
    and_gate g1(x1, b2, c2);

    // OR gate: A2 | x1
    or_gate g2(x2, a2, x1);

    // AND gate: A2 & B2
    and_gate g3(x3, a2, b2);

    // Final OR: x2 | x3
    or_gate g4(z, x2, x3);
endmodule