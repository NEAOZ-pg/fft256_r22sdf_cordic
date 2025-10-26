`define IGNORE_BUTTERFLY_FRONT_OVERFLOW


/*
fft256 #(
    .FFTPOINTS (),
    .INWIDTH (),
    .OUTWIDTH (),

    .TWIDDLEWIDTHLAYER0 (),
    .TWIDDLEWIDTHLAYER1 (),
    .TWIDDLEWIDTHLAYER2 (),
    .TWIDDLEWIDTHLAYER3 (),

    .PLACEHOLDER (0)
) (
    .clk(),
    .reset(),

    .inDataReal(),
    .inDataImag(),
    .isStart(),

    .vTwiddleLayer0Real(),
    .vTwiddleLayer0Imag(),
    .outShiftLayer0(),

    .vTwiddleLayer1Real(),
    .vTwiddleLayer1Imag(),
    .outShiftLayer1(),

    .vTwiddleLayer2Real(),
    .vTwiddleLayer2Imag(),
    .outShiftLayer2(),

    .vTwiddleLayer3Real(),
    .vTwiddleLayer3Imag(),
    .outShiftLayer3(),

    .outData()
);
*/

module fft256 #(
    parameter FFTPOINTS = 256,
    parameter INWIDTH = 16,
    parameter OUTWIDTH = 32,

    parameter TWIDDLEWIDTHLAYER0 = 16,
    parameter TWIDDLEWIDTHLAYER1 = 12,
    parameter TWIDDLEWIDTHLAYER2 = 8,
    parameter TWIDDLEWIDTHLAYER3 = 1,

    parameter PLACEHOLDER = 0
) (
    input clk,
    input reset,

    input [INWIDTH: 0] inDataReal,
    input [INWIDTH: 0] inDataImag,
    input isStart,

    input [TWIDDLEWIDTHLAYER0-1: 0] vTwiddleLayer0Real[FFTPOINTS],
    input [TWIDDLEWIDTHLAYER0-1: 0] vTwiddleLayer0Imag[FFTPOINTS],
    input [TWIDDLEWIDTHLAYER0-1: 0] outShiftLayer0,

    input [TWIDDLEWIDTHLAYER1-1: 0] vTwiddleLayer1Real[FFTPOINTS/4],
    input [TWIDDLEWIDTHLAYER1-1: 0] vTwiddleLayer1Imag[FFTPOINTS/4],
    input [TWIDDLEWIDTHLAYER1-1: 0] outShiftLayer1,

    input [TWIDDLEWIDTHLAYER2-1: 0] vTwiddleLayer2Real[FFTPOINTS/16],
    input [TWIDDLEWIDTHLAYER2-1: 0] vTwiddleLayer2Imag[FFTPOINTS/16],
    input [TWIDDLEWIDTHLAYER2-1: 0] outShiftLayer2,

    input [TWIDDLEWIDTHLAYER3-1: 0] vTwiddleLayer3Real[FFTPOINTS/64],
    input [TWIDDLEWIDTHLAYER3-1: 0] vTwiddleLayer3Imag[FFTPOINTS/64],
    input [TWIDDLEWIDTHLAYER3-1: 0] outShiftLayer3,

    output reg outData
);

    parameter FFTADDR = $clog2(FFTPOINTS);

// region

    /* save the input in buf */
    reg [INWIDTH-1: 0] vBufInDataReal[FFTPOINTS];
    reg [INWIDTH-1: 0] vBufInDataImag[FFTPOINTS];
    reg [FFTADDR-1: 0] headBufInData;

    always_ff @(posedge clk) begin
        if (reset || isStart) begin
            headBufInData <= 1;
            vBufInDataReal[0] <= inDataReal;
            vBufInDataImag[0] <= inDataImag;
        end
        else begin
            headBufInData <= headBufInData + 1;
            vBufInDataReal[headBufInData] <= inDataReal;
            vBufInDataImag[headBufInData] <= inDataImag;
        end
    end

    /* transfer the saved input for process */
    reg [INWIDTH-1: 0] vInLayer0Real[FFTPOINTS];
    reg [INWIDTH-1: 0] vInLayer0Imag[FFTPOINTS];
    reg isLayer0InDataReady;

    always_ff @(posedge clk) begin
        if (headBufInData == 0) begin
            for (int i = 0; i < FFTPOINTS; i++) begin
                vInLayer0Real[i] <= vBufInDataReal[i];
                vInLayer0Imag[i] <= vBufInDataImag[i];
            end
            isLayer0InDataReady <= 1;
        end
        else begin
            isLayer0InDataReady <= 0;
        end
    end

// endregion

    /* butterfly of the first layer 256 -> 64 */
    reg [OUTWIDTH-1: 0] vOutLayer0Real[FFTPOINTS];
    reg [OUTWIDTH-1: 0] vOutLayer0Imag[FFTPOINTS];
    reg [FFTADDR-1: 0] headOutLayer0;

    Butterfly # (
        .INWIDTH (INWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .FFTPOINTS (FFTPOINTS),
        .LAYERPOINTS (256),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER0)
    ) butterflyLayer0 (
        .clk (clk),
        .vInLayerReal (vInLayer0Real),
        .vInLayerImag (vInLayer0Imag),
        .isLayerInDataReady (isLayer0InDataReady),

        .vTwiddleReal (vTwiddleLayer0Real),
        .vTwiddleImag (vTwiddleLayer0Imag),
        .outShift (outShiftLayer0),

        .vOutLayerReal (vOutLayer0Real),
        .vOutLayerImag (vOutLayer0Imag),
        .headOutLayer (headOutLayer0)
    );

    /* butterfly of the second layer 64 -> 16 */
    reg [OUTWIDTH-1: 0] vOutLayer1Real[FFTPOINTS];
    reg [OUTWIDTH-1: 0] vOutLayer1Imag[FFTPOINTS];
    reg [FFTADDR-1: 0] headOutLayer1;

    Butterfly # (
        .INWIDTH (OUTWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .FFTPOINTS (FFTPOINTS),
        .LAYERPOINTS (64),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER1)
    ) butterflyLayer1 (
        .clk (clk),
        .vInLayerReal (vOutLayer0Real),
        .vInLayerImag (vOutLayer0Imag),
        .isLayerInDataReady (headOutLayer0 == 64),

        .vTwiddleReal (vTwiddleLayer1Real),
        .vTwiddleImag (vTwiddleLayer1Imag),
        .outShift (outShiftLayer1),

        .vOutLayerReal (vOutLayer1Real),
        .vOutLayerImag (vOutLayer1Imag),
        .headOutLayer (headOutLayer1)
    );

    /* butterfly of the third layer 16 -> 4 */
    reg [OUTWIDTH-1: 0] vOutLayer2Real[FFTPOINTS];
    reg [OUTWIDTH-1: 0] vOutLayer2Imag[FFTPOINTS];
    reg [FFTADDR-1: 0] headOutLayer2;

    Butterfly # (
        .INWIDTH (OUTWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .FFTPOINTS (FFTPOINTS),
        .LAYERPOINTS (16),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER2)
    ) butterflyLayer2 (
        .clk (clk),
        .vInLayerReal (vOutLayer1Real),
        .vInLayerImag (vOutLayer1Imag),
        .isLayerInDataReady (headOutLayer1 == 16),

        .vTwiddleReal (vTwiddleLayer2Real),
        .vTwiddleImag (vTwiddleLayer2Imag),
        .outShift (outShiftLayer2),

        .vOutLayerReal (vOutLayer2Real),
        .vOutLayerImag (vOutLayer2Imag),
        .headOutLayer (headOutLayer2)
    );

    /* butterfly of the third layer 4 -> 1 */
    reg [OUTWIDTH-1: 0] vOutLayer3Real[FFTPOINTS];
    reg [OUTWIDTH-1: 0] vOutLayer3Imag[FFTPOINTS];
    reg [FFTADDR-1: 0] headOutLayer3;

    Butterfly # (
        .INWIDTH (OUTWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .FFTPOINTS (FFTPOINTS),
        .LAYERPOINTS (4),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER3)
    ) butterflyLayer3 (
        .clk (clk),
        .vInLayerReal (vOutLayer2Real),
        .vInLayerImag (vOutLayer2Imag),
        .isLayerInDataReady (headOutLayer2 == 4),

        .vTwiddleReal (vTwiddleLayer3Real),
        .vTwiddleImag (vTwiddleLayer3Imag),
        .outShift (outShiftLayer3),

        .vOutLayerReal (vOutLayer3Real),
        .vOutLayerImag (vOutLayer3Imag),
        .headOutLayer (headOutLayer3)
    );


endmodule

/*
Butterfly # (
    .INWIDTH (),
    .OUTWIDTH (),

    .FFTPOINTS (),
    .LAYERPOINTS (),
    .TWIDDLEWIDTH () // sign 0q15
) butterflyLayer0 (
    .clk (clk),
    .vInLayerReal (vInLayer0Real),
    .vInLayerImag (vInLayer0Imag),
    .isLayerInDataReady (),

    .vTwiddleReal (),
    .vTwiddleImag (),
    .outShift (),

    .vOutLayerReal (),
    .vOutLayerImag (),
    .headOutLayer ()
);
*/

module Butterfly #(
    parameter INWIDTH = 16,
    parameter OUTWIDTH = 32,

    parameter FFTPOINTS = 256,
    parameter LAYERPOINTS = 256,
    parameter TWIDDLEWIDTH = 16, // sign 0q15

    parameter SHIFTADDR = $clog2(TWIDDLEWIDTH),
    parameter FFTADDR = $clog2(FFTPOINTS)
) (
    input clk,
    input signed [INWIDTH-1: 0] vInLayerReal[FFTPOINTS],
    input signed [INWIDTH-1: 0] vInLayerImag[FFTPOINTS],
    input isLayerInDataReady,

    input signed [TWIDDLEWIDTH-1: 0] vTwiddleReal[LAYERPOINTS],
    input signed [TWIDDLEWIDTH-1: 0] vTwiddleImag[LAYERPOINTS],
    input signed [TWIDDLEWIDTH-1: 0] outShift,

    output reg signed [OUTWIDTH-1: 0] vOutLayerReal[FFTPOINTS],
    output reg signed [OUTWIDTH-1: 0] vOutLayerImag[FFTPOINTS],
    output reg [FFTADDR-1: 0] headOutLayer
);

    /* local parameter */
    // parameter FFTADDR = $clog2(FFTPOINTS);
    parameter HALFLAYERPOINTS = LAYERPOINTS / 2;
    parameter ONEQUARTERLAYERPOINTS = LAYERPOINTS / 4;
    parameter THREEQUARTERLAYERPOINTS = 3 * LAYERPOINTS / 4;

    /* front part: without MUL */
    reg signed [INWIDTH-1: 0] vBufLayerReal[FFTPOINTS];
    reg signed [INWIDTH-1: 0] vBufLayerImag[FFTPOINTS];
    reg [FFTADDR-1: 0] headBufLayer;

    always_ff @(posedge clk) begin
        if (isLayerInDataReady) begin
            headBufLayer <= 1;
        end
        else begin
            headBufLayer <= headBufLayer + 1;
        end
    end

    /* front part: operation */
    always_ff @(posedge clk) begin
        logic [INWIDTH-1: 0] aReal;
        logic [INWIDTH-1: 0] bReal;
        logic [INWIDTH-1: 0] aImag;
        logic [INWIDTH-1: 0] bImag;
        logic [INWIDTH: 0] oReal;
        logic [INWIDTH: 0] oImag;

        logic [INWIDTH-1: 0] region;
        region = headBufLayer & (LAYERPOINTS-1);
        if (region < HALFLAYERPOINTS) begin
            aReal = vInLayerReal[headBufLayer];
            bReal = vInLayerReal[headBufLayer + HALFLAYERPOINTS];
            aImag = vInLayerImag[headBufLayer];
            bImag = vInLayerImag[headBufLayer + HALFLAYERPOINTS];
        end
        else if (region < THREEQUARTERLAYERPOINTS) begin
            aReal = vInLayerReal[headBufLayer - HALFLAYERPOINTS];
            bReal = -vInLayerReal[headBufLayer];
            aImag = vInLayerImag[headBufLayer - HALFLAYERPOINTS];
            bImag = -vInLayerImag[headBufLayer];
        end
        else begin
            aReal = vInLayerImag[headBufLayer - HALFLAYERPOINTS];
            bReal = -vInLayerImag[headBufLayer];
            aImag = -vInLayerReal[headBufLayer - HALFLAYERPOINTS];
            bImag = vInLayerReal[headBufLayer];
        end

        oReal = aReal + bReal;
        oImag = aImag + bImag;

        `ifdef IGNORE_BUTTERFLY_FRONT_OVERFLOW
           vBufLayerReal[headBufLayer] <= oReal[INWIDTH-1: 0];
           vBufLayerImag[headBufLayer] <= oImag[INWIDTH-1: 0];
        `else
           vBufLayerReal[headBufLayer] <= oReal[INWIDTH: 1];
           vBufLayerImag[headBufLayer] <= oImag[INWIDTH: 1];
        `endif
    end

    /* rear part: with MUL */


    always_ff @(posedge clk) begin
        if (headBufLayer == HALFLAYERPOINTS) begin
            headOutLayer <= 1;
        end
        else begin
            headOutLayer <= headOutLayer + 1;
        end
    end

    /* rear part: operation */
    always_ff @(posedge clk) begin
        logic signed [INWIDTH-1: 0] aReal;
        logic signed [INWIDTH-1: 0] bReal;
        logic signed [INWIDTH-1: 0] aImag;
        logic signed [INWIDTH-1: 0] bImag;

        logic signed [INWIDTH: 0] tmpReal;
        logic signed [INWIDTH: 0] tmpImag;
        logic signed [INWIDTH+TWIDDLEWIDTH: 0] outReal;
        logic signed [INWIDTH+TWIDDLEWIDTH: 0] outImag;
        logic signed [OUTWIDTH-1: 0] outRealShift;
        logic signed [OUTWIDTH-1: 0] outImagShift;

        logic [INWIDTH-1: 0] region;
        region = headOutLayer & (LAYERPOINTS-1);
        if (region < ONEQUARTERLAYERPOINTS) begin
            aReal = vBufLayerReal[headOutLayer];
            bReal = vBufLayerReal[headOutLayer + ONEQUARTERLAYERPOINTS];
            aImag = vBufLayerImag[headOutLayer];
            bImag = vBufLayerImag[headOutLayer + ONEQUARTERLAYERPOINTS];
        end
        else if (region < HALFLAYERPOINTS) begin
            aReal = vBufLayerReal[headOutLayer - ONEQUARTERLAYERPOINTS];
            bReal = -vBufLayerReal[headOutLayer];
            aImag = vBufLayerImag[headOutLayer - ONEQUARTERLAYERPOINTS];
            bImag = -vBufLayerImag[headOutLayer];
        end
        else if (region < THREEQUARTERLAYERPOINTS) begin
            aReal = vBufLayerReal[headOutLayer];
            bReal = vBufLayerReal[headOutLayer + ONEQUARTERLAYERPOINTS];
            aImag = vBufLayerImag[headOutLayer];
            bImag = vBufLayerImag[headOutLayer + ONEQUARTERLAYERPOINTS];
        end
        else begin
            aReal = vBufLayerReal[headOutLayer - ONEQUARTERLAYERPOINTS];
            bReal = -vBufLayerReal[headOutLayer];
            aImag = vBufLayerImag[headOutLayer - ONEQUARTERLAYERPOINTS];
            bImag = -vBufLayerImag[headOutLayer];
        end

        tmpReal = aReal + bReal;
        tmpImag = aImag + bImag;

        if (LAYERPOINTS == 4) begin
            outReal = $signed(tmpReal[INWIDTH: 1]) * $unsigned(vTwiddleReal[headOutLayer&(LAYERPOINTS-1)]) - $signed(tmpImag[INWIDTH: 1]) * $unsigned(vTwiddleImag[headOutLayer&(LAYERPOINTS-1)]);
            outImag = $signed(tmpReal[INWIDTH: 1]) * $unsigned(vTwiddleImag[headOutLayer&(LAYERPOINTS-1)]) + $signed(tmpImag[INWIDTH: 1]) * $unsigned(vTwiddleReal[headOutLayer&(LAYERPOINTS-1)]);
        end
        else begin
            outReal = $signed(tmpReal[INWIDTH: 1]) * $signed(vTwiddleReal[headOutLayer&(LAYERPOINTS-1)]) - $signed(tmpImag[INWIDTH: 1]) * $signed(vTwiddleImag[headOutLayer&(LAYERPOINTS-1)]);
            outImag = $signed(tmpReal[INWIDTH: 1]) * $signed(vTwiddleImag[headOutLayer&(LAYERPOINTS-1)]) + $signed(tmpImag[INWIDTH: 1]) * $signed(vTwiddleReal[headOutLayer&(LAYERPOINTS-1)]);
        end

        outRealShift = outReal >>> outShift;
        outImagShift = outImag >>> outShift;

        if (headOutLayer==128 && LAYERPOINTS==16) begin
            $display("%d aReal = %d, bReal = %d, aImag = %d, bImag = %d, tmpReal = %d shift = %d, tmpImag = %d shift = %d, vTwiddleReal = %d, vTwiddleImag = %d, outReal = %d, shift = %d\n",
                headOutLayer, aReal, bReal, aImag, bImag,
                tmpReal, $signed(tmpReal[INWIDTH: 1]),
                tmpImag, $signed(tmpImag[INWIDTH: 1]),
                vTwiddleReal[headOutLayer&(LAYERPOINTS-1)], vTwiddleImag[headOutLayer&(LAYERPOINTS-1)],
                outReal, outRealShift);
        end

        vOutLayerReal[headOutLayer] <= outRealShift;
        vOutLayerImag[headOutLayer] <= outImagShift;
    end

endmodule
