## Data Types, Scaling, and Engineering Units


### Introduction

Every value exchanged between industrial devices has three layers of meaning that must be agreed upon by sender and receiver:

- **Data type**: how the bits of a value are interpreted (unsigned or signed integer, floating point, bit string, string, time).
- **Scaling**: how the transmitted number (the **raw value** or **counts**) relates to the physical quantity it represents.
- **Engineering unit**: the physical unit in which the scaled result is expressed (bar, °C, m³/h, rpm).

A raw value of 13824 means nothing by itself. Only the type (`INT`), the scaling (0 to 27648 counts spans 0 to 10 bar), and the unit (bar) together give the meaning: 5.00 bar. If any layer is wrong, the receiver computes a wrong number. The error is usually **silent**, because the frame is valid and every checksum passes.

The related topic of byte order, word order and bit numbering determines how the octets of a multi-byte value are arranged on the wire. This reference starts after that step: once the octets have been assembled into a typed number, how is that number turned into a trustworthy engineering value, and how is the result described, validated and exchanged?

```mermaid
flowchart LR
    P["Physical quantity - for example pressure"] --> S["Sensor and transmitter"]
    S --> AI["Analog signal - 4 to 20 mA"]
    AI --> ADC["ADC - counts"]
    ADC --> RAW["Raw value - INT or UINT on the bus"]
    RAW --> SC["Scaling - gain and offset"]
    SC --> EU["Engineering value with unit"]
    EU --> Q["Quality, limits and timestamp"]
    Q --> APP["Control, alarms, HMI, historian"]
```

### Elementary Data Types

#### IEC 61131-3 Data Types

IEC 61131-3 defines the elementary types used in PLC programming. Fieldbus profiles and OPC UA have corresponding types.

| Type | Size | Range or format | Typical use |
| --- | --- | --- | --- |
| `BOOL` | 1 bit (stored in 1 byte or more) | FALSE or TRUE | Discrete signals, flags |
| `SINT` / `USINT` | 8 bit | -128 to 127 / 0 to 255 | Small counters, enumerations |
| `INT` / `UINT` | 16 bit | -32768 to 32767 / 0 to 65535 | Raw analog values, setpoints in scaled form |
| `DINT` / `UDINT` | 32 bit | -2147483648 to 2147483647 / 0 to 4294967295 | Counters, totalizers, positions |
| `LINT` / `ULINT` | 64 bit | $\pm 9.22\times10^{18}$ / up to $1.84\times10^{19}$ | Long totalizers, timestamps |
| `REAL` | 32 bit | IEEE 754 binary32, about 7 decimal digits | Process values, setpoints |
| `LREAL` | 64 bit | IEEE 754 binary64, about 15 to 16 decimal digits | High-precision calculations, accumulators |
| `BYTE` / `WORD` / `DWORD` / `LWORD` | 8 / 16 / 32 / 64 bit | Bit strings with no numeric meaning | Status words, bit masks |
| `TIME` | Implementation dependent (often 32 bit, ms) | Duration | Timers, delays |
| `DATE`, `TOD`, `DT` | Implementation dependent | Calendar date and time of day | Timestamps in programs |
| `STRING` / `WSTRING` | Variable | Single-byte or UTF-16 characters | Names, messages, recipe identifiers |

Details such as the memory size of `BOOL`, the resolution of `TIME` and the default string length vary by vendor and runtime, so verify them for the target platform.

#### Corresponding Types in Other Systems

| IEC 61131-3 | Siemens S7 | Rockwell Logix | Modbus | OPC UA | CANopen | C / C++ (`<stdint.h>`) |
| --- | --- | --- | --- | --- | --- | --- |
| `BOOL` | `Bool` | `BOOL` | Coil / discrete input | `Boolean` | `BOOLEAN` | `bool` |
| `SINT` | `SInt` | `SINT` | Part of a register | `SByte` | `INTEGER8` | `int8_t` |
| `USINT` | `USInt` | – | Part of a register | `Byte` | `UNSIGNED8` | `uint8_t` |
| `INT` | `Int` | `INT` | 1 register | `Int16` | `INTEGER16` | `int16_t` |
| `UINT` | `UInt` | – | 1 register | `UInt16` | `UNSIGNED16` | `uint16_t` |
| `DINT` | `DInt` | `DINT` | 2 registers | `Int32` | `INTEGER32` | `int32_t` |
| `UDINT` | `UDInt` | – | 2 registers | `UInt32` | `UNSIGNED32` | `uint32_t` |
| `LINT` | `LInt` | `LINT` | 4 registers | `Int64` | `INTEGER64` | `int64_t` |
| `REAL` | `Real` | `REAL` | 2 registers | `Float` | `REAL32` | `float` |
| `LREAL` | `LReal` | – | 4 registers | `Double` | `REAL64` | `double` |
| `STRING` | `String` | `STRING` | Packed registers | `String` | `VISIBLE_STRING` | `char[]` |

Rockwell Logix has historically offered signed types only for its main integer types, and newer firmware adds unsigned variants in some contexts. Modbus has no native data types beyond the 1-bit coil and the 16-bit register, so every other type is a convention between the two ends.

#### Choosing a Type

