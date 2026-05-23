---

# QSPI Flash Communication Test (Zynq UltraScale+ MPSoC)

This project verifies the functionality of the Processing System (PS) QSPI controller on the Zynq UltraScale+ MPSoC. It confirms communication with the onboard Micron MT25QU02G QSPI flash and validates its configuration, status, and memory accessibility.

---

## Overview

This test performs the following operations:

* Initializes the PS QSPI controller.
* Reads and verifies the JEDEC ID of the flash memory.
* Checks the Flag Status Register for errors.
* Reads the Non-Volatile Configuration Register (NVCFG).
* Performs a non-destructive read of flash memory.
* Verifies the presence of a valid boot image.

Successful execution confirms that the QSPI subsystem and connected flash memory are functioning correctly.

---

## Hardware Details

| Component       | Specification                     | Description               |
| --------------- | --------------------------------- | ------------------------- |
| SoC             | Zynq UltraScale+ MPSoC (XCZU21DR) | Processing System         |
| QSPI Controller | PSU QSPI (MIO 0–12)               | PS-based QSPI Interface   |
| Flash Device    | MT25QU02GCBB8E12                  | Micron Quad-SPI NOR Flash |
| Manufacturer ID | 0x20                              | Micron Technology         |
| Memory Type     | 0xBB                              | MT25QU Series (1.8V)      |
| Capacity        | 0x22                              | 2 Gb per die              |
| Configuration   | Dual Parallel x4                  | Two stacked flash devices |
| Total Capacity  | 512 MB                            | Combined storage          |

---

## Requirements

* Xilinx Vivado 2019.2
* Xilinx Vitis 2019.2
* Standalone Board Support Package (BSP)
* Tera Term or any serial terminal
* USB to Micro-USB cable
* Zynq UltraScale+ MPSoC development board
* Exported hardware platform file (`.XSA`)
* Vitis IDE archive (`vitis_export_archive.ide`)

---

## Steps to Run

### 1. Open Vitis

* Launch the **Vitis IDE**.
* Select the desired workspace.

---

### 2. Import the Project

* Navigate to:
  **File → Import**
* Select:
  **Vitis → Vitis IDE Archive**
* Click **Next**.
* Browse and select:
  `vitis_export_archive.ide`
* Click **Finish**.

---

### 3. Open Serial Terminal

Before running the application:

* Open **Tera Term** or **PuTTY**.
* Select the correct COM port.
* Configure the serial settings:

| Parameter    | Value  |
| ------------ | ------ |
| Baud Rate    | 115200 |
| Data Bits    | 8      |
| Parity       | None   |
| Stop Bits    | 1      |
| Flow Control | None   |

* Connect the board using a USB-to-Micro-USB cable.

---

### 4. Build the Application

In **Vitis Explorer**:

* Right-click on:

  ```
  QSPI_du_test_system
  ```
* Select:
  **Build Project**

Wait for the build to complete successfully.

---

### 5. Run the Application

* Right-click:

  ```
  QSPI_du_test_system
  ```
* Select:
  **Run As → Launch on Hardware (Single Application Debug)**

Ensure the FPGA is programmed during launch. The output will appear on the serial terminal.

---

## Test Description

### 1. QSPI Controller Initialization

* Initializes the PS QSPI peripheral using the `xqspipsu` driver.
* Configures SPI Mode 0.
* Sets the QSPI clock prescaler.
* Selects the appropriate chip select.

---

### 2. JEDEC ID Read Test

* Issues command `0x9F` to read the JEDEC ID.
* Confirms the presence of the Micron MT25QU02G flash.

Expected Values:

| Field           | Value |
| --------------- | ----- |
| Manufacturer ID | 0x20  |
| Memory Type     | 0xBB  |
| Capacity        | 0x22  |

---

### 3. Flag Status Register Test

* Reads the Micron-specific Flag Status Register (`0x70`).
* Verifies that the flash is ready and free from errors.

| Bit | Description       |
| --- | ----------------- |
| 7   | Ready/Busy Status |
| 5   | Erase Error       |
| 4   | Program Error     |
| 3   | VPP Error         |
| 1   | Protection Error  |

---

### 4. Non-Volatile Configuration Register Test

* Reads the NVCFG register (`0xB5`).
* Displays address mode, dummy cycles, XIP mode, and drive strength.
* A value of `0xFFFF` indicates factory default settings.

---

### 5. Flash Data Read Test

* Performs a non-destructive read of the first 64 bytes from address `0x00000000`.
* Uses 4-byte addressing and a fast-read command.
* Confirms proper data-path operation.

---

### 6. Boot Header Verification

* Reads data at offset `0x24`.
* Checks for the Zynq MP boot header magic word `0xAA995566`.
* Determines whether a valid boot image is present.

---

## Expected Output

```text
Xilinx Zynq MP First Stage Boot Loader
Release 2019.2

==========================================
  QSPI Flash Test - xczu21dr
  U27: MT25QU02GCBB8E12 (Micron 2Gb)
  Mode: Single CS (CS_LOWER) - SPI x1
==========================================

--- Test 1: JEDEC ID ---
JEDEC ID: 0x20 0xBB 0x22
Manufacturer : Micron (PASS)
Memory type  : MT25QU - 1.8V (PASS)
Capacity     : 2Gb = 256MB per die (PASS)

--- Test 2: Flag Status Register ---
Flag status: PASS

--- Test 3: Non-Volatile Config Register ---
NVCFG read: PASS

--- Test 4: Flash Data Read ---
Flash read: PASS

--- Test 5: Boot Image Check ---
INFO: Unknown content at boot offset

==========================================
  QSPI Test: PASS
==========================================
```

---

## Flash Command Summary

| Command            | Opcode | Description                         |
| ------------------ | ------ | ----------------------------------- |
| READ ID            | 0x9F   | Read JEDEC ID                       |
| READ STATUS        | 0x05   | Read Status Register                |
| READ FLAG STATUS   | 0x70   | Micron Flag Status Register         |
| READ NVCFG         | 0xB5   | Non-Volatile Configuration Register |
| READ (3-byte)      | 0x03   | Slow Read                           |
| FAST READ (3-byte) | 0x0B   | Fast Read                           |
| READ (4-byte)      | 0x13   | 4-Byte Address Read                 |
| FAST READ (4-byte) | 0x0C   | 4-Byte Fast Read                    |

---

## Test Summary

| Test                           | Result |
| ------------------------------ | ------ |
| QSPI Controller Initialization | PASS   |
| JEDEC ID Verification          | PASS   |
| Flag Status Register Check     | PASS   |
| NVCFG Register Read            | PASS   |
| Flash Memory Read              | PASS   |
| Boot Header Verification       | PASS   |

---

## Troubleshooting

| Issue                                      | Possible Cause                      | Solution                      |
| ------------------------------------------ | ----------------------------------- | ----------------------------- |
| Undefined reference to `XQspiPsu_SelfTest` | BSP does not include implementation | Comment out the function      |
| Incorrect JEDEC ID                         | Hardware configuration error        | Verify MIO settings in Vivado |
| Flash read failure                         | Incorrect addressing mode           | Use 4-byte addressing         |
| All data reads as `0xFF`                   | Flash is erased                     | Program a boot image          |
| No UART output                             | Incorrect serial settings           | Verify COM port and baud rate |
| Build errors in Vitis                      | BSP mismatch                        | Regenerate BSP                |

---

## Conclusion

This project validates the complete QSPI subsystem of the Zynq UltraScale+ MPSoC. Successful execution confirms reliable communication with the Micron MT25QU02G flash memory, proper controller configuration, and correct detection of boot data.

---