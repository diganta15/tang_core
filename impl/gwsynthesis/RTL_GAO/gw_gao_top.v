module gw_gao(
    \m_cyc[3] ,
    \m_cyc[2] ,
    \m_cyc[1] ,
    \m_cyc[0] ,
    arb_ack,
    \arbiter/grant[1] ,
    \arbiter/grant[0] ,
    \arb_adr[31] ,
    \arb_adr[30] ,
    \arb_adr[29] ,
    \arb_adr[28] ,
    \arb_adr[27] ,
    \arb_adr[26] ,
    \arb_adr[25] ,
    \arb_adr[24] ,
    \arb_adr[23] ,
    \arb_adr[22] ,
    \arb_adr[21] ,
    \arb_adr[20] ,
    \arb_adr[19] ,
    \arb_adr[18] ,
    \arb_adr[17] ,
    \arb_adr[16] ,
    \arb_adr[15] ,
    \arb_adr[14] ,
    \arb_adr[13] ,
    \arb_adr[12] ,
    \arb_adr[11] ,
    \arb_adr[10] ,
    \arb_adr[9] ,
    \arb_adr[8] ,
    \arb_adr[7] ,
    \arb_adr[6] ,
    \arb_adr[5] ,
    \arb_adr[4] ,
    \arb_adr[3] ,
    \arb_adr[2] ,
    \arb_adr[1] ,
    \arb_adr[0] ,
    \bram_dat_r[31] ,
    \bram_dat_r[30] ,
    \bram_dat_r[29] ,
    \bram_dat_r[28] ,
    \bram_dat_r[27] ,
    \bram_dat_r[26] ,
    \bram_dat_r[25] ,
    \bram_dat_r[24] ,
    \bram_dat_r[23] ,
    \bram_dat_r[22] ,
    \bram_dat_r[21] ,
    \bram_dat_r[20] ,
    \bram_dat_r[19] ,
    \bram_dat_r[18] ,
    \bram_dat_r[17] ,
    \bram_dat_r[16] ,
    \bram_dat_r[15] ,
    \bram_dat_r[14] ,
    \bram_dat_r[13] ,
    \bram_dat_r[12] ,
    \bram_dat_r[11] ,
    \bram_dat_r[10] ,
    \bram_dat_r[9] ,
    \bram_dat_r[8] ,
    \bram_dat_r[7] ,
    \bram_dat_r[6] ,
    \bram_dat_r[5] ,
    \bram_dat_r[4] ,
    \bram_dat_r[3] ,
    \bram_dat_r[2] ,
    \bram_dat_r[1] ,
    \bram_dat_r[0] ,
    \arb_dat_w[31] ,
    \arb_dat_w[30] ,
    \arb_dat_w[29] ,
    \arb_dat_w[28] ,
    \arb_dat_w[27] ,
    \arb_dat_w[26] ,
    \arb_dat_w[25] ,
    \arb_dat_w[24] ,
    \arb_dat_w[23] ,
    \arb_dat_w[22] ,
    \arb_dat_w[21] ,
    \arb_dat_w[20] ,
    \arb_dat_w[19] ,
    \arb_dat_w[18] ,
    \arb_dat_w[17] ,
    \arb_dat_w[16] ,
    \arb_dat_w[15] ,
    \arb_dat_w[14] ,
    \arb_dat_w[13] ,
    \arb_dat_w[12] ,
    \arb_dat_w[11] ,
    \arb_dat_w[10] ,
    \arb_dat_w[9] ,
    \arb_dat_w[8] ,
    \arb_dat_w[7] ,
    \arb_dat_w[6] ,
    \arb_dat_w[5] ,
    \arb_dat_w[4] ,
    \arb_dat_w[3] ,
    \arb_dat_w[2] ,
    \arb_dat_w[1] ,
    \arb_dat_w[0] ,
    arb_we,
    led_out,
    led_reg,
    \c0_d_cmd_adr[31] ,
    \c0_d_cmd_adr[30] ,
    \c0_d_cmd_adr[29] ,
    \c0_d_cmd_adr[28] ,
    \c0_d_cmd_adr[27] ,
    \c0_d_cmd_adr[26] ,
    \c0_d_cmd_adr[25] ,
    \c0_d_cmd_adr[24] ,
    \c0_d_cmd_adr[23] ,
    \c0_d_cmd_adr[22] ,
    \c0_d_cmd_adr[21] ,
    \c0_d_cmd_adr[20] ,
    \c0_d_cmd_adr[19] ,
    \c0_d_cmd_adr[18] ,
    \c0_d_cmd_adr[17] ,
    \c0_d_cmd_adr[16] ,
    \c0_d_cmd_adr[15] ,
    \c0_d_cmd_adr[14] ,
    \c0_d_cmd_adr[13] ,
    \c0_d_cmd_adr[12] ,
    \c0_d_cmd_adr[11] ,
    \c0_d_cmd_adr[10] ,
    \c0_d_cmd_adr[9] ,
    \c0_d_cmd_adr[8] ,
    \c0_d_cmd_adr[7] ,
    \c0_d_cmd_adr[6] ,
    \c0_d_cmd_adr[5] ,
    \c0_d_cmd_adr[4] ,
    \c0_d_cmd_adr[3] ,
    \c0_d_cmd_adr[2] ,
    \c0_d_cmd_adr[1] ,
    \c0_d_cmd_adr[0] ,
    \c0_d_cmd_dat_w[31] ,
    \c0_d_cmd_dat_w[30] ,
    \c0_d_cmd_dat_w[29] ,
    \c0_d_cmd_dat_w[28] ,
    \c0_d_cmd_dat_w[27] ,
    \c0_d_cmd_dat_w[26] ,
    \c0_d_cmd_dat_w[25] ,
    \c0_d_cmd_dat_w[24] ,
    \c0_d_cmd_dat_w[23] ,
    \c0_d_cmd_dat_w[22] ,
    \c0_d_cmd_dat_w[21] ,
    \c0_d_cmd_dat_w[20] ,
    \c0_d_cmd_dat_w[19] ,
    \c0_d_cmd_dat_w[18] ,
    \c0_d_cmd_dat_w[17] ,
    \c0_d_cmd_dat_w[16] ,
    \c0_d_cmd_dat_w[15] ,
    \c0_d_cmd_dat_w[14] ,
    \c0_d_cmd_dat_w[13] ,
    \c0_d_cmd_dat_w[12] ,
    \c0_d_cmd_dat_w[11] ,
    \c0_d_cmd_dat_w[10] ,
    \c0_d_cmd_dat_w[9] ,
    \c0_d_cmd_dat_w[8] ,
    \c0_d_cmd_dat_w[7] ,
    \c0_d_cmd_dat_w[6] ,
    \c0_d_cmd_dat_w[5] ,
    \c0_d_cmd_dat_w[4] ,
    \c0_d_cmd_dat_w[3] ,
    \c0_d_cmd_dat_w[2] ,
    \c0_d_cmd_dat_w[1] ,
    \c0_d_cmd_dat_w[0] ,
    c0_d_cmd_valid,
    c0_d_cmd_ready,
    c0_d_rsp_valid,
    c0_d_cmd_wr,
    rst,
    clk,
    tms_pad_i,
    tck_pad_i,
    tdi_pad_i,
    tdo_pad_o
);