| Situation | Recommended type | Reason |
| --- | --- | --- |
| Raw analog counts from an I/O module | `INT` or `UINT` as the module defines | Matches the module's data format |
| Calculated process value, setpoint | `REAL` | Wide range, no manual scaling |
| Totalizer, energy counter, production count | `DINT`, `ULINT` or `LREAL` | Integers stay exact beyond $2^{24}$ |
| Status flags | `WORD` or `DWORD` with named bits | Compact, no accidental arithmetic |
| Enumerated state (mode, recipe step) | `USINT` or `UINT` with a documented table | Compact, comparable |
| Time stamps | `LINT`/`ULINT` or a defined timestamp structure | Wide range, no 2038 problem |
| Money-like or exact decimal quantities | Scaled integer | Avoids binary rounding of decimal fractions |

### Representation Limits of Numeric Types

#### Integer Resolution and Overflow

An $n$-bit unsigned integer has $2^{n}$ distinct codes. For a span $FS$ mapped onto the full code range, the resolution (size of one count) is:

$$\Delta = \frac{FS}{2^{n}}$$

Resolution is not accuracy. A 16-bit converter can resolve a very small change, but the sensor, the amplifier and noise may limit the achievable accuracy to far fewer effective bits.

| Bits | Codes | Resolution over 10 V | Resolution over a 16 mA span (4 to 20 mA) |
| --- | --- | --- | --- |
| 8 | 256 | 39.1 mV | 62.5 µA |
| 10 | 1024 | 9.77 mV | 15.6 µA |
| 12 | 4096 | 2.44 mV | 3.91 µA |
| 14 | 16384 | 0.610 mV | 0.977 µA |
| 16 | 65536 | 0.153 mV | 0.244 µA |

Counters wrap around silently on overflow. A 16-bit counter incremented at 1 kHz wraps after about 65.5 s, and a 32-bit counter after about 49.7 days. Consumers should compute differences with modular arithmetic: `(new - old) & 0xFFFF` for a 16-bit counter.

#### Floating-Point Limits

IEEE 754 binary32 (`REAL`) has 24 bits of significand precision. Consequences for industrial values:

- Integers are exactly representable only up to $2^{24}=16777216$. A totalizer kept in a `REAL` stops counting in steps of 1 beyond that value.
- Decimal fractions such as 0.1 are generally inexact, so equality comparison fails. Use a tolerance: $|a-b| \le \epsilon$.
- The relative rounding error (unit roundoff) is $2^{-24}\approx 6.0\times10^{-8}$.
- Adding a small number to a large one can lose the small number entirely (**absorption**). Accumulate in `LREAL`, or add the increments to an integer.

For every floating-point value, the spacing between neighboring representable numbers grows with magnitude. Near a value $x$ the spacing is approximately $|x|\cdot 2^{-23}$.

**Example**

```python
import numpy as np

total = np.float32(16777216.0)
print(total + np.float32(1.0) == total)

acc32, acc64 = np.float32(0.0), 0.0
for _ in range(10_000_000):
    acc32 += np.float32(0.1)
    acc64 += 0.1
print(float(acc32), acc64)
```

**Output**

```plaintext
True
1087937.0 999999.9998389754
```

The first line shows that adding 1 to a binary32 value at 16777216 changes nothing. The second shows a `REAL` accumulator drifting to a value about 8.8 percent too high after ten million additions of 0.1, whereas the binary64 accumulator stays close to the exact answer of 1,000,000. The exact drift of the binary32 sum depends on the evaluation order and hardware, so treat the printed number as illustrative.

#### Special Floating-Point Values

| Value | Meaning | Handling advice |
| --- | --- | --- |
| NaN | Not a number, often an invalid measurement | Test with `isnan` before use. Never compare with `==`. |
| +Infinity, -Infinity | Overflow or division by zero | Check before using in control equations |
| -0 | Negative zero | Compares equal to +0 but has a different bit pattern |
| Subnormal | Very small values near zero with reduced precision | A byte-order error often produces subnormal numbers that display as 0.000 |

Some devices signal an invalid reading with NaN, others with a sentinel such as -9999 or 32767, and others with a status bit. The convention varies by device and must be documented in the signal list.

### Scaling

#### Why Scaling Exists

Scaling converts between three representations of the same quantity:

- **Physical value**: the real quantity in engineering units (for example 7.3 bar).
- **Signal value**: the electrical or protocol-level quantity (for example 13.17 mA).
- **Raw value (counts)**: the integer code from the converter or transmitted on the bus (for example 15 346).

Scaling is needed because analog converters, drives and many fieldbus devices exchange integers, because integers are compact and cheap to process, and because the same physical device (a 0 to 6 bar and a 0 to 16 bar transmitter) produces the same raw range for different engineering ranges.

#### Linear Scaling

The standard two-point linear relationship between raw counts $r$ and engineering value $x$:

$$x = x_{lo} + \left(r - r_{lo}\right)\,\frac{x_{hi} - x_{lo}}{r_{hi} - r_{lo}}$$

This is equivalent to the gain/offset form:

$$x = k\,r + b, \qquad k = \frac{x_{hi}-x_{lo}}{r_{hi}-r_{lo}}, \qquad b = x_{lo} - k\,r_{lo}$$

The inverse (needed for writing setpoints and analog outputs) is:

$$r = r_{lo} + \left(x - x_{lo}\right)\frac{r_{hi}-r_{lo}}{x_{hi}-x_{lo}}$$

