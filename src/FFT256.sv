`define IGNORE_BUTTERFLY_FRONT_OVERFLOW


/*
FFT256 #(
    .FFTPOINTS (),
    .INWIDTH (),
    .OUTWIDTH (),

    .TWIDDLEWIDTHLAYER0 (),
    .TWIDDLEWIDTHLAYER1 (),
    .TWIDDLEWIDTHLAYER2 (),

    .outShiftLayer0 (),
    .outShiftLayer1 (),
    .outShiftLayer2 (),

    .PLACEHOLDER (0)
) (
    .clk (),
    .reset (),

    .inDataReal (),
    .inDataImag (),
    .isInValid (),

    .vTwiddleLayer0Factors (),
    .vTwiddleLayer1Factors (),
    .vTwiddleLayer2Factors (),

    .outDataReal ()
    .outDataImag ()
);
*/

module FFT256 #(
    parameter FFTPOINTS = 256,
    parameter INWIDTH = 16,
    parameter OUTWIDTH = 32,

    parameter TWIDDLEWIDTHLAYER0 = 16,
    parameter TWIDDLEWIDTHLAYER1 = 12,
    parameter TWIDDLEWIDTHLAYER2 = 8,

    parameter outShiftLayer0 = 11,
    parameter outShiftLayer1 = 7,
    parameter outShiftLayer2 = 0,

    parameter PLACEHOLDER = 0
) (
    input clk,
    input reset,

    input [INWIDTH-1: 0] inDataReal,
    input [INWIDTH-1: 0] inDataImag,
    input isInValid,

    input [TWIDDLEWIDTHLAYER0-1: 0] vTwiddleLayer0Factors[FFTPOINTS/4+1],
    input [TWIDDLEWIDTHLAYER1-1: 0] vTwiddleLayer1Factors[FFTPOINTS/16+1],
    input [TWIDDLEWIDTHLAYER2-1: 0] vTwiddleLayer2Factors[FFTPOINTS/64+1],

    output logic [OUTWIDTH-1: 0] outDataReal,
    output logic [OUTWIDTH-1: 0] outDataImag
);

    parameter FFTADDR = $clog2(FFTPOINTS);

    /* butterfly of the first layer 256 -> 64 */
    logic [OUTWIDTH-1: 0] outLayer0Real;
    logic [OUTWIDTH-1: 0] outLayer0Imag;

    parameter LAYER0POINTS = 256;

    Butterfly # (
        .INWIDTH (INWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .LAYERPOINTS (LAYER0POINTS),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER0),
        .outShift (outShiftLayer0)
    ) butterflyLayer0 (
        .clk (clk),
        .reset (reset),
        .inReal (inDataReal),
        .inImag (inDataImag),
        .isInValid (isInValid),

        .vTwiddleFactors (vTwiddleLayer0Factors),

        .outReal (outLayer0Real),
        .outImag (outLayer0Imag)
    );

    /* butterfly of the second layer 64 -> 16 */
    logic [OUTWIDTH-1: 0] outLayer1Real;
    logic [OUTWIDTH-1: 0] outLayer1Imag;

    parameter LAYER1POINTS = 64;

    Butterfly # (
        .INWIDTH (OUTWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .LAYERPOINTS (LAYER1POINTS),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER1),
        .outShift (outShiftLayer1)
    ) butterflyLayer1 (
        .clk (clk),
        .reset (reset),
        .inReal (outLayer0Real),
        .inImag (outLayer0Imag),
        .isInValid (isInValid),

        .vTwiddleFactors (vTwiddleLayer1Factors),

        .outReal (outLayer1Real),
        .outImag (outLayer1Imag)
    );

    /* butterfly of the third layer 16 -> 4 */
    logic [OUTWIDTH-1: 0] outLayer2Real;
    logic [OUTWIDTH-1: 0] outLayer2Imag;

    parameter LAYER2POINTS = 16;

    Butterfly # (
        .INWIDTH (OUTWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .LAYERPOINTS (LAYER2POINTS),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER2),
        .outShift (outShiftLayer2)
    ) butterflyLayer2 (
        .clk (clk),
        .reset (reset),
        .inReal (outLayer1Real),
        .inImag (outLayer1Imag),
        .isInValid (isInValid),

        .vTwiddleFactors (vTwiddleLayer2Factors),

        .outReal (outLayer2Real),
        .outImag (outLayer2Imag)
    );

    /* butterfly of the third layer 4 -> 1 */
    // logic [OUTWIDTH-1: 0] outLayer3Real;
    // logic [OUTWIDTH-1: 0] outLayer3Imag;

    parameter LAYER3POINTS = 4;

    ButterflyLastLayer # (
        .INWIDTH (OUTWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .LAYERPOINTS (LAYER3POINTS)
    ) butterflyLayer3 (
        .clk (clk),
        .reset (reset),
        .inReal (outLayer2Real),
        .inImag (outLayer2Imag),
        .isInValid (isInValid),

        .outReal (outDataReal),
        .outImag (outDataImag)
    );


    /* debug port */
    // logic isHalfDataIn;
    // assign isHalfDataIn = headBufInData == FFTPOINTS / 2;
    // logic islayer0Done;
    // assign isLayer0Done = headOutLayer0 == 0;
    // logic islayer1Done;
    // assign isLayer1Done = headOutLayer1 == 0;
    // logic islayer2Done;
    // assign isLayer2Done = headOutLayer2 == 0;
    // logic islayer3Done;
    // assign isLayer3Done = headOutLayer3 == 0;

endmodule
