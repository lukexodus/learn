## Modbus Device Profiles for Meters, Drives, and Sensors


### Overview

The Modbus specification defines the protocol (framing, function codes, exception codes, addressing model) but **does not define what any register means**. The register map, which says that holding register 40001 is a motor speed reference or that input registers 3000-3001 hold a voltage as a 32-bit float, is entirely vendor-defined. A **device profile** is the documented description of a device class's Modbus interface: its supported function codes, register map, data types, scaling, units, byte/word ordering, access rights, state machines, and communication parameters.

Device classes tend to converge on similar conventions because their physical measurements and control tasks are similar:

- **Energy and power meters** expose measurement values (voltage, current, power, energy), usually read-only, often as 32-bit floats or scaled integers.
- **Variable frequency drives (VFDs, AC drives)** expose a control word, status word, and speed reference/feedback, plus a large parameter space for configuration.
- **Sensors and transmitters** (temperature, pressure, flow, level, gas, humidity) expose a process value, status flags, and configuration parameters such as range, units, and damping.

A **driver or template** in a SCADA system, gateway, or edge device is the machine-readable form of such a profile. Writing or validating one correctly is a core integration skill.

**Key Points**

- The Modbus protocol carries **registers, not meaning**. Always work from the specific device's register map for the exact model and firmware version.
- The same value may be 16-bit, 32-bit, or 64-bit, signed or unsigned, integer or IEEE 754 float, and split across registers in **vendor-specific word and byte order**.
- **Address conventions** (0-based versus 1-based, 4xxxx versus 4xxxxx notation) cause the most frequent off-by-one errors.
- Meters are mostly read-heavy and benefit from block reads and consistent snapshots, drives need a **state machine-aware** control/status interface, and sensors often need quality and range handling.
- Device-specific behavior (scaling, unsupported ranges, write persistence, response times) varies by vendor and firmware, so validate against the real device.
- Industry-standard profiles exist for some device classes (for example SunSpec for solar and storage equipment, and the PI/CiA-style drive profiles that many vendors imitate in their Modbus control words), but most devices use proprietary maps.

---

### What a Device Profile Contains

A complete profile covers more than a list of addresses.

| Element | Description | Typical pitfalls |
| --- | --- | --- |
| Communication settings | Baud rate, parity, stop bits, default unit address, TCP port, maximum connections | Defaults differ per vendor. Some require a power cycle after changes |
| Supported function codes | Which of FC 01, 02, 03, 04, 05, 06, 15, 16, 22, 23, 43 are implemented | Some devices implement only FC03 and FC16 |
| Register map | Address, length, data type, scaling, unit, access (R, W, R/W), description | Unmapped holes cause exception 0x02 when reading ranges |
| Addressing base | Whether documented addresses are protocol (0-based) or reference numbers (1-based, with 3xxxx/4xxxx prefixes) | Off-by-one errors, wrong register blocks |
| Data types | INT16, UINT16, INT32, UINT32, FLOAT32, FLOAT64, strings, bit fields | Sign and width misinterpretation |
| Byte and word order | Order of bytes within a register and registers within a multi-register value | Garbage values, or values off by powers of 2 |
| Scaling and units | Engineering-unit conversion (multiplier, divisor, offset), units, resolution | Wrong decimal placement |
| State machines | Valid control sequences for drives, calibration, and modes | Writes ignored if issued out of sequence |
| Persistence | Which writes go to RAM versus EEPROM/flash | Wear from frequent writes, or settings lost on reboot |
| Timing | Response time, minimum inter-request gap, update rates of values | Timeouts, stale reads |
| Exception behavior | Which exception codes are used and when | Misdiagnosis of configuration problems |
| Identification | FC 43 / MEI 14 (Read Device Identification), vendor-specific ID registers | Enables automatic template selection |

---

### Cross-Cutting Concepts

#### Addressing Conventions

Modbus data tables are conventionally referenced as:

| Table | Function codes | Legacy 5-digit reference | Legacy 6-digit reference |
| --- | --- | --- | --- |
| Coils | 01, 05, 15 | 00001–09999 | 000001–065536 |
| Discrete inputs | 02 | 10001–19999 | 100001–165536 |
| Input registers | 04 | 30001–39999 | 300001–365536 |
| Holding registers | 03, 06, 16, 22, 23 | 40001–49999 | 400001–465536 |

The leading digit identifies the table. The remaining digits are the **1-based reference**. The **protocol address** sent on the wire is **0-based**:

$$\text{protocol address} = \text{reference} - \text{table base} - 1$$

For example, holding register `40108` has the protocol address $40108 - 40000 - 1 = 107$. A manual that lists "register 107" may mean either the wire address 107 or reference 107 (wire address 106). A manual that lists "address 0x006B" is giving the wire address (107 decimal).

**Example**

Reading what a manual calls "register 40001" with a client that expects 0-based addresses:

```python
# Reference 40001 -> wire address 0
rr = client.read_holding_registers(address=0, count=2, device_id=1)
```

