## Memory Technologies: Flash, SRAM, DRAM, and EEPROM


Embedded and cyber-physical systems combine several memory technologies, each chosen for a different trade-off among speed, density, volatility, endurance, power, and cost. **SRAM** provides fast, deterministic working memory. **DRAM** provides cheap, dense working memory for capable processors. **Flash** holds firmware and bulk data. **EEPROM** holds small, frequently updated configuration and calibration values. This reference covers the physics, architecture, electrical behavior, programming model, reliability, and selection criteria of each.

---

### Role of Memory in Embedded and CPS Hardware

A typical microcontroller (MCU) or application processor organizes memory as a hierarchy. Closer to the CPU, memory is faster, smaller, and more expensive per bit.

- **CPU registers:** the fastest storage, only a few dozen words.
- **Caches and tightly coupled memory (TCM):** small on-chip SRAM with very low, fixed latency.
- **On-chip main SRAM:** holds stack, heap, global variables, and DMA buffers.
- **On-chip flash:** holds program code and constants, often executed in place (XIP).
- **External memory:** QSPI NOR, SDRAM/DDR/LPDDR, SPI SRAM, NAND, eMMC, and I²C/SPI EEPROM.

**Key Points**

- **Volatile memory** (SRAM, DRAM) loses its contents when power is removed. **Non-volatile memory** (Flash, EEPROM) retains data without power.
- The design question for each datum is how often it is written, how fast it must be accessed, how long it must survive, and what happens if power fails mid-write.
- In Industry 4.0 devices, firmware updates over the air (OTA), local data logging, edge analytics, and functional-safety diagnostics all stress the memory subsystem.

---

### Memory Taxonomy

```mermaid
flowchart TD
    M["Semiconductor Memory"] --> V["Volatile"]
    M --> N["Non-Volatile"]
    V --> SRAM["SRAM: 6T latch cell"]
    V --> DRAM["DRAM: 1T1C cell, needs refresh"]
    DRAM --> SDRAM["SDRAM / DDR / LPDDR"]
    DRAM --> PSRAM["PSRAM: DRAM core with SRAM-style interface"]
    N --> FL["Flash: block erase"]
    N --> EE["EEPROM: byte erase"]
    N --> EM["Emerging: FRAM, MRAM, ReRAM, PCM"]
    FL --> NOR["NOR: random read, XIP"]
    FL --> NAND["NAND: page program, high density"]
```

---

### Key Memory Metrics

| Metric | Meaning |
| --- | --- |
| Access latency | Time from address to valid data. Random-access time and burst throughput can differ greatly. |
| Bandwidth | Sustained data rate, in MB/s or GB/s. |
| Endurance | Number of program/erase (P/E) cycles before cells become unreliable. |
| Retention | Time data remains valid without power, specified at a temperature. |
| Density / cost per bit | Driven by cell area, expressed in units of $F^2$ where $F$ is the minimum feature size. |
| Write granularity | Smallest unit that can be written (bit, byte, page). |
| Erase granularity | Smallest unit that can be erased (none, byte, sector, block). |
| Power | Dynamic (access), static (leakage), refresh, and standby-retention power. |

---

### SRAM (Static Random-Access Memory)

#### Cell Structure

