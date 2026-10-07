## PROFIBUS Diagnostics and Commissioning


### Introduction

Commissioning turns a designed PROFIBUS network into a verified, documented, operating installation. Diagnostics is the continuing activity of detecting, locating, and correcting faults during operation. Both rely on three information sources: **physical-layer measurements** (signal quality, termination, shielding), **protocol-level information** (telegram capture, retry and error counters, token behavior), and **device-level diagnostics** (the standard and extended diagnostic data returned by each slave, DP-V1 alarms, and PA block status).

The methods apply to PROFIBUS DP and FMS on RS-485 and fiber, and to PA on MBP, as defined in IEC 61158 (Type 3), IEC 61784-1 (CPF 3), and the PI (PROFIBUS & PROFINET International) installation and commissioning guidelines.

| Layer of inspection | What is examined | Typical tools |
| --- | --- | --- |
| **Physical (Layer 1)** | Cable, connectors, termination, shielding, signal amplitude, reflections, jitter, supply voltage (PA) | Handheld bus tester, oscilloscope, multimeter, PA segment tester |
| **Data link (Layer 2)** | Telegram integrity, retries, token rotation, station list, parity and framing errors | Protocol analyzer, master diagnostic counters |
| **Application (Layer 7)** | Slave diagnostics, parameterization and configuration faults, alarms, process data quality | Engineering tool, master diagnostic buffer, EDD/DTM/FDI tools |
| **System** | Cycle time, watchdog behavior, fail-safe response, redundancy | Engineering tool statistics, functional tests |

**Key Points**

- Most PROFIBUS faults are physical. Measure the physical layer before suspecting the protocol stack or the PLC program.
- A documented **baseline** recorded at commissioning is the most valuable diagnostic asset, because later measurements are compared against it.
- Acceptance limits vary by tester manufacturer, standard edition, and installation. The values below are typical planning values, so verify them against the current PI commissioning guideline and the instrument's documentation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="320" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Diagnostic Layers and Tools (svg_diagram)</text>
<rect x="40" y="50" width="680" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="380" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Application level</text>
<text x="380" y="92" text-anchor="middle" fill="#111111">Slave_Diag bytes, extended diagnostics, DP-V1 alarms, PA block status</text>
<rect x="40" y="120" width="680" height="60" fill="#dcfce7" stroke="#166534" />
<text x="380" y="142" text-anchor="middle" font-weight="bold" fill="#111111">Data link level</text>
<text x="380" y="162" text-anchor="middle" fill="#111111">Telegram capture, retries, token rotation time, live station list</text>
<rect x="40" y="190" width="680" height="60" fill="#fef3c7" stroke="#92400e" />
<text x="380" y="212" text-anchor="middle" font-weight="bold" fill="#111111">Physical level</text>
<text x="380" y="232" text-anchor="middle" fill="#111111">Termination, amplitude, reflections, jitter, shield, PA voltage and current</text>

<text x="380" y="282" text-anchor="middle" fill="`#374151`">Work bottom-up: a fault at a lower level shows up as symptoms at every level above it.</text>

</svg>

---

### Commissioning Workflow

```mermaid
flowchart TD
    A["Documentation review: topology, addresses, GSD files, bus parameters"] --> B["Visual inspection of cabling, connectors, terminators"]
    B --> C["Cable tests with power off: continuity, shorts, shield"]
    C --> D["Segment tests with devices connected but bus idle: termination, topology"]
    D --> E["Power up and live signal quality test"]
    E --> F["Project download and slave start-up"]
    F --> G["Slave diagnostics review: no Prm_Fault, Cfg_Fault, or alarms"]
    G --> H["Telegram-level check: retries, token rotation, cycle time"]
    H --> I["Functional and fail-safe tests"]
    I --> J["Record baseline and hand over documentation"]
```

#### Step Details

