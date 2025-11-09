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

    .vTwiddleLayer0Factors(),
    .outShiftLayer0(),

    .vTwiddleLayer1Factors(),
    .outShiftLayer1(),

    .vTwiddleLayer2Factors(),
    .outShiftLayer2(),

    .vTwiddleLayer3Factors(),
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

    input [TWIDDLEWIDTHLAYER0-1: 0] vTwiddleLayer0Factors[FFTPOINTS/4+1],
    input [TWIDDLEWIDTHLAYER0-1: 0] outShiftLayer0,

    input [TWIDDLEWIDTHLAYER1-1: 0] vTwiddleLayer1Factors[FFTPOINTS/16+1],
    input [TWIDDLEWIDTHLAYER1-1: 0] outShiftLayer1,

    input [TWIDDLEWIDTHLAYER2-1: 0] vTwiddleLayer2Factors[FFTPOINTS/64+1],
    input [TWIDDLEWIDTHLAYER2-1: 0] outShiftLayer2,

    input [TWIDDLEWIDTHLAYER3-1: 0] vTwiddleLayer3Factors[FFTPOINTS/256+1],
    input [TWIDDLEWIDTHLAYER3-1: 0] outShiftLayer3,

    output reg outData
);

    parameter FFTADDR = $clog2(FFTPOINTS);

// region

    /* save the input in buf */
    reg [INWIDTH-1: 0] vBufInDataReal[FFTPOINTS/2];
    reg [INWIDTH-1: 0] vBufInDataImag[FFTPOINTS/2];
    reg [FFTADDR-1: 0] headBufInData;

    reg [INWIDTH-1: 0] vInLayer0Real[FFTPOINTS];
    reg [INWIDTH-1: 0] vInLayer0Imag[FFTPOINTS];

    always_ff @(posedge clk) begin
        if (reset || isStart) begin
            headBufInData <= 1;
            vBufInDataReal[0] <= inDataReal;
            vBufInDataImag[0] <= inDataImag;
        end
        else begin
            headBufInData <= headBufInData + 1;
            if (headBufInData < FFTPOINTS / 2) begin
                vBufInDataReal[headBufInData] <= inDataReal;
                vBufInDataImag[headBufInData] <= inDataImag;
            end
            else begin
                // directly write into vInLayer0
                vInLayer0Real[headBufInData] <= inDataReal;
                vInLayer0Imag[headBufInData] <= inDataImag;
            end
        end
    end

    /* transfer the saved input for process */

    always_ff @(posedge clk) begin
        if (headBufInData == FFTPOINTS / 2) begin
            // transfer and ready to start
            for (int i = 0; i < FFTPOINTS / 2; i++) begin
                vInLayer0Real[i] <= vBufInDataReal[i];
                vInLayer0Imag[i] <= vBufInDataImag[i];
            end
        end
    end

