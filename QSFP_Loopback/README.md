# QSFP28 Loopback - Aurora 64B/66B Validation

High-speed serial transceiver testing for DU and RFSoC 4x2 boards using QSFP28 interface.

## Overview

QSFP28 (Quad Small Form-Factor Pluggable) loopback designs validate Aurora 64B/66B protocol stack implementation for future fronthaul connectivity between DU and RFSoC platforms.

**Key Specs:**
- Protocol: Aurora 64B/66B (2-bit overhead)
- Throughput: 25 Gbps per lane (100 Gbps total with 4 lanes)
- Frame Format: Custom frame generator with pseudo-random data

---

## Folder Structure

### DU Board Implementation
**Path:** `QSFP_Loopback_DU_Vivado_2019.2/DU_QSFP28_Aurora_Loopback/`

**Design Components:**
- **Aurora 64B/66B IP** - Transceiver core (4 lanes)
- **Frame Generator** - Pseudo-random pattern generation
- **Frame Checker** - Data verification module
- **Initialization FSM** - Reset and startup sequencing
- **PL GPIO LEDs** - Lane status indicators (LANE_UP signals)
- **Loopback Mode** - Internal TX→RX connection

**Tools:**
- Vivado ML 2019.2
- Vivado HLS for custom HDL modules
- Xilinx ISim for simulation

**Files:**
- `DU_QSFP28_Aurora_Loopback.xpr` - Main project
- `.xdc` files - Pin constraints and timing
- `sources_1/` - Verilog HDL for wrapper and FSM

---

### RFSoC 4x2 Implementation
**Path:** `QSFP_Loopback_RFSOC_Vivado_2021.1/RFSOC_QSFP28_Loopback/`

**Design Components:**
- **Aurora 64B/66B IP** - Full 4-lane configuration
- **Integrated Logic Analyzer (ILA)** - Real-time waveform capture
- **Frame Generation & Checking** - Identical to DU design
- **Initialization FSM** - Complete startup sequence
- **Debug Probes** - Connected to key signals

**Tools:**
- Vivado 2021.1
- Integrated Logic Analyzer
- ChipScope for deep packet inspection

**Files:**
- `RFSOC_QSFP28_Loopback.xpr` - Main project
- `sources_1/` - Aurora wrapper and test modules
- `constrs_1/` - QSFP28 pin mapping

---

## Setup & Testing

### DU Board (Vivado 2019.2)

1. **Open Project**
   ```
   Vivado → Open Project → DU_QSFP28_Aurora_Loopback.xpr
   ```

2. **Generate Bitstream**
   - Flow → Generate Bitstream
   - Wait for completion (~30 minutes)

3. **Export Hardware**
   - File → Export → Export Hardware
   - Include bitstream

4. **Monitor Lane Status**
   - Connect JTAG programmer
   - Open Hardware Manager
   - Observe PL GPIO LEDs for LANE_UP signals
   - All 4 LEDs should light up when lanes are active

5. **Verify Loopback**
   - Check frame counter increments
   - Confirm no CRC errors

### RFSoC 4x2 (Vivado 2021.1)

1. **Open Project**
   ```
   Vivado → Open Project → RFSOC_QSFP28_Loopback.xpr
   ```

2. **Generate Bitstream**
   - Flow → Generate Bitstream

3. **Deploy to Board**
   - Program FPGA via JTAG

4. **Capture with ILA**
   - Tools → Integrated Logic Analyzer
   - Trigger on LANE_UP assertion
   - Capture frame transmission patterns
   - Monitor `tx_tvalid` and `rx_valid` signals

5. **Analyze Waveforms**
   - Check frame alignment
   - Validate CRC pass/fail signals

---

## Expected Results

### DU Board
- [ ] All 4 PL GPIO LEDs illuminate
- [ ] Stable LANE_UP signals after ~100ms
- [ ] Frame counter incrementing continuously
- [ ] No aurora_reset_pb assertions

### RFSoC 4x2
- [ ] All 4 LANE_UP signals triggered in ILA
- [ ] tx_tvalid and rx_valid aligned
- [ ] Zero CRC errors over 10M+ frames

---

## Troubleshooting

| Issue | Cause | Solution |
|-------|-------|----------|
| No LANE_UP signals | QSFP28 module not inserted | Reseat module firmly, check optical alignment |
| Intermittent lanes | Clock skew/jitter | Verify system clock stability, check QSFP28 connections |
| CRC errors | Frame corruption | Increase output swing, check cable quality |
| FSM stuck | Reset not released | Force reprogramming via JTAG |

---

## References

- **Xilinx Aurora 64B/66B IP:** PG074 Product Guide
- **QSFP28 Standard:** SFF-8665 Multi-Source Agreement
- **Zynq UltraScale+ RFSoC:** UG1305 User Guide
- **Vivado Tools:** Latest LTS documentation

---

**Version:** 1.0 | **Updated:** May 23, 2026  
**Authors:** Aditya Vinay, Prajwal Sastry
