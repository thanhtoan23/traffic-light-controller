`timescale 1ns / 1ps

module blink(input clk, reset, output Xa, Va, Da, Xb, Vb, Db);
    divide_by_2 led1(clk, reset, Xa);
    divide_by_2 led2(clk, reset, Va);
    divide_by_2 led3(clk, reset, Da);
    divide_by_2 led4(clk, reset, Xb);
    divide_by_2 led5(clk, reset, Vb);
    divide_by_2 led6(clk, reset, Db);
endmodule