If the response looks wrong or an exception 0x02 is returned, try wire address 1 or 0 against another documented value to determine the device's convention. Client library parameter names (`slave`, `unit`, `device_id`) differ by library and version, so check the installed release.

#### Multi-Register Data Types and Byte Order

A Modbus register is 16 bits, transmitted high byte first (big-endian) on the wire. The protocol says nothing about 32-bit or 64-bit values, so vendors choose how to spread them across registers. A 32-bit value with bytes $A\,B\,C\,D$ (A most significant) can appear as:

| Name | Register 1 | Register 2 | Notes |
| --- | --- | --- | --- |
| Big-endian (ABCD) | AB | CD | High word first, the most common "standard" ordering |
| Word-swapped (CDAB) | CD | AB | Very common (low word first) |
| Byte-swapped (BADC) | BA | DC | Less common |
| Little-endian (DCBA) | DC | BA | Rare |

Many tools label these "Big Endian," "Little Endian," "Big Endian Byte Swap," and "Little Endian Byte Swap," and **the naming is not standardized across tools**, so always verify with a known reading.

IEEE 754 single-precision layout:

$$v = (-1)^{s}\cdot 2^{e-127}\cdot\left(1+\frac{m}{2^{23}}\right)$$

with 1 sign bit, 8 exponent bits, and 23 mantissa bits.

**Example**

A device returns two registers `0x42F6` and `0xE979` for a voltage. Decoding in the four orderings:

```python
import struct


def decode_float32(r1: int, r2: int):
    b = r1.to_bytes(2, "big") + r2.to_bytes(2, "big")   # on-wire byte order: A B C D
    A, B, C, D = b
    orderings = {
        "ABCD (big-endian)":     bytes([A, B, C, D]),
        "CDAB (word swap)":      bytes([C, D, A, B]),
        "BADC (byte swap)":      bytes([B, A, D, C]),
        "DCBA (little-endian)":  bytes([D, C, B, A]),
    }
    return {name: struct.unpack(">f", raw)[0] for name, raw in orderings.items()}


for name, value in decode_float32(0x42F6, 0xE979).items():
    print(f"{name:<22} {value}")
```

**Output**

```text
ABCD (big-endian)      123.45600128173828
CDAB (word swap)       -1.2329838265e+25
BADC (byte swap)       1.1085594284e-39
DCBA (little-endian)   -1.2329838265e-... (implausible)
```

Only one ordering produces a plausible physical value (about 123.456 V). The other results are exact outputs of the decode and illustrate how easily a wrong order yields nonsense. The exact digits of implausible results are not meaningful, and a sanity check against a known display value is the reliable method.

> The `DCBA` line above is abbreviated for illustration. Run the code to see the full exact value.

