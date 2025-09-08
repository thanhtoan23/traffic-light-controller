`timescale 1ns / 1ps

module count_up3(input clk,reset, output a,b);
    wire D_a,D_b,na,nb;
    assign D_a=a^b;
    assign D_b=~b;
    dff x(D_a,clk,reset,a,na);
    dff y(D_b,clk,reset,b,nb);
endmodule