1. **Documentation review.** Confirm the address list (unique addresses 0 to 125), the GSD file revision for each device, the baud rate, cable lengths, repeater positions, and terminator locations.
2. **Visual inspection.** Check connector wiring (A and B not swapped), terminator switches (ON only at the two segment ends), shield clamps seated over a large contact area, cable routing and separation from power cables, bend radii, and cable gland or connector sealing.
3. **Cable tests (power off).** Check continuity of both signal wires and the shield, short circuits between conductors and to the shield, and insulation resistance against the site standard. Verify that the cable type is PROFIBUS-rated.
4. **Segment tests (devices connected, bus idle).** Verify termination and topology with a bus tester. Confirm that exactly two terminations exist per segment, that they are powered, and that segment length matches the drawing.
5. **Live signal tests.** With the network operating, measure amplitude, edges, reflections, and jitter at representative stations, especially the farthest ones.
6. **Download and start-up.** Load the project and observe each slave's start-up: `Slave_Diag`, `Set_Prm`, `Chk_Cfg`, `Slave_Diag`, `Data_Exchange`.
7. **Diagnostic review.** Confirm that no slave reports `Prm_Fault`, `Cfg_Fault`, `Not_Ready`, or pending alarms.
8. **Telegram-level check.** Check retry counters, repeated telegrams, token rotation time, and the real bus cycle time against the requirement.
9. **Functional tests.** Test each slave's inputs and outputs, watchdog behavior, safe states, and (where applicable) redundancy switchover and PROFIsafe functions.
10. **Baseline and handover.** Store the measurement reports, screenshots, captures, and the final parameter set with the project documentation.

---

### Physical-Layer Diagnostics (RS-485)

#### Measurements and Typical Acceptance Guidance

| Measurement | Method | Typical guidance (verify against tester and guideline) |
| --- | --- | --- |
| Continuity and shorts | Multimeter, power off | No short between A, B, and shield. Continuity end to end. |
| Termination | Resistance A to B at a segment end with the terminators powered, or bus tester | Consistent with two terminators per segment. Two 220 ohm networks in parallel give approximately 86 ohm seen by the drivers. |
| Idle level | Differential voltage with no transmission | Line B positive relative to A, above the receiver threshold |
| Signal amplitude | Differential level on the live bus | Clearly above the receiver threshold with margin, and consistent across stations |
| Edge quality | Oscilloscope or tester | Clean edges without ringing that crosses thresholds |
| Reflections | Tester (time-domain view) or oscilloscope | No significant reflection beyond the allowed level |
| Jitter and bit distortion | Tester | Within the tester's limits for the baud rate |
| Shield connection | Continuity to the equipotential system at each device | Low-impedance connection at every device |

The idle differential voltage of the standard termination follows from the resistor divider of 390, 220, and 390 ohm on the 5 V supply:

$$V_{idle} = V_P \cdot \frac{220}{390 + 220 + 390} = 5\ \text{V} \cdot 0.22 = 1.1\ \text{V}$$

This is an idealized value. Cable resistance and the load of other stations reduce it, and the receiver threshold is 200 mV.

The load presented to the drivers by the two terminators in parallel:

$$R_{load} \approx \frac{1}{2}\left(220\ \Omega \parallel 780\ \Omega\right) \approx 86\ \Omega$$

#### Handheld Bus Testers

A bus tester typically offers these functions:

| Function | Purpose |
| --- | --- |
| Cable and connector check (offline) | Detect wiring errors, swapped A and B, missing shield, shorts |
| Termination check | Detect missing, extra, or unpowered terminators |
| Live signal quality | Show amplitude, jitter, and a pass/fail view per station |
| Topology and distance | Estimate distance to stations and to faults with time-domain methods |
| Station list | Show which addresses respond, and detect duplicate addresses |
| Baud rate detection | Determine the rate on an unknown network |
| Reporting | Store results for the baseline |

#### Oscilloscope Use

- Use a **differential probe** or two channels with a math subtraction (A minus B), and avoid grounding a single-ended probe to the shield.
- Trigger on the start of a telegram. At 1.5 Mbit/s a bit lasts about 667 ns, and at 12 Mbit/s about 83 ns, so the scope bandwidth must be well above the signal's harmonic content.
- Look for ringing, slow edges, unequal high and low levels, and amplitude that varies between stations.