// endregion

    /* butterfly of the first layer 256 -> 64 */
    reg [OUTWIDTH-1: 0] vOutLayer0Real[FFTPOINTS];
    reg [OUTWIDTH-1: 0] vOutLayer0Imag[FFTPOINTS];
    reg [FFTADDR-1: 0] headOutLayer0;

    parameter LAYER0POINTS = 256;

    Butterfly # (
        .INWIDTH (INWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .FFTPOINTS (FFTPOINTS),
        .LAYERPOINTS (LAYER0POINTS),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER0)
    ) butterflyLayer0 (
        .clk (clk),
        .vInLayerReal (vInLayer0Real),
        .vInLayerImag (vInLayer0Imag),
        .isLayerInDataReady (headBufInData == LAYER0POINTS / 2),

        .vTwiddleFactors (vTwiddleLayer0Factors),
        .outShift (outShiftLayer0),

        .vOutLayerReal (vOutLayer0Real),
        .vOutLayerImag (vOutLayer0Imag),
        .headOutLayer (headOutLayer0)
    );

    /* butterfly of the second layer 64 -> 16 */
    reg [OUTWIDTH-1: 0] vOutLayer1Real[FFTPOINTS];
    reg [OUTWIDTH-1: 0] vOutLayer1Imag[FFTPOINTS];
    reg [FFTADDR-1: 0] headOutLayer1;

    parameter LAYER1POINTS = 64;

    Butterfly # (
        .INWIDTH (OUTWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .FFTPOINTS (FFTPOINTS),
        .LAYERPOINTS (LAYER1POINTS),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER1)
    ) butterflyLayer1 (
        .clk (clk),
        .vInLayerReal (vOutLayer0Real),
        .vInLayerImag (vOutLayer0Imag),
        .isLayerInDataReady (headOutLayer0 == LAYER1POINTS / 2),

        .vTwiddleFactors (vTwiddleLayer1Factors),
        .outShift (outShiftLayer1),

        .vOutLayerReal (vOutLayer1Real),
        .vOutLayerImag (vOutLayer1Imag),
        .headOutLayer (headOutLayer1)
    );

    /* butterfly of the third layer 16 -> 4 */
    reg [OUTWIDTH-1: 0] vOutLayer2Real[FFTPOINTS];
    reg [OUTWIDTH-1: 0] vOutLayer2Imag[FFTPOINTS];
    reg [FFTADDR-1: 0] headOutLayer2;

    parameter LAYER2POINTS = 16;

    Butterfly # (
        .INWIDTH (OUTWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .FFTPOINTS (FFTPOINTS),
        .LAYERPOINTS (LAYER2POINTS),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER2)
    ) butterflyLayer2 (
        .clk (clk),
        .vInLayerReal (vOutLayer1Real),
        .vInLayerImag (vOutLayer1Imag),
        .isLayerInDataReady (headOutLayer1 == LAYER2POINTS / 2),

        .vTwiddleFactors (vTwiddleLayer2Factors),
        .outShift (outShiftLayer2),

        .vOutLayerReal (vOutLayer2Real),
        .vOutLayerImag (vOutLayer2Imag),
        .headOutLayer (headOutLayer2)
    );

    /* butterfly of the third layer 4 -> 1 */
    reg [OUTWIDTH-1: 0] vOutLayer3Real[FFTPOINTS];
    reg [OUTWIDTH-1: 0] vOutLayer3Imag[FFTPOINTS];
    reg [FFTADDR-1: 0] headOutLayer3;

    parameter LAYER3POINTS = 4;

    Butterfly # (
        .INWIDTH (OUTWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .FFTPOINTS (FFTPOINTS),
        .LAYERPOINTS (LAYER3POINTS),
        .TWIDDLEWIDTH (TWIDDLEWIDTHLAYER3)
    ) butterflyLayer3 (
        .clk (clk),
        .vInLayerReal (vOutLayer2Real),
        .vInLayerImag (vOutLayer2Imag),
        .isLayerInDataReady (headOutLayer2 == LAYER3POINTS / 2),

        .vTwiddleFactors (vTwiddleLayer3Factors),
        .outShift (outShiftLayer3),

        .vOutLayerReal (vOutLayer3Real),
        .vOutLayerImag (vOutLayer3Imag),
        .headOutLayer (headOutLayer3)
    );


    /* debug port */
    logic isHalfDataIn;
    assign isHalfDataIn = headBufInData == FFTPOINTS / 2;
    logic islayer0Done;
    assign isLayer0Done = headOutLayer0 == 0;
    logic islayer1Done;
    assign isLayer1Done = headOutLayer1 == 0;
    logic islayer2Done;
    assign isLayer2Done = headOutLayer2 == 0;
    logic islayer3Done;
    assign isLayer3Done = headOutLayer3 == 0;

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

    input signed [TWIDDLEWIDTH-1: 0] vTwiddleFactors[LAYERPOINTS/4+1],    // include `1` and `0`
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
            headBufLayer <= 0;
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
        if (headBufLayer == ONEQUARTERLAYERPOINTS) begin
            headOutLayer <= 0;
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
        logic signed [TWIDDLEWIDTH-1: 0] twiddleReal;
        logic signed [TWIDDLEWIDTH-1: 0] twiddleImag;

        logic signed [INWIDTH: 0] tmpReal;
        logic signed [INWIDTH: 0] tmpImag;
        logic signed [INWIDTH+TWIDDLEWIDTH: 0] outReal;
        logic signed [INWIDTH+TWIDDLEWIDTH: 0] outImag;
        logic signed [OUTWIDTH-1: 0] outRealShift;
        logic signed [OUTWIDTH-1: 0] outImagShift;

        logic [INWIDTH-1: 0] region;
        logic [INWIDTH-1: 0] regionIndex;
        region = headOutLayer & (LAYERPOINTS-1);
        if (region < ONEQUARTERLAYERPOINTS) begin
            aReal = vBufLayerReal[headOutLayer];
            bReal = vBufLayerReal[headOutLayer + ONEQUARTERLAYERPOINTS];
            aImag = vBufLayerImag[headOutLayer];
            bImag = vBufLayerImag[headOutLayer + ONEQUARTERLAYERPOINTS];
            twiddleReal = vTwiddleFactors[0];
            twiddleImag = vTwiddleFactors[ONEQUARTERLAYERPOINTS];
        end
        else if (region < HALFLAYERPOINTS) begin
            aReal = vBufLayerReal[headOutLayer - ONEQUARTERLAYERPOINTS];
            bReal = -vBufLayerReal[headOutLayer];
            aImag = vBufLayerImag[headOutLayer - ONEQUARTERLAYERPOINTS];
            bImag = -vBufLayerImag[headOutLayer];

            regionIndex = (headOutLayer & (ONEQUARTERLAYERPOINTS-1)) << 1;
            if (regionIndex < ONEQUARTERLAYERPOINTS) begin
                twiddleReal = vTwiddleFactors[regionIndex];
                twiddleImag = -vTwiddleFactors[ONEQUARTERLAYERPOINTS - regionIndex];
            end
            else begin
                twiddleReal = -vTwiddleFactors[HALFLAYERPOINTS - regionIndex];
                twiddleImag = -vTwiddleFactors[regionIndex - ONEQUARTERLAYERPOINTS];
            end
        end
        else if (region < THREEQUARTERLAYERPOINTS) begin
            aReal = vBufLayerReal[headOutLayer];
            bReal = vBufLayerReal[headOutLayer + ONEQUARTERLAYERPOINTS];
            aImag = vBufLayerImag[headOutLayer];
            bImag = vBufLayerImag[headOutLayer + ONEQUARTERLAYERPOINTS];

            regionIndex = (headOutLayer & (ONEQUARTERLAYERPOINTS-1));
            twiddleReal = vTwiddleFactors[headOutLayer & regionIndex];
            twiddleImag = -vTwiddleFactors[ONEQUARTERLAYERPOINTS - regionIndex];
        end
        else begin
            aReal = vBufLayerReal[headOutLayer - ONEQUARTERLAYERPOINTS];
            bReal = -vBufLayerReal[headOutLayer];
            aImag = vBufLayerImag[headOutLayer - ONEQUARTERLAYERPOINTS];
            bImag = -vBufLayerImag[headOutLayer];

            regionIndex = (headOutLayer & (ONEQUARTERLAYERPOINTS-1)) * 3;
            if (regionIndex < ONEQUARTERLAYERPOINTS) begin
                twiddleReal = vTwiddleFactors[regionIndex];
                twiddleImag = -vTwiddleFactors[ONEQUARTERLAYERPOINTS - regionIndex];
            end
            else if (regionIndex < HALFLAYERPOINTS) begin
                twiddleReal = -vTwiddleFactors[HALFLAYERPOINTS - regionIndex];
                twiddleImag = -vTwiddleFactors[regionIndex - ONEQUARTERLAYERPOINTS];
            end
            else begin
                twiddleReal = -vTwiddleFactors[regionIndex - HALFLAYERPOINTS];
                twiddleImag = vTwiddleFactors[THREEQUARTERLAYERPOINTS - regionIndex];
            end

        end

        tmpReal = aReal + bReal;
        tmpImag = aImag + bImag;

        if (LAYERPOINTS == 4) begin
            outReal = $signed(tmpReal[INWIDTH: 1]) * $unsigned(twiddleReal) - $signed(tmpImag[INWIDTH: 1]) * $unsigned(twiddleImag);
            outImag = $signed(tmpReal[INWIDTH: 1]) * $unsigned(twiddleImag) + $signed(tmpImag[INWIDTH: 1]) * $unsigned(twiddleReal);
        end
        else begin
            outReal = $signed(tmpReal[INWIDTH: 1]) * $signed(twiddleReal) - $signed(tmpImag[INWIDTH: 1]) * $signed(twiddleImag);
            outImag = $signed(tmpReal[INWIDTH: 1]) * $signed(twiddleImag) + $signed(tmpImag[INWIDTH: 1]) * $signed(twiddleReal);
        end

        outRealShift = outReal >>> outShift;
        outImagShift = outImag >>> outShift;

        // if (LAYERPOINTS==256) begin
        //     $display("%d aReal = %d, bReal = %d, aImag = %d, bImag = %d, tmpReal = %d shift = %d, tmpImag = %d shift = %d, vTwiddleReal = %d, vTwiddleImag = %d, outReal = %d, shift = %d\n",
        //         headOutLayer, aReal, bReal, aImag, bImag,
        //         tmpReal, $signed(tmpReal[INWIDTH: 1]),
        //         tmpImag, $signed(tmpImag[INWIDTH: 1]),
        //         twiddleReal, twiddleImag,
        //         outReal, outRealShift);
        // end

        if (LAYERPOINTS==4) begin
            $display("%d, %d, %d,",
                headOutLayer, $signed(outRealShift), $signed(outImagShift));
        end

        vOutLayerReal[headOutLayer] <= outRealShift;
        vOutLayerImag[headOutLayer] <= outImagShift;
    end

endmodule
