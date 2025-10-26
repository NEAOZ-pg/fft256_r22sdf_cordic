// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sat Oct 25 19:20:13 2025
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
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "1" *) 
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.622 mW" *) 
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
  (* C_READ_DEPTH_A = "1024" *) 
  (* C_READ_DEPTH_B = "1024" *) 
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
  (* C_WRITE_DEPTH_A = "1024" *) 
  (* C_WRITE_DEPTH_B = "1024" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_twiddle_blk_mem_gen_v8_4_11 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[11:2],1'b0,1'b0}),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 28992)
`pragma protect data_block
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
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
