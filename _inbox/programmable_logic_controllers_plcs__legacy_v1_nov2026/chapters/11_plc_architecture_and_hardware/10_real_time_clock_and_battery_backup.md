## Real Time Clock and Battery Backup


### Overview

A Programmable Logic Controller (PLC) needs a reliable sense of calendar date and time-of-day for timestamping alarms and events, scheduling actions, time-based logging, sequence-of-events analysis, batch records, and synchronizing with other systems. The **Real Time Clock (RTC)** is the hardware and firmware function that keeps this date and time. Because the RTC must continue counting while the controller is powered off, it depends on a **backup energy source**, typically a lithium battery, a supercapacitor, or a combination.

The same backup source often also preserves battery-backed RAM (retentive data). The RTC and retentive memory share a common concern: how long and how reliably stored energy keeps critical information alive without main power.

This reference covers RTC hardware, oscillator and accuracy characteristics, backup energy sources, battery chemistry and service life, battery-life and drift calculations, time synchronization (NTP, SNTP, PTP, and others), time zones and daylight saving time, programming with date and time data types, diagnostics, replacement procedures, safety and handling, and best practices.

[Inference] Accuracy figures, battery life, hold-up times, and replacement procedures in this reference are representative of common industry practice. Actual values and behavior vary by vendor, model, and firmware version, so always follow the manufacturer's documentation for the specific hardware.

### RTC Fundamentals

#### What the RTC Does

| Function | Description |
| --- | --- |
| Timekeeping | Counts seconds, minutes, hours, day, month, and year |
| Calendar logic | Handles month lengths and leap years |
| Power-off operation | Continues counting from backup power when main power is lost |
| Alarm and timer features | Some RTC chips provide alarm registers or periodic interrupts |
| Timestamp source | Supplies time to the firmware for event logs, diagnostic buffers, and user programs |
| Backup register storage | Some RTC chips include a few bytes of battery-backed memory |

#### Internal Architecture

An RTC consists of a low-frequency oscillator, a divider chain, counters for each time unit, and an interface to the CPU (commonly I²C or SPI on dedicated chips, or an on-chip peripheral in a microcontroller).

- **Oscillator:** Most RTCs use a **32.768 kHz quartz crystal**. This frequency equals $2^{15}$ Hz, so a 15-stage binary divider produces exactly 1 Hz.
- **Divider chain:** Divides the crystal frequency down to a one-second tick.
- **Counters:** Increment seconds, minutes, hours, and calendar fields.
- **Power switchover circuit:** Selects the main supply when present and the backup source when it is not.
- **Interface:** Lets the CPU read and write the time registers.

#### RTC Architecture Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img">
<title>PLC Real Time Clock and Backup Power Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">PLC Real Time Clock and Backup Power Architecture (svg_diagram)</text>
<rect x="40" y="60" width="130" height="60" fill="#ffe0b8" stroke="#a15c00" stroke-width="2" />
<text x="105" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Main Supply</text>
<text x="105" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3.3 V / 5 V rail</text>
<rect x="40" y="260" width="130" height="60" fill="#f8d4d4" stroke="#8b1e1e" stroke-width="2" />
<text x="105" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Backup Source</text>
<text x="105" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Battery / Supercap</text>
<rect x="230" y="150" width="120" height="70" fill="#fff2c9" stroke="#8a6d00" stroke-width="2" />
<text x="290" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Power</text>
<text x="290" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Switchover</text>
<line x1="170" y1="90" x2="200" y2="90" stroke="#333333" stroke-width="2" />
<line x1="200" y1="90" x2="200" y2="175" stroke="#333333" stroke-width="2" />
<line x1="200" y1="175" x2="230" y2="175" stroke="#333333" stroke-width="2" />
<line x1="170" y1="290" x2="200" y2="290" stroke="#333333" stroke-width="2" />
<line x1="200" y1="290" x2="200" y2="195" stroke="#333333" stroke-width="2" />
<line x1="200" y1="195" x2="230" y2="195" stroke="#333333" stroke-width="2" />
<rect x="410" y="100" width="170" height="170" rx="6" ry="6" fill="#f4f7fb" stroke="#1f4e79" stroke-width="2" />
<text x="495" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1f4e79">RTC Block</text>
<rect x="425" y="132" width="140" height="32" fill="#cfe8ff" stroke="#1f4e79" stroke-width="1.5" />
<text x="495" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">32.768 kHz Crystal</text>
<rect x="425" y="172" width="140" height="32" fill="#d5f0d5" stroke="#2e6b2e" stroke-width="1.5" />
<text x="495" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Divider to 1 Hz</text>
<rect x="425" y="212" width="140" height="32" fill="#e8dcf5" stroke="#5b3a8a" stroke-width="1.5" />
<text x="495" y="233" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Time / Date Counters</text>
<line x1="350" y1="185" x2="410" y2="185" stroke="#333333" stroke-width="2" />
<rect x="640" y="150" width="130" height="70" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />
<text x="705" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">CPU</text>
<text x="705" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">I2C / SPI / bus</text>
<line x1="580" y1="185" x2="640" y2="185" stroke="#333333" stroke-width="2" />
<text x="400" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Simplified functional view; actual circuits vary by vendor and model.</text>
</svg>

