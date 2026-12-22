## Device Health and NAMUR NE107 Diagnostics


### Overview

Modern field devices (transmitters, valve positioners, flowmeters, analyzers) continuously monitor their own electronics, sensors, and operating conditions. Early implementations reported this information in manufacturer-specific, often cryptic ways. A maintenance technician or operator then had to interpret dozens of device-specific error codes and decide whether a given alarm meant the measurement was wrong, the device needed service soon, or the process was the cause.

**NAMUR NE107** ("Self-monitoring and diagnosis of field devices") is a recommendation published by NAMUR, the international user association of automation technology in process industries. It standardizes how a device classifies and presents diagnostic information, so that every device, regardless of vendor or protocol, communicates health through the same small set of **status signals**, with a consistent set of **symbols and colours**, and a defined mapping from detailed diagnostic messages to those signals.

NE107 does not define a protocol, a data format, or a physical layer. It is a classification and presentation recommendation. Protocols such as HART, PROFIBUS PA, FOUNDATION Fieldbus, PROFINET, and Ethernet-APL carry the diagnostic data, and each has its own way of encoding NE107 status.

**Key Points**

- NE107 defines four primary status signals: Failure, Function Check, Out of Specification, and Maintenance Required.
- Each status signal has a defined colour and symbol so that humans can recognise it quickly across any host system or handheld.
- Detailed device diagnostics are grouped into the four categories, and the device manufacturer proposes a default mapping that the user can adjust to match the plant's maintenance philosophy.
- The recommendation separates the **device's own view** of its health from the **process or application view** of whether the measured value is usable.
- Diagnostics are the basis for condition-based and predictive maintenance, provided that alarms are rationalised so operators receive only what they can act on.
- NE107 is a recommendation, not a binding standard. Exact conformance and the specific way status is presented varies between vendors and versions of host systems. Verify behaviour against current device documentation.

### Background and Motivation

#### Problems Before Standardization

| Problem | Consequence |
| --- | --- |
| Vendor-specific error codes and text | Operators and technicians needed training for each device family |
| No distinction between "device is broken" and "device is fine but the process is abnormal" | Wrong response, wasted callouts, or ignored real faults |
| Too many alarms, many not actionable | Alarm floods, operators learning to ignore device alarms |
| Diagnostics only visible through engineering tools | Information never reached maintenance personnel who needed it |
| Inconsistent symbols and colours across host systems | Misinterpretation, especially during abnormal situations |

#### Goals of NE107

1. A uniform, vendor-independent classification of device health.
2. A simple set of status signals understandable by operators and maintenance staff without deep device knowledge.
3. Separation of the device status from the process-value status.
4. Traceable mapping from detailed diagnostic events (the "cause") to the status signal (the "effect").
5. Flexibility, so each plant can tailor which diagnostics it cares about and how they are classified.

### The Four NE107 Status Signals

#### Summary Table

| Status signal | Typical symbol | Typical colour | Meaning | Typical response |
| --- | --- | --- | --- | --- |
| **Failure** | Cross in a circle | Red | The output signal is invalid because of a malfunction in the device or its peripherals | Immediate corrective action; treat measurement as unusable |
| **Function Check** | Triangle with wrench or "tool" glyph | Orange (commonly) | The device is temporarily not delivering valid process values because work is being performed on it | Wait, or confirm the work is intended; do not use the value for control without consideration |
| **Out of Specification** | Question mark in a triangle | Yellow | The device is operating outside its specified conditions, or internal checks show deviations caused by the process or environment | Investigate conditions; measurement may be unreliable |
| **Maintenance Required** | Wrench | Blue | The output is still valid, but wear or a limited reserve is approaching, and action will be needed in the near future | Schedule maintenance; no immediate process action |

The status-signal colours and symbols are recommended in NE107. The status **Normal** (no symbol or a neutral/green indicator) represents the absence of any of the four. Exact shades differ between implementations, and some systems use slightly different glyphs, so do not hard-code colour assumptions across vendors.

#### Failure (F)

Failure means that the device's output cannot be trusted. Examples include:

- Sensor element open, shorted, or broken (for example, thermocouple break, RTD short).
- Electronics hardware fault (ADC failure, memory corruption).
- Loss of excitation in a magnetic flowmeter coil.
- Actuator failing to reach its commanded position in a valve positioner.
- Supply voltage out of the range required for operation.