The standard SRAM cell is the **6T cell**. Two cross-coupled CMOS inverters (4 transistors) form a bistable latch that holds one bit indefinitely while powered. Two NMOS access transistors (M5, M6) connect the latch storage nodes Q and Q-bar to the complementary bit lines BL and BL-bar. Both access transistors are gated by the word line (WL).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" font-family="sans-serif" font-size="13">
<title>6T SRAM Cell Schematic (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">6T SRAM Cell (svg_diagram)</text>
<line x1="40" y1="50" x2="600" y2="50" stroke="currentColor" stroke-width="2" />
<text x="40" y="42" fill="currentColor">WL (Word Line)</text>
<line x1="60" y1="80" x2="60" y2="330" stroke="currentColor" stroke-width="2" />
<text x="60" y="350" text-anchor="middle" fill="currentColor">BL</text>
<line x1="580" y1="80" x2="580" y2="330" stroke="currentColor" stroke-width="2" />
<text x="580" y="350" text-anchor="middle" fill="currentColor">BL-bar</text>
<line x1="60" y1="170" x2="100" y2="170" stroke="currentColor" stroke-width="2" />
<rect x="100" y="150" width="50" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="125" y="175" text-anchor="middle" fill="currentColor">M5</text>
<line x1="150" y1="170" x2="200" y2="170" stroke="currentColor" stroke-width="2" />
<line x1="125" y1="50" x2="125" y2="150" stroke="currentColor" stroke-width="2" />
<polygon points="380,140 380,200 320,170" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="315" cy="170" r="5" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="310" y1="170" x2="200" y2="170" stroke="currentColor" stroke-width="2" />
<line x1="440" y1="170" x2="380" y2="170" stroke="currentColor" stroke-width="2" />
<text x="350" y="132" text-anchor="middle" fill="currentColor">Inv 1</text>
<polygon points="260,240 260,300 320,270" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="325" cy="270" r="5" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="330" y1="270" x2="440" y2="270" stroke="currentColor" stroke-width="2" />
<line x1="200" y1="270" x2="260" y2="270" stroke="currentColor" stroke-width="2" />
<text x="290" y="322" text-anchor="middle" fill="currentColor">Inv 2</text>
<line x1="200" y1="170" x2="200" y2="270" stroke="currentColor" stroke-width="2" />
<line x1="440" y1="170" x2="440" y2="270" stroke="currentColor" stroke-width="2" />
<circle cx="200" cy="170" r="3" fill="currentColor" />
<circle cx="440" cy="270" r="3" fill="currentColor" />
<text x="188" y="160" text-anchor="end" fill="currentColor">Q</text>
<text x="450" y="215" fill="currentColor">Q-bar</text>
<line x1="440" y1="270" x2="470" y2="270" stroke="currentColor" stroke-width="2" />
<rect x="470" y="250" width="50" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="495" y="275" text-anchor="middle" fill="currentColor">M6</text>
<line x1="520" y1="270" x2="580" y2="270" stroke="currentColor" stroke-width="2" />
<line x1="495" y1="50" x2="495" y2="250" stroke="currentColor" stroke-width="2" />
<text x="320" y="372" text-anchor="middle" font-size="11" fill="currentColor">Two cross-coupled inverters plus two access transistors (M5, M6)</text>
</svg>

#### Operation

- **Read:** BL and BL-bar are precharged (commonly to $V_{DD}$). WL is asserted, and the side storing 0 slowly discharges its bit line through the access and pull-down transistors. A sense amplifier detects the small differential and amplifies it to a full logic level. The read is non-destructive.
- **Write:** The write driver forces BL and BL-bar to complementary values, and WL is asserted. The access transistor must overpower the pull-up PMOS holding the opposite value, which is why transistor sizing ratios matter (write ability versus read stability).
- **Hold:** No refresh is required. Power is consumed only by leakage.

#### Characteristics

- **Latency:** typically sub-nanosecond to a few nanoseconds on-chip, and **fixed**, which makes SRAM the preferred medium for deterministic real-time code paths.
- **Density:** a 6T cell occupies roughly 120 to 150 $F^2$ (approximate), making SRAM the least dense and most expensive per bit of the four technologies. On-chip capacities are therefore typically kilobytes to a few megabytes in MCUs.
- **Power:** dynamic power on access, plus static leakage that grows at smaller process nodes and higher temperature. Many MCUs support **retention modes** that keep SRAM powered at a reduced voltage while the rest of the chip sleeps.
- **Static noise margin (SNM):** the maximum noise voltage the cell tolerates without flipping. It shrinks at low supply voltages, limiting minimum operating voltage ($V_{min}$).
- **Soft errors:** single-event upsets (SEUs) caused by radiation can flip a bit. Safety-relevant designs add parity or **SECDED ECC** (single-error correct, double-error detect).

#### Forms Found in Embedded Systems

| Form | Description |
| --- | --- |
| On-chip main SRAM | Stack, heap, `.data`, `.bss`, DMA buffers. |
| Cache / TCM | Cortex-M7 style ITCM/DTCM provide zero-wait-state, deterministic access. |
| Backup SRAM | Kept alive from a battery or VBAT pin together with the RTC, for small retained state. |
| External parallel SRAM | Asynchronous SRAM over a static memory controller bus. |
| SPI/QSPI SRAM | Serial SRAM (for example, 1 Mbit parts such as the Microchip 23LC1024), useful for adding buffers with few pins. |

#### Security Notes

- SRAM contents can persist briefly after power-off, especially when cold. This is called data remanence.
- The random power-up state of SRAM cells is used to build **SRAM PUFs** (physically unclonable functions) for device-unique keys.

---

### DRAM (Dynamic Random-Access Memory)

#### Cell Structure

A DRAM cell is **1T1C**: one access transistor and one storage capacitor ($C_s$, on the order of tens of femtofarads). The bit is the presence or absence of charge on the capacitor. Modern cells occupy roughly 6 $F^2$, far denser than SRAM.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 320" width="520" height="320" role="img" font-family="sans-serif" font-size="13">
<title>DRAM 1T1C Cell (svg_diagram)</title>
<text x="260" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">DRAM 1T1C Cell (svg_diagram)</text>
<line x1="150" y1="60" x2="340" y2="60" stroke="currentColor" stroke-width="2" />
<text x="150" y="52" fill="currentColor">Word Line (WL)</text>
<line x1="80" y1="90" x2="80" y2="280" stroke="currentColor" stroke-width="2" />
<text x="80" y="80" text-anchor="middle" font-size="11" fill="currentColor">to sense amp</text>
<text x="80" y="300" text-anchor="middle" fill="currentColor">Bit Line (BL)</text>
<line x1="80" y1="165" x2="200" y2="165" stroke="currentColor" stroke-width="2" />
<circle cx="80" cy="165" r="3" fill="currentColor" />
<rect x="200" y="140" width="60" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="230" y="161" text-anchor="middle" fill="currentColor">Access</text>
<text x="230" y="177" text-anchor="middle" fill="currentColor">FET</text>
<line x1="230" y1="60" x2="230" y2="140" stroke="currentColor" stroke-width="2" />
<line x1="260" y1="165" x2="330" y2="165" stroke="currentColor" stroke-width="2" />
<text x="340" y="158" fill="currentColor">Storage node</text>
<line x1="330" y1="165" x2="330" y2="200" stroke="currentColor" stroke-width="2" />
<line x1="305" y1="200" x2="355" y2="200" stroke="currentColor" stroke-width="3" />
<line x1="305" y1="215" x2="355" y2="215" stroke="currentColor" stroke-width="3" />
<text x="365" y="212" fill="currentColor">Storage capacitor Cs</text>
<line x1="330" y1="215" x2="330" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="305" y1="250" x2="355" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="315" y1="258" x2="345" y2="258" stroke="currentColor" stroke-width="2" />
<line x1="325" y1="266" x2="335" y2="266" stroke="currentColor" stroke-width="2" />
<text x="300" y="300" text-anchor="middle" font-size="11" fill="currentColor">One transistor plus one capacitor</text>
</svg>

#### Operation

1. **Precharge:** the bit line is equalized to about $V_{DD}/2$.
2. **Activate (RAS):** the row address selects a word line. All cells in that row dump their charge onto their bit lines (**charge sharing**), and the sense amplifiers detect the tiny voltage change and amplify it. The whole row is now latched in the **row buffer**.
3. **Read/Write (CAS):** the column address selects data from the row buffer. Write commands overwrite the row-buffer value.
4. **Restore and precharge:** because reading is **destructive**, the sense amplifiers write the values back into the cells before the row is closed.

The bit-line voltage swing during charge sharing is:

$$\Delta V = \frac{V_{DD}}{2}\cdot\frac{C_s}{C_s + C_{BL}}$$

Since $C_{BL} \gg C_s$, the swing is only tens to a few hundred millivolts, which is why sense amplifiers are essential.

#### Refresh

The capacitor leaks, so every row must be rewritten periodically. The standard retention window is **64 ms** at normal temperature. JEDEC DDR3/DDR4 devices typically use 32 ms (double refresh rate) above about 85 °C, and LPDDR devices often adjust refresh by temperature.

For a device with 8192 refresh commands per 64 ms, the average refresh interval is:

$$t_{REFI} = \frac{64\,\text{ms}}{8192} \approx 7.8\,\mu\text{s}$$

Each refresh command blocks a bank or the device for $t_{RFC}$. For an 8 Gb DDR4 device, $t_{RFC}$ is around 350 ns, so the refresh overhead is approximately:

$$\frac{t_{RFC}}{t_{REFI}} = \frac{350\,\text{ns}}{7800\,\text{ns}} \approx 4.5\%$$

**Self-refresh** mode lets the DRAM refresh itself while the controller and clock are off, which is used in system sleep states.

#### Organization and Timing

- DRAM is organized as **banks**, each a 2-D array of rows and columns. Row and column addresses are **multiplexed** on the same pins to save pin count.
- Key timing parameters: $t_{RCD}$ (row-to-column delay), CL or $t_{CAS}$ (column access latency), $t_{RP}$ (precharge time), $t_{RAS}$ (minimum row-active time), and $t_{RC} = t_{RAS} + t_{RP}$ (row cycle time).
- A **row hit** (row already open) is much faster than a **row miss or conflict**, so access latency depends on the access pattern. [Inference] This variability is the main reason DRAM is handled carefully in hard real-time control loops.

CAS latency in nanoseconds for a DDR device with data rate $R$ (in MT/s) and CAS latency $CL$ (in clock cycles) is:

$$t_{CAS} = CL \times \frac{2000}{R}\ \text{ns}$$

For DDR4-3200 with $CL = 22$: $22 \times 0.625 = 13.75$ ns.

Peak bandwidth for a bus of width $W$ bits:

$$BW_{peak} = R \times \frac{W}{8}$$

For DDR4-3200 on a 64-bit bus: $3200 \times 8 = 25{,}600$ MB/s, or 25.6 GB/s.

#### DRAM Families in Embedded Use

| Family | Notes |
| --- | --- |
| SDR SDRAM | Legacy 3.3 V parts (for example, 16-bit wide 64 to 256 Mbit) attached to MCUs through an external memory controller such as STM32 FMC. |
| DDR3 / DDR3L | 1.5 V and 1.35 V. Common on older Linux-class SoCs. |
| DDR4 | 1.2 V. Industrial gateways and edge computers. |
| DDR5 | 1.1 V, on-die ECC, higher bank parallelism. |
| LPDDR4 / LPDDR4X / LPDDR5 | Low-power variants for mobile and embedded SoCs. LPDDR4X lowers I/O voltage to 0.6 V. |
| PSRAM / pseudo-SRAM | DRAM core with hidden, internal refresh and an SRAM-like interface (SPI, Octal SPI, HyperRAM). Used to add megabytes to small MCUs such as ESP32-class devices. |

#### SDRAM Initialization on an MCU

JEDEC-style SDR SDRAM requires a controller-driven initialization sequence (details vary by part and controller):

1. Apply power, enable the clock, and wait at least 100 µs.
2. Issue **Precharge All**.
3. Issue two or more **Auto-Refresh** commands.
4. Issue **Load Mode Register** to set CAS latency, burst length, and burst type.
5. Program the controller's refresh rate counter.

For an STM32 FMC-style refresh counter, the count value is:

$$COUNT = \left(\frac{t_{ref}}{N_{rows}}\right)\times f_{SDCLK} - 20$$

**Example:** for a 64 ms refresh period, 4096 rows, and a 90 MHz SDRAM clock, $64\,\text{ms}/4096 = 15.625\,\mu\text{s}$, then $15.625\,\mu\text{s} \times 90\,\text{MHz} \approx 1406$, so $COUNT \approx 1386$. The "−20" safety margin is specific to that controller family; consult the reference manual of the device in use.

#### Reliability and Security

- **ECC DRAM** (for example, 72-bit modules with 64 data + 8 check bits) corrects single-bit errors.
- **Rowhammer:** repeated activation of one row can disturb neighboring rows and flip bits. Mitigations such as target row refresh (TRR) exist, though their effectiveness varies by device.
- **Cold-boot attacks:** DRAM contents can persist for seconds to minutes after power loss, especially when cooled, so keys held in DRAM are at risk.

---

### Flash Memory

#### Cell Physics

A flash cell is a MOSFET with an additional **floating gate** (or a charge-trap layer in many modern designs) isolated by oxide. Trapped charge on this gate shifts the transistor's threshold voltage ($V_{th}$).

- **Erased state:** low $V_{th}$, conventionally read as logic **1**.
- **Programmed state:** high $V_{th}$ (charge added), read as logic **0**.
- **Program:** electrons are injected into the floating gate by **channel hot-electron injection** (typical for NOR) or **Fowler–Nordheim (FN) tunneling** (typical for NAND).
- **Erase:** electrons are removed by FN tunneling, applied to a whole **block or sector** at once.

**Key Points**

- **Programming can only change 1 to 0.** Returning bits to 1 requires erasing the whole sector or block first.
- Repeated tunneling degrades the oxide, which limits **endurance**. Charge slowly leaks, which limits **retention**.
- **Multi-level cells** store $n$ bits per cell using $2^n$ threshold levels: SLC (1 bit, 2 levels), MLC (2 bits, 4 levels), TLC (3 bits, 8 levels), QLC (4 bits, 16 levels). More bits per cell means higher density but lower endurance, slower writes, and stronger ECC needs.

#### NOR Flash

- Cells are connected **in parallel** to the bit line, which gives fast **random read** access with byte or word addressability.
- This makes NOR suitable for **execute in place (XIP)**: the CPU fetches instructions directly from flash.
- Programming and erasing are slow (erase of a sector often takes tens to hundreds of milliseconds).
- Typical endurance is 10⁴ to 10⁵ P/E cycles, with retention commonly specified at 10 to 20 years.
- **Forms:** on-chip embedded flash in MCUs, and external SPI/QSPI/Octal SPI NOR (for example, 4 KB sector erase and 256-byte page program in many W25Q-style parts).

#### NAND Flash

- Cells are connected **in series** in strings, which gives a very small cell area, high density, and low cost per bit. Random read is slower, and the device is **page-oriented**.
- **Read and program** operate on a **page** (commonly 2 to 16 KB plus a spare area). **Erase** operates on a **block** (many pages; the exact number varies).
- **Spare (OOB) area** stores ECC parity and metadata.
- Modern NAND is **3D stacked** (many layers of cells) to increase density.
- Typical endurance (order of magnitude, process and vendor dependent): SLC about 50,000 to 100,000 cycles, MLC about 3,000 to 10,000, TLC about 500 to 3,000 or so, QLC several hundred to about 1,000. [Inference] Exact figures depend on the process node and ECC strength.
- Required management layers:
  - **ECC** (BCH or LDPC) to correct raw bit errors.
  - **Bad block management**, since factory and runtime bad blocks are normal.
  - **Wear leveling** to spread erases evenly.
  - **Garbage collection** to reclaim invalidated pages.
  - **Read disturb and program disturb handling**, since neighboring cells can be slightly affected by operations.
- **Managed NAND** (eMMC, SD, UFS, SSD) integrates a controller running a **flash translation layer (FTL)**. **Raw NAND** and **SPI NAND** need host software (for example, UBI/UBIFS on Linux) or on-die ECC to manage these tasks.

#### NOR vs NAND

| Property | NOR | NAND |
| --- | --- | --- |
| Cell connection | Parallel | Series (strings) |
| Random read | Fast, byte-addressable | Slower, page-based |
| XIP | Yes | Generally no |
| Program / erase speed | Slow | Fast per byte (page program, block erase) |
| Density and cost per bit | Lower density, higher cost | Higher density, lower cost |
| Endurance (typical) | 10⁴ to 10⁵ cycles | 10² to 10⁵ cycles depending on SLC/MLC/TLC/QLC |
| ECC and bad blocks | Usually not required | Required |
| Typical use | Firmware, boot code | Bulk storage, logs, OS images |

#### Flash in Microcontrollers

- **Wait states:** flash is slower than a fast CPU clock, so the CPU inserts wait states:

$$WS = \left\lceil \frac{t_{flash}}{T_{clk}} \right\rceil - 1$$

For a 30 ns flash access time at 168 MHz ($T_{clk} \approx 5.95$ ns): $\lceil 5.04 \rceil - 1 = 5$ wait states, which matches common STM32F4 settings. Accelerators such as prefetch buffers and instruction/data caches hide most of this penalty. Actual values are device specific.

- **Sector layout:** many MCUs have non-uniform sectors (for example, small sectors for bootloaders and large sectors for application code).
- **Read-while-write:** on single-bank devices, erasing or programming typically **stalls instruction fetch from flash**, so flash-programming routines must run from SRAM or the CPU must tolerate the stall. **Dual-bank** devices allow code to run from one bank while the other is programmed, which enables safe OTA.
- **Protection:** option bytes or fuses configure read-out protection (RDP), write protection, and secure boot regions.
- **Program granularity:** many devices require writes aligned to a word, double-word, or wider (and some add per-word ECC bits, so a location cannot be reprogrammed freely before erase). Consult the device manual.

**Example** (STM32F4-style HAL; API details vary by family and HAL version):

```c
#include "stm32f4xx_hal.h"

HAL_StatusTypeDef flash_write_word(uint32_t sector, uint32_t addr, uint32_t value)
{
    HAL_StatusTypeDef st;
    uint32_t sectorError = 0;
    FLASH_EraseInitTypeDef erase = {0};

    HAL_FLASH_Unlock();                               /* write the key sequence */

    erase.TypeErase    = FLASH_TYPEERASE_SECTORS;
    erase.Sector       = sector;                      /* e.g., FLASH_SECTOR_7 */
    erase.NbSectors    = 1;
    erase.VoltageRange = FLASH_VOLTAGE_RANGE_3;       /* 2.7 to 3.6 V: 32-bit program */

    st = HAL_FLASHEx_Erase(&erase, &sectorError);     /* 1 -> all bits erased to 1 */
    if (st == HAL_OK) {
        st = HAL_FLASH_Program(FLASH_TYPEPROGRAM_WORD, addr, value);
    }

    HAL_FLASH_Lock();                                 /* re-enable write protection */
    return st;
}
```

**Output:** on success, the function returns `HAL_OK` and the word at `addr` reads back as `value`. The erase stalls flash fetches for its duration (commonly tens to hundreds of milliseconds for large sectors), so the routine should not be called from a time-critical context.

#### Wear Leveling and Flash File Systems

- **Dynamic wear leveling** spreads writes over free blocks. **Static wear leveling** also relocates rarely changed data so all blocks age evenly.
- **File systems:** LittleFS (power-loss resilient, popular on MCUs with NOR), FAT (SD/eMMC), SPIFFS, YAFFS2 and UBIFS (raw NAND on Linux).
- **Log-structured** and **copy-on-write** designs avoid in-place updates and survive power loss.

#### Endurance Lifetime Estimates

**Example 1: rotating log sectors on an MCU.** A node stores 64-byte records every 10 s in 4 KB sectors, and endurance is 10,000 cycles per sector.

- Records per sector: $4096/64 = 64$.
- Records per day: $86400/10 = 8640$, so sector erases per day $= 8640/64 = 135$.
- One sector only: $10000/135 \approx 74$ days.
- Rotating over 16 sectors (perfect wear leveling): about $74 \times 16 \approx 1185$ days, roughly 3.2 years.

**Example 2: managed NAND.** The general lifetime estimate is:

$$T_{life} = \frac{E \cdot C}{W \cdot WA}$$

where $E$ is P/E cycles per block, $C$ is capacity in bytes, $W$ is host write rate in bytes/s, and $WA$ is write amplification. For $E = 3000$, $C = 8\times10^{9}$ B, $W = 10^{5}$ B/s, $WA = 3$:

$$T_{life} = \frac{3000 \times 8\times10^{9}}{10^{5}\times 3} = 8\times10^{7}\ \text{s} \approx 2.5\ \text{years}$$

These figures are illustrative; real devices depend on the FTL, over-provisioning, and workload.

---

### EEPROM (Electrically Erasable Programmable Read-Only Memory)

#### Cell and Architecture

A classic EEPROM cell (FLOTOX: floating-gate tunnel oxide) uses a floating-gate transistor plus a **select transistor**. Both **program and erase** use FN tunneling. Because each byte has its own select transistor, **individual bytes can be erased and rewritten**, unlike flash where the erase unit is a sector or block. The extra transistor makes EEPROM cells larger, so densities are much lower (typically from a few kilobits to a few megabits) and cost per bit is higher.

#### Characteristics

- **Endurance:** typically 10⁵ to 10⁶ write cycles per byte (higher than flash).
- **Retention:** commonly specified at 40 years or more at room temperature, decreasing at high temperature.
- **Write time:** a few milliseconds per byte or page (an internal self-timed cycle). Reads are fast (bus speed).
- **Page write buffer:** devices accept a page (for example, 8 to 128 bytes) in one write cycle. Crossing a page boundary usually **wraps around** inside the page and overwrites earlier bytes.
- **Interfaces:** I²C (24xx family), SPI (25xx family), Microwire (93xx family), and 1-Wire. Internal EEPROM also exists on many 8-bit MCUs.
- **Write protection:** hardware write-protect pins and block-protect bits guard critical data.

#### Typical Uses

Device calibration constants, serial numbers and identity data, network settings, operating counters, and small persistent logs.

#### Internal EEPROM Example (Arduino/AVR)

```cpp
#include <EEPROM.h>

struct Config {
  uint16_t magic;           // marks the record as initialized
  uint16_t samplePeriodMs;
  float    calGain;
  uint16_t crc;             // CRC-16 over all previous fields
};

static uint16_t crc16(const uint8_t *p, size_t n) {
  uint16_t crc = 0xFFFF;
  while (n--) {
    crc ^= (uint16_t)(*p++) << 8;
    for (uint8_t i = 0; i < 8; i++)
      crc = (crc & 0x8000) ? (crc << 1) ^ 0x1021 : (crc << 1);
  }
  return crc;
}

void saveConfig(Config &c) {
  c.magic = 0xC0DE;
  c.crc = crc16((const uint8_t*)&c, sizeof(Config) - sizeof(c.crc));
  EEPROM.put(0, c);          // put() only rewrites bytes that changed
}

bool loadConfig(Config &c) {
  EEPROM.get(0, c);
  return c.magic == 0xC0DE &&
         c.crc == crc16((const uint8_t*)&c, sizeof(Config) - sizeof(c.crc));
}
```

**Output:** `loadConfig()` returns `true` when a valid record is present, and `false` on first boot or corruption, in which case defaults should be applied.

#### External I²C EEPROM Example (24LC256-style, 32 KB)

```cpp
#include <Wire.h>

const uint8_t EE_ADDR = 0x50;       // 7-bit address, A0..A2 tied low

// len must not cross a 64-byte page boundary.
// On AVR the Wire buffer is 32 bytes, so the limit is 30 data bytes per call.
bool eeWrite(uint16_t memAddr, const uint8_t *data, uint8_t len) {
  Wire.beginTransmission(EE_ADDR);
  Wire.write((uint8_t)(memAddr >> 8));
  Wire.write((uint8_t)(memAddr & 0xFF));
  Wire.write(data, len);
  if (Wire.endTransmission() != 0) return false;

  // ACK polling: the device NACKs until its internal write cycle (about 5 ms) ends
  uint32_t t0 = millis();
  while (millis() - t0 < 10) {
    Wire.beginTransmission(EE_ADDR);
    if (Wire.endTransmission() == 0) return true;
  }
  return false;                     // write timed out
}

uint8_t eeRead(uint16_t memAddr) {
  Wire.beginTransmission(EE_ADDR);
  Wire.write((uint8_t)(memAddr >> 8));
  Wire.write((uint8_t)(memAddr & 0xFF));
  Wire.endTransmission(false);      // repeated start
  Wire.requestFrom(EE_ADDR, (uint8_t)1);
  return Wire.read();
}
```

#### Endurance Protection Patterns

- **Write only if changed** (compare before writing).
- **Wear spreading:** use a ring buffer of slots with a sequence counter and CRC, and pick the newest valid slot at boot. For a counter updated $N$ times over the product life in a ring of $S$ slots, each slot sees about $N/S$ writes.
- **Atomic updates:** write the new record into a spare slot, validate it, then switch, so a power loss leaves the old record intact.
- **Brown-out protection:** keep the supply above the minimum write voltage for the full write cycle, using a supervisor IC or brown-out detector.
- **EEPROM emulation in flash:** many MCUs without EEPROM use a flash-based emulation layer (for example, STM32 EEPROM emulation or ESP32 NVS), which adds wear leveling on top of sector-erase flash.

---

### Side-by-Side Comparison

| Property | SRAM | DRAM | NOR Flash | NAND Flash | EEPROM |
| --- | --- | --- | --- | --- | --- |
| Volatility | Volatile | Volatile | Non-volatile | Non-volatile | Non-volatile |
| Cell | 6T latch | 1T1C | Floating-gate FET (parallel) | Floating-gate or charge-trap FET (series) | FET plus select transistor |
| Refresh needed | No | Yes | No | No | No |
| Read latency | Very low, fixed | Low to moderate, variable | Low to moderate | High (page read) | Moderate (serial bus) |
| Write granularity | Bit or byte | Burst or row | Word or page | Page | Byte or page |
| Erase required | No | No | Yes (sector) | Yes (block) | No (byte-erasable) |
| Endurance | Effectively unlimited | Effectively unlimited | 10⁴ to 10⁵ | 10² to 10⁵ | 10⁵ to 10⁶ |
| Retention (unpowered) | None | None | About 10 to 20 years | About 1 to 10 years (wear dependent) | About 40 years or more |
| Relative density | Lowest | High | Medium | Highest | Low |
| Relative cost per bit | Highest | Low | Medium | Lowest | High |
| Typical role | Stack, heap, caches | Large working memory | Firmware, XIP | Bulk storage, OS image, logs | Config, calibration |

---

### Memory Map and Startup in an MCU

On ARM Cortex-M devices, the architecture defines broad address regions: code (0x0000_0000 to 0x1FFF_FFFF), SRAM (0x2000_0000 to 0x3FFF_FFFF), and external RAM (0x6000_0000 to 0x9FFF_FFFF). Vendors place flash and SRAM inside these regions (for example, flash at 0x0800_0000 and SRAM at 0x2000_0000 on STM32).

```mermaid
flowchart LR
    RST["Reset"] --> VEC["Fetch vector table from Flash"]
    VEC --> CPY["Startup code copies .data from Flash to SRAM"]
    CPY --> ZERO["Zero .bss in SRAM"]
    ZERO --> INIT["Init clocks and external DRAM controller"]
    INIT --> MAIN["main"]
    MAIN --> NV["Load config from EEPROM or Flash"]
```

**Linker script fragment:**

```ld
MEMORY {
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
  SRAM  (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}
SECTIONS {
  .text : { *(.isr_vector) *(.text*) *(.rodata*) } > FLASH
  _sidata = LOADADDR(.data);
  .data : { _sdata = .; *(.data*) _edata = .; } > SRAM AT> FLASH
  .bss  : { _sbss = .; *(.bss*) *(COMMON) _ebss = .; } > SRAM
}
```

**Startup code:**

```c
extern uint32_t _sidata, _sdata, _edata, _sbss, _ebss;

void Reset_Handler(void) {
    uint32_t *src = &_sidata;
    for (uint32_t *dst = &_sdata; dst < &_edata; ) *dst++ = *src++;  /* .data init */
    for (uint32_t *dst = &_sbss;  dst < &_ebss;  ) *dst++ = 0;       /* .bss clear */
    SystemInit();
    main();
    while (1) { }
}
```

**Key Points**

- Code and constants live in flash. Initialized variables are stored in flash and **copied** to SRAM at startup. Uninitialized variables are zeroed in SRAM.
- Timing-critical routines and flash-programming code can be placed in SRAM or TCM with linker section attributes.
- External DRAM must be initialized before the C runtime uses it, unless it is only used for buffers after `main` begins.

---

### Reliability and Data Integrity

- **Error detection and correction:**
  - Hamming-based **SECDED** codes (for example, 8 check bits per 64 data bits) correct single-bit and detect double-bit errors in SRAM, DRAM, and flash.
  - NAND needs stronger codes (BCH, LDPC).
  - CRCs protect firmware images and data records at the software level.
- **Retention versus temperature:** data retention shortens rapidly as temperature rises. Qualification uses the Arrhenius model:

$$AF = \exp\left[\frac{E_a}{k}\left(\frac{1}{T_{use}} - \frac{1}{T_{stress}}\right)\right]$$

where $E_a$ is the activation energy, $k$ is Boltzmann's constant ($8.617\times10^{-5}$ eV/K), and temperatures are in kelvin. A value around 1.1 eV is often cited for flash retention modeling, but it is process specific [Unverified for any given device]. Retention also shortens after many P/E cycles.

- **Power-loss safety:** interrupted flash or EEPROM writes can leave corrupted or partially programmed data. Use atomic update schemes, journaling file systems, supply supervisors, and sufficient hold-up capacitance.
- **Disturb and aging:** NAND can suffer read disturb and program disturb, so the FTL periodically refreshes (rewrites) affected blocks.
- **Functional safety diagnostics:** standards such as IEC 61508, ISO 26262, and IEC 60730 call for memory self-tests. Typical techniques:
  - **RAM march tests** at startup and periodically. **March C-** is: $\Uparrow(w0);\ \Uparrow(r0,w1);\ \Uparrow(r1,w0);\ \Downarrow(r0,w1);\ \Downarrow(r1,w0);\ \Downarrow(r0)$, where $\Uparrow$ and $\Downarrow$ are ascending and descending address order and $w$, $r$ are write and read operations. It detects stuck-at, transition, and many coupling faults.
  - **Flash CRC checks** of the application image at boot and in the background.
  - **ECC with error counters** and fault reaction (for example, entering a safe state).
- **Industrial environment:** choose automotive or industrial temperature grades (for example, −40 °C to 85 °C or 125 °C, AEC-Q100 for automotive) for memory in harsh plants. Behavior, including endurance and retention, varies by vendor and grade.

---

### Emerging Non-Volatile Alternatives

These technologies target the gaps between flash/EEPROM and SRAM/DRAM. Figures below are commonly quoted and vary widely by vendor.

| Technology | Principle | Notable properties |
| --- | --- | --- |
| FRAM (FeRAM) | Ferroelectric capacitor polarization | Byte-writable at bus speed, no erase or write delay, very high endurance (10¹² cycles or more), low write energy. Used as unified memory in MCUs such as MSP430FR parts. |
| MRAM | Magnetic tunnel junction resistance | Fast, very high endurance, non-volatile. Used for logging and as SRAM-like NVRAM. |
| ReRAM | Resistive switching in a dielectric | Low-power, embeddable, scaling potential. |
| PCM | Phase change between amorphous and crystalline states | Byte-alterable, non-volatile, used in some storage-class designs. |

**Key Points**

- For frequently written small datasets (counters, logs, state checkpoints), FRAM or MRAM can replace EEPROM and remove wear-management complexity.
- Capacity, cost, and availability are the main limits compared with flash.

---

### Selection Guidelines for CPS and Industry 4.0

| Requirement | Suggested memory |
| --- | --- |
| Deterministic real-time control loop data, stack, ISR code | On-chip SRAM or TCM |
| Firmware storage and execute-in-place | On-chip NOR flash, or external QSPI/Octal NOR |
| Large working memory for Linux, vision, or analytics | DDR4 or LPDDR4/5 (or PSRAM on small MCUs) |
| OS image, bulk data, long logs | eMMC, SD, SPI NAND or raw NAND with wear management |
| Small calibration and identity data, moderate write rate | I²C/SPI EEPROM |
| Very frequent small writes, power-fail checkpoints | FRAM or MRAM |
| Retained state with RTC during power-off | Backup SRAM on a VBAT domain |

**Example architectures**

1. **Smart sensor node (MCU):** internal flash holds firmware, internal SRAM holds runtime data, and a small I²C EEPROM holds sensor calibration and unique ID.
2. **Industrial edge gateway (SoC):** eMMC (managed NAND) holds the OS and applications, LPDDR4 or DDR4 is the working memory, on-chip SRAM runs real-time firmware on an auxiliary core, and a small EEPROM or FRAM holds MAC addresses and counters.
3. **OTA-capable controller:** an A/B partition scheme (two firmware slots) in internal dual-bank flash or external NOR allows the new image to be verified (CRC or signature) before switching, with rollback on failure. As a sizing example, a 1 MB flash can be split as a 32 KB bootloader, two 448 KB application slots, and a 64 KB configuration and scratch area.
4. **Data logger:** SPI NOR or NAND with LittleFS, or FRAM if writes are very frequent, with the file system's wear leveling and power-loss resilience sized against the expected write rate (see the lifetime formulas above).

**Conclusion**

SRAM offers speed and determinism at high cost per bit, DRAM offers capacity at the cost of refresh and variable latency, flash offers dense non-volatile storage with erase-before-write and finite endurance, and EEPROM offers byte-level non-volatile writes at low density. Robust embedded design assigns each class of data to the technology that matches its access pattern and lifetime, and protects non-volatile data with ECC, CRCs, atomic updates, and wear management. Specific timing, endurance, and retention values should always be verified against the datasheet of the actual device.

**Related Topics**

- Memory controllers: FMC, FSMC, and QSPI/OctoSPI peripherals
- Memory Protection Units (MPU) and cache coherency in Cortex-M and Cortex-A
- DMA and memory bandwidth planning
- Secure boot, flash read-out protection, and OTA firmware update architectures
- Flash file systems: LittleFS, FAT, UBIFS, and wear-leveling algorithms
- Error-correcting codes: Hamming, BCH, and LDPC
- Functional safety memory diagnostics: IEC 61508, ISO 26262, IEC 60730 Class B
- Emerging memories: FRAM, MRAM, ReRAM, and storage-class memory