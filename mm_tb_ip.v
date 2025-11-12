`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/10/2025 06:01:38 PM
// Design Name: 
// Module Name: mm_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module mm_tb( );
     // Clock and reset
    reg clk;
    reg resetn;

    // Inputs
    reg [15:0] a11, a12, a21, a22;
    reg [15:0] b11, b12, b21, b22;

    // Outputs
    wire [31:0] c11, c12, c21, c22;

    // Instantiate DUT (Device Under Test)
    design_1_wrapper uut (
        .clk_in1_0(clk),
        .reset_0(resetn),
        .a11(a11), .a12(a12), .a21(a21), .a22(a22),
        .b11(b11), .b12(b12), .b21(b21), .b22(b22),
        .c11(c11), .c12(c12), .c21(c21), .c22(c22)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        resetn = 1;
        a11 = 0; a12 = 0; a21 = 0; a22 = 0;
        b11 = 0; b12 = 0; b21 = 0; b22 = 0;

        #20;
        resetn = 0;

        a11 = 16'd1; a12 = 16'd2; a21 = 16'd3; a22 = 16'd4;
        b11 = 16'd5; b12 = 16'd6; b21 = 16'd7; b22 = 16'd8;

        #500; // wait for some cycles to process

        $display("Test 1:");
        $display("C11=%d (expect 19), C12=%d (expect 22)", c11, c12);
        $display("C21=%d (expect 43), C22=%d (expect 50)", c21, c22);

        // Done
        $finish;
    end
endmodule
