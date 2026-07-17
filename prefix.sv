`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/15/2026 02:17:01 PM
// Design Name: 
// Module Name: prefix
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module prefix #(parameter N = 8)(
    input logic [N-1:0] g,p,
    output logic [N-1:0] gg,pp
    );
    
    localparam M = N/2;
    
    genvar i;
    generate 
    if (N == 1) begin 
    assign gg = g;
    assign pp = p;
    end
    else begin
    logic [M-1:0] g_high,p_high,g_low,p_low;
    prefix #(M) high_prefix(g[N-1:M],p[N-1:M],g_high,p_high);
    prefix #(M) low_prefix(g[M-1:0],p[M-1:0],g_low,p_low);
    
    // Merge
    assign gg[M-1:0] = g_low;
    assign pp[M-1:0] = p_low;
    
    for (i=0; i<M ; i++)
    merge merge_cell(g_high[i],p_high[i],g_low[M-1],p_low[M-1],gg[M+i],pp[M+i]);  
    end
    endgenerate
endmodule
