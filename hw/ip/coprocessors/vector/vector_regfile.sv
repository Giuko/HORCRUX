////////////////////////////////////////////////////////////////////////////////////
// Copyright 2025 PoliTO - EDGE Group, @VLSI Lab                                  //
// Solderpad Hardware License, Version 2.1, see LICENSE.md for details.           //
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1                               //
//                                                                                //
// Authors:      Giuseppe Maganuco - s345962@studenti.polito.it                   //
//                                                                                //
// Design Name:  Vector Register File                                             //
// Language:     SystemVerilog                                                    //
//                                                                                //
// Description:                                                                   //
////////////////////////////////////////////////////////////////////////////////////

module vector_regfile
  import vector_pkg::*;
#(
)
(
  input  logic clk_i,
  input  logic rst_ni,
  input  logic        op_valid_i,

  input  vpu_req_t    vpu_req_i,
  input  vtype_t      csr_vtype_i,
  input  vl_t         csr_vl_i,
  input  vl_t         vstart_i,

  input  vreg_addr_t  raddr1_i,
  input  vreg_addr_t  raddr2_i,
  input  vreg_addr_t  raddr3_i,
  output vreg_data_t  rdata1_o,
  output vreg_data_t  rdata2_o,
  output vreg_data_t  rdata3_o,

  input  logic        we_i,
  input  vreg_addr_t  waddr_i,
  input  vreg_data_t  wdata_i,
  output logic        done_w_o,

  output vreg_data_t  mask_o
);

  logic [0:VNREG-1][VLEN-1:0]register_array;

  logic mask_bit;
  logic prestart;
  logic body;
  logic tail;
  logic active;
  logic inactive;

  int sew_bits;
  int elem_idx;
  int bytes_per_elem;

  vreg_data_t  active_vl;

  always_ff @(posedge clk_i or negedge rst_ni) begin : writing
    if(!rst_ni) begin
      done_w_o <= '0;
      register_array  <= '0;

      mask_bit        <= '0;
      prestart        <= '0;
      tail            <= '0;
      active          <= '0;
      inactive        <= '0;

      bytes_per_elem  <= '0;
      elem_idx        <= '0;
    end else if (we_i && op_valid_i) begin
      done_w_o <= '0;
      if (waddr_i < VNREG) begin
        bytes_per_elem = get_sew_bits(csr_vtype_i.vsew) >> 3;

        for(int b = 0; b < VLENB; b++) begin
          elem_idx = b / bytes_per_elem;

          prestart  = (elem_idx < vstart_i);
          body      = (elem_idx >= vstart_i) && (elem_idx < csr_vl_i);
          tail      = (elem_idx >= csr_vl_i);

          mask_bit  = (vpu_req_i.vm) ? 1'b1 : register_array[0][elem_idx];

          active    = body &&  mask_bit;
          inactive  = body && !mask_bit;

          if (active) begin
            register_array[waddr_i][8*b +: 8] <= wdata_i[8*b +: 8];
          end else if(inactive) begin
            if (csr_vtype_i.vma) register_array[waddr_i][8*b +: 8] <= 8'hFF;
          end else if (tail) begin
            if (csr_vtype_i.vta) register_array[waddr_i][8*b +: 8] <= 8'hFF;
          end
        end
        done_w_o <= ~done_w_o;
      end
    end
  end

  always_comb begin : reading
    rdata1_o = '0;
    rdata2_o = '0;
    rdata3_o = '0;

    active_vl = '0;
    mask_o    = '0;
    sew_bits  = get_sew_bits(csr_vtype_i.vsew);

    if(op_valid_i) begin
      automatic int num_bits = csr_vl_i * sew_bits;

      if(num_bits >= VLEN)  active_vl = '1;
      else                  active_vl = (logic'(1) << num_bits)-1;

      if(raddr1_i < VNREG) rdata1_o = register_array[raddr1_i] & active_vl;
      if(raddr2_i < VNREG) rdata2_o = register_array[raddr2_i] & active_vl;
      if(raddr3_i < VNREG) rdata3_o = register_array[raddr3_i] & active_vl;
    end
  end

endmodule
