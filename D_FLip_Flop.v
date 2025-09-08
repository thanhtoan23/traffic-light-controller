`timescale 1ns / 1ps
module dff(
    input d,
    input clk,
    reset,
    output reg q, nq
    );
    always @(posedge clk ,posedge reset) begin
    if(reset) begin q=1'b0; nq=1'b1; end
    else begin
   q<=d;
   nq<=~d;
   end
     end
endmodule