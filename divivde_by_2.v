`timescale 1ns / 1ps
module divide_by_2(input clkin,reset,output clkout);
    wire d,q,nq;
    assign d=nq;
    dff a(d,clkin,reset,q,nq);
    assign clkout=q;
endmodule

