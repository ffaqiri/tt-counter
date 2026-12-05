/*
 * Copyright (c) 2026 Frishta Faqiri
 * SPDX-License-Identifier: Apache-2.0
 *
 * 4-bit Digital Counter -- SEQUENTIAL logic design for Tiny Tapeout
 * Based on Lab 6 of I. Islam and H. Singh, "Verilog to Digital Chip
 * Introductory Lab Manual Part 2" (ISBN 979-8293489596).
 *
 * Correction to the manual's Tiny Tapeout version: rst_n is ACTIVE LOW
 * (Tiny Tapeout holds rst_n = 1 during normal operation), so the counter
 * is cleared when rst_n == 0, not when rst_n == 1.
 */

`default_nettype none

module tt_um_ffaqiri_counter (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  // Only enable is wired from the inputs; clock (clk) and reset (rst_n) are provided.
  // Do not use the system enable (ena); it is always high when the design is on.
  wire enable = ui_in[0];

  // The counter output is a register (4 D flip-flops)
  reg [3:0] counter_out;

  always @(posedge clk) begin : counter
    // At every rising edge of clock we check if reset is active (rst_n = 0)
    if (rst_n == 1'b0) begin
      counter_out <= 4'b0000;
    end
    // If enable is active, then we increment the counter (1111 wraps to 0000)
    else if (enable == 1'b1) begin
      counter_out <= counter_out + 1;
    end
  end

  // All output pins must be assigned. If not used, assign to 0.
  assign uo_out[0] = counter_out[0];
  assign uo_out[1] = counter_out[1];
  assign uo_out[2] = counter_out[2];
  assign uo_out[3] = counter_out[3];
  assign uo_out[4] = 1'b0;
  assign uo_out[5] = 1'b0;
  assign uo_out[6] = 1'b0;
  assign uo_out[7] = 1'b0;
  assign uio_out = 0;
  assign uio_oe  = 0;

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, ui_in[7:1], uio_in, 1'b0};

endmodule
