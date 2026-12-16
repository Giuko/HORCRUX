////////////////////////////////////////////////////////////////////////////////////
// Copyright 2025 PoliTO - EDGE Group, @VLSI Lab                                  //
// Solderpad Hardware License, Version 2.1, see LICENSE.md for details.           //
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1                               //
//                                                                                //
// Authors:      Giuseppe Maganuco  - s345962@studenti.polito.it                  //
//                                                                                //
// Design Name:  Keccak Package                                                   //
// Language:     SystemVerilog                                                    //
// Date:         December 2026                                                    //
//                                                                                //
// Description:                                                                   //
//                                                                                //
////////////////////////////////////////////////////////////////////////////////////

package vkeccak_pkg;
  localparam VKECCAK_VLEN = 512;
  localparam VKECCAK_LMUL = 8;
  localparam VKECCAK_NREG = 32;
  localparam VKECCAK_EGS  = 32;       // Element Group Size
  localparam VKECCAK_EEW  = 64;       // Effective Element Width
  localparam VKECCAK_SEW  = 64;       // Selected Element Width
  localparam VKECCAK_EGW  = VKECCAK_EGS*VKECCAK_EEW;    // Element Group Width (32 elem * 64 bits)

  localparam VKECCAK_LANES                = 25;
  localparam VKECCAK_STATE_WIDTH          = 1600;       // 32*25  
  localparam VKECCAK_STATE_TAIL_ELEMENTS  = 7;          // The elements are 32 (EGS) but only 25 are required, so 7 are unused (tail)

  localparam KECCAK_ROUNDS          = 24;
  localparam KECCAK_REDUCED_ROUNDS  = 12;
  

  localparam int unsigned NRVREG = 32;
  
  typedef logic[$clog2(NRVREG)-1:0] addr_t;

  localparam int unsigned MAXVL  = VLEN / 8; 
  typedef logic [$clog2(MAXVL+1)-1:0] vl_t; 

  typedef struct packed {
    logic   vma;      // Vector Mask Agnostic
    logic   vta;      // Vector Tail Agnostic
  } vtype_t;

endpackage