#### Typical RTC Locations

- **Dedicated RTC chip** on the CPU board, with a coin cell or supercapacitor nearby.
- **RTC peripheral inside the microcontroller or SoC**, powered from a dedicated backup domain pin.
- **Software clock** derived from the system tick, which loses time at power-off unless it is re-synchronized or stored.
- **Module-level RTC** in communication, motion, or HMI modules that need their own timestamps.

[Inference] Small and low-cost PLCs sometimes omit a hardware RTC or provide it only as an option, so verify RTC availability in the datasheet.

### RTC Accuracy and Drift

#### Sources of Error

| Source | Effect |
| --- | --- |
| Crystal frequency tolerance | A fixed offset, commonly specified in parts per million (ppm) |
| Temperature | Tuning-fork crystals follow a parabolic curve with peak frequency near about 25 °C |
| Aging | Slow frequency change over years |
| Load capacitance mismatch | Shifts the oscillator frequency |
| Supply voltage | Small effect on some oscillators |
| Time synchronization jitter | Network-based correction introduces small offsets |

#### Drift Calculation

Time drift accumulates linearly with the frequency error:

$$\Delta t = \frac{\varepsilon_{ppm}}{10^{6}} \cdot T$$

where $\varepsilon_{ppm}$ is the frequency error in ppm and $T$ is the elapsed time.

**Example**

An RTC with a frequency error of 20 ppm runs for 30 days:

$$T = 30 \times 86400 = 2{,}592{,}000\text{ s}$$



$$\Delta t = \frac{20}{10^{6}} \times 2{,}592{,}000 = 51.84\text{ s}$$

**Output**

The clock drifts by about 52 seconds per month at 20 ppm. A typical rule of thumb is that 1 ppm corresponds to about 2.6 seconds per month, or about 31.5 seconds per year.

#### Temperature Effect on a Tuning-Fork Crystal

The frequency deviation of a 32.768 kHz tuning-fork crystal follows an approximate parabola:

$$\frac{\Delta f}{f_0} = -k \cdot (T - T_0)^2$$

where $k$ is the curvature coefficient (commonly about $0.034\,\text{ppm/°C}^2$), $T$ is the temperature, and $T_0$ is the turnover temperature (typically around 25 °C). [Unverified] The coefficient $k$ varies between crystal manufacturers, so check the crystal datasheet.

**Example**

At a crystal temperature of 55 °C with $k = 0.034$ ppm/°C² and $T_0 = 25$ °C:

$$\frac{\Delta f}{f_0} = -0.034 \times (55 - 25)^2 = -0.034 \times 900 = -30.6\text{ ppm}$$

**Output**

The crystal runs about 30.6 ppm slow at 55 °C, which adds roughly 79 seconds per month of drift on top of any fixed tolerance. Hot enclosures therefore degrade timekeeping accuracy.

#### Accuracy Classes

| Class | Typical Accuracy | Notes |
| --- | --- | --- |
| Basic crystal RTC | About ±20 ppm at 25 °C | Roughly ±1 minute per month |
| Temperature-compensated RTC (TCXO-based) | About ±2 to ±5 ppm over temperature | Roughly ±5 to ±13 seconds per month |
| Network-synchronized | Typically milliseconds to tens of milliseconds with NTP | Depends on network conditions |
| PTP-synchronized | Sub-microsecond to microseconds with hardware support | Requires hardware timestamping |
| GPS-disciplined | Sub-microsecond to microseconds | Requires a GPS receiver and antenna |

[Inference] These values are representative. Check the datasheet for each component.

### Backup Energy Sources

#### Lithium Primary Batteries

Non-rechargeable lithium cells are the most common PLC backup source.

| Chemistry | Nominal Voltage | Typical Format | Characteristics |
| --- | --- | --- | --- |
| Lithium manganese dioxide (Li-MnO₂) | 3.0 V | Coin cells (for example CR2032, CR2450), CR-type packs | Common, moderate cost, low self-discharge |
| Lithium thionyl chloride (Li-SOCl₂) | 3.6 V | Cylindrical cells (for example 1/2 AA, AA) | Very low self-discharge, wide temperature range, can form a passivation layer |
| Lithium carbon monofluoride (Li-CFx) | 3.0 V | Coin and cylindrical cells | Flat discharge curve, good high-temperature performance |

Characteristics:

- Very low self-discharge, commonly about 1 percent per year or less for good cells at room temperature.
- Long shelf life, often 10 years or more.
- A flat discharge curve that falls sharply near end of life, which gives little warning from voltage alone.

#### Supercapacitors