**Example: Interpreting waveforms**

| Observation | Likely cause |
| --- | --- |
| Ringing after each edge | Missing termination or a stub |
| Low amplitude at all stations | Extra terminator, too many nodes, wrong cable, driver problem |
| Amplitude drops with distance from the master | Excessive cable length or high contact resistance |
| Distorted idle level or noise bursts between telegrams | Unpowered or missing termination bias, EMC interference |
| Asymmetric bit widths | Cable capacitance, wrong cable type, or a marginal transceiver |

#### Common Physical Faults

| Fault | Symptoms | Remedy |
| --- | --- | --- |
| Missing terminator | Reflections, errors at higher baud rates | Enable the terminator at the segment end |
| Extra terminator | Low amplitude, sporadic dropouts | Disable intermediate terminators |
| Terminator supply lost (end device off) | Errors that correlate with switching that device | Use an active terminator or a permanently powered end station |
| A/B swapped at one device | Corrupted communication, possibly whole-bus failure | Correct the wiring |
| Spur or stub at high baud rate | Reflections, unstable stations | Remove the spur, and use in/out connector terminals |
| Poor shield bonding | Errors that correlate with drives or contactors | Improve the shield connection and equipotential bonding |
| Ground potential differences | Errors, damaged transceivers | Add potential equalization, or use isolated repeaters or fiber |
| Damaged cable or connector | Intermittent faults, especially with vibration | Replace the cable or connector, and inspect the strain relief |

---

### Physical-Layer Diagnostics (PA and MBP)

PA segments carry data and power on the same pair, so diagnostics also cover supply quality.

| Measurement | Typical guidance (verify against the guideline and device data) |
| --- | --- |
| Supply voltage at the last device | At or above the device minimum (about 9 V) with margin |
| Segment current | Sum of device currents below the supply limit, with reserve for additions |
| Signal amplitude at the receiver | About 0.75 to 1.0 V peak-to-peak nominal, with a lower acceptance limit around 350 mV in the guideline |
| Noise | Low, as reported by a PA tester |
| Termination | Exactly two terminators, each about 100 ohm in series with 1 µF, at the trunk ends |
| Insulation and shield | Meets the site standard. The signal pair must remain floating relative to ground. |
| Polarity | Some couplers and junction boxes are polarity sensitive, so verify with the documentation |

The end-of-line voltage is checked with the same budget used in design:

$$V_{end} = V_{supply} - I_{total} \cdot R_{loop}, \qquad R_{loop} = r \cdot L$$

**Example.** A segment with a 13.5 V supply carries 84 mA over 400 m of cable at 44 ohm/km. Then $R_{loop} = 17.6\ \Omega$, the drop is about 1.5 V, and $V_{end} \approx 12.0\ \text{V}$, which is above a typical 9 V device minimum. If the measured value at the last device is much lower, look for high contact resistance, a device drawing excess current, or water in a junction box.

Many modern power conditioners and segment protectors provide **integrated diagnostics** (voltage, current, signal level, and termination status), which can be read by the engineering tool or the control system. In hazardous areas, all measurements must be made with instruments and procedures suitable for the zone, and live work follows the site permit system.

---

### Data Link Diagnostics

#### Protocol Analyzer Use

A protocol analyzer captures telegrams with time stamps and decodes them. It shows what is on the bus without relying on the master's view.

| What to look for | Meaning |
| --- | --- |
| Repeated telegrams with the same FCB | Retries because responses were lost or corrupted |
| Parity, framing, or FCS errors | Physical problems, or a baud rate mismatch |
| Token telegrams (SD4) and their sequence | Ring behavior, token loss, and duplicate addresses |
| Gaps and idle times | Timing parameter problems, slow slaves |
| Response codes with data-high indication | A slave has diagnostic data waiting |
| `Set_Prm` and `Chk_Cfg` contents | Configuration and parameter mismatches |
| Time between token arrivals | Real token rotation time $T_{RR}$ |

The real token rotation time and the token holding time are related by:

$$T_{TH} = T_{TR} - T_{RR}$$