In 4-20 mA devices, Failure typically drives the analog output to a defined fail-safe level (see the NAMUR NE43 section below). In digital protocols, the process value quality is set to Bad, and the diagnostic status bit is raised.

#### Function Check (C)

Function Check indicates that the device is intentionally or temporarily not providing a valid measurement. Examples include:

- Local operation or calibration in progress.
- Simulation mode active (for example, forcing an output or a simulated input for loop checks).
- Output in a fixed mode, such as a manual loop-current test.
- Device in a "write-protect disabled for configuration" state in some implementations.
- Partial-stroke test running on a safety valve positioner.

The output may remain at its last value or be fixed, and the status ensures that no one treats the value as a live measurement.

#### Out of Specification (S)

Out of Specification means that the device detects that it is being used beyond its design limits or that the measurement uncertainty is higher than normal. Examples include:

- Process temperature or pressure outside the sensor's rated range.
- Ambient temperature outside the electronics' specification.
- Flowmeter measuring with partially filled pipe or entrained gas.
- Vibration above the device's allowed level.
- Coriolis meter with high drive gain, indicating two-phase flow.
- pH electrode response slowed or an impedance outside range.

The measurement may still be produced, but its reliability is reduced. Out of Specification often points to a problem outside the device, such as the process or installation, rather than a defect in the device.

#### Maintenance Required (M)

Maintenance Required means that the device still works correctly but needs attention before a failure occurs. Examples include:

- Wear indicators exceeding thresholds, such as valve packing friction or stroke counts.
- Reduced reserve, such as sensor sensitivity degradation or a pH electrode slope drifting.
- Fouling indicators on a sensor or electrode.
- Calibration interval expired or approaching expiry.
- Battery low in a wireless device.
- Supply voltage margin low but still within range.

This is the main status signal used for predictive and condition-based maintenance.

#### Priority Between Signals

When several diagnostic conditions are active at once, the device shows the one with the highest priority. NE107 recommends the following order, from highest to lowest:

1. Failure
2. Function Check
3. Out of Specification
4. Maintenance Required
5. Normal

The priority order is a presentation recommendation. Devices may expose all active conditions in detailed diagnostic lists while the headline status shows only the highest-priority one. Vendor behaviour can differ in edge cases.

### Status Signals Overview Diagram

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 420" width="860" height="420" role="img">
<title>NE107 Status Signals and Priority (svg_diagram)</title>
<rect x="0" y="0" width="860" height="420" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">NE107 Status Signals and Priority (svg_diagram)</text>
<rect x="30" y="55" width="180" height="230" rx="8" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<circle cx="120" cy="105" r="26" fill="#c0392b" />
<line x1="106" y1="91" x2="134" y2="119" stroke="#ffffff" stroke-width="5" />
<line x1="134" y1="91" x2="106" y2="119" stroke="#ffffff" stroke-width="5" />
<text x="120" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Failure</text>
<text x="120" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Output invalid</text>
<text x="120" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Device or sensor fault</text>
<text x="120" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Priority 1 (highest)</text>
<text x="120" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">Red</text>
<rect x="230" y="55" width="180" height="230" rx="8" fill="#fff1e0" stroke="#e67e22" stroke-width="2" />
<polygon points="320,80 346,128 294,128" fill="#e67e22" />
<text x="320" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#ffffff">C</text>
<text x="320" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Function Check</text>
<text x="320" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Work in progress</text>
<text x="320" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Simulation or test mode</text>
<text x="320" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Priority 2</text>
<text x="320" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#e67e22">Orange</text>
<rect x="430" y="55" width="180" height="230" rx="8" fill="#fffbe0" stroke="#d4ac0d" stroke-width="2" />
<polygon points="520,80 546,128 494,128" fill="#d4ac0d" />
<text x="520" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">?</text>
<text x="520" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Out of Specification</text>
<text x="520" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Outside rated conditions</text>
<text x="520" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Uncertain measurement</text>
<text x="520" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Priority 3</text>
<text x="520" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b7950b">Yellow</text>
<rect x="630" y="55" width="200" height="230" rx="8" fill="#e6f0fb" stroke="#2e6db4" stroke-width="2" />
<rect x="716" y="82" width="28" height="48" rx="6" fill="#2e6db4" />
<text x="730" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#ffffff">M</text>
<text x="730" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Maintenance Required</text>
<text x="730" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Output valid, wear or reserve low</text>
<text x="730" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Plan service soon</text>
<text x="730" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Priority 4</text>
<text x="730" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#2e6db4">Blue</text>
<line x1="30" y1="320" x2="830" y2="320" stroke="#333333" stroke-width="2" />
<polygon points="830,314 842,320 830,326" fill="#333333" />
<text x="30" y="345" font-family="Arial, sans-serif" font-size="11" fill="#333333">Highest priority</text>
<text x="830" y="345" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">Lowest priority</text>
<text x="430" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">When no condition is active the device reports Normal. Colours and glyphs are typical, not mandatory.</text>
</svg>

