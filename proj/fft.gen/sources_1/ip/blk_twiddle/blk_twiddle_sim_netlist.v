// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sun Oct 26 16:19:05 2025
// Host        : NEAOZ-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/25836/Desktop/verilog/fft/proj/fft.gen/sources_1/ip/blk_twiddle/blk_twiddle_sim_netlist.v
// Design      : blk_twiddle
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_twiddle,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module blk_twiddle
   (clka,
    addra,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;

  wire [31:0]addra;
  wire clka;
  wire [31:0]douta;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_doutb_UNCONNECTED;
  wire [31:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "32" *) 
  (* C_ADDRB_WIDTH = "32" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "1" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     3.375199 mW" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "0" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "blk_twiddle.mem" *) 
  (* C_INIT_FILE_NAME = "blk_twiddle.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "3" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "128" *) 
  (* C_READ_DEPTH_B = "128" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "1" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "128" *) 
  (* C_WRITE_DEPTH_B = "128" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_twiddle_blk_mem_gen_v8_4_11 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[8:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[31:0]),
        .eccpipece(1'b0),
        .ena(1'b0),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[31:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(1'b0),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
gydSV72FvW4hnoyUt6yZFJHfJqjRQWPUfYIuDKP0fpjrPOkLRbJGBr4Z9msYTvoIHRlYtXJ2YMY0
d1TIQb+FK4gKsTRru9wr397OxuFBsTRf4e+ZjpYZEdsnqYWcgMSzhN4yhPvO06GyZO15y/LKBxa8
3OKwxVlOLYXhv+sxdXg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WHB6Zbfa5Qi47krP9T4L8UnPOlr881dWx7UcYaZfNGIQQM0gadcoXbhucIpRaUuyOKxv6yhKveRN
h0l+N9+KX6rbZ6+TRhP9JAMuPhlpI7T42QtRv5zx9+m3ct5S0NMszbFaK8zeTAYra5BGP7BHmtkr
MpKfLK5sFyaTE/A7ACtAace9MwFTHDZdl9uUs4aY6KJlm6GaypKduiqkNugukJp5vlFPX/ZapJqG
KMtMhI6grhcuYb1FJrwRZ4jW7hs9HxddSdGLzsZ0HsBcO/qaCPTst+ZA0YIQfd5ULlFmPqq39FfO
p1P+2hEH2n+LycbMj5cn4Dxfqv2R8eucM78R3w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
SmAzQA1VEuJXtJi5vXa2Jg7YvRqAJs6PX9HTZ1YqrJw4VfonBW3726gJ81BjlizpMkcf/Uk5sFIK
aPedVhEs4xCIZylz7gXYDshtytOA/pXUID2qV9nXr8qfI+FydSADUF3ScYDZmlkclFqlZrGq6DQ7
da3lJAzt2h/iR+cczrA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
iAph5JWb/chMQpLPX1UoLjQDxN5l2I8McM/k2xN5wRht7HXoE6F5yV8luDjn3zkI6vnfUYo7BaI1
mogRRx+R3XcwxvhHr+lngh4+/YLVex1TFncl+kiUMAsu3M/FjFSiqGMVMdKTNLDqr35DuZJVyuiF
lTwXob/KkbQDJiJjBEoxbt+968rKRKRyJGcqIjm4mqRBdqMcgo3HOJFG74SFsWAQrxvXfBhdLSG3
OfoLfls9XDojBjp7G83k0h82g1eeWgBfydm/OcX9o48Pst93NvI4ua8WShZL8MCvRWYqWZrrjrWi
cfUjXAF5SDACjq1/OU6arz/Idz6/a7AP/jmexw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
BY49GZBxBT/gjZDPyaSWlti/sctckoR7jK6NuWdhnF9tiyNfVU7BqjjwxSnyMi0Uucv1BKHXC18h
8hQbFWnNtrq71ilURotXux7sssHlVJ2i1CsJWU18DOcBWxm2ai89uwvxDJh3TJkBJixB5KPvsDhL
lWOjTvZWPoR+Ixy+Tzo+U5Vx7z7SOakRwTrn3u7+c3vmCEBphE+HKeJExhBAoOEd0SXK5iwXaByW
D7Wb7zq6NNUmnCyaJ2BG9kGxLVsf+md7SlocuaFsYyaRZhwPyTucxIlz1tLYwcytKzx0ovoax3no
nYgzlzP/F0/PDWk9BqXgr/tuclc4EZYX0cf4ng==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qGnCvL35qO7cbUEKCL50yDv1UvezcqBz601zctKop1954QlcjemzZWZHg1zJ00nJaToNdH2S8AKX
n8hNJvbQ+x5HEGL5DoSU9m5qjXd8xxocnZ0yzuZX/dGCT8kDn3gWJR2Gz13pT+w2LQUno1fX+MsC
ehgwvjBBT6GeYjdxHi+aybQUP9AblSxX/z3vh857SGCPohEWvghOgORCHAe45YD+ZWnL62FLxMM2
c+Ozq/Au/Q4q1Yzlzcfv8Mnsvg7OqOeEamQHbuYOfdkJUuYqOwsskEWW348u7FXtsf8m7P3pZyyz
IWyTDAW4igGguMPLHfbtK/twZx8ScJQmOKzglg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Hz+6K8+wh5/fukU4ZWNDXGsq6hreSVCSPP67nA6kUz9Vpjy4TtTnOrrl1BWY0ivEC7Ldyw8VI60A
VO/WPlt409LdAZdMZGsEZ1JuTZ0m9LPcgu9CPCyoMECctmd8LHE+otY6etTmYABB9syY61rk2hrv
RgbcyT/HCK9TzWxSm+XMqvx2nvagCLkMDPh/JZv51fj2zcKaBPnxsz8rnDipaeo0fEyVRC3Y1F/V
U3RmXojBjIumPHSJkQ537dENJEIA0Ra65u8EM/+ItUn1bcryLcIbKy1xGadrHmHdHRUoRcAodO2C
B48bNVeL0VnGg8P9ACIB04lMNzn5p6A1tPOb4Q==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
YDpb+UeT0rJ543Q8wCo2xSS3gpVAT+JoStgBlV5IMjJoUOWkiOPn691FGChmDi3BTq5NxC73KHHR
1galACCjeTGq6cv+0Zc2Ocm1oobdrnSPHp7TMDr5Zle8FX6WywJCiGdoWBODggZSlbOASIK/PVfY
cZM2z60M6RSvzsi3TnYHiKYHpju8THVoSgRd6r31GcbiSy9TjjARERXan0OVc79jGuAg90mmDEEq
91eqmn6NZ9yLI2fgBjFUZbtFCpmJ8WGxOL1h39niWnRK3ZXnk8jcpnZUlxLbYTPO0Z3vVr1zrvcn
RVQloU0OLqg7M95zSs7NtX5Vzvb6jGbMehWV+WMMyxWmxL2XOwsAwPSeX2dI2r77pioY7X6VzH7f
/JxMAnq9udra3WGPsUkD1G0CvPkCC3zdxjpVaflY37ztX9UONhKtzMQa8lJc1IL8GhXRY3R9Lg2c
HIeXSGkpNNuFDqKT6Khe/6Casq+SjFJq+IH9IUtz6RUZTkbFb0Xhgm2P

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Q+63zFEYw/LeMgxa7g8g79GGvSyIKDKD8RvvC4DHDQuGObf6n9OGZX4e17v/E/+EDEwUhsWQHFDI
Lp/aH+6fNRmhu9BEWVjxq2WRrQSl4eQjfIaSOXu2dlYh3JjRJwiUp4LteVh8RFAf5t5sRQO4dRIK
x+h28yliSgibaWEAv5FaJQ1EFbNwmgedAaSYjgf2A3afBUcBh5Uy9VHbW/zRzdhhJdsVNBjZYcFy
CVLOcf1toCRp8J4U5FlnFMOzFegUbdXFQhq2VmIhPRxWjrfTk6iR4BcMEN9UMij/5IHRAeBdksyD
CqEKsyFxosbI5KVMRZ1Ln75Zipn0JdsGekHkxg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
DPUa5DLPYRWvbPnX0U412yoWvvvHyuq43DrYmDJGTK0cR5U4U6th8icYgizC1/hUAEzt19kM/hVa
zZh7bXSWACYLpcfhPY8dRTVGDZVjpbkraw0ceBryLP7jc6Jt5JdNw88tZtZpprCB7nQ25lUL82Hf
WTwL1ZqgGIvtfHhxO0JF5L5ES5giedwQ6u5ffXG3UB6ELcpQD1NvpW5lAz4mfXyvVDCAPZN581TF
tlAy79iKbPKlJ2zFn1BS2cuRIHHe2JRxwPo+0n5VD5CXVgg+lCYxTnCxI8CdyFaTumbs4IfAKwVI
wSN/btbwDUhW9hAHWHIRo+BpdJ4qeGcTDPKtsA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mf5hcf6JE6yLm0jNCQnHMVmogjLlPz6re0FwG67yvOJ3FuEorru0emIeAKEwgOoxjUYNWvcM7QAH
/UEeB2EIdjLl6glPAUda0HjtaCU2rdncVdM8k6DSMBggc4yo18Qx5F+1TD/RoBgoo0jNkMdDy6wJ
JHjqlN+R01z3yYIMQ9f2z6ZaYncbBYEp4+YAb7g1D7CSMxP5cFRpQznRpYp0JwqJfT9CHzlKgdab
8B288NxeLM66iYodiTS+GSRGLGtDWXpz9yeiuiPe6kJxae2GJyHIMSfluO/0Slc3m24DQNdbojf8
jdc0G2UnrDe5mCUTfYiDmpOWTUJOdYo0FK0N2g==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20912)
`pragma protect data_block
cIyafxskXw3C5QpwxA9ju0dfTWJAe1rOzIC/4EpyS3/4LaIA3gjXU/KZj3O7IC4kWhIT/KNWh8X3
pOIxLsWy1fZsgo16VD9TytZpqq17M5wUeBl/OcXGVbxLYPqNHlsgQTFUSq6iFdaoYcVCcGXhmU2g
6O2lF7LP7yskwoolmAGM1yALPYTp9wrxEIJV/WALkH4QLB32Pe8VOnXxdLD4a0dR0SGh+oYNBZiR
IWzdUvpJD8jOXjaxnIXlo0fyzOCIjQU5Lnvu31D+glrJJKKuApw2GIuNrPJfKzvDSmHQBx+czY4X
TKTk0FPp3wKTFUQWhHK7czZnIir7Dxd0JS1ChKnztHig+IrPmx/Ph5a3r921GB3gQxd9G4jXietS
rIiTSBbsQz+k0s75BW/3WokVZ1/g9GV0CETuEzdmOJmwSEPlJaEvE1bd/XLkBzEiC0B0vqynD7TW
rePOULNE4MhdGtik/rVjQrF1fGLwrIzu7WtK4nrGnLkqT42ALVmHpW3iC6YRAeC7/kf+kLdTU9Wh
/P5/dqfIuMVyChRQG1O69i9NEuvWeW1//uwV08T6lQWq2WYH/i8iQEmFUyq3xxwYoAp5/vTs+U7r
WJBaM0TjJF3dNKnKpPWY47gOyy/XuMt9Uf4DRVgci7MeG7YjaY5+FxCzr8NQiGWfDNisFRW/ff+O
p5A5VtovxXVgjtWHSbXD7f0VBRPiOgGE3uo/jIlHG8K6c3G1FrzR0rXIdBo35IHghxox3VtbLEtR
/Ptip9Iy0NtWlUmTL+zDtkFnbtigfoox4oPn2RlXrdNhx2/uhKIZ+8IDDu7NGSkTvXvFdmvv9Zzw
qNMBC8qfXzkD7YIEBxSRUwA4fqMg0RjDqEL1WzPAEcOYpwwAguX7E7kZjFWNcBkDf5GOpKi/zmUU
fQwBPMoU5T8XOBiyF+4PidIZci7TDCBHWQuswXhbcrp8FjzIuywjH6kBOuyfnuSZXO4MmMMndqiT
3BL1RefbMHwBhVjR6PA86KhrIDiaocG4bQasKV6MQ8UON5veDCGYzGP2CaoOjGfet1FtbRrw9WDJ
92hzXoSWE+tUqPQra9Ug7b0C/qNtXHHRiYrhcmWiVOCf+TboGcO9vc7w0hNga4Xrhz4gp5IpTnBc
pjkHslD3anc6y6ZCqB4dEd3dujzqPnC/1SSpaMooHwkyMEjYhMuG5Ab89yP5zeSLvAP+Vvs+L5C7
ZsxY5iSTbCuXxndMCRt/CSQDx2uY1oj/iYwZFsh22PPyoc3aFZDpLbQgUjdhHZhgB+np52jhLbfU
cwCs11KdRLHFKiFpQNVK+ir/60x8qAL1ogBhYnS3Tabx31xpwbkDX2poyjgE8fn1O3Y/cL4PmNNG
swMEtuPbo5TeO0yaKLdicgrNp166EkYlJg3SwHSY7/yock+DiUxiFrVrxhP39nsG0VQdjHUdbpMh
/JmIjnV6IOScJiXmog/PaSKkUslaJMErg+mNZJzbPPQs8QIc/IfxX+vkMGJ7LtnkVeujoZLYpkOZ
qsyKub8pSA83GjSRI6ba0Q8W8Llow4AHDPDHpWZqxIFPnCRjS/N7SRr+k41HEsrhkgn2VcmRExJS
eNB9MlxpgdNAJa0OJvuZbFgWxWd5TqqNDUI1EZjnfrb3LAVT1NymIMIiH0d5o0lRqeHzMwL6nrd5
vBsizPXjVCZ0pKX9eWMm3TQ/QMqUyRM42SJHYnMvZGtTtZ1S7/Xqore27OCz9z9nkX2AwZZCjn4q
lTZdnbzZ5zkI7fuZSRkhsuX39YQTory6FUfOVvTV8FU9laB0d4oXtQBG6oWO9lM8IGSoNqBLXlvg
/pqOgoP9wOWIbLFvvqjD1nGMFXmMJBLBV/5vqllql4RkWLpBDNwV4P6uKyZhYbFg3YqvOl7sHuTK
y23q7cDhG6T5Plshst0T0OxJTdWHhGRJt77NyWtjvaOroIGnl3OSit/DPkW9BU69/rFabC10xQFS
1YHO6ZDS7Eq2q2zMWuU9M2U3ll8+0ldGa+oNhplcAzwsgQ5g9oDe23hlHiDv6/PoZ5Hvmb6vM8b/
Eqskjm3ydma3xG2+lM5vP4p5Fm4XZt9sxNyk62qk5ukSutOkshsVvGC0vbL2mmoZQXvkHRAKZH+1
+f4sPGapKNFoWpXWI1NVqLPwCYwXFwCd92Iuv9nyjSjdXCtXb/lse9Sq+PNO5+Of9mVLNoLLugN3
3GS/Y8JDRH18czX1FjKtxd9fGdoWawSgFu7y/HUCH1sknE7ep20K4VS3T1L9+kcR4bzqYbnX5PVR
Lpe2Wyd+LK+hw/GDZKFDxBa2kKJb2Q+FIT9iPna2ziNQmJJFZdqi6xq4i6tWaj5XoMWVyMOFwZix
G9jsyAl9sA2Ky9xFJWrTo/0tblIVjp8fSL7N7My0C0oHfnIId22OZK0XhAOqx6/+8PHCdqkEhoIs
M6zhItIEohy3J7S9Zuj41XaUBC7QVFCe5cmViZBhm65WZ3JQCiIbKj5j3mhAwgdtdQnmr1rib+M4
tsJA8054IOT4fC01uQc6/h+aihzBRulq028ZGvOA7NSYK/6AXDMUI7zrROuQnvGmwUBGtEmvIDRY
TnnX2VgovgHbBx3qKAKz927vJALNRSQhRan2cfiTxpzg8K1f1i5cvuktlq0NGuMUPRjewVjU7owr
IPMKFZp8h/W/ZoD5zW8QBex16fu9y5YdbPG4rgVAVkpqFfOS53EQs6YIpV8PDlSNhc/w8y5F1cMw
1mwIOWKShUuCa6ItBZC9RRq0uBbqy1K4eM1munWGu8pZshYfgfZkRHBgMh7s5v5MA+16hSvaO1GZ
HXhXR+iNrKB9bDY7D0snTAdzf8n+pOioQs94WxuxGyLihibzL5Y2XrOYrImwpkUhqtM2OLAYjYil
8AIvqEuu0Il2diIx6oKE/f3LtXO86unbAXM1u2uSJe75/AsJx+yjz44ytggb72hViH0vF8UFm/zK
alBbXJ1PGYBLFxa+T2fM1vQC1WDgPU3rxqCBCm98BLyLLdc8QaiJlIGNB6aAFFNKY9lakKJ9sdoB
lz5ivzMZIE2JWAQ8qZI6UvVK4DdDcyAT4pykROWrq8W8LZ2cPHM+A+VMOs/2WDehkQgKDIWE1y20
VrO0WjZ/Wa1mztm3CgifoYaXEBed/iIMipVV+AHOVbDupSeMBj63ulVqtSoqXjWz4VY2ZQHHUQGE
Cq+Tzqp+Ie3cutpLK0Rig7346uPqr9oKHpu+VYT2s3sMfT2uC57JxoY63VGlemoWUpE0ZmdC2ExS
JIIL1aryYzL8FrCtTuFefJS6yo4cqJ9MTt3hyRa0ZBukBnMMvI0mDC4Lrl5OZsUENJr9n0JhI3nP
/fjKn2CoTFLV7sj+041olJ0tkr0tflOQ+lz0lAS330tm/73yTxlc9F9JznatVteBFt6Ss8mm99Us
nDY2c320SgMDgAOrb7PMvxDOVbXBKg6+vkI3tUp7h4UaI1HviZ1BgVDnWcd7h93/nwJ6pacS+EvN
7yq19uN4V9JAM0M4XAKwHMuiN/oA87e3S5wK1w37CJasm5Mk14YZUXP44gWBcvBD8F9yYEVqemz6
r0B36ZCQOZraUEEdpi7qDMQb3sZKudKX7Yy03LUwxLJWGYn0+KgKPit0O4+t1uhmhGuNeuzIm1zH
gkWSqK63SVgzoigj+iDVYHACpRLZ3nIiFBgFsx7hNWF4xC1hxxeg9/QEGffXq9NUw2rO4Ld1VqlA
u/Q9GmT3e5S/KbbzrUoIkb5JNU1/4A1KjdimApum1hWMP/L27DL7wRODF/9H6nl5anPkqr0+GAZd
GpNwhSpQpYE+dAK//1CQ2h6c0NEG1Q1azHHvOABNCO6PE4ibLPG+C4Du0AjkHv5/4YUFcwk0yQNt
DUdlzFUOg7HnPfFQr8FAVe2jEj29XRSv/Hp0awnvRdhD2WkHCb6zHy7xTb8QUjSz0IO/C50FlGWL
841qq1ucb/DQvctOAvqnWyO3V9+D+lujWZ15hJe1I5TabTNSSEZRQJNALKlbApoKtyMUcadw1C2w
sxjftjNERZb0bOpr4bYB5zG3hh7gorvy1wpkHNvGbqUp+Zn2cyZfKSLtz2S/vXLR7OeBA5k9V/3i
FFDz2aUtSRPJT6DWkcPMADaqO5JqA7/IYDCSFuWTcpTdPxB423YQecP8w3vRLc5p06UCje5MSbrk
kgIliQUeboB/qGoYgL5Iwy0p2Y4Kpap8wN2UAJTkl2/fTturKnK4ISLdR/dkluOvpFDXL4x6Y33H
SFoTO/O5lJpqqb9cRD0waP0FK58tWaTtX8SVtrOrJT31zFvbdfkxGb+5o5XSGdLdVxToGpyfkb/Y
78FVOWDOsvRZnrognTGBMaQnYHx3ZuranfMLh8GNglPFe7BIunRoSJ+3k03wRcXfEdMn9C1iKtUV
9LxGtnXFx1WObFQk5FF/9qlfKOs1XSzgNZH3hSPPgo2OSUo80NZ99YeAsatfHyzX+qpIIzjEN1KP
rvauD1CT2wGmPqopElu5y5Afll+0Y2h55chGTJZWu3TtoJwAFzWE6SNMCsSEl1hbsC/PUo7YGWs3
aY5SaonyT09ZssVYrbrbdEZ/zqwe+/mmJB+ZG9p3a4XgHz/q2MW3Xl2mkITvWulkf7gvGUg9tqsi
vigenFBCOk6EfoAtI8yQIPLuyPJh2liikCuWkq/9yl7W/quuhLICYBqLZis3NxWF3kV4QjBtPK6P
Ufjyzn4hFZFplAcHPxhE4/FvDNu4gQuhjAMunNBO7f/l9xYCZFE3s3YNX9g4JfifegcuoMSTlUM1
8NVOts7Pd/Q3A2lRdub66Rfrrk4gW9+Qw9WbwNukM3tAgsQQ6YlbS+a9XC5JUUvVKJrKOlVjYd7x
nJi8DsFAA2wdn5KnBL+yjvP2wto5hVaazIbBy39izaaR7sDNTo40989cOKLdA7xpV64Xd1WLcTDr
oFBUuN7TGo0n3/VOJtiSPZePxUU+6U54qYjpA0LduFPeFVf5Z8uBwyWHmSqXsnJ/dFaw8LIzOeb1
sLniK6KbKMei1b3VX/A0VbnHQi6DzxedHvGOwuD6eACFaBjTn7YOV5+O0ZdFtgSVQD7Y1eU9DzMY
PQ9crH0u1zXZBXLmslcd/egE/kEZigMjsaayL5XCEy1D18NLTrJNFNUX3xSP7edhylXn7tC6eX9X
9VuLgX7pOms8oNHT+IuSxxm6MROK1NTxfnhSWKCXFjB6HSNUKIdaBsLelAfBwAbbixNCQyY3YuE2
+j7oBoFZMrly2MVhrNaxZG1/oNT58HvS21ilTlDFB9pyIIbpuEDSjBZDPpdzivQrMQQnYiFHtwBN
vNlCXLWwgmCAvrU+06oLCue8UaDokuFWN0ah+uOsLBerHt/fp8Dhs97l7oZlHyE5tTnQZ5dOHbej
Jyo3hHCtj3IMkSCfdw3jw1bqAjlZ5APuiRWAf/YBvqN7ojoVpVPrPivY9s62KeOH5q21cxttoKD5
ymxqSklkv1UrcJt6UnChXN6sQflbafrxMcEV08fhyjFrgQw+3R8zwiafPiHdeGkMhaPXBHE2wfgp
efB9nXr0QbbjxrXUlBmKcHaGuRVE7jsy+wfDSsVAqOaarNRCMdefOyyl8IVb4ZCqbTeMWpVwIocw
p7Gb9gl/BCAczv1dSO14DkM8/BRmrRgBzcRrhMTHhUhHKc1mFOJcXXsRFAwgpIyX02v0W6ihs/wS
eFP1Jl3kQXtdohqOxcW09vfZudPzMN+UBnma/uR8N3sw81722tLjGywRWZeQyfA+xvcD5Wd1C5mb
lyVMZCNKsb48nguU5YG79iVNgLERS8ST0JGKrEdvznsbnE81XTTcU5OZR7Y67xvVqQXri3WlG2Zu
Hi/FkHHblcQvljSYU8N1OFDO8XB9iYSdKOLRoteSqQqe9cu2tIV7GIkWl8e8CoSCjct+q5zNFYDV
Uv3fWQcP53UqMfqj9vmszjFOdkDadvzW9lAqSjJxfO0bWfeW32LzuNZZf5AP7jJNOTLz2TSSGNQn
weHA92BjmK3hv4JEkQWRtN0VOx9E5/KY4YX5l6xdhc4qVqTKvp7svexzF0DlfOANIgd5hT+sjGfQ
PvteFdZvLxJkCEwvu2sK/SZ1lWTo5OTO60OlIw7PNGrBEbUulK68Wav0Kp4d9Vb0Vl8Uf0cgJbFs
9ApNx6OjEmu2yCIfpSNyb2LNgMA9E7l8bz6nHYRg5IovKGJ8/vXyKyJAhhZnWeM3GFEHVf6K9lRe
5zG09Me49I2HtqlXEegoQcKDQy93VMTj2F1+2Lm+D0x6XFP9frs0BTu9brGYccK67ymy/tVPgspp
gVMUbyJyBEWEV43lSs2U3Ftjz+Z7WVvvib/qVSzUjPs3SiT2QmivvvqktwRJS998AM69448djlPe
r6YkjR2bUvei0m9TmelFdSvZomst7DW0rut7IU1cgQ/pc3QdPwLNTqY0njzuK6dNmBqNOtuJQ99c
9hf+JXQVnQH7mqEXpJyx8knrDttogBwd54j5IRDPZ43EJ/Mq3c+xp4ob1HvhuHi54iApTdqdVchT
n7C3ROJUKp70kmAQkwlnShkVlmocbD9D+qwOXJtG3t1It/CIaGDDuVMMyK5cpJnejfjnsXBsH48U
elpFlA9nJPLOC+TAhAeAQg+MJtzshM3z6LAZxWdiJkGjl9JrE/qHePX7Ek/CqLfb7mhWkzRsyAbJ
kvQFvVpPF5RjDM+vekuWGBcslTlR0X+u9/GjL+4i5KL8PhNRkJJpROnMil8YWYJW1AxiMdWw/QMc
dD2eIwRx3pdLas8SWb10fgWewwVS//SyUuiAYl3KLogbUXYK65wHx2oMKDnZ2Eul1rZMnUeHf188
JJ9raiAvwpnrk9c1oQK6xyBUFER4ezr/vvyC9vbkO9PPKxNtKhSwoETn58DF1XMO//uY+rJr2ecu
bMmccs7XlCk0jyhYzPG8CPW0s+u8Tzrg3KgC/gkyOqjVoLoI/SRJXKd9foRMlPyav0JrLBgu3xc+
eZshZoNsThWjCzIJkgPfaTn+ADUv5tXrFiKoPJIz3ebXRtGypU96e2Y+uK1eEP3WPZHT6pJ4HQNX
34AGzKqZGYJ7ZgIwzxvWw4ibxGs0mvLYBpzL/wWPDCuYaKxAb1sGkNGOC5v/c41NZv2qGWAqlvDz
bVoLrnQl2voqiLSN6dLtMfDBnwD3caHqWGznjDgYygKLue6EOe3BI3WAZwz9DJXB+2XFUz5OzO8Y
qkAk/7RcXEKDC2z3z76EA5xYCLlhDdpNwVIiRN55weZCKI1rUKDcq/hJr3W172680cU9oRlMt2ol
yx+lB9u6POt4R3wbD81PzGnM1kBmFGQT4MaONxeahzCwbjLOKozOv8yIJJ05YCQ93i0WjROXbdQz
ecIViFaWPKHGzXdIiMOC/jZ6niAK1BzhOH77paJ9BzHiRO/x3mSP8TIkAWn9Z48eXMtJmr+7oiRj
3LUZV6LgOjEcPSZSOXwYXDKhm5kM5ndwjDFgev+M4mgw0N88eAGepnXc/uA3Mx4FZYXoJbawxNwo
2QudR0kQPsMnqgzg5hOKXXzvC0jdy2HTKVLf4HCk6v7KgizDBp5vOA623q0UZ+D7ZuQux/NifWBt
GS3WjP6z0FWk9V/gYyLW6CCn0M5lQunjOJAOfRiV5yo7nnUQGvj/fVQLMhxltp5swM53PLgm2+E5
TZb+h5NejrN15OdgH+azSKW7073hVPoQuJdTCvtZItPeS2k/hEQFmRGsADoPURVc04aTsmBMPekg
7UNlSh8miOADg+y0tHBKEXKrFzZNRvpswOLfJiNELf929Rg8mxD+/ILmj0uC78BKimX9VqgzHwUF
pvK+4YVFpgJDE+LDSFGy7sEDn2kIHosgsz+z9q2udJy6eH5NCt9D8gyTZBhjYuWt+PlafozxfvUq
9VMYJrh3DevB6hF5opjyu3er11yAP7c1hCiIgtIajaRawe9YccAGK3WegB1UvYzS2i7aPTao85BC
RsHEq4enc77WeEUe/eVAFWXcP6DFs36M1/BsxT34QBDKYnSI4FOO7ri3fpYtZkXQVzvPYupsvAuM
QJG12Z/qrDz/c/rDq7ijBXt2UM0V5dp7aWgLS1xvim88nUcEyLVhZoGyadI3SB0g9KViW/EOHvqz
5M5ARZqcmTLARSIahrIvkE62iuwkq8hIkYTT4USYZTEMg64Rq+DpS1lD671cnOgFi1QqhMU/ZuXr
YmY/+LcBaRzwuxU/I3SdNJclLqxw7aEk6qJBMBqkMIz52S1kru0dYQ5XrnR8ZcDZBcs8T3FHD1qz
GAmC1Aw/9EbyKCpcdFeOsigKoVdUKmmnTvOs6nJC4VNHA/N9ri3IqyTE3L6pL4mLKY6SlziPgIcT
1UlYj4KHs0MZN4d6c4+ohNH2ktINvWZTsBwhL9uJ+bpuTNdxovCZLUq3s/1XRiM0X5RURaLAaMAu
pcZKI6jut+fPeqovbmN2ip01vaMQolaC9oxzpRc+1rqQ8XX9o/sNDxVUJfsMbWCESOKCwRlhtvCF
yo3WBcTMbl8jspPlhq5uNPoQV96/o9YPVHq0gj0f3QW0wOU9l4TAYXiw3cithafrJdGppC369CqY
qBhkA/4x+GzKQFSIJSX8jzSMHeatc2CUM95QwJ9K/CYavmY9ED3wDS/SOYEzSQ2u392rfk6aOL6F
uEGhKmbZHETn12iVeMjiYljWB9+3p75F6KCE43TJDna6XUHVn4zRqfKUhGknrjcpGGX/UBkVrsAk
s3PF5LGArT+WYHkJqAiS3/40i7icoF4FNq7yknlQp0/YjA98R9N7zdaTnMCY6aXRj6KSLl2X1ykV
qzn0IuC2sqYmwz9tad+/AAqYrfWzki5UztBPc37gkIlixfyVWsn5WWRdoLxv+n2qySxwKzCyXXAo
/y4P3v4cfBerUMAhvNeeftzNIeA8QQlNf17INy29g/l7VPurKyvFwrhLD5f8QQKLRf1bGOTVEiYr
2sPF4iTxo7cJXjmz1YoXzoW+TbpXnYUxcGGk8DF9UPbUIHPuf/tGFuot16CAjxbl2Ta9oEoDd/fO
VJdyGnDkHtTNQB3wnHw6ZNW4kL/WdeGQpXCgjcEDG1MeQAWsHi1hhQv8sW9dZIs1Fz/juljVChcU
CcrxqRpHHpokpKFoniYuz3QFIy0axC+K5+sG3TUSdb4bxznQHe9QwD3qYf3YoC5Cs7RaIyBO2riN
45fs9B9Ki/dqGeZ/JAArk64tVNGStEekfJqiqQHTpv5dxQ0xKZlqx1iPIyWSm8UbocU6HHEi1Zxg
C9BC+bTJnXgLIMFHUtAz8wu9/K/CJwswn/tdtNVhCy4R39OX0SnnQcTc+9yizK41QKG2AfyTG8T6
0BOPci/97Cg31zEGCAdd92oAGI1ygkZaYIktRI5cHWUjGinvYm7TV1w4sWw3UIwFgbSyuvcP5fWa
1ErsOoZsHf9C+RkbT0jhO5AaPTI+3iylHT3/1WTXFgdlvFMupTWy9m3v+eOqQNOQAYpQMSJgTBBh
dz88Z7Qhlqdr9Ibm6h2GR8j0wOKjMN7v+Uyb+dVSCnSNrrphoVQsdVETRowWZox3+mrrOvlRomlI
zSENJnm+CqHn9JSCvjrGFYrSNsFcM1KfGrF5qbSIrg7Aey8nli/YicCKj5drIdNmE4vcDPu3c+kH
4ypU6YqfxjHvJqPU6wTuxKTgXxS28KgZY4o+Pn7m4R5ir1wpQci996u7vHyTpem9shUdVdzN/fbS
vo2fxntAbH73xZ/04bJwzt9f0c081O8kgxCUzcdoKmTR9cysnIkIoVVsuym9UthjlGFesQDN6gKN
h0N7PgdoKiWhY/F4w0Va3EKPG41sA7TSnkIfqEBN4UeoN87Wg2zleiQrxk3cq504kQHqDYe8S+aA
32AmEx1YqM+8b/LynU7B8AG+hIe296p4+08lNvtuKpKRAa3eoB6DmbNpRqz0xPBaWJxC2y98QX/q
haRC37CVnLeIxTpJ6wCpNZ9Px9jb/Ki/tWlNgpVcI2O6nddAFAKBrvdt4c0DUDR8wGyG/NMK/g0M
OPj0Vx5Rp2HD8oXk6a8ljUxvY5lPq+US3ANwU+9b/+mDDuDhOPy/7VJddurEiUve3DeOOJlniKKD
zbjZCHAdM/WIdxxy0M6z2Eq8VvBzmcJc6NrN40oEniCo+v6S2QIb+2EAaRQH1xwOAALlkIprKYog
FfgjXok8k9n2nieKtb4SD5sjayGpzCc85OZ6INEjcuvjsvLpFxqCgnKMrHNx7lHVsR0bHiGpks+y
fPTQ8uGpANSggdD8HV2pzWz/zUx2nE7CKKuXRxGrd2iLrgImpKmrWNhItoevyC5KcHU++fowDUG8
BCnYmIbP+IZbHcy0/k8z6DwQkK4rxLaadevkIwx2Xv1Y8+J3YeYqq9h2K0/BK2DM+DK4XZBEVslJ
JNUI6NfqU6FF7s8rmnNh0UmKe9zE905CYjCak2qZA6ZbeEnCrz4mkqoIEJWT2cmwueNuDpNFX3TB
yKFhKCN5wgiC8WCUMk+3IWYkOyw9LoKOz7Itub9CAwaicgrgOLPIVlF54C3jABDQ8UT+yt/yNXqp
XQWE7R+i6AZMQ1kl/SmCH8f759NRDhlQpwl6TC0OASo1ZOntqlk6HVmII9KSN4q/da1zrsEVncnF
vjxG9MsiPaUJRVZmKfCCme35BDSRxRevevZZKjBOsmUr9rdEqayKsL98rehOMF93nnNvJ4XULA3W
EamP6s1T8NnUoGxyj2t+QcWLDHOSej4nII3zRKE05UWmVdPvmjnwpDYveeftY8whm55grXdlgq49
t4BkxZ61xLzHcaSoL4GcDsLCrp55xpz8solwXqs7U6mZ4ctwarDJ3tNeRJjmwj8kHTTfEshV5iUz
MZhFRCj2Bk2ZjWzCV5whnvYR4CvxWcsTZkUpkoiXH51K0CEppFND2AA2RQ6fcVo8O0r6xgA/BzHH
t9QMU/fF6GnQgya33ULJdxKrnP+Up9pIkXa8S+XX7A3tom/1ZN1HM/4Xdv75RQMWZLsQstfZs0gA
lL2Sg7DXfeNCmgxyiv/xkwcdD0BWaOinA5X5h48tCL4yFFgyWHgnRnNtFTeIOpKVRugmBG19Vm0B
BjbYMF55+Y6pbrY+Ua1OZQcCWGpf+boQZgPhBVCgOGzuEGomSF0hTxFlPTZidb36PBWKkFRS6+1P
Brg57dBT5xyoWDAsvRKQQf9FdgljQGPaDp6G/GBAVg+IoNukF03iM2esWfJ+0AQZT+6uP6sY5ZCB
biYO/NK/zfWqzltxO1FFGCsVbsav01k6NV26y/P2+s8vqKwubM9kMyX6iITVMThGW5jDFtQEaLIk
8xlyCTOCsh5+cMckucyE1PT409H4nByL1vuX+vtnt4Mgi5yxDJ2IrVnahfFo9qT3IfNlRDZj9sHp
ssVhxC0zTlW3SH1jv5QWH/+ILY3bN5BE1UEubsF0q7j7PzsuPHAYUuloht1AgntGyJu9+/JnfOd9
V8qA5Y4aYWV5ElnuX7yFVYU0N8I3gjTRgwev8x8UpQ2X4N568yGcyJPPfNyjZqsZUv50l9zVWZSj
VaF3g59BtMkGN1KTwG04cRyyG55MevC6LKOAQVAb/WpgDOsq58YED+Mc4C1qllWps1c/ul1MO/9V
+PA1LeGZ/tEu5qZpk2wMdx72ZGfDw9ijgjF0f21mujuL7JHgxDo3dDoIC9O/fcLF8j2YAb9MnwSH
ALN4/x6jo9FWK8lDfXC8TZWa3bE3rslYyE7Bzt3cFQgI2kgPCq8nAyUPrXWWS3703PSHhtj1/NE+
VfiOQrvygzbv1+CGnIdzB5dq9Z8I/eJAcPA+oOmmzi7gMMzfWXUUOvOd5fj9KRmLrGMuy4D+UX2q
ajEOHP6zUz53j0hE4SzKxg1bLXUH/M6E1jWoh9TeLpY/RD6VPsdqICxanuB1gO8gefH1HxQ1u4tt
sPrynl7ImQiyg7jn2KuwU80slv8l1zPr4/YVg+AXp9e4vVqyG92bk4/wFPnxc3rjmLYYFJ39ZBIk
7lHV5yEqjT8gypbJROATzvbQ83Ex5EFxJqi2PAqsEMvLySeKLj0uWWG3zaJJtTlxR4/ADh1l+j0h
I3+RE9dRyJeeX/J/g5U4afM6nOKp5ioYQ0vOxNW+C5GqVNmdBAaqTuzdfXmR9r7iJmgTNnF6E5dt
978lmQyuJgOmB75G+xe25i54Htz58AdEEu5dgiGiXNmjse0B+ZMf6bv8GOSSpA1Ucqzln/sznihw
YVF6lwfm2WWaVkFcbHLBi58deXuZmskAh+6rbN5g8HeDvrIsYf5EeR0A7b77VsBmC1npFi6lt2Ic
vix8rA4FQkBcpwZqXuGME9SOpbHUoc5kpb8NpinEu3F5P62bPuDQIKPrp7RucSE6upZOcNSsyOLG
idW957NrouMsg7FUmOEi27ZuLeHjGHc/yoSNqGivXVIXvR9BESAEWnCDnq46DbTbhY9pztqVQDFG
AsCL1J/5tCgC9tTqmtKYDDbMdBsB58gF09V0BKkL5XInb4E7J1t9oLv6VQ0gUOXrJImaaFu8kK4b
3nVYgLdTA6PiKh8g9niPAgdaGUAxxiH2BvSLUQ9ZVKL8AsEHnkToycDYTj9h7Xjd+QByuGuzxFFG
+HNNkQiBDt2TGVzVmQhjEWOvptCwKLmJfTgOK2nFST6nPoCQOLX8P3qLteyGOhBVdCOOavpDJDFV
WUvtTQo5bbnORFjtlKZCfwXT4h3CmLGQxtu52IbvvhOCFPo7hJ5EajvH55gzey67Y4XGVIlSKis3
mbbp4URPWDNXqgefKSEJ5fXOS/KdVVpA+5+cvLqZueLwPA4dWxye25QtOXyBEhY1O3DjpNkzjv/b
FSuMpddmK2M8vPphC9kyFjA1wNWwouhjfLOw2k5FPo8PzceTLD0F+c7dNKKz/ZbphQWIbV4IO8tX
Gjhc2bGtKHa2BA4yxnyQeK3XwMvTDwetuWbaibCI3+yw+jUUHP7Gb5DXgWdysVc2IZ5zUei69o3Q
miAgq5ycfzOcHd5mO7ACjbNRVMWYOp80lqgpSWzbGf8uk893CMSOgIo7LD+EcQ1yfXc8oMjCCKhg
Fs7bExT+HMd397qybVzgXYYXpoyKGuU9CKU4SNL5BAtX4gXqoDx657xDWh+I528UGiHVtRRlyer+
+MtIcfqViZoBwjv07e/DihKphsFBSdLD9Bw9KHh/3kcS1/JNLbmLFr+NdspXyuOHfFsGVaNc1tux
YDC7yKSdoq04t7Ar+GzMgJOOXsU2+qgg97MKLTR+zUkFLh9/2+UlHw1iCwdtVuH/G/9kJEGX/bxc
bPod3zynVUAxM707avnzMR9CEKe4Py7I++TRvC/p2cY4DncYCXCj+EbFGjXW5Pa/jDcfcgHvCOTB
kYLsCPjoQ37vEIo97bhdNYREC0tq2oJ1/MijSF7+/L1YJwFdsFy5dX1Mt2mOssoxjJLJlfxcdz3M
zlMKXX4oJz1kUFo3BzsviXjLY1ynWjAep/vciriNk8FyMI3qsbupByLFdOdYF43bT5rdsYBnw4q4
DwTk9KkR/20xHZkJPo3lc+9drbeHKjpeBE+Zg0T5n5wYHnDiGoTVQQM0eA85HUjBJ8hvyla0ZcIL
6oXznaP75znCCPJkYg7mTfvSOqSD1UxNuj5LCGA7erj+S93IV5O/pLLvSJtaHSSNDC9FXm4S07WP
65CaHh97bJ+Cmy8xRiLLGW4L+2F/R8s+SeFUFjLNOw210+X/vM6rOEwq90hJaUWRs6LqLfGISWoK
YiGfICDDi+zKJFHg+ixsBOscrEwc/xAUfO7T2W5EkYBqscRGNg9fZosK1OnQjFBpteElD/SFVSfc
mT00YSwM+zOpIEgD8Rc7dkjBted+dGemNFF/iWaKpCPwtAxqLPRMXGATJ2GJ3tezjtLv15d/V+OP
loEDHttUU6BUmUgkDUbdrZmQYrugBrcidOLe3SOZ3DXPQzvu7TmrF7HpdJ4wPKgPODtyNcSV6eRD
q1ydgM9CO30ZsFJblLB6cfGS3t8DIYzLDaII/dt5TaBhhvE0/0f07iUqJ2UpdwFddip9x7mfxWmM
NR3QVx9mHAwrLULF1eJ6oSYngIvX6e69izOZLMRwqjDefvzVcHpNWeoCvxVLE6vdjocB4kT1+aZR
qPOw8jgJEp1exZFmvyrLVb7okERvwJ9CZ1KyN3qom7PdsIt5BXRI2zQbz8ZGLHORZzYey6ek9aTM
OOvVmnA6Ue26A9z19WXApjX63SFN/KY6Ms0zcIWbSCCHVeL0+5MeVYjvZ1nCVW9TP+LGoMerk7cp
OqaiVob5oBhfxiEx7AtQMlc3oRGQPXlq0LdslydQynve/dsOvF02qgIqqNBa+scZjETE0d2a0X6m
B2VazbPglbcEM+TZ+lICAO47GNTKbmNTPtswHwSoY+fvcU6ChDCa6aGvdPRLbThokZIpKVZbR+BE
Xi4G1DEm6JoIELdJULFQWxjmmygE+bBVTnWFaaHRGBfiX76+nVOLl2MBxvcutbCGj43zBn7O9y/6
axkqiLAOD73/zoOGjk7Hdp5dYnO0UvyHg6rooZOXik0WW0zLJSPtSxVSF6yIwSXqDtHuXS4R9Y8w
WNUa9YdGlraIXaiKG1OA4QaiUPOzwE+wH8BU4ytTwR26PjT32/zdQmL0cQ1Ps/QZfSVdlDMTcaS8
gCrN2RqfypZGZlf1idAfJCs1GI5hT+1lH5L/42POgkWvNBR6Bk6fWznIbWU8yYcZLY/FH38lYgA4
PowX7RQLBRstpde6SYXepL3H6xGmbdkMaOj37fuZKaovmX4a1USg0tz5rDR/WnIYlhP5RttDaOqL
HldJbfxWO5xgPwkCfY5mNBZHH1ZP6Z7eNEc4DUKWd2cEWOZ1bndTfyT5IkoCpyEMkAeLWti3I3rq
43pMDLjZBTg2IrLJY8PHUt+oSGvaHf/jD33fipMq3bMPKvj7Jo/XZlQ0z20eAIUM4VH3Uwro/jIT
Wy2G3e6fnRJ5KSzpiXPl9EQpC0rBeFEeujOQ3hRZwn6MQ4/J8BusPJgB5fB0qYelaWLtfzRE4odB
5TKLRTL7bsNs0TZWuV+x7SZpnUc6kIu1iE5jUp4+mfuHEW5cxO6dJvUbxntnHj9OpWz8oiM+dNsD
Q+fvBMEUo7V4jDyI8i8d1Q22YCbANjhiHGdvipmgmu7CGmKw472aW6JZ7RulbnF3Lvg1fKr3ocEc
KYl0lJLBSPbQaeUEsgXbkCeSf5YsWOkk+RnGHypcCVc4/1bgD/W93C0NTLiY4WEbTddlsUpxjTeT
/bBE2f076UiWsN3RuZJko6XUv4vRKcWqmXwEp89yPOUauQGQZSLLrtKbKZIWO48+FyFS/RL0QDjd
q91oAcs/wkhJI0kQ2t8uZ40F4QWCBwW2HfdE7HbcX9KotXo3G8QuSR1J6K9YgyanyXOMiJJDQro+
o6lpch7kk4b5sz+ZhDVU1Cki0fqfhfAS1yA+QqffaWuyr0IkALKvzCm6yO6g3e24Jt2mKxplUAmQ
f8LK8/DostW0RZ5xwnsAcYS6zTsLWySPQz9GafXQGyxE5dwrnC/7tJBl0K7KQbsUtDgqZh4obXu2
8LWgAG9pnuNG8BMXVsIDOjUdI2A3vmiZ2+M9r7g560okIWwjNm0lyk2LC5qHphUzHlMZo+iqJcss
h1O0XhIlGPfTdDAQ95SUNyAJvOHfgYWkX00OX0BnkE+uAROPc3JMF7271Dwsl1eFBurvic3UMWtA
IUBOHqwL2zVf7a9l7j1O4/ni7NKx6S5vTJ/1Sm1nveim6DfRwfrFTmXT3eysJeFwIDd5gyQOdDZa
RGpFCcMcSmmtE6wNJzjwerUN4wNOdQKXM/mAD85E9aELQggitpdOemBmlW32qJzNjMsM90WGLMb/
NS3CsHgNoBBDIQuwFSBjFECPKaZOr2eTbB/JjsPkaVBhkA65kxG8jA3P3rC9bB1Wq/qFLj/LPKvJ
568/IHzjzgXYETPwf8F1yliLihwQfnNl1Un7qDKJv16x36aElCCckdii17n/oZeK1akz3VNQEBMr
PdmCMjd9gy1EM8CDi4fWX6TyE+0lg2oQNJnH8kkcL2knoox8eXxGxry6DfC9K1voL9ph17yi3wB8
hld2tEw99Y7swZYjp1qRGHMCeh1gctelTsDWdoZGtGGwDVokvhfKoIp2+CZb6gFVWMg/a9Dyv0TA
mc1hzxzcmfjoYw5jDsUej5gr4QrjrLJhT49sFAWliOGUfvaBXS8ASttJQO/4N0ngZt+pxIYy9wsi
rLDG/AzvL4vnFnxs2VnD5kjgc7u/grLT+Wma6DdhLy5K2uDaFbc8Cm/Zxxu73+34XxTFR/bnsHym
WJqVcik+fPniF5SZu8t+ZZDK2c4FYVYmZ4gWDedBX5apq9JCkvLOAo/GdG8FeAkHWQBrDixz9z5k
q4EHw60deH2jFln2sfaT++qJL1l90nIXu4055BiE5gxexZqXc+km3w+DihS53GREzRUm6rMo7TCp
Qp+y3eHRxrbh/44vO/XzvwCMHNkus8/jdHhuLq+GEIUtiqSRa5oMKIz2KIwehZvVgp8/+VHYB9UR
Oo6GNYR5afEkHBKN87hcIdQbAt1e2hkmcoag2joIm1hT2lE5/edjDVSoaEqsvShtSRNoe6j/FVBm
oLLcrFdzVjzgG+5cAZAczCBEzUCkpE80T02Nm5HTr6xj+Fxlelr0cUyLi3Wg1ulz3QZKnPXyjbtp
7IeKSD3FAz5Sraau66buHHjnn6ewwKw0VOmkLywfwyMP6+MuJmLBv5+Ucnr0WQVi+ypzDG6mISkg
1dOlVa1ozoxp2PolQnEysxuqMSLll05LNiU2j01RcBuGe0rvpGZmuhIQVLxp6+CGQAw7QX0+xAqb
3iEkaEP2EKXpdtbPBNyaKeTJQwE1oEdQs++NmrKW6gBtFxIZB64nvxG6kmolFumXy7y0Gsen4dna
QddjVqMxP9bamYsoQu4sVPFRRBF09BaJhEBoXgF5Ar2AfnZlhCjnl43yEYKs+RMHY1RPG/QJTyxn
rEUVIlUDKy5ATq4e/6CWrsvh77HFfbsqOI9I50atW0nReGDb//r1M3Dwq5snRRjqpfJXouA3SWbO
xxaubEZpSsSGMBZAHXBhtyAUcGVdJdUs8m3WzWvigHUEa/PvTRA2Yr+iqvyCaKpDlSP6FXjSQZFo
iF2pGLgyem6ACKAz2gh9Vyqb7rgiSn5tCZVtlMZx8hZmIdJGiv0kWztD1mMxHKtF0KogbYQmLSP3
Ky2PAJ8XAKuRWUlNjDvSmVzgf2az3SHWNbh73GmVqTFVxBCFdR4+xCfziJ2QEazO+Zp0KMXk30xk
t0qqNp/YPzqKvY1PKsd6ycUkeNNwdm/G4EStuNT9apNm9CglmR3Egqst3ifkeofLGDkVIkIIQiei
a8AeFRROHTF7siRsv6MruCnfI2C7NhCmlgY0alK1fROWfcd7Vm0dUIJcCMmo8sHrb6+mg/xpt39o
iiyrTf4nZ/X6zS7GJlSmSr3g0rIdClwFdNDDWanSlIjaR9P7spx4tiEsxjJsCfXw6XwtqI72Ds03
mH4OpnLG8U/xKz3yXkPU/A3ZYAar2q2XFooKBCG3XOFvStu/B6efoHtaLow0j6sTC8gDUnN/snKT
hN76XohDZ9YfIKj8c41568Zd6Mmd1QPSFlwjTmcQcVC7vACGAgGV2r4uINxexS+TosKwBL3oK2xe
EPSLCDEqQkkkTeAlCsO8OJBapHnVrNF4blINAYoki152IkW/uCizZCUHA7y/31tmmmhErzCEESw5
/TFhenVWnbxHsHPHTsYa0lDapuVMAEC/st1HwFI1pdZxl5JVse9iRsbWp6/KWHrkZ+q8h21HUANQ
rTEHbAL7bxjpz94WvvMqnZ+LpEaiIq3L9qfGf8eqnkgQrJ5nqBMIu+5gM1s1gt3Sm3vEhb9dsb95
tOVNWRtOukxXBcRvhyM7sJ0JgVjcnaaxueirO31KC04xSoOx0V9e5ymcN4dgN4HaKJMlEx1QvUkX
Mj1UAyBqXG/mdTWWPT1P16JCKdP0KUVAU4j6p6xDB3MqwaR29o9C8pDfo16tNDee9XgkycnmsxAe
NviwP/+pMUYJ0MpUz5EBtoW16H/vzm7bzwPRzPpGynmIY7SpXHa1oLMf9HeBkIsCGh2hM1Vn3jE6
Zul1R0jjnnyGX3q4s2WnHnuYw8R39OuZFnRedPyMjDjSH8kGk7DO6dXKzbWhRBYlgsjXDAa5oGq9
EMykSyCNZpzIhun+QWJJdaW2dpXaZ3jE/+fe1znpulBpWl9Qlq/y7hXaWnSxkNkm2lxcxV6VFjLh
UpXBrfZ1wCZ+6FUpch5mtBNX1j7nQLIV6VMt+JM1Vn8jxKMKTaeLqV9/dYP38bgKP7KNVOrb9F9p
v+ObZ3Yi391ph9pDthik6j2aEIU+DQmmAjF3NYnKfTzP3i1OvHbgfcbiBlBPg7fUNEV8VuUr3F47
G/sq2b4G9BDNd+eN7Z+qcp2PXSARNjXniPLISE7FoHBlPHwAr2TbQ4hciUI8UHliECv4svKIy1o2
5oAeuEOxs3+aVw7l8PsrhNZ/GbcVdFb6vyI6pqF9Fepl2KThny97btrJvoXMAl8Nx+2/ft66zuJN
spIda6oRDCILs+aXJJuSc4EJvttDXma7tNaU8SmPCRm7rovlPEtaceYzO1v9sJk9vq5E/FZH8X+Z
NBuox/YfHVUnAN6rWe231DUwiA5xBRIe9CAs3KiLP49RdePWRAL5ARrwX3XIy5X4dXcDDJZR4eFT
TLfPvp+SCuCq3qwVXnLalfz9Xl81K4HJ/g41RwM9jbOSwKGsJQF0vS6fthCplEeGoDHtLAy07g2J
Ja82xN6K8qNaquinbjc/6vn+3k5g+o3sh9ieN9pF0sRsmTob/y0uUzloZBPiL5Wqv5Vg1UVqXwJt
qcHwqK2dHZKVeFEKq+FUYmnBHNX/1DbmelEvCWxw212N+u7fZv/0RInbEX6tiaMXO9WHu/TQIoms
wCR6gwB81GQg+zo0c/LUk083BW24XPJtYWuy9F52q9fT5tKd5XaohjFcqMh3bfChP9C8t0g4BJZQ
fxZ0HR/ufEna/cFlnQTBiESx3xRgqkFLHr+msNITu/6CjxA6YbuVRsoM7Uou2OwwZ9KPJfPGUdWO
NoXYOibI9ZqsECwI2r0dT/djOuukpD5Cq7dheJyD7LWjcgVwwPZ/ZdMqClecS77hhWddCyP/HBUp
CptTWoWM8l7GP8PhMYZ1Q8G6q3U/cU11nrS+bd2FX6SV/z5oGQxYrwBXyOQ/xc6ex8TquYvrSz7S
bk+3Kiw5dvusAEZzeiF5NKsTuBPxCnPyIBEsIp9YuuDez2DL5378KuPKRWxBtnF87sylqr/5hcj1
8F5EePmpimTuZWIjc2d7KKQHePw3bV39w4e/kaCuY851zwyT8vQJ9BTlQgHi6g1XXRfZCD7Ht7qo
kHRmo9C7aEbbX2WR1vHCET3yUQ41x0eOf+0AXMB3cHbJMP2wrApJJ3I6Qwnd0/aYo/IbcFU2EQ0v
x1znH8s8Eh/B7UHYZZ8S6xEzLrtLdKh44j64KCcOyEGGCxhEOcRozq87cWCdVtPESKF+6lK+ZA7+
ZvF8c5HLb/XqD7Rwan7ljAMOrRBHCZMleL0kuEtGxKD6VED0QIQIVK4WdmZmJODvuytgB13OODlP
h/p3Vje0bum/R1lhm3XXF3cyzWVQHO+sY5QbTfaUnlyxKye5Dg8xISHIjLwVcN2MqjbEN2hSnSNY
k5X7qG5LV5hOazf5ssg1FY2hSQdhJsOZ/APIlGpLZGsiD/jmCsxvWCf5BHkFHV0S2mAjCeEAUHjH
gnvwsf/A63kaHPDzvtZTPrj2qMAZsqtYsdpcKmL10wEAI0W4unAA54s5QCwNFZatTcfeCOv1+KGL
8MEytRTlDP+wSL3nhXQ3a5qJMLkX5pItMfxOapnXzM2Ect6S9EsDD8L7AUDeOdFnD8UDS2B4oxdG
tJKg6Ei3rC6qCzq2UKu6d5BP5Dks3l/dyMrP13lbEHpmvLgOAnhY1ZQ0j4EFT83RndiMDJg0fZq/
frmguqN+nfs56HhgrC+M4SqwjZCoJ/3yxzTAblYEE7/hhJW5LwwjReOSl2JCcqLeL61WbkEgICN4
LDZ/s/J/+iiC3uf2WaTk3lJHK5DxiGiegX60U8QMtSEMKj8Jr79z9/06tgm04og29hYcwHqYIF73
AFpN4MSjus+uBxLvKGKI76MP3yoFYGPuuEiJ6MEbgqK5eHapGXdccvmiBZv0sRBEfazXqynhvNhZ
wgxFjTqvCT8HitV25yNfbUbiTYOI8WstxiwZnj//Rs2P73IsJ1XtdIFqH65tTTdvGuVInw8PSCRS
tnSEHtyXhuUKZlQ1HBkcjCKTHq64k712oVaJkW9Lnl8Ia6APi1wFX69v/vC7Z+0aAMyNUGFc/bCe
zujFtiwhe9IHxTgGXHZ1ylTcHqLI1dIcBje7oomCMI1HBvpNVfSf60rFBinCW4Xk+WYAyMoAEVav
wgZ0aorvUlyqMVeJsbEBYKNkfj3BuNvQ8NFZHmvAT+uB6WqQtesRpOD5MwWusY1TcSbDenDA5M+p
Q4DPgGpxRuJOVm0t0CeS5G663o9jQxMGpvJv011Y8NrcHVR4ApByBwzJ53XEcmOuXFudmJJN7LAj
94v3v/hE3xdJJ875qW+RWn1SYwLQlrNTNvlY+MSaw3SqV0eJ1TVahXHXNtRu3zYAJ/gN4dnf3RPQ
XMI3wkbigZMnX8SLJosaAqJEpnMRBDXE45m1xI23F9YLxg7tqM+nr4thliWRRhEMEn68ZeUO/FZ0
ReMAGNRF6q5BA5n4jU90EdSbVO0hm+Caeym9Jqv4kG/O0pj2ESIeZtyhn/CQH7OwIqsLHMx7FFVn
62bTZMUZtPC+LnAb1Tb0qQTJltGQwgLFMxfOxg4N8KeAnYbjypGgtE/5uTY5pJJGtESfnWvJgT9T
QmjANWEbRyWD9WIIBTce7TtQ2TUt2xInrHTW8WvQJlc1ZcfyXeoW8B4CLHjqsUQbD3ZusVJsnjZg
tCcbtQi5gGBku0kaiqb6K+xhiKu7JgE35yMWjDczjyyTci0BfbDqv8LhUK7go/ljVk3asbKFfmRx
RAfr8JvnWmUNN1CqU2ppU6dV8vBaXXqb+BsvN/Ntw5WAXIBPWSXs06Ec2hbjeGqUBWqNhRhUjBn2
qAFM5qb1AWrJ7UV1FlPieSrn6svQIFG7eXPzIpKq8cZHqVfxc985oQJP962a+ctfWhaa2gyBlVBW
8Uy2/yI+gwPo6P5duBFqaKTYB0g5tSwTpFynAMJagdotNJkfeoo0QUvF5NNxbt7ineoTmjYzSP41
/G1fOTlXzHQH/PfphR7MQswFmwsZH3+9A5VIarzXFsPQ1TT0HbzO04sG+huQRlhwLDXzyCJ3NRbo
3mbIS6q/72LaJmvBJpfbGD1RtBXhsb8NVhahcn4BV1N3SGLPm0HghUT0keddFcdaaIezLiOYI8uB
+3Pf1ZdOhG1soRIsTHnI7gBcEQoqLtS/PMiY9zkrRf15AoJCC/ZRGGzfugk1cx/Gfv+63FMk+vy2
3PpsVTssetQpINolLwWHK7taom4fPQiPtaXhhotk0oos4JI44QVo83U81hYKfr5pDQJC38592PZE
imWHwBm7OB0jeyra9dSpLwMV2oYTepXH9KmM55iBkhDmbYobF0FdQh/5Kw0OBRVc29wmRFsbap5h
i7be1wtn6Ped1tzEn3GyoU2qaNyf2ylVUv9P1NOFzaxo/VnJXZUfFG6SCxjNpHi5WH4vYmWIlxj4
Hfk3MZiHmr5TBBuylHoKVP5+4/9eyB0IpzaLad6TLfokkO7ktJY8o1p2ZhpQPnRSpbpeEsvkCXQZ
hTj+aTwzkUJO6+2k2bH1KoZYdahuoN8752QqjSUtUl+spIU9eoGUcfv/W+/SJw0PR5N/EO3H7ESp
YvfiJpA4WaSHjo57u5fpWxs+UOax+y8WVWyvjGsg2E1Hblmt2EieZLr/HscGfGNNZSFIWwjihowf
DE2y3hvMzrkaNX6gL0fUDN1X+QsW4WA/+kOBhZwX4dz95++BARGSiVLIwPS02lisFakENx2ydu8N
DVy/agoBLhHmbSW30gCqcVOCEPDKGbbGCFJkxJUQD+8zS7sCvMz9R2ZF6DOH5EeL0CAHsXW7fwV1
0lYhYJeWzIDATL0mPZ4sw8+zgeYxtezuQa/r/P1SK78P2HkaKtmGMWu7UIgVODAWmO6RSOGwX6Kx
v01SbvWbRs+ArO1cOIc3Cxa4wLpxkvplhD71wA41Hm9dwNagdaAMHiIdcgV3UO0L9n6FVJO9Vkg8
MOALhpMggVwoCDfC0pBUMp5q2lL4Xi/tpDUtPI0Z9NUokDcPIc0x5jo3N1sLcK5rcUAUrO8W48AN
VF3LPj+5bUSqXs0uSz3KIcEDOJ7UCjbp3nEwkihaBBPUJ1bRwoemWpc2URP8bbUZhomqGbPu/8EJ
RythTaGm/9/0RTwes47pfNW0kYPKrHHFoT64GEQuH0dt0Kp/iucLBTGx+N8FioYsSMELY7sXxE2L
G82V1sp+6nC1RRLkMHMMCa9e/6Kn0gpdSmiGKOCegQUarTMFWuOK76hmZq4/5J2ZofvuOA0VqxHA
1wIT3tlqC0jLHU1ecZSHIfrlM89LKWOotIwPpm+d605CAmL2u4zg3pkTupCg8rnI8DZ4SNfkrnVD
nPSNTmL6L3cHjQBBHpWMNiggU2S7+ac0hvvq5XVOg9ViIvUlgu0XJTEv16gqz56iskuxRkJMmycr
aK16F/g6z1Ls9czziLzzazTJbPLUS6XP+Ek8eoXNPl0IS5ziY/EPN1Vi9FRZWU6+TfsmKD+S0GiD
pdJeRho0/oMqLRmUUtF6j08d8w8dY4b0QtX74PjhGs9KCQmwbypCm4ct+KLpUQXH+DjB1RnpRrWf
r3Ecpp960/+gziyyGYnv0l9P8hJqRE/Q1ihWg5o9Upfr5nkoMhr+E8zCTcdLgautixi4DN7CB5cT
4UPY9ewD+QWHHz0vh83XfW6+8o3LzG/LAFejiaGMR50pGHVMWBMdAVTdaF/NTSuIWp4j0/3DWpsG
rjtuk0AHmUqQEcGxDjxIJLI0NuHxmk7clOTIYhLnERF/34JgWjqRUvDId+a2LPjX5XCx9urpWMVS
xySAB1chHPEdUIX+56rVnJ6gMWA7gMLZNg7pUH6NPb3jBjPnBCfh8TbQUeAyhJ35WqJ9du2Kvx8N
UJlrJEsM9OGyBhgjGa/6zVQyOKDGku9rgbY08fK+U1BZtBoIZuIGcdt4T63WEUrgqsTVFvG92LpJ
5I0XHU9YSth0OHtgm0U4v+7sQgmsR8B+CqTrDDka9TcpRFoMFdQgasswPu2p4n/zeF6xrdKXih3g
lLbksL5MrJopq6lAz1rAiJ+OuQVjbguCsCFYb5GjQyDXak45MxXarcd4TGucBJKyu1W29KP2OKKk
HATiwa9RyQ9KIqIVO2RORapx+ryDjHm8InAk+vr+4zneVm1p9K5QYDmb6fChAVZ+7+1oOkNJxUy5
xPq5l+E1ePpDdH0nZDkRdOS4EAuSiUWkZD1icG6Nn/bQgnh/EiGo8nh3AFraxXinu8VY7fh2Hlnt
pf9aplCZtAPOLIOX+Ly7JdckFgCUMjyEUhWwMXJBVQQGjucozyWYRRVmi/8/W1M+9znBCrFvEcJ0
Xc90lqcA1VdCldSWdIMC881wL56NsXBmM19q+iQr45xoe+w/PsTOkNUkbHMD7Ubfc7aYn84uzSwG
tuAAQxvpF5ZXm7auskYQ8lytfmMf87GHgSW5FEnVeNaGUxTYrPCrxkglRpy3qMdMIp39B8qTie+2
1+w+56ikyLdZsSu6NtRpqnrMkUvuKNxeFTLscpGQVI7jNx6idBRvFXEqLIhtMSXsNsb0Qjf3CHpr
apaXO3gNsE7ylBCX+snfCPYCXaBaEsVve1uZbZwejHr/ATm0swnd/aZr3R3ggaErNaNplLmWhVqc
1UN+I42k1wgpyUG/Ly7UcPWNaMuiMyvvCJugkpoCNYRDRrt/24aEDf5yL3W9R72UTVav/MKoillE
lLgCDKwyMK+c7yGWGedalAo3dxHQ82tro/6QoymlJ94Q3hQfRujwcmtalUq80L4jViYf1znmT7IR
XWzehjT7o4hzlBTEjlQScqG4nkMUbJm2yYdv9a1ZTnaLXbX/it1zCc3Ydl2MnHfO5/ueRmV6EK59
NqjIBfwmTrexaPFltktplObbEnPKQnOs7sxekZefo7lv6eJAhb/xrafjCsMJ7r8C9Ow3kuE4azKz
7d2ZBr9gPvnALaA3LJ/LkWi5lhx8mATWm2UbScjUjH3Zpo6HhbWiglpYicIeEgkSheCwc8QP8gyF
HEKB9JkNt28hoz3OvdlHAgq82g+czwreIOrfvf+cW8jd9G6fS3GmLHKUHRDl2T6PWJDv3voFKEVe
9MhP2JrfYeQbFMoG19EeP36xsTbQuBDvm8K5/JCdD17IWp4ClpKovScpHqN9W+dQ8SgwmUkrF/2d
Sy/NQkYxc3iIEDRCL10bbRnc9UsekdqZsgsEbIQ1+7vhdmfzdciZhHueMX8IlBXsCuzygh9eaMw5
KSGe2QpfXKKqBn4X+5gD7Yg6wpsIzr6svmVKwOf87FKyMYJL3V4GATMk4T+mVW/ffKs8Apkc3SYc
4prhCafM6EipAjLsYLA3FQABBHJnyFJRlLlKVwKqlQWq1G3XTD/imbMwlwYyxIXs9Lh7iSq2pZ3u
BNaJX9rIifnNCSWdgJ0NVgqsIOVVvft9m5tMgsk4+vv2uBCNDcMpgjqfwUk9TF+DK62toU+T8F/t
dnTDADAmd8s2HlpracvwDQZZPeOR5R50+TYuwC86Q73IlptGtqYPjwogWZ79pTvvUXakHUha4sUG
y0sY2QaYxuA6ZEfx8PQo9OHcxYGqKrH12o1LXRVvcAABExKEAv2hF9PRA++UatVz5WZ2y2rGU3fO
l4iKKjWgnSh5MVDrMgyO2N8YqNI/21i3JmYGOugtm0AjBkIN/B5buWR7KbR/LP7ZtUg5SpmetR7Z
wXpRVdwj2/gwhvGvrifcyCyWUVlTnxn6CvkRJg6P5zyj22Guk/aOMV1lEoRrxtTfH7LoUSy9M+Qj
OonEzjtbKaJ8Q9NesQjHJpt8349ZFtrsLR5D9bfSqxVHoyG6XXdEeJ3UQ5L7frQNB9KNYsYDCJJN
ezmUwbB0VMUCQA9ZjjhxCs87XlUjslGpKbsW4mJTuPllOkg8HpuwU1LXC86Jyn80Ngr6m7IoegdN
wibgMV/LXDQaj+kn4HaNyQHafMtXaV8AN3b1q7X4NJf9/a3lWDOYuV5UYpCX8rzUSLLmmD8sk/PD
eRIH21ZzCGPBNGp05KtA61xGK4VXilaj3cd+HTRKP6OIEF2BAyfq4IP6CUZqD7aHOZLd5xFbLDI0
LUvT8phSergdg1autIVq83Pz61wBEP5+yLp53l0kgp2ldBgezc1X3yTTJl36NlMvjeBbKdK6n02j
jHrLdNsBrlypvfjqRwy+4fSi09+zzVMQoV/x2wyGeoN+mezcQnwuU0HRMwa87jNfgJbfuBmo6Z+W
mC+xTAbduWjdlrEpW+0HFRlHPV45MvJFU5mNJDnhgcc/47UPFwpgqiyi1SBI3d2fIa8zxeF+VMey
8vdMP1PGItL2kXCCNgeNTP6PprAbo5gPQbriXefhBNja2/V2LqTw8gASUi7PDo13qJo8xoudDMil
FAJ81XeIfTilJUfr8VIpUHRx5LO2TcqV6FLWXNQY/DeOdSbZ2A7RtDpfycOc4mhWohoCdn0W/QMA
a7fiwwy/yQP75tgy+ZKBNmQHEym9cCmhc6Iwv77Tb1RX6lvgTCw/nHAqMq/sA59YsdIqKXTxRztK
ngiJ4eG60qCjxmACIRFFIT9SBikddats3Q7a+Mjt7ahQzvvvm61gizrvuTD6OZWFMY7xZYSHDBzR
Wo4RxKGy0oYJ6sgPvbuUcyM55neL4XXC5XcwWDHM+3psRSJYCLDslnp+VBX7/dA7XBIJh0fabdFQ
vFruN9Iup84DH2i2zhAFLrGSpG1EuEDdktoiCncsFIrcC+TD9tkKo0r4k+GddmnudJo2VpgNbCRX
LL05wOVc2gs+/OCKehPvfFD2vYbNKs9Aa3UYNezEPLBafobm2nfWxphMIL2Grayu6YTrXPjX2XlT
e9hNX+pGWaSCpXUicPkOKIIPKKvvaNfJsA1Q3Et1Aaz5HMZUoseDyPDiNk5bJ0wkeD/ZIH7kZuLt
L/mJTXTv5cUIBt/nhvgifOivc+WMC+KDCYOUHMQPZCiwLrh4sAhPMn8bH5FJh37INIj6/JdpZGsu
OF5PlUrGm7SYBUDuErg8Ns6v1Ot7kSHj3z0dXFJ7SEUnuuHndAXWIYWUzQ/0UO5cxFpIOrQSKMwc
18abHpq6shvI2oEyxx0DqfT6U3Z0775hsvIADuwwUZKj/oFi6KlGJAKQAHLmfHI9rkoKJCCRedrV
hkRdDL1cPAYljVjcI/4bFmqM0h6n10hxA+h7kiKIFOKHbV4VFlekHy6K2JkmCfz4RARS2gzVLF1S
ddR4HRz1YJMCXg1fQ4X68sx8BBtJncemiFrX+uxgvf6O9nUw0/1XoBASarMH+UVnCFRAwYBSNhkO
OOeXjJEbNoq5+W8CFr9UNO24VS5hJDbfAXlnKpo+mcr5Jg/eQUrFYBU8kdrtJicjw2hX69Ld0KO1
qB4AXGot5S8SOayBllS3rkX52NsFOQocimR7wHrGsZ3lf4xz56+UvhSPVBefcRffuGmFsUhCOQvo
nqBDr0OM6DsuAEWp+T9XroH06JETmfrmDOqW72qVfJJbCAtu/PrzpiwerFQRtrZitCX+AQb4Amci
rastbhoAmstYkZz06iECvEU7raS6WvFFlTHjPlAGTyxeMuRH5tza54Ab6FOW0LX10/paFF40ZMQX
0Lge2QudIPphCdQ4968QZK95I9oLOcqlw+3O/YKxMXvM1e7GA3ApmUX2vyXSKewJzJzMgRrfoUTR
/9HIJxfjRNc4G2Z8dg6ORld+BxGFKOXBYk/y4LjEEMkKF8Ny5De5Hxr/IEfNX4IZl/WKohEIWc7m
l4ae/ggwU3JGeLBz8u82XEm7bwuXvBdSNVXsez5jMVy4SPZ+DeZTUHm2lyQ0mqYBPo22qlAvmjNf
O5gzThBff4OksydeD3SjHpHb/wBr82Z2xrVDp7ZwCqHsKzyjyOGdPsjxmx6GWo5YsUz6EdB1uuwj
bdJq2qxmoZn/ZStNIVDlJ0Z/wNDO8R5Mk/DxmHM30IoyOp2F1YU4WWL5xfgtWPh0huEakcAn3dE4
ypklXC02Hog0uCDCyeF97+t9zZCI1SG9ipCze3N22BjZo8X53KIM5905SgbS8M4EoKsoXVq0QYpg
748vx270mwLBlUSYBcNyMQj7fHUDi4xcbMz7HbylvBs0XzNjgV1hjr6IJa/+6fT1jTCAav7nY8jt
yCyUcK/lUsJKqZOuveTZbt9srkUQ3OolGRP6jetBdxhQjVvD7JP9Z3jK6myP5e0RsBNohAu1eu9b
Wgui89eMshKg8uEWC4SLChGONxCNWnku21mD6ShiHrljC/claNFNHyEk6bWCkLPGluuqLMuaPZ3q
ofNFA+pTdpytbijccXoMdIgwgZ4WnwFb8j0sUjMEPLJeRob0qYo3ckswfKP8lSQ0ZkzLvo9y8OgJ
aZ9CCsuzH+ubqCeing3mHCDZltVbHstzc/yNsaM4NBj/hf7uiauNCPpe6EDviHXAttcj/d3v2rMz
Eg+KkQn0Ni8SQ+d7VrVpMVIn2P5Dp0gTFJYsoIB4Sq4xI25Jfi1I2mApKUnqrgerZi4=
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
