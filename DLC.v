//Jevana Cielo Linga
//Ma. Jullianna L. Maravillas

module DLC(
    input  wire CLK,
    input  wire nRESET,
    input  wire X,
    input  wire Y,
    input  wire LOCK,
    output reg  UNLOCK,
    output reg  GREEN
);
    // FSM states
    reg [3:0] current, next;

    localparam S0 = 4'd0,  // Start, waiting for X
               S1 = 4'd1,  // X detected
					S2 = 4'd2,  // X Zero detected
               S3 = 4'd3,  // Y detected
					S4 = 4'd4,  // Y zero detected
               S5 = 4'd5,  // X detected
					S6 = 4'd6,  // X zero detected
               S7 = 4'd7,  // X detected again
					S8 = 4'd8,  // X zero detected
               S9 = 4'd9,  // Y detected, unlocked
					S10 = 4'd10;

    // State register
    always @(negedge CLK or negedge nRESET) begin
        if (!nRESET)
            current <= S0;
        else if (LOCK)
            current <= S0;
        else
            current <= next;
    end

    // Next-state logic
    always @(*) begin
        case (current)
            S0: case ({X, Y}) //to X
							2'b10:  next <= S1;
							default: next <= S0;
					 endcase
            S1: case ({X, Y}) // X to zero
							2'b10:  next <= S1;
							2'b00:  next <= S2;
							2'b01:  next <= S3;
							default: next <= S0;
					endcase	
				S2: case ({X, Y}) // zero to Y
							2'b00:  next <= S2;
							2'b01:  next <= S3;
							default: next <= S0;
					endcase
            S3: case ({X, Y}) //Y to zero
							2'b01:  next <= S3;
							2'b00:  next <= S4;
							2'b10:  next <= S5;
							default: next <= S0;
					endcase	
				S4: case ({X, Y}) //zero to X
							2'b00:  next <= S4;
							2'b10:  next <= S5;
							default: next <= S0;
					endcase		
				S5: case ({X, Y}) //X to zero
							2'b10:  next <= S5;
							2'b00:  next <= S6;
							default: next <= S0;
					endcase				
				S6: case ({X, Y}) //zero to X
							2'b00:  next <= S6;
							2'b10:  next <= S7;
							default: next <= S0;
					endcase
            S7: case ({X, Y}) //X to zero
							2'b10:  next <= S7;
							2'b00:  next <= S8;
							2'b01:  next <= S9;
							default: next <= S0;
					endcase
            S8: case ({X, Y}) //zero to Y
							2'b00:  next <= S8;
							2'b01:  next <= S9;
							default: next <= S0;
					endcase
            S9, S10: case ({X, Y}) //Y  to zero
							2'b01:  next <= S10;
							default: next <= S0;
					endcase		
				default: next <= S0;
        endcase
    end
	 
	 always @(*) begin
        UNLOCK = 1'b0;
        GREEN  = 1'b0;

        case (current)
            S9: begin
						UNLOCK <= 1'b1;
						GREEN <= 1'b1;
					end
            S10: begin
						UNLOCK <= 1'b1;
						GREEN <= 1'b0;
					end
        endcase
    end

endmodule
