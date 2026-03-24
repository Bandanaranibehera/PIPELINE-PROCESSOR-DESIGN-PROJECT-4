module tb_pipeline;
reg clk;
pipeline_cpu uut(clk);

always #5 clk = ~clk;

initial begin
    clk = 0;

    // Initialize instructions
    uut.instr_mem[0] = 16'b0001_0001_0010_0011; // ADD R1, R2 → R3
    uut.instr_mem[1] = 16'b0010_0011_0001_0100; // SUB R3, R1 → R4
    uut.instr_mem[2] = 16'b0011_0001_0000_0101; // LOAD R1 → R5

    // Initialize registers
    uut.reg_file[1] = 10;
    uut.reg_file[2] = 5;

    // Data memory
    uut.data_mem[10] = 99;

    #100 $finish;
end
endmodule
