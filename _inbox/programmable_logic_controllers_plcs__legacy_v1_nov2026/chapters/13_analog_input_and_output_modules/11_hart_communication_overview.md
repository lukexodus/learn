## HART Communication Overview


### Overview

HART (Highway Addressable Remote Transducer) is a hybrid communication protocol that superimposes a digital signal on a conventional 4-20 mA analog current loop. The analog signal continues to carry the primary process variable in the traditional way, while the digital signal carries additional information such as device configuration, diagnostics, secondary variables, and calibration data. Because the digital signal rides on the same two wires as the analog signal, existing 4-20 mA wiring and analog input modules can often be retained while gaining access to the intelligence inside smart field devices.

The protocol was introduced in the late 1980s and is now maintained by the FieldComm Group (which resulted from the merger of the HART Communication Foundation and the Fieldbus Foundation). It remains one of the most widely installed field protocols in process industries, largely because of the very large installed base of 4-20 mA loops.

The key value of HART in a PLC context is that it separates two functions:

- **Process control path:** the 4-20 mA analog signal is read by an ordinary analog input module, and the PLC program uses it exactly as it would for a non-smart transmitter.
- **Asset management path:** the digital HART signal is accessed by a handheld communicator, a HART modem, a HART-capable I/O module, a multiplexer, or a gateway, and is used for configuration, diagnostics, and maintenance.

**Key Points**

- HART superimposes a low-level digital signal on a 4-20 mA loop without disturbing the analog measurement.
- The digital signal uses frequency shift keying (FSK) at 1200 baud, with 1200 Hz representing a logic 1 and 2200 Hz representing a logic 0.
- The average value of the FSK signal over time is zero, so the DC loop current is not altered.
- HART supports point-to-point mode (analog plus digital) and multidrop mode (digital only, up to 63 devices in HART 5 and later revisions, fixed 4 mA per device).
- A standard analog input module reads only the analog value; reading HART digital data requires a HART-capable module, an external modem, or a multiplexer.
- Behavior, supported commands, and module features vary by device, protocol revision, and vendor; confirm in the device and module documentation.

```mermaid
flowchart LR
    A["HART field device"] --> B["Two-wire 4-20 mA loop with superimposed FSK signal"]
    B --> C["Analog input module: reads 4-20 mA only"]
    B --> D["HART modem or HART-capable I/O: reads digital data"]
    C --> E["PLC control program: process variable"]
    D --> F["Asset management: configuration, diagnostics, calibration"]
    D --> G["PLC program: secondary variables and device status, if mapped"]
```

### Historical Context and Standards

| Aspect | Description |
| --- | --- |
| Origin | Developed in the 1980s to add digital communication to existing 4-20 mA instruments |
| Governing body | FieldComm Group |
| Common revisions | HART 5, HART 6, HART 7 (including HART 7.x updates) |
| Physical layer basis | Bell 202 telephone-style FSK modulation |
| Wireless extension | WirelessHART (IEC 62591), a separate wireless mesh protocol that reuses the HART command set |
| IP extension | HART-IP carries HART commands over Ethernet networks |

[Unverified] Revision numbers, feature sets, and the names of supporting specifications are maintained by FieldComm Group and may be updated over time. Consult the current FieldComm Group specifications for authoritative details.

### Physical Layer

#### Bell 202 FSK Modulation

HART encodes digital data by shifting the frequency of a small AC signal:

| Logic state | Frequency |
| --- | --- |
| 1 (mark) | 1200 Hz |
| 0 (space) | 2200 Hz |

The data rate is 1200 bits per second. The FSK signal has a small amplitude, typically on the order of 0.5 mA peak-to-peak for the current-mode signal from a device (and corresponding voltage-mode signals when a master drives the loop) [Unverified: confirm amplitude specifications in the physical layer specification].

#### Why the Analog Signal Is Not Disturbed

The FSK signal is a sine wave (or approximately sinusoidal) with symmetric positive and negative excursions around the DC loop current. Over any complete cycle, the average value is zero. The analog input module, which typically includes a low-pass filter with a cutoff far below 1200 Hz, averages the signal and sees only the DC component:

$$I_{avg} = \frac{1}{T}\int_0^T \left( I_{DC} + I_{FSK}(t) \right) dt = I_{DC}$$

since the integral of the symmetric AC component over a cycle is zero.

**Example**

A transmitter outputs 12 mA of DC loop current while communicating a HART message with a 0.5 mA peak-to-peak FSK signal. The instantaneous current swings between about 11.75 mA and 12.25 mA, but a filtered analog input measures 12.00 mA.

