`timescale 1ns/1ps

module alu_tb;

    reg  [7:0] a;
    reg  [7:0] b;
    reg  [3:0] s;

    wire       c;
    wire [7:0] y;
    wire       z;
    wire       v;
    wire       n;

    // DUT
    alu_gauri uut (
        .a(a),
        .b(b),
        .s(s),
        .c(c),
        .y(y),
        .z(z),
        .v(v),
        .n(n)
    );
    
    initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, alu_tb);
	end

    initial begin

        $display("Time\tS\tA\tB\tY\tC\tZ\tV\tN");
        $monitor("%0t\t%b\t%d\t%d\t%d\t%b\t%b\t%b\t%b",
                 $time,s,a,b,y,c,z,v,n);

        // ADD
        a = 8'd10;  b = 8'd20;  s = 4'b0000; #10;

        // ADD WITH CARRY
        a = 8'd255; b = 8'd1;   s = 4'b0000; #10;

        // ADD WITH OVERFLOW
        a = 8'd127; b = 8'd1;   s = 4'b0000; #10;

        // SUBTRACT
        a = 8'd20;  b = 8'd10;  s = 4'b0001; #10;

        // SUBTRACT OVERFLOW
        a = 8'b10000000;
        b = 8'd1;
        s = 4'b0001; #10;

        // MULTIPLY
        a = 8'd12;  b = 8'd5;   s = 4'b0010; #10;

        // DIVIDE
        a = 8'd20;  b = 8'd4;   s = 4'b0011; #10;

        // LEFT SHIFT
        a = 8'b10010110;
        b = 0;
        s = 4'b0100; #10;

        // RIGHT SHIFT
        a = 8'b10010111;
        s = 4'b0101; #10;

        // AND
        a = 8'b11001100;
        b = 8'b10101010;
        s = 4'b0110; #10;

        // OR
        s = 4'b0111; #10;

        // XOR
        s = 4'b1000; #10;

        // XNOR
        s = 4'b1001; #10;

        // NOR
        s = 4'b1010; #10;

        // NAND
        s = 4'b1011; #10;

        // GREATER THAN
        a = 8'd15;
        b = 8'd10;
        s = 4'b1100; #10;

        // GREATER THAN FALSE
        a = 8'd5;
        b = 8'd10;
        s = 4'b1100; #10;

        // EQUAL
        a = 8'd25;
        b = 8'd25;
        s = 4'b1110; #10;

        // EQUAL FALSE
        a = 8'd25;
        b = 8'd24;
        s = 4'b1110; #10;

        // ZERO FLAG TEST
        a = 8'd5;
        b = 8'd5;
        s = 4'b0001; #10;

        $finish;
    end

endmodule 