When the inverse is computed, the result must be **rounded** to the nearest integer and **clamped** to the legal raw range, to avoid wrap-around when the value is stored in a narrower type.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img" aria-labelledby="scaleTitle">
<title id="scaleTitle">Linear Scaling of a 4-20 mA Transmitter (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Linear Scaling of a 4-20 mA Transmitter (svg_diagram)</text>
<line x1="110" y1="270" x2="680" y2="270" stroke="currentColor" stroke-width="2" />
<line x1="110" y1="270" x2="110" y2="50" stroke="currentColor" stroke-width="2" />
<line x1="110" y1="250" x2="660" y2="70" stroke="#3b82f6" stroke-width="3" />
<line x1="110" y1="250" x2="110" y2="250" stroke="currentColor" />
<line x1="110" y1="160" x2="385" y2="160" stroke="currentColor" stroke-dasharray="5 4" />
<line x1="385" y1="160" x2="385" y2="270" stroke="currentColor" stroke-dasharray="5 4" />
<circle cx="385" cy="160" r="5" fill="#ef4444" />
<circle cx="110" cy="250" r="4" fill="#f59e0b" />
<circle cx="660" cy="70" r="4" fill="#f59e0b" />
<text x="395" y="150" font-family="sans-serif" font-size="12" fill="currentColor">12 mA = 50 percent = 3 bar for a 0 to 6 bar range</text>
<text x="120" y="268" font-family="sans-serif" font-size="11" fill="currentColor">4 mA (0 bar, raw 0)</text>
<text x="560" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">20 mA (6 bar, raw 27648)</text>
<text x="395" y="305" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Signal or raw counts (x axis)</text>
<text x="40" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor" transform="rotate(-90 40 160)">Engineering value (y axis)</text>
</svg>

**Example**

A general scaling and inverse-scaling function with range limiting, used for a 0 to 6 bar transmitter on a module with a nominal range of 0 to 27648 counts:

```python
def scale(raw, raw_lo, raw_hi, eng_lo, eng_hi, clamp=False):
    if clamp:
        raw = min(max(raw, raw_lo), raw_hi)
    return eng_lo + (raw - raw_lo) * (eng_hi - eng_lo) / (raw_hi - raw_lo)

def unscale(eng, raw_lo, raw_hi, eng_lo, eng_hi, dtype_min=-32768, dtype_max=32767):
    raw = raw_lo + (eng - eng_lo) * (raw_hi - raw_lo) / (eng_hi - eng_lo)
    return int(min(max(round(raw), dtype_min), dtype_max))

print(f"{scale(13824, 0, 27648, 0.0, 6.0):.3f} bar")
print(f"{scale(20736, 0, 27648, 0.0, 6.0):.3f} bar")
print(unscale(4.5, 0, 27648, 0.0, 6.0))
print(unscale(99.0, 0, 27648, 0.0, 6.0))
```

**Output**

```plaintext
3.000 bar
4.500 bar
20736
32767
```

The last line shows the clamp: a setpoint of 99 bar on a 6 bar range would overflow the `INT` raw type, so it is limited to 32767. In a real application, limit the engineering value to the permitted setpoint range before converting, so the actuator never receives an out-of-range command.

#### Typical Analog Ranges and Counts

| Signal | Typical electrical range | Example raw range | Notes |
| --- | --- | --- | --- |
| 0 to 10 V | 0 to 10 V | 0 to 27648 (Siemens nominal), 0 to 32767, 0 to 4095 | Some modules allow over-range headroom |
| ±10 V | -10 to +10 V | -27648 to 27648 | Signed, zero at mid-scale |
| 4 to 20 mA | 4 to 20 mA | 0 to 27648 for 4 to 20 mA | Live zero allows wire-break detection |
| 0 to 20 mA | 0 to 20 mA | 0 to 27648 | No live zero |
| Thermocouple, RTD (Pt100) | µV to mV, ohms | Temperature in 0.1 °C units (for example 1000 means 100.0 °C) | Module dependent |

Raw ranges are module specific. Siemens analog input modules commonly use 27648 as the 100 percent value with headroom above it (up to about 32511) and diagnostic codes near 32767. Always read the module manual.

#### Live Zero and Fault Detection

A **live zero** (4 mA for 0 percent) lets the system tell a valid zero reading from a broken wire or a failed transmitter. The NAMUR recommendation NE 43 defines the signal ranges for fault indication on 4 to 20 mA signals. Typical values (verify against the standard and the device manual):

| Current | Meaning |
| --- | --- |
| Below 3.6 mA (failure signal range below) | Sensor or transmitter failure, or wire break (0 mA) |
| 3.8 to 20.5 mA | Valid measuring range, including a small overshoot margin |
| Above 21 mA | Failure signal, high side |

Applications should treat a reading outside the valid range as **bad quality** instead of scaling it into a plausible-looking engineering value.

#### Non-Linear Scaling

Not every sensor is linear. Typical non-linear conversions:

| Sensor or quantity | Relationship | Typical handling |
| --- | --- | --- |
| Differential-pressure flow meter | $Q \propto \sqrt{\Delta p}$ | Square-root extraction, often with low-flow cutoff |
| Thermocouple | Polynomial, standardized tables (IEC 60584) | Linearization in the transmitter or module |
| RTD (Pt100) | Callendar-Van Dusen equation (IEC 60751) | Module linearization |
| Tank volume (horizontal cylinder, conical bottom) | Geometric function of level | Strapping table with interpolation |
| Thermistor (NTC) | Steinhart-Hart equation | Calculation or table |
| Valve flow characteristic | Equal percentage, quick opening | Characterization function |

For a differential-pressure flow meter, the flow in percent of the span follows:

$$Q_{\%} = 100\sqrt{\frac{\Delta p_{\%}}{100}}$$

Because the slope of the square root becomes infinite at zero, small noise on the pressure signal is greatly amplified at low flow, and a **low-flow cutoff** (for example set the flow to zero below 1 to 5 percent) is normally applied.

**Example**

Piecewise-linear interpolation through a strapping table, as used for tank level to volume:

```python
import bisect

levels  = [0.0, 0.5, 1.0, 1.5, 2.0]            # m
volumes = [0.0, 3.2, 9.8, 18.4, 25.0]          # m3

def level_to_volume(h):
    if h <= levels[0]:
        return volumes[0]
    if h >= levels[-1]:
        return volumes[-1]
    i = bisect.bisect_right(levels, h) - 1
    f = (h - levels[i]) / (levels[i + 1] - levels[i])
    return volumes[i] + f * (volumes[i + 1] - volumes[i])

for h in (0.25, 1.25, 1.9):
    print(f"{h:.2f} m -> {level_to_volume(h):.2f} m3")
```

**Output**

```plaintext
0.25 m -> 1.60 m3
1.25 m -> 14.10 m3
1.90 m -> 23.04 m3
```

#### Fixed-Point Scaling and Q Formats

A **scaled integer** transmits a decimal value as an integer multiplied by a power of ten, for example 234.5 °C as 2345 with a factor of 0.1. A **Q format** (Qm.n) uses a binary scaling: $m$ integer bits and $n$ fractional bits, so the value is the raw integer divided by $2^{n}$.

| Representation | Raw | Factor | Value |
| --- | --- | --- | --- |
| Decimal scaled integer, tenths | 2345 | 0.1 | 234.5 |
| Percent with two decimals | 7525 | 0.01 | 75.25 percent |
| Q15 (signed 16-bit, 15 fractional bits) | 16384 | $2^{-15}$ | 0.5 |
| Q8.8 (16-bit, 8 fractional bits) | 0x0180 (384) | $2^{-8}$ | 1.5 |
| Q16.16 (32-bit) | 0x00018000 | $2^{-16}$ | 1.5 |

Fixed-point arithmetic uses integer operations and is common in drives, DSPs and small microcontrollers without a floating-point unit. A multiplication of two Qm.n values yields a Q(2m).(2n) result, so the product needs a right shift by $n$ bits, with attention to overflow and rounding.

The range of a signed Qm.n value stored in $m+n$ bits is $-2^{m-1}$ to $2^{m-1}-2^{-n}$, and its resolution is $2^{-n}$.

**Example**

```python
def to_q(value, frac_bits, bits=16, signed=True):
    raw = round(value * (1 \<\< frac_bits))
    lo = -(1 << (bits - 1)) if signed else 0
    hi = (1 << (bits - 1)) - 1 if signed else (1 << bits) - 1
    return max(lo, min(hi, raw))

def from_q(raw, frac_bits):
    return raw / (1 << frac_bits)

def q_mul(a, b, frac_bits):
    return (a * b + (1 << (frac_bits - 1))) \>\> frac_bits   # rounded

a, b = to_q(1.5, 8), to_q(2.25, 8)
print(a, b, q_mul(a, b, 8), from_q(q_mul(a, b, 8), 8))
```

**Output**

```plaintext
384 576 864 3.375
```

#### Scaling Location: Device, Gateway, Controller or SCADA

The same scaling must be applied exactly once on the path from sensor to display. Common architectures:

| Where scaling happens | Advantages | Risks |
| --- | --- | --- |
| In the field device (transmitter delivers engineering units, for example a `REAL`) | Raw range and unit are private to the device, fewer errors downstream | Requires a typed value and a unit definition in the protocol |
| In the I/O module (module delivers counts for a configured range) | Standard modules, flexible | Controller must know the module configuration |
| In the controller (PLC converts counts to engineering units) | One place with the program logic, easy to audit | Duplicated formulas, copy-paste errors |
| In a gateway or protocol converter | Isolates legacy devices from modern systems | Hidden transformation, hard to trace |
| In SCADA, HMI or historian tags | Quick to change | Different clients may disagree, controller and display can diverge |

Rules of thumb:

- Scale **once**, and document where.
- Keep the raw value available for diagnostics.
- Store the scaling parameters (range, factor, offset, unit) in configuration, not hard-coded in several places.
- When the transmitter range is changed in the field, update the controller scaling in the same change.

### Engineering Units

#### Units and Dimensions

An engineering unit identifies the physical quantity and its scale. The SI system (International System of Units) defines seven base units and many derived units:

| Quantity | SI unit | Common industrial units |
| --- | --- | --- |
| Length, level | m | mm, cm, in, ft |
| Mass | kg | g, t, lb |
| Time | s | ms, min, h |
| Electric current | A | mA |
| Temperature | K | °C, °F |
| Pressure | Pa | kPa, bar, mbar, psi, mmH₂O, inHg |
| Volume flow | m³/s | m³/h, L/min, gpm |
| Mass flow | kg/s | kg/h, t/h, lb/h |
| Energy | J | kWh, MWh, kcal, BTU |
| Power | W | kW, MW, hp |
| Frequency | Hz | rpm (rotational speed) |
| Torque | N·m | lbf·ft |
| Voltage | V | mV, kV |

Each unit expresses a **dimension** (length, pressure, flow). Dimensional analysis catches many errors: two quantities can only be added or compared if they share a dimension.

#### Conversion Factors

| Conversion | Relationship | Type |
| --- | --- | --- |
| °C to K | $K = °C + 273.15$ | Offset |
| °C to °F | $°F = 1.8\,°C + 32$ | Gain and offset |
| bar to Pa | $1\ \text{bar} = 100\,000\ \text{Pa}$ | Gain |
| bar to psi | $1\ \text{bar} \approx 14.5038\ \text{psi}$ | Gain |
| psi to kPa | $1\ \text{psi} \approx 6.89476\ \text{kPa}$ | Gain |
| m³/h to L/min | $1\ \text{m}^3/\text{h} = 16.667\ \text{L/min}$ | Gain |
| US gallon to L | $1\ \text{gal}\approx 3.78541\ \text{L}$ | Gain |
| kWh to MJ | $1\ \text{kWh} = 3.6\ \text{MJ}$ | Gain |
| rpm to rad/s | $\omega = 2\pi n/60$ | Gain |
| hp (mechanical) to kW | $1\ \text{hp} \approx 0.7457\ \text{kW}$ | Gain |

Temperature **differences** convert with the gain only. A change of 10 °C equals a change of 18 °F, not 50 °F. Mixing absolute temperatures and temperature differences is a frequent source of error in heat-balance calculations.

Pressure has several reference conventions:

| Suffix | Meaning |
| --- | --- |
| `a` (abs) | Absolute, referenced to vacuum |
| `g` (gauge) | Relative to atmospheric pressure |
| `d` (differential) | Difference between two pressures |

For example, 0 barg is about 1.013 bara at sea level. Gas-law and flow calculations need absolute values.

**Example**

```python
def c_to_f(c):    return c * 1.8 + 32.0
def bar_to_psi(p): return p * 14.5038
def m3h_to_lmin(q): return q * 1000.0 / 60.0

print(f"{c_to_f(85.0):.1f} F")
print(f"{bar_to_psi(6.0):.2f} psi")
print(f"{m3h_to_lmin(12.0):.1f} L/min")
```

**Output**

```plaintext
185.0 F
87.02 psi
200.0 L/min
```

#### Unit Representation in Protocols and Profiles

| System | How units are carried |
| --- | --- |
| **HART** | Unit code in the device variable response. A byte from the HART unit code table (for example 6 = bar, 32 = °C). The primary variable is an IEEE 754 float. |
| **OPC UA** | `EUInformation` structure (namespace URI, UnitId, display name, description). The recommended unit identifiers come from the UN/CEFACT Recommendation 20 (common codes such as `BAR`, `CEL`). Value ranges are described by the `EURange` property (low and high). |
| **PROFIBUS PA / PROFIBUS and PROFINET profiles (PA Profile, PROFIdrive)** | Unit codes in the profile, process values are a 5-byte structure (4-byte float and 1-byte status) in PA |
| **Foundation Fieldbus** | Unit codes in the function block parameter `XD_SCALE` and `OUT_SCALE` (EU at 100 percent, EU at 0 percent, units index, decimal places) |
| **IO-Link** | Unit code in the process data description (IODD), together with gradient and offset for scaling |
| **CANopen (CiA 301 and profiles such as CiA 402)** | Object dictionary entries carry scaling and units defined in the device profile or EDS. SI units and prefix coding exist in some objects (CiA 301 defines a physical dimension index and notation index for object scaling). |
| **Modbus** | None. Units, scale and decimals are only in the vendor's register map. |
| **Sparkplug B / MQTT JSON** | Optional metadata (properties such as engineering unit, range) alongside the metric, or only in the topic and naming convention |
| **MTConnect, OPC UA companion specifications** | Units as part of the data item definition |
| **Digital twin and semantic models (Asset Administration Shell, ECLASS, IEC CDD)** | Units as part of a property's semantic definition |

A system that stores only a number loses the unit on the way. Prefer protocols and information models that carry the **unit with the value** or reference it in the signal definition.

#### Handling Unit Mismatches

Typical failure modes:

- A device reports flow in m³/h, but the PLC program and the HMI assume L/min.
- A device is reconfigured from °C to °F from its local display, and nothing else changes.
- A project is exported to a customer using imperial units, and some tags still hold metric values.
- Pressure is exchanged as gauge by one device and absolute by another.

Countermeasures:

1. Use **one unit per quantity** inside the control system (usually SI or the plant standard), and convert at the boundary.
2. Store the unit as an attribute of each signal in the **signal list** or tag database.
3. Read the unit from the device when the protocol supports it (HART unit code, OPC UA `EUInformation`), and raise an alarm on a mismatch with the configured unit.
4. Do not allow field technicians to change the unit on a device without a change procedure that updates the controller.
5. Add range checks. A temperature of 185 in a loop that expects 85 °C suggests an °F reading.

The well-known loss of the NASA Mars Climate Orbiter in 1999 was attributed in its investigation report to a mismatch between imperial and metric units of impulse in software that exchanged data between two teams. The lesson applies to industrial systems of any size.

### Range, Limits, Quality and Timestamps

A transmitted value is more useful with metadata. A complete process signal normally includes:

| Attribute | Purpose |
| --- | --- |
| Value | The scaled number |
| Engineering unit | Meaning of the number |
| Range (EU low and high) | Instrument span, used for scaling, trending and validation |
| Quality / status | Good, uncertain or bad, with a reason such as sensor fault, out of range or communication failure |
| Timestamp | When the value was measured, preferably at the source in UTC |
| Alarm limits and deadband | Thresholds for alarming and event reporting |
| Resolution or decimals | Display precision |

**Quality** is defined in models such as the OPC UA `StatusCode` (Good, Uncertain, Bad with sub-codes), the PROFIBUS PA status byte, the Foundation Fieldbus status byte and the OPC Classic quality word. For example, the PROFIBUS PA status byte has quality bits, a substatus and limit bits, so the controller can see that the value is "uncertain, last usable value" or "good, high limited".

Practices:

- Do not feed a **bad quality** value into a control loop without a defined reaction (hold last value, switch to manual, use a substitute value).
- Distinguish **out-of-range** (the measurement is beyond the instrument span), **clamped** (the system limited it) and **failure** (no valid measurement).
- Preserve the quality of derived values: a calculation based on a bad input produces a bad result.
- Timestamp at the **source** when possible. Receiver timestamps include network delay and jitter, which blurs the order of events.

#### Analog Value Percentage Representation

Valves, dampers and drives often exchange values as a percentage of span. The relationship between the 0 to 100 percent value and the physical range is:

$$x = x_{lo} + \frac{p}{100}\,(x_{hi} - x_{lo})$$

A transmitter with range 0 to 6 bar reading 50 percent represents 3 bar, and one with range -1 to 5 bar at 50 percent represents 2 bar. Percent of span is not percent of reading, and tolerances are quoted one way or the other depending on the instrument, so check the data sheet.

### Accuracy, Resolution and Error Propagation

#### Terminology

| Term | Definition |
| --- | --- |
| **Resolution** | Smallest change that the system can represent or detect (one count) |
| **Accuracy** | Closeness of the reading to the true value, normally given as a percent of span, percent of reading or an absolute value |
| **Precision (repeatability)** | Closeness of repeated readings under identical conditions |
| **Linearity** | Deviation from a straight line between the endpoints |
| **Drift** | Slow change of the reading over time or temperature |
| **Quantization error** | Rounding error of the converter, at most $\pm\tfrac12$ count |
| **Offset and gain error** | Constant and proportional deviations of the transfer function |

#### Total Error Estimation

Independent error components are often combined as a root sum of squares (RSS), while systematic errors are better added linearly as a worst case:

$$\epsilon_{RSS} = \sqrt{\epsilon_1^{2} + \epsilon_2^{2} + \dots + \epsilon_n^{2}}$$

**Example**

A pressure measurement chain with a 0 to 10 bar span consists of a transmitter (±0.25 percent of span), a 12-bit input module (±0.1 percent of span, plus ±0.5 count of quantization) and a 250 Ω resistor with negligible error:

```python
import math

span = 10.0                              # bar
transmitter = 0.25 / 100 * span          # bar
module_acc  = 0.10 / 100 * span          # bar
quant       = 0.5 * span / 4096          # bar, half a count of a 12-bit converter

rss   = math.sqrt(transmitter**2 + module_acc**2 + quant**2)
worst = transmitter + module_acc + quant
print(f"quantization: {quant*1000:.2f} mbar")
print(f"RSS error   : {rss*1000:.2f} mbar ({rss/span*100:.3f} percent of span)")
print(f"worst case  : {worst*1000:.2f} mbar ({worst/span*100:.3f} percent of span)")
```

**Output**

```plaintext
quantization: 1.22 mbar
RSS error   : 26.93 mbar (0.269 percent of span)
worst case  : 28.72 mbar (0.287 percent of span)
```

The result shows that the transmitter dominates, and a 16-bit module would not improve the total accuracy noticeably. Increasing the resolution beyond the accuracy of the sensor adds digits but not information.

#### Display Precision and Rounding

Show only as many decimals as the measurement supports. A value with 0.25 percent accuracy over a 10 bar span (±25 mbar) should be displayed with at most two decimals (for example 5.43 bar). Showing 5.4287 bar suggests a precision that does not exist. Round for display only, and keep full precision in calculations to avoid accumulating rounding error.

### Signal Conditioning in the Data Path

Raw values are often noisy and benefit from processing before use. Common functions applied after scaling:

| Function | Purpose | Notes |
| --- | --- | --- |
| **Filtering** (first-order low pass, moving average) | Reduce noise | Adds lag, which must be considered in control loops |
| **Deadband** | Suppress small changes for event reporting | The maximum error at the receiver is bounded by the deadband |
| **Clamping** | Limit values to a legal range | Do not hide failures, flag quality as well |
| **Rate limiting** | Reject physically impossible jumps | Useful for detecting spikes and wire faults |
| **Substitution** | Replace a bad value with a safe one | Document the substitute and flag the quality |
| **Offset trimming / calibration** | Compensate for sensor deviations | Keep the calibration data with the device |
| **Linearization** | Correct non-linear sensors | Table or polynomial |
| **Temperature and pressure compensation** | Correct gas flow to standard conditions | Needs absolute pressure and temperature |

A first-order discrete low-pass filter with smoothing factor $\alpha$ is:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

where $T_s$ is the sample time and $T_f$ the filter time constant.

**Example**

```python
def lowpass(samples, ts, tf, y0=None):
    a = ts / (tf + ts)
    y = samples[0] if y0 is None else y0
    out = []
    for x in samples:
        y = y + a * (x - y)
        out.append(round(y, 2))
    return out

step = [0.0] * 3 + [10.0] * 7
print(lowpass(step, ts=0.1, tf=0.4))
```

**Output**

```plaintext
[0.0, 0.0, 0.0, 2.0, 3.6, 4.88, 5.9, 6.72, 7.38, 7.9]
```

After a step, the filtered value reaches about 63 percent of the change after roughly one time constant (here four samples after the step, as the factor $\alpha$ equals 0.2 per sample). Heavy filtering reduces noise but delays the response, which can destabilize a fast loop.

### Data Types and Scaling Across Protocols

| Protocol | How engineering values are typically exchanged |
| --- | --- |
| **Modbus** | 16-bit registers. Values are raw integers with vendor-defined scale (for example tenths), or floats spanning two registers. Units and scale appear only in the manual. |
| **PROFIBUS PA** | Process values as 32-bit float plus a status byte. Standardized by the PA Profile with unit codes and range parameters. |
| **PROFINET with PROFIdrive** | Normalized values (for example speed as 16-bit or 32-bit with a normalization reference such as 0x4000 equal to 100 percent of the reference speed). |
| **EtherNet/IP and CIP** | Typed attributes (INT, DINT, REAL) with units defined by the device profile. CIP engineering unit codes exist in the specification for parameters. |
| **CANopen** | Object dictionary with a data type per object. Profiles such as CiA 402 define the unit and scaling (for example factor group objects convert user units to internal increments). |
| **HART** | IEEE 754 float for process variables, with a unit code per variable, plus the loop current in mA. |
| **OPC UA** | Typed `Variant`, `EURange`, `EUInformation`, `StatusCode`, source and server timestamps. The richest model in common use. |
| **MQTT / Sparkplug B** | Typed metrics (Int, Float, Double, Boolean, String, DateTime) with optional properties. Units are optional metadata. |
| **IO-Link** | Process data with a data type, gradient and offset defined in the IODD file. |
| **IEC 61850** | Analog values as `AnalogueValue` (integer `i` or float `f`) with scale factor and offset in the configuration (`ScaledValueConfig`) and units in the data attributes (`Unit` from the SI unit enumeration). |

#### Example: The PROFIdrive Normalization Principle

PROFIdrive drives exchange speed setpoints and actual values as normalized 16-bit words. The value 0x4000 (16384) represents 100 percent of a reference speed $n_{ref}$ (configured in the drive). The speed in the application is then:

$$n = \frac{N}{16384}\; n_{ref}$$

For $n_{ref}=3000$ rpm, a word of 0x2000 (8192) means 1500 rpm, and values up to just below 0x7FFF allow overshoot to nearly 200 percent. Negative numbers mean the opposite direction of rotation. If the reference speed in the controller and in the drive differ, every speed is wrong by the ratio of the two.

**Example**

```python
def pd_to_rpm(word, n_ref):
    if word >= 0x8000:
        word -= 0x10000
    return word / 16384 * n_ref

for w in (0x4000, 0x2000, 0xE000):
    print(f"0x{w:04X} -> {pd_to_rpm(w, 3000):7.1f} rpm")
```

**Output**

```plaintext
0x4000 ->  3000.0 rpm
0x2000 ->  1500.0 rpm
0xE000 -> -1500.0 rpm
```

#### Example: Scaling via Gradient and Offset in IO-Link

An IO-Link device with a 16-bit signed process value described in its IODD with a gradient of 0.1 and an offset of 0 delivers raw 253 for 25.3 °C. A device with gradient 0.01 and offset -50 delivers raw 7530 for 25.3 °C. The IODD, which the IO-Link master or engineering tool reads, carries this information, so the controller does not need hard-coded constants if the tooling supports it.

### Documenting a Signal: The Signal List

A signal list (also called an I/O list or tag database) is the single reference that connects every layer discussed above. A minimal entry should contain:

| Field | Example |
| --- | --- |
| Tag | `PT-101` |
| Description | Boiler feed pressure |
| Source device and address | Remote I/O 3, module 2, channel 0 (or Modbus unit 5, register 40107) |
| Data type | `INT` (raw), `REAL` (scaled) |
| Byte and word order | Big-endian, high word first |
| Raw range | 0 to 27648 |
| Engineering range and unit | 0.0 to 16.0 bar (gauge) |
| Scaling formula | Linear, k = 16.0 / 27648 |
| Over-range and fault handling | Below 4 mA or above 20.5 mA marks bad quality |
| Filtering | First order, 0.5 s |
| Alarm limits and deadband | L 2.0, LL 1.5, H 12.0, HH 14.0, deadband 0.1 bar |
| Update rate or event rule | 100 ms cyclic |
| Archive rule | Log on change of 0.05 bar, at least once per minute |

**Example**

A data-driven signal definition in Python that decodes a raw register with scaling and a quality check:

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Signal:
    tag: str
    unit: str
    raw_lo: int
    raw_hi: int
    eng_lo: float
    eng_hi: float
    fault_below: int = -1          # raw value below this means bad quality
    fault_above: int = 32000       # raw value above this means bad quality

    def decode(self, raw: int):
        if raw < self.fault_below or raw > self.fault_above:
            return None, "BAD"
        value = self.eng_lo + (raw - self.raw_lo) * (self.eng_hi - self.eng_lo) / (self.raw_hi - self.raw_lo)
        return round(value, 3), "GOOD"

pt101 = Signal("PT-101", "bar", 0, 27648, 0.0, 16.0, fault_below=-1, fault_above=32511)
print(pt101.decode(13824), pt101.decode(32767))
```

**Output**

```plaintext
(8.0, 'GOOD') (None, 'BAD')
```

Keeping the scaling in data rather than code means that a range change is a configuration edit, which can be reviewed and version controlled.

### Design Guidelines

1. **Define the contract**: for each signal, document type, byte and word order, raw range, scale, unit, quality rules and update behavior.
2. **Use typed, unit-aware protocols** where possible (OPC UA, HART, PROFIBUS PA, IO-Link with IODD), and treat register-based protocols as a convention that needs a written register map.
3. **Scale once**, close to the source or in one defined layer, and keep the raw value for diagnostics.
4. **Choose types by range and precision**: floats for process values, wide integers or `LREAL` for accumulators, bit strings for flags.
5. **Use SI or one plant-wide unit system internally**, and convert at the boundary. Never mix absolute and gauge pressure or absolute and differential temperature.
6. **Carry quality and timestamps** with values that drive control or reports, and define the reaction to bad quality.
7. **Validate ranges** at the input and at the receiver, because range checks reveal many scaling and unit errors.
8. **Match resolution to accuracy**: do not pay for converter bits that the sensor cannot use, and do not display more digits than the accuracy supports.
9. **Control changes**: transmitter re-ranging, unit changes and firmware updates should go through a change procedure that updates the controller and the documentation.
10. **Test with known values**: simulate or inject reference values (minimum, mid-scale, maximum, over-range, negative, NaN) and compare raw and engineering values end to end during commissioning.

### Common Pitfalls

- Assuming the raw range of an analog module without reading its manual (27648, 32767 and 4095 are all in use).
- Scaling twice (in the device and in the controller), or not at all.
- Re-ranging a transmitter in the field and forgetting to update the controller.
- Treating a 4 to 20 mA signal as 0 to 20 mA, which makes a 0 percent reading appear as 25 percent.
- Interpreting a signed register as unsigned, so that negative temperatures appear near 6553.5.
- Storing totalizers in `REAL`, which stops counting beyond $2^{24}$ and loses small increments.
- Comparing floating-point numbers with `==` instead of a tolerance, and ignoring NaN and Infinity.
- Mixing gauge and absolute pressure, or °C differences and absolute °C in calculations.
- Dropping the unit when values pass through a gateway or historian.
- Inverse scaling without rounding and clamping, which wraps a setpoint around in a narrower integer type.
- Filtering a value so heavily that a control loop becomes slow or unstable.
- Displaying more decimals than the instrument accuracy supports, which implies false precision.
- Forgetting the low-flow cutoff after square-root extraction.
- Hard-coding scale constants in several program locations instead of keeping them in one configuration.
- Using the receiving time instead of the source timestamp for event ordering.
- Ignoring quality flags and feeding bad values into control or reports.

**Key Points**

- A value is only meaningful when its **data type**, **scaling** and **engineering unit** are all known and agreed on by both ends.
- IEC 61131-3 types range from `BOOL` to `LREAL`. Use floats for process values and wide integers or `LREAL` for accumulators, because `REAL` holds integers exactly only up to 16777216.
- **Linear scaling** is $x = x_{lo} + (r-r_{lo})\,(x_{hi}-x_{lo})/(r_{hi}-r_{lo})$. The inverse needs rounding and clamping. Non-linear sensors need square-root extraction, tables or polynomials.
- Raw ranges are device specific (for example 0 to 27648 on many Siemens modules), and live zero (4 mA) permits detection of wire breaks and failures through NAMUR NE 43 style ranges.
- **Engineering units** must be carried with the value (HART unit codes, OPC UA `EUInformation`, IODD, Foundation Fieldbus `XD_SCALE`) or recorded in the signal list for protocols like Modbus. Keep one unit system internally and watch for gauge versus absolute and differences versus absolute values.
- Complete signals include **range, quality and a source timestamp**, and the application must define what happens when quality is bad.
- Resolution is not accuracy. Estimate the total error (RSS or worst case) and match display digits and converter resolution to it.
- Scale exactly once, document every signal in a signal list, keep scaling parameters in configuration and verify the whole chain with known test values.

**Conclusion**

Data types, scaling and engineering units connect the physical process to the numbers that control systems use. A correct byte order only delivers the right integer. The type, the scale factor, the offset, the unit, the valid range and the quality determine whether that integer becomes a trustworthy measurement. Reliable systems define each of these explicitly in one place, apply the conversion once, carry metadata such as unit, quality and timestamp wherever the protocol allows, and verify the full chain with known values during commissioning and after every change to a device or its range.

**Related Topics**

- Endianness, word order and bit numbering for multi-byte values
- IEEE 754 arithmetic: rounding, subnormals and NaN handling
- Analog I/O: ADC and DAC architectures, sampling, aliasing and anti-alias filtering
- NAMUR recommendations (NE 43, NE 107) for signal levels and device diagnostics
- HART protocol: device variables, unit codes and burst mode
- OPC UA information model: `EUInformation`, `EURange`, `StatusCode` and companion specifications
- PROFIBUS PA and PROFIdrive profiles: normalization and status bytes
- IO-Link IODD files: process data description, gradient and offset
- Foundation Fieldbus function blocks: `XD_SCALE`, `OUT_SCALE` and block status
- Sensor linearization: thermocouple, RTD and thermistor standards (IEC 60584, IEC 60751)
- Flow measurement: square-root extraction, compensation and totalization
- Fixed-point arithmetic and Q formats for drives and microcontrollers
- Measurement uncertainty and calibration (GUM, traceability, calibration intervals)
- Alarm limits, deadbands and ISA-18.2 alarm management
- Signal list and I/O list engineering, tag naming standards and data modeling (ISA-5.1, ECLASS, IEC CDD)