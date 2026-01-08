module xor_gate(output y, input a, b);
    assign y = a ^ b;
endmodule

module and_gate(output y, input a, b);
    assign y = a & b;
endmodule

module half_adder(output s, c, input a, b);
    xor_gate g1(s, a, b);
    and_gate g2(c, a, b);
endmodule