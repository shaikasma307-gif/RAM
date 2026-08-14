`timescale 1ns/1ps

module ram_tb;

    reg clk;
    reg we;
    reg [1:0] addr;
    reg [7:0] data_in;
    wire [7:0] data_out;

    ram uut (
        .clk(clk),
        .we(we),
        .addr(addr),
        .data_in(data_in),
        .data_out(data_out)
    );

    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | WE=%b | Address=%b | Data_In=%h | Data_Out=%h",
                 $time, we, addr, data_in, data_out);

        clk = 0;
        we = 0;
        addr = 0;
        data_in = 0;

        // Write 0xA5 to address 00
        #10;
        we = 1;
        addr = 2'b00;
        data_in = 8'hA5;

        // Write 0x3C to address 01
        #10;
        addr = 2'b01;
        data_in = 8'h3C;

        // Write 0xF0 to address 10
        #10;
        addr = 2'b10;
        data_in = 8'hF0;

        // Read address 00
        #10;
        we = 0;
        addr = 2'b00;

        // Read address 01
        #10;
        addr = 2'b01;

        // Read address 10
        #10;
        addr = 2'b10;

        #10;
        $finish;
    end

endmodule