### From Diagnostic Event to Status Signal

#### Cause-to-Effect Mapping

A device may have dozens of internal checks. NE107 asks the manufacturer to group them into the four status signals, but the right classification depends on the application. A "sensor drift" diagnostic could be Out of Specification in a custody-transfer application and only Maintenance Required in a utility service.

| Layer | Content | Audience |
| --- | --- | --- |
| Detailed diagnostics | Specific tests, raw values, bit flags, error codes | Device specialists, engineering tools |
| Grouping to status signals | Each detail mapped to F, C, S, or M | Maintenance planning, asset management |
| Headline device status | The single highest-priority signal | Operators, overview displays |

#### Diagnostic Configuration

Many devices let the user re-map the classification. A typical device description provides for each diagnostic item:

- Enable or disable.
- Assigned status signal (F, C, S, M, or "No effect").
- Optional text or help for the technician (cause and remedy).

Good practice is to:

1. Start from the manufacturer's default mapping.
2. Review each item against the application's criticality and the plant's alarm philosophy.
3. Disable or downgrade diagnostics that are not actionable.
4. Document the final mapping and keep it under change control.
5. Test by simulating or provoking conditions where feasible.

#### Recommended Content of a Diagnostic Message

NE107 encourages messages that tell the user what to do, not just what happened.

| Element | Example |
| --- | --- |
| Status signal | Maintenance Required |
| Short text | Sensor drift above threshold |
| Cause | Reference junction temperature deviating from sensor 2 |
| Recommended action | Compare with check measurement; schedule recalibration within 30 days |
| Timestamp | 2026-11-06 08:15 |

### Process View Versus Device View

A central idea in NE107 is that a device's diagnostic status and the process value's quality are related but not identical.

- **Device status** answers: "Is the device healthy?"
- **Process-value quality** answers: "Can I use this number for control, safety, or reporting?"

For example, a Function Check during a planned calibration marks the device status as C and the value quality as Uncertain or Substitute, but nothing is wrong with the device. A Maintenance Required status leaves the value quality Good, because the measurement is still trustworthy.

Consequences for system design:

- Control logic should use value quality, not only the device status, to decide on fallback behaviour.
- Asset management systems should use device status to generate work orders.
- Operators should see a compact device status indicator beside the process value on the faceplate, so they can tell a bad measurement from a bad process.

### How NE107 Is Carried by Industrial Protocols

NE107 is protocol-independent. Each protocol has its own diagnostic and quality mechanisms, and device vendors map these to the four status signals.

| Protocol | Principal mechanism for health information | Notes on NE107 alignment |
| --- | --- | --- |
| **HART** | Device Status byte, Extended Device Status, Additional Device Status (Command 48), and device-specific status | HART defines "Device Variable Status" and common-practice status bits. Newer revisions and device descriptions (EDD/DD) map to NE107 categories. Mapping depends on the device description |
| **WirelessHART / ISA100.11a** | Same HART status concepts, plus network health | Diagnostics also relate to battery and link quality, which map naturally to Maintenance Required |
| **PROFIBUS PA** | PA Profile status byte on process values and a DIAGNOSIS structure with defined bits | The PA Profile 3.x defines a Condensed Status and Diagnosis concept aligned with NE107 |
| **PROFINET** | Channel diagnosis and maintenance alarms, with defined "Maintenance Required" and "Maintenance Demanded" levels | The PROFINET maintenance model is closely related to NE107 |
| **FOUNDATION Fieldbus H1** | Block status and quality (Good, Uncertain, Bad, with substatus), block alarms, and transducer-block diagnostics | FF specifies "Field Diagnostics" (FF-912), which implements NE107 priorities and categories |
| **Ethernet-APL** (with PROFINET, EtherNet/IP, HART-IP, OPC UA) | Depends on the application-layer protocol used | NE107 mapping follows the chosen application protocol |
| **OPC UA** | Device Integration and the "DeviceHealth" concept of the OPC UA Devices information model | The DeviceHealth enumeration includes values aligned with NE107 states (Normal, Failure, Check Function, Off Spec, Maintenance Required) |
| **NAMUR NE43 (4-20 mA)** | Failure signalling by output current outside the valid range | Carries only the Failure case; no richer NE107 detail |

