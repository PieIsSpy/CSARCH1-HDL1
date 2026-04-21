// Karl Deejay Q. Omandac S13
`timescale 1ns/10ps
module dataflow_testbench();
    reg[4:0] t_input;
    wire t_F;
    integer i;

    dataflow F(t_F, t_input[3], t_input[2], t_input[1], t_input[0]);

    // bit counter
    initial begin
        t_input = 4'b0;
        for (i = 1; i < 17; i = i+1)
            begin
                #10 t_input = i;
            end
        t_input = 4'b0;
    end

    // monitor
    initial begin
        $display("Written by Karl Deejay Q. Omandac");
        $display("Boolean Function: F(W, X, Y, Z) = Y' + X'Z");
        $display("Verilog Model: Dataflow");
        $display("| Time | W X Y Z | F |");
        $monitor("|%5d | %b %b %b %b | %b |", $time, t_input[3], t_input[2], t_input[1], t_input[0], t_F);
        $dumpfile("ROmaK.vcd");
        $dumpvars();
    end
endmodule