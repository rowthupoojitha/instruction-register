`timescale 1ns/1ps

module instruction_register_tb;

reg clk;
reg reset;
reg load;
reg [7:0] instruction_in;
wire [7:0] instruction_out;

instruction_register uut (
    .clk(clk),
    .reset(reset),
    .load(load),
    .instruction_in(instruction_in),
    .instruction_out(instruction_out)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, instruction_register_tb);

    clk = 0;
    reset = 1;
    load = 0;
    instruction_in = 8'b00000000;

    #10;
    reset = 0;

    // Load instruction 1
    load = 1;
    instruction_in = 8'b10101010;
    #10;

    // Load instruction 2
    instruction_in = 8'b11001100;
    #10;

    // Disable loading
    load = 0;
    instruction_in = 8'b11110000;
    #10;

    // Load instruction 3
    load = 1;
    instruction_in = 8'b01010101;
    #10;

    $finish;
end

initial begin
    $monitor("Time=%0t Reset=%b Load=%b Instruction_In=%b Instruction_Out=%b",
             $time, reset, load, instruction_in, instruction_out);
end

endmodule