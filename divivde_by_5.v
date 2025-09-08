`timescale 1ns / 1ps

module divide_by_5(
input clk_in,reset, output clk_out );
    wire a1d,a4d,a4clk;
    wire a1nq,a1q,a2q,a2nq,a4q,a4nq,a3q,a3nq;
    
    nand (a1d,a2q,a3q);
    nand (a4d,a1nq,a2nq);
    nand (a4clk,clk_in,clk_in);
    nand (clk_out,a3q,a4q);


    dff a1(a1d,clk_in,reset,a1q,a1nq);
    dff a2(a1q,clk_in,reset,a2q,a2nq);
    dff a3(a2q,clk_in,reset,a3q,a3nq);
    dff a4(a4d,a4clk,reset,a4q,a4nq);

endmodule