If $T_{RR}$ regularly exceeds the configured target $T_{TR}$, low-priority traffic such as acyclic services and engineering access is starved, and the bus is overloaded.

#### Master Diagnostic Counters

Most masters expose the following, though names and detail vary by vendor:

| Counter or status | Interpretation |
| --- | --- |
| Retry count per slave | Rising counts indicate a marginal physical link or timing |
| Slave failure count | Number of times a slave left data exchange |
| Live station list | Which addresses respond, and their state |
| Bus cycle time (current, min, max) | Compare with the baseline and the requirement |
| Token rotation time | Load and health of a multi-master ring |
| Error flags for parity, framing, and telegram errors | Physical or configuration problems |

#### Cycle Time Verification

A rough estimate of the bus cycle for a single-master system, useful as a plausibility check against the measured value:

$$T_{cycle} \approx \sum_{i=1}^{N}\left[(N_{req,i} + N_{resp,i}) \cdot 11 \cdot t_{bit} + T_{SYN} + T_{SDR,i} + T_{ID}\right] + T_{overhead}$$

where $N_{req,i} = 9 + n_{out,i}$ and $N_{resp,i} = 9 + n_{in,i}$ characters for an SD2 exchange, $T_{SYN}$ is 33 bit times, and $T_{SDR,i}$ and $T_{ID}$ come from device data and bus parameters.

```python
# Illustrative plausibility check of a measured PROFIBUS DP cycle time.
# Educational sketch only: real timing depends on master and slave parameters.

def estimate_cycle_ms(baud, slaves, tsyn=33, tsdr=11, tid=37, overhead_bits=110):
    """slaves: list of (out_bytes, in_bytes). SD2 exchange assumed, no SAP bytes."""
    bits = overhead_bits
    for out_b, in_b in slaves:
        bits += ((9 + out_b) + (9 + in_b)) * 11
        bits += tsyn + tsdr + tid
    return bits * (1.0 / baud) * 1000

def judge(measured_ms, estimate_ms, tolerance=1.5):
    if measured_ms > estimate_ms * tolerance:
        return "measured cycle far above estimate: suspect retries, slow slaves, or bus parameters"
    return "measured cycle plausible"

if __name__ == "__main__":
    slaves = [(4, 4)] * 20
    est = estimate_cycle_ms(1_500_000, slaves)
    print(f"estimate {est:.2f} ms")
    print(judge(measured_ms=9.8, estimate_ms=est))
```

---

### Slave Diagnostics (Application Level)

#### Standard Diagnostic Telegram

The `Slave_Diag` service returns 6 standard bytes plus optional extended diagnostics.

| Byte | Field | Selected bits and meaning |
| --- | --- | --- |
| 1 | `Station_Status_1` | `Station_Non_Existent` (set by the master when no response), `Station_Not_Ready`, `Cfg_Fault`, `Ext_Diag`, `Not_Supported`, `Invalid_Slave_Response`, `Prm_Fault`, `Master_Lock` |
| 2 | `Station_Status_2` | `Prm_Req`, `Stat_Diag`, fixed bit, `WD_On`, `Freeze_Mode`, `Sync_Mode`, reserved, `Deactivated` |
| 3 | `Station_Status_3` | `Ext_Diag_Overflow` |
| 4 | `Master_Add` | Address of the parameterizing master (255 if none) |
| 5 to 6 | `Ident_Number` | Ident number reported by the slave |

#### Interpreting Standard Bits

| Bit | Typical cause | Action |
| --- | --- | --- |
| `Station_Non_Existent` | No response: wiring, address, power, baud rate | Check the physical layer, the address, and the device supply |
| `Station_Not_Ready` | Slave still initializing, or waiting for parameters | Wait, then check the start-up sequence |
| `Cfg_Fault` | Configuration from `Chk_Cfg` differs from the slave's expected configuration | Compare the module list and the identifier bytes with the device |
| `Prm_Fault` | Parameter telegram rejected: ident number mismatch, invalid user parameters, wrong DP-V1 status bytes | Compare the GSD and device ident number, and check the parameter values |
| `Master_Lock` | Slave already parameterized by another master | Resolve the ownership, or address a different slave |
| `Prm_Req` | Slave requests parameterization (for example after a power cycle) | The master should send `Set_Prm` again |
| `Ext_Diag` | Extended diagnostic data is present | Read the extended blocks |
| `Stat_Diag` | Slave holds a static diagnostic (master should keep polling for diagnostics until cleared) | Read the diagnostics and remove the cause |
| `Invalid_Slave_Response` | Response failed a plausibility check | Look for wiring or timing errors |
| `WD_On` | Watchdog active | Normal in operation |

