//Jevana Cielo Linga
//Ma. Jullianna L. Maravillas

`timescale 1 ns/1 ps

module tb_DLC;

    // Testbench signals
    reg CLK;
    reg nRESET;
    reg X;
    reg Y;
    reg LOCK;
    wire UNLOCK;
    wire GREEN;
		
	 localparam BHz = 2, LHz = 1;
    // Instantiate DUT
    DLC_top #(BHz, LHz) UUT (.CLK(CLK), .nRESET(nRESET), .X(X), .Y(Y), .LOCK(LOCK), .UNLOCK(UNLOCK), .GREEN(GREEN));

    // Base clock: 50 MHz (20 ns period)
    initial 
		CLK = 0;
    always 
		#2.5 CLK = !CLK;

    // Test sequence
    initial begin
        // Initialize
		  $display("Simulation begins");
        X = 0; Y = 0; LOCK = 0; nRESET = 0; #3
		  
		  nRESET = 1; #20

        $display("Correct Sequence: X Y X X Y");
			X = 1; Y = 0; #20
			X = 0; Y = 0; #20
			X = 0; Y = 1; #20
			X = 0; Y = 0; #20
			X = 1; Y = 0; #20
			X = 0; Y = 0; #20
			X = 1; Y = 0; #20
			X = 0; Y = 0; #20
			X = 0; Y = 1; #20
			X = 0; Y = 1; #20
			X = 0; Y = 0; #20
		
			$display("Locked");
			LOCK = 1; #25
			LOCK = 0; #4
			
			$display("Incorrect Sequence: Y Y X X Y");
			X = 0; Y = 1; #20
			X = 0; Y = 0; #20
			X = 0; Y = 1; #20
			X = 0; Y = 0; #20
			X = 1; Y = 0; #20
			X = 0; Y = 0; #20
			X = 1; Y = 0; #20
			X = 0; Y = 0; #20
			X = 0; Y = 1; #20
			
			$display("Incomplete Correct Sequence:");
			X = 1; Y = 0; #20
			X = 0; Y = 0; #20
			X = 0; Y = 1; #20
			X = 0; Y = 0; #20
			X = 1; Y = 0; #20
			X = 0; Y = 0; #20
			
			$display("Reset");
			nRESET = 0; #12

        // Finish
        $display("Simulation finished at %0d ns", $time);
        $stop;
    end
	 
	 always @(nRESET, X, Y, LOCK)
			$display("Time=%0t  X=%b  Y=%b  Unlock=%b	  Green=%b", $time, X, Y, UNLOCK, GREEN);
		always @(negedge CLK)
			$display("Time=%0t  X=%b  Y=%b  Unlock=%b	  Green=%b", $time, X, Y, UNLOCK, GREEN);

endmodule