input \m_cyc[3] ;
input \m_cyc[2] ;
input \m_cyc[1] ;
input \m_cyc[0] ;
input arb_ack;
input \arbiter/grant[1] ;
input \arbiter/grant[0] ;
input \arb_adr[31] ;
input \arb_adr[30] ;
input \arb_adr[29] ;
input \arb_adr[28] ;
input \arb_adr[27] ;
input \arb_adr[26] ;
input \arb_adr[25] ;
input \arb_adr[24] ;
input \arb_adr[23] ;
input \arb_adr[22] ;
input \arb_adr[21] ;
input \arb_adr[20] ;
input \arb_adr[19] ;
input \arb_adr[18] ;
input \arb_adr[17] ;
input \arb_adr[16] ;
input \arb_adr[15] ;
input \arb_adr[14] ;
input \arb_adr[13] ;
input \arb_adr[12] ;
input \arb_adr[11] ;
input \arb_adr[10] ;
input \arb_adr[9] ;
input \arb_adr[8] ;
input \arb_adr[7] ;
input \arb_adr[6] ;
input \arb_adr[5] ;
input \arb_adr[4] ;
input \arb_adr[3] ;
input \arb_adr[2] ;
input \arb_adr[1] ;
input \arb_adr[0] ;
input \bram_dat_r[31] ;
input \bram_dat_r[30] ;
input \bram_dat_r[29] ;
input \bram_dat_r[28] ;
input \bram_dat_r[27] ;
input \bram_dat_r[26] ;
input \bram_dat_r[25] ;
input \bram_dat_r[24] ;
input \bram_dat_r[23] ;
input \bram_dat_r[22] ;
input \bram_dat_r[21] ;
input \bram_dat_r[20] ;
input \bram_dat_r[19] ;
input \bram_dat_r[18] ;
input \bram_dat_r[17] ;
input \bram_dat_r[16] ;
input \bram_dat_r[15] ;
input \bram_dat_r[14] ;
input \bram_dat_r[13] ;
input \bram_dat_r[12] ;
input \bram_dat_r[11] ;
input \bram_dat_r[10] ;
input \bram_dat_r[9] ;
input \bram_dat_r[8] ;
input \bram_dat_r[7] ;
input \bram_dat_r[6] ;
input \bram_dat_r[5] ;
input \bram_dat_r[4] ;
input \bram_dat_r[3] ;
input \bram_dat_r[2] ;
input \bram_dat_r[1] ;
input \bram_dat_r[0] ;
input \arb_dat_w[31] ;
input \arb_dat_w[30] ;
input \arb_dat_w[29] ;
input \arb_dat_w[28] ;
input \arb_dat_w[27] ;
input \arb_dat_w[26] ;
input \arb_dat_w[25] ;
input \arb_dat_w[24] ;
input \arb_dat_w[23] ;
input \arb_dat_w[22] ;
input \arb_dat_w[21] ;
input \arb_dat_w[20] ;
input \arb_dat_w[19] ;
input \arb_dat_w[18] ;
input \arb_dat_w[17] ;
input \arb_dat_w[16] ;
input \arb_dat_w[15] ;
input \arb_dat_w[14] ;
input \arb_dat_w[13] ;
input \arb_dat_w[12] ;
input \arb_dat_w[11] ;
input \arb_dat_w[10] ;
input \arb_dat_w[9] ;
input \arb_dat_w[8] ;
input \arb_dat_w[7] ;
input \arb_dat_w[6] ;
input \arb_dat_w[5] ;
input \arb_dat_w[4] ;
input \arb_dat_w[3] ;
input \arb_dat_w[2] ;
input \arb_dat_w[1] ;
input \arb_dat_w[0] ;
input arb_we;
input led_out;
input led_reg;
input \c0_d_cmd_adr[31] ;
input \c0_d_cmd_adr[30] ;
input \c0_d_cmd_adr[29] ;
input \c0_d_cmd_adr[28] ;
input \c0_d_cmd_adr[27] ;
input \c0_d_cmd_adr[26] ;
input \c0_d_cmd_adr[25] ;
input \c0_d_cmd_adr[24] ;
input \c0_d_cmd_adr[23] ;
input \c0_d_cmd_adr[22] ;
input \c0_d_cmd_adr[21] ;
input \c0_d_cmd_adr[20] ;
input \c0_d_cmd_adr[19] ;
input \c0_d_cmd_adr[18] ;
input \c0_d_cmd_adr[17] ;
input \c0_d_cmd_adr[16] ;
input \c0_d_cmd_adr[15] ;
input \c0_d_cmd_adr[14] ;
input \c0_d_cmd_adr[13] ;
input \c0_d_cmd_adr[12] ;
input \c0_d_cmd_adr[11] ;
input \c0_d_cmd_adr[10] ;
input \c0_d_cmd_adr[9] ;
input \c0_d_cmd_adr[8] ;
input \c0_d_cmd_adr[7] ;
input \c0_d_cmd_adr[6] ;
input \c0_d_cmd_adr[5] ;
input \c0_d_cmd_adr[4] ;
input \c0_d_cmd_adr[3] ;
input \c0_d_cmd_adr[2] ;
input \c0_d_cmd_adr[1] ;
input \c0_d_cmd_adr[0] ;
input \c0_d_cmd_dat_w[31] ;
input \c0_d_cmd_dat_w[30] ;
input \c0_d_cmd_dat_w[29] ;
input \c0_d_cmd_dat_w[28] ;
input \c0_d_cmd_dat_w[27] ;
input \c0_d_cmd_dat_w[26] ;
input \c0_d_cmd_dat_w[25] ;
input \c0_d_cmd_dat_w[24] ;
input \c0_d_cmd_dat_w[23] ;
input \c0_d_cmd_dat_w[22] ;
input \c0_d_cmd_dat_w[21] ;
input \c0_d_cmd_dat_w[20] ;
input \c0_d_cmd_dat_w[19] ;
input \c0_d_cmd_dat_w[18] ;
input \c0_d_cmd_dat_w[17] ;
input \c0_d_cmd_dat_w[16] ;
input \c0_d_cmd_dat_w[15] ;
input \c0_d_cmd_dat_w[14] ;
input \c0_d_cmd_dat_w[13] ;
input \c0_d_cmd_dat_w[12] ;
input \c0_d_cmd_dat_w[11] ;
input \c0_d_cmd_dat_w[10] ;
input \c0_d_cmd_dat_w[9] ;
input \c0_d_cmd_dat_w[8] ;
input \c0_d_cmd_dat_w[7] ;
input \c0_d_cmd_dat_w[6] ;
input \c0_d_cmd_dat_w[5] ;
input \c0_d_cmd_dat_w[4] ;
input \c0_d_cmd_dat_w[3] ;
input \c0_d_cmd_dat_w[2] ;
input \c0_d_cmd_dat_w[1] ;
input \c0_d_cmd_dat_w[0] ;
input c0_d_cmd_valid;
input c0_d_cmd_ready;
input c0_d_rsp_valid;
input c0_d_cmd_wr;
input rst;
input clk;
input tms_pad_i;
input tck_pad_i;
input tdi_pad_i;
output tdo_pad_o;

