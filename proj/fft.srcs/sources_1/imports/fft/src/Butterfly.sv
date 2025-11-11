`define IGNORE_BUTTERFLY_FRONT_OVERFLOW

/*
Butterfly # (
    .INWIDTH (),
    .OUTWIDTH (),

    .LAYERPOINTS (),
    .TWIDDLEWIDTH (), // sign 0q15
    .outShift
) butterflyLayer0 (
    .clk (clk),
    .reset (clk),
    .inReal (inReal),
    .inImag (inImag),
    .isInValid (),

    .vTwiddleFactors (),

    .outReal (),
    .outImag (),
);
*/

module Butterfly #(
    parameter INWIDTH = 16,
    parameter OUTWIDTH = 32,

    parameter LAYERPOINTS = 256,
    parameter TWIDDLEWIDTH = 16, // sign 0q15
    parameter outShift = 0
) (
    input clk,
    input reset,
    input signed [INWIDTH-1: 0] inReal,
    input signed [INWIDTH-1: 0] inImag,
    input isInValid,

    input signed [TWIDDLEWIDTH-1: 0] vTwiddleFactors[LAYERPOINTS/4+1],    // include `1` and `0`

    output logic signed [OUTWIDTH-1: 0] outReal,
    output logic signed [OUTWIDTH-1: 0] outImag
);

    /* local parameter */
    localparam HALFLAYERPOINTS = LAYERPOINTS / 2;
    localparam ONEQUARTERLAYERPOINTS = LAYERPOINTS / 4;
    localparam THREEQUARTERLAYERPOINTS = 3 * LAYERPOINTS / 4;
    localparam ADDR_LAYERPOINTS = $clog2(LAYERPOINTS);

    /* front part: without MUL */
    reg [ADDR_LAYERPOINTS-1: 0] headIn;

    reg signed [INWIDTH-1: 0] vBufInUpperReal[HALFLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vBufInUpperImag[HALFLAYERPOINTS];

    reg signed [INWIDTH-1: 0] vInUpperReal[HALFLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vInUpperImag[HALFLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vInLowerReal[HALFLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vInLowerImag[HALFLAYERPOINTS];

    /* filling the input */
    always_ff @(posedge clk) begin
        if (reset) begin
            headIn <= 0;
        end
        else if (isInValid) begin
            headIn <= headIn + 1;
        end
    end

    always_ff @(posedge clk) begin
        logic [ADDR_LAYERPOINTS-2: 0] index;
        index = headIn[ADDR_LAYERPOINTS-2: 0];
        if (isInValid) begin
            if (headIn[ADDR_LAYERPOINTS-1] == 0) begin
                vBufInUpperReal[index] <= inReal;
                vBufInUpperImag[index] <= inImag;
            end
            else begin
                vInUpperReal[index] <= vBufInUpperReal[index];
                vInUpperImag[index] <= vBufInUpperImag[index];
                vInLowerReal[index] <= inReal;
                vInLowerImag[index] <= inImag;
            end
        end
    end

    /* front part: operation */
    logic [INWIDTH-1: 0] frontReal;
    logic [INWIDTH-1: 0] frontImag;

    always_comb begin
        logic [INWIDTH-1: 0] aReal;
        logic [INWIDTH-1: 0] bReal;
        logic [INWIDTH-1: 0] aImag;
        logic [INWIDTH-1: 0] bImag;
        logic [INWIDTH: 0] oReal;
        logic [INWIDTH: 0] oImag;

        logic [ADDR_LAYERPOINTS-1: 0] index;
        index = headIn[ADDR_LAYERPOINTS-2: 0]; //  & (LAYERPOINTS-1);
        if (headIn < ONEQUARTERLAYERPOINTS) begin
            aReal = vInUpperReal[index];
            bReal = -vInLowerReal[index];
            aImag = vInUpperImag[index];
            bImag = -vInLowerImag[index];
        end
        else if (headIn < HALFLAYERPOINTS) begin
            aReal = vInUpperImag[index];
            bReal = -vInLowerImag[index];
            aImag = -vInUpperReal[index];
            bImag = vInLowerReal[index];
        end
        else begin  // start here
            aReal = vBufInUpperReal[index];
            bReal = inReal;
            aImag = vBufInUpperImag[index];
            bImag = inImag;
        end

        oReal = aReal + bReal;
        oImag = aImag + bImag;

        `ifdef IGNORE_BUTTERFLY_FRONT_OVERFLOW
           frontReal = oReal[INWIDTH-1: 0];
           frontImag = oImag[INWIDTH-1: 0];
        `else
           frontReal = oReal[INWIDTH: 1];
           frontImag = oImag[INWIDTH: 1];
        `endif
    end

    /* rear part: with MUL */

    /* assign the front result for the rear part */
    reg signed [INWIDTH-1: 0] vBufMidUpperLayerReal[ONEQUARTERLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vBufMidUpperLayerImag[ONEQUARTERLAYERPOINTS];

    reg signed [INWIDTH-1: 0] vMidUpperLayerReal[ONEQUARTERLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vMidUpperLayerImag[ONEQUARTERLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vMidLowerLayerReal[ONEQUARTERLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vMidLowerLayerImag[ONEQUARTERLAYERPOINTS];

    always_ff @(posedge clk) begin
        logic [ADDR_LAYERPOINTS-3: 0] index;
        index = headIn[ADDR_LAYERPOINTS-3: 0];
        if (isInValid) begin
            if (headIn[ADDR_LAYERPOINTS-2] == 0) begin
                vBufMidUpperLayerReal[index] <= frontReal;
                vBufMidUpperLayerImag[index] <= frontImag;
            end
            else begin
                vMidUpperLayerReal[index] <= vBufMidUpperLayerReal[index];
                vMidUpperLayerImag[index] <= vBufMidUpperLayerImag[index];
                vMidLowerLayerReal[index] <= frontReal;
                vMidLowerLayerImag[index] <= frontImag;
            end
        end
    end

    /* rear part: operation */
    logic [ADDR_LAYERPOINTS-1: 0] headOut;

    logic signed [OUTWIDTH-1: 0] outRealShift;
    logic signed [OUTWIDTH-1: 0] outImagShift;

    always_comb begin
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

        logic [ADDR_LAYERPOINTS-3: 0] index;
        logic [ADDR_LAYERPOINTS-1: 0] twiddleIndex;
        headOut = headIn + ONEQUARTERLAYERPOINTS;
        index = headIn[ADDR_LAYERPOINTS-3: 0];

        if (headOut < ONEQUARTERLAYERPOINTS) begin
            aReal = vBufMidUpperLayerReal[index];
            bReal = frontReal;
            aImag = vBufMidUpperLayerImag[index];
            bImag = frontImag;
            twiddleReal = vTwiddleFactors[0];
            twiddleImag = vTwiddleFactors[ONEQUARTERLAYERPOINTS];
        end
        else if (headOut < HALFLAYERPOINTS) begin
            aReal = vMidUpperLayerReal[index];
            bReal = -vMidLowerLayerReal[index];
            aImag = vMidUpperLayerImag[index];
            bImag = -vMidLowerLayerImag[index];

            twiddleIndex = index << 1;
            if (twiddleIndex < ONEQUARTERLAYERPOINTS) begin
                twiddleReal = vTwiddleFactors[twiddleIndex];
                twiddleImag = -vTwiddleFactors[ONEQUARTERLAYERPOINTS - twiddleIndex];
            end
            else begin
                twiddleReal = -vTwiddleFactors[HALFLAYERPOINTS - twiddleIndex];
                twiddleImag = -vTwiddleFactors[twiddleIndex - ONEQUARTERLAYERPOINTS];
            end
        end
        else if (headOut < THREEQUARTERLAYERPOINTS) begin
            aReal = vBufMidUpperLayerReal[index];
            bReal = frontReal;
            aImag = vBufMidUpperLayerImag[index];
            bImag = frontImag;

            twiddleIndex = index;
            twiddleReal = vTwiddleFactors[twiddleIndex];
            twiddleImag = -vTwiddleFactors[ONEQUARTERLAYERPOINTS - twiddleIndex];
        end
        else begin
            aReal = vMidUpperLayerReal[index];
            bReal = -vMidLowerLayerReal[index];
            aImag = vMidUpperLayerImag[index];
            bImag = -vMidLowerLayerImag[index];

            twiddleIndex = (index << 1) + index;
            if (twiddleIndex < ONEQUARTERLAYERPOINTS) begin
                twiddleReal = vTwiddleFactors[twiddleIndex];
                twiddleImag = -vTwiddleFactors[ONEQUARTERLAYERPOINTS - twiddleIndex];
            end
            else if (twiddleIndex < HALFLAYERPOINTS) begin
                twiddleReal = -vTwiddleFactors[HALFLAYERPOINTS - twiddleIndex];
                twiddleImag = -vTwiddleFactors[twiddleIndex - ONEQUARTERLAYERPOINTS];
            end
            else begin
                twiddleReal = -vTwiddleFactors[twiddleIndex - HALFLAYERPOINTS];
                twiddleImag = vTwiddleFactors[THREEQUARTERLAYERPOINTS - twiddleIndex];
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

    end

    always_comb begin
        if (isInValid) begin
            outReal = outRealShift;
            outImag = outImagShift;
        end
    end

endmodule

module ButterflyLastLayer #(
    parameter INWIDTH = 32,
    parameter OUTWIDTH = 32,

    parameter LAYERPOINTS = 4
) (
    input clk,
    input reset,
    input signed [INWIDTH-1: 0] inReal,
    input signed [INWIDTH-1: 0] inImag,
    input isInValid,

    output logic signed [OUTWIDTH-1: 0] outReal,
    output logic signed [OUTWIDTH-1: 0] outImag
);

    /* local parameter */
    localparam HALFLAYERPOINTS = LAYERPOINTS / 2;
    localparam ONEQUARTERLAYERPOINTS = LAYERPOINTS / 4;
    localparam THREEQUARTERLAYERPOINTS = 3 * LAYERPOINTS / 4;
    localparam ADDR_LAYERPOINTS = $clog2(LAYERPOINTS);

    /* front part: without MUL */
    reg [ADDR_LAYERPOINTS-1: 0] headIn;

    reg signed [INWIDTH-1: 0] vBufInUpperReal[HALFLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vBufInUpperImag[HALFLAYERPOINTS];

    reg signed [INWIDTH-1: 0] vInUpperReal[HALFLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vInUpperImag[HALFLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vInLowerReal[HALFLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vInLowerImag[HALFLAYERPOINTS];

    /* filling the input */
    always_ff @(posedge clk) begin
        if (reset) begin
            headIn <= 0;
        end
        else if (isInValid) begin
            headIn <= headIn + 1;
        end
    end

    always_ff @(posedge clk) begin
        logic [ADDR_LAYERPOINTS-2: 0] index;
        index = headIn[ADDR_LAYERPOINTS-2: 0];
        if (isInValid) begin
            if (headIn[ADDR_LAYERPOINTS-1] == 0) begin
                vBufInUpperReal[index] <= inReal;
                vBufInUpperImag[index] <= inImag;
            end
            else begin
                vInUpperReal[index] <= vBufInUpperReal[index];
                vInUpperImag[index] <= vBufInUpperImag[index];
                vInLowerReal[index] <= inReal;
                vInLowerImag[index] <= inImag;
            end
        end
    end

    /* front part: operation */
    logic [INWIDTH-1: 0] frontReal;
    logic [INWIDTH-1: 0] frontImag;

    always_comb begin
        logic [INWIDTH-1: 0] aReal;
        logic [INWIDTH-1: 0] bReal;
        logic [INWIDTH-1: 0] aImag;
        logic [INWIDTH-1: 0] bImag;
        logic [INWIDTH: 0] oReal;
        logic [INWIDTH: 0] oImag;

        logic [ADDR_LAYERPOINTS-1: 0] index;
        index = headIn[ADDR_LAYERPOINTS-2: 0]; //  & (LAYERPOINTS-1);
        if (headIn < ONEQUARTERLAYERPOINTS) begin
            aReal = vInUpperReal[index];
            bReal = -vInLowerReal[index];
            aImag = vInUpperImag[index];
            bImag = -vInLowerImag[index];
        end
        else if (headIn < HALFLAYERPOINTS) begin
            aReal = vInUpperImag[index];
            bReal = -vInLowerImag[index];
            aImag = -vInUpperReal[index];
            bImag = vInLowerReal[index];
        end
        else begin  // start here
            aReal = vBufInUpperReal[index];
            bReal = inReal;
            aImag = vBufInUpperImag[index];
            bImag = inImag;
        end

        oReal = aReal + bReal;
        oImag = aImag + bImag;

        `ifdef IGNORE_BUTTERFLY_FRONT_OVERFLOW
           frontReal = oReal[INWIDTH-1: 0];
           frontImag = oImag[INWIDTH-1: 0];
        `else
           frontReal = oReal[INWIDTH: 1];
           frontImag = oImag[INWIDTH: 1];
        `endif
    end

    /* rear part: with MUL */

    /* assign the front result for the rear part */
    reg signed [INWIDTH-1: 0] vBufMidUpperLayerReal[ONEQUARTERLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vBufMidUpperLayerImag[ONEQUARTERLAYERPOINTS];

    reg signed [INWIDTH-1: 0] vMidUpperLayerReal[ONEQUARTERLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vMidUpperLayerImag[ONEQUARTERLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vMidLowerLayerReal[ONEQUARTERLAYERPOINTS];
    reg signed [INWIDTH-1: 0] vMidLowerLayerImag[ONEQUARTERLAYERPOINTS];

    always_ff @(posedge clk) begin
        logic index;
        index = 0;
        if (isInValid) begin
            if (headIn[ADDR_LAYERPOINTS-2] == 0) begin
                vBufMidUpperLayerReal[index] <= frontReal;
                vBufMidUpperLayerImag[index] <= frontImag;
            end
            else begin
                vMidUpperLayerReal[index] <= vBufMidUpperLayerReal[index];
                vMidUpperLayerImag[index] <= vBufMidUpperLayerImag[index];
                vMidLowerLayerReal[index] <= frontReal;
                vMidLowerLayerImag[index] <= frontImag;
            end
        end
    end

    /* rear part: operation */
    logic [ADDR_LAYERPOINTS-1: 0] headOut;

    logic signed [OUTWIDTH-1: 0] outRealShift;
    logic signed [OUTWIDTH-1: 0] outImagShift;

    always_comb begin
        logic signed [INWIDTH-1: 0] aReal;
        logic signed [INWIDTH-1: 0] bReal;
        logic signed [INWIDTH-1: 0] aImag;
        logic signed [INWIDTH-1: 0] bImag;

        logic signed [INWIDTH: 0] tmpReal;
        logic signed [INWIDTH: 0] tmpImag;

        logic index;
        index = 0;
        headOut = headIn + ONEQUARTERLAYERPOINTS;

        if (headOut < ONEQUARTERLAYERPOINTS) begin
            aReal = vBufMidUpperLayerReal[index];
            bReal = frontReal;
            aImag = vBufMidUpperLayerImag[index];
            bImag = frontImag;
        end
        else if (headOut < HALFLAYERPOINTS) begin
            aReal = vMidUpperLayerReal[index];
            bReal = -vMidLowerLayerReal[index];
            aImag = vMidUpperLayerImag[index];
            bImag = -vMidLowerLayerImag[index];
        end
        else if (headOut < THREEQUARTERLAYERPOINTS) begin
            aReal = vBufMidUpperLayerReal[index];
            bReal = frontReal;
            aImag = vBufMidUpperLayerImag[index];
            bImag = frontImag;
        end
        else begin
            aReal = vMidUpperLayerReal[index];
            bReal = -vMidLowerLayerReal[index];
            aImag = vMidUpperLayerImag[index];
            bImag = -vMidLowerLayerImag[index];
        end

        tmpReal = aReal + bReal;
        tmpImag = aImag + bImag;

        outReal = $signed(tmpReal[INWIDTH: 1]);
        outImag = $signed(tmpImag[INWIDTH: 1]);

        outRealShift = outReal;
        outImagShift = outImag;
    end

    always_comb begin
        if (isInValid) begin
            outReal = outRealShift;
            outImag = outImagShift;
        end
    end

endmodule
