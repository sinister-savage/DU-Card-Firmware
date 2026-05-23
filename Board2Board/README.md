# Board-to-Board UDP + RF Transmission Test

## DU Board ↔ RFSoC 4x2 Communication

This project demonstrates board-to-board communication between a DU-side Zynq UltraScale+ platform and an RFSoC 4x2 board using:

* AXI DMA
* UDP over Ethernet
* RF transmission/reception on the RFSoC side

The setup continuously transfers DMA data from the DU board to the RFSoC board over UDP.

---

# Folder Structure

```text
Project/
│
├── DU_Side_Board2Board/
│   └── Vitis archive project
│
├── RFSoC_Side_Board2Board/
│   └── Jupyter Notebook (.ipynb)
```

---

# Requirements

## DU Side

* Xilinx Vitis
* Tera Term (or any UART serial terminal)
* Ethernet connection between boards
* USB UART connection to the DU board

## RFSoC Side

* RFSoC 4x2 board
* SD card boot setup
* PYNQ image installed
* Browser access to PYNQ Jupyter interface

---

# Network Configuration

This project uses the following static IP configuration:

| Device    | IP Address   | Port |
| --------- | ------------ | ---- |
| DU Board  | 192.168.1.10 | 5001 |
| RFSoC 4x2 | 192.168.1.20 | 5001 |

Ensure both boards are connected through Ethernet and configured correctly.

---

# Running the DU Side

## 1. Open Vitis

Launch Xilinx Vitis.

---

## 2. Import the Project

Go to:

```text
File → Import
```

Select:

```text
Vitis → Vitis IDE Archive
```

Click **Next**.

Browse to:

```text
DU_Side_Board2Board/
```

Select the archive file and click:

```text
Finish
```

---

## 3. Open Tera Term

Before running the application:

* Connect the DU board UART port to your PC
* Open Tera Term
* Select the correct COM port

Use the following UART settings:

```text
Baud Rate: 115200
Data: 8 bit
Parity: None
Stop bits: 1
```

---

## 4. Build the Project

In Vitis Explorer:

* Right-click the application project
* Select:

```text
Build Project
```

Wait until the build completes successfully.

---

## 5. Run the Application

Right-click the application project and select:

```text
Run As → Launch on Hardware (Single Application Debug)
```

---

# Running the RFSoC Side

## 1. Boot the RFSoC 4x2 Board

Boot the RFSoC 4x2 board using:

```text
SD Card Mode
```

Wait for the PYNQ system to boot completely.

---

## 2. Open the PYNQ Interface

Open a browser and connect to the PYNQ web interface.

---

## 3. Upload the Notebook

From your computer:

* Navigate to:

```text
RFSoC_Side_Board2Board/
```

* Upload the provided `.ipynb` notebook file into the PYNQ Jupyter interface

* Open the uploaded notebook

---

## 4. IMPORTANT: Run Terminal Commands First

Every time the RFSoC board is powered on:

* Open the PYNQ terminal
* Run all commands provided in the **first markdown cell** of the notebook

These commands must be executed before running the notebook.

---

## 5. Restart the Kernel

IMPORTANT:

Before every execution of the notebook:

```text
Kernel → Restart Kernel
```

Failure to restart the kernel may cause RF transmission or UDP issues.

---

## 6. Run the Notebook

Execute all notebook cells sequentially.

---

# Expected DU Board Output

In Tera Term, you should see output similar to:

```text
Xilinx Zynq MP First Stage Boot Loader
Release 2019.2   Apr 23 2026  -  16:40:25
PMU-FW is not running, certain applications may not be supported.

=====================================
   DMA + UDP - xczu21dr -> RFSoC4x2
   Local  : 192.168.1.10:5001
   Remote : 192.168.1.20:5001
=====================================

Start PHY autonegotiation
Waiting for PHY to complete autonegotiation.
autonegotiation complete
link speed for phy address 12: 1000
Network up: 192.168.1.10

--- DMA Init ---
DMA initialized
UDP ready on port 5001

=== TX PATH (PL to UDP) ===
Pre-filling DMA buffer...
Starting DMA S2MM (4096 bytes)...
DMA complete

First 4 beats:
  Beat 0: 7F7F7F7F 7F7F7F7F 7F7F7F7F 7F7F7F7F...
  Beat 1: 00000000 00000000 00000000 00000000...
  Beat 2: 01010101 01010101 01010101 01010101...
  Beat 3: 02020202 02020202 02020202 02020202...

PASS: 4096 bytes sent to 192.168.1.20:5001

ACK received from 192.168.1.20:5001
Length : 3 bytes
Data   : 41 43 4B
```

The following section will continuously repeat every few seconds:

```text
=== TX PATH (PL to UDP) ===
```

This indicates continuous UDP transmission from the DU board.

---

# Expected RFSoC Notebook Output

The notebook output should look similar to:

```text
SYSTEM RUNNING

UDP listening on 192.168.1.20:5001

================ UDP RX ================
Bytes: 4096
Hex chars: 8192

================ RF TX ================
Payload chars: 8192
Chunks: 16
TX chunk 1/16
```

Followed by received payload data such as:

```text
RX: '7f7f7f7f7f7f7f7f7f7f7f7f7f7f7f7f...'
RX: '00000000000000000000000000000000...'
RX: '01010101010101010101010101010101...'
RX: '02020202020202020202020202020202...'
```

The transmission will continue continuously in chunks.

---

# Notes

* The RFSoC notebook must always be started before running the DU application.
* Restart the notebook kernel every time before execution.
* The terminal commands in the first markdown cell are required after every RFSoC reboot.
* Ensure Ethernet connectivity between boards before starting the test.
* If UDP packets are not received:

  * Verify IP addresses
  * Verify Ethernet cable connection
  * Ensure both boards are on the same subnet
* If no UART output appears:

  * Verify COM port selection
  * Verify baud rate is 115200

---

# Summary

This project validates:

* AXI DMA functionality
* UDP Ethernet communication
* Board-to-board packet transfer
* RF transmission pipeline on RFSoC 4x2
* End-to-end streaming from PL → UDP → RF transmission

Successful execution confirms continuous DMA-to-UDP data transfer between the DU board and RFSoC 4x2 platform.