The analog input module's filtering must be adequate for this to hold. A module with a very wide bandwidth, a very fast update rate with no filtering, or a poorly filtered input may show a small ripple on the reading when a HART message is active [Inference: the visible ripple depends on module bandwidth and filter setting].

```mermaid
flowchart TD
    A["DC loop current: 4 to 20 mA analog process value"] --> C["Combined loop signal"]
    B["FSK AC component: about 0.5 mA peak-to-peak at 1200 and 2200 Hz"] --> C
    C --> D["Low-pass filtering in analog input"]
    D --> E["Analog value recovered: average of FSK is zero"]
    C --> F["Band-pass filtering in HART modem"]
    F --> G["Digital data recovered"]
```

#### Loop Requirements for HART Communication

For reliable communication, the loop must provide adequate resistance and a controlled impedance so the FSK signal develops a measurable voltage.

- **Minimum loop resistance:** the FSK current signal must develop enough voltage across the loop resistance to be detected by the master. A commonly cited minimum is about 230 Ω for the total loop load seen by the device [Unverified: confirm with the device and HART physical layer specifications]. A 250 Ω shunt in the analog input module satisfies this.
- **Maximum loop resistance:** limited by the loop supply voltage and the transmitter minimum operating voltage, as in any 4-20 mA loop.
- **Maximum cable capacitance:** cable capacitance attenuates and distorts the FSK signal, so long runs or high-capacitance cable can limit communication.
- **Impedance of the loop:** the power supply, barriers, and other series devices must present the correct impedance in the HART band. A low-impedance supply without a series impedance can short out the FSK signal.

The loop voltage budget remains:

$$V_{supply} \geq V_{tx,min} + I_{max}\left(R_{load} + R_{wire} + R_{other}\right)$$

**Example**

A 24 V supply, a transmitter with a 10.5 V minimum operating voltage, 22 mA maximum current, and a 250 Ω load plus 10 Ω of wire:

$$V_{required} = 10.5 + 0.022 \times (250 + 10) = 10.5 + 5.72 = 16.22\ \text{V}$$

This leaves about 7.8 V of margin for additional devices such as barriers, surge protectors, and HART test resistors. Each added series element reduces the margin.

#### Supply Impedance and the Need for a HART-Compatible Loop

A loop supply with very low output impedance across the HART band will attenuate the communication signal. HART-compatible installations either use a supply that presents sufficient impedance in the 500 Hz to 10 kHz band or add a series resistor (often 250 Ω), which also serves as the analog input shunt. Many PLC analog input modules designed for HART include this internally.

#### Cable and Wiring

- Twisted, shielded pair cable is recommended.
- Cable capacitance and length limit communication distance; as a general guideline, more capacitance reduces the permitted length [Unverified: specific maximum lengths depend on cable type and the number of devices; consult the HART physical layer specification].
- Maintain shield termination practices as for any analog signal to preserve noise immunity.

### Communication Modes

#### Point-to-Point Mode

A single device connects to the loop. The 4-20 mA current carries the primary variable, and the digital HART signal carries additional data.

| Characteristic | Description |
| --- | --- |
| Devices on the loop | One |
| Analog signal | Active (4-20 mA carries the primary variable) |
| Digital signal | Active (additional variables and device information) |
| Device polling address | 0 |
| Typical use | Conventional smart-transmitter installations |

#### Multidrop Mode

Several devices share one pair of wires. Each device is assigned a unique polling address, and its analog output is fixed at a constant current (commonly 4 mA) so it no longer represents the process variable. All process data is read digitally.

| Characteristic | Description |
| --- | --- |
| Devices on the loop | Up to 15 in HART 5 and earlier; up to 63 in HART 6 and later (address range 0 to 63) |
| Analog signal | Fixed at a minimum current per device (commonly 4 mA); not used for the process value |
| Digital signal | Carries all process data |
| Update rate | Slower, because devices are polled in sequence |
| Typical use | Remote monitoring of slow variables such as tank levels, where wiring cost matters |

The total loop current in a multidrop network is the sum of the fixed currents:

$$I_{loop,total} = N \times I_{fixed}$$

**Example**

Ten devices each fixed at 4 mA draw a total of 40 mA, so the loop supply, wiring, and any barriers must handle this current and the voltage drop at the combined current.

[Inference] Multidrop operation is uncommon in PLC-based control, because it prevents use of the analog value for control, reduces update speed, and complicates intrinsic safety calculations. It is used mainly for monitoring.

#### Burst Mode

In burst mode, a device sends a specified response message repeatedly without waiting for a request from the master. This increases the update rate of digital data (for example, updates of the primary variable several times per second) compared with request-response polling. HART 7 extends burst mode to support multiple burst messages from a single device and event-driven (on-change or on-trigger) messaging.

