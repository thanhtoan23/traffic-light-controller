module mode_by_hand (input button_a, button_b, output reg Xa, Va, Da, Xb, Vb, Db);

always @(*) begin
	if(button_a&(~button_b)) begin 
		Xa<=1'b1; 
		Va<=1'b0; 
		Da<=1'b0; 
		Xb<=1'b0; 
		Vb<=1'b0; 
		Db<=1'b1; 
	end else if(button_b&(~button_a)) begin 
		Xa<=1'b0;
		Va<=1'b0; 
		Da<=1'b1; 
		Xb<=1'b1; 
		Vb<=1'b0; 
		Db<=1'b0; 
	end else begin 
		Xa<=1'b0; 
		Va<=1'b0; 
		Da<=1'b0; 
		Xb<=1'b0; 
		Vb<=1'b0; 
		Db<=1'b0; 
	end
end

endmodule
