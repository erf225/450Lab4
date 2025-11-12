`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/11/2025 05:20:31 PM
// Design Name: 
// Module Name: hls_mm_tb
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


module hls_mm_tb(

    );
     // Clock and reset
    reg clk;
    reg resetn;

    // Inputs
    reg [31:0] a11, a12, a21, a22;
    reg [31:0] b11, b12, b21, b22;

    // Outputs
    wire [31:0] c11, c12, c21, c22;

    // Instantiate DUT (Device Under Test)
    design_1_wrapper uut (
        .clk_in1_0(clk),
        .reset(resetn),
        .a00(a11), .a01(a12), .a10(a21), .a11(a22),
        .b00(b11), .b01(b12), .b10(b21), .b11(b22),
        .c00(c11), .c01(c12), .c10(c21), .c11(c22)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        resetn = 1;
        a11 = 0; a12 = 0; a21 = 0; a22 = 0;
        b11 = 0; b12 = 0; b21 = 0; b22 = 0;

        #20;
        resetn = 0;

        a11 = 32'd1; a12 = 32'd2; a21 = 32'd3; a22 = 32'd4;
        b11 = 32'd5; b12 = 32'd6; b21 = 32'd7; b22 = 32'd8;

        #400; // wait for some cycles to process

        $display("C11=%d (expect 19), C12=%d (expect 22)", c11, c12);
        $display("C21=%d (expect 43), C22=%d (expect 50)", c21, c22);

        // Done
        $finish;
    end

endmodule
