//Jevana Cielo Linga
//Ma. Jullianna L. Maravillas

module DLC_top #(
    parameter BHz = 50000000,  // Base clock frequency = 100 MHz
    parameter LHz = 2
)(
	 input  wire CLK,
    input  wire nRESET,
    input  wire X,
    input  wire Y,
    input  wire LOCK,
    output wire  UNLOCK,
    output wire  GREEN
);

wire Clk_en;
assign Clk_en = 1'b1;
wire Clk_out;
DLC_Clk #(BHz, LHz) CD1 (.Clock_in(CLK), .nReset(nRESET), .Clk(Clk_en), .Clock_out(Clk_out));

DLC DLC1 (.CLK(Clk_out), .nRESET(nRESET), .X(X), .Y(Y), .LOCK(LOCK), .UNLOCK(UNLOCK), .GREEN(GREEN));

endmodule
