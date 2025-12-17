`timescale 1ns/1ns     // 100Mhz

/**

*/
module tb_FFT256_Magnitude();

    logic clk = 1;
    logic reset = 1;
    parameter CLK_PERIOD = 10;

    always #(CLK_PERIOD/2) clk=~clk;

    reg [7: 0] inIndex;
    reg [15: 0] inDataReal;
    reg [15: 0] inDataImag;
    reg isInValid;

    reg [31 : 0] addra;
    reg [31 : 0] douta;

    reg [15: 0] vTwiddleLayer0Factors[65];
    reg [11: 0] vTwiddleLayer1Factors[17];
    reg [7: 0] vTwiddleLayer2Factors[5];
    reg [31: 0] outDataReal;
    reg [31: 0] outDataImag;

    reg isMagnitudeValid;
    reg [31: 0] outMagnitude[129];

    blk_twiddle u_blk_twiddle (
        .clka(clk),    // input wire clka
        .addra(addra),  // input wire [31 : 0] addra
        .douta(douta)  // output wire [31 : 0] douta
    );

    FFT256_Magnitude u_FFT256_Magnitude (
        .clk(clk),
        .reset(reset),

        .inDataReal(inDataReal),
        .inDataImag(inDataImag),
        .isInValid(isInValid),

        .vTwiddleLayer0Factors(vTwiddleLayer0Factors),
        .vTwiddleLayer1Factors(vTwiddleLayer1Factors),
        .vTwiddleLayer2Factors(vTwiddleLayer2Factors),

        .isMagnitudeValid (isMagnitudeValid),
        .outMagnitude (outMagnitude),
        // ports for debug
        .outDataReal(outDataReal),
        .outDataImag(outDataImag)
    );

// logic [15: 0] inputA[256];

// initial begin
//         $readmemh("", inputA);
// end

    initial begin
        reset <= 'd1;
        addra <= 'd0;
        isInValid <= 'd0;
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
        # 100

        inIndex <= -1;

        reset <= 'd0;

        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            inDataReal <= 0;
            inDataImag <= 0;
            isInValid <= 'd1;
            inIndex <= inIndex + 1;
        end

        // for (int i = 0; i < 256; i++) begin
        //     # CLK_PERIOD
        //     inDataReal <= inputA[i];
        //     inDataImag <= 0;
        //     isInValid <= 'd1;
        //     inIndex <= inIndex + 1;
        // end


        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            inDataReal <= 0;
            inDataImag <= 0;
            isInValid <= 'd1;
            inIndex <= inIndex + 1;
            # (CLK_PERIOD)
            isInValid <= 'd0;
            # (CLK_PERIOD*3)
            isInValid <= 'd0;
        end

        // for (int i = 0; i < 256; i++) begin
        //     # CLK_PERIOD
        //     inDataReal <= inputA[i];
        //     inDataImag <= 0;
        //     isInValid <= 'd1;
        //     inIndex <= inIndex + 1;
        //     # (CLK_PERIOD)
        //     isInValid <= 'd0;
        //     # (CLK_PERIOD*3)
        //     isInValid <= 'd0;
        // end

        // 1
        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            inDataReal <= i * 8;
            inDataImag <= 0;
            isInValid <= 'd1;
            inIndex <= inIndex + 1;
            # (CLK_PERIOD)
            isInValid <= 'd0;
            # (CLK_PERIOD*3)
            isInValid <= 'd0;
        end

        // 2
        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            inDataReal <= 256 * 16 - i * 16;
            inDataImag <= 0;
            isInValid <= 'd1;
            inIndex <= inIndex + 1;
            # (CLK_PERIOD)
            isInValid <= 'd0;
            # (CLK_PERIOD*3)
            isInValid <= 'd0;
        end

        // 3
        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            inDataReal <= -256 * 7 + i * 32;
            inDataImag <= 0;
            isInValid <= 'd1;
            inIndex <= inIndex + 1;
            # (CLK_PERIOD)
            isInValid <= 'd0;
            # (CLK_PERIOD*3)
            isInValid <= 'd0;
        end

        // 4
        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            inDataReal <= -63 * 29 + i * 32;
            inDataImag <= 88 * 14 - i * 11;
            isInValid <= 'd1;
            inIndex <= inIndex + 1;
            # (CLK_PERIOD)
            isInValid <= 'd0;
            # (CLK_PERIOD*3)
            isInValid <= 'd0;
        end

        // 5
        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            inDataReal <= -219 + i * 25;
            inDataImag <= 325 - i * 19;
            isInValid <= 'd1;
            inIndex <= inIndex + 1;
            # (CLK_PERIOD)
            isInValid <= 'd0;
            # (CLK_PERIOD*3)
            isInValid <= 'd0;
        end

        for (int i = 0; i < 256; i++) begin
            # CLK_PERIOD
            inDataReal <= 0;
            inDataImag <= 0;
            isInValid <= 'd1;
            inIndex <= inIndex + 1;
            # (CLK_PERIOD)
            isInValid <= 'd0;
            # (CLK_PERIOD*3)
            isInValid <= 'd0;
        end

        # CLK_PERIOD
        isInValid <= 0;
    end

    always_ff @(posedge clk) begin
        // DEBUG: fft output
        // if (isInValid) begin
        //     $display("%d, %d, %d,", (inIndex+1) % 256, $signed(outDataReal), $signed(outDataImag));
        // end

        // DEBUG: magnitude output
        if (isMagnitudeValid) begin
            for (int i = 0; i < 129; i++) begin
                $display("%d, %d,", i, $signed(outMagnitude[i]));
            end
        end
    end

endmodule
