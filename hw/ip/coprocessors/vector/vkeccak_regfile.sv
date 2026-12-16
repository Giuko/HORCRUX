////////////////////////////////////////////////////////////////////////////////////
// Copyright 2025 PoliTO - EDGE Group, @VLSI Lab                                  //
// Solderpad Hardware License, Version 2.1, see LICENSE.md for details.           //
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1                               //
//                                                                                //
// Authors:      Giuseppe Maganuco - s345962@studenti.polito.it                   //
//                                                                                //
// Design Name:  VKECCAK Register File                                            //
// Language:     SystemVerilog                                                    //
// Date:         April 2026                                                       //
//                                                                                //
// Description:                                                                   //
////////////////////////////////////////////////////////////////////////////////////



module vkeccak_regfile
  import vkeccak_pkg::*;
#(
)
(
  input  logic clk_i,
  input  logic rst_ni,

  input  logic [$clog2(VKECCAK_NREG)-1:0] vd_i,
  input  logic [$clog2(VKECCAK_LMUL):0]   lmul_i,

  input  logic          op_valid_i,

  output [8*VKECCAK_VLEN-1:0]   rdata_o,

  input  [8*VKECCAK_VLEN-1:0]   wdata_i,
  input  logic          we_i 
);

  // Assuming vd_i, lmul_i are valid

  logic [VKECCAK_VLEN-1:0] register_array [0:VKECCAK_NREG-1];

  
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if(!rst_ni) begin
      for(int i = 0; i < NUM_VARIABLES; i++) register_array[i] <= '0;
    end else if (we_i && op_valid_i) begin
      if(vd_i + lmul_i <= VKECCAK_NREG) begin
        for(int i = vd_i; i < vd_i+lmul_i; i++) begin
           register_array[i] <= wdata_i[(i-vd_i)*VKECCAK_VLEN +: VKECCAK_VLEN];
        end
      end
    end
  end

  always_comb begin : reading
    rdata_o = '0;
    if(op_valid_i && (vd_i + lmul_i <= VKECCAK_NREG)) begin
      for(int i = vd_i; i < vd_i+lmul_i; i++) begin
        rdata_o = {rdata_o[(i-vd_i)*VLEN +: VKECCAK_VLEN], register_array[i]}; 
      end
    end
  end

endmodule
