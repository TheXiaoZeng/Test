`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/03/2025 10:50:02 PM
// Design Name: 
// Module Name: traffic_light_fsm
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


module traffic_light_fsm(
    input clk, reset_n,
    input Sa, Sb,         // street A (main) and street B
    output reg Ga, Ya, Ra,    // traffic ligths for street A
    output reg Gb, Yb, Rb     // traffic ligths for street B
    );
    
    localparam s0 = 0, s1 = 1, s2 = 2, s3 = 3,
               s4 = 4, s5 = 5, s6 = 6, s7 = 7,
               s8 = 8, s9 = 9, s10 = 10, s11 = 11,
               s12 = 12;
    
    reg [3:0] state_reg, state_next;
    
    always @(posedge clk, negedge reset_n)
    begin
        if (!reset_n)
            state_reg <= 0;
        else
            state_reg <= state_next;
    end
    
    always @(*)
    begin
        state_next = state_reg;
        case(state_reg)
            s0, s1, s2, s3, s4, s6, s7, s8, s9, s10: state_next = state_reg + 1;
            s5: if (~Sb) state_next = s5;
                else state_next = s6;
            s11: if (~Sa & Sb) state_next = s11;
                else if (Sa | ~Sb) state_next = s12;
            s12: state_next = s0; 
            default: state_next = s0;
        endcase
    end
    
    always @(*)
    begin
        Ra = 0;
        Ya = 0;
        Ga = 0;
        Rb = 0;
        Yb = 0;
        Gb = 0;
        case(state_reg)
            s0, s1, s2, s3, s4, s5:
                begin
                    Ga = 1;
                    Rb = 1;
                end
            s6:
                begin
                    Ya = 1;
                    Rb = 1;
                end
            s7, s8, s9, s10, s11:
                begin
                    Ra = 1;
                    Gb = 1;
                end
            s12:
                begin
                    Ra = 1;
                    Yb = 1;
                end
        endcase
    end
    
endmodule
