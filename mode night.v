`timescale 1ns / 1ps

module mode_night(input clk, reset, output reg Xa, Va, Da, Xb, Vb, Db);

wire a, b;
count_up3 count(clk, reset, a, b);
always @(*) begin
	if(reset) begin 
		Xa=1'b0; 
		Va=1'b0; 
		Da=1'b0; 
		Xb=1'b0; 
		Vb=1'b0; 
		Db=1'b0; 
	end
	else case({a, b})
		2'b00: begin 
			Xa=1'b0; 
			Va=1'b1;
			Da=1'b0;
			Xb=1'b0;
			Vb=1'b1; 
			Db=1'b0;
		end
		2'b01: begin 
			Xa=1'b0; 
			Va=1'b1; 
			Da=1'b0; 
			Xb=1'b0; 
			Vb=1'b1; 
			Db=1'b0; 
		end
		2'b10: begin 
			Xa=1'b0; 
			Va=1'b1; 
			Da=1'b0; 
			Xb=1'b0; 
			Vb=1'b1; 
			Db=1'b0;  
		end
		2'b11: begin 
			Xa=1'b0; 
			Va=1'b0; 
			Da=1'b0; 
			Xb=1'b0; 
			Vb=1'b0; 
			Db=1'b0;  
		end
	endcase
end
endmodule
