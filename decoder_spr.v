`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/10/2026 01:19:06 AM
// Design Name: 
// Module Name: decoder_spr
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

`timescale 1ns / 1ps
module decoder_spr(
    input a,
    input b,
    input c,
    input e,
    output d0,
    output d1,
    output d2,
    output d3,
    output d4,
    output d5,
    output d6,
    output d7
    );

wire nota, notb, notc;
not int1(nota, a);
not int2(notb, b);
not int3(notc, c);
and out0 (d0, e, nota, notb, notc); // 000
and out1 (d1, e, nota, notb, c); // 001
and out2 (d2, e, nota, b, notc); // 010
and out3 (d3, e, nota, b, c); // 011
and out4 (d4, e, a, notb, notc); // 100
and out5 (d5, e, a, notb, c); // 101
and out6 (d6, e, a, b, notc); // 110
and out7 (d7, e, a, b, c); // 111
endmodule