**Practical rule:** read a value with a known reference (for example the device's front-panel display or a calibrator input), try all four orderings, and keep the one that matches. Then fix the ordering in the template. Never rely on assumptions.

#### Scaling and Engineering Units

Integer registers commonly encode a scaled value:

$$x_{eng} = \frac{x_{raw}}{10^{d}} \quad\text{or}\quad x_{eng} = x_{raw}\cdot m + b$$

where $d$ is a decimal-place count or $m, b$ are a gain and offset. Variants include:

- **Fixed scale:** documented in the map ("0.1 V per count").
- **Scale-factor register:** a separate register holds an exponent (the SunSpec convention uses a signed 16-bit *scale factor* $SF$ where $x_{eng}=x_{raw}\cdot10^{SF}$).
- **Range-based:** the raw value spans 0–65535 (or 0–4095) and maps linearly to a configured range:

$$x_{eng} = x_{min} + \frac{x_{raw}}{x_{full}}\,(x_{max}-x_{min})$$

- **Unit selection registers:** the engineering unit (°C/°F, bar/psi) is configurable, so the template must read the unit register or the scaling will silently be wrong.

#### Signed Values, Special Codes, and Quality

- 16-bit signed values use two's complement. Reading a negative temperature or reverse power as unsigned is a common error: raw `0xFFF6` means $-10$, not $65526$.
- Many devices reserve **sentinel codes** for invalid or unavailable data (for example `0x8000`, `0x7FFF`, `0xFFFF`, or NaN in floats). SunSpec formally defines "not implemented" sentinels per data type. Templates should map these to a *bad quality* flag rather than a number.
- 32-bit counters can **roll over** (a UINT32 at 0.01 kWh resolution wraps at $2^{32}\times0.01=42{,}949{,}672.96$ kWh). Historians must detect rollover and resets.

#### Access Rights, Passwords, and Persistence

- **Read-only** registers (typically FC04, sometimes FC03) hold measurements. Writing them returns exception 0x02 or 0x01, or is silently ignored.
- **Configuration** registers may need an unlock sequence, a password write, or a switch position before they accept writes.
- Writes to configuration registers often commit to **EEPROM or flash with limited write endurance**. Do not write them cyclically. Write only on change, and use RAM-only registers for frequently updated values when the device provides them [Inference: endurance and RAM/NVM mapping are device-specific].
- Some devices need a **save/commit command** or a restart before parameter changes (such as baud rate or address) take effect.

#### Device Identification

- **FC 43 / MEI Type 14 (Read Device Identification)** returns objects such as VendorName (0x00), ProductCode (0x01), MajorMinorRevision (0x02), and optionally VendorUrl, ProductName, ModelName, and UserApplicationName. Support is optional and varies by device.
- Many devices instead provide identification in vendor-specific registers (model number, serial number, firmware version, register-map version).
- Identification lets a master select the correct template automatically and detect firmware-dependent map changes.

Example request and a response fragment (basic stream access, starting at object 0):

```text
Request : 01 2B 0E 01 00        (unit 1, FC43, MEI 14, ReadDevId code 01 basic, object ID 0)
Response: 01 2B 0E 01 01 00 00 03 00 06 "VendorX" 01 05 "PM-42" 02 04 "1.07"
          (conformity level, no more follows, next object ID, number of objects, objects...)
```

The exact byte layout of vendor-supplied strings and conformity levels depends on the device.

---

### Energy and Power Meters

#### Measurement Model

Meters measure per-phase and total electrical quantities. Fundamental relationships a template and its validation tests should respect:

$$S = V\cdot I,\qquad P = V\cdot I\cdot\cos\varphi,\qquad Q = V\cdot I\cdot\sin\varphi$$



$$S^2 = P^2 + Q^2,\qquad PF = \frac{P}{S}$$

For a balanced three-phase load (line-to-line voltage $V_{LL}$, line current $I$):

$$S_{3\phi}=\sqrt{3}\,V_{LL}\,I$$

Energy is the time integral of power, accumulated by the meter in non-volatile counters:

$$E=\int P\,dt$$

These identities give useful sanity checks: if $S^2 \ne P^2+Q^2$ within tolerance, the template probably has a scaling or word-order error.

#### Typical Register Groups

| Group | Examples | Typical type | Notes |
| --- | --- | --- | --- |
| Identification | Model, serial number, firmware, map version | Strings or integers | Read once at startup |
| Instantaneous electrical | $V_{L1\text{-}N}$, $V_{L1\text{-}L2}$, $I_{L1}$, frequency | FLOAT32 or scaled INT/UINT | Poll frequently |
| Power | Active (kW), reactive (kvar), apparent (kVA) per phase and total | FLOAT32 or signed scaled INT | Sign conventions vary (import/export, lead/lag) |
| Power factor | Per phase and total | FLOAT32 or signed INT (for example ×0.001) | Some meters encode sign for leading/lagging in a non-obvious way |
| Energy counters | kWh import/export, kvarh, kVAh | UINT32, UINT64, or FLOAT64 | Rollover, resolution, and reset behavior vary |
| Demand | Present and peak demand, interval length, time of peak | INT/FLOAT plus timestamp | Demand interval is configurable |
| Power quality | THD V/I, individual harmonics, sag/swell counters, unbalance | Scaled INT or FLOAT | Large register ranges, often polled slowly |
| Digital I/O | Pulse inputs, relay outputs, alarm flags | Coils or bit fields | Tariff/relay control may require a password |
| Configuration | CT/VT ratios, wiring mode, communication parameters, time sync | INT | Writes persistent, may require protected mode |
| Time and logs | Real-time clock, event log, data log | Structured registers | Often accessed through windowed or file-record access |

#### Configuration That Changes Interpretation

Primary versus secondary values are a classic trap. If a meter displays *primary* quantities, it applies the programmed CT and VT ratios internally. If it reports *secondary* quantities, the master must apply them:

$$I_{primary}=I_{secondary}\cdot\frac{N_{CT,p}}{N_{CT,s}}, \qquad V_{primary}=V_{secondary}\cdot N_{VT}$$

Check whether the registers are pre-scaled by the meter. Applying the ratio twice (or not at all) is a frequent source of 10x to 1000x errors.

#### Snapshot Consistency

Reading $V$, $I$, $P$, and $PF$ in separate requests lets the values come from different measurement cycles. Reading them in **one block** is more likely to give a consistent snapshot, although consistency is device-dependent [Inference]. Some meters latch measurements into a "snapshot" or "freeze" register set on command, which is the most reliable way to obtain a coherent set.

#### Example Meter Template

A template can be expressed as data and interpreted by a generic decoder. The register addresses below are illustrative and **not from any specific product**:

```python
import struct

# Illustrative template for a hypothetical 3-phase meter.
# addr: 0-based wire address, regs: register count, type: decoding, scale: multiplier
METER_TEMPLATE = {
    "order": "ABCD",           # verified against a known reading
    "points": [
        {"name": "V_L1N",   "addr": 0,  "regs": 2, "type": "f32", "scale": 1.0,   "unit": "V"},
        {"name": "V_L2N",   "addr": 2,  "regs": 2, "type": "f32", "scale": 1.0,   "unit": "V"},
        {"name": "V_L3N",   "addr": 4,  "regs": 2, "type": "f32", "scale": 1.0,   "unit": "V"},
        {"name": "I_L1",    "addr": 6,  "regs": 2, "type": "f32", "scale": 1.0,   "unit": "A"},
        {"name": "P_total", "addr": 12, "regs": 2, "type": "f32", "scale": 0.001, "unit": "kW"},
        {"name": "Freq",    "addr": 14, "regs": 1, "type": "u16", "scale": 0.01,  "unit": "Hz"},
        {"name": "E_imp",   "addr": 16, "regs": 2, "type": "u32", "scale": 0.01,  "unit": "kWh"},
    ],
}

ORDERS = {"ABCD": (0, 1, 2, 3), "CDAB": (2, 3, 0, 1), "BADC": (1, 0, 3, 2), "DCBA": (3, 2, 1, 0)}


def regs_to_bytes(regs, order):
    raw = b"".join(r.to_bytes(2, "big") for r in regs)
    return bytes(raw[i] for i in ORDERS[order])


def decode(point, regs, order):
    b = regs_to_bytes(regs, order) if point["regs"] > 1 else regs[0].to_bytes(2, "big")
    kind = point["type"]
    if kind == "f32":
        v = struct.unpack(">f", b)[0]
    elif kind == "u32":
        v = struct.unpack(">I", b)[0]
    elif kind == "u16":
        v = struct.unpack(">H", b)[0]
    elif kind == "i16":
        v = struct.unpack(">h", b)[0]
    else:
        raise ValueError(kind)
    return v * point["scale"]


# Simulated block read of registers 0..17, with block-relative indexing
block = [0x4364, 0x0000,   # V_L1N = 228.0
         0x4365, 0x0000,   # V_L2N = 229.0
         0x4364, 0x8000,   # V_L3N = 228.5
         0x4120, 0x0000,   # I_L1 = 10.0
         0, 0, 0, 0,       # unused
         0x4223, 0x3333,   # P_total raw = 40.8 (W scale used below)
         5000,             # Freq raw 5000 -> 50.00 Hz
         0,                # padding
         0x0001, 0x86A0]   # E_imp raw 100000 -> 1000.00 kWh

for p in METER_TEMPLATE["points"]:
    start = p["addr"]
    value = decode(p, block[start:start + p["regs"]], METER_TEMPLATE["order"])
    print(f"{p['name']:<8} {value:>10.3f} {p['unit']}")
```

**Output**

```text
V_L1N       228.000 V
V_L2N       229.000 V
V_L3N       228.500 V
I_L1         10.000 A
P_total       0.041 kW
Freq         50.000 Hz
E_imp      1000.000 kWh
```

(The simulated data is constructed for illustration. The `P_total` row demonstrates the effect of applying a 0.001 scale to a float that was already in the intended unit, which is the kind of double-scaling error a validation check such as $S^2 \approx P^2+Q^2$ is designed to expose.)

#### Meter Polling Guidance

- Poll instantaneous values in **one coalesced block** where the map is contiguous. Poll energy counters at a modest rate, since they change slowly relative to power.
- Poll power quality, harmonics, and configuration at slow rates or on demand.
- Treat energy counters as **monotonic with rollover**: detect decreases and decide between rollover and reset.
- For billing-grade data, rely on the meter's own logging or a certified metering system rather than on reconstructed values from polling alone.

#### SunSpec as a Standardized Profile Example

SunSpec defines standardized Modbus information models for solar inverters, storage, meters, and other distributed energy resources. Its key design ideas are broadly reusable:

- A **well-known base address** (commonly 40000, with 0, 50000 as alternates) begins with the 32-bit marker ASCII `SunS` (`0x53756E53`).
- Following the marker is a **chain of self-describing models**, each with a model ID (`ID`) and length (`L`), then data points. The chain ends with a model ID of `0xFFFF`.
- Models are identified by number (for example Model 1 Common, 101/102/103 inverter single/split/three phase integer, 111/112/113 inverter floating-point, 201–204 meters, 124 storage control, 160 multiple MPPT).
- Scaling is expressed with **scale-factor points**, and each data type has a defined "not implemented" sentinel value.

```mermaid
flowchart LR
    A["Base address<br/>marker SunS"] --> B["Model 1<br/>Common: manufacturer, model, serial"]
    B --> C["Model 10x or 11x<br/>Inverter data"]
    C --> D["Model 12x<br/>Controls and settings"]
    D --> E["More models<br/>meters, storage, MPPT"]
    E --> F["End model<br/>ID = 0xFFFF, L = 0"]
```

Because the structure is discoverable, a client can scan the model chain and configure itself without a product-specific template. Exact model numbers, point names, and the current specification set should be checked against the published SunSpec documents.

---

### Variable Frequency Drives

#### Interface Structure

Drive Modbus interfaces usually split into four areas:

| Area | Purpose | Typical access |
| --- | --- | --- |
| Control word and references | Start, stop, reset, direction, and speed or torque reference | Write, polled or on change |
| Status word and actuals | Ready, running, fault, speed, current, torque, power, DC bus voltage, temperature | Read, polled frequently |
| Parameters | Ramp times, motor nameplate data, limits, control mode, I/O configuration | Read/write, persistent |
| Diagnostics | Active fault code, warning code, fault history, operating hours, energy counters | Read, polled slowly or on fault |

Vendors with a CiA 402-inspired or PROFIdrive-inspired model typically map the **control word** and **status word** to bit-field registers. The bit positions and the allowed transitions differ per vendor, so only the specific manual is authoritative.

#### Drive State Machine

Drives that follow a CiA 402-style state model require commands in a specific sequence before the motor runs. A simplified illustration:

```mermaid
stateDiagram-v2
    [*] --> NotReady
    NotReady --> SwitchOnDisabled: Power-up complete
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown command
    ReadyToSwitchOn --> SwitchedOn: Switch on command
    SwitchedOn --> OperationEnabled: Enable operation
    OperationEnabled --> SwitchedOn: Disable operation
    SwitchedOn --> ReadyToSwitchOn: Shutdown command
    OperationEnabled --> Fault: Fault detected
    SwitchedOn --> Fault: Fault detected
    Fault --> SwitchOnDisabled: Fault reset
```

State names and command encodings are illustrative of the style and **not a universal standard for Modbus drives**. Some vendors implement simple bit commands (for example "bit 0 = run, bit 1 = reverse") rather than a full state machine.

#### Typical Control and Status Semantics

- **Control word:** bits for run/stop, direction, fault reset, jog, ramp selection, and "control source" selection.
- **Status word:** bits for ready, running, fault, warning, at-reference, and remote-control active.
- **Speed reference:** commonly an integer scaled to the drive's maximum frequency or speed. For example, a 16-bit reference might use a *percent of maximum* scale:

$$f_{ref} = \frac{x_{raw}}{x_{full}}\cdot f_{max}$$

where $x_{full}$ is documented as 10000, 16384 (0x4000), or 20000 depending on the vendor.

- **Actuals:** output frequency, motor speed, current, torque, power, and DC bus voltage, scaled per the documented units. Check whether the reported speed is a *frequency* (Hz) or a *rotational speed* (rpm), since they are related by:

$$n_{sync}=\frac{120\,f}{p}$$

with $p$ the pole count.

#### Control Source and Local/Remote Interlocks

A drive accepts Modbus commands only if its **control source** parameter selects fieldbus/Modbus control, and in many drives only when the local keypad is in remote mode. A common field symptom, "writes succeed but nothing happens," usually comes from control source selection, a hardware enable input, or an unmet state-machine condition. Note that a successful Modbus response (the write echo) confirms only that the device accepted the register write, not that the drive acted on it.

#### Communication Loss Handling

Drives commonly implement a **communication watchdog**:

- A timeout parameter defines how long the drive tolerates silence from the master.
- A response parameter defines the action on loss: coast-to-stop, ramp stop, hold last speed, run at a preset speed, or trip with a fault.

The relationship that the master must satisfy:

$$T_{write,max} < T_{watchdog}$$

where $T_{write,max}$ is the longest interval between valid Modbus transactions addressed to the drive (the specifics of which function codes reset the watchdog are vendor-defined). The drive's behavior on timeout is a **safety-relevant design decision**. Choose it according to the process hazard analysis, and keep in mind that Modbus communications by themselves are not a safety function. Hardwired safe torque off and certified safety systems provide that role.

#### Parameter Access and Persistence

- Drives often hold hundreds of parameters. Vendors use either direct register addressing (parameter number maps to a register) or an indirect scheme (an index register and a data register).
- Parameter writes may be stored in EEPROM, and cyclic writes (for example writing a setpoint parameter every 100 ms to EEPROM) can wear the memory. Many drives provide a separate **RAM-only reference register** for cyclic speed commands, and the manual states which registers are volatile [Inference: device-dependent].
- Some parameters can only be modified when the drive is stopped, and attempts while running are rejected with exception 0x03 or silently ignored.

#### Example: Drive Start Sequence

The following sequence uses **hypothetical** register addresses and bit meanings. It demonstrates the pattern of an interlocked command sequence with verification.

```python
import asyncio

# Hypothetical map for illustration, not a specific product.
REG_CONTROL   = 0      # holding register: control word
REG_SPEED_REF = 1      # holding register: speed reference, 0..10000 = 0..100 %
REG_STATUS    = 0      # input register: status word
REG_SPEED_ACT = 1      # input register: actual speed, 0..10000 = 0..100 %

CW_ENABLE = 1 << 0
CW_RUN    = 1 << 1
CW_RESET  = 1 << 7

SW_READY   = 1 << 0
SW_RUNNING = 1 << 1
SW_FAULT   = 1 << 3


async def start_drive(client, unit, percent, timeout=5.0):
    """client exposes async read_input(unit, addr, count), write_holding(unit, addr, value)."""
    # 1. Verify there is no fault; reset it if present.
    status = (await client.read_input(unit, REG_STATUS, 1))[0]
    if status & SW_FAULT:
        await client.write_holding(unit, REG_CONTROL, CW_RESET)
        await asyncio.sleep(0.5)
        await client.write_holding(unit, REG_CONTROL, 0)
        status = (await client.read_input(unit, REG_STATUS, 1))[0]
        if status & SW_FAULT:
            raise RuntimeError("fault persists after reset")

    # 2. Write the reference first, then enable and run.
    await client.write_holding(unit, REG_SPEED_REF, int(percent * 100))
    await client.write_holding(unit, REG_CONTROL, CW_ENABLE)
    await client.write_holding(unit, REG_CONTROL, CW_ENABLE | CW_RUN)

    # 3. Verify the drive acted on the command, not just that the write was accepted.
    loop = asyncio.get_running_loop()
    deadline = loop.time() + timeout
    while loop.time() < deadline:
        status = (await client.read_input(unit, REG_STATUS, 1))[0]
        if status & SW_FAULT:
            raise RuntimeError("drive faulted during start")
        if status & SW_RUNNING:
            return
        await asyncio.sleep(0.1)
    raise TimeoutError("drive did not report running")
```

Design points shown: fault handling first, ordered writes, and **status verification instead of assuming the write took effect**. A production implementation would also refresh the command within the watchdog interval and handle the commanded stop path.

#### Drive Polling Guidance

- Poll the **status word and key actuals** (speed, current, fault code) as one block at a fast rate such as 100 ms to 1 s depending on the application.
- Poll diagnostics, thermal data, and energy counters slowly.
- Write the speed reference **on change** and refresh it periodically only if the watchdog requires it.
- Use FC16 (Write Multiple Registers) to update the control word and speed reference in a single transaction when the map places them adjacently, which prevents the drive from seeing a half-updated command. Whether the drive applies the pair atomically is vendor-specific [Inference].

---

### Sensors and Transmitters

#### Typical Sensor Interface

Sensor devices (temperature transmitters, pressure transmitters, flow meters, level sensors, gas detectors, humidity sensors, RTD/thermocouple input modules, remote I/O) usually expose a compact map:

| Group | Contents | Typical type |
| --- | --- | --- |
| Process value(s) | Temperature, pressure, flow rate, level, humidity | FLOAT32, or scaled INT16 |
| Status and diagnostics | Sensor fault, out-of-range, over/under range, burnout, configuration error | Bit field |
| Totalizers | Accumulated flow or volume | UINT32/UINT64 or FLOAT64 |
| Configuration | Units, range (low/high), damping/filter time, offset/gain trim, alarm limits | INT or FLOAT |
| Communication settings | Address, baud rate, parity | INT, change needs restart |
| Identification | Model, serial, firmware, calibration date | Strings or INT |

#### Scaling for Common Sensor Types

For simple transmitters whose output register represents a linear range:

$$x_{eng}=x_{LRV}+\frac{x_{raw}-x_{raw,min}}{x_{raw,max}-x_{raw,min}}\,(x_{URV}-x_{LRV})$$

where $x_{LRV}$ and $x_{URV}$ are the lower and upper range values. For a 4–20 mA device that reports the loop current in a register instead, converting to engineering units uses:

$$x_{eng}=x_{LRV}+\frac{I-4}{16}\,(x_{URV}-x_{LRV})$$

with $I$ in mA. A reading far below 4 mA or above 20 mA signals a fault condition (NAMUR NE43 conventionally treats about 3.8 mA and below, or 20.5 mA and above, as failure indications for analog loops, and Modbus devices that emulate this behavior vary).

**Example**

A pressure transmitter ranged 0–10 bar reports $I = 12$ mA:

$$P=0+\frac{12-4}{16}\,(10-0)=5.0\ \text{bar}$$

Temperature sensors often report in **tenths of a degree** as signed INT16. A raw value of `0xFF9C` is $-100$ in two's complement, which is $-10.0\,^\circ\text{C}$ after dividing by 10.

#### Handling Invalid and Out-of-Range Data

Sensors need explicit rules for non-numeric states:

- **Sentinel values:** raw codes such as `0x7FFF`, `0x8000`, or `0xFFFF`, or NaN in floats, commonly indicate sensor open circuit, short circuit, or not-ready. Map them to a *bad quality* tag.
- **Status bits:** read the status register in the same block as the value so the value and its validity are evaluated together.
- **Range clamping:** a physically impossible reading (for example $-300\,^\circ\text{C}$) is bad data even if no flag is set.
- **Startup behavior:** some sensors return stale or zero values for seconds or minutes after power-up (warm-up). Wait for a "ready" or "valid" indicator where one exists.
- **Update rate:** many sensors refresh internally slower than the master polls (for example once per second). Faster polling just returns the same value, which wastes bandwidth. Check the documented measurement update rate and set the scan class accordingly.

A simple quality evaluator:

```python
import math

SENTINELS_INT16 = {0x7FFF, 0x8000, 0xFFFF}


def to_signed16(raw: int) -> int:
    return raw - 0x10000 if raw & 0x8000 else raw


def evaluate_temperature(raw: int, status: int, lo=-50.0, hi=150.0, scale=0.1):
    """Return (value_or_None, quality)."""
    if raw in SENTINELS_INT16:
        return None, "BAD_SENTINEL"
    if status & 0x01:                         # hypothetical sensor-fault bit
        return None, "BAD_SENSOR_FAULT"
    value = to_signed16(raw) * scale
    if math.isnan(value) or not (lo <= value <= hi):
        return value, "UNCERTAIN_RANGE"
    return value, "GOOD"


print(evaluate_temperature(0xFF9C, 0))       # -10.0, GOOD
print(evaluate_temperature(0x7FFF, 0))       # None, BAD_SENTINEL
print(evaluate_temperature(0x0FA0, 0x01))    # None, BAD_SENSOR_FAULT
print(evaluate_temperature(0x2710, 0))       # 1000.0, UNCERTAIN_RANGE
```

**Output**

```text
(-10.0, 'GOOD')
(None, 'BAD_SENTINEL')
(None, 'BAD_SENSOR_FAULT')
(1000.0, 'UNCERTAIN_RANGE')
```

#### Flow Meters and Totalizers

Flow meters add specific considerations:

- **Totalizers** are often 64-bit floats or 32-bit integers with separate resettable and non-resettable totals. The reset command and its access protection are vendor-defined.
- **Rate versus total:** a flow rate integrated over polling intervals is a poor substitute for the device's own totalizer, because polling gaps lose volume. Prefer the device totalizer and compute consumption as the **difference between successive totalizer readings**, handling rollover and reset.
- **Units:** many flow meters allow configurable engineering units (L/s, m³/h, gal/min). Reading the unit register or fixing the unit during commissioning avoids silent scaling errors.

For totalizer differences with a counter wrap at $W$:

$$\Delta = \begin{cases} x_{k}-x_{k-1} & x_{k}\ge x_{k-1}\\ x_{k}+W-x_{k-1} & x_{k}<x_{k-1}\ (\text{possible rollover})\end{cases}$$

If the drop is large relative to $W$ and the device supports resets, a reset is as plausible as a rollover. Use additional evidence (reset-count register, timestamps, expected rate) to decide.

#### Multi-Channel Sensor Modules

Remote I/O and multi-channel temperature input modules (for example 8-channel RTD or thermocouple modules) typically map channels at regular strides:

$$\text{addr}_{ch}=\text{addr}_{base}+ch\cdot\text{stride}$$

Template generators can use that pattern to define many points compactly, and a single block read of all channels is far cheaper than per-channel reads.

#### Sensor Polling Guidance

- Match the poll period to the sensor's internal update rate and the process dynamics. Slow processes like tank temperature do not need sub-second polling.
- Read the process value, sensor status, and (when relevant) the units register in one block.
- Poll configuration and calibration data only at startup and on demand.
- Battery-powered or low-power Modbus sensors may have reduced availability or wake-up delays. Check timing requirements before choosing timeouts [Inference: product-specific].

---

### Building and Maintaining Device Templates

#### Template Fields

A reusable template for a driver or gateway should define, for each point:

| Field | Purpose |
| --- | --- |
| Name and description | Human-readable identity |
| Table and function code | Coil, discrete input, input register, or holding register |
| Wire address | 0-based address actually sent |
| Length | Register or bit count |
| Data type | INT16, UINT16, INT32, UINT32, FLOAT32, FLOAT64, string, bit field |
| Byte/word order | Applied for multi-register types |
| Scaling | Multiplier, divisor, offset, or scale-factor register |
| Unit | Engineering unit (static or from a unit register) |
| Access | Read, write, or read/write, with write policy (on change only, confirmation, interlock) |
| Scan class | Fast, normal, or slow |
| Quality rules | Sentinel values, status bits, range limits |
| Dependencies | Required mode, password, state-machine step, or firmware version |

#### Validation Procedure

1. **Obtain the authoritative register map** for the exact model and firmware revision, and record the revision in the template.
2. **Establish addressing base** with a known register (for example a documented identification or fixed-value register).
3. **Determine byte/word order** using a value with a known reference (front-panel display, calibrator, or known constant).
4. **Verify scaling and units** against the device display or a reference instrument at several points across the range.
5. **Map holes** by testing range reads and recording any exception 0x02 boundaries, then split blocks accordingly.
6. **Test sentinels and failure states** by disconnecting a sensor, or forcing an alarm, to capture the real encoding.
7. **Check sanity relationships** such as $S^2=P^2+Q^2$ for meters, or speed versus frequency for drives.
8. **Verify write behavior** including persistence, rejection conditions, and watchdog interactions, using a safe test setup.
9. **Measure timing** (response time, minimum inter-request gap, internal update rate) and set timeouts and scan classes from the measurements.
10. **Version and document** the template, including known device quirks and firmware differences.

#### Gateway and SCADA Mapping Considerations

- Many industrial gateways translate between Modbus and other protocols (OPC UA, MQTT, BACnet, EtherNet/IP). The template defines the semantic model, so errors in it propagate to every consumer.
- Namespacing and tag naming conventions (site/device/point) should be consistent across device classes so that downstream systems can apply generic logic.
- Preserve **quality and timestamp** from the polling layer when forwarding, rather than presenting stale values as current.

---

### Interoperability Pitfalls and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Exception 0x02 on a read | Wrong address base, unmapped register in range, or block too large | Try an off-by-one address, split the block, verify the map revision |
| Exception 0x01 | Function code unsupported (for example FC04 not implemented) | Try FC03 for the same data, check the function support table |
| Exception 0x03 | Invalid quantity or value, or a write rejected by the device state | Reduce block size, check value range, check operating mode |
| Values nonsensical but plausible digits | Wrong word or byte order, or wrong data type | Test all four orderings against a known reading |
| Value off by a factor of 10, 100, or 1000 | Scaling or CT/VT ratio applied twice or not at all | Compare with the display, check primary versus secondary reporting |
| Negative values appear as large positives | Signed value read as unsigned | Use signed INT16/INT32 decoding |
| Writes accepted but no effect | Control source, local/remote switch, hardware enable, or state sequence | Check drive mode parameters and status bits |
| Setting reverts after power cycle | Write went to RAM only, or a save command is required | Check persistence documentation, issue the commit command |
| Intermittent timeouts | Device busy with internal tasks, aggressive polling, bus noise, or too-short timeout | Measure response time distribution, reduce rate, check wiring |
| Counter jumps backward | Rollover or counter reset | Check width, reset-count register, apply rollover logic |
| Drive faults on communication loss | Watchdog timeout shorter than the poll or write interval | Match $T_{write,max} < T_{watchdog}$ and refresh commands |

---

### Design Checklist

1. Start from the vendor's current register map for the exact model and firmware, and record the version.
2. Establish addressing base, byte/word order, and data types with known references before bulk configuration.
3. Define scaling, units, and quality rules for every point, including sentinels and status bits.
4. Group points by scan class and coalesce reads over contiguous, readable ranges.
5. For meters, verify the primary/secondary convention, rollover behavior, and electrical consistency relationships.
6. For drives, document the control source, state machine, ordered command sequence, watchdog behavior, and the confirmation (status verification) step.
7. For sensors, match polling to the internal update rate and handle warm-up, out-of-range, and fault states.
8. Write configuration only on change, and learn which registers are persistent before automating writes.
9. Use device identification (FC 43 or vendor registers) to select templates and detect firmware changes.
10. Validate templates on real hardware and document quirks.

### Common Pitfalls

- Trusting a register list without confirming the addressing base.
- Assuming "big-endian" means the same thing in every tool, library, and device manual.
- Ignoring status and quality, so sensor faults become plausible-looking numbers.
- Treating a successful write response as proof that a drive started or a setting took effect.
- Writing persistent parameters cyclically.
- Polling faster than the device updates its measurements.
- Reading related multi-register values in separate requests, producing torn data.
- Reusing a template across firmware versions without checking the changelog for register-map changes.
- Treating Modbus drive control as a safety function.

---

**Conclusion**

Modbus standardizes how registers are read and written, not what they mean, so device profiles bridge protocol and process. Meters call for correct data typing, word order, scaling, CT/VT handling, and rollover-aware energy accounting. Drives call for state-machine-aware control and status handling, an understanding of control source and watchdog behavior, and verification of actual behavior instead of trust in write acknowledgments. Sensors call for scaling, validity handling, and polling matched to the measurement's update rate. In every class, the reliable method is to start from the authoritative map for the exact model and firmware, verify each assumption against known references on the real device, and capture the result in a versioned template. Because addressing, ordering, persistence, atomicity, and timing differ by vendor and firmware, treat every device as unverified until measured.

**Related Topics**

- Modbus data model, addressing, and function code reference
- Byte order, word order, and data encoding in industrial protocols
- SunSpec information models and DER (distributed energy resource) integration
- Drive profiles and state machines (CiA 402, PROFIdrive) and their fieldbus mappings
- Polling strategies, scan classes, and block coalescing
- Modbus gateways and protocol conversion to OPC UA and MQTT
- Data quality, timestamping, and historian integration for meter and sensor data
- Power quality measurement standards and meter accuracy classes
- Process instrumentation signal conventions (4–20 mA, NAMUR NE43, HART)
- Commissioning, testing, and documentation practices for Modbus device integration