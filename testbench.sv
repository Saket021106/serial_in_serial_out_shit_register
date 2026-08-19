`timescale 1ns / 1ps

module tb_serial_in_serial_out;

    reg clk;
    reg s_in;
    
    wire s_out;

    serial_in_serial_out uut (
        .clk(clk),
        .s_in(s_in),
        .s_out(s_out)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_serial_in_serial_out);

        clk = 0;
        s_in = 0;
        
        $monitor("Time = %0t ns | s_in = %b | s_out = %b", $time, s_in, s_out);

        #10; 
        
        s_in = 1; 
        #10; 
        
        s_in = 0; 
        #10;
        
        s_in = 1; 
        #10;
        
        s_in = 1; 
        #10; 

        s_in = 0; 
        #40; 

        $finish;
    end

endmodule