#### Extended Diagnostics

Extended diagnostic data follows byte 6. Block headers identify the type, and the lower six bits give the block length.

| Block type | Content |
| --- | --- |
| **Device-related** | Manufacturer-specific device faults (for example, overtemperature or supply low), texts defined in the GSD |
| **Identifier-related** | Bit field indicating which modules have a problem |
| **Channel-related** | Module identifier, channel number, channel type (bit, byte, or word), and error code |
| **DP-V1 status and alarm blocks** | Status messages and alarm PDUs |

Standard channel error types include short circuit, undervoltage, overvoltage, overload, overtemperature, wire break, upper limit exceeded, lower limit exceeded, and general error. The GSD's diagnostic text sections map codes to readable messages in the engineering tool.

**Example:** A channel-related block reports module 3, channel 2, error type "wire break". The tool displays the text defined in the GSD, and the maintenance team goes to the sensor wiring of that channel.

#### DP-V1 Alarms

DP-V1 devices signal events as alarms that must be acknowledged.

| Alarm type | Meaning |
| --- | --- |
| Diagnostic alarm | A diagnostic event occurred or disappeared |
| Process alarm | A process limit was reached |
| Pull and plug alarms | A module was removed or inserted |
| Status alarm | Module status changed |
| Update alarm | A parameter change took effect |
| Manufacturer-specific alarm | Vendor-defined |

Until the controller acknowledges an alarm, the slave may not report the next alarm of the same type. A common commissioning problem is an application that never acknowledges alarms, so later events appear to be lost.

```mermaid
stateDiagram-v2
    [*] --> NoAlarm
    NoAlarm --> AlarmPending: Event at slave (alarm enabled)
    AlarmPending --> AlarmReported: Master reads alarm via diagnostics or MSAC_C1
    AlarmReported --> NoAlarm: Alarm_Acknowledge received
    AlarmReported --> AlarmReported: Further event of same type blocked until acknowledged
```

#### PA Device Diagnostics

PA devices expose diagnostics through the **Physical Block** and through the **status byte** of every cyclic value.

| Source | Content |
| --- | --- |
| Cyclic status byte | Quality (bad, uncertain, good), sub-status, and limit flags for every measured or set value |
| Physical Block diagnosis parameters | Device-level fault, maintenance-required, and function-check conditions |
| Transducer Block diagnostics | Sensor or actuator specific conditions (for example, sensor failure, valve travel issue) |
| Diagnostic and process alarms | Delivered through the DP-V1 alarm mechanism |
| EDD, DTM, or FDI | Full diagnostic views and calibration or verification methods |

The controller should evaluate the status byte before using a value. For example, quality "bad" should trigger a fallback or hold-last-value strategy, and "uncertain" may trigger a maintenance notice.

**Example:** The 5-byte cyclic value `42 2A 00 00 80` is 42.5 with status `0x80` (good, non-cascade, not limited). A status of `0x0C` would signal bad quality with a sub-status, such as a device failure, and the application should not use the value.

---

### Start-Up Failure Analysis

A slave that does not reach data exchange follows this analysis:

| Step | Check | Finding and action |
| --- | --- | --- |
| 1 | Does the slave respond at all? | No response: physical layer, address, baud rate, power supply, or A/B wiring |
| 2 | Is `Master_Lock` set? | Another master owns the slave |
| 3 | Is `Prm_Fault` set? | Compare ident number (GSD versus device), user parameters, and DP-V1 status bytes |
| 4 | Is `Cfg_Fault` set? | Compare the selected modules and identifier bytes with the device, and check the slot order |
| 5 | Is `Not_Ready` persistent? | Slave internal fault or waiting for a local condition |
| 6 | Does the slave leave data exchange after some time? | Watchdog too short, master cycle too long, or intermittent physical fault |
| 7 | Does it work at a lower baud rate? | Suspect the physical layer (termination, length, stubs) or a timing parameter |