wire \m_cyc[3] ;
wire \m_cyc[2] ;
wire \m_cyc[1] ;
wire \m_cyc[0] ;
wire arb_ack;
wire \arbiter/grant[1] ;
wire \arbiter/grant[0] ;
wire \arb_adr[31] ;
wire \arb_adr[30] ;
wire \arb_adr[29] ;
wire \arb_adr[28] ;
wire \arb_adr[27] ;
wire \arb_adr[26] ;
wire \arb_adr[25] ;
wire \arb_adr[24] ;
wire \arb_adr[23] ;
wire \arb_adr[22] ;
wire \arb_adr[21] ;
wire \arb_adr[20] ;
wire \arb_adr[19] ;
wire \arb_adr[18] ;
wire \arb_adr[17] ;
wire \arb_adr[16] ;
wire \arb_adr[15] ;
wire \arb_adr[14] ;
wire \arb_adr[13] ;
wire \arb_adr[12] ;
wire \arb_adr[11] ;
wire \arb_adr[10] ;
wire \arb_adr[9] ;
wire \arb_adr[8] ;
wire \arb_adr[7] ;
wire \arb_adr[6] ;
wire \arb_adr[5] ;
wire \arb_adr[4] ;
wire \arb_adr[3] ;
wire \arb_adr[2] ;
wire \arb_adr[1] ;
wire \arb_adr[0] ;
wire \bram_dat_r[31] ;
wire \bram_dat_r[30] ;
wire \bram_dat_r[29] ;
wire \bram_dat_r[28] ;
wire \bram_dat_r[27] ;
wire \bram_dat_r[26] ;
wire \bram_dat_r[25] ;
wire \bram_dat_r[24] ;
wire \bram_dat_r[23] ;
wire \bram_dat_r[22] ;
wire \bram_dat_r[21] ;
wire \bram_dat_r[20] ;
wire \bram_dat_r[19] ;
wire \bram_dat_r[18] ;
wire \bram_dat_r[17] ;
wire \bram_dat_r[16] ;
wire \bram_dat_r[15] ;
wire \bram_dat_r[14] ;
wire \bram_dat_r[13] ;
wire \bram_dat_r[12] ;
wire \bram_dat_r[11] ;
wire \bram_dat_r[10] ;
wire \bram_dat_r[9] ;
wire \bram_dat_r[8] ;
wire \bram_dat_r[7] ;
wire \bram_dat_r[6] ;
wire \bram_dat_r[5] ;
wire \bram_dat_r[4] ;
wire \bram_dat_r[3] ;
wire \bram_dat_r[2] ;
wire \bram_dat_r[1] ;
wire \bram_dat_r[0] ;
wire \arb_dat_w[31] ;
wire \arb_dat_w[30] ;
wire \arb_dat_w[29] ;
wire \arb_dat_w[28] ;
wire \arb_dat_w[27] ;
wire \arb_dat_w[26] ;
wire \arb_dat_w[25] ;
wire \arb_dat_w[24] ;
wire \arb_dat_w[23] ;
wire \arb_dat_w[22] ;
wire \arb_dat_w[21] ;
wire \arb_dat_w[20] ;
wire \arb_dat_w[19] ;
wire \arb_dat_w[18] ;
wire \arb_dat_w[17] ;
wire \arb_dat_w[16] ;
wire \arb_dat_w[15] ;
wire \arb_dat_w[14] ;
wire \arb_dat_w[13] ;
wire \arb_dat_w[12] ;
wire \arb_dat_w[11] ;
wire \arb_dat_w[10] ;
wire \arb_dat_w[9] ;
wire \arb_dat_w[8] ;
wire \arb_dat_w[7] ;
wire \arb_dat_w[6] ;
wire \arb_dat_w[5] ;
wire \arb_dat_w[4] ;
wire \arb_dat_w[3] ;
wire \arb_dat_w[2] ;
wire \arb_dat_w[1] ;
wire \arb_dat_w[0] ;
wire arb_we;
wire led_out;
wire led_reg;
wire \c0_d_cmd_adr[31] ;
wire \c0_d_cmd_adr[30] ;
wire \c0_d_cmd_adr[29] ;
wire \c0_d_cmd_adr[28] ;
wire \c0_d_cmd_adr[27] ;
wire \c0_d_cmd_adr[26] ;
wire \c0_d_cmd_adr[25] ;
wire \c0_d_cmd_adr[24] ;
wire \c0_d_cmd_adr[23] ;
wire \c0_d_cmd_adr[22] ;
wire \c0_d_cmd_adr[21] ;
wire \c0_d_cmd_adr[20] ;
wire \c0_d_cmd_adr[19] ;
wire \c0_d_cmd_adr[18] ;
wire \c0_d_cmd_adr[17] ;
wire \c0_d_cmd_adr[16] ;
wire \c0_d_cmd_adr[15] ;
wire \c0_d_cmd_adr[14] ;
wire \c0_d_cmd_adr[13] ;
wire \c0_d_cmd_adr[12] ;
wire \c0_d_cmd_adr[11] ;
wire \c0_d_cmd_adr[10] ;
wire \c0_d_cmd_adr[9] ;
wire \c0_d_cmd_adr[8] ;
wire \c0_d_cmd_adr[7] ;
wire \c0_d_cmd_adr[6] ;
wire \c0_d_cmd_adr[5] ;
wire \c0_d_cmd_adr[4] ;
wire \c0_d_cmd_adr[3] ;
wire \c0_d_cmd_adr[2] ;
wire \c0_d_cmd_adr[1] ;
wire \c0_d_cmd_adr[0] ;
wire \c0_d_cmd_dat_w[31] ;
wire \c0_d_cmd_dat_w[30] ;
wire \c0_d_cmd_dat_w[29] ;
wire \c0_d_cmd_dat_w[28] ;
wire \c0_d_cmd_dat_w[27] ;
wire \c0_d_cmd_dat_w[26] ;
wire \c0_d_cmd_dat_w[25] ;
wire \c0_d_cmd_dat_w[24] ;
wire \c0_d_cmd_dat_w[23] ;
wire \c0_d_cmd_dat_w[22] ;
wire \c0_d_cmd_dat_w[21] ;
wire \c0_d_cmd_dat_w[20] ;
wire \c0_d_cmd_dat_w[19] ;
wire \c0_d_cmd_dat_w[18] ;
wire \c0_d_cmd_dat_w[17] ;
wire \c0_d_cmd_dat_w[16] ;
wire \c0_d_cmd_dat_w[15] ;
wire \c0_d_cmd_dat_w[14] ;
wire \c0_d_cmd_dat_w[13] ;
wire \c0_d_cmd_dat_w[12] ;
wire \c0_d_cmd_dat_w[11] ;
wire \c0_d_cmd_dat_w[10] ;
wire \c0_d_cmd_dat_w[9] ;
wire \c0_d_cmd_dat_w[8] ;
wire \c0_d_cmd_dat_w[7] ;
wire \c0_d_cmd_dat_w[6] ;
wire \c0_d_cmd_dat_w[5] ;
wire \c0_d_cmd_dat_w[4] ;
wire \c0_d_cmd_dat_w[3] ;
wire \c0_d_cmd_dat_w[2] ;
wire \c0_d_cmd_dat_w[1] ;
wire \c0_d_cmd_dat_w[0] ;
wire c0_d_cmd_valid;
wire c0_d_cmd_ready;
wire c0_d_rsp_valid;
wire c0_d_cmd_wr;
wire rst;
wire clk;
wire tms_pad_i;
wire tck_pad_i;
wire tdi_pad_i;
wire tdo_pad_o;
wire tms_i_c;
wire tck_i_c;
wire tdi_i_c;
wire tdo_o_c;
wire [9:0] control0;
wire gao_jtag_tck;
wire gao_jtag_reset;
wire run_test_idle_er1;
wire run_test_idle_er2;
wire shift_dr_capture_dr;
wire update_dr;
wire pause_dr;
wire enable_er1;
wire enable_er2;
wire gao_jtag_tdi;
wire tdo_er1;

