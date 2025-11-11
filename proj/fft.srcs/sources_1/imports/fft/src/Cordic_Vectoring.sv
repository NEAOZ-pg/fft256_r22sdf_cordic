
/*
Cordic_Vectoring # (
    .ITERATION (),
    .WIDTH ()    // make sure it won't overflow. (5q10, ITERATION up to 15)
) (
    .clk (),
    .isInValid (),
    .inX (), // signExtend first!
    .inY (),

    .isOutValid (),
    .outX (),
    .outY ()
);
*/

module Cordic_Vectoring # (
    parameter ITERATION = 0,
    parameter WIDTH = 20    // make sure it won't overflow. (5q10, ITERATION up to 15)
) (
    input clk,
    input isInValid,
    input logic signed [WIDTH-1: 0] inX, // signExtend first!
    input logic signed [WIDTH-1: 0] inY,

    output logic isOutValid,
    output logic signed [WIDTH-1: 0] outX,
    output logic signed [WIDTH-1: 0] outY
);

    always_ff @(posedge clk) begin
        isOutValid <= isInValid;
    end

    always_ff @(posedge clk) begin
        if (inY[WIDTH-1] == 0) begin
            outX <= inX + (inY >>> ITERATION);
            outY <= inY - (inX >>> ITERATION);
        end
        else begin
            outX <= inX - (inY >>> ITERATION);
            outY <= inY + (inX >>> ITERATION);
        end
    end

endmodule
