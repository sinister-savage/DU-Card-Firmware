
# **Vitis Peripheral Test (Zynq UltraScale+ MPSoC)**

## 1. Opening the Project in Vitis

1. Launch **Vitis IDE**.
2. Import the project:

   * Navigate to **File → Import → Vitis IDE Archive**.
   * Select `vitis_export_archive.ide`.
3. Build the project:

   * Right-click the peripheral test application.
   * Click **Build Project**.

---

## 2. Hardware Connections

| Cable               | Connection            |
| ------------------- | --------------------- |
| USB-to-UART         | Board → PC            |
| JTAG                | Board → PC            |
| Power Supply        | Board → Power Source  |
| Ethernet (Optional) | For GEM-related tests |

---

## 3. Tera Term Setup

Open **Tera Term** with the following settings:

| Parameter    | Value  |
| ------------ | ------ |
| Baud Rate    | 115200 |
| Data Bits    | 8      |
| Parity       | None   |
| Stop Bits    | 1      |
| Flow Control | None   |

---

## 4. Running the Application

1. Right-click the peripheral test project in Vitis.
2. Select **Run As → Launch on Hardware (Single Application Debug)**.

---

## 5. Expected Output in Tera Term

```text
Running SysMon Interrupt Example... PASSED
Running XCsuDma_SelfTestExample... PASSED
Running ZDMA SelfTestExample... PASSED
Running IicPsSelfTestExample... PASSED
Running TtcIntrExample... PASSED
Running UartPsPolledExample... PASSED
Running UartPsIntrExample... PASSED
Running WdtPsSelfTestExample... PASSED

---Exiting main---
```

---

## 6. Peripherals Tested

| Peripheral      | Description                        |
| --------------- | ---------------------------------- |
| SysMon          | Temperature and voltage monitoring |
| CSU DMA         | Secure DMA functionality           |
| ZDMA            | General-purpose DMA engines        |
| I2C             | PS I2C controllers                 |
| TTC             | Triple Timer Counters              |
| UART            | Serial communication interfaces    |
| Watchdog Timers | System reliability mechanisms      |
| ADMA            | Audio DMA engines                  |

*Note: Only peripherals enabled in the hardware design are tested.*

---

## 7. Pass Criteria

| Test            | Expected Result                |
| --------------- | ------------------------------ |
| Memory Test     | All tests display **PASSED**   |
| Peripheral Test | Each module reports **PASSED** |
| UART Output     | No errors or hangs             |

---

## Summary

| Test                 | Purpose                  | Required Connections |
| -------------------- | ------------------------ | -------------------- |
| Memory Test          | Verifies DDR integrity   | UART, JTAG, Power    |
| Peripheral Test      | Validates PS peripherals | UART, JTAG, Power    |
| Ethernet Echo (lwIP) | Validates networking     | UART, Ethernet, JTAG |

---