### Master-Slave Architecture

HART uses a master-slave (request-response) architecture with up to two masters on a loop:

| Master | Typical device |
| --- | --- |
| Primary master | A control system, PLC HART I/O module, or host system |
| Secondary master | A handheld communicator or a maintenance laptop with a HART modem |

Slaves (field devices) only respond when addressed (or when in burst mode). The two-master arrangement allows a technician to connect a handheld while the control system continues to operate, with a defined arbitration method (each master observes the other's transaction and waits).

#### Transaction Timing

Each transaction consists of a request from the master followed by a response from the slave. At 1200 baud, a short message takes tens of milliseconds, and a full request-response cycle is commonly cited as roughly 500 ms or a bit more, which sets the typical digital update rate to about two updates per second in request-response mode [Unverified: exact timing depends on message length and device response time].

**Example**

If one request-response transaction takes about 500 ms, polling 10 devices in multidrop mode would take approximately:

$$t_{scan} \approx 10 \times 500\ \text{ms} = 5\ \text{s}$$

per complete pass through all devices, which is too slow for control but adequate for monitoring.

### Message Structure

HART messages are character-oriented frames, each character transmitted as 11 bits (1 start bit, 8 data bits, 1 odd-parity bit, 1 stop bit).

| Field | Purpose |
| --- | --- |
| Preamble | A sequence of 0xFF characters (a minimum of 5 in the original specification, more in some configurations) used for receiver synchronization |
| Start delimiter | Indicates the frame type (request, response, burst) and address format |
| Address | Identifies the target device: short (polling) address or long (unique) address |
| Expansion bytes | Optional, for extending the command number range |
| Command | Command number identifying the requested operation |
| Byte count | Number of bytes in the data field |
| Status (responses) | Two bytes: communication error and response code, and field device status |
| Data | Command-specific data |
| Checksum | Longitudinal parity check (exclusive OR) over the frame bytes |

#### Address Formats

| Format | Length | Use |
| --- | --- | --- |
| Short frame (polling address) | 4 bits (0 to 15 in HART 5; extended to 0 to 63 in HART 6 and later) | Simple polling in multidrop networks; polling address 0 is used for point-to-point with analog active |
| Long frame (unique address) | 38 bits, composed of manufacturer ID, device type, and device ID | Guaranteed unique identification of a specific device |

[Unverified] Field widths and the way the unique address is constructed are defined in the HART data link layer specification; confirm in the specification.

#### Character Framing and Error Detection

Each character includes an odd parity bit, and each frame ends with a longitudinal parity byte. The response status carries communication error bits (parity, framing, overrun, checksum) and an indication of device malfunction. The master can retry a failed transaction.

### Command Structure

HART commands are grouped into classes.

| Command class | Command number range | Description |
| --- | --- | --- |
| Universal | 0 to 30 (approximately, extended with revisions) | Required in all HART-compliant devices; basic identification and variable reading |
| Common practice | 32 to 126 (approximately) | Widely supported optional functions such as trim and damping |
| Device specific | 128 to 253 | Defined by each manufacturer for unique features |

[Unverified] The command ranges and the universal command list vary by HART revision. Consult the current universal and common practice command specifications.

#### Examples of Universal Commands

| Command | Function |
| --- | --- |
| 0 | Read unique identifier (manufacturer, device type, device ID, revision levels) |
| 1 | Read primary variable (value and units) |
| 2 | Read loop current and percent of range |
| 3 | Read dynamic variables and loop current (up to four variables plus current) |
| 6 | Write polling address |
| 7 | Read loop configuration |
| 11 | Read unique identifier associated with a tag |
| 12 | Read message |
| 13 | Read tag, descriptor, and date |
| 15 | Read device information (range limits, damping, transfer function) |
| 16 | Read final assembly number |
| 17 | Write message |
| 18 | Write tag, descriptor, and date |
| 19 | Write final assembly number |

#### Examples of Common Practice Commands

| Command | Function (typical) |
| --- | --- |
| 34 | Write primary variable damping value |
| 35 | Write primary variable range values |
| 36 | Set primary variable upper range value |
| 37 | Set primary variable lower range value |
| 38 | Reset configuration changed flag |
| 40 | Enter or exit fixed current mode (loop test) |
| 41 | Perform device self-test |
| 42 | Perform device reset |
| 43 | Trim primary variable zero |
| 44 | Write primary variable units |
| 45 | Trim loop current zero (DAC trim at 4 mA) |
| 46 | Trim loop current gain (DAC trim at 20 mA) |

[Unverified] Command numbers and functions above are representative of widely documented HART commands. Confirm exact definitions and availability in the device's command documentation (device specific manual or the DD file).

### Device Variables and Dynamic Variables

A HART device can expose several measured and calculated values beyond the one carried by the 4-20 mA signal.

| Variable | Role |
| --- | --- |
| Primary Variable (PV) | The main measurement, normally mapped to the 4-20 mA output |
| Secondary Variable (SV) | An additional measurement (for example, sensor temperature) |
| Tertiary Variable (TV) | A third variable |
| Quaternary Variable (QV) | A fourth variable |

Each of these four *dynamic variables* is assigned from the device's own set of *device variables*, and the assignment can usually be changed through configuration.

**Example**

A Coriolis flowmeter might map:

| Dynamic variable | Device variable |
| --- | --- |
| PV | Mass flow |
| SV | Density |
| TV | Temperature |
| QV | Totalized mass |

The analog 4-20 mA signal carries only PV, while the SV, TV, and QV are accessible only through the digital HART channel. This is a major reason for using HART-enabled I/O in a PLC system.

### Device Status and Diagnostics

Every response from a HART device includes status information that indicates the state of the device.

| Status | Meaning |
| --- | --- |
| Communication error flags | Parity, framing, overrun, or checksum errors in the received request |
| Response code | Indicates whether the command was accepted or why it was rejected |
| Field device status | Bits such as device malfunction, configuration changed, cold start, more status available, loop current fixed, loop current saturated, non-primary variable out of limits, primary variable out of limits |
| Extended device status (HART 6 and 7) | Maintenance required, device variable alert, critical power failure |
| Additional device status (Command 48) | Device-specific diagnostic bytes giving details |

Key flags:

- **More status available:** the device has additional information that can be read with Command 48.
- **Loop current fixed:** the device is in a mode (such as multidrop or loop test) where the analog output does not follow the process variable.
- **Loop current saturated:** the process value is beyond the range limits and the current is clamped.
- **Configuration changed:** a configuration parameter was modified and the flag has not been reset. This supports management-of-change tracking.
- **Cold start:** the device has restarted, which may indicate a power interruption.

These diagnostic flags provide visibility that analog signals alone cannot, such as a transmitter reporting a sensor degradation before the signal changes noticeably.

### Device Description Files

To allow host systems to interact with devices without custom code, each device type has a **Device Description (DD)** file written in Device Description Language (DDL) and registered with FieldComm Group. The DD describes the device's variables, commands, menus, and calibration procedures in a standardized way, and the host uses it to present a consistent user interface.

| Technology | Role |
| --- | --- |
| DD (Device Description) | Standard text-based description of the device, interpreted by the host |
| EDDL (Electronic Device Description Language) | The language standard on which DD is based (IEC 61804) |
| FDT/DTM | A separate frame-based technology in which a vendor-supplied device type manager provides the device interface |
| FDI (Field Device Integration) | A newer unified approach combining EDD and a package with optional UIP, standardized in IEC 62769 |

[Unverified] The relationship and adoption of these technologies depends on the host system vendor and on the device's supported packages. Check the host and the device documentation.

### Connecting to HART Devices

#### Handheld Communicators

A handheld communicator is connected in parallel across the transmitter terminals or across the loop resistor. It acts as the secondary master. Typical operations:

- Read and write configuration, tag, range, and damping.
- Trim the sensor and loop current.
- Perform a loop test by forcing a fixed current.
- Read diagnostics.

The communicator needs the correct loop load (at least the minimum HART resistance) to communicate, so it is typically connected across the 250 Ω resistance or where the series resistance is present.

```mermaid
flowchart LR
    PS["24 V DC loop supply"] --> RES["250 ohm load resistor"]
    RES --> TX["HART transmitter"]
    TX --> PS
    HC["Handheld communicator"] -.->|"Connected across the load resistor or transmitter terminals"| RES
    AI["PLC analog input: reads voltage across the resistor"] -.-> RES
```

#### HART Modems

A HART modem converts between the FSK signal on the loop and a standard computer interface (USB, Bluetooth, serial). Connected to a laptop with configuration software, it allows device configuration and diagnostics. It is wired in parallel across the loop resistance, similarly to a handheld.

#### HART-Capable PLC Analog Modules

Some PLC analog input and output modules include a HART modem for each channel. They read the analog value in the usual way and also communicate digitally with the device. Capabilities vary:

| Capability | Description |
| --- | --- |
| Cyclic HART variable reading | The module polls the device and presents PV, SV, TV, QV, and status in the I/O image |
| Acyclic HART command access | The program or engineering tool sends arbitrary HART commands through the module using a message mechanism or function block |
| Pass-through to asset management | The module acts as a gateway so asset management software can reach each device over the controller network |
| Diagnostic alarms | HART device status maps into PLC diagnostic events |

[Unverified] The amount of HART data that is mapped, the mapping mechanism, and the polling behavior all depend on the module family and vendor. Verify in the module documentation.

#### HART Multiplexers and Remote I/O

A HART multiplexer connects to many loops and communicates with each in turn, presenting the data to an asset management system through a single serial or network interface. It is often used in retrofits, because it allows access to HART data without changing the existing analog I/O.

#### HART Gateways and HART-IP

Gateways translate between HART and other protocols such as Modbus, PROFIBUS, PROFINET, EtherNet/IP, or HART-IP. HART-IP carries HART commands over TCP/UDP, enabling integration with IT networks.

```mermaid
flowchart TD
    A["Field devices on 4-20 mA loops with HART"] --> B{"Access method"}
    B --> C["Handheld communicator or modem: local, on demand"]
    B --> D["HART-capable I/O module: continuous, integrated with PLC"]
    B --> E["HART multiplexer: retrofit, access without changing analog I/O"]
    B --> F["Wireless HART adapter: adds wireless access to a wired device"]
    D --> G["Process image variables, status, acyclic commands"]
    E --> H["Asset management software"]
    D --> H
    C --> I["Local configuration and calibration"]
    F --> H
```

### Using HART in a PLC System

#### Reading Only the Analog Value

With an ordinary analog input module, the PLC reads the 4-20 mA signal and ignores the digital information. This is the simplest arrangement. HART remains available through a handheld or modem for configuration, with no change to the PLC program.

Considerations:

- Confirm that the analog input module does not show noise from the HART signal. Most industrial modules filter it adequately.
- Ensure that the loop impedance is sufficient for the handheld to communicate. A module with a low input resistance (for example under about 230 Ω) can prevent communication. [Unverified: check the module's specified input resistance and whether a HART resistor is required.]
- Verify that surge protectors, barriers, and isolators are HART-transparent. Some devices block the digital signal.

#### Reading HART Variables Through a HART I/O Module

When the module provides HART variables in the process image, the PLC program can use them as ordinary tags.

**Structured Text example (generic structure, field names differ by platform)**

```iecst
FUNCTION_BLOCK FB_HartVariables
VAR_INPUT
    PvRaw       : REAL;     // HART primary variable (digital)
    SvRaw       : REAL;     // secondary variable
    TvRaw       : REAL;
    QvRaw       : REAL;
    DevStatus   : BYTE;     // field device status byte
    CommOk      : BOOL;     // module communication status for this channel
    AnalogEu    : REAL;     // value from the 4-20 mA signal, scaled
    MaxDiff     : REAL := 1.0;  // allowable difference, engineering units
END_VAR
VAR_OUTPUT
    Valid        : BOOL;
    Malfunction  : BOOL;
    ConfigChg    : BOOL;
    Mismatch     : BOOL;
END_VAR
VAR
    tonMismatch : TON;
END_VAR

// Decode selected bits of the field device status byte
Malfunction := (DevStatus AND 16#80) <> 0;   // device malfunction
ConfigChg   := (DevStatus AND 16#40) <> 0;   // configuration changed

// Compare the digital PV with the analog value
tonMismatch(IN := CommOk AND (ABS(PvRaw - AnalogEu) > MaxDiff), PT := T#5s);
Mismatch := tonMismatch.Q;

Valid := CommOk AND NOT Malfunction AND NOT Mismatch;
END_FUNCTION_BLOCK
```

[Unverified] The bit positions shown reflect a commonly documented layout of the field device status byte, but the exact assignment, whether the module passes the byte unmodified, and how the data is mapped depend on the HART revision and on the module. Verify against the module and HART documentation.

The block compares the digital PV with the analog value. A persistent disagreement points to a loop calibration error (for example, an out-of-trim DAC in the transmitter), a configuration mismatch (range differences), or an input scaling error.

**Output (illustrative)**

| Condition | CommOk | Malfunction | PV vs analog | Result |
| --- | --- | --- | --- | --- |
| Normal | TRUE | FALSE | Agree within 1.0 | Valid |
| Transmitter range edited in field | TRUE | FALSE | Disagree for 5 s | Mismatch, not Valid |
| Transmitter malfunction | TRUE | TRUE | Any | Not Valid |
| HART communication lost | FALSE | Not applicable | Not applicable | Not Valid (analog value may still be usable) |

#### Treatment of the Analog Value When HART Is Unavailable

Loss of HART communication does not mean loss of the analog measurement. The 4-20 mA signal continues independently. The program should treat HART status as supplementary diagnostic information, unless the design relies on the digital variables, in which case a HART communication fault must raise an alarm.

### Configuration and Calibration with HART

#### Common Configuration Items

| Parameter | Description |
| --- | --- |
| Tag and descriptor | Short and long identification of the device |
| Measurement range (LRV, URV) | Lower and upper range values mapped to 4 mA and 20 mA |
| Engineering units | Units for the primary variable |
| Damping | Time constant of the device's output filter |
| Transfer function | Linear, square root, or other |
| Alarm direction | Upscale or downscale failure current (NAMUR NE43 levels) |
| Polling address | 0 for point-to-point; 1 to 63 for multidrop |
| Dynamic variable assignment | Mapping device variables to PV, SV, TV, QV |
| Write protect | Hardware or software lock against configuration changes |

The range values define the relationship between process value and loop current:

$$I = 4 + 16 \times \frac{PV - LRV}{URV - LRV}$$

**Example**

A device with LRV = 0 bar and URV = 10 bar outputs 12 mA at 5 bar. If the range is changed in the field to URV = 20 bar without telling the PLC, the same 12 mA now represents 10 bar, so the PLC's fixed scaling would be wrong by a factor of two. The *configuration changed* flag and a digital PV comparison help detect this.

#### Trimming

| Trim type | Purpose |
| --- | --- |
| Sensor trim | Corrects the sensor measurement against a known reference input |
| Loop current (DAC) trim | Corrects the digital-to-analog conversion so the loop current matches the digital value at 4 mA and 20 mA |
| Range change (re-ranging) | Changes the LRV and URV; does not correct accuracy |

Sensor trim and re-ranging are different operations and should not be confused: re-ranging adjusts the mapping of the measured value to the output, whereas trimming adjusts the accuracy of the measurement or output stage.

#### Loop Test

A loop test forces the device to output a fixed current (for example 4, 12, and 20 mA) through a HART command. The technician verifies that the PLC reads the matching value, which checks the wiring, the module, and the scaling end to end. The device status flag *loop current fixed* shows that the output is overridden. The loop must return to normal after the test, and the PLC program should handle (or at least annunciate) the test condition to avoid affecting control.

### Interaction with Wire Break and Range Diagnostics

HART complements analog diagnostics:

- The analog signal indicates failure through NAMUR NE43 current levels (for example near 3.6 mA or above 21 mA).
- The digital channel can say *why* (for example sensor failure, electronics failure, configuration error), which shortens troubleshooting.
- A device in alarm may continue to answer HART commands, while a broken wire silences both analog and digital signals.
- A PV mismatch between the analog and digital values reveals problems the analog signal alone cannot show.

### Asset Management and Predictive Maintenance

HART data feeds asset management systems, which can:

- Record configuration and detect unauthorized changes.
- Track calibration history and schedule maintenance.
- Trend diagnostics such as sensor drift, electronics temperature, and loop current deviation.
- Provide device alerts through status flags before a failure affects the process.

[Inference] Access to HART data through a PLC network requires either HART-capable I/O with pass-through or a separate access path, so the network design and the cybersecurity design should account for write access to device configuration.

### Security and Write Protection

HART devices can be reconfigured over the loop, so uncontrolled access can alter ranges, damping, or alarm direction.

- Use the device's write-protect function (hardware jumper or software lock) where available.
- Control physical and network access to HART modems, multiplexers, and gateways.
- Log and review configuration changes using the *configuration changed* flag and the asset management system's audit trail.
- For safety-related instruments, follow the safety manual and procedures for locking and verifying configuration.

[Unverified] Security capabilities differ between HART revisions, devices, and gateway products. HART 7 introduced features such as enhanced security-related status and extended capabilities, but verify the specifics for each product.

### WirelessHART and HART-IP

| Technology | Description |
| --- | --- |
| WirelessHART | A wireless mesh network protocol (2.4 GHz, based on IEEE 802.15.4 radios) that uses HART commands and device description concepts; standardized as IEC 62591 |
| WirelessHART adapter | A device that attaches to a wired HART transmitter and relays its digital data over the wireless network, useful for retrofits |
| HART-IP | Transports HART commands over Ethernet and IP networks, allowing devices and gateways to be accessed from host systems |

These extensions preserve the HART command set and data model, which lets existing asset management tools and DD files work across wired and wireless installations.

### Comparison with Other Protocols

| Feature | Analog 4-20 mA | HART | Fieldbus (PROFIBUS PA, FOUNDATION Fieldbus) |
| --- | --- | --- | --- |
| Signal | Analog only | Analog plus digital | Digital only |
| Wiring | One pair per device | One pair per device (point-to-point) | Shared segment with many devices |
| Data per device | One variable | Four dynamic variables plus diagnostics (digitally) | Many variables and rich diagnostics |
| Update rate of digital data | Not applicable | Slow (about 2 per second in request-response mode) | Fast, deterministic |
| Reuse of existing 4-20 mA wiring | Not applicable | Yes | Generally requires new infrastructure |
| Control via the digital channel | Not applicable | Rare | Common |
| Complexity | Lowest | Moderate | Highest |

[Inference] HART is generally chosen to add diagnostics and configuration capability to existing or new analog loops, while fieldbus is chosen where fully digital control and a shared-segment architecture are desired.

### Selection Guidelines

1. **Decide whether the digital data is needed.** If only the analog value matters and no asset management is planned, a standard analog input module is sufficient.
2. **Choose the access method.** Handheld only, HART-capable I/O, multiplexer, or wireless adapter, depending on the maintenance strategy and the installed base.
3. **Check loop compatibility.** Confirm the loop resistance, the supply impedance, and that barriers, isolators, and surge protectors are HART-transparent.
4. **Match device and host support.** Confirm that the host system has the DD or package for each device type and revision.
5. **Plan the data mapping.** Decide which HART variables and status bits enter the PLC and how they are used.
6. **Consider hazardous-area requirements.** Intrinsically safe barriers must be compatible with HART and must maintain communication within entity parameters.
7. **Plan for security and change control.** Define who can write to devices and how changes are recorded.
8. **Plan commissioning and testing.** Include HART communication tests and loop tests in the procedure.

### Commissioning Procedure

1. **Verify the wiring and loop power.** Confirm polarity, supply voltage, and loop resistance.
2. **Confirm loop impedance.** Verify the total resistance in the loop meets the HART minimum.
3. **Connect a communicator or modem.** Read the device identity (Command 0), tag, range, and units.
4. **Verify configuration.** Check range values, damping, transfer function, and failure direction against the instrument index.
5. **Perform a loop test.** Force 4, 12, and 20 mA and confirm the PLC reading at each value.
6. **Check trim.** Compare the measured loop current with the digital value and trim if needed.
7. **Verify HART-capable I/O mapping.** Confirm that PV, SV, TV, QV, and status appear correctly in the process image.
8. **Test failure behavior.** Check that failure direction, diagnostic flags, and PLC alarms behave as designed.
9. **Lock the configuration.** Enable write protection where required, and record the final settings.
10. **Document results.** Record the as-found and as-left data.

### Graphical Summary

The following illustration shows how the FSK signal is superimposed on the DC loop current.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" role="img">
<title>HART FSK Signal on a 4-20 mA Loop (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">HART FSK Signal on a 4-20 mA Loop (svg_diagram)</text>
<line x1="60" y1="270" x2="740" y2="270" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="50" x2="60" y2="270" stroke="currentColor" stroke-width="1.5" />
<text x="400" y="298" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Time</text>
<text x="22" y="160" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 22,160)" text-anchor="middle">Loop current</text>
<line x1="60" y1="160" x2="740" y2="160" stroke="#2f9e44" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="740" y="150" text-anchor="end" font-size="11" font-family="sans-serif" fill="#2f9e44">DC loop current (analog value)</text>
<path d="M60,160 C70,130 80,130 90,160 C100,190 110,190 120,160 C130,130 140,130 150,160 C160,190 170,190 180,160 C190,130 200,130 210,160 C220,190 230,190 240,160" fill="none" stroke="#1971c2" stroke-width="2" />
<path d="M240,160 C245,130 250,130 255,160 C260,190 265,190 270,160 C275,130 280,130 285,160 C290,190 295,190 300,160 C305,130 310,130 315,160 C320,190 325,190 330,160 C335,130 340,130 345,160 C350,190 355,190 360,160 C365,130 370,130 375,160 C380,190 385,190 390,160 C395,130 400,130 405,160 C410,190 415,190 420,160" fill="none" stroke="#d9480f" stroke-width="2" />
<path d="M420,160 C430,130 440,130 450,160 C460,190 470,190 480,160 C490,130 500,130 510,160 C520,190 530,190 540,160 C550,130 560,130 570,160 C580,190 590,190 600,160" fill="none" stroke="#1971c2" stroke-width="2" />

<text x="150" y="108" text-anchor="middle" font-size="11" font-family="sans-serif" fill="`#1971c2`">1200 Hz = logic 1</text>

<text x="330" y="108" text-anchor="middle" font-size="11" font-family="sans-serif" fill="`#d9480f`">2200 Hz = logic 0</text>

<text x="510" y="108" text-anchor="middle" font-size="11" font-family="sans-serif" fill="`#1971c2`">1200 Hz = logic 1</text>

<text x="390" y="228" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">The AC component averages to zero over each cycle, so the DC (analog) value is unchanged</text>

<text x="390" y="246" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Amplitude exaggerated for clarity; the real signal is on the order of 0.5 mA peak-to-peak</text>

</svg>

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| No HART communication, analog signal normal | Loop resistance too low, HART-blocking barrier or isolator, low-impedance supply, wrong polling address | Verify at least the minimum loop resistance, check that all series devices are HART-transparent, check the polling address |
| Communication intermittent | Noise, high cable capacitance, long cable, poor connections | Check shielding and routing, review cable type and length, re-terminate |
| Communicator cannot find the device | Device in multidrop with a non-zero address, wrong address search range | Scan all polling addresses, or use the unique address |
| Analog reading shows ripple while HART is active | Analog module bandwidth too wide, insufficient filtering | Increase the module filter time; use a module designed for HART loops |
| Digital PV and analog value disagree | Loop current trim error, range mismatch, scaling error, damping difference | Perform a loop current trim, compare range settings, verify PLC scaling |
| Loop current stuck at 4 mA | Device in multidrop (fixed current), loop test mode left active, fault state | Check the *loop current fixed* flag; set the polling address to 0 and exit loop test |
| Loop current stuck near 3.6 mA or 21 mA or higher | Device in alarm (NAMUR NE43), sensor or electronics failure | Read device status and Command 48 diagnostics |
| *Configuration changed* flag set | A parameter was changed locally or remotely | Review the change, update records, reset the flag after approval |
| HART I/O module shows communication fault | Wiring, low loop impedance, device not responding, module configuration | Check the module channel configuration, measure the loop, test with a handheld |
| Surge protector or barrier blocks HART | Protector with series inductance or filtering, non-HART-compatible isolator | Replace with a HART-compatible type |
| Cannot write configuration | Write protection active | Disable write protect through the proper procedure |
| Two masters conflict | Both masters communicating without arbitration, or a third device on the loop | Ensure only a primary and a secondary master are connected, retry after the other master finishes |

### Common Pitfalls

- **Assuming a standard analog input module reads HART data.** It reads only the 4-20 mA value.
- **Insufficient loop resistance**, which prevents communication even though the analog signal is fine.
- **Installing non-HART-transparent devices** such as certain isolators, barriers, or surge protectors in the loop.
- **Leaving a device in multidrop or fixed-current mode**, which silently freezes the analog output at 4 mA.
- **Changing the range with a handheld without updating the PLC scaling**, creating a measurement error that the PLC cannot see.
- **Forgetting that HART updates are slow**, and using digital variables for fast control.
- **Treating HART communication loss as measurement loss.** The analog signal usually continues unaffected.
- **Leaving devices unprotected against write access**, which allows accidental or unauthorized configuration changes.
- **Not testing a loop after a loop test** and leaving the device in the fixed-current state.
- **Ignoring configuration change flags**, losing the audit trail of modifications.
- **Mixing up re-ranging and trimming**, which leads to incorrect calibration actions.
- **Assuming all devices support the same HART revision and commands**, then finding that a command is not supported.
- **Ignoring cybersecurity** for HART gateways and multiplexers connected to plant networks.

**Conclusion**

HART adds a digital communication channel to the proven 4-20 mA current loop by superimposing a 1200 baud FSK signal that averages to zero and therefore leaves the analog measurement undisturbed. It gives PLC systems and maintenance personnel access to secondary variables, device status, configuration, and calibration functions through handheld communicators, modems, HART-capable I/O modules, multiplexers, and gateways. Reliable operation depends on adequate loop impedance, HART-transparent loop components, correct addressing, and proper handling of fixed-current and multidrop modes. In the PLC program, the analog value remains the primary control signal, while HART variables and status flags provide supplementary diagnostics such as range mismatch detection, malfunction annunciation, and configuration change tracking. Good practice includes commissioning tests such as loop tests and trims, write protection and change control for security, and clear separation of control use (analog) from asset management use (digital).

**Related Topics**

- 4-20 mA current loops, live zero, and NAMUR NE43 failure signaling
- Two-wire, three-wire, and four-wire transmitters and loop power budgets
- Wire break and out of range detection in analog input modules
- Analog input scaling, engineering units, and count conventions
- Signal isolation and conditioning, and HART-transparent isolators and barriers
- Noise, filtering, and shield termination for analog loops
- Intrinsic safety barriers and hazardous area loop design
- WirelessHART, HART-IP, and gateway integration
- Device description technologies: EDDL, FDT/DTM, and FDI
- Asset management and predictive maintenance using device diagnostics
- Fieldbus alternatives: PROFIBUS PA, FOUNDATION Fieldbus, and IO-Link