Treat the table as a guide. Exact field names, bit positions, and supported features differ between profile versions and vendor implementations. Check the relevant profile specification and the device's own documentation.

#### Analog Signalling With NAMUR NE43

NAMUR NE43 defines how 4-20 mA transmitters signal measurement and failure:

| Output current | Meaning |
| --- | --- |
| < 3.6 mA (typically 3.5 mA or lower) | Failure, low (downscale) |
| 3.6 to 3.8 mA | Underrange, measuring but below the 0 % point |
| 3.8 to 20.5 mA | Valid measurement range |
| 20.5 to 21.0 mA | Overrange |
| > 21.0 mA (typically 21 to 23 mA) | Failure, high (upscale) |

The failure direction (high or low) is selected to match the process safety philosophy. For a fail-safe temperature trip, for example, upscale burnout can drive the logic to the safe state.

A simple linear scaling for a 4-20 mA signal covering range $[X_{min},X_{max}]$ is:

$$X=X_{min}+\frac{I-4}{16}\,(X_{max}-X_{min})$$

Because analog signalling cannot carry detail beyond the failure case, additional status information requires a digital channel such as HART superimposed on the loop.

### Diagnostic Data Flow Architecture

```mermaid
flowchart LR
    A["Field device self-monitoring"] --> B["Detailed diagnostics inside device"]
    B --> C["Mapping to NE107 status F / C / S / M"]
    C --> D["Digital protocol: HART, PA, FF, PROFINET, APL"]
    D --> E["Control system I/O and DCS faceplate"]
    D --> F["Asset management system"]
    F --> G["Maintenance work order system"]
    E --> H["Operator display and alarm system"]
    F --> I["Condition trending and reports"]
```

Two parallel consumers use the same data:

- The **control system** consumes status to show operators whether the value is usable.
- The **asset management system** consumes the detailed diagnostics for analysis, history, and planning.

For hazardous-area devices, the digital link into the asset management system runs through the same I/O or gateway infrastructure as the process signals, such as HART-capable intrinsically safe I/O or a fieldbus coupler. Provide HART or fieldbus pass-through on the I/O if asset management access is required.

### Display and Alarm Management

#### Operator Presentation

Recommended practices for displaying NE107 status:

- Show a small status symbol next to each device-related process value.
- Use the standard symbols and colours consistently across all displays and handhelds.
- Make the highest-priority status prominent, and make detail available by drill-down.
- Do not rely on colour alone, since a significant fraction of people have colour-vision deficiency. The shape of the symbol carries the meaning as well.
- Distinguish device alarms from process alarms in the alarm list, so operators can see which require a maintenance response and which require a process response.

#### Alarm Rationalisation

Device diagnostics must not flood the operator with unactionable alarms. A standard approach, aligned with alarm-management guidance such as ISA-18.2 and IEC 62682, is:

| Status signal | Typical route |
| --- | --- |
| Failure | Operator alarm (high priority if it affects control or safety), plus maintenance notification |
| Function Check | Informational indication, possibly an operator event, with an alert if unexpected |
| Out of Specification | Operator advisory or maintenance alert, depending on process impact |
| Maintenance Required | Maintenance notification only, not an operator alarm |

This routing is a common practice and is not mandated by NE107. Each plant should define its own, and document it in the alarm philosophy.

### Practical Example: Mapping a Pressure Transmitter

**Example**

A HART pressure transmitter on a distillation column has the following internal diagnostics. The table shows a sensible default mapping for a control application.

| Internal diagnostic | Condition | NE107 status | Reasoning |
| --- | --- | --- | --- |
| Sensor module communication lost | Active | Failure | Output is not trustworthy |
| Electronics ADC out of range | Active | Failure | Output invalid |
| Loop current saturated | Active | Out of Specification | Output at limit; value may be clipped |
| Loop current fixed (multidrop or test) | Active | Function Check | Output is not the measurement |
| Process pressure above upper range limit | Active | Out of Specification | Beyond specified sensor range |
| Ambient electronics temperature above limit | Active | Out of Specification | Outside specified conditions |
| Sensor trim date older than interval | Active | Maintenance Required | Calibration due |
| Impulse line plugging indicator high | Active | Maintenance Required | Process connection partly blocked, value still valid |
| Configuration changed flag | Active | Normal or Function Check | Informational, depends on site policy |

