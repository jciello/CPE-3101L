/*****************************
* File: 					ClockDivider.v
* Author:				Jevana Cielo C. Linga
* Class:					CPE 3101L
* Group/Schedule: 	Group 1 Fri 7:30 - 10:30 AM
* Description: 	Contains the circuit for Clock Divider
*****************************/
module DLC_Clk
	#(parameter BHz = 50000000, LHz = 2)
	(
		input wire Clock_in, nReset, Clk,
		output reg Clock_out
	);

	reg Div_out;
	reg [25:0] Count;
	wire Div;
	assign Div = (Count == (BHz/(LHz*2))- 1);
	
	always @(negedge Clock_in, negedge nReset)
	begin
		if(!nReset)begin
			Count <= 26'd0;
		end
		else if(Div) begin
					Count <= 26'd0;
		end
		else begin
					Count <= Count + 1;
		end
	end
	
	always @(negedge Clock_in, negedge nReset)
	begin
		if(!nReset)begin
			Div_out <= 1'b0;
		end
		else if(Div) begin
			Div_out <= !Clock_out;
		end
	end
	
	always @(*)
	begin 
		if(!Clk)begin
			Clock_out = Clock_in;
		end
		else begin
			Clock_out = Div_out;
		end
	end
endmodule
		