A supercapacitor (electric double-layer capacitor) stores energy electrostatically and recharges when the PLC is powered.

- **Advantages:** No replacement, no battery waste, and tolerant of many charge cycles.
- **Disadvantages:** Retention is limited to hours, days, or weeks, depending on size and load. Voltage falls as it discharges, and leakage current is higher than that of a lithium cell.

#### Rechargeable Batteries

Some designs use a rechargeable lithium-manganese or similar cell that charges from the main supply.

- **Advantages:** Longer maintenance interval than a supercapacitor and no manual replacement for years.
- **Disadvantages:** Finite charge cycles, a capacity that declines with age, and temperature limits during charging.

#### Hybrid Approaches

A common architecture uses a **supercapacitor for short interruptions and battery replacement windows** and a **lithium primary cell for long-term backup**. The supercapacitor lets the technician swap the battery with the power off without losing time or data for a limited period.

#### Battery-Free Alternatives

- **FRAM or MRAM for retentive data:** Remove the need for a battery for memory retention.
- **Flash-based save-on-power-fail:** Saves critical data without a battery.
- **Time re-synchronization at startup:** An RTC without backup relies on NTP, a master controller, or a manual set after each power-up. [Inference] This is acceptable only where timestamps are not critical during or immediately after outages.

#### Source Comparison

| Source | Typical Backup Duration | Maintenance | Temperature Behavior | Typical Use |
| --- | --- | --- | --- | --- |
| Li-MnO₂ coin cell | Years | Replace every few years | Moderate range | Compact and mid-range PLCs |
| Li-SOCl₂ cylindrical cell | Many years | Replace at manufacturer's interval | Wide range | Rugged or long-life designs |
| Li-CFx cell | Years | Replace periodically | Good at elevated temperature | High-temperature environments |
| Supercapacitor | Hours to weeks | None | Reduced capacity at low temperature | Maintenance-free designs, battery swap bridge |
| Rechargeable cell | Months to years | Replace at end of cycle life | Charging limited to a temperature window | Maintenance-reduced designs |

### Power Switchover Circuit

The backup source must be isolated from the main supply while main power is on, and it must connect automatically when main power fails.

- **Diode OR (Schottky):** Simple, with a forward voltage drop of a few hundred millivolts.
- **Ideal-diode or MOSFET switch:** Lower drop, which conserves battery energy.
- **Integrated RTC switchover:** The RTC chip includes a comparator that selects the higher of the main and backup supplies, and may include a trickle charger for rechargeable cells.
- **Current limiting:** Prevents a charging current from flowing into a primary cell. Charging a non-rechargeable lithium cell can cause leakage, venting, or fire, so the circuit must block reverse current.

The RTC draws only a few hundred nanoamps to a few microamps in backup mode, which is why a coin cell can last years.

### Battery Life Calculations

#### Basic Backup Life

$$L_{batt} = \frac{C_{batt} \cdot \eta_{usable}}{I_{backup} + I_{leak}}$$

where $C_{batt}$ is the rated capacity in ampere-hours (or milliampere-hours), $\eta_{usable}$ is the usable fraction of the rated capacity (accounting for the cutoff voltage, temperature, and aging), $I_{backup}$ is the average load current in backup mode, and $I_{leak}$ is the self-discharge expressed as an equivalent current.

**Example**

A CR2032 cell with $C_{batt} = 220$ mAh and $\eta_{usable} = 0.7$ powers an RTC that draws $I_{backup} = 1.0\,\mu\text{A}$, with $I_{leak} = 0.1\,\mu\text{A}$ equivalent self-discharge:

$$L_{batt} = \frac{220 \times 10^{-3} \times 0.7}{(1.0 + 0.1) \times 10^{-6}} = \frac{0.154}{1.1 \times 10^{-6}} = 140{,}000\text{ h}$$



$$\frac{140{,}000}{8760} \approx 16.0\text{ years}$$

**Output**

If the PLC were powered off continuously, the cell would last about 16 years. [Inference] This is an idealized figure. High temperature increases the RTC current and the self-discharge, and passivation, calendar aging, and the cell's own shelf life usually limit actual life to a lower value. Manufacturers often specify a conservative replacement interval, commonly about 3 to 5 years, regardless of calculated life.

#### Duty-Cycle Weighted Life

The battery is only loaded while the PLC is unpowered. If the PLC is powered a fraction $D_{on}$ of the time:

$$L_{calendar} = \frac{L_{batt}}{1 - D_{on}}$$

For a controller powered 95 percent of the time, $1 - D_{on} = 0.05$, so the discharge-limited life is 20 times longer than the continuous-backup figure. In practice, **shelf life and aging** dominate for such installations, and the replacement interval is set by time, not by discharge.

**Example**

Using $L_{batt} = 16$ years and $D_{on} = 0.95$:

$$L_{calendar} = \frac{16}{0.05} = 320\text{ years}$$

**Output**

