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

    reg [15: 0] vTwiddleLayer0Real[256];
    reg [15: 0] vTwiddleLayer0Imag[256];
    reg [15: 0] outShiftLayer0;

    reg [11: 0] vTwiddleLayer1Real[64];
    reg [11: 0] vTwiddleLayer1Imag[64];
    reg [11: 0] outShiftLayer1;

    reg [7: 0] vTwiddleLayer2Real[16];
    reg [7: 0] vTwiddleLayer2Imag[16];
    reg [7: 0] outShiftLayer2;

    reg [0: 0] vTwiddleLayer3Real[4];
    reg [0: 0] vTwiddleLayer3Imag[4];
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

        .vTwiddleLayer0Real(vTwiddleLayer0Real),
        .vTwiddleLayer0Imag(vTwiddleLayer0Imag),
        .outShiftLayer0(outShiftLayer0),

        .vTwiddleLayer1Real(vTwiddleLayer1Real),
        .vTwiddleLayer1Imag(vTwiddleLayer1Imag),
        .outShiftLayer1(outShiftLayer1),

        .vTwiddleLayer2Real(vTwiddleLayer2Real),
        .vTwiddleLayer2Imag(vTwiddleLayer2Imag),
        .outShiftLayer2(outShiftLayer2),

        .vTwiddleLayer3Real(vTwiddleLayer3Real),
        .vTwiddleLayer3Imag(vTwiddleLayer3Imag),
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
        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            vTwiddleLayer0Real[i] <= douta;
            addra <= addra + 4;
        end
        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            vTwiddleLayer0Imag[i] <= douta;
            addra <= addra + 4;
        end
        for (int i = 0; i < 64; i++) begin
            # CLK_PERIOD
            vTwiddleLayer1Real[i] <= douta;
            addra <= addra + 4;
        end
        for (int i = 0; i < 64; i++) begin
            # CLK_PERIOD
            vTwiddleLayer1Imag[i] <= douta;
            addra <= addra + 4;
        end
            # CLK_PERIOD
        for (int i = 0; i < 16; i++) begin
            # CLK_PERIOD
            vTwiddleLayer2Real[i] <= douta;
            addra <= addra + 4;
        end
            # CLK_PERIOD
        for (int i = 0; i < 16; i++) begin
            # CLK_PERIOD
            vTwiddleLayer2Imag[i] <= douta;
            addra <= addra + 4;
        end
            # CLK_PERIOD
        for (int i = 0; i < 4; i++) begin
            # CLK_PERIOD
            vTwiddleLayer3Real[i] <= douta;
            addra <= addra + 4;
        end
            # CLK_PERIOD
        for (int i = 0; i < 4; i++) begin
            # CLK_PERIOD
            vTwiddleLayer3Imag[i] <= douta;
            addra <= addra + 4;
        end
        # 100

        isStart <= 'd1;
        reset <= 'd0;
        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            isStart <= (i==255);
        end

        for (int j = 0; j < 4; j++) begin
            for (int i = 0; i < 256; i++) begin
                inDataReal <= i * 8;
                inDataImag <= 0;
                # CLK_PERIOD
                isStart <= (i==255);
            end
        end

    end

endmodule
