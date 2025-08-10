`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/03/2025 11:11:27 PM
// Design Name: 
// Module Name: traffic_light_fsm_tb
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


module traffic_light_fsm_tb();

reg clk, reset_n;
reg Sa, Sb;
wire Ga, Gb, Ya, Yb, Ra, Rb;

traffic_light_fsm uut0 (
    .clk(clk),
    .reset_n(reset_n),
    .Sa(Sa),
    .Sb(Sb),
    .Ga(Ga),
    .Ya(Ya),
    .Ra(Ra),
    .Gb(Gb),
    .Yb(Yb),
    .Rb(Rb)
);

localparam T = 10;

always
begin
    clk = 0;
    #(T/2);
    clk = 1;
    #(T/2);
end

initial
begin
    reset_n = 0;
    #2
    reset_n = 1;
    
    // no cars
    Sa = 0;
    Sb = 0;
    #80;
    
    // no cars at A, some cars at B
    Sa = 0;
    Sb = 1;
    #100;
    
    // some cars at both streets
    Sa = 1;
    Sb = 1;
    #300;
    
    // car appears at B, then no cars at either streets
    Sa = 0;
    Sb = 1;
    #20;
    Sa = 0;
    Sb = 0;
end
        

endmodule
