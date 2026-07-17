
module Adder #(parameter N=8) (
    input logic [N-1:0] x,y,
    input logic c_in,
    output logic [N-1:0] s,
    output logic c_out
    );
    
   logic [N:0] c;
   logic [N-1:0]g,p,gg,pp;
   assign g = x & y;
   assign p = x | y;
   
   prefix #(N) prefix_cell(g,p,gg,pp);
   
   assign c[0] = c_in;
   assign c[N:1] = gg | pp & {N{c[0]}};
   assign s = x ^ y ^ c[N-1:0] ;
   assign c_out = c[N]; 
endmodule
