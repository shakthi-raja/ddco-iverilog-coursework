module fan_controller(output F, input T, P, O);
    assign F = (T & P) | O;
endmodule