Discharge is not the limiting factor. The cell's calendar life (typically 5 to 10 years for the best-quality lithium cells) and the manufacturer's replacement guidance determine the actual replacement interval.

#### Supercapacitor Hold-Up Time

The time a supercapacitor sustains the RTC is:

$$t_{hold} = \frac{C \cdot (V_{start} - V_{min})}{I_{load}}$$

where $C$ is the capacitance in farads, $V_{start}$ is the initial voltage, $V_{min}$ is the minimum voltage at which the RTC works, and $I_{load}$ is the load current (assumed constant).

**Example**

A 0.22 F supercapacitor charged to 3.3 V supports an RTC that works down to 1.8 V and draws 1.5 µA:

$$t_{hold} = \frac{0.22 \times (3.3 - 1.8)}{1.5 \times 10^{-6}} = \frac{0.33}{1.5 \times 10^{-6}} = 220{,}000\text{ s}$$



$$\frac{220{,}000}{86400} \approx 2.55\text{ days}$$

**Output**

The supercapacitor holds the RTC for roughly 2.5 days under these ideal assumptions. [Inference] Supercapacitor leakage current and reduced capacitance at low temperature or with aging shorten the real hold-up time, so apply a margin and confirm with the manufacturer's stated retention time.

### Battery Backup of Memory

The same battery often supports battery-backed SRAM that stores retentive data. This is a larger load than the RTC alone, and battery life reduces accordingly.

$$I_{backup,total} = I_{RTC} + I_{SRAM}$$

**Example**

A CPU's battery-backed SRAM draws 5 µA in standby, and the RTC draws 1 µA. With the CR2032 values above:

$$L_{batt} = \frac{0.154}{(6.0 + 0.1) \times 10^{-6}} \approx 25{,}246\text{ h} \approx 2.9\text{ years}$$

**Output**

Continuous backup life falls from about 16 years to under 3 years once the SRAM load is included. This is why controllers with battery-backed memory use larger cells or lower-leakage memory, and why battery management matters for data integrity. Details of the retention mechanisms are specific to each platform.

### Battery Management and Monitoring

#### Battery Monitoring Methods

| Method | Description |
| --- | --- |
| Voltage comparator | Compares battery voltage with a threshold and sets a **battery-low** flag |
| Periodic load test | The CPU applies a brief load and measures the voltage sag, which reveals an aged cell |
| Status LED | A battery indicator on the CPU front |
| System status tag or bit | Exposes battery state to the user program |
| Diagnostic buffer event | Logs low-battery and battery-failed events with a timestamp |
| Remaining-life estimate | [Inference] Some controllers estimate remaining life from operating hours and temperature |

#### Battery States

| State | Meaning | Action |
| --- | --- | --- |
| OK | Voltage above the warning threshold | None |
| Low warning | Voltage near the lower limit, with remaining life typically on the order of weeks to months | Plan a replacement soon |
| Failed / Absent | Voltage too low or no battery detected | Replace immediately, and verify the clock and retentive data |
| Not monitored | Controller has no battery monitoring | Replace by schedule |

[Inference] Because lithium cells hold a flat voltage and then drop quickly, the low-battery warning period can be short, and a controller left unpowered during the warning period can still lose data.

#### Battery Monitoring Program Example

The following Structured Text routine raises alarms from generic placeholders for the battery status bits:

```pascal
PROGRAM BatteryMonitor
VAR
    BatteryLowBit   : BOOL;   // System status: TRUE when battery is low
    BatteryFailBit  : BOOL;   // System status: TRUE when battery is failed or absent
    ClockInvalidBit : BOOL;   // System status: TRUE when RTC time is not valid
    LowDelay        : TON;
    BatteryWarning  : BOOL;
    BatteryAlarm    : BOOL;
    ClockAlarm      : BOOL;
END_VAR

// Debounce a low-battery indication before warning
LowDelay(IN := BatteryLowBit, PT := T#10s);
BatteryWarning := LowDelay.Q;

// Failure and invalid clock are alarms
BatteryAlarm := BatteryFailBit;
ClockAlarm   := ClockInvalidBit;
END_PROGRAM
```

**Output**

`BatteryWarning` becomes TRUE when the low-battery indication persists for 10 seconds, and `BatteryAlarm` and `ClockAlarm` follow the failure and invalid-clock bits. Route them to the HMI or the alarm system so maintenance can act before data is lost. Names and access methods for status values differ across platforms.

### Battery Replacement Procedure

```mermaid
flowchart TD
    A["Battery-low warning or scheduled replacement"] --> B["Back up project, retentive data, and note the current time"]
    B --> C["Obtain the manufacturer-approved battery type"]
    C --> D{"Does the manual require power ON during replacement?"}
    D -->|"Yes"| E["Keep the CPU powered, follow ESD and electrical safety rules"]
    D -->|"No"| F["Power down using the site procedure"]
    E --> G["Open the battery compartment and swap within the allowed time"]
    F --> G
    G --> H["Close the compartment and clear the battery-low indication if required"]
    H --> I["Verify clock, retentive data, and diagnostics"]
    I --> J["Record the date and the next due date"]
```