IBUF tms_ibuf (
    .I(tms_pad_i),
    .O(tms_i_c)
);

IBUF tck_ibuf (
    .I(tck_pad_i),
    .O(tck_i_c)
);

IBUF tdi_ibuf (
    .I(tdi_pad_i),
    .O(tdi_i_c)
);

OBUF tdo_obuf (
    .I(tdo_o_c),
    .O(tdo_pad_o)
);

GW_JTAG  u_gw_jtag(
    .tms_pad_i(tms_i_c),
    .tck_pad_i(tck_i_c),
    .tdi_pad_i(tdi_i_c),
    .tdo_pad_o(tdo_o_c),
    .tck_o(gao_jtag_tck),
    .test_logic_reset_o(gao_jtag_reset),
    .run_test_idle_er1_o(run_test_idle_er1),
    .run_test_idle_er2_o(run_test_idle_er2),
    .shift_dr_capture_dr_o(shift_dr_capture_dr),
    .update_dr_o(update_dr),
    .pause_dr_o(pause_dr),
    .enable_er1_o(enable_er1),
    .enable_er2_o(enable_er2),
    .tdi_o(gao_jtag_tdi),
    .tdo_er1_i(tdo_er1),
    .tdo_er2_i(1'b0)
);

gw_con_top  u_icon_top(
    .tck_i(gao_jtag_tck),
    .tdi_i(gao_jtag_tdi),
    .tdo_o(tdo_er1),
    .rst_i(gao_jtag_reset),
    .control0(control0[9:0]),
    .enable_i(enable_er1),
    .shift_dr_capture_dr_i(shift_dr_capture_dr),
    .update_dr_i(update_dr)
);

ao_top_0  u_la0_top(
    .control(control0[9:0]),
    .trig0_i(rst),
    .trig1_i({c0_d_cmd_wr,\c0_d_cmd_adr[31] ,\c0_d_cmd_adr[30] ,\c0_d_cmd_adr[29] ,\c0_d_cmd_adr[28] ,\c0_d_cmd_adr[27] ,\c0_d_cmd_adr[26] ,\c0_d_cmd_adr[25] ,\c0_d_cmd_adr[24] ,\c0_d_cmd_adr[23] ,\c0_d_cmd_adr[22] ,\c0_d_cmd_adr[21] ,\c0_d_cmd_adr[20] ,\c0_d_cmd_adr[19] ,\c0_d_cmd_adr[18] ,\c0_d_cmd_adr[17] ,\c0_d_cmd_adr[16] ,\c0_d_cmd_adr[15] ,\c0_d_cmd_adr[14] ,\c0_d_cmd_adr[13] ,\c0_d_cmd_adr[12] ,\c0_d_cmd_adr[11] ,\c0_d_cmd_adr[10] ,\c0_d_cmd_adr[9] ,\c0_d_cmd_adr[8] ,\c0_d_cmd_adr[7] ,\c0_d_cmd_adr[6] ,\c0_d_cmd_adr[5] ,\c0_d_cmd_adr[4] ,\c0_d_cmd_adr[3] ,\c0_d_cmd_adr[2] ,\c0_d_cmd_adr[1] ,\c0_d_cmd_adr[0] }),
    .trig2_i(led_reg),
    .data_i({\m_cyc[3] ,\m_cyc[2] ,\m_cyc[1] ,\m_cyc[0] ,arb_ack,\arbiter/grant[1] ,\arbiter/grant[0] ,\arb_adr[31] ,\arb_adr[30] ,\arb_adr[29] ,\arb_adr[28] ,\arb_adr[27] ,\arb_adr[26] ,\arb_adr[25] ,\arb_adr[24] ,\arb_adr[23] ,\arb_adr[22] ,\arb_adr[21] ,\arb_adr[20] ,\arb_adr[19] ,\arb_adr[18] ,\arb_adr[17] ,\arb_adr[16] ,\arb_adr[15] ,\arb_adr[14] ,\arb_adr[13] ,\arb_adr[12] ,\arb_adr[11] ,\arb_adr[10] ,\arb_adr[9] ,\arb_adr[8] ,\arb_adr[7] ,\arb_adr[6] ,\arb_adr[5] ,\arb_adr[4] ,\arb_adr[3] ,\arb_adr[2] ,\arb_adr[1] ,\arb_adr[0] ,\bram_dat_r[31] ,\bram_dat_r[30] ,\bram_dat_r[29] ,\bram_dat_r[28] ,\bram_dat_r[27] ,\bram_dat_r[26] ,\bram_dat_r[25] ,\bram_dat_r[24] ,\bram_dat_r[23] ,\bram_dat_r[22] ,\bram_dat_r[21] ,\bram_dat_r[20] ,\bram_dat_r[19] ,\bram_dat_r[18] ,\bram_dat_r[17] ,\bram_dat_r[16] ,\bram_dat_r[15] ,\bram_dat_r[14] ,\bram_dat_r[13] ,\bram_dat_r[12] ,\bram_dat_r[11] ,\bram_dat_r[10] ,\bram_dat_r[9] ,\bram_dat_r[8] ,\bram_dat_r[7] ,\bram_dat_r[6] ,\bram_dat_r[5] ,\bram_dat_r[4] ,\bram_dat_r[3] ,\bram_dat_r[2] ,\bram_dat_r[1] ,\bram_dat_r[0] ,\arb_dat_w[31] ,\arb_dat_w[30] ,\arb_dat_w[29] ,\arb_dat_w[28] ,\arb_dat_w[27] ,\arb_dat_w[26] ,\arb_dat_w[25] ,\arb_dat_w[24] ,\arb_dat_w[23] ,\arb_dat_w[22] ,\arb_dat_w[21] ,\arb_dat_w[20] ,\arb_dat_w[19] ,\arb_dat_w[18] ,\arb_dat_w[17] ,\arb_dat_w[16] ,\arb_dat_w[15] ,\arb_dat_w[14] ,\arb_dat_w[13] ,\arb_dat_w[12] ,\arb_dat_w[11] ,\arb_dat_w[10] ,\arb_dat_w[9] ,\arb_dat_w[8] ,\arb_dat_w[7] ,\arb_dat_w[6] ,\arb_dat_w[5] ,\arb_dat_w[4] ,\arb_dat_w[3] ,\arb_dat_w[2] ,\arb_dat_w[1] ,\arb_dat_w[0] ,arb_we,led_out,led_reg,\c0_d_cmd_adr[31] ,\c0_d_cmd_adr[30] ,\c0_d_cmd_adr[29] ,\c0_d_cmd_adr[28] ,\c0_d_cmd_adr[27] ,\c0_d_cmd_adr[26] ,\c0_d_cmd_adr[25] ,\c0_d_cmd_adr[24] ,\c0_d_cmd_adr[23] ,\c0_d_cmd_adr[22] ,\c0_d_cmd_adr[21] ,\c0_d_cmd_adr[20] ,\c0_d_cmd_adr[19] ,\c0_d_cmd_adr[18] ,\c0_d_cmd_adr[17] ,\c0_d_cmd_adr[16] ,\c0_d_cmd_adr[15] ,\c0_d_cmd_adr[14] ,\c0_d_cmd_adr[13] ,\c0_d_cmd_adr[12] ,\c0_d_cmd_adr[11] ,\c0_d_cmd_adr[10] ,\c0_d_cmd_adr[9] ,\c0_d_cmd_adr[8] ,\c0_d_cmd_adr[7] ,\c0_d_cmd_adr[6] ,\c0_d_cmd_adr[5] ,\c0_d_cmd_adr[4] ,\c0_d_cmd_adr[3] ,\c0_d_cmd_adr[2] ,\c0_d_cmd_adr[1] ,\c0_d_cmd_adr[0] ,\c0_d_cmd_dat_w[31] ,\c0_d_cmd_dat_w[30] ,\c0_d_cmd_dat_w[29] ,\c0_d_cmd_dat_w[28] ,\c0_d_cmd_dat_w[27] ,\c0_d_cmd_dat_w[26] ,\c0_d_cmd_dat_w[25] ,\c0_d_cmd_dat_w[24] ,\c0_d_cmd_dat_w[23] ,\c0_d_cmd_dat_w[22] ,\c0_d_cmd_dat_w[21] ,\c0_d_cmd_dat_w[20] ,\c0_d_cmd_dat_w[19] ,\c0_d_cmd_dat_w[18] ,\c0_d_cmd_dat_w[17] ,\c0_d_cmd_dat_w[16] ,\c0_d_cmd_dat_w[15] ,\c0_d_cmd_dat_w[14] ,\c0_d_cmd_dat_w[13] ,\c0_d_cmd_dat_w[12] ,\c0_d_cmd_dat_w[11] ,\c0_d_cmd_dat_w[10] ,\c0_d_cmd_dat_w[9] ,\c0_d_cmd_dat_w[8] ,\c0_d_cmd_dat_w[7] ,\c0_d_cmd_dat_w[6] ,\c0_d_cmd_dat_w[5] ,\c0_d_cmd_dat_w[4] ,\c0_d_cmd_dat_w[3] ,\c0_d_cmd_dat_w[2] ,\c0_d_cmd_dat_w[1] ,\c0_d_cmd_dat_w[0] ,c0_d_cmd_valid,c0_d_cmd_ready,c0_d_rsp_valid,c0_d_cmd_wr}),
    .clk_i(clk)
);

endmodule
