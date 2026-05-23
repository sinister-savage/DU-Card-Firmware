---

# DDR4 Memory Test (Zynq UltraScale+)

This project verifies the DDR4 memory functionality on the PS (Processing System) by running multiple memory integrity tests on both low and high address regions.

---

## Requirements

* Xilinx Vitis (same or compatible version used to create the project)
* Tera Term (or any serial terminal)
* USB to Micro-USB cable (connected to the DU board UART port)

---

## Steps to Run

### 1. Open Vitis

* Launch Vitis IDE

---

### 2. Import the Project

* Go to:
  File → Import
* Select:
  Vitis → Vitis IDE Archive
* Click Next
* Browse and select:
  vitis_export_archive.ide
* Click Finish

---

### 3. Open Serial Terminal (IMPORTANT)

Before running the code:

* Open Tera Term

* Select the correct COM port

* Set:
  Baud Rate: 115200
  Data: 8 bit
  Parity: None
  Stop bits: 1

* Connect the board via USB to Micro-USB

---

### 4. Build the Application

* In Vitis Explorer:

  * Right-click on:
    DDR4_du_test_system
  * Click:
    Build Project

Wait until build completes successfully.

---

### 5. Run the Application

* Right-click:
  DDR4_du_test_system
* Select:
  Run As → Launch on Hardware (Single Application Debug)

---

## Expected Output

In Tera Term, you should see something like:

```
================================================
  DDR4 Memory Test - xczu21dr
  DDR4-2133P, 64-bit bus, 4GB total
================================================

--- DDR4 Low Region: base=0x00100000 size=64MB ---
  [Alternating 1010] 0xAAAAAAAA ... PASS
  [Alternating 0101] 0x55555555 ... PASS
  [All ones        ] 0xFFFFFFFF ... PASS
  [All zeros       ] 0x00000000 ... PASS
  [Walking marker  ] 0xDEADBEEF ... PASS
  [Incrementing    ] 0x12345678 ... PASS
  [Address uniqueness    ] ... PASS
  [Walking ones          ] ... PASS
--- DDR4 Low Region: OVERALL PASS ---

--- DDR4 High Region: base=0x800000000 size=64MB ---
  ...
--- DDR4 High Region: OVERALL PASS ---

================================================
  DDR4 Test Final Result: PASS
================================================
```

---

## Notes

* The test covers:

  * Low DDR region (below 4GB)
  * High DDR region (above 4GB, requires 64-bit addressing)

* Multiple test patterns are used to detect:

  * Data bus faults
  * Address line issues
  * Bit-level errors

* If no output is seen:

  * Check COM port selection
  * Ensure baud rate is 115200
  * Verify USB connection

* If build fails:

  * Rebuild the project

* If hardware does not run:

  * Ensure FPGA is programmed during launch

* Warning:

  ```
  PMU-FW is not running
  ```

  can be ignored for this test.

---

## Summary

This test confirms:

* DDR4 initialization
* Read/write integrity
* Address mapping (low + high memory)
* Data bus reliability

Successful execution indicates that the DDR4 memory subsystem is working correctly.