**Key practices:**

1. Confirm a recent backup of the project and retentive data exists.
2. Use only the battery type, chemistry, and capacity the manufacturer specifies. A wrong chemistry or voltage can damage the circuit or lose data.
3. Follow the manual's instruction on whether to replace the battery with the CPU powered. Many controllers keep the RTC and memory alive from the main supply during the swap, while others rely on a short internal hold-up window.
4. Observe electrostatic discharge (ESD) precautions.
5. Observe battery polarity.
6. After replacement, verify the time and date, check the retentive data, and clear any battery-low flag.
7. Record the replacement date and set the next due date.
8. Dispose of the old battery according to local regulations.

[Inference] The permitted time for a battery swap while unpowered varies, often from a few minutes to much shorter, so follow the specific product manual.

### Time Synchronization

The RTC drifts, so synchronization with a reference source improves accuracy and keeps multiple devices consistent.

#### Synchronization Methods

| Method | Typical Accuracy | Notes |
| --- | --- | --- |
| Manual setting | Seconds to minutes | Prone to error and drift |
| Engineering software PC clock | Seconds | Convenient at commissioning |
| SNTP | Tens of milliseconds to seconds | Simple client, widely supported |
| NTP | Milliseconds to tens of milliseconds | More accurate filtering and multiple servers |
| PTP (IEEE 1588) | Microseconds to sub-microsecond | Needs supporting network hardware for the best accuracy |
| GPS or other GNSS | Sub-microsecond to microseconds | Requires an antenna and a receiver |
| IRIG-B | Microseconds | Common in power utilities |
| Master PLC or fieldbus time master | Varies by protocol | Used within a control network, for example through a fieldbus time service |

#### Synchronization Flow

```mermaid
flowchart LR
    A["Reference source: GNSS, grandmaster, or NTP server"] --> B["Network time service"]
    B --> C["PLC RTC"]
    C --> D["Event log timestamps"]
    C --> E["Program time functions"]
    C --> F["Time distribution to HMI and remote I/O"]
```

#### Accuracy Considerations

- **Network latency and asymmetry:** NTP assumes symmetric path delays, and asymmetry produces an error equal to half the asymmetry.
- **Step versus slew:** A large correction can be applied as a step (instant jump) or a slew (gradual rate adjustment). Steps can disturb timers and time-based logic, so slewing or restricting step corrections is preferred where timing matters.
- **Resolution of the PLC clock:** Many controllers resolve time to milliseconds. A slow or coarse RTC read cannot reach the accuracy of the reference.
- **Sequence-of-events (SOE) recording:** Applications that require millisecond-level event ordering across devices often need hardware timestamping at the input module and PTP or IRIG-B synchronization, since scan-time timestamps are too coarse.

#### Time Error from Synchronization Interval

Between synchronizations, error grows with the drift rate. The maximum error is:

$$E_{max} \approx \frac{\varepsilon_{ppm}}{10^{6}} \cdot T_{sync} + E_{sync}$$

where $T_{sync}$ is the synchronization interval and $E_{sync}$ is the residual error of each synchronization.

**Example**

With a 20 ppm clock, a 1-hour synchronization interval, and a residual error of 10 ms:

$$E_{max} \approx \frac{20}{10^{6}} \times 3600 + 0.010 = 0.072 + 0.010 = 0.082\text{ s}$$

**Output**

The worst-case error is about 82 ms. To achieve a 10 ms limit with the same clock, the synchronization interval must be much shorter, or a better oscillator is needed.

#### Required Sync Interval for a Target Accuracy

Rearranging the equation:

$$T_{sync} \le \frac{(E_{target} - E_{sync}) \cdot 10^{6}}{\varepsilon_{ppm}}$$

**Example**

For $E_{target} = 50$ ms, $E_{sync} = 10$ ms, and $\varepsilon = 20$ ppm:

$$T_{sync} \le \frac{(0.050 - 0.010) \times 10^{6}}{20} = 2000\text{ s}$$

**Output**

The clock must be synchronized at least every 2000 seconds (about 33 minutes) to hold a 50 ms worst-case error.

### Time Zones, UTC, and Daylight Saving Time

| Concept | Description | Recommendation |
| --- | --- | --- |
| UTC | Coordinated Universal Time, without daylight saving shifts | Store and log in UTC where possible |
| Local time | UTC plus the time zone offset and any daylight saving adjustment | Use for operator display and shift schedules |
| Time zone offset | The hour and minute difference from UTC | Configure explicitly |
| Daylight saving time (DST) | Seasonal clock shift in some regions | Plan for the missing and repeated hour |
| Leap seconds | Occasional one-second adjustments to UTC | Most controllers ignore them or absorb them through synchronization |