Suppose three of these are active simultaneously: calibration due (M), electronics temperature high (S), and loop current fixed during a loop test (C). The headline status is **Function Check**, because it has the highest priority among the active conditions. The detail list still shows all three, so the technician sees that S and M conditions also exist once the loop test ends.

### Reading Device Status in Software

#### HART Device Status Example

The HART response code and device status bytes follow every reply. The device status byte uses individual bits, defined in the HART Common Practice specification. A minimal decoder in Python illustrates how the bits are interpreted. The mapping to NE107 below is a simplified illustration. Real devices provide detailed status in Command 48 and in device-specific commands, and the correct NE107 mapping comes from the device description file or documentation.

```python
# Simplified HART device status byte decoder with illustrative NE107 mapping
DEVICE_STATUS_BITS = {
    7: ("Device malfunction",            "F"),
    6: ("Configuration changed",         "C"),
    5: ("Cold start",                    "C"),
    4: ("More status available",         None),   # See Command 48
    3: ("Loop current fixed",            "C"),
    2: ("Loop current saturated",        "S"),
    1: ("Non-primary variable out of limits", "S"),
    0: ("Primary variable out of limits", "S"),
}

PRIORITY = ["F", "C", "S", "M"]

def decode(status_byte: int):
    active = []
    for bit, (text, ne107) in DEVICE_STATUS_BITS.items():
        if status_byte & (1 << bit):
            active.append((bit, text, ne107))
    mapped = [a[2] for a in active if a[2]]
    headline = next((p for p in PRIORITY if p in mapped), "Normal")
    return headline, active

for sb in (0x00, 0x08, 0x84, 0x41):
    headline, active = decode(sb)
    print(f"Status byte 0x{sb:02X} -> headline: {headline}")
    for bit, text, ne107 in active:
        print(f"    bit {bit}: {text}  [{ne107 or 'n/a'}]")
```

**Output**



```
Status byte 0x00 -> headline: Normal
Status byte 0x08 -> headline: Function Check
    bit 3: Loop current fixed  [C]
Status byte 0x84 -> headline: Failure
    bit 7: Device malfunction  [F]
    bit 2: Loop current saturated  [S]
Status byte 0x41 -> headline: Function Check
    bit 6: Configuration changed  [C]
    bit 0: Primary variable out of limits  [S]
```

The bit assignments follow the commonly published HART device-status layout. Confirm them against the HART specification revision and the device's documentation before use, because the mapping to NE107 shown here is illustrative only.

### Using Diagnostics for Maintenance Strategy

#### Maintenance Models

| Strategy | Trigger | Role of NE107 |
| --- | --- | --- |
| Reactive | Run to failure | Failure status reports after the fact |
| Preventive | Fixed calendar interval | Function Check and Maintenance Required help confirm and document work |
| Condition-based | Measured device condition | Maintenance Required and Out of Specification signals trigger work orders |
| Predictive | Trend analysis forecasting failure | Detailed diagnostics (not just the headline) feed trending and models |

#### Workflow With an Asset Management System

```mermaid
flowchart TD
    A["Device raises NE107 status"] --> B{"Which status?"}
    B -- "Failure" --> C["Immediate alarm and notification"]
    B -- "Out of Specification" --> D["Check process and installation conditions"]
    B -- "Maintenance Required" --> E["Create planned work order"]
    B -- "Function Check" --> F["Verify against work permit or test activity"]
    C --> G["Technician diagnoses with detailed diagnostics"]
    D --> G
    E --> G
    F --> H{"Work expected?"}
    H -- "Yes" --> I["No action, wait for completion"]
    H -- "No" --> G
    G --> J["Repair, recalibrate, or adjust process"]
    J --> K["Record outcome and update history"]
```

#### Key Indicators

Useful metrics derived from NE107 data include:

- Number of active devices by status signal (a plant health summary).
- Mean time between Failure events per device type.
- Ratio of actionable to non-actionable device alerts, as a measure of alarm quality.
- Time from Maintenance Required to completed work order.

If $N_F$, $N_C$, $N_S$, and $N_M$ are the counts of devices in each state and $N$ is the total, a simple health index is the fraction of devices with no active condition:

