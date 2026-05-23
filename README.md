# DOCUMENTATION - DU Board and RFSoC 4x2 Integration

Firmware implementations and validation tests for DU board and RFSoC 4x2 integration.

## Quick Overview

| Folder | Purpose | Key Files |
|--------|---------|-----------|
| **Board2Board/** | DU to RFSoC communication via Ethernet | `DU_Mock_IP_Counter_BD.xpr`, `working_rf_chain.ipynb` |
| **DU_Peripherals_Test/** | Peripheral validation (UART, GPIO, I2C, QSPI, DDR4, Ethernet) | Individual test folders with `README.md` |
| **QSFP_Loopback/** | QSFP28 Aurora 64B/66B transceiver tests | DU Vivado 2019.2, RFSoC Vivado 2021.1 projects |

## Directory Details

### Board2Board/
- **DU_Side_Board2Board/** - Mock PDCCH generator with AXI DMA, Ethernet UDP transmission
- **RFSoC_Side_Board2Board/** - RF TX/RX chain with PYNQ Python control
- **Vivado_2019.2_Block_Design_for_DU/** - Contains `DU_Mock_IP_Counter_BD` project

**Setup:** Generate bitstream → Export hardware → Import to Vitis → Deploy PYNQ overlay

### DU_Peripherals_Test/
Validation tests for all PS peripherals. Each folder includes `README.md` with procedure.

| Test | Status |
|------|--------|
| UART | ✓ Loopback verified |
| GPIO | ✓ MIO pins functional |
| I2C | ✓ TCA6416A, PCA9544A working |
| QSPI | ✓ Micron MT25QU02G functional |
| DDR4 | ✓ 64-bit addressing validated |
| Ethernet | ✓ LwIP TCP/UDP operational |

### QSFP_Loopback/
Aurora 64B/66B loopback designs for both boards.
- **DU:** Vivado 2019.2, PL GPIO for monitoring
- **RFSoC:** Vivado 2021.1, ILA for debugging
- **Results:** 62ns latency, all 4 lanes UP


## Requirements

**Tools:**
- Vivado (2019.2 for DU, 2021.1 for RFSoC)
- Xilinx Vitis IDE
- PYNQ Framework v3.0+
- Python 3.8+

**Hardware:**
- DU Board (ZU28DR), RFSoC 4x2 (ZU48DR)
- USB-UART cable, CAT6 Ethernet, QSFP28 transceiver, SMA loopback cable

**Test Tools:**
- Tera Term (serial: 115200 baud, 8N1)
- Integrated Logic Analyzer (ILA)
- Jupyter Notebook


## Key Points

**Board-to-Board Pipeline:**
DU (LwIP UDP) ↔ Ethernet ↔ RFSoC (PYNQ Python) → RF TX/RX via AXI DMA

**Architecture:** PS (ARM + Network) ↔ PL (FPGA + Signal Processing)

## Quick Reference

- **Serial Terminal:** Tera Term, 115200 baud, COM port varies per board
- **Ethernet IPs:** DU: 192.168.1.10, RFSoC: 192.168.1.20
- **Aurora Latency:** 62ns per lane
- **Vivado Versions:** DU=2019.2, RFSoC=2021.1

## Authors

**Project Team:** Aditya Vinay, Prajwal Sastry  
**Supervisor:** Prof. Ekant Sharma  
**Institution:** ECE Dept, IIT Roorkee

**Version:** 1.0 | **Updated:** May 23, 2026

For details, see main thesis documentation (`main.tex`) or `references.bib`
