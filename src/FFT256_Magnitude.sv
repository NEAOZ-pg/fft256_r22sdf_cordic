

module FFT256_Magnitude #(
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

    output logic isMagnitudeValid,
    output logic [OUTWIDTH-1: 0] outMagnitude[FFTPOINTS/2 + 1],
    // ports for debug
    output logic [OUTWIDTH-1: 0] outDataReal,
    output logic [OUTWIDTH-1: 0] outDataImag
);

    parameter ADDR_FFTPOINTS = $clog2(FFTPOINTS);

    FFT256 #(
        .FFTPOINTS (FFTPOINTS),
        .INWIDTH (INWIDTH),
        .OUTWIDTH (OUTWIDTH),

        .TWIDDLEWIDTHLAYER0 (TWIDDLEWIDTHLAYER0),
        .TWIDDLEWIDTHLAYER1 (TWIDDLEWIDTHLAYER1),
        .TWIDDLEWIDTHLAYER2 (TWIDDLEWIDTHLAYER2),

        .outShiftLayer0 (outShiftLayer0),
        .outShiftLayer1 (outShiftLayer1),
        .outShiftLayer2 (outShiftLayer2),

        .PLACEHOLDER (0)
    ) u_FFT256 (
        .clk (clk),
        .reset (reset),

        .inDataReal(inDataReal),
        .inDataImag(inDataImag),
        .isInValid(isInValid),

        .vTwiddleLayer0Factors(vTwiddleLayer0Factors),
        .vTwiddleLayer1Factors(vTwiddleLayer1Factors),
        .vTwiddleLayer2Factors(vTwiddleLayer2Factors),

        .outDataReal(outDataReal),
        .outDataImag(outDataImag)
    );

    logic [OUTWIDTH-1: 0] outX;
    logic [OUTWIDTH-1: 0] outY;
    logic isOutValid;

    parameter Q_CORDIC = 8;
    parameter CORDIC_INWIDTH = OUTWIDTH-Q_CORDIC;
    logic [OUTWIDTH-1: 0] outDataRealAbs;
    logic [OUTWIDTH-1: 0] outDataImagAbs;
    assign outDataRealAbs = (outDataReal[OUTWIDTH-1]) ? ~outDataReal+1 : outDataReal;
    assign outDataImagAbs = (outDataImag[OUTWIDTH-1]) ? ~outDataImag+1 : outDataImag;

    Cordic_Sqrt # (
        .ITERATION (16),
        .WIDTH (CORDIC_INWIDTH),
        .Q_CORDIC (Q_CORDIC)   // Q_CORDIC + WIDTH + 4 = 32
    ) u_Cordic_Sqrt (
        .clk (clk),
        .isInValid (isInValid),
        .inX ({{4{0}}, outDataRealAbs[OUTWIDTH-1: OUTWIDTH-CORDIC_INWIDTH+4]}), // signExtend first!
        .inY ({{4{0}}, outDataImagAbs[OUTWIDTH-1: OUTWIDTH-CORDIC_INWIDTH+4]}),
        .isOutValid (isOutValid),
        .outX (outX),
        .outY (outY)
    );

    // inverse the output of fft to sequence

    logic [ADDR_FFTPOINTS-1: 0] cnt;
    always_ff @(posedge clk) begin
        if (reset) begin
            cnt <= 1;
        end
        if (isOutValid) begin
            cnt <= cnt + 1;
        end
    end

    logic isMagnitudeValidWaitFirst;

    always_ff @(posedge clk) begin
        logic [ADDR_FFTPOINTS-1: 0] bitInverse;
        bitInverse = bit_reverse(cnt);
        if (isOutValid) begin
            if (bitInverse <= FFTPOINTS / 2) begin
                outMagnitude[bitInverse] <= outX;
            end
        end

        if (cnt != FFTPOINTS-1) begin
            isMagnitudeValidWaitFirst <= 1;
        end
        else if (cnt == FFTPOINTS-1) begin
            isMagnitudeValidWaitFirst <= 0;
        end

        if (cnt == FFTPOINTS-1 && isMagnitudeValidWaitFirst) begin
            isMagnitudeValid <= 1;
        end
        else begin
            isMagnitudeValid <= 0;
        end
    end

    function automatic [ADDR_FFTPOINTS-1:0] bit_reverse;
        input [ADDR_FFTPOINTS-1:0] in;
        integer i;
        begin
            for (i = 0; i < ADDR_FFTPOINTS; i++)
                bit_reverse[i] = in[ADDR_FFTPOINTS-1-i];
        end
    endfunction

endmodule


