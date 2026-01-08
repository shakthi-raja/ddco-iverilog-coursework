module jk_ff (
    input  wire j,
    input  wire k,
    input  wire clk,
    input  wire rst,   // active-high async reset
    output reg  q
);

always @(posedge clk or posedge rst) begin
    if (rst)
        q <= 1'b0;
    else begin
        case ({j, k})
            2'b00: q <= q;     // hold
            2'b01: q <= 1'b0;  // reset
            2'b10: q <= 1'b1;  // set
            2'b11: q <= ~q;    // toggle
        endcase
    end
end

endmodule