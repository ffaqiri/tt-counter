# SPDX-FileCopyrightText: (c) 2026 Frishta Faqiri
# SPDX-License-Identifier: Apache-2.0
#
# cocotb test for the 4-bit digital counter:
#   1) reset gives Q = 0
#   2) with enable = 1 the counter goes 0,1,2,...,15,0 (wraps)
#   3) with enable = 0 the counter holds its value
#   4) reset in the middle of counting returns Q to 0

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, RisingEdge, FallingEdge


def q_of(dut):
    return int(dut.uo_out.value) & 0xF


@cocotb.test()
async def test_counter4(dut):
    dut._log.info("Start 4-bit counter test")

    clock = Clock(dut.clk, 10, "us")       # 100 kHz
    cocotb.start_soon(clock.start())

    # 1) Reset
    dut.ena.value = 1
    dut.ui_in.value = 0                      # enable = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1
    await FallingEdge(dut.clk)
    assert q_of(dut) == 0, f"after reset Q={q_of(dut)}, expected 0"
    dut._log.info("Reset: Q = 0000")

    # 2) Count with enable = 1 for 20 clocks (passes through 15 and wraps)
    dut.ui_in.value = 1                      # enable = 1
    expected = 0
    for cycle in range(20):
        await RisingEdge(dut.clk)
        await FallingEdge(dut.clk)
        expected = (expected + 1) % 16
        assert q_of(dut) == expected, f"cycle {cycle}: Q={q_of(dut)}, expected {expected}"
        dut._log.info(f"counter_out = {q_of(dut):04b} ({q_of(dut):2d})")

    # 3) Hold with enable = 0
    dut.ui_in.value = 0
    held = q_of(dut)
    await ClockCycles(dut.clk, 5)
    await FallingEdge(dut.clk)
    assert q_of(dut) == held, f"enable=0 but Q changed {held} -> {q_of(dut)}"
    dut._log.info(f"Hold: Q stays {held:04b}")

    # 4) Reset again
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 2)
    await FallingEdge(dut.clk)
    assert q_of(dut) == 0, "reset did not clear Q"
    dut._log.info("All counter tests passed")
