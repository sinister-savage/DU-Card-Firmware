# **: Vitis Memory Test (Zynq UltraScale+ MPSoC)**

## 1. Opening the Project in Vitis

1. Launch **Vitis IDE**.
2. Import the project:

   * Go to **File → Import**.
   * Select **Vitis → Vitis IDE Archive**.
   * Click **Next** and select `vitis_export_archive.ide`.
   * Click **Finish**.
3. Build the project:

   * Right-click the memory test application.
   * Select **Build Project**.

---

## 2. Hardware Connections

| Cable        | Connection                     |
| ------------ | ------------------------------ |
| USB-to-UART  | Board → PC (for serial output) |
| JTAG         | Board → PC                     |
| Power Supply | Board → Power Source           |

No Ethernet connection is required for this test.

---

## 3. Tera Term Setup

Open **Tera Term** before running the application.

| Parameter    | Value  |
| ------------ | ------ |
| Baud Rate    | 115200 |
| Data Bits    | 8      |
| Parity       | None   |
| Stop Bits    | 1      |
| Flow Control | None   |

Select the correct COM port.

---

## 4. Running the Application

1. In Vitis, right-click the memory test project.
2. Select **Run As → Launch on Hardware (Single Application Debug)**.

---

## 5. Expected Output in Tera Term

```text
--Starting Memory Test Application--
NOTE: This application runs with D-Cache disabled.

Testing memory region: psu_ddr_0_MEM_0
    Memory Controller: psu_ddr_0
    Base Address: 0x00000000
    Size: <device dependent>
    32-bit test: PASSED!
    16-bit test: PASSED!
    8-bit test: PASSED!

Testing memory region: psu_ddr_1_MEM_0
    Memory Controller: psu_ddr_1
    Base Address: 0x800000000
    Size: <device dependent>
    32-bit test: PASSED!
    16-bit test: PASSED!
    8-bit test: PASSED!

--Memory Test Application Complete--
```

---

## 6. Test Coverage

| Component        | Description                              |
| ---------------- | ---------------------------------------- |
| DDR Controllers  | Validates both DDR channels              |
| Data Bus         | Tests 8-bit, 16-bit, and 32-bit accesses |
| Address Bus      | Detects addressing faults                |
| Memory Integrity | Confirms read/write reliability          |

---
