`timescale 1ns/1ns     // 100Mhz

/**

*/
module tb_Cordic_Sqrt();

    logic clk = 1;
    logic reset = 1;
    parameter CLK_PERIOD = 10;

    always #(CLK_PERIOD/2) clk=~clk;

    parameter WIDTH = 20;

    logic isInValid;
    logic [WIDTH-1: 0] inX;
    logic [WIDTH-1: 0] inY;

    logic isOutValid;
    logic [WIDTH-1+12: 0] outX;
    logic [WIDTH-1+12: 0] outY;

    Cordic_Sqrt # (
        .ITERATION (16),
        .WIDTH (20)
    ) u_Cordic_Sqrt (
        .clk (clk),
        .isInValid (isInValid),
        .inX (inX), // signExtend first!
        .inY (inY),

        .isOutValid (isOutValid),
        .outX (outX),
        .outY (outY)
    );

    initial begin
        reset <= 0;
        isInValid <= 0;

        # CLK_PERIOD;
        isInValid <= 1;
        inX <= 12288;
        inY <= 16384;

        # CLK_PERIOD;
        isInValid <= 0;

        # (CLK_PERIOD * 10);
        isInValid <= 1;
        inX <= 1638;
        inY <= 369;

        # CLK_PERIOD;
        isInValid <= 1;
        inX <= 4096;
        inY <= 4096;

        # CLK_PERIOD;
        isInValid <= 1;
        inX <= 40960;
        inY <= 0;

        # CLK_PERIOD;
        isInValid <= 0;

        # (CLK_PERIOD * 20);
        isInValid <= 1;
        inX <= 0;
        inY <= 40960;

        # CLK_PERIOD;
        isInValid <= 0;

    end

endmodule