Many controllers keep the RTC in UTC or in local time, and some store both. Confirm which one the platform uses, since the choice affects how timestamps in logs are interpreted.

#### DST Hazards

- **Spring forward:** One hour does not exist. A scheduled action at 02:30 may be skipped.
- **Fall back:** One hour occurs twice. A time-ordered log can show repeated or out-of-order local timestamps, and a daily total can include 25 hours.
- **Timers:** Elapsed-time timers are unaffected, but calendar-based schedules are.

**Example**

A batch process is scheduled to start daily at 02:30 local time. On the spring DST transition day, local time jumps from 02:00 to 03:00. The 02:30 start never occurs, so the batch is skipped unless the logic handles the transition. A robust design triggers on UTC time or uses an elapsed-time interval for critical actions.

### Programming with Date and Time

#### IEC 61131-3 Date and Time Data Types

| Type | Meaning | Example Literal |
| --- | --- | --- |
| `TIME` | A duration | `T#5s`, `T#1h30m` |
| `DATE` | A calendar date | `D#2026-11-05` |
| `TIME_OF_DAY` (TOD) | Time within a day | `TOD#14:30:00` |
| `DATE_AND_TIME` (DT) | Date and time together | `DT#2026-11-05-14:30:00` |
| `LDT`, `LTOD`, `LDATE`, `LTIME` | Long, high-resolution variants in IEC 61131-3 Edition 3 | Platform dependent |

[Inference] Support for long types and the exact system function names differ across platforms. Many platforms provide proprietary functions such as `READ_CLOCK`, `WRITE_CLOCK`, or system tags that return the RTC value.

#### Daily Schedule Example

The following routine runs a pump during a daily window using a time-of-day comparison. The input `CurrentTOD` stands in for the RTC value read by a vendor-specific function:

```pascal
PROGRAM DailySchedule
VAR
    CurrentTOD   : TIME_OF_DAY;   // Provided by a vendor system function
    StartTOD     : TIME_OF_DAY := TOD#06:00:00;
    StopTOD      : TIME_OF_DAY := TOD#18:00:00;
    ClockValid   : BOOL;          // From system status
    InWindow     : BOOL;
    PumpEnable   : BOOL;
END_VAR

// Normal window (start earlier than stop)
InWindow := (CurrentTOD >= StartTOD) AND (CurrentTOD < StopTOD);

// Only run the schedule if the clock is valid
PumpEnable := InWindow AND ClockValid;
END_PROGRAM
```

**Output**

`PumpEnable` is TRUE between 06:00 and 18:00 when the clock is valid. If the RTC is invalid (for example, after a dead battery), the schedule disables the pump rather than acting on a wrong time. Replace this with a more careful fail-safe design where the process requires the pump.

**Overnight windows** (start later than stop, such as 22:00 to 06:00) require an OR condition:

```pascal
// Window that crosses midnight
InWindow := (CurrentTOD >= StartTOD) OR (CurrentTOD < StopTOD);
```

#### Timestamping an Event

**Example**

```pascal
PROGRAM EventStamp
VAR
    AlarmInput    : BOOL;
    AlarmEdge     : R_TRIG;
    CurrentDT     : DATE_AND_TIME;   // Provided by a vendor system function
    LastAlarmDT   : DATE_AND_TIME;
    AlarmCount    : UDINT;
END_VAR

AlarmEdge(CLK := AlarmInput);

IF AlarmEdge.Q THEN
    LastAlarmDT := CurrentDT;        // Latch the time of the rising edge
    AlarmCount  := AlarmCount + 1;
END_IF;
END_PROGRAM
```

**Output**

On each alarm rising edge, the current date and time are stored in `LastAlarmDT` and the count increments. The timestamp resolution equals the program scan resolution. [Inference] For millisecond-accurate sequence of events, use input modules with hardware timestamping.

#### Scan-Time Timestamp Error

A program timestamp can lag the real event by up to one scan plus the input filter time:

$$E_{ts,max} \approx T_{filter} + T_{scan}$$

**Example**

With a 5 ms input filter and a 20 ms scan:

$$E_{ts,max} \approx 5 + 20 = 25\text{ ms}$$

**Output**

Event timestamps taken in the program may be late by up to 25 ms, which matters when determining the order of events from different inputs.

### Behavior at Power-Up and Clock Failure

| Condition | Typical Behavior |
| --- | --- |
| Normal power-up with valid RTC | Time continues from the backup-powered counter |
| RTC backup lost (dead battery, long outage) | Clock resets to a default date (often a date such as 1970, 1990, or 2000, depending on the platform) and a **clock invalid** flag is set |
| Time synchronization available | Clock is corrected automatically after startup |
| Manual time set required | An operator or the engineering software must set the time |

[Inference] A clock that resets to a default date can still produce plausible-looking timestamps, so check the clock-valid status bit rather than relying on appearance.

**Design guidance:**

