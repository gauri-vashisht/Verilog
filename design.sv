module alu_gauri(
  input [7:0]a, //8 bit input a
  input [7:0]b, //8 bit input b
  input [3:0]s, //4 bit selection input
  output reg c, // carry flag
  output reg [7:0]y, //8 bit output y
  output reg z, //zero flag
  output reg v, //overflow flag
  output reg n //negative flag
);
  
  
    always @(*)
      begin
        y=0; v=0; c=0;z=0;n=0; //flags initialized to 0
        case(s)
          
          //Classical arithmetic operations
          4'b0000: 
            begin
            {c,y}=a+b;//addition 
            v=(~a[7]&~b[7]&y[7])|(a[7]&b[7]& ~y[7]);
            end
          4'b0001:
            begin
            {c,y}=a-b; //subtract
            v=(~a[7]&b[7]&y[7])|(a[7]&~b[7]&~y[7]);
            end
          4'b0010:
            y=a*b; //multiply
          4'b0011:
            y=a/b; //divide
               
          
          //Shift operations          
          4'b0100:
            begin
            c=a[7];
            y=a<<1; 
            end //leftshift
          4'b0101:
            begin
            c=a[0];
            y=a>>1; 
            end //rightshift
                 
          
          //Bitwise operations
          4'b0110:
            y=a&b; //AND
          4'b0111:
            y=a|b; //OR
          4'b1000:
            y=a^b; //XOR
          4'b1001:
            y=~(a^b); //XNOR
          4'b1010:
            y=~(a|b); //NOR
          4'b1011:
            y=~(a&b); //NAND
          
                    
          //Comparison operations
          4'b1100:
            y=(a>b)?8'b1:8'b0; //1 if A greater than B
          4'b1110:
            y=(a==b)?8'b1:8'b0; //1 if both equal
          
          default:
            y=8'b0;       
        endcase
        
          //Flag calculation
          z=(y==8'b0);
          n=y[7];
        
      end
endmodule                                     