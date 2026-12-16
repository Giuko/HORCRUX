////////////////////////////////////////////////////////////////////////////////////
// Copyright 2025 PoliTO - EDGE Group, @VLSI Lab                                  //
// Solderpad Hardware License, Version 2.1, see LICENSE.md for details.           //
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1                               //
//                                                                                //
// Authors:      Giuseppe Maganuco - s345962@studenti.polito.it                   //
//                                                                                //
// Design Name:  Vector ALU                                                       //
// Language:     SystemVerilog                                                    //
//                                                                                //
// Description:                                                                   //
////////////////////////////////////////////////////////////////////////////////////

module vector_alu
  import vector_pkg::*;
#(
  localparam typedef vreg_data_t vdata_t
)
(
  input  vreg_data_t  data1_i,
  input  vreg_data_t  data2_i,
  output vreg_data_t  data_o,

  vector_alu_op_e op_i
);


  always_comb begin
    data_o = '0;
    case(op_i)
      OP_PASS: data_o = data1_i;
      OP_VXOR: data_o = data1_i ^ data2_i;
      default: data_o = '0;
      end
    endcase
  end

endmodule
