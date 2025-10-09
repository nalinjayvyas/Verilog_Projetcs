*SPICE netlist created from BLIF module alu by blif2BSpice
.include /usr/share/qflow/tech/osu018/osu018_stdcells.sp
.subckt alu vdd gnd op_code a[0] a[1] a[2] a[3] b[0] b[1] b[2] b[3] a_signed b_signed overflow alu_out[0] alu_out[1] alu_out[2] alu_out[3] 
XINVX1_1 adder_inst.b_fmtd[3] _16_ vdd gnd INVX1
XINVX2_1 vdd gnd _17_ a_fmtd[2] INVX2
XOAI22X1_1 gnd vdd adder_inst.b_fmtd[2] _17_ _16_ a_fmtd[3] _18_ OAI22X1
XINVX2_2 vdd gnd _19_ a_fmtd[3] INVX2
XINVX1_2 adder_inst.b_fmtd[2] _20_ vdd gnd INVX1
XOAI22X1_2 gnd vdd _20_ a_fmtd[2] _19_ adder_inst.b_fmtd[3] _21_ OAI22X1
XNOR2X1_1 vdd _21_ gnd _22_ _18_ NOR2X1
XXOR2X1_1 _23_ vdd adder_inst.b_fmtd[1] a_fmtd[1] gnd XOR2X1
XXOR2X1_2 _24_ vdd adder_inst.b_fmtd[0] a_fmtd[0] gnd XOR2X1
XNOR2X1_2 vdd _24_ gnd _25_ _23_ NOR2X1
XNAND2X1_1 vdd _26_ gnd _22_ _25_ NAND2X1
XINVX1_3 _26_ a_eq_b vdd gnd INVX1
XNAND2X1_2 vdd _27_ gnd adder_inst.b_fmtd[3] b_signed NAND2X1
XINVX1_4 _27_ _28_ vdd gnd INVX1
XNOR2X1_3 vdd _26_ gnd _29_ _28_ NOR2X1
XAOI22X1_1 gnd vdd a_fmtd[2] _20_ _30_ _19_ adder_inst.b_fmtd[3] AOI22X1
XINVX1_5 a_fmtd[1] _31_ vdd gnd INVX1
XNAND2X1_3 vdd _32_ gnd adder_inst.b_fmtd[1] _31_ NAND2X1
XINVX1_6 a_fmtd[0] _33_ vdd gnd INVX1
XNAND2X1_4 vdd _34_ gnd adder_inst.b_fmtd[0] _33_ NAND2X1
XNOR2X1_4 vdd _31_ gnd _35_ adder_inst.b_fmtd[1] NOR2X1
XAOI21X1_1 gnd vdd _32_ _34_ _36_ _35_ AOI21X1
XOAI21X1_1 gnd vdd _36_ _21_ _37_ _30_ OAI21X1
XNOR2X1_5 vdd _19_ gnd _38_ adder_inst.b_fmtd[3] NOR2X1
XNAND2X1_5 vdd _39_ gnd b_signed a_signed NAND2X1
XNOR2X1_6 vdd _38_ gnd _40_ _39_ NOR2X1
XNAND3X1_1 _37_ vdd gnd _40_ _26_ _41_ NAND3X1
XAOI22X1_2 gnd vdd _17_ adder_inst.b_fmtd[2] _42_ _16_ a_fmtd[3] AOI22X1
XNAND2X1_6 vdd _43_ gnd _30_ _42_ NAND2X1
XNOR2X1_7 vdd _43_ gnd _44_ _36_ NOR2X1
XNAND2X1_7 vdd _45_ gnd adder_inst.b_fmtd[3] _19_ NAND2X1
XNOR2X1_8 vdd _17_ gnd _46_ adder_inst.b_fmtd[2] NOR2X1
XAOI21X1_2 gnd vdd _45_ _46_ _47_ _38_ AOI21X1
XNAND2X1_8 vdd _48_ gnd _27_ _47_ NAND2X1
XOAI21X1_2 gnd vdd a_fmtd[3] b_signed _49_ a_signed OAI21X1
XOAI21X1_3 gnd vdd _44_ _48_ _50_ _49_ OAI21X1
XAOI21X1_3 gnd vdd _50_ _41_ a_gt_b _29_ AOI21X1
XAND2X2_1 vdd gnd _47_ _27_ _51_ AND2X2
XOAI21X1_4 gnd vdd _43_ _36_ _52_ _51_ OAI21X1
XAOI22X1_3 gnd vdd _52_ _49_ a_lt_b _37_ _40_ AOI22X1
XINVX1_7 b[1] _53_ vdd gnd INVX1
XAND2X2_2 vdd gnd b[0] b[1] _54_ AND2X2
XOAI21X1_5 gnd vdd b[0] b[1] _55_ b_signed OAI21X1
XOAI22X1_3 gnd vdd _55_ _54_ b_signed _53_ adder_inst.b_fmtd[1] OAI22X1
XXNOR2X1_1 _55_ b[2] gnd vdd adder_inst.b_fmtd[2] XNOR2X1
XNAND2X1_9 vdd _56_ gnd b_signed b[2] NAND2X1
XNAND3X1_2 _56_ vdd gnd b[3] _55_ _57_ NAND3X1
XINVX1_8 b[3] _58_ vdd gnd INVX1
XNAND2X1_10 vdd _59_ gnd _56_ _55_ NAND2X1
XNAND2X1_11 vdd _60_ gnd _58_ _59_ NAND2X1
XNAND2X1_12 vdd adder_inst.b_fmtd[3] gnd _57_ _60_ NAND2X1
XINVX1_9 a[1] _61_ vdd gnd INVX1
XAND2X2_3 vdd gnd a[0] a[1] _62_ AND2X2
XOAI21X1_6 gnd vdd a[0] a[1] _63_ a_signed OAI21X1
XOAI22X1_4 gnd vdd _63_ _62_ a_signed _61_ a_fmtd[1] OAI22X1
XXNOR2X1_2 _63_ a[2] gnd vdd a_fmtd[2] XNOR2X1
XNAND2X1_13 vdd _64_ gnd a_signed a[2] NAND2X1
XNAND3X1_3 _64_ vdd gnd a[3] _63_ _65_ NAND3X1
XINVX1_10 a[3] _66_ vdd gnd INVX1
XNAND2X1_14 vdd _67_ gnd _64_ _63_ NAND2X1
XNAND2X1_15 vdd _68_ gnd _66_ _67_ NAND2X1
XNAND2X1_16 vdd a_fmtd[3] gnd _65_ _68_ NAND2X1
XBUFX4_1 vdd gnd b[0] adder_inst.b_fmtd[0] BUFX4
XBUFX4_2 vdd gnd a[0] a_fmtd[0] BUFX4
XINVX1_11 adder_inst.full_sum[0] _69_ vdd gnd INVX1
XNOR2X1_9 vdd _69_ gnd _0_[0] op_code NOR2X1
XINVX1_12 adder_inst.full_sum[1] _70_ vdd gnd INVX1
XNAND2X1_17 vdd _71_ gnd op_code a_eq_b NAND2X1
XOAI21X1_7 gnd vdd _70_ op_code _0_[1] _71_ OAI21X1
XINVX1_13 adder_inst.full_sum[2] _72_ vdd gnd INVX1
XNAND2X1_18 vdd _73_ gnd op_code a_lt_b NAND2X1
XOAI21X1_8 gnd vdd _72_ op_code _0_[2] _73_ OAI21X1
XINVX1_14 adder_inst.full_sum[3] _74_ vdd gnd INVX1
XNAND2X1_19 vdd _75_ gnd op_code a_gt_b NAND2X1
XOAI21X1_9 gnd vdd _74_ op_code _0_[3] _75_ OAI21X1
XBUFX2_1 vdd gnd _0_[0] alu_out[0] BUFX2
XBUFX2_2 vdd gnd _0_[1] alu_out[1] BUFX2
XBUFX2_3 vdd gnd _0_[2] alu_out[2] BUFX2
XBUFX2_4 vdd gnd _0_[3] alu_out[3] BUFX2
XBUFX2_5 vdd gnd _1_ overflow BUFX2
XAND2X2_4 vdd gnd adder_inst.b_fmtd[2] a_fmtd[2] _2_ AND2X2
XNAND2X1_20 vdd _3_ gnd adder_inst.b_fmtd[1] a_fmtd[1] NAND2X1
XNAND2X1_21 vdd _4_ gnd adder_inst.b_fmtd[0] a_fmtd[0] NAND2X1
XNOR2X1_10 vdd a_fmtd[1] gnd _5_ adder_inst.b_fmtd[1] NOR2X1
XOAI21X1_10 gnd vdd _5_ _4_ _6_ _3_ OAI21X1
XOR2X2_1 _7_ a_fmtd[2] vdd gnd adder_inst.b_fmtd[2] OR2X2
XAOI21X1_4 gnd vdd _7_ _6_ _8_ _2_ AOI21X1
XNOR2X1_11 vdd a_fmtd[3] gnd _9_ adder_inst.b_fmtd[3] NOR2X1
XINVX1_15 _9_ _10_ vdd gnd INVX1
XNAND2X1_22 vdd _11_ gnd adder_inst.b_fmtd[3] a_fmtd[3] NAND2X1
XAND2X2_5 vdd gnd _10_ _11_ _12_ AND2X2
XXNOR2X1_3 _8_ _12_ gnd vdd adder_inst.full_sum[3] XNOR2X1
XMUX2X1_1 _8_ vdd gnd _1_ _11_ _10_ MUX2X1
XXOR2X1_3 _13_ vdd a_fmtd[1] adder_inst.b_fmtd[1] gnd XOR2X1
XXNOR2X1_4 _13_ _4_ gnd vdd adder_inst.full_sum[1] XNOR2X1
XNAND2X1_23 vdd _14_ gnd adder_inst.b_fmtd[2] a_fmtd[2] NAND2X1
XNAND2X1_24 vdd _15_ gnd _14_ _7_ NAND2X1
XXNOR2X1_5 _6_ _15_ gnd vdd adder_inst.full_sum[2] XNOR2X1
XXOR2X1_4 adder_inst.full_sum[0] vdd a_fmtd[0] adder_inst.b_fmtd[0] gnd XOR2X1
XBUFX2_6 vdd gnd gnd adder_inst.full_sum[4] BUFX2
XFILL_0_0_0 vdd gnd FILL
XFILL_0_0_1 vdd gnd FILL
XFILL_0_1_0 vdd gnd FILL
XFILL_0_1_1 vdd gnd FILL
XFILL_1_1 vdd gnd FILL
XFILL_1_0_0 vdd gnd FILL
XFILL_1_0_1 vdd gnd FILL
XFILL_1_1_0 vdd gnd FILL
XFILL_1_1_1 vdd gnd FILL
XFILL_2_1 vdd gnd FILL
XFILL_2_2 vdd gnd FILL
XFILL_2_0_0 vdd gnd FILL
XFILL_2_0_1 vdd gnd FILL
XFILL_2_1_0 vdd gnd FILL
XFILL_2_1_1 vdd gnd FILL
XFILL_3_0_0 vdd gnd FILL
XFILL_3_0_1 vdd gnd FILL
XFILL_3_1_0 vdd gnd FILL
XFILL_3_1_1 vdd gnd FILL
XFILL_4_1 vdd gnd FILL
XFILL_4_0_0 vdd gnd FILL
XFILL_4_0_1 vdd gnd FILL
XFILL_4_1_0 vdd gnd FILL
XFILL_4_1_1 vdd gnd FILL
.ends alu
 
