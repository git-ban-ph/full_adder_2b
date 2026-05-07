/*========================
			HALF-ADDER
 =========================
 Description:
	This is a half-adder ysing behavorial modeling
	
 Design Engineer:
	Axel Nazir M. Belnas
	
 Date:
	7 May 2026
 -------------------------------------------------*/
 
 module half_adder(A,B,sum,carry);
	//ports
	input A;
	input B;
	output reg sum;
	output reg carry;
	
	//half-adder
	always @(A,B)begin
		case({A,B})
			2'b00:  {carry,sum} = 2'b00;
			2'b01:  {carry,sum} = 2'b01;
			2'b10:  {carry,sum} = 2'b01;
			2'b11:  {carry,sum} = 2'b10;
			default: {carry,sum} = 2'b00;
		endcase
	
	end
 
 
 endmodule