- Check the clock-valid flag before using time in decisions or records.
- Mark records written during an invalid clock period.
- Disable or flag calendar-based logic, such as schedules and shift counters, while the clock is invalid.
- Consider storing the last known good time and comparing it to detect backward jumps after power-up.

### Time Distribution to Other Devices

A PLC often serves as a time source for HMIs, remote I/O, drives, and gateways.

- **Single time authority:** Designate one device (or an NTP/PTP server) as the plant time source, to avoid contradictory clocks.
- **Hierarchical distribution:** Controller clocks synchronize from the master source, and downstream devices synchronize from the controller where the protocol supports it.
- **Consistency checks:** Compare timestamps between devices periodically and alarm on large differences.

### Environmental and Installation Considerations

| Factor | Consideration |
| --- | --- |
| Temperature | High temperature increases oscillator error, battery self-discharge, and aging. Low temperature reduces battery and supercapacitor capacity. |
| Humidity and contamination | Corrosion on the battery contacts can cause intermittent backup |
| Vibration | Vibration can loosen a battery in its holder, so use the specified retention clip or holder |
| Storage | Spare batteries and controllers kept in storage have their own shelf life, and an unpowered controller drains its battery |
| Transport | Spare controllers shipped without power depend on the battery during transit |

[Inference] A controller stored on a shelf for years may arrive with a depleted backup source. Power it up periodically or check the battery before installation.

### Safety, Handling, and Disposal

- **Do not short-circuit, crush, heat, or incinerate** lithium cells.
- **Do not recharge** non-rechargeable lithium cells.
- **Use only the specified battery** and observe polarity.
- **Handle by the edges** and avoid touching both terminals with conductive objects.
- **Storage:** Keep spare batteries in a cool, dry place in their original packaging.
- **Transport:** Lithium batteries are regulated for shipping, so follow carrier and legal requirements.
- **Disposal:** Follow local battery recycling and hazardous waste rules.
- **Hazardous areas:** In classified areas, replace batteries only where permitted and in accordance with the product's approvals.

### Diagnostics and Troubleshooting

| Symptom | Likely Cause | Typical Response |
| --- | --- | --- |
| Clock resets to a default date after power loss | Dead or missing battery, discharged supercapacitor, or poor battery contact | Replace the battery, set the time, and check the backup circuit |
| Battery-low indicator | Cell near end of life | Replace with the approved type and clear the flag |
| Clock drifts by minutes per month | Crystal tolerance, high temperature, or no synchronization | Enable NTP or another time source, and review the enclosure temperature |
| Time jumps suddenly | Synchronization step correction or manual change | Review synchronization settings, and prefer slewing for large offsets |
| Time wrong by whole hours | Time zone or DST setting mismatch, or UTC versus local confusion | Check the time zone configuration and the UTC/local convention |
| Scheduled action runs at the wrong time | Wrong clock, wrong time zone, or DST handling error | Verify the clock, the zone, and the schedule logic |
| Different devices show different times | No common time source or poor synchronization | Designate a time source, and synchronize all devices |
| Retentive data lost along with the clock | Dead battery affecting both RTC and SRAM | Replace the battery, restore data from backup, and review the maintenance schedule |
| Battery drains quickly | Wrong cell type, high temperature, short in the circuit, or a faulty switchover circuit | Verify the cell, check the temperature, and send the module for service if the problem persists |
| NTP sync fails | Server unreachable, firewall block, wrong server address, or an unsupported protocol version | Check the network path, the address, and the port (UDP 123 for NTP) |
| Timestamps out of order in the log | DST fall-back overlap, clock step, or multiple time sources | Log in UTC and review synchronization |

#### Verification Steps After Battery Replacement

1. Read the RTC and compare it with a trusted reference.
2. Check the clock-valid flag and the battery status bit.
3. Confirm that retentive data and counters are intact.
4. Review the diagnostic buffer for related events.
5. Re-enable synchronization and verify that it succeeds.
6. Record the replacement.

### Design and Selection Guidance

| Factor | Consideration |
| --- | --- |
| Timekeeping criticality | Decide whether minute-level, second-level, millisecond-level, or microsecond-level accuracy is needed |
| Backup source | Choose a battery, supercapacitor, or hybrid based on outage duration and maintenance access |
| Maintenance model | Battery-free designs reduce maintenance, while replaceable batteries extend retention |
| Synchronization | Select NTP, PTP, GNSS, or IRIG-B according to the accuracy and the network capability |
| Temperature | Use a TCXO-based RTC or a cooler location for hot environments |
| Memory retention | Verify whether the same battery supports retentive memory, and size accordingly |
| Event recording | Use hardware timestamping for sequence-of-events requirements |
| Time zone strategy | Decide on UTC logging and local display, with DST handling |
| Diagnostics | Ensure battery and clock-valid status are available to the program and the alarm system |
| Spares and shelf life | Plan for spare batteries and controllers with a known date of manufacture |
| Compliance | Some industries and regulators require synchronized, traceable timestamps |

