// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Mon Mar 30 14:54:13 2026
// Host        : DESKTOP-G8E7QRD running 64-bit major release  (build 9200)
// Command     : write_verilog -mode funcsim -nolib -force -file
//               C:/Users/REVANTH/exp/exp.sim/sim_1/synth/func/xsim/tb_top_func_synth.v
// Design      : top_ai
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module neural_engine
   (done,
    class_out,
    clk_IBUF_BUFG,
    AR,
    start_IBUF);
  output done;
  output [0:0]class_out;
  input clk_IBUF_BUFG;
  input [0:0]AR;
  input start_IBUF;

  wire [0:0]AR;
  wire active__0;
  wire active_n_0;
  wire active_reg_n_0;
  wire [0:0]class_out;
  wire clk_IBUF_BUFG;
  wire [11:1]counter0;
  wire counter0_carry__0_n_0;
  wire counter0_carry__0_n_1;
  wire counter0_carry__0_n_2;
  wire counter0_carry__0_n_3;
  wire counter0_carry__1_n_2;
  wire counter0_carry__1_n_3;
  wire counter0_carry_n_0;
  wire counter0_carry_n_1;
  wire counter0_carry_n_2;
  wire counter0_carry_n_3;
  wire [7:0]counter__0;
  wire counter_n_0;
  wire \counter_reg_n_0_[10] ;
  wire \counter_reg_n_0_[11] ;
  wire \counter_reg_n_0_[8] ;
  wire \counter_reg_n_0_[9] ;
  wire done;
  wire done_i_1_n_0;
  wire [11:0]p_1_in;
  wire start_IBUF;
  wire [3:2]NLW_counter0_carry__1_CO_UNCONNECTED;
  wire [3:3]NLW_counter0_carry__1_O_UNCONNECTED;

  LUT6 #(
    .INIT(64'hFFFF1FFF00000000)) 
    active
       (.I0(\counter_reg_n_0_[10] ),
        .I1(\counter_reg_n_0_[9] ),
        .I2(\counter_reg_n_0_[11] ),
        .I3(active_reg_n_0),
        .I4(done),
        .I5(start_IBUF),
        .O(active_n_0));
  FDCE #(
    .INIT(1'b0)) 
    active_reg
       (.C(clk_IBUF_BUFG),
        .CE(active__0),
        .CLR(AR),
        .D(active_n_0),
        .Q(active_reg_n_0));
  FDCE #(
    .INIT(1'b0)) 
    \class_out_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(done_i_1_n_0),
        .CLR(AR),
        .D(1'b1),
        .Q(class_out));
  LUT6 #(
    .INIT(64'hFFFFFFFF00001F00)) 
    counter
       (.I0(\counter_reg_n_0_[10] ),
        .I1(\counter_reg_n_0_[9] ),
        .I2(\counter_reg_n_0_[11] ),
        .I3(active_reg_n_0),
        .I4(done),
        .I5(start_IBUF),
        .O(counter_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 counter0_carry
       (.CI(1'b0),
        .CO({counter0_carry_n_0,counter0_carry_n_1,counter0_carry_n_2,counter0_carry_n_3}),
        .CYINIT(counter__0[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(counter0[4:1]),
        .S(counter__0[4:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 counter0_carry__0
       (.CI(counter0_carry_n_0),
        .CO({counter0_carry__0_n_0,counter0_carry__0_n_1,counter0_carry__0_n_2,counter0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(counter0[8:5]),
        .S({\counter_reg_n_0_[8] ,counter__0[7:5]}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 counter0_carry__1
       (.CI(counter0_carry__0_n_0),
        .CO({NLW_counter0_carry__1_CO_UNCONNECTED[3:2],counter0_carry__1_n_2,counter0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_counter0_carry__1_O_UNCONNECTED[3],counter0[11:9]}),
        .S({1'b0,\counter_reg_n_0_[11] ,\counter_reg_n_0_[10] ,\counter_reg_n_0_[9] }));
  LUT6 #(
    .INIT(64'h0000000004040444)) 
    \counter[0]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter__0[0]),
        .O(p_1_in[0]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[10]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[10]),
        .O(p_1_in[10]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[11]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[11]),
        .O(p_1_in[11]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[1]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[1]),
        .O(p_1_in[1]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[2]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[2]),
        .O(p_1_in[2]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[3]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[3]),
        .O(p_1_in[3]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[4]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[4]),
        .O(p_1_in[4]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[5]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[5]),
        .O(p_1_in[5]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[6]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[6]),
        .O(p_1_in[6]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[7]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[7]),
        .O(p_1_in[7]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[8]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[8]),
        .O(p_1_in[8]));
  LUT6 #(
    .INIT(64'h0404044400000000)) 
    \counter[9]_i_1 
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[11] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[10] ),
        .I5(counter0[9]),
        .O(p_1_in[9]));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[0]),
        .Q(counter__0[0]));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[10]),
        .Q(\counter_reg_n_0_[10] ));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[11]),
        .Q(\counter_reg_n_0_[11] ));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[1]),
        .Q(counter__0[1]));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[2]),
        .Q(counter__0[2]));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[3]),
        .Q(counter__0[3]));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[4]),
        .Q(counter__0[4]));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[5]),
        .Q(counter__0[5]));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[6]),
        .Q(counter__0[6]));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[7]),
        .Q(counter__0[7]));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[8]),
        .Q(\counter_reg_n_0_[8] ));
  FDCE #(
    .INIT(1'b0)) 
    \counter_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(counter_n_0),
        .CLR(AR),
        .D(p_1_in[9]),
        .Q(\counter_reg_n_0_[9] ));
  LUT6 #(
    .INIT(64'hFFFFFFFF0000E000)) 
    done__0
       (.I0(\counter_reg_n_0_[10] ),
        .I1(\counter_reg_n_0_[9] ),
        .I2(\counter_reg_n_0_[11] ),
        .I3(active_reg_n_0),
        .I4(done),
        .I5(start_IBUF),
        .O(active__0));
  LUT5 #(
    .INIT(32'h44400000)) 
    done_i_1
       (.I0(done),
        .I1(active_reg_n_0),
        .I2(\counter_reg_n_0_[10] ),
        .I3(\counter_reg_n_0_[9] ),
        .I4(\counter_reg_n_0_[11] ),
        .O(done_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    done_reg
       (.C(clk_IBUF_BUFG),
        .CE(active__0),
        .CLR(AR),
        .D(done_i_1_n_0),
        .Q(done));
endmodule

(* NotValidForBitStream *)
module top_ai
   (clk,
    reset,
    start,
    done,
    class_out);
  input clk;
  input reset;
  input start;
  output done;
  output [3:0]class_out;

  wire [3:0]class_out;
  wire [0:0]class_out_OBUF;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire done;
  wire done_OBUF;
  wire reset;
  wire reset_IBUF;
  wire start;
  wire start_IBUF;

  OBUF \class_out_OBUF[0]_inst 
       (.I(class_out_OBUF),
        .O(class_out[0]));
  OBUF \class_out_OBUF[1]_inst 
       (.I(1'b0),
        .O(class_out[1]));
  OBUF \class_out_OBUF[2]_inst 
       (.I(class_out_OBUF),
        .O(class_out[2]));
  OBUF \class_out_OBUF[3]_inst 
       (.I(1'b0),
        .O(class_out[3]));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  neural_engine core
       (.AR(reset_IBUF),
        .class_out(class_out_OBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .done(done_OBUF),
        .start_IBUF(start_IBUF));
  OBUF done_OBUF_inst
       (.I(done_OBUF),
        .O(done));
  IBUF reset_IBUF_inst
       (.I(reset),
        .O(reset_IBUF));
  IBUF start_IBUF_inst
       (.I(start),
        .O(start_IBUF));
endmodule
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
