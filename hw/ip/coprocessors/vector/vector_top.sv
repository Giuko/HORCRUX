////////////////////////////////////////////////////////////////////////////
// Copyright 2025 PoliTO - EDGE Group, @VLSI Lab                          //
// Solderpad Hardware License, Version 2.1, see LICENSE.md for details.   //
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1                       //
//                                                                        //
// Authors:      Giuseppe Maganuco - s345962@studenti.polito.it           //
//                                                                        //
// Design Name:  Vector Top                                               //
// Language:     SystemVerilog                                            //
//                                                                        //
// Description:                                                           //
////////////////////////////////////////////////////////////////////////////

module vector_top
  import vector_pkg::*;
(
  input  logic            clk_i,
  input  logic            rst_ni,

  // Inputs
  input  logic            issue_valid_i,
  input  logic [31:0]     instr_i,
  input  logic [31:0]     rs1_i,
  input  logic [31:0]     rs2_i,
  input  logic [31:0]     rs3_i,
  input  logic [3:0]      id_i,

  // Instruction has been decoded, it is expected and supported
  output logic            accept_o,

  // Information that goes trough the xif
  output logic            scalar_result_valid_o,
  output logic [31:0]     scalar_result_data_o,
  output logic [4:0]      scalar_result_rd_o,
  output logic [3:0]      scalar_result_id_o,

  // Decode output
  output vector_decode_t  decode_o,
  
  // Vector configuration output
  output vtype_t          vtype_o,
  output vl_t             vl_o,
  output vl_t             vstart_o,
  
  
  output logic            vector_done_o
);

  vector_decode_t decode;

  vtype_t       vtype;
  vl_t          vl;
  vl_t          vstart;
  vpu_req_t     vpu_req;
  logic         alu_valid;
  vector_alu_op_e alu_op;
  vector_src_e  alu_src2;

  logic         scalar_result_valid;
  logic [31:0]  scalar_result_data;
  logic [4:0]   scalar_result_rd;
  logic [3:0]   scalar_result_id;

  logic         vector_cmd_valid;
  logic         control_ready;
  logic         control_busy;
  logic         rf_op_valid;
  vreg_data_t   rdata1;
  vreg_data_t   rdata2;
  vreg_data_t   rdata3;
  vreg_data_t   mask;
  vreg_data_t   alu_result;
  vreg_data_t   alu_data2;
  int           alu_sew_bits;
  logic signed [63:0] alu_scalar_ext;

  assign vector_cmd_valid = issue_valid_i &&
                            decode.is_vector &&
                            decode.supported;
  assign accept_o         = vector_cmd_valid && control_ready;

  //////////////////////////////////
  // DECODER                      //
  //////////////////////////////////

  vector_decoder vector_decoder_i (
    .instr_i  (instr_i),
    .decode_o (decode)
  );

  //////////////////////////////////
  // CONTROL UNIT                 //
  //////////////////////////////////
 
  vector_control vector_control_i (
    .clk_i              (clk_i),
    .rst_ni             (rst_ni),
    .cmd_valid_i        (vector_cmd_valid),
    .decode_i           (decode),
    .rs1_i              (rs1_i),
    .rs2_i              (rs2_i),
    .id_i               (id_i),
    .vtype_o            (vtype),
    .vl_o               (vl),
    .vstart_o           (vstart),
    .vpu_req_o          (vpu_req),
    .alu_valid_o        (alu_valid),
    .alu_op_o           (alu_op),
    .alu_src2_o         (alu_src2),
    .scalar_valid_o     (scalar_result_valid),
    .scalar_data_o      (scalar_result_data),
    .scalar_rd_o        (scalar_result_rd),
    .scalar_id_o        (scalar_result_id),
    .ready_o            (control_ready),
    .busy_o             (control_busy),
    .done_o             (vector_done_o)
  );

  // The RF is read for an ALU command.  The first operand is always vs2;
  // the second vector operand, when required, is vs1.  Immediate/scalar
  // second operands do not use rdata2_o, but leaving the port connected keeps
  // the interface uniform.
  assign rf_op_valid = alu_valid;

  // Select and expand the second ALU operand.  A scalar/immediate operand is
  // sign-extended to SEW and replicated over all elements of the VLEN-wide
  // physical datapath.
 always_comb begin
    alu_data2      = '0;
    alu_scalar_ext = '0;

    case (alu_src2)
      VECTOR_SRC_VREG: begin
        alu_data2 = rdata2;
      end

      VECTOR_SRC_XREG: begin
        alu_scalar_ext = $signed(rs1_i);
      end

      VECTOR_SRC_IMM: begin
        alu_scalar_ext = {{59{decode.imm5[4]}}, decode.imm5};
      end

      default: begin
        alu_data2 = '0;
      end
    endcase

    // The part-select width must be constant for QuestaSim. Expand the
    // scalar/immediate operand with one fixed-width branch per SEW.
    if ((alu_src2 == VECTOR_SRC_XREG) || (alu_src2 == VECTOR_SRC_IMM)) begin
      case (vtype.vsew)
        SEW_8: begin
          for (int elem = 0; elem < VLEN; elem += 8)
            alu_data2[elem +: 8] = alu_scalar_ext[7:0];
        end
        SEW_16: begin
          for (int elem = 0; elem < VLEN; elem += 16)
            alu_data2[elem +: 16] = alu_scalar_ext[15:0];
        end
        SEW_32: begin
          for (int elem = 0; elem < VLEN; elem += 32)
            alu_data2[elem +: 32] = alu_scalar_ext[31:0];
        end
        SEW_64: begin
          for (int elem = 0; elem < VLEN; elem += 64)
            alu_data2[elem +: 64] = alu_scalar_ext[63:0];
        end
        default: begin
          alu_data2 = '0;
        end
      endcase
    end
  end
  //////////////////////////////////
  // ALU                          //
  //////////////////////////////////

  vector_alu vector_alu_i (
    .data1_i (rdata1),
    .data2_i (alu_data2),
    .op_i    (alu_op),
    .data_o  (alu_result)
  );


  //////////////////////////////////
  // REGFILE                      //
  //////////////////////////////////
  
  vector_regfile vector_regfile_i (
    .clk_i        (clk_i),
    .rst_ni       (rst_ni),
    .op_valid_i   (rf_op_valid),
    .vpu_req_i    (vpu_req),
    .csr_vtype_i  (vtype),
    .csr_vl_i     (vl),
    .vstart_i     (vstart),
    .raddr1_i     (decode.vs2),
    .raddr2_i     (decode.vs1),
    .raddr3_i     ('0),
    .rdata1_o     (rdata1),
    .rdata2_o     (rdata2),
    .rdata3_o     (rdata3),
    .we_i         (1'b0),
    .waddr_i      (decode.vd),
    .wdata_i      ('0),
    .done_w_o     (),
    .mask_o       (mask)
  );

  assign decode_o              = decode;
  assign vtype_o               = vtype;
  assign vl_o                  = vl;
  assign vstart_o              = vstart;
  assign scalar_result_valid_o = scalar_result_valid;
  assign scalar_result_data_o  = scalar_result_data;
  assign scalar_result_rd_o    = scalar_result_rd;
  assign scalar_result_id_o    = scalar_result_id;

  // rs3 is reserved for future vector instructions and keeps the top-level
  // issue interface symmetric with the CVE2 XIF interface.
  logic unused_rs3;
  assign unused_rs3 = rs3_i;

endmodule