### Best Practices

- Check whether the controller has a hardware RTC, and what backup it uses, during selection.
- Use only the manufacturer-specified battery, and replace it on schedule, not only after a low warning.
- Keep a record of battery replacement dates and the next due date, and label the CPU or cabinet.
- Monitor battery-low, battery-failed, and clock-valid status bits in the program, and alarm on them.
- Back up the project and retentive data before replacing a battery.
- Synchronize to a reliable network time source, and designate a single time authority per plant.
- Log in UTC where practical, and display local time to operators.
- Handle DST transitions explicitly for calendar-based schedules and daily totals.
- Prefer slewing over stepping for large corrections where timing logic is sensitive.
- Use hardware timestamping and PTP or IRIG-B for sequence-of-events requirements.
- Do not rely on program scan timestamps for millisecond accuracy.
- Use the clock-valid flag to gate time-dependent logic, and mark records made with an invalid clock.
- Keep hot-enclosure temperature in check to preserve RTC accuracy and battery life.
- Test power-off behavior and the clock-retention time during commissioning.
- Keep fresh spare batteries on site, stored according to the manufacturer's guidance.

### Common Pitfalls

- **Assuming the battery lasts forever:** Lithium cells age even when lightly loaded, so replace on schedule.
- **Ignoring the shared load:** The same battery may also back up SRAM, shortening its life.
- **Using the wrong battery:** Wrong chemistry, voltage, or size can cause data loss or damage.
- **Replacing the battery with the CPU unpowered when the manual requires power on:** The clock and retentive data are lost.
- **Trusting a default-date clock:** Timestamps look valid but are wrong, so check the clock-valid flag.
- **Confusing UTC and local time:** Logs and schedules are offset by hours.
- **Ignoring DST:** A scheduled action is skipped or runs twice on transition days.
- **Using scan timestamps for event ordering:** Events from different inputs appear in the wrong order.
- **Allowing large time steps during active timing logic:** Time-based sequences are disrupted.
- **Multiple conflicting time sources:** Devices continually correct one another.
- **Neglecting temperature:** A hot enclosure degrades both RTC accuracy and battery life.
- **Leaving spare controllers on the shelf for years:** The battery may be depleted before installation.
- **No monitoring of battery status:** Failure is discovered only after data loss.

**Key Points**

- The RTC keeps calendar date and time-of-day using a 32.768 kHz crystal, divider chain, and counters, and relies on a backup source to run while the PLC is off.
- Backup sources include lithium primary cells, supercapacitors, rechargeable cells, and hybrids, each with different duration and maintenance trade-offs.
- RTC drift follows $\Delta t = (\varepsilon_{ppm}/10^{6}) \cdot T$, so 1 ppm is about 2.6 seconds per month, and temperature increases the error through the crystal's parabolic curve.
- Battery life depends on RTC and memory load, temperature, self-discharge, and aging, so calendar-based replacement intervals are used even when calculations suggest longer life.
- Battery-low, battery-failed, and clock-valid status should be monitored in the program and alarmed.
- Time synchronization (SNTP, NTP, PTP, GNSS, IRIG-B) improves accuracy, and the synchronization interval and residual error determine the worst-case time error.
- Use UTC for logging, handle time zones and DST explicitly, and prefer slewing over stepping for large corrections.
- Scan-time timestamps have an error of up to one scan plus the filter time, so sequence-of-events applications need hardware timestamping.
- Battery replacement requires the correct cell type, polarity, ESD precautions, a backup beforehand, and verification of clock and data afterward.
- Always confirm RTC specifications, battery type, replacement procedure, and synchronization options in the manufacturer's documentation.

**Conclusion**

The real time clock and its backup source give a PLC a dependable sense of time that supports alarm timestamps, schedules, logs, and synchronized operation across a plant. Reliable timekeeping depends on a suitable oscillator and temperature environment, a properly sized and maintained backup source, effective synchronization with a trusted reference, and clear handling of UTC, local time, and daylight saving transitions. Monitoring battery and clock-valid status, replacing batteries on schedule, and using hardware timestamping where precise event ordering is needed all strengthen the design. Because RTC accuracy, backup type, battery life, replacement procedures, and synchronization features differ among products, validate every design decision against the manufacturer's current documentation and test power-loss and replacement behavior during commissioning.

**Related Topics**

- Memory Types and Retention
- Power Supply Modules and Sizing
- Time Synchronization with NTP and PTP
- Sequence of Events Recording and Hardware Timestamping
- Event Logging and Diagnostic Buffers
- Date and Time Functions in IEC 61131-3
- Battery-Backed SRAM and FRAM Alternatives
- Memory Cards and Firmware
- CPU Architecture and Processing
- GNSS and IRIG-B Time Distribution
- Daylight Saving Time and Time Zone Handling
- CPU Diagnostics and Troubleshooting