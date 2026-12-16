////////////////////////////////////////////////////////////////////////////////////
// Copyright 2025 PoliTO - EDGE Group, @VLSI Lab                                  //
// Solderpad Hardware License, Version 2.1, see LICENSE.md for details.           //
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1                               //
//                                                                                //
// Authors:      Giuseppe Maganuco - s345962@studenti.polito.it                   //
//                                                                                //
// Design Name:  Vector Decode Unit                                               //
// Language:     SystemVerilog                                                    //
//                                                                                //
// Description:                                                                   //
////////////////////////////////////////////////////////////////////////////////////

module vector_decoder
  import vector_pkg::*;
(
  input  logic          [31:0]       instr_i,
  output vector_decode_t             decode_o
);

  localparam logic [6:0] OPCODE_VECTOR = 7'b1010111; // 0x57

  // VV -> Vector - Vector
  // VI -> Vector - Immediate
  // VX -> Vector - Scalar
  // VF -> Vector - Scalar (floating point)
  //
  // F   -> floating point involved
  // CFG -> config
  localparam logic [2:0] FUNCT3_OPIVV   = 3'b000;   // ALU
  localparam logic [2:0] FUNCT3_OPFVV   = 3'b001;   // FP ALU
  localparam logic [2:0] FUNCT3_OPMVV   = 3'b010;   // mult, div, ...
  localparam logic [2:0] FUNCT3_OPIVI   = 3'b011;   // ALU
  localparam logic [2:0] FUNCT3_OPIVX   = 3'b100;   // ALU
  localparam logic [2:0] FUNCT3_OPFVF   = 3'b101;   // FP ALU
  localparam logic [2:0] FUNCT3_OPMVX   = 3'b110;   // mult, div, ...
  localparam logic [2:0] FUNCT3_OPCFG   = 3'b111;   // vset

  localparam logic [5:0] FUNCT6_VADD    = 6'b000000;
  localparam logic [5:0] FUNCT6_VSUB    = 6'b000010;
  localparam logic [5:0] FUNCT6_VRSUB   = 6'b000011;    // Inverse sub
  localparam logic [5:0] FUNCT6_VMINU   = 6'b000100;    // Unsigned
  localparam logic [5:0] FUNCT6_VMIN    = 6'b000101;
  localparam logic [5:0] FUNCT6_VMAXU   = 6'b000110;    // Unsigned
  localparam logic [5:0] FUNCT6_VMAX    = 6'b000111;
  localparam logic [5:0] FUNCT6_VAND    = 6'b001001;
  localparam logic [5:0] FUNCT6_VORR    = 6'b001010;
  localparam logic [5:0] FUNCT6_VXOR    = 6'b001011;

  vector_vset_type_e vset_type;

  logic is_vector_encoding;

  always_comb begin
    is_vector_encoding  = (instr_i[6:0] == OPCODE_VECTOR);
    decode_o = '0;

    decode_o.is_vector = is_vector_encoding;

    decode_o.vd        = instr_i[11:7];
    decode_o.vs1       = instr_i[19:15];
    decode_o.vs2       = instr_i[24:20];
    decode_o.rs1       = instr_i[19:15];
    decode_o.rd        = instr_i[11:7];
    decode_o.imm5      = instr_i[19:15];
    decode_o.avl_imm   = instr_i[19:15];
    decode_o.zimm      = instr_i[30:20];  // vsetvli immediate
    decode_o.vm        = instr_i[25];

    // Decode the vtype immediate using the types defined in vector_pkg.sv.
    decode_o.vtype.vlmul = vlmul_e'(instr_i[22:20]);
    decode_o.vtype.vsew  = vsew_e'(instr_i[25:23]);
    decode_o.vtype.vta   = instr_i[26];
    decode_o.vtype.vma   = instr_i[27];

    if (is_vector_encoding) begin
      case (instr_i[14:12])
        FUNCT3_OPCFG: begin
          decode_o.vector_class = VECTOR_CONFIG;
          vset_type             = instr_i[31:30];
          decode_o.supported    = 1'b1;
          if (vset_type == VSETVLI) begin
            decode_o.op           = VECTOR_OP_VSETVLI;
            decode_o.imm_kind     = VECTOR_IMM_VTYPE;   // zimm contains vtype
            decode_o.scalar_read  = 3'b001;             // rs1 contains AVL
            cfg_srcs.vtype_source = VTYPE_FROM_ZIMM;
            cfg_srcs.avl_source   = AVL_FROM_RS1;
          end else if (vset_type == VSETIVLI) begin
            decode_o.op           = VECTOR_OP_VSETIVLI;
            decode_o.imm_kind     = VECTOR_IMM_AVL;     // imm contains AVL - zimm contains vtype
            decode_o.scalar_read  = 3'b000;
            cfg_srcs.vtype_source = VTYPE_FROM_ZIMM;
            cfg_srcs.avl_source   = AVL_FROM_IMM;
          end else if (vset_type == VSETVL) begin
            decode_o.op           = VECTOR_OP_VSETVL;
            decode_o.imm_kind     = VECTOR_IMM_NONE;
            decode_o.scalar_read  = 3'b011;             // rs1 = AVL, rs2 = vtype source
            cfg_srcs.vtype_source = VTYPE_FROM_RS2;
            cfg_srcs.avl_source   = AVL_FROM_RS1;
          end else begin
              decode_o.supported    = 1'b0;
          end
        end

        FUNCT3_OPIVV: begin
          decode_o.imm_kind     = VECTOR_IMM_NONE;
          decode_o.vector_class = VECTOR_ALU;
          decode_o.scalar_read  = 3'b000;
          decode_o.alu_src2     = VECTOR_SRC_VREG;
        end
        FUNCT3_OPIVX: begin
          decode_o.imm_kind     = VECTOR_IMM_NONE;
          decode_o.vector_class = VECTOR_ALU;
          decode_o.scalar_read  = 3'b001; // rs1 contains the scalar operand
          decode_o.alu_src2     = VECTOR_SRC_XREG;
        end
        FUNCT3_OPIVI: begin
          decode_o.imm_kind     = VECTOR_IMM_VI;
          decode_o.vector_class = VECTOR_ALU;
          decode_o.scalar_read  = 3'b000;
          decode_o.alu_src2     = VECTOR_SRC_IMM;
        end
      endcase

      if (decode_o.vector_class == VECTOR_ALU) begin
        case (instr_i[31:26])
          FUNCT6_VADD  : begin
            decode_o.supported    = 1'b0;
            decode_o.alu_op       = OP_VADD;
          end

          FUNCT6_VSUB  : begin
            decode_o.supported    = 1'b0;
            decode_o.alu_op       = OP_VSUB;
          end

          FUNCT6_VRSUB : begin
            decode_o.supported    = 1'b0;
            decode_o.alu_op       = OP_VRSUB;
          end

          FUNCT6_VMINU : begin
            decode_o.supported    = 1'b0;
            decode_o.alu_op       = OP_VMINU;
          end

          FUNCT6_VMIN  : begin
            decode_o.supported    = 1'b0;
            decode_o.alu_op       = OP_VMIN;
          end

          FUNCT6_VMAXU : begin
            decode_o.supported    = 1'b0;
            decode_o.alu_op       = OP_VMAXU;
          end

          FUNCT6_VMAX  : begin
            decode_o.supported    = 1'b0;
            decode_o.alu_op       = OP_VMAX;
          end

          FUNCT6_VAND  : begin
            decode_o.supported    = 1'b0;
            decode_o.alu_op       = OP_VAND;
          end

          FUNCT6_VORR  : begin
            decode_o.supported    = 1'b0;
            decode_o.alu_op       = OP_VORR;
          end

          FUNCT6_VXOR  : begin
            decode_o.supported    = 1'b1;
            decode_o.alu_op       = OP_VXOR;
          end
        endcase
      end
    end
  end

endmodule
