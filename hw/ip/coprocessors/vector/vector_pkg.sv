////////////////////////////////////////////////////////////////////////////
// Copyright 2025 PoliTO - EDGE Group, @VLSI Lab                          //
// Solderpad Hardware License, Version 2.1, see LICENSE.md for details.   //
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1                       //
//                                                                        //
// Authors:      Giuseppe Maganuco  - s345962@studenti.polito.it          //
//                                                                        //
// Design Name:  Vector Unit / Keccak Package                             //
// Language:     SystemVerilog                                            //
// Date:         December 2026                                            //
//                                                                        //
// Description:                                                           //
//                                                                        //
////////////////////////////////////////////////////////////////////////////

package vector_pkg;
  
  import horcrux_pkg::*;

  // Vector Architecture Params
  localparam int unsigned VLEN    = 512;
  localparam int unsigned VLENB   = VLEN/8;
  localparam int unsigned MAXVL   = VLEN/8;
  localparam int unsigned ELEN    =  64;
  localparam int unsigned LMUL    =   8;
  localparam int unsigned VNREG   =  32;
  localparam int unsigned SEW     =  64;
  localparam int unsigned EEW     =  64;
  
  // Vector Types
  typedef logic [$clog2(VNREG)-1:0]   vreg_addr_t;
  typedef logic [VLEN-1:0]            vreg_data_t;
  typedef logic [$clog2(MAXVL+1)-1:0] vl_t;

  typedef enum logic [2:0] {
    SEW_8   = 3'b000,
    SEW_16  = 3'b001,
    SEW_32  = 3'b010,
    SEW_64  = 3'b011
  } vsew_e;

  typedef enum logic [2:0] {
    LMUL_1  = 3'b000,
    LMUL_2  = 3'b001,
    LMUL_4  = 3'b010,
    LMUL_8  = 3'b011
  } vlmul_e;

  typedef struct packed {
    logic   vma;    // mask agnostic
    logic   vta;    // tail agnostic
    vsew_e  vsew;
    vlmul_e vlmul;
  } vtype_t;

  typedef struct packed {
    logic vm;
  } vpu_req_t;


  typedef enum logic [2:0] {
    VECTOR_OP_NONE      = 3'b000,
    VECTOR_OP_VSETVLI   = 3'b001,
    VECTOR_OP_VSETVL    = 3'b010,
    VECTOR_OP_VSETIVLI  = 3'b011,
    VECTOR_OP_VXOR_VV   = 3'b100,
    VECTOR_OP_VXOR_VI   = 3'b101,
    VECTOR_OP_VXOR_VX   = 3'b110
  } vector_op_e;

  typedef enum logic [1:0] {
    VSETVLI     = 2'b00,
    VSETVL      = 2'b10,
    VSETIVLI    = 2'b11
  } vector_vset_type_e;

  typedef enum logic [1:0] {
    VECTOR_IMM_NONE  = 2'b00,
    VECTOR_IMM_VTYPE = 2'b01,
    VECTOR_IMM_VI    = 2'b10,
    VECTOR_IMM_AVL   = 2'b11
  } vector_imm_kind_e;

  typedef enum logic [2:0] {
    VECTOR_CLASS_NONE = 3'b000,
    VECTOR_CONFIG     = 3'b001,
    VECTOR_ALU        = 3'b010,
    VECTOR_LOAD       = 3'b011,
    VECTOR_STORE      = 3'b100,
    VECTOR_MUL        = 3'b101,
    VECTOR_REDUCTION  = 3'b110
  } vector_class_e;

  typedef enum logic [3:0] {
    OP_PASS   = 4'b0000,
    OP_VADD   = 4'b0001,
    OP_VSUB   = 4'b0010,
    OP_VRSUB  = 4'b0011,
    OP_VMINU  = 4'b0100,
    OP_VMIN   = 4'b0101,
    OP_VMAXU  = 4'b0110,
    OP_VMAX   = 4'b0111,
    OP_VAND   = 4'b1000,
    OP_VORR   = 4'b1001,
    OP_VXOR   = 4'b1010
  } vector_alu_op_e;
  
  typedef enum logic {
    VTYPE_FROM_ZIMM,
    VTYPE_FROM_RS2
  } vtype_source_e;

  typedef enum logic {
    AVL_FROM_IMM,
    AVL_FROM_RS1
  } avl_source_e;

  typedef struct packed {
    vtype_source_e  vtype_source;
    avl_source_e    avl_source;
  } cfg_srcs_s;

  typedef enum logic [1:0] {
    VECTOR_SRC_NONE = 2'b00,
    VECTOR_SRC_VREG = 2'b01,
    VECTOR_SRC_XREG = 2'b10,
    VECTOR_SRC_IMM  = 2'b11
  } vector_src_e;


  typedef struct packed {
    logic             is_vector;
    logic             supported;
    vector_class_e    vector_class;
    vector_op_e       op;
    vector_alu_op_e   alu_op;
    vector_imm_kind_e imm_kind;
    cfg_srcs_s        cfg_srcs;
    vector_src_e      alu_src2;
    logic [4:0]       vd;
    logic [4:0]       vs1;
    logic [4:0]       vs2;
    logic [4:0]       rs1;
    logic [4:0]       rd;
    logic [4:0]       imm5;
    logic [4:0]       avl_imm;
    logic [10:0]      zimm;
    logic             vm;
    logic [2:0]       scalar_read;
    vtype_t           vtype;
  } vector_decode_t;

  // vKeccak Params
  localparam int unsigned VKECCAK_LANES         = 25;
  localparam int unsigned VKECCAK_LANE_WIDTH    = 64;
  localparam int unsigned VKECCAK_STATE_WIDTH   = VKECCAK_LANES * VKECCAK_LANE_WIDTH;

  localparam int unsigned VKECCAK_ROUNDS          = 24;
  localparam int unsigned VKECCAK_REDUCED_ROUNDS  = 12;
  
  // vKeccak Element Group
  localparam int unsigned EGS = 32;
  localparam int unsigned EGW = EGS * EEW;
  localparam int unsigned VKECCAK_STATE_TAIL_ELEMENTS = EGS - VKECCAK_LANES;
  localparam int unsigned EIDX_W = $clog2(VLEN/8);


  // Functions
  function automatic int get_sew_bits(input vsew_e sew_i);
    case (sew_i)
      SEW_8:  return 8;
      SEW_16: return 16;
      SEW_32: return 32;
      SEW_64: return 64;
      default: return 64;
    endcase
  endfunction

  function automatic int get_lmul(input vlmul_e lmul_i);
    case (lmul_i)
      LMUL_1: return 1;
      LMUL_2: return 2;
      LMUL_4: return 4;
      LMUL_8: return 8;
      default: return 8;
    endcase
  endfunction

  // Vector Unit FSM
  
  typedef enum logic [2:0] {
    VECTOR_IDLE,
    VECTOR_EXECUTE,
    VECTOR_WRITEBACK
  } vector_state_e;


endpackage
