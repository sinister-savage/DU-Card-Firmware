---

# lwIP TCP Echo Server – Zynq UltraScale+ MPSoC

This guide explains how to run and verify the lwIP TCP Echo Server on a Zynq UltraScale+ MPSoC using Vitis.

---

## 1. Opening the Project in Vitis

1. Launch **Vitis IDE**.
2. Import the project:

   * Go to **File → Import**.
   * Select **Vitis → Vitis IDE Archive**.
   * Click **Next**.
   * Browse and select `vitis_export_archive.ide`.
   * Click **Finish**.
3. Ensure the BSP includes the **lwIP** library:

   * Right-click the **BSP** → **Modify BSP Settings**.
   * Confirm that **lwIP** is enabled.
4. Build the project:

   * Right-click the application project.
   * Select **Build Project**.

---

## 2. Hardware Connections

Connect the following cables before running the application:

| Cable              | Connection                     |
| ------------------ | ------------------------------ |
| USB-to-UART        | Board → PC (for serial output) |
| Ethernet Cable     | Board → PC or Network Switch   |
| Power Supply       | Board → Power Source           |

---

## 3. Configure Static IP on the Host PC

Set a static IP address on your computer.

**Steps (Windows):**

1. Open **Control Panel → Network and Sharing Center**.
2. Click **Change Adapter Settings**.
3. Right-click **Ethernet** → **Properties**.
4. Select **Internet Protocol Version 4 (IPv4)** → **Properties**.
5. Enter the following:

| Parameter       | Value                  |
| --------------- | ---------------------- |
| IP Address      | 192.168.1.100          |
| Subnet Mask     | 255.255.255.0          |
| Default Gateway | 192.168.1.1 (optional) |

Click **OK** to apply the settings.

---

## 4. Set Up Tera Term

1. Open **Tera Term**.
2. Select the correct **COM** port.
3. Configure the serial settings:

| Parameter    | Value  |
| ------------ | ------ |
| Baud Rate    | 115200 |
| Data Bits    | 8      |
| Parity       | None   |
| Stop Bits    | 1      |
| Flow Control | None   |

Keep Tera Term open before running the application.

---

## 5. Run the Application

1. In Vitis, right-click the application project.
2. Select **Run As → Launch on Hardware (Single Application Debug)**.
3. Ensure the FPGA is programmed during launch.

---

## 6. Expected Output in Tera Term

```text
Xilinx Zynq MP First Stage Boot Loader
Release 2019.2
PMU-FW is not running, certain applications may not be supported.

-----lwIP TCP echo server------
TCP packets sent to port 6001 will be echoed back
Start PHY autonegotiation
Waiting for PHY to complete autonegotiation.
autonegotiation complete
link speed for phy address 12: 100
Board IP: 192.168.1.10
Netmask : 255.255.255.0
Gateway : 192.168.1.1
TCP echo server started @ port 7
```

This confirms that the Ethernet interface and lwIP stack are functioning correctly.

---

## 7. Test the Echo Server Using PowerShell

Open **Windows PowerShell** and run:

```powershell
Test-NetConnection 192.168.1.10 -Port 7
```

### Expected Output

```text
ComputerName     : 192.168.1.10
RemoteAddress    : 192.168.1.10
RemotePort       : 7
InterfaceAlias   : Ethernet
SourceAddress    : 192.168.1.100
TcpTestSucceeded : True
```

This confirms successful TCP communication with the board.

---

## 8. Optional Interactive Test

To verify data echo functionality:

```powershell
telnet 192.168.1.10 7
```

Type any text—the same text will be echoed back.

---

## Summary

| Item       | Value         |
| ---------- | ------------- |
| Board IP   | 192.168.1.10  |
| Host PC IP | 192.168.1.100 |
| Netmask    | 255.255.255.0 |
| TCP Port   | 7             |
| Baud Rate  | 115200        |

---

This confirms successful operation of the Ethernet subsystem and lwIP TCP Echo Server.
