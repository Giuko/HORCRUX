/////////////////////////////////////////////////////////////////////////////////////////
// Copyright 2025 PoliTO - EDGE Group, @VLSI Lab                                       //
// Solderpad Hardware License, Version 2.1, see LICENSE.md for details.                //
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1                                    //
//                                                                                     //
// Authors:      Alessandra Dolmeta - alessandra.dolmeta@polito.it                     //
//               Valeria Piscopo    - valeria.piscopo@polito.it                        //
// Design Name:  HORCRUX-X-Heep Interface Wrapper                                      //
// Language:     SystemVerilog                                                         //
// Date:         April 2026                                                            //
//                                                                                     //
// Description:  Bridge between CV32E20 core (via CORE-V XIF) and HORCRUX              //
//               coprocessor, handling instruction compression and result routing.     //
//////////////////////////////////////////////////////////////////////////////////////////



module horcrux_top
  import cve2_pkg::*;
  import cve2_core_v_xif_pkg::*;
  import vector_pkg::*;
(
  input clk_i,
  input rst_ni,

  if_xif.coproc_compressed xif_compressed_if,
  if_xif.coproc_issue      xif_issue_if,
  if_xif.coproc_commit     xif_commit_if,
  if_xif.coproc_mem        xif_mem_if,
  if_xif.coproc_mem_result xif_mem_result_if,
  if_xif.coproc_result     xif_result_if
);


  horcrux_pkg::in_t       rs_values;
  horcrux_pkg::out_t      rd_values;
  horcrux_pkg::out_t      result_to_commit;
  horcrux_pkg::horcrux_insn select_insn;
  logic [4:0] rd_idex, rd_excom;
  logic [3:0] id_idex, id_excom;
  logic [4:0] commit_rd;
  logic [3:0] commit_id;
  logic       save_rd;
  logic       done;

  logic      OP_KSTART;
  logic      keccak_done_o;
  logic      sphincs_done_o;
  logic      vector_done_o;

  logic           vector_accept;
  logic           vector_scalar_valid;
  logic [31:0]    vector_scalar_data;
  logic [4:0]     vector_scalar_rd;
  logic [3:0]     vector_scalar_id;
  vector_decode_t vector_decode;
  vtype_t         vector_vtype;
  vl_t            vector_vl;
  vl_t            vector_vstart;

  //not used
  //*****COMPRESSED INTERFACE*********************************************
  assign xif_compressed_if.compressed_ready = '0;
  assign xif_compressed_if.compressed_resp  = '0;
  //*****MEMORY INTERFACE**************************************************
  assign xif_mem_if.mem_valid               = '0;
  assign xif_mem_if.mem_req                 = '0;


  id_stage id_stage_i (
    .clk_i          (clk_i),
    .rst_ni         (rst_ni),
    .xif_issue_if   (xif_issue_if),
    .keccak_done_i  (keccak_done_o),
    .sphincs_done_i (sphincs_done_o),
    .vector_done_i  (vector_done_o),

    .rs_values_o    (rs_values),
    .rd_o           (rd_idex),
    .id_o           (id_idex),
    .select_insn_o  (select_insn),
    .save_rd_o      (save_rd),
    .done_o         (done)
  );

  assign OP_KSTART = (select_insn == horcrux_pkg::OP_KSTART) ||
                        (select_insn == horcrux_pkg::OP_KPERM);

  horcrux  #(
    .NUM_VARIABLES  (50),
    .VARIABLE_WIDTH (32)
  ) i_horcrux (
    .clk_i          (clk_i),
    .rst_ni         (rst_ni),
    .rs_values_i    (rs_values),
    .insn_i         (select_insn),
    .start_keccak_i (OP_KSTART),
    .done_keccak_o  (keccak_done_o),
    .done_sphincs_o (sphincs_done_o),
    .rd_values_o    (rd_values)
  );

  vector_top vector_top_i (
    .clk_i                 (clk_i),
    .rst_ni                (rst_ni),
    .issue_valid_i         (xif_issue_if.issue_valid),
    .instr_i               (xif_issue_if.issue_req.instr),
    .rs1_i                 (xif_issue_if.issue_req.rs[0]),
    .rs2_i                 (xif_issue_if.issue_req.rs[1]),
    .rs3_i                 (xif_issue_if.issue_req.rs[2]),
    .id_i                  (xif_issue_if.issue_req.id),
    .accept_o              (vector_accept),
    .scalar_result_valid_o (vector_scalar_valid),
    .scalar_result_data_o  (vector_scalar_data),
    .scalar_result_rd_o    (vector_scalar_rd),
    .scalar_result_id_o    (vector_scalar_id),
    .decode_o              (vector_decode),
    .vtype_o               (vector_vtype),
    .vl_o                  (vector_vl),
    .vstart_o              (vector_vstart),
    .vector_done_o         (vector_done_o)
  );


  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (~rst_ni) begin
      rd_excom <= '0;
      id_excom <= '0;
    end else if (save_rd) begin
      rd_excom <= rd_idex;
      id_excom <= id_idex;
    end else begin
      rd_excom <= rd_excom;
      id_excom <= id_excom;
    end
  end

  // Mux between HORCRUX out and vector unit out
  always_comb begin
    result_to_commit = rd_values;
    commit_rd        = rd_excom;
    commit_id        = id_excom;

    if (vector_scalar_valid) begin
      result_to_commit.rd1 = vector_scalar_data;
      commit_rd            = vector_scalar_rd;
      commit_id            = vector_scalar_id;
    end
  end


  commit_stage commit_stage_i (
    .clk_i          (clk_i),
    .rst_ni         (rst_ni),
    .rd_i           (commit_rd),
    .id_i           (commit_id),
    .result_i       (result_to_commit),
    .done_i         (done),
    .xif_result_if  (xif_result_if)
  );

endmodule
