module instruction_register (
    input        clk,
    input        reset,
    input        load,
    input  [7:0]  instruction_in,
    output reg [7:0] instruction_out
);

always @(posedge clk or posedge reset) begin
    if (reset)
        instruction_out <= 8'b00000000;
    else if (load)
        instruction_out <= instruction_in;
end

endmodule