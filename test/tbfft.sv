`timescale 1ns/1ns     // 100Mhz

/**
    testbanch gather shift cache with systolic array
    aiming to explore the CONTROL signal
*/
module tb_fft256();

    logic clk = 1;
    logic reset = 1;
    parameter CLK_PERIOD = 10;

    always #(CLK_PERIOD/2) clk=~clk;

    reg [16: 0] inDataReal;
    reg [16: 0] inDataImag;
    reg isStart;

    reg [31 : 0] addra;
    reg [31 : 0] douta;

    reg [15: 0] vTwiddleLayer0Factors[65];
    reg [15: 0] outShiftLayer0;

    reg [11: 0] vTwiddleLayer1Factors[17];
    reg [11: 0] outShiftLayer1;

    reg [7: 0] vTwiddleLayer2Factors[5];
    reg [7: 0] outShiftLayer2;

    reg [0: 0] vTwiddleLayer3Factors[2];
    reg [0: 0] outShiftLayer3;

    reg outData;

    blk_twiddle u_blk_twiddle (
        .clka(clk),    // input wire clka
        .addra(addra),  // input wire [31 : 0] addra
        .douta(douta)  // output wire [31 : 0] douta
    );

    fft256 #(
        .FFTPOINTS (256),
        .INWIDTH (16),
        .OUTWIDTH (32),

        .TWIDDLEWIDTHLAYER0 (16),
        .TWIDDLEWIDTHLAYER1 (12),
        .TWIDDLEWIDTHLAYER2 (8),
        .TWIDDLEWIDTHLAYER3 (1),

        .PLACEHOLDER (0)
    ) u_fft256 (
        .clk(clk),
        .reset(reset),

        .inDataReal(inDataReal),
        .inDataImag(inDataImag),
        .isStart(isStart),

        .vTwiddleLayer0Factors(vTwiddleLayer0Factors),
        .outShiftLayer0(outShiftLayer0),

        .vTwiddleLayer1Factors(vTwiddleLayer1Factors),
        .outShiftLayer1(outShiftLayer1),

        .vTwiddleLayer2Factors(vTwiddleLayer2Factors),
        .outShiftLayer2(outShiftLayer2),

        .vTwiddleLayer3Factors(vTwiddleLayer3Factors),
        .outShiftLayer3(outShiftLayer3),

        .outData(outData)
    );

    initial begin
        reset <= 'd1;
        outShiftLayer0 <= 'd11;
        outShiftLayer1 <= 'd7;
        outShiftLayer2 <= 'd0;
        outShiftLayer3 <= 'd0;
        addra <= 'd0;
        isStart <= 'd0;
        # CLK_PERIOD
        addra <= 'd4;
        for (int i = 0; i < 65; i++) begin
            # CLK_PERIOD
            vTwiddleLayer0Factors[i] <= douta;
            addra <= addra + 4;
        end
        for (int i = 0; i < 17; i++) begin
            # CLK_PERIOD
            vTwiddleLayer1Factors[i] <= douta;
            addra <= addra + 4;
        end
        for (int i = 0; i < 5; i++) begin
            # CLK_PERIOD
            vTwiddleLayer2Factors[i] <= douta;
            addra <= addra + 4;
        end
        for (int i = 0; i < 2; i++) begin
            # CLK_PERIOD
            vTwiddleLayer3Factors[i] <= douta;
            addra <= addra + 4;
        end
        # 100

        isStart <= 'd1;
        reset <= 'd0;
        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            isStart <= (i==255);
        end

        // 1
        for (int i = 0; i < 256; i++) begin
            inDataReal <= i * 8;
            inDataImag <= 0;
            # CLK_PERIOD
            isStart <= (i==255);
        end

        // 2
        for (int i = 0; i < 256; i++) begin
            inDataReal <= 256 * 16 - i * 16;
            inDataImag <= 0;
            # CLK_PERIOD
            isStart <= (i==255);
        end

        // 3
        for (int i = 0; i < 256; i++) begin
            inDataReal <= -256 * 7 + i * 32;
            inDataImag <= 0;
            # CLK_PERIOD
            isStart <= (i==255);
        end

        // 4
        for (int i = 0; i < 256; i++) begin
            inDataReal <= -63 * 29 + i * 32;
            inDataImag <= 88 * 14 - i * 11;
            # CLK_PERIOD
            isStart <= (i==255);
        end

        // 5
        for (int i = 0; i < 256; i++) begin
            inDataReal <= -219 + i * 25;
            inDataImag <= 325 - i * 19;
            # CLK_PERIOD
            isStart <= (i==255);
        end

        for (int i = 0; i < 256; i++) begin
            inDataReal <= 0;
            inDataImag <= 0;
            # CLK_PERIOD
            isStart <= (i==255);
        end

    end

endmodule
