
/*
Cordic_Sqrt # (
    .ITERATION (),
    .WIDTH (),
    .Q_CORDIC ()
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

module Cordic_Sqrt # (
    parameter ITERATION = 16,
    parameter WIDTH = 24,
    parameter Q_CORDIC = 8
) (
    input clk,
    input isInValid,
    input [WIDTH-1: 0] inX, // signExtend first!
    input [WIDTH-1: 0] inY,

    output logic isOutValid,
    output logic [WIDTH-1 + Q_CORDIC: 0] outX,
    output logic [WIDTH-1 + Q_CORDIC: 0] outY
);

    parameter unsigned [Q_CORDIC-1: 0] Q_CORDIC_K = 155; // q8

    logic vIsInValid[ITERATION];
    logic vIsOutValid[ITERATION];

    logic [WIDTH-1: 0] vInX[ITERATION];
    logic [WIDTH-1: 0] vInY[ITERATION];
    logic [WIDTH-1: 0] vOutX[ITERATION];
    logic [WIDTH-1: 0] vOutY[ITERATION];

    always_comb begin
        vIsInValid[0] = isInValid;
        vInX[0] = inX;
        vInY[0] = inY;
        for (int i = 1; i < ITERATION; i++) begin
            vIsInValid[i] = vIsOutValid[i-1];
            vInX[i] = vOutX[i-1];
            vInY[i] = vOutY[i-1];
        end
    end

    generate
        for (genvar i = 0; i < ITERATION; i++) begin
            Cordic_Vectoring # (
                .ITERATION (i),
                .WIDTH (WIDTH)    // make sure it won't overflow. (5q10, ITERATION up to 15)
            ) u_Cordic_Vectoring (
                .clk (clk),
                .isInValid (vIsInValid[i]),
                .inX (vInX[i]), // signExtend first!
                .inY (vInY[i]),

                .isOutValid (vIsOutValid[i]),
                .outX (vOutX[i]),
                .outY (vOutY[i])
            );
        end
    endgenerate

    always_ff @(posedge clk) begin
        isOutValid <= vIsOutValid[ITERATION-1];
        outX <= $signed(vOutX[ITERATION-1]) * $unsigned(Q_CORDIC_K);
        // outY <= $signed(vOutY[ITERATION-1]) * $unsigned(Q_CORDIC_K);
    end

endmodule