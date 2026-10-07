## Diagnostics via Fieldbus and IO-Link


### Introduction and Scope

**Diagnostics** here means detecting, localizing, and classifying abnormal conditions in end-effectors and their communication paths using the data that smart devices, IO-Link masters, and fieldbus systems already expose. It covers three layers:

1. **Device diagnostics**: what the gripper, vacuum ejector, tool-changer module, sensor, or valve reports about itself (status, events, counters, internal measurements).
2. **Link diagnostics**: the health of the point-to-point connection between the device and its IO-Link master port (communication state, retries, supply, cable condition).
3. **Network diagnostics**: the health of the fieldbus segment that carries master data to the controller (link state, topology, timeouts, error counters, alarms).

**IO-Link** is a point-to-point, three-wire serial communication interface for sensors and actuators, standardized as IEC 61131-9 (Single-drop Digital Communication Interface for small sensors and actuators, SDCI). It carries cyclic process data, acyclic parameter and diagnostic data, and event messages over the same cable that supplies power. An **IO-Link master** terminates up to several such links and acts as a gateway to a **fieldbus** or industrial Ethernet network (for example PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, or legacy PROFIBUS).

For End-Effectors & Tooling, this matters for four reasons:

- **Devices at the tool are increasingly smart.** Electric and pneumatic grippers, vacuum ejectors, welding and dispensing peripherals, tool-changer signal modules, and sensors often offer IO-Link, which exposes counters, temperatures, supply voltages, and error states that discrete I/O cannot.
- **Tool-side communication is mechanically stressed.** Dress packs, tool-changer contacts, and rotating joints degrade, and that degradation shows up first as communication retries, not as a hard failure.
- **Hidden failures are common.** A gripper that reports "closed" through a degraded sensor, or a lock monitor that fails silently, needs diagnostic coverage beyond simple I/O states.
- **Maintenance depends on data quality.** Condition monitoring, predictive maintenance, and spare-parts planning rely on trustworthy device identity, counters, and events.

**Key Points**

- Diagnostics flow through three channels in IO-Link: **process data** (cyclic, fast, small), **service data** (acyclic parameter access via ISDU), and **events** (device- or master-originated messages with a type and a code).
- A fault can originate in the device, the cable or connector, the master, the fieldbus, or the controller. Layered diagnostics exist to localize the fault to one layer quickly.
- Rising **retry counts** and intermittent communication loss are the earliest indicators of cable, connector, and tool-changer contact degradation.
- Standard device-status values map naturally to the NAMUR NE107 classification (normal, maintenance required, out of specification, function check, failure), which supports a consistent alarm philosophy.
- Standard diagnostics supplement but never replace functional-safety design. Safety-related holding, lock-state, and stop functions require an independent, appropriately rated channel.
- Behavior, available parameters, and event texts vary by master vendor, device vendor, firmware, and fieldbus integration. The device's IODD file and the master's documentation are authoritative.

---

### Diagnostic Layers and Data Paths