$$H=\frac{N-(N_F+N_C+N_S+N_M)}{N}\times 100\%$$

Because a device displays only one headline status, the four counts do not overlap and the formula is well defined. Weighted variants that penalise Failure more heavily than Maintenance Required are also used, and the weights are a local choice.

### Integration With Functional Safety

Diagnostics in safety instrumented systems are related to, but distinct from, NE107:

- **Diagnostic coverage (DC)** and **safe failure fraction (SFF)** under IEC 61508 and IEC 61511 describe how well a device detects its own dangerous failures. They are quantitative reliability metrics found in the safety manual.
- NE107 describes how the device communicates its health to humans and systems. A device may report Failure to the host and also drive its output to a defined safe state.
- A device's NE107 diagnostics do not replace proof testing. Online diagnostics can reduce the effort or extend intervals only if the device's safety manual and the plant's safety lifecycle documentation allow it.
- Maintenance overrides and Function Check states in safety loops must be managed through bypass procedures, because a device in Function Check may not execute its safety function.

### Cybersecurity and Data Integrity Considerations

Diagnostic data flows through gateways and asset management servers, which expand the attack surface of the control network.

- Restrict write access to diagnostic mapping and configuration, since changing the mapping can hide real faults.
- Use authenticated, encrypted channels where the protocol supports them, such as OPC UA security and HART-IP security options, and apply IEC 62443 zone and conduit principles.
- Log changes to diagnostic configuration and review them as part of change management.
- Treat the simulation or Function Check mode as a controlled state, because setting it deliberately on an in-service device could mask a real condition.

### Implementation Checklist

1. Identify device families and confirm which support NE107-conformant diagnostics.
2. Obtain current device descriptions (EDD, DTM, GSD, or equivalent) and confirm the status mapping.
3. Decide the plant's mapping policy, covering which diagnostics map to which status and which are disabled.
4. Define the alarm routing for each status signal in the alarm philosophy.
5. Configure I/O and gateways so that diagnostic data (for example, HART pass-through) reaches the asset management system.
6. Standardise symbols and colours on operator and maintenance displays.
7. Test the end-to-end chain by provoking or simulating conditions in each category.
8. Train operators and technicians on the four signals and on the difference between device status and value quality.
9. Review performance periodically, including alarm counts, false alerts, and missed events.

### Common Pitfalls

- Treating every device diagnostic as an operator alarm, which creates alarm floods.
- Assuming all vendors map the same internal condition to the same NE107 category without checking.
- Using headline status alone for control decisions instead of the process-value quality.
- Leaving default diagnostic mappings unreviewed, so that the plant inherits a vendor's priorities rather than its own.
- Not providing digital access (HART pass-through, fieldbus connectivity) to devices in hazardous areas, which leaves rich diagnostics unreachable.
- Ignoring Out of Specification messages, which often reveal process or installation problems instead of device faults.
- Forgetting that a Function Check status left active after a test can silently invalidate a measurement.

**Conclusion**

NAMUR NE107 gives the process industry a common language for device health. Its four status signals (Failure, Function Check, Out of Specification, Maintenance Required) with standard colours and symbols, its separation of device status from process-value quality, and its mapping from detailed diagnostics to simple categories make device self-monitoring usable by operators and maintenance teams rather than only by specialists. The value of the recommendation depends on implementation: devices must provide meaningful diagnostics, protocols and I/O must carry them to the host, mapping and alarm routing must be tailored to the plant's philosophy, and displays must present them consistently. Protocol-specific encodings, symbol shades, and vendor mappings vary, so confirm them against current device and system documentation.

**Related Topics**

- NAMUR NE43 analog failure signalling and NE91/NE129 related recommendations
- HART commands for device status (Command 48) and HART-IP
- PROFIBUS PA Profile condensed status and diagnosis
- FOUNDATION Fieldbus Field Diagnostics (FF-912)
- PROFINET diagnosis and maintenance alarm model
- OPC UA Devices information model and DeviceHealth
- Alarm management under ISA-18.2 and IEC 62682
- Asset management systems and FDI/EDDL/FDT device integration
- Condition-based and predictive maintenance in process plants
- Diagnostic coverage and safe failure fraction in IEC 61508 and IEC 61511
- Smart valve positioner diagnostics and partial-stroke testing
- Cybersecurity for device management under IEC 62443