module pipeline_cpu(clk);
input clk;


reg [3:0] PC = 0;


reg [15:0] instr_mem [0:15];


reg [7:0] reg_file [0:15];


reg [7:0] data_mem [0:15];


reg [15:0] IF_ID;
reg [15:0] ID_EX;
reg [15:0] EX_WB;


reg [7:0] alu_out;

always @(posedge clk) begin

    
    IF_ID <= instr_mem[PC];
    PC <= PC + 1;

    
    ID_EX <= IF_ID;

    
    case(ID_EX[15:12])
        4'b0001: alu_out <= reg_file[ID_EX[11:8]] + reg_file[ID_EX[7:4]]; // ADD
        4'b0010: alu_out <= reg_file[ID_EX[11:8]] - reg_file[ID_EX[7:4]]; // SUB
        4'b0011: alu_out <= data_mem[reg_file[ID_EX[11:8]]]; // LOAD
    endcase

    EX_WB <= {ID_EX[3:0], alu_out};

    
    reg_file[EX_WB[11:8]] <= EX_WB[7:0];

end

endmodule