```mermaid
flowchart TD
    A["Slave not in Data_Exchange"] --> B{"Responds to Slave_Diag?"}
    B -- No --> C["Check power, address, baud rate, A/B wiring, termination"]
    B -- Yes --> D{"Master_Lock set?"}
    D -- Yes --> E["Slave owned by another master: resolve ownership"]
    D -- No --> F{"Prm_Fault set?"}
    F -- Yes --> G["Check ident number, user parameters, DP-V1 status bytes"]
    F -- No --> H{"Cfg_Fault set?"}
    H -- Yes --> I["Check module list, identifier bytes, slot order"]
    H -- No --> J{"Drops out later?"}
    J -- Yes --> K["Check watchdog, cycle time, retries, EMC"]
    J -- No --> L["Check master project, group and mode settings"]
```

---

### Functional and Fail-Safe Testing

| Test | Procedure | Expected result |
| --- | --- | --- |
| Input and output verification | Force inputs, and drive outputs from the controller | Values appear correctly in the process image and at the field devices |
| Watchdog test | Remove a slave's master link (for example by disconnecting the cable at the master side) | The slave detects the loss within the watchdog time and applies safe outputs |
| Master STOP behavior | Put the master in STOP | Slaves apply configured substitute values or fail-safe behavior |
| Slave failure reaction | Power off one slave | The master reports the failure. The auto-clear setting determines whether other slaves are affected. |
| Live insertion and removal | Unplug and reconnect a slave, and remove a module if supported | Diagnostics and alarms appear, and the slave restarts without disturbing others |
| Substitute values | Trigger the failure condition | Outputs go to the configured substitute values |
| Redundancy switchover | Fail the active path or master (where redundancy is implemented) | Switchover within the specified time, with no unsafe output state |
| PROFIsafe tests | Follow the safety validation plan | Safe state reached and passivation and reintegration behave as validated |

Functional testing on a live process must follow site safety procedures. Tests that affect actuators should be coordinated with the plant operation.

---

### Documentation and Baseline

| Item | Content |
| --- | --- |
| Topology drawing | Segments, repeaters, OLMs, terminator locations, cable lengths, and addresses |
| Bus parameter set | Baud rate, $T_{SL}$, $T_{SDR}$ limits, $T_{TR}$, G, HSA, retry limit |
| GSD list | File names, revisions, and device firmware releases |
| Measurement reports | Tester output per segment (amplitude, jitter, reflections, termination), PA voltage and current |
| Telegram capture | A short capture in normal operation as a reference |
| Master statistics | Cycle time (min, typical, max), token rotation time, retry counters |
| Diagnostic state | Screenshot or export showing all slaves in data exchange without faults |
| Test records | Functional and fail-safe test results, signed as required |
| IS documentation (PA) | Segment calculation or FISCO compliance, certificates, and drawings |

**Key Points**

- Store the baseline with the project so that maintenance staff can compare later measurements against it.
- Update the documentation and, where needed, the bus parameters after every topology or device change.

---

### Ongoing Diagnostics and Maintenance

#### Continuous Monitoring

| Method | Benefit |
| --- | --- |
| **Permanently installed diagnostic repeaters or modules** | Monitor signal quality, telegram statistics, and topology continuously, and raise warnings before failures occur |
| **Master diagnostic data in the SCADA or DCS** | Retry counters and slave states visible to operators |
| **Asset management systems (EDD, FDT/DTM, FDI)** | Device-level health, maintenance-required indications, and calibration history |
| **Periodic re-measurement** | Compare with the baseline at planned intervals (for example annually, or after modifications) |

Diagnostic repeaters and similar devices are vendor products with differing features, so consult the product documentation for what they measure and how they report it.

