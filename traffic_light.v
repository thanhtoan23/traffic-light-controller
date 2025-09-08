xmodule traffic_light (input normal, 
input night, by_hand, button_a, button_b, clkin, reset,
output reg Xa, Va, Da, Xb, Vb, Db);

wire reset_normal, clk_normal, clk;
wire Xa1, Va1, Da1, Xb1, Vb1, Db1;
wire Xa2, Va2, Da2, Xb2, Vb2, Db2;
wire Xa3, Va3, Da3, Xb3, Vb3, Db3;
wire Xa4, Va4, Da4, Xb4, Vb4, Db4;

clk_in_use create_clk_normal(clkin, reset_normal, clk_normal);
clk_in_use create_clk(clkin, reset, clk);
or (reset_normal, reset, ~normal);

mode_normal Normal(clk_normal, reset_normal , Xa1, Va1, Da1, Xb1, Vb1, Db1);
mode_night Night(clk, reset, Xa2, Va2, Da2, Xb2, Vb2, Db2);
mode_by_hand By_hand(button_a, button_b, Xa3, Va3, Da3, Xb3, Vb3, Db3);
blink blinkblink(clk, reset, Xa4, Va4, Da4, Xb4, Vb4, Db4);

always @(*)
	case({normal, night, by_hand})
		3'b100: begin 
			Xa = Xa1;
			Va = Va1;
			Da = Da1;
			Xb = Xb1;
			Vb = Vb1;
			Db = Db1;
		end
		3'b010: begin 
			Xa = Xa2;
			Va = Va2;
			Da = Da2;
			Xb = Xb2;
			Vb = Vb2;
			Db = Db2;
		end
		3'b001: begin 
			Xa = Xa3;
			Va = Va3;
			Da = Da3;
			Xb = Xb3;
			Vb = Vb3;
			Db = Db3;
		end
		default: begin 
			Xa = Xa4;
			Va = Va4;
			Da = Da4;
			Xb = Xb4;
			Vb = Vb4;
			Db = Db4;
		end
	endcase
endmodule 