| Layer | Source | Typical Diagnostic Content | Access Method |
| --- | --- | --- | --- |
| Device | Gripper, ejector, tool-changer module, sensor | Device status, event memory, error count, internal temperature, supply voltage, usage counters | Process data bits, ISDU parameters, events |
| Port/link | IO-Link master port | Port state, communication lost, wrong device, retry/error counters, L+ short circuit or overload, cycle time | Master diagnostic data, port status words, master web or API |
| Master module | IO-Link master | Module health, supply status, firmware, port configuration | Fieldbus module diagnostics, master interface |
| Fieldbus | Network and controller | Link state, topology, timeouts, error counters, device-lost alarms | Fieldbus-native diagnostics (alarms, diagnosis buffer, emergency messages) |
| Controller | PLC or robot controller | Validity flags, interlock states, alarm classes, process context (tool-change in progress) | Application logic |
| Enterprise | Edge, historian, CMMS | Trends, fleet comparison, work orders, audit trail | OPC UA, MQTT, REST, database |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img" aria-labelledby="fb1">
<title id="fb1">Diagnostic Data Path from IO-Link Device to Enterprise Systems (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="26" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#222222">Diagnostic Data Path from IO-Link Device to Enterprise Systems (svg_diagram)</text>
<rect x="20" y="48" width="120" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="80" y="72" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#0d47a1">IO-Link device</text>
<text x="80" y="90" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#333333">gripper, ejector</text>
<rect x="180" y="48" width="120" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="240" y="72" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1b5e20">IO-Link master</text>
<text x="240" y="90" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#333333">port gateway</text>
<rect x="340" y="48" width="120" height="56" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="1.5" />
<text x="400" y="72" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#e65100">Fieldbus</text>
<text x="400" y="90" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#333333">industrial Ethernet</text>
<rect x="500" y="48" width="120" height="56" rx="6" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="560" y="72" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#4a148c">PLC / robot</text>
<text x="560" y="90" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#333333">controller</text>
<rect x="660" y="48" width="120" height="56" rx="6" fill="#fffde7" stroke="#f9a825" stroke-width="1.5" />
<text x="720" y="72" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#8d6e00">Edge / MES</text>
<text x="720" y="90" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#333333">CMMS, analytics</text>
<line x1="140" y1="76" x2="180" y2="76" stroke="#555555" stroke-width="1.5" marker-start="url(#arw)" marker-end="url(#arw)" />
<line x1="300" y1="76" x2="340" y2="76" stroke="#555555" stroke-width="1.5" marker-start="url(#arw)" marker-end="url(#arw)" />
<line x1="460" y1="76" x2="500" y2="76" stroke="#555555" stroke-width="1.5" marker-start="url(#arw)" marker-end="url(#arw)" />
<line x1="620" y1="76" x2="660" y2="76" stroke="#555555" stroke-width="1.5" marker-start="url(#arw)" marker-end="url(#arw)" />
<text x="160" y="126" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444444">C/Q wire:</text>
<text x="160" y="140" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444444">PD, ISDU, events</text>
<text x="320" y="126" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444444">Cyclic I/O,</text>
<text x="320" y="140" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444444">acyclic, alarms</text>
<text x="480" y="126" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444444">Tags, alarms,</text>
<text x="480" y="140" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444444">diagnosis buffer</text>
<text x="640" y="126" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444444">OPC UA, MQTT,</text>
<text x="640" y="140" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444444">REST, database</text>
<g font-family="Arial, sans-serif" font-size="11" fill="#333333">
<rect x="20" y="164" width="120" height="124" rx="4" fill="#f5f9ff" stroke="#90caf9" />
<text x="80" y="184" font-size="12" font-weight="bold" text-anchor="middle">Device</text>
<text x="80" y="206" text-anchor="middle">Device Status</text>
<text x="80" y="224" text-anchor="middle">Event memory</text>
<text x="80" y="242" text-anchor="middle">Error count</text>
<text x="80" y="260" text-anchor="middle">Temp, supply, usage</text>
<rect x="180" y="164" width="120" height="124" rx="4" fill="#f4faf5" stroke="#a5d6a7" />
<text x="240" y="184" font-size="12" font-weight="bold" text-anchor="middle">Master</text>
<text x="240" y="206" text-anchor="middle">Port state, PQI</text>
<text x="240" y="224" text-anchor="middle">Retries, cycle time</text>
<text x="240" y="242" text-anchor="middle">Validation result</text>
<text x="240" y="260" text-anchor="middle">Data Storage</text>
<rect x="340" y="164" width="120" height="124" rx="4" fill="#fffaf2" stroke="#ffcc80" />
<text x="400" y="184" font-size="12" font-weight="bold" text-anchor="middle">Fieldbus</text>
<text x="400" y="206" text-anchor="middle">Link, topology</text>
<text x="400" y="224" text-anchor="middle">Watchdog timeouts</text>
<text x="400" y="242" text-anchor="middle">Alarm records</text>
<text x="400" y="260" text-anchor="middle">Error counters</text>
<rect x="500" y="164" width="120" height="124" rx="4" fill="#faf5fc" stroke="#ce93d8" />
<text x="560" y="184" font-size="12" font-weight="bold" text-anchor="middle">Controller</text>
<text x="560" y="206" text-anchor="middle">Port tags, validity</text>
<text x="560" y="224" text-anchor="middle">Interlock logic</text>
<text x="560" y="242" text-anchor="middle">Alarm classes</text>
<text x="560" y="260" text-anchor="middle">Diagnosis buffer</text>
<rect x="660" y="164" width="120" height="124" rx="4" fill="#fffef5" stroke="#fff176" />
<text x="720" y="184" font-size="12" font-weight="bold" text-anchor="middle">Enterprise</text>
<text x="720" y="206" text-anchor="middle">Trending, RUL</text>
<text x="720" y="224" text-anchor="middle">Work orders</text>
<text x="720" y="242" text-anchor="middle">Fleet comparison</text>
<text x="720" y="260" text-anchor="middle">Audit records</text>
</g>
<rect x="20" y="318" width="760" height="56" rx="6" fill="#fafafa" stroke="#999999" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="400" y="342" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">Safety-related functions use an independent channel (IO-Link Safety or hardwired), not standard diagnostics</text>
<text x="400" y="360" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">Standard diagnostics supplement but never replace safety diagnostics</text>
</svg>

---

### IO-Link Essentials for Diagnostics

#### Physical and Link Characteristics

| Property | Typical Value or Behavior |
| --- | --- |
| Standard | IEC 61131-9 (SDCI); IO-Link Interface and System Specification (V1.1.x is widely deployed) |
| Topology | Point-to-point, one device per master port |
| Cable | Standard unshielded 3- or 5-wire cable, up to 20 m; cable capacitance (about 3 nF) and loop resistance (about 6 Ω) limits apply |
| Connectors | M12 (A-coded, 4 or 5 pins) most common; M8 and others exist |
| Pin functions | Pin 1 L+ (24 V), Pin 3 L-, Pin 4 C/Q (communication or switching signal), Pin 2 (extra signal on Class A, auxiliary power on Class B) |
| Port classes | Class A (signal on pin 2) and Class B (pins 2 and 5 for separate auxiliary power, useful for actuators such as grippers) |
| Transmission rates | COM1 4.8 kbaud, COM2 38.4 kbaud, COM3 230.4 kbaud |
| Typical minimum cycle times | About 18 ms (COM1), 2.3 ms (COM2), 0.4 ms (COM3) |
| Process data size | 0 to 32 bytes input and 0 to 32 bytes output per device |
| Parameter (ISDU) size | Up to 232 bytes per transfer |
| Fallback | If the device is not in IO-Link mode, the port can operate in standard I/O (SIO) mode as a simple switching signal, which provides no IO-Link diagnostics |

Values summarize the specification and should be verified against the current edition and the specific devices and masters.

Two diagnostic implications follow:

- The cable is **unshielded by specification**. In welding cells or near high-power drives, EMC conditions are harsh, and cable routing, shielding practice permitted by the manufacturer, and connector quality become diagnostic variables. Retry counters reveal their effect.
- **Class B auxiliary power** separates actuator supply from the communication supply. Many tools can then lose actuator power (for example during a safe-off state) while still reporting diagnostics. A missing auxiliary supply is a distinct, diagnosable fault.

#### Port Modes and Startup

Typical master port modes are: deactivated, digital input (DI), digital output (DO), IO-Link with manual configuration (`IOL_MANUAL`), and IO-Link with automatic start (`IOL_AUTOSTART`). In IO-Link mode the master follows a startup sequence. It sends a wake-up request, negotiates a supported transmission rate, reads the device's identity, checks the configured **validation level**, optionally performs a **Data Storage** upload or download, parameterizes the device in a pre-operate phase, and then enters the cyclic **operate** state.

```mermaid
flowchart TD
    A["Port configured: IOL_AUTOSTART or IOL_MANUAL"] --> B["Master sends wake-up and tries supported transmission rates"]
    B --> C{"Device responds?"}
    C -->|No| D["Port state: no device; DI/DQ fallback if configured"]
    C -->|Yes| E["Read identification: Vendor ID, Device ID, serial"]
    E --> F{"Validation level satisfied?"}
    F -->|No| G["Port state: wrong or incompatible device; raise diagnosis"]
    F -->|Yes| H["Data Storage: upload or download parameters"]
    H --> I["Preoperate: parameterize via ISDU, read events"]
    I --> J["Operate: cyclic process data exchange"]
    J --> K{"Retries exhausted or cable lost?"}
    K -->|Yes| L["Communication lost: raise diagnosis, apply fail-safe outputs"]
    L --> A
    K -->|No| J
```

Each branch of this state machine corresponds to a different diagnostic message at the master, which is why the port state is the first thing to read when a tool "disappears".

---

### IO-Link Data Channels

| Channel | Direction and Timing | Content | Diagnostic Role |
| --- | --- | --- | --- |
| Process data (PD) | Cyclic, both directions, 0 to 32 bytes each | Measured values, grip state bits, commands, status flags | Fast status, per-cycle health bits, validity |
| Process data validity / Port Qualifier Information (PQI) | Cyclic, delivered with PD in many master integrations | Indicates whether input data are valid and whether a device is connected and communicating | Prevents using stale or invalid data as if it were good |
| Service data (ISDU) | Acyclic, on request, up to 232 bytes per transfer | Identification, parameters, counters, status, detailed diagnostics | Deep diagnostics, configuration, inventory |
| Events | Asynchronous, flagged by the device and read by the master | Event qualifier (mode, type, source, instance) plus a 16-bit event code | Discrete fault, warning, and notification messages |
| Direct parameter page | Low-level device parameters | Min cycle time, M-sequence capability, Vendor ID, Device ID, PD sizes | Link negotiation and identity |

#### ISDU Access and Errors

ISDU transfers read or write parameters by **index** and optional **sub-index**. Failed transfers return error codes. Typical examples are:

| Error Code | Meaning | Common Cause |
| --- | --- | --- |
| 0x8011 | Index not available | Wrong IODD or firmware version; parameter not implemented |
| 0x8012 | Sub-index not available | Array or record element not implemented |
| 0x8023 | Access denied | Read-only parameter written, or access locked |
| 0x8030 | Parameter value out of range | Invalid setpoint, wrong unit scaling |
| 0x8041 | Inconsistent parameter set | Interdependent parameters not mutually valid |

Fieldbus gateways often translate these into their own error structures, so the controller may see a different code than the one the device generated. Behavior depends on the master and integration library.

---

### Device-Level Diagnostics

#### Standard Identification and Diagnostic Parameters

The IO-Link specification reserves standard indices for identification and status. Support for individual items is device-dependent, so check the IODD.

| Index | Parameter | Use |
| --- | --- | --- |
| 0x0002 | System Command | Standard commands such as device reset or restore factory settings (restrict access) |
| 0x0003 | Data Storage Index | Parameter backup and restore support |
| 0x000C | Device Access Locks | Locks for parameter write access, Data Storage, local parameterization, and local user interface |
| 0x0010 | Vendor Name | Asset identification |
| 0x0012 | Product Name | Asset identification |
| 0x0013 | Product ID | Ordering reference |
| 0x0015 | Serial Number | Traceability, identical-device validation |
| 0x0016 | Hardware Revision | Asset inventory |
| 0x0017 | Firmware Revision | Asset inventory, change detection |
| 0x0018 | Application Specific Tag | Plant tagging |
| 0x0020 | Error Count | Number of device-detected errors |
| 0x0024 | Device Status | Overall health (see below) |
| 0x0025 | Detailed Device Status | List of active event codes |
| 0x0028 / 0x0029 | Process Data Input / Output | Readback of current process data |

#### Device Status and NAMUR NE107

The **Device Status** parameter (index 0x0024) takes one of five values. **NAMUR NE107** is the industry recommendation for self-monitoring and diagnosis of field devices, and it defines four diagnostic categories plus normal. The two map directly:

| Device Status Value | Meaning | NE107 Category | Typical Response |
| --- | --- | --- | --- |
| 0 | Device is OK | Normal | None |
| 1 | Maintenance required | Maintenance required | Plan maintenance; order spares |
| 2 | Out of specification | Out of specification | Check conditions; reduced confidence in output |
| 3 | Functional check | Function check | Device under test, teach, or local intervention; do not trust output |
| 4 | Failure | Failure | Stop or hold process; replace or repair |

OPC UA for Devices defines a similar device-health enumeration (normal, failure, check function, off-spec, maintenance required), so this status maps cleanly to enterprise-level models.

#### Event Messages

When a device detects an abnormal condition, it sets an event flag in its response. The master then reads the device's **event memory**, which holds up to six events, each with an **event qualifier** byte and a 16-bit **event code**, and acknowledges them.

The event qualifier packs four fields:

| Bits | Field | Values |
| --- | --- | --- |
| 7 to 6 | Mode | 1 single shot, 2 event disappears, 3 event appears |
| 5 to 4 | Type | 1 notification, 2 warning, 3 error |
| 3 | Source | 0 device, 1 master |
| 2 to 0 | Instance | Identifies the originating device part (for example the application) |

The **mode** field is important because it distinguishes an event that remains active (appears, then later disappears) from a one-time message. Alarm systems should treat these differently: persistent conditions need raise and clear handling, while single-shot messages need rate limiting.

Common standard event codes (the specification's annex is authoritative for exact texts and the complete list):

| Event Code | Typical Meaning | Relevance to End-Effectors |
| --- | --- | --- |
| 0x1000 | General malfunction | Unspecified internal fault; inspect device logs |
| 0x4210 | Device temperature over-run | Overheating drive or electronics, blocked cooling, excessive duty cycle |
| 0x5000 | Device hardware fault | Replace the device |
| 0x5010 | Component malfunction | Internal component failure, such as a sensor or drive element |
| 0x5100 | General power supply fault | Check supply availability |
| 0x5110 / 0x5111 | Primary supply voltage over-run / under-run | Voltage drop in a long or high-resistance cable, a tool-changer contact, or a weak supply |
| 0x5112 | Secondary supply voltage fault (Port Class B) | Missing or unstable actuator auxiliary supply |
| 0x6000 | Device software fault | Firmware issue; check firmware revision |
| 0x6320 / 0x6321 | Parameter error / parameter missing | Bad configuration after replacement or restore |
| 0x6350 | Parameter changed | Audit trail for configuration changes |
| 0x7710 | Short circuit | Wiring or load fault on the device output |
| 0x8C10 / 0x8C20 | Measurement range over-run / under-run | Sensor operating outside its range |

Codes outside the standard table are vendor-specific. Resolve them through the device's IODD, which includes event names and descriptive text.

#### Device-Internal Diagnostics for End-Effectors

Beyond the standard set, smart end-effectors commonly expose vendor-specific diagnostic parameters. Typical examples (availability varies by manufacturer and model) include:

| Device Type | Typical Exposed Data |
| --- | --- |
| Electric gripper | Position, force or current, temperature, supply voltage, cycle counter, operating hours, error history, maintenance interval remaining |
| Pneumatic gripper with IO-Link sensing | Open and closed positions, part-present, stroke time, cycle counter |
| Vacuum ejector | Vacuum level, evacuation time, leakage rate, part-present state, counters of suction cycles and errors, filter or maintenance indicators |
| Tool-changer module | Lock state, tool-present, tool ID, coupling counters, supply and signal status |
| Force/torque or load sensors | Raw value, overload events, offset, calibration status |
| Valve terminals | Channel diagnostics, short circuit, supply, switching counts |

---

### Port and Link-Level Diagnostics

#### Master Port Diagnostics

IO-Link masters report port-level information that the device itself cannot, because the device cannot report its own communication loss. Typical items are:

| Item | Meaning |
| --- | --- |
| Port state | Inactive, DI/DO mode, device not connected, IO-Link operate, communication lost, wrong device |
| Validation result | Whether the connected device matches the configured identity |
| PD valid / PQI | Whether input data may be used |
| L+ supply fault | Short circuit, overload, or undervoltage on the sensor supply |
| Auxiliary supply fault (Class B) | Actuator supply missing or out of range |
| Retry or frame-error counters | Count of repeated or corrupted telegrams (exposed by some masters) |
| Actual and configured cycle time | Indicates whether a device cannot keep the requested cycle |
| Event log | Master and device events with timestamps |

LED conventions vary by vendor (a blinking green LED commonly indicates active IO-Link communication, and red indicates a fault), so the master's manual defines the exact meaning.

#### Retries, Loss of Communication, and Risk

When a telegram is corrupted or unanswered, the master retries. If retries are exhausted, the master declares communication lost. With a per-telegram failure probability $p$ and a maximum retry count $R$ (the specified state machines use a small number, commonly two), a communication loss requires $R+1$ consecutive failures. Assuming independent failures:

$$P_{\text{loss}} = p^{\,R+1}$$

The mean time between communication losses, for cycle time $T_c$, is

$$\text{MTBCL} \approx \frac{T_c}{P_{\text{loss}}}$$

Define the **retry ratio** $\rho = N_{\text{retry}} / N_{\text{cycle}}$ as an estimate of $p$.

**Example.** With $T_c = 2.3$ ms and $R = 2$:

| $p$ | $P_{\text{loss}}$ | MTBCL |
| --- | --- | --- |
| $10^{-5}$ | $10^{-15}$ | about $2.3\times10^{12}$ s (many millennia) |
| $10^{-4}$ | $10^{-12}$ | about $2.3\times10^{9}$ s (about 73 years) |
| $10^{-3}$ | $10^{-9}$ | about $2.3\times10^{6}$ s (about 27 days) |

A rise in $p$ by a factor of 100 (from $10^{-5}$ to $10^{-3}$) shortens the time between communication losses by a factor of $10^{6}$. This is why retry counters are an effective early warning: the process still runs normally while the margin to an outage has collapsed. The independence assumption is optimistic, because EMC bursts and intermittent contacts produce clustered errors, so real loss rates can be higher. [Inference: the numeric thresholds you set on $\rho$ should come from baselines measured on the specific installation.]

#### Link Symptoms and Causes

| Symptom | Likely Causes | First Checks |
| --- | --- | --- |
| Port shows no device | Cable break, wrong pin assignment, device unpowered, port in DI/DO mode, device not IO-Link capable | Port mode, L+ voltage at the device, cable continuity, connector seating |
| Device found, intermittent communication loss | Worn dress-pack cable, tool-changer contact wear or contamination, EMC, connector corrosion, long cable beyond limits | Retry counters, flex-test of cable, clean and inspect contacts, cable length and routing |
| Retry counter rising slowly | Gradual contact or cable degradation, increasing EMC from changed equipment | Trend the counter, compare against other ports, inspect hardware |
| Wrong or incompatible device | Replacement with different model or firmware, validation level too strict, wrong IODD | Device ID and Vendor ID, validation level, device firmware |
| Parameters reset or wrong after replacement | Data Storage disabled, locked, or parameter set invalid | Data Storage settings, Device Access Locks, backup content |
| ISDU timeouts | Cycle time too slow, device busy, ISDU queue saturated by polling | Cycle time, polling interval, acyclic traffic volume |
| Process data valid flag cycling | Marginal communication, device internal restarts | Device events (supply, software), supply voltage |
| Undervoltage events at the device | Voltage drop in long or high-resistance path (including tool-changer contacts), overloaded L+ | Measure voltage at the device under load, contact resistance |
| Overload or short-circuit on a port | Wiring fault, shorted load, failing device | Disconnect the device and test, inspect the cable |

#### Cable, Connector, and Tool-Changer Considerations

- **Dress packs flex continuously.** Fatigue shows up as intermittent errors correlated with robot pose. Correlating communication errors with axis position is a strong diagnostic technique.
- **Tool-changer electrical modules** introduce contact resistance that grows with wear, contamination, and corrosion. Both signal quality (retries) and supply voltage (undervoltage events) can degrade.
- **Cable length and type** must stay within the specification, and non-standard cables (shielded, high-capacitance) can violate the capacitance limit and degrade the link.
- **Routing** separates IO-Link cables from high-current and servo power cables, especially in welding cells.

---

### Identification, Validation, and Data Storage

#### Validation Levels

Masters can compare the connected device's identity to the configured expectation:

| Inspection Level | Compared Fields | Use |
| --- | --- | --- |
| No check | None | Flexible ports, such as tool-changer ports that accept many tools |
| Type compatible | Vendor ID and Device ID | Allows replacement by the same model |
| Identical | Vendor ID, Device ID, and serial number | Strict traceability; rejects any unit swap until reconfigured |

A validation failure reports a wrong-device condition and blocks cyclic operation, which prevents a mis-matched tool from running with the wrong parameters.

#### Data Storage and Device Replacement

**Data Storage** (also called the parameter server) lets the master hold a copy of a device's parameter set. When a device is replaced with a compatible one, the master can download the stored parameters automatically, so the new unit behaves like the old one without a laptop on site. The stored set has a bounded size (on the order of 2 KiB per device in the specification), and the device signals changes so the master can upload updated parameters.

```mermaid
flowchart TD
    A["Device fails or is replaced"] --> B["Master detects new device on port"]
    B --> C{"Identity matches validation level?"}
    C -->|No| D["Wrong device diagnosis: stop; correct tool or reconfigure port"]
    C -->|Yes| E{"Data Storage enabled and backup valid?"}
    E -->|No| F["Manual parameterization via IODD tool; then upload backup"]
    E -->|Yes| G["Master downloads stored parameters to the new device"]
    G --> H["Device enters operate; read identification and firmware"]
    H --> I{"Firmware or parameter mismatch events?"}
    I -->|Yes| J["Investigate: firmware change, parameter errors, locked access"]
    I -->|No| K["Run functional verification: stroke, force, sensors"]
    K --> L["Record serial, firmware, and replacement in CMMS"]
```

Practical points:

- Treat Data Storage as a **backup**, not as a substitute for configuration management. Keep a controlled copy of the intended parameter sets outside the master.
- A downloaded parameter set restores configuration but does not prove function. Always **verify** grip force, stroke, sensor switching, and TCP after replacing an end-effector component.
- Device Access Locks can block Data Storage or parameter writes. If a replacement does not restore as expected, check these locks.
- Behavior (automatic restore, interaction with firmware versions, handling of mismatched revisions) varies by master and device, so verify it during commissioning with a replacement test.

#### Asset Inventory via IO-Link

Reading identification parameters (vendor, product, serial, hardware and firmware revisions, application tag) from every device builds an inventory automatically. Comparing successive scans detects unexpected swaps, firmware changes, and untagged devices. This is a low-cost control for configuration drift.

---

### IODD and Engineering Tools

The **IO Device Description (IODD)** is an XML file supplied by the device manufacturer that describes a device in machine-readable form: identity, process data layout, parameters (index, type, range, unit, access), event codes and texts, menus, and communication properties. A shared repository (the IODD Finder, operated by the IO-Link community) distributes IODDs.

IODD use in diagnostics:

- **Decoding process data**: bit and byte meaning of status flags, scaling of measured values.
- **Resolving event codes**: vendor-specific codes appear with names and recommended actions.
- **Parameter browsing**: ISDU indices, types, and units for diagnostic counters.
- **Version control**: tie an IODD version to the device firmware. A mismatch produces "index not available" or misinterpreted data.

Configuration and diagnostic tools include the master vendor's engineering software, PLC-vendor integration (device library or function blocks that wrap acyclic access), and master web interfaces. Many masters also expose JSON, REST, MQTT, or OPC UA interfaces for IT-side access, with vendor-specific schemas.

---

### Fieldbus Integration and Diagnostics

The IO-Link master maps each port into the fieldbus as a module or a block of cyclic data, provides acyclic access to ISDU, and forwards selected diagnostics as fieldbus alarms or status words. The mapping is vendor-specific. The IO-Link community publishes integration specifications that define common approaches, but implementation depth varies.

| Fieldbus | Cyclic Data | ISDU / Acyclic Access | Diagnostic Mechanism | Notes |
| --- | --- | --- | --- | --- |
| PROFINET | Port modules in a GSDML-described device; input/output data sized per port | Acyclic record-data services, usually wrapped in controller function blocks | Diagnosis and channel-diagnosis alarms, module pull/plug alarms, identification and maintenance (I&M) records | Topology via LLDP; ring redundancy via MRP where used |
| EtherNet/IP | I/O assemblies described by EDS or add-on profile | Explicit messaging (CIP) to master objects | Module and network status, connection timeouts, controller fault tags | Requested packet interval and connection timeout set the detection speed |
| EtherCAT | Process data objects (PDO) described by ESI | CANopen-over-EtherCAT (CoE) service data objects, with vendor-specific mapping | Emergency messages, application layer (AL) status, working counter, error counters in slave controllers | Distributed clocks and sync diagnostics where used |
| Modbus TCP | Register mapping in the master | Register or function-code sequences defined by the vendor | Exception responses, connection loss, status registers | Mapping is entirely vendor-specific |
| PROFIBUS DP | Cyclic I/O per GSD | DP-V1 acyclic read/write | Standard and extended diagnostic telegrams | Legacy; sometimes bridged to newer systems |
| CANopen and others | PDO mapping | SDO | Emergency messages, error register, heartbeat | Device-profile dependent |

#### Cyclic versus Acyclic Strategy

- **Cyclic (process data)**: put fast, essential states here: device ready, part present, error and warning bits, and validity. Keep it small.
- **Acyclic (ISDU)**: poll slower diagnostic items (counters, temperature, firmware) at intervals matched to their rate of change, for example every few seconds or minutes. Do not poll everything every cycle, because acyclic bandwidth is limited and shared.
- **Events**: forward through the master's alarm mechanism where available. This avoids polling for rare messages.

#### IT-Side and Edge Access

Many masters offer an additional non-real-time interface (REST, MQTT, OPC UA) so that an edge gateway can read diagnostics and parameters without loading the PLC. This separates condition-monitoring traffic from control traffic. Security and access control must follow the plant's network policy (see *Safety and Cybersecurity*).

---

### Fieldbus Network Diagnostics

Failures between the master and the controller look different from device-side failures. Common indicators:

| Observation | Possible Meaning | Check |
| --- | --- | --- |
| Master disappears from the network | Link loss, power loss, address conflict, switch fault | Link LED, switch port status, power, device name or IP assignment |
| Many modules go "lost" at once | Network segment or master-level problem, not individual devices | Topology and neighbor information, switch, cabling |
| Intermittent timeouts | Packet loss, congestion, EMC, bad connectors | Port error counters, cable inspection, traffic load |
| Increasing frame or CRC error counters | Physical-layer degradation | Replace patch cables and connectors, check shielding and grounding |
| Controller reports a watchdog or connection timeout | Update time too aggressive for network conditions, controller overload | Update or packet interval, controller load |
| Slow acyclic responses | Acyclic channel saturated or master busy | Polling schedule, number of concurrent requests |
| Topology differs from design | Unexpected cable swap or device addition | Compare discovered topology with the engineered one |

Typical native diagnostic features include link state and error counters per port, topology discovery (for example neighbor detection in PROFINET), working-counter monitoring in EtherCAT, connection status and fault tags in EtherNet/IP, and emergency telegrams in CANopen-style networks. Network analyzers and vendor diagnostic tools complement them.

Detection speed is set by watchdog or timeout parameters: a longer timeout tolerates more disturbance but delays fault detection. For tools carrying parts, a fault must be detected and a safe behavior applied within the time defined by the application risk assessment, so those parameters are part of the safety design, not only of availability tuning.

---

### Timing and Bandwidth

#### ISDU Transfer Time

An ISDU read or write moves through a small on-request channel that carries a fixed number of bytes per IO-Link cycle (depending on the M-sequence type, for example 1, 2, 8, or 32 bytes). A rough estimate:

$$N_{\text{cycles}} \approx \left\lceil \frac{b_{\text{req}}}{n_{\text{OD}}} \right\rceil + \left\lceil \frac{b_{\text{resp}}}{n_{\text{OD}}} \right\rceil, \qquad T_{\text{ISDU}} \approx N_{\text{cycles}}\,T_c$$

where $b_{\text{req}}$ and $b_{\text{resp}}$ are request and response sizes including headers, $n_{\text{OD}}$ is the on-request bytes per cycle, and $T_c$ is the IO-Link cycle time. This ignores master scheduling and polling overhead, so treat it as a lower bound.

**Example.** Read a 16-byte parameter with $n_{\text{OD}} = 2$ and $T_c = 2.3$ ms. Assume a 4-byte request and an 18-byte response:

$$N_{\text{cycles}} \approx \lceil 4/2 \rceil + \lceil 18/2 \rceil = 2 + 9 = 11, \qquad T_{\text{ISDU}} \approx 11 \times 2.3 = 25.3 \text{ ms}$$

Reading 30 such parameters sequentially from one device takes about 0.76 s, and the master or fieldbus gateway may serialize requests across ports. Plan polling schedules accordingly.

#### End-to-End Latency

A diagnostic signal reaching the controller passes through several asynchronous stages:

$$T_{\text{e2e}} \le T_{\text{dev}} + T_{\text{IOL}} + T_{\text{master}} + T_{\text{bus}} + T_{\text{PLC}}$$

**Example (illustrative).** Device sampling 1 ms, IO-Link cycle 2.3 ms, master processing 1 ms, fieldbus update 4 ms, PLC scan 10 ms gives a worst case of about 18 ms. Since the stages are not synchronized, a fast transient (a grip loss lasting a few milliseconds) can be missed or aliased. Fast reactions belong in the device, the drive, or a safety function, not in the diagnostic path.

---

### Diagnostics for Grippers, Vacuum Tooling, and Tool Changers

#### Illustrative Process Data Layout for a Smart Electric Gripper

Actual layouts are defined in the IODD. A typical pattern:

| Byte | Content (Illustrative) |
| --- | --- |
| 0, bit 0 | Open position reached |
| 0, bit 1 | Closed position reached |
| 0, bit 2 | Part detected |
| 0, bit 3 | Moving |
| 0, bit 4 | Error |
| 0, bit 5 | Warning |
| 0, bit 6 | Maintenance required |
| 0, bit 7 | Ready |
| 1 to 2 | Actual position (scaled integer) |
| 3 | Grip force or current (percent of rated) |

The error, warning, and maintenance bits give the controller immediate, per-cycle health context, and the detailed cause is then fetched acyclically (event memory, Detailed Device Status, vendor counters).

#### Mapping Observations to Failure Modes

| Observation in IO-Link Data | Likely Condition | Follow-Up |
| --- | --- | --- |
| Maintenance-required bit set, usage counter near rated life | Wear-part end-of-life (seals, pads, lead screw) | Plan replacement; reserve spares |
| Rising device temperature at same duty | Increasing friction, blocked cooling, lubrication loss | Inspect and service per manufacturer |
| Primary supply under-run events during motion | Voltage drop in cable or tool-changer contacts | Measure voltage at the device under load; inspect contacts |
| Auxiliary supply fault (Class B) | Actuator power missing or unstable | Check actuator supply and wiring |
| Part-present flapping while closed | Sensor fault, unstable grip, part slip | Check sensor, grip force, pad condition |
| Vacuum evacuation time rising (ejector data) | Cup wear, filter clogging, leakage | Inspect cups, filter, tubing |
| Error count growing slowly | Accumulating internal faults | Review event history; compare with other units |
| Frequent "parameter changed" events | Unauthorized or automated parameter edits | Review access locks and change control |
| Device reboots (software or supply events) | Firmware fault or supply dips | Check supply, firmware version |
| Comm loss correlated with a robot pose | Dress-pack fatigue | Flex-test cable; replace dress-pack section |

#### Tool-Changer Specific Practices

- **Expected disappearance.** When a tool is exchanged, the IO-Link device behind the changer disappears and a different one appears. Alarm logic must be **context-aware**: suppress "device lost" alarms while a tool change is in progress, and raise them if loss occurs while a tool is supposed to be coupled.
- **Tool identity check.** After each exchange, read Vendor ID, Device ID, and serial number to confirm that the intended tool is mounted. This catches mix-ups, and it also supports usage tracking per serial number.
- **Port configuration.** Ports shared by several tools often use a relaxed validation level (for example no check or type compatible). Some masters allow runtime reconfiguration or multiple stored configurations, but availability varies by vendor.
- **Parameter handoff.** Different tools may need different parameters at startup. Check how Data Storage behaves when devices change on the same port, since a stored backup for one tool must not be downloaded into another.
- **Contact health.** Trend retries, undervoltage events, and failed exchanges per 1000 changes. Rising trends point to contact wear or contamination at the changer's electrical module.
- **Locked-state confirmation.** The mechanical lock state used for safety must come from a safety-rated or independently verified sensing path, not from a standard diagnostic bit alone.

#### Behavior on Communication Loss

A key design question is what the end-effector does when communication stops:

- Some gripper devices apply a **configured fail-safe state** (hold, open, or a defined position) when they detect loss of cyclic data, and the master can mark outputs invalid.
- A gripper that holds a part must not release it because of a communication fault, unless the risk assessment calls for that.
- Whether the device holds position, depends on spring or mechanical features, or reverts to defaults is device-specific. Verify it in the documentation and by test, and include it in periodic failure-finding tests.

---

### Alarm Normalization and Event Handling

Diagnostic sources produce different formats: IO-Link events, device status values, master port states, fieldbus alarms, and controller faults. A **normalization layer** converts them into a common model, so operators see a consistent alarm philosophy.

| Source Condition | NE107 Category (Suggested) | Alarm Priority (Illustrative) | Action |
| --- | --- | --- | --- |
| Device Status 4 or error event active | Failure | High | Stop or hold; contain; replace or repair |
| Communication lost while tool coupled | Failure | High | Apply fail-safe behavior; inspect cable and contacts |
| Wrong device on port | Failure | High | Block operation; correct tool or configuration |
| Warning event active, status 2 | Out of specification | Medium | Verify conditions; increase inspection |
| Maintenance required (status 1, counter limit) | Maintenance required | Low | Schedule maintenance at next opportunity |
| Retry ratio above alert limit | Maintenance required | Low to medium | Inspect cable and contacts |
| Device in functional check (status 3) | Function check | Medium | Confirm intentional; do not use data |
| Fieldbus watchdog or module lost | Failure | High | Controller reaction per safety design; check network |
| Parameter changed notification | None (audit) | Information | Log with user and time |

The suggested mapping is a policy choice. Define it in the plant alarm philosophy, and keep it consistent across devices and vendors.

```mermaid
flowchart TD
    A["Raw diagnostic input: event, status, port state, fieldbus alarm"] --> B{"Event mode"}
    B -->|Appears| C["Raise alarm, record start time, add to active set"]
    B -->|Disappears| D["Clear alarm if active, record duration"]
    B -->|Single shot| E{"Repeat within suppression window?"}
    E -->|Yes| F["Suppress and increment counter"]
    E -->|No| G["Log notification, update counters"]
    C --> H{"Tool change in progress or planned state?"}
    H -->|Yes| I["Suppress or downgrade expected conditions"]
    H -->|No| J["Map to NE107 category and priority"]
    I --> K["Log with context only"]
    J --> L["Present to operator, trigger interlock or work order as configured"]
    D --> M["Update device health: worst active condition"]
    G --> M
    L --> M
```

Design rules:

- **Persistence.** Keep an active set of conditions keyed by port, event code, source, and instance, so that a repeated "appears" message does not create duplicate alarms.
- **Rate limiting.** Suppress repeats of single-shot messages in a short window. Event storms can overload alarm systems and mask real problems.
- **Health aggregation.** Report the device's overall health as the worst of its reported status and its active events.
- **Context.** Attach tool ID, recipe, robot state, and cycle count to every diagnostic record, because many conditions are only meaningful in context.
- **Acknowledgment and audit.** Record who acknowledged what and when. Parameter-change events support configuration audits.

---

### From Diagnostics to Condition Monitoring and Maintenance

**Condition monitoring** is the continuous measurement of health indicators to detect change from a baseline. IO-Link data supports it directly.

- **Counters and usage.** Cycle counts, operating hours, and error counts drive usage-based preventive maintenance and spare-part forecasting.
- **Trended indicators.** Device temperature, supply voltage minima, evacuation time, and stroke time can be monitored with statistical charts such as EWMA (exponentially weighted moving average, which smooths successive values to expose slow drift) or CUSUM (cumulative sum, which accumulates small deviations from target). Reset them after maintenance so stale values do not alarm on a renewed tool.
- **Link health indicators.** The retry ratio $\rho$, the number of communication losses, and undervoltage events form a leading indicator of cable and contact degradation.
- **Work-order integration.** A maintenance-required status or a trend crossing an alert limit can create a CMMS work order automatically, with tool ID, port, and diagnostic snapshot attached.
- **As-found data.** Record the physical condition found at each service next to the diagnostic data that preceded it. This is the evidence for tuning thresholds.

Useful program indicators:

| Indicator | Definition | Purpose |
| --- | --- | --- |
| Retry ratio | $\rho = N_{\text{retry}} / N_{\text{cycle}}$ | Early warning of link degradation |
| Communication losses per 1000 operating hours | Count of lost-communication events normalized by usage | Reliability of the link layer |
| Events per 1000 cycles by code | Rate of each event code | Dominant failure modes |
| ISDU success rate | Successful acyclic reads ÷ attempts | Acyclic path health |
| Backup coverage | Devices with a current Data Storage backup ÷ devices | Replacement readiness |
| Inventory conformity | Devices matching intended model and firmware ÷ devices | Configuration control |
| Alert lead time | Time from first alert to functional failure | Value of the diagnostic program |

---

### Safety and Cybersecurity

#### Functional Safety

- **IO-Link Safety** is an extension that adds a safety communication layer over standard IO-Link using a black-channel principle, intended for safety devices up to high integrity levels. It needs certified masters and devices and follows machine-safety standards such as ISO 13849-1, IEC 62061, and IEC 61508. [Inference: availability of IO-Link Safety grippers or tool-changer modules is limited and should be confirmed per supplier.]
- **Standard diagnostics are not safety functions.** Do not use a standard status bit to confirm a safety-relevant lock state, safe holding of a hazardous load, or a safe stop. Use a safety-rated path and keep standard diagnostics for maintenance and availability.
- **Fail-safe outputs.** Confirm and test how outputs behave on communication loss, controller stop, and power loss, and design for the safe state.
- **Verification.** Include periodic failure-finding tests for functions whose failure would be hidden (for example a monitored lock sensor), in line with the plant's maintenance strategy and the robot system's risk assessment (ISO 10218).

#### Cybersecurity

- **Segment** the OT network. Masters that expose web servers, REST, MQTT, or OPC UA interfaces should be isolated and access-controlled.
- **Change default credentials** and disable unused services. Prefer authenticated, encrypted interfaces where the master supports them.
- **Control parameter access.** Use Device Access Locks to prevent unintended or unauthorized parameter writes. Restrict system commands such as factory reset.
- **Audit.** Log parameter changes (the standard "parameter changed" event helps), master configuration changes, and firmware updates.
- **Firmware management.** Track firmware revisions through the identification parameters, and apply updates under change control, since a firmware change can alter diagnostics and behavior.
- **Frameworks.** The IEC 62443 series addresses security for industrial automation and control systems.

---

### Commissioning and Troubleshooting Procedure

#### Commissioning Checklist

1. **Hardware.** Verify cable type and length, connector seating, pin assignment, and supply voltage under load (including through tool-changer contacts).
2. **Master configuration.** Set the port mode, cycle time, process data sizes, and validation level.
3. **Engineering files.** Import the fieldbus description file (GSDML, EDS, ESI, or equivalent) and the device IODDs at the correct versions.
4. **Identity.** Read vendor, product, serial, and firmware, and record them as the baseline inventory.
5. **Process data.** Verify the mapping of each bit and value, and confirm the validity flag behavior.
6. **Diagnostics.** Read Device Status, Error Count, and event memory. Trigger a test event if the device supports it, and verify that it reaches the controller and the alarm system.
7. **Replacement test.** Replace a device with a known-good unit, confirm automatic restore, and verify function.
8. **Fault injection.** Disconnect the cable, power-cycle the master, and break the fieldbus link, and confirm detection time and safe behavior.
9. **Baseline.** Record retry counters, actual cycle times, supply voltages, and temperatures under normal operation.
10. **Documentation.** Record parameter sets, validation settings, thresholds, and alarm mapping under change control.

#### Troubleshooting Flow

```mermaid
flowchart TD
    A["Symptom: tool not responding or faulted"] --> B{"Master module healthy and visible on fieldbus?"}
    B -->|No| C["Network or master power problem: check link, switch, supply, addressing"]
    B -->|Yes| D{"Port state?"}
    D -->|No device| E["Check mode, L+ voltage, cable, connector, device power"]
    D -->|Wrong device| F["Check identity, validation level, IODD and firmware"]
    D -->|Comm lost or unstable| G["Check retry counters, cable flex, tool-changer contacts, EMC, cable length"]
    D -->|Operate| H{"Device Status and events?"}
    H -->|Failure or error event| I["Resolve event code via IODD; apply recommended action"]
    H -->|Warning or maintenance| J["Plan maintenance; verify conditions"]
    H -->|OK| K{"Process data plausible and valid?"}
    K -->|No| L["Check PD mapping, scaling, validity flag, sensor"]
    K -->|Yes| M["Fault likely in application logic, mechanics, or process"]
    C --> N["Verify fix, record cause, update baseline"]
    E --> N
    F --> N
    G --> N
    I --> N
    J --> N
    L --> N
    M --> N
```

---

### Reference Implementation in Python

The code implements event-qualifier decoding, an event processor with persistence and rate limiting, device-health aggregation using the NE107-aligned status, an ISDU transfer-time estimate, a communication-loss risk calculation, an EWMA-based link-health monitor on the retry ratio, and a device-validation check. It uses simulated inputs, because real access depends on the master vendor's interface. Validate the code and the numeric thresholds against actual masters, devices, and plant data before use.

**Example**

```python
import math
from dataclasses import dataclass
from enum import IntEnum

import numpy as np


# ---------- Event decoding (IO-Link event qualifier + 16-bit event code) ----------
MODE = {1: "SINGLE_SHOT", 2: "DISAPPEARS", 3: "APPEARS"}
ETYPE = {1: "NOTIFICATION", 2: "WARNING", 3: "ERROR"}

# Subset of standard device events; resolve vendor-specific codes via the IODD.
EVENT_TEXT = {
    0x1000: "General malfunction",
    0x4210: "Device temperature over-run",
    0x5000: "Device hardware fault",
    0x5010: "Component malfunction",
    0x5100: "Device power supply fault",
    0x5110: "Primary supply voltage over-run",
    0x5111: "Primary supply voltage under-run",
    0x5112: "Secondary supply voltage fault (Port Class B)",
    0x6000: "Device software fault",
    0x6320: "Parameter error",
    0x6321: "Parameter missing",
    0x6350: "Parameter changed",
    0x7710: "Short circuit",
    0x8C10: "Measurement range over-run",
    0x8C20: "Measurement range under-run",
}


@dataclass(frozen=True)
class IOLEvent:
    port: int
    qualifier: int
    code: int
    t: float = 0.0

    @property
    def mode(self):
        return MODE.get((self.qualifier >> 6) & 0x3, "RESERVED")

    @property
    def etype(self):
        return ETYPE.get((self.qualifier >> 4) & 0x3, "RESERVED")

    @property
    def source(self):
        return "MASTER" if (self.qualifier >> 3) & 0x1 else "DEVICE"

    @property
    def instance(self):
        return self.qualifier & 0x7

    @property
    def key(self):
        return (self.port, self.code, self.source, self.instance)

    @property
    def text(self):
        return EVENT_TEXT.get(self.code, "Unknown code (resolve via IODD)")


# ---------- Device status aligned with NAMUR NE107 ----------
class DeviceStatus(IntEnum):
    OK = 0
    MAINTENANCE_REQUIRED = 1
    OUT_OF_SPECIFICATION = 2
    FUNCTIONAL_CHECK = 3
    FAILURE = 4


SEVERITY = {
    DeviceStatus.OK: 0,
    DeviceStatus.MAINTENANCE_REQUIRED: 1,
    DeviceStatus.OUT_OF_SPECIFICATION: 2,
    DeviceStatus.FUNCTIONAL_CHECK: 2,
    DeviceStatus.FAILURE: 3,
}


def status_from_event(ev):
    """Plant policy: ERROR -> FAILURE, WARNING -> MAINTENANCE_REQUIRED."""
    if ev.etype == "ERROR":
        return DeviceStatus.FAILURE
    if ev.etype == "WARNING":
        return DeviceStatus.MAINTENANCE_REQUIRED
    return DeviceStatus.OK


def aggregate_health(reported, active_events):
    worst = reported
    for ev in active_events.values():
        s = status_from_event(ev)
        if SEVERITY[s] > SEVERITY[worst]:
            worst = s
    return worst


# ---------- Event processor: persistence and rate limiting ----------
class EventProcessor:
    def __init__(self, min_repeat_s=5.0):
        self.active = {}
        self.last_seen = {}
        self.min_repeat_s = min_repeat_s

    def handle(self, ev):
        k = ev.key
        if ev.mode == "APPEARS":
            if k in self.active:
                return None                      # duplicate appear
            self.active[k] = ev
            return ("RAISE", ev)
        if ev.mode == "DISAPPEARS":
            if k in self.active:
                del self.active[k]
                return ("CLEAR", ev)
            return None
        last = self.last_seen.get(k)             # single shot: rate limit
        if last is not None and ev.t - last < self.min_repeat_s:
            return None
        self.last_seen[k] = ev.t
        return ("NOTIFY", ev)


# ---------- Timing and risk estimates ----------
def isdu_time_ms(payload_bytes, od_bytes_per_cycle, cycle_ms,
                 direction="read", overhead_req=4, overhead_resp=2):
    if direction == "read":
        req, resp = overhead_req, payload_bytes + overhead_resp
    else:
        req, resp = overhead_req + payload_bytes, overhead_resp
    cycles = math.ceil(req / od_bytes_per_cycle) + math.ceil(resp / od_bytes_per_cycle)
    return cycles * cycle_ms


def mean_time_between_comm_losses_s(p_frame, max_retry, cycle_ms):
    """Assumes independent telegram failures; clustered EMC errors are worse."""
    p_loss = p_frame ** (max_retry + 1)
    return float("inf") if p_loss == 0 else (cycle_ms / 1000.0) / p_loss


# ---------- Link health from cumulative master counters ----------
class LinkHealth:
    def __init__(self, lam=0.05, warn=1e-4, alarm=1e-3):
        self.lam, self.warn, self.alarm = lam, warn, alarm
        self.ewma = 0.0
        self.prev = None

    def update(self, total_cycles, total_retries):
        if self.prev is None:
            self.prev = (total_cycles, total_retries)
            return self.state()
        dc = total_cycles - self.prev[0]
        dr = total_retries - self.prev[1]
        self.prev = (total_cycles, total_retries)
        if dc > 0:
            self.ewma = self.lam * (dr / dc) + (1 - self.lam) * self.ewma
        return self.state()

    def state(self):
        if self.ewma >= self.alarm:
            return "ALARM"
        if self.ewma >= self.warn:
            return "WARN"
        return "OK"

    def reset(self):                              # call after cable or contact service
        self.ewma, self.prev = 0.0, None


# ---------- Device validation ----------
def validate(expected, found, level):
    if level == "NO_CHECK":
        return True, "no check"
    if (found["vendor_id"], found["device_id"]) != (expected["vendor_id"], expected["device_id"]):
        return False, "vendor/device ID mismatch"
    if level == "IDENTICAL" and found["serial"] != expected["serial"]:
        return False, "serial number mismatch"
    return True, "ok"


# ---------- Usage ----------
print("Read 16 B ISDU (ms):", round(isdu_time_ms(16, 2, 2.3), 1))
for p in (1e-5, 1e-4, 1e-3):
    days = mean_time_between_comm_losses_s(p, 2, 2.3) / 86400
    print(f"p={p:g}: mean time between comm losses = {days:.3g} days")

proc = EventProcessor(min_repeat_s=5.0)
events = [
    IOLEvent(3, 0xF4, 0x5111, t=1.0),   # error, appears: primary supply under-run
    IOLEvent(3, 0xF4, 0x5111, t=1.2),   # duplicate appear
    IOLEvent(3, 0x54, 0x6350, t=2.0),   # notification, single shot: parameter changed
    IOLEvent(3, 0x54, 0x6350, t=3.0),   # repeat inside suppression window
    IOLEvent(3, 0xB4, 0x5111, t=9.0),   # error, disappears
]
for ev in events:
    out = proc.handle(ev)
    if out:
        action, e = out
        print(f"t={e.t:>4}: {action:<6} port {e.port} 0x{e.code:04X} "
              f"{e.etype}/{e.mode} - {e.text}")
    health = aggregate_health(DeviceStatus.OK, proc.active)
    print(f"        device health: {health.name}")

rng = np.random.default_rng(21)
cycle_ms = 2.3
cycles_per_poll = int(10.0 / (cycle_ms / 1000.0))   # 10 s polling interval
lh = LinkHealth()
lh.update(0, 0)
total_c = total_r = 0
last, transitions = "OK", []
for poll in range(1, 121):
    p = 2e-5 if poll <= 60 else 2e-5 + (poll - 60) * 5e-5   # degradation after poll 60
    total_c += cycles_per_poll
    total_r += int(rng.binomial(cycles_per_poll, p))
    st = lh.update(total_c, total_r)
    if st != last:
        transitions.append((poll, st, round(lh.ewma, 6)))
        last = st
print("Link state transitions (poll, state, EWMA retry ratio):", transitions)

exp = {"vendor_id": 0x0123, "device_id": 0x00ABCD, "serial": "G-1001"}
new = {"vendor_id": 0x0123, "device_id": 0x00ABCD, "serial": "G-2044"}
print("TYPE_COMP:", validate(exp, new, "TYPE_COMP"))
print("IDENTICAL:", validate(exp, new, "IDENTICAL"))
```

**Output**

The script prints the estimated time to read a 16-byte ISDU (about 25.3 ms under the stated assumptions) and the mean time between communication losses for three telegram-failure probabilities, which spans many years at $10^{-4}$ and a few weeks at $10^{-3}$. It then walks through the event sequence: the first under-run event raises an alarm and drives the device health to `FAILURE`, the duplicate and the rate-limited repeat are suppressed, and the final "disappears" event clears the alarm. The link-health monitor reports the polls at which the EWMA retry ratio crosses the warning and alarm thresholds as the simulated degradation grows, and the validation checks show that a replacement unit with a different serial number passes a type-compatible check but fails an identical-device check. Exact transition polls depend on the random seed, and real thresholds must come from baselines measured on the installation.

---

### Common Pitfalls

- **Treating the fieldbus as the whole story.** A tool can be dead while the fieldbus is healthy. Read master port state first.
- **Ignoring validity.** Using process data without checking validity or PQI-type flags turns stale data into false readings.
- **Not trending retry counters.** Without them, cable and contact degradation appears as sudden outages.
- **Relying on LEDs alone.** Conventions differ and carry little history. Use logged diagnostics.
- **Polling everything every cycle.** Acyclic bandwidth is limited, and aggressive polling causes timeouts and delays.
- **Misusing IODDs.** A wrong IODD version causes misread parameters and misleading event texts.
- **Strict validation on tool-changer ports.** An identical-device check blocks legitimate tool swaps. Choose the level per port and use.
- **Trusting Data Storage as a configuration system.** It restores parameters but does not verify function, and it can be blocked by access locks.
- **Alarming on expected disconnections.** Without tool-change context, normal exchanges generate false alarms.
- **Event storms.** Missing rate limiting and persistence handling floods operators and hides real faults.
- **Confusing diagnostics with safety.** Standard status bits must not stand in for safety-rated lock or hold monitoring.
- **Unverified fail-safe behavior.** Assuming that the gripper holds on communication loss without testing it is a safety risk.
- **Skipping post-replacement verification.** A restored parameter set does not prove force, stroke, or sensor behavior.
- **Unmanaged firmware changes.** Firmware updates can change diagnostics and behavior. Track revisions through identification parameters.
- **Open master interfaces.** Exposed web or API services without access control are a cybersecurity weakness.

---

### Standards and References

Confirm current editions and applicability for the industry, devices, and customer.

- IEC 61131-9 (Single-drop digital communication interface for small sensors and actuators, SDCI / IO-Link)
- IO-Link Interface and System Specification and IO-Link Test Specification (IO-Link Community), including the IODD definition and the Data Storage and event mechanisms
- IO-Link Integration specifications for fieldbus coupling, IO-Link Safety System Extensions, and IO-Link profile specifications (for example Smart Sensor and Firmware Update profiles)
- IEC 61158 and IEC 61784 series (industrial communication networks: fieldbus specifications and profiles, covering PROFINET, EtherNet/IP, EtherCAT, and others)
- NAMUR NE107 (self-monitoring and diagnosis of field devices)
- OPC UA for Devices (OPC 10000-100) and the OPC UA companion specification for IO-Link, where supported
- ISO 17359 and ISO 13374 (condition monitoring and diagnostics of machines; data processing and communication)
- ISO 13849-1, IEC 62061, and IEC 61508 (functional safety of machinery control systems and electrical/electronic systems)
- ISO 10218-1 and ISO 10218-2 (safety requirements for industrial robots and robot systems)
- IEC 62443 series (security for industrial automation and control systems)
- Master, device, and tool-changer manufacturer documentation, including IODDs, GSDML/EDS/ESI files, event lists, and cable specifications

---

**Key Points**

- Localize faults by layer: device (status, events, counters), link (port state, retries, supply), network (fieldbus alarms and counters), and controller logic.
- Read **port state first**, then Device Status and events, then process data validity. This order separates cable and master problems from device problems quickly.
- Trend the **retry ratio** and communication-loss counts as leading indicators of cable, dress-pack, and tool-changer contact degradation, and set thresholds from installation baselines.
- Use cyclic process data for small, fast, essential status, ISDU polling at a modest rate for deep diagnostics, and events for rare conditions.
- Normalize all diagnostic sources into one alarm model aligned with NE107, with persistence, rate limiting, and tool-change context.
- Use validation levels and Data Storage deliberately, verify function after every replacement, and keep controlled copies of parameter sets.
- Keep safety-related functions on an independent, rated channel, test fail-safe behavior on communication loss, and secure and audit master and device access.

**Conclusion**

Diagnostics via fieldbus and IO-Link turn end-effectors from opaque switching devices into sources of structured health information: status, events, counters, and link quality that can be localized by layer and acted on consistently. The approach works best when port-level and device-level data are combined, the alarm model is normalized and context-aware, and the diagnostic data feed condition monitoring, spare-parts planning, and work orders. It remains a maintenance and availability tool, because safety-related functions need their own rated channel and verified fail-safe behavior. Since available parameters, event texts, counters, and integration depth vary by device, master, firmware, and fieldbus, designs and thresholds should be validated through commissioning tests, fault injection, and trend baselines on the actual equipment.

**Related Topics**

- Condition monitoring of grippers and tool changers
- Predictive maintenance using sensor data and remaining useful life estimation
- IO-Link Safety and functional safety of gripper holding functions
- IODD parsing and automated device onboarding
- PROFINET, EtherNet/IP, and EtherCAT diagnostics and alarm handling
- OPC UA and MQTT gateways for end-effector data
- Industrial network cybersecurity for OT devices (IEC 62443)
- Tool Center Point verification after tool exchange
- Alarm management and NAMUR NE107 implementation
- CMMS integration for automatic work orders from diagnostic events