#### Trend Indicators

| Indicator | Trend and implication |
| --- | --- |
| Rising retry counts on one slave | Degrading connector, cable, or transceiver at that location |
| Falling signal amplitude or rising jitter | Corrosion, moisture, loose connectors, or added load |
| Cycle time growth | Added devices, more acyclic traffic, or parameter changes |
| More frequent token loss or ring rebuilds | Physical faults or inconsistent bus parameters |
| Increased alarm frequency | Developing process or device problems |

---

### Troubleshooting Quick Reference

| Symptom | Likely cause | First checks |
| --- | --- | --- |
| No communication with any slave | Master fault, wrong baud rate, cable break, missing termination supply | Master status, baud rate, cable continuity, terminators |
| One slave missing | Address error, power, wiring, device fault | Live station list, device supply, connector, address switches |
| Intermittent dropouts | Marginal signal, EMC, terminators, connectors | Bus tester, retry counters, shield bonding |
| Errors only at high baud rate | Stubs, cable length, termination, connector inductance | Remove stubs, verify length limits, verify terminators |
| Slave stuck in parameterization | Ident number, parameters, GSD mismatch | Diagnostic bits, GSD revision, parameter values |
| Configuration fault | Module list mismatch | Compare `Chk_Cfg` identifier bytes with the device |
| Sudden failure after a repeater or OLM was added | Bus parameters not updated | Recompute and download the bus parameters |
| Errors that follow drive or contactor operation | EMC coupling | Cable routing, shield bonding, equipotential system |
| Duplicate address symptoms | Two stations with the same address | Scan with a class 2 master or an analyzer, and correct the addresses |
| Slow acyclic access | Low token holding time, high cyclic load | Token rotation time, acyclic load, $T_{TR}$ setting |
| PA devices not visible | Low supply voltage, too many devices, missing terminator, water ingress | Voltage at the last device, current budget, terminators, junction boxes |
| PA values with bad or uncertain quality | Sensor fault or device mode | Physical Block diagnosis, EDD or DTM |

**Key Points**

- Work from the bottom up: physical layer first, then telegrams, then device diagnostics, then application logic.
- Change one thing at a time and re-measure, so the effect of each change is known.
- Behavior of retries, auto-clear, diagnostics presentation, and counters differs between masters and engineering tools, so consult the vendor documentation.

---

### Safety and Practical Considerations

| Topic | Guidance |
| --- | --- |
| Hazardous areas | Use instruments certified for the zone, and follow the permit-to-work system. Do not open IS or Ex segments without the procedure required by the site. |
| Live work | Disconnecting cables or terminators on a running network can stop communication and trigger fail-safe reactions, so coordinate with operations. |
| Test equipment connection | A tester or analyzer that is connected via a long stub can itself disturb communication at high baud rates, so use the connector's socket designed for tools. |
| Firmware and GSD changes | Change one device at a time, keep the previous GSD, and retest the diagnostics. |
| Safety functions | Changes to PROFIsafe devices or parameters require the revalidation defined in the safety plan. |

---

### Conclusion

Effective PROFIBUS commissioning and diagnostics follow a structured, bottom-up method: verify cabling, termination, and shielding with power off, measure signal quality on the live bus, confirm that every slave reaches data exchange without diagnostic faults, check telegram-level statistics and cycle time, test fail-safe behavior, and record a baseline. In operation, the same tools and indicators (tester measurements, master counters, slave diagnostics, alarms, and PA status bytes) reveal degradation early, and comparison against the baseline turns symptoms into causes quickly. Disciplined documentation and change control keep the installation maintainable over its life.

**Related Topics**

- PROFIBUS Installation Guidelines: Cabling, Grounding, and EMC
- Handheld Bus Testers and Signal Quality Metrics
- Protocol Analysis and Telegram Decoding
- Standard and Extended Slave Diagnostic Structures
- DP-V1 Alarm Handling and Acknowledgment
- PA Segment Diagnostics and Power Conditioner Monitoring
- Bus Parameter Verification and Cycle Time Analysis
- Migration from PROFIBUS to PROFINET