---

# GPIO Read Test (Zynq UltraScale+ MPSoC)

This project verifies the functionality of the Processing System (PS) GPIO interface on the Zynq UltraScale+ MPSoC. It reads and reports the status of selected MIO pins connected to onboard peripherals such as buttons, LEDs, MSP430 GPIO lines, PMU inputs, and test points.

The test operates in **read-only mode**, ensuring safe validation without modifying hardware states.

---

## Overview

This application performs the following operations:

* Initializes the PS GPIO controller.
* Configures selected MIO pins as inputs.
* Reads and displays the direction and logic levels of each pin.
* Captures raw register snapshots for debugging.
* Verifies connectivity with onboard peripherals.
* Identifies unconnected (NC) pins without affecting pass/fail status.
* Provides a summarized report of critical signals.

Successful execution confirms proper configuration and connectivity of the PS GPIO subsystem.

---

## Hardware Details

| MIO Pin | Signal Name | Description                  |
| ------- | ----------- | ---------------------------- |
| MIO13   | gpio0[13]   | MSP430_GPIO_PS0 via TXS0108E |
| MIO20   | gpio0[20]   | Not Connected                |
| MIO21   | gpio0[21]   | Not Connected                |
| MIO22   | gpio0[22]   | Push Button SW2              |
| MIO23   | gpio0[23]   | LED DS3                      |
| MIO24   | gpio0[24]   | Not Connected                |
| MIO25   | gpio0[25]   | Not Connected                |
| MIO26   | gpio1[26]   | PMU Input                    |
| MIO27   | gpio1[27]   | Not Connected                |
| MIO28   | gpio1[28]   | Not Connected                |
| MIO29   | gpio1[29]   | Test Point TP25              |
| MIO30   | gpio1[30]   | Test Point TP26              |
| MIO31   | gpio1[31]   | Not Connected                |
| MIO38   | gpio1[38]   | MSP430_GPIO_PS1 via TXS0108E |
| MIO43   | gpio1[43]   | Not Connected                |
| MIO44   | gpio1[44]   | Not Connected                |

---

## Requirements

* AMD Xilinx Vivado
* AMD Xilinx Vitis
* USB-to-Micro-USB cable (UART/JTAG)
* Serial terminal software such as **Tera Term**
* Zynq UltraScale+ MPSoC development board (e.g., XCZU21DR-based platform)
* Exported hardware platform file (`.XSA`)

---

## Steps to Run

### 1. Open Vitis

Launch the **Vitis IDE**.

---

### 2. Import the Project

1. Navigate to **File → Import**.
2. Select **Vitis → Vitis IDE Archive**.
3. Click **Next**.
4. Browse and select:

   ```
   vitis_export_archive.ide
   ```
5. Click **Finish**.

---

### 3. Open the Serial Terminal

Before running the application:

1. Open **Tera Term**.
2. Select the appropriate COM port.
3. Configure the serial settings:

| Parameter    | Value  |
| ------------ | ------ |
| Baud Rate    | 115200 |
| Data Bits    | 8      |
| Parity       | None   |
| Stop Bits    | 1      |
| Flow Control | None   |

4. Connect the board using a USB cable.

---

### 4. Build the Application

In the **Vitis Explorer**:

* Right-click:

  ```
  GPIO_read_test_system
  ```
* Select **Build Project**.

Wait for the build to complete successfully.

---

### 5. Run the Application

* Right-click:

  ```
  GPIO_read_test_system
  ```
* Select:
  **Run As → Launch on Hardware (Single Application Debug)**.

Ensure the FPGA is programmed during launch.

---

## Test Description

### 1. GPIO Controller Initialization

* Initializes the PS GPIO controller using the XGpioPs driver.
* Verifies successful configuration of the peripheral.

---

### 2. Raw Bank Snapshot

* Reads and displays register values directly from the GPIO hardware.
* Provides insight into direction and data registers for debugging.

Registers displayed include:

* DATA_RO (Read-Only Data Registers)
* DIRM (Direction Mode Registers)
* OEN (Output Enable Registers)

---

### 3. Pin Direction Configuration

* Configures all monitored pins as inputs to ensure non-destructive testing.

---

### 4. Individual Pin Read Test

Each pin is evaluated based on its expected behavior:

| Pin Type           | Expected Behavior                             |
| ------------------ | --------------------------------------------- |
| Button (SW2)       | Changes state when pressed                    |
| LED (DS3)          | Reflects hardware state                       |
| MSP430 GPIO        | Expected to read HIGH under normal conditions |
| PMU Input          | Verified for readability                      |
| Test Points        | Accessible for probing                        |
| Not Connected (NC) | Read but excluded from pass/fail criteria     |

---

### 5. Key Pin Summary

A concise summary highlights critical signals:

* Button SW2 (MIO22)
* LED DS3 (MIO23)
* MSP430 GPIO lines (MIO13 and MIO38)
* Test Points TP25 and TP26

---

## Expected Output

```text
==========================================
  GPIO Read Test - xczu21dr
  16 MIO GPIO pins
  Read only - no writes
==========================================
PASS: GPIO controller init

--- Raw Bank Snapshot ---
Bank0 DATA_RO (MIO  0-25): 0xXXXXXXXX
Bank1 DATA_RO (MIO 26-51): 0xXXXXXXXX
Bank0 DIRM: 0xXXXXXXXX  OEN: 0xXXXXXXXX
Bank1 DIRM: 0xXXXXXXXX  OEN: 0xXXXXXXXX

--- Pin Read Results ---
MIO   DIRM    Val  Notes                   Result
----  ------  ---  ----------------------  ------
MIO22 INPUT   1    BUTTON SW2              PASS
MIO23 INPUT   0    LED DS3                 PASS
MIO13 INPUT   1    MSP430_GPIO_PS0         PASS
MIO38 INPUT   1    MSP430_GPIO_PS1         PASS
...

--- Key Pin Summary ---
Button SW2    (MIO22): 1 - press button to verify toggle
LED DS3       (MIO23): 0 (OFF)
MSP430 PS0    (MIO13): 1 HIGH (normal)
MSP430 PS1    (MIO38): 1 HIGH (normal)

==========================================
  GPIO Test: PASS
  NC pins read but excluded from result
  TP25/TP26 readable via test points
==========================================
```

---

## Notes

* This test is **non-destructive** and performs read-only operations.
* Not Connected (NC) pins are excluded from pass/fail evaluation.
* Floating NC pins may produce undefined logic levels.
* Ensure the correct hardware design is exported from Vivado.
* If no output appears:

  * Verify the COM port and baud rate.
  * Confirm USB and power connections.
* If GPIO values appear incorrect:

  * Check board schematics and pin multiplexing.
  * Ensure MIO pins are configured correctly in Vivado.
* The MSP430 GPIO lines should typically read HIGH due to pull-ups.
* Test points TP25 and TP26 can be probed externally for validation.

---

## Source File

* **`gpio_read_test.c`** – Main application containing:

  * GPIO initialization routines
  * Register-level diagnostics
  * Pin configuration and read functions
  * MSP430 and PMU signal verification logic

---

## Test Summary

| Test                           | Result |
| ------------------------------ | ------ |
| GPIO Controller Initialization | PASS   |
| Raw Register Snapshot          | PASS   |
| Pin Direction Configuration    | PASS   |
| Button SW2 Read                | PASS   |
| LED DS3 Read                   | PASS   |
| MSP430 GPIO Verification       | PASS   |
| PMU Input Read                 | PASS   |
| Test Point Accessibility       | PASS   |
| NC Pin Handling                | PASS   |

---

## Conclusion

This project validates the Processing System GPIO subsystem of the Zynq UltraScale+ MPSoC. Successful execution confirms correct MIO configuration, reliable communication with onboard peripherals, and accurate monitoring of critical control and status signals. It serves as an essential diagnostic tool for board bring-up and hardware verification.

---

