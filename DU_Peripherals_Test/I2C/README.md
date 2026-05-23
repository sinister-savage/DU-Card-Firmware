---

# I2C Communication Test (Zynq UltraScale+ MPSoC)

This project verifies the functionality of the PS I2C controller on the Zynq UltraScale+ MPSoC. It confirms communication with onboard peripherals, including a GPIO expander and an I2C multiplexer, and identifies downstream devices connected through the mux.

---

## Overview

This test performs the following operations:

* Initializes the PS I2C controller.
* Conducts a controller self-test.
* Communicates with the TCA6416A GPIO expander.
* Scans and configures the PCA9544A I2C multiplexer.
* Detects devices on each mux channel.
* Reads registers from downstream power management devices.

Successful execution confirms that the I2C subsystem and connected peripherals are functioning correctly.

---

## Hardware Details

| Component      | Address          | Description               |
| -------------- | ---------------- | ------------------------- |
| I2C Controller | I2C0 (MIO 14–15) | Processing System I2C     |
| TCA6416A (U5)  | 0x20             | 16-bit GPIO Expander      |
| PCA9544A (U15) | 0x75             | 4-Channel I2C Multiplexer |

---

## Requirements

* Xilinx Vivado (for hardware design export)
* Xilinx Vitis (same or compatible version used to create the project)
* Tera Term or any serial terminal
* USB to Micro-USB cable
* Zynq UltraScale+ MPSoC development board
* Exported hardware platform file (.XSA)

---

## Steps to Run

### 1. Open Vitis

* Launch the **Vitis IDE**.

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

* Open **Tera Term**.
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

* In **Vitis Explorer**:

  * Right-click on:
    `i2c_test_system`
  * Click:
    **Build Project**

Wait for the build to complete successfully.

---

### 5. Run the Application

* Right-click:
  `i2c_test_system`
* Select:
  **Run As → Launch on Hardware (Single Application Debug)**

Ensure the FPGA is programmed during launch.

---

## Test Description

### 1. I2C Controller Initialization

* Initializes the I2C peripheral.
* Performs a self-test.
* Configures the clock to **100 kHz**.

### 2. Bus Scan

* Scans all valid 7-bit I2C addresses.
* Detects active devices on the bus.

### 3. TCA6416A GPIO Expander Test

* Reads all internal registers:

  * Input Ports
  * Output Ports
  * Polarity Inversion Registers
  * Configuration Registers
* Displays pin directions and logic levels.
* Operates in **read-only mode** to prevent unintended hardware changes.

### 4. PCA9544A I2C Multiplexer Test

* Reads the current mux state.
* Selects each of the four channels.
* Verifies channel selection via readback.
* Scans each channel for connected devices.
* Restores the original mux configuration.

### 5. Downstream Device Identification

* Reads registers from devices behind the multiplexer.
* Identifies power monitoring and management ICs such as:

  * INA226
  * INA3221
  * PMBus-compatible regulators and sequencers.

---

## Expected Output

```text
==========================================
  I2C Test - xczu21dr
  I2C0 on MIO 14-15
  U5  = TCA6416A at 0x20
  U15 = PCA9544A at 0x75
==========================================

PASS: I2C controller init

==========================================
  U5 - TCA6416A 16-bit GPIO Expander
  Address: 0x20  READ ONLY
==========================================
Input Port 0 (reg 0x00): 0xXX
Input Port 1 (reg 0x01): 0xXX
...
PASS: TCA6416A readable

==========================================
  U15 - PCA9544A 4-Channel I2C Mux
  Address: 0x75
==========================================
Current mux state: 0x00 (no channel selected)

--- Channel 0 ---
Mux readback: 0x04 - channel 0 enabled
Channel 0: X device(s) visible

--- Channel 1 ---
Channel 1: empty

--- Channel 2 ---
Channel 2: X device(s) visible

--- Channel 3 ---
Channel 3: empty

PASS: PCA9544A scan complete

==========================================
  Downstream Device Register Read Test
==========================================
0x40 reg[0xFF] = 0x2260 -> INA226 power monitor
...

PASS: downstream device read test complete

==========================================
  I2C Test Complete
==========================================
```

---

## Downstream Device Summary

| Channel   | Devices Detected | Likely Components                      |
| --------- | ---------------- | -------------------------------------- |
| Channel 0 | Multiple         | INA226 / INA3221 Power Monitors        |
| Channel 1 | None             | —                                      |
| Channel 2 | Multiple         | PMBus Controllers, Regulators, Sensors |
| Channel 3 | None             | —                                      |

---

## Notes

* **Do not write to the TCA6416A** without confirming the schematic, as its pins may control resets or power rails.
* Ensure correct pull-up resistors are present on SDA and SCL.
* If no output appears:

  * Verify the COM port and baud rate.
  * Confirm USB connections.
* If devices are not detected:

  * Check board schematics and power rails.
* If the build fails:

  * Clean and rebuild the project.
* Ensure the hardware platform (.XSA) matches the Vivado design.

---

## Source File

* `i2c_test.c` – Main application containing:

  * I2C initialization routines
  * Bus scanner
  * TCA6416A test functions
  * PCA9544A multiplexer test
  * Downstream device identification logic

---

## Test Summary

| Test                           | Result |
| ------------------------------ | ------ |
| I2C Controller Initialization  | PASS   |
| Controller Self-Test           | PASS   |
| TCA6416A Readability           | PASS   |
| PCA9544A Channel Selection     | PASS   |
| PCA9544A Readback Verification | PASS   |
| Bus Scanning                   | PASS   |
| Downstream Device Detection    | PASS   |
| Register Read Verification     | PASS   |

---

## Conclusion

This project validates the complete I2C subsystem of the Zynq UltraScale+ MPSoC. Successful execution confirms reliable communication with onboard peripherals, proper mux operation, and correct detection of downstream power management devices.

---

