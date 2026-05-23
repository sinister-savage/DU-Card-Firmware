# UART Loopback Test (Zynq UltraScale+)

This project verifies the PS UART functionality using an internal loopback test on the ARM Cortex-A53.

---

## Requirements

- Xilinx Vitis (same or compatible version used to create the project)
- Tera Term (or any serial terminal)
- USB to Micro-USB cable (connected to the DU board UART port)

---

## Steps to Run

### 1. Open Vitis
- Launch Vitis IDE

---

### 2. Import the Project
- Go to:
  File → Import
- Select:
  Vitis → Vitis IDE Archive
- Click Next
- Browse and select:
  vitis_export_archive.ide
- Click Finish

---

### 3. Open Serial Terminal (IMPORTANT)

Before running the code:

- Open Tera Term
- Select the correct COM port
- Set:
  Baud Rate: 115200  
  Data: 8 bit  
  Parity: None  
  Stop bits: 1  

- Connect the board via USB to Micro-USB

---

### 4. Build the Application

- In Vitis Explorer:
  - Right-click on:
    uart_du_test_system
  - Click:
    Build Project

Wait until build completes successfully.

---

### 5. Run the Application

- Right-click:
  uart_du_test_system
- Select:
  Run As → Launch on Hardware (Single Application Debug)

---

## Expected Output

In Tera Term, you should see:

=== UART Test Start ===  
PASS: UART loopback OK  
=== UART Test End ===  

---

## Notes

- If no output is seen:
  - Check COM port selection
  - Ensure baud rate is 115200
  - Make sure the correct USB port is connected

- If build fails:
  - Rebuild the project

- If hardware does not run:
  - Ensure FPGA is programmed during launch

---

## Summary

This test confirms:
- UART initialization
- TX/RX functionality
- Internal loopback correctness

Successful execution indicates that the UART peripheral is working correctly.