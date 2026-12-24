## Integrated HMI and SCADA Project


### Purpose and Scope

This capstone project integrates operator interfaces and supervisory control for a multi-PLC plant. It combines machine-level Human-Machine Interface (HMI) panels with a plant-level Supervisory Control and Data Acquisition (SCADA) system, a process historian, alarm management, reporting, and secure remote access. The design chain covered here is:

- Requirements and architecture
- Communication design
- Tag modeling and the PLC-to-SCADA interface contract
- PLC-side interface logic
- HMI and alarm design
- Historian and reporting
- Recipes
- Time synchronization
- Cybersecurity
- Availability
- Testing and acceptance

The reference plant is a beverage filling and packaging facility with three PLC-controlled areas (Mixing, Filling, Packaging) plus shared utilities. Each area has local HMI panels, and the plant has a redundant SCADA server pair and a historian.

**Key Points**

- The PLC owns control and interlocking. HMI and SCADA request actions and display state, and they never replace PLC interlocks.
- A formal interface contract (typed structures, naming rules, command handshakes) is the central design artifact, because it lets the PLC, HMI, SCADA, and historian be built in parallel and stay consistent.
- Local HMIs must remain fully usable when the SCADA server or plant network is down.
- Alarm management, HMI style, and cybersecurity are engineered against recognized standards (ISA-18.2 / IEC 62682, ISA-101, IEC 62443), not left to individual screen designers.
- The project is not finished at "screens work". It is finished when failure behavior (comms loss, failover, restart, flooding, restore) has been tested and documented.

### Roles of HMI, SCADA, and Related Systems

| System | Primary Role | Typical Location | Must Work When Upstream Is Down? |
| --- | --- | --- | --- |
| Local HMI panel | Operate and diagnose one machine or area | At the machine | Yes (it talks directly to its PLC) |
| SCADA client | Plant-wide operation and supervision | Control room | Needs the SCADA server |
| SCADA server | Tag database, alarm engine, drivers, security, client services | Server room | Should be redundant |
| Historian | Time-series storage, compression, retrieval | Operations network | PLC or edge buffers data (store-and-forward) |
| Alarm and event database | Alarm journal, audit trail, KPI source | Operations network | Local buffering |
| Reporting and OEE | Shift, batch, downtime, and quality reports | Operations network | Not required for control |
| MES / ERP | Orders, genealogy, scheduling | Enterprise network | Yes (plant runs without it) |
| Engineering workstation | PLC, HMI, and SCADA configuration | Engineering network | Not applicable |

Relevant standards and models:

| Standard / Model | Use in This Project |
| --- | --- |
| ISA-101 | HMI design philosophy, screen hierarchy, display conventions |
| ISA-18.2 / IEC 62682 | Alarm management lifecycle and performance metrics |
| ISA-95 | Functional levels and integration between plant and enterprise systems |
| ISA-88 | Batch and recipe models, if batch processing is used |
| ISA-5.1 | Instrument identification and tag naming |
| IEC 61131-3 | PLC programming languages and data types |
| IEC 62443 | Industrial cybersecurity (zones, conduits, security levels) |
| EEMUA 191 | Alarm system performance guidance |
| ISO 11064 | Control room ergonomics |
| OPC UA (IEC 62541) | Vendor-neutral industrial data exchange |

Verify current editions and local regulatory requirements (for example electronic records requirements such as 21 CFR Part 11 in regulated industries).

### Reference Project Definition

| Area | PLC | Equipment | Local HMI |
| --- | --- | --- | --- |
| Mixing | PLC 1 | Tanks, pumps, agitators, dosing valves, level and flow transmitters | 1 panel at the skid |
| Filling | PLC 2 | Rotary filler, capper, conveyors, servo drives | 2 panels (filler, capper) |
| Packaging | PLC 3 | Labeler, case packer, palletizer interface | 2 panels |
| Utilities | PLC 1 (shared) | Compressed air, chilled water, CIP skid status | none (SCADA only) |

**Project Scope Summary**

- About 4,500 tags exposed to SCADA (analog, digital, status words, alarm bits, parameters).
- About 600 configured alarms, rationalized and prioritized.
- 4 operator clients in the control room, 1 web client for supervisors, 1 engineering workstation.
- Historian logging about 3,000 tags with 2-year online retention.
- Shift and OEE reporting, recipe management for 25 products, user-based access control.

### Requirements Specification

| ID | Requirement | Target (illustrative) |
| --- | --- | --- |
| R1 | Screen call-up time for any process screen | ≤ 2 s |
| R2 | Process value update latency, PLC to client | ≤ 1 s typical |
| R3 | Command-to-feedback latency | ≤ 1 s typical, 3 s maximum |
| R4 | SCADA server failover time | ≤ 30 s, no loss of alarm state or history |
| R5 | Network single-fault tolerance | Control and supervisory networks survive one cable or switch fault |
| R6 | Local HMI independence | Full local operation with SCADA and plant network down |
| R7 | Alarm performance | Meets the KPI targets in the Alarm Management section |
| R8 | Data retention | Raw history 90 days, aggregated 2 years, alarm journal 2 years |
| R9 | Access control | Role-based, individually authenticated, all changes audited |
| R10 | Time accuracy | Alarm and event timestamps within 1 ms of each other inside a PLC and within 50 ms plant-wide |
| R11 | Cybersecurity | Zone and conduit design aligned with IEC 62443; no direct enterprise-to-PLC path |
| R12 | Recovery | Full system restore from backup in ≤ 4 h |

These values are examples. A project derives its own from operations, safety, and regulatory needs.

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 500" width="800" height="500" role="img" aria-label="Integrated HMI and SCADA architecture (svg_diagram)">
<title>Integrated HMI and SCADA Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="500" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Integrated HMI and SCADA Architecture (svg_diagram)</text>
<rect x="10" y="34" width="780" height="58" fill="#f3e5f5" stroke="#8e24aa" />
<text x="18" y="58" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Level 4-5</text>
<text x="18" y="72" font-family="Arial, sans-serif" font-size="10" fill="#111111">Enterprise</text>
<rect x="10" y="98" width="780" height="58" fill="#ffebee" stroke="#c62828" />
<text x="18" y="122" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Level 3.5</text>
<text x="18" y="136" font-family="Arial, sans-serif" font-size="10" fill="#111111">DMZ</text>
<rect x="10" y="162" width="780" height="58" fill="#e3f2fd" stroke="#1565c0" />
<text x="18" y="186" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Level 3</text>
<text x="18" y="200" font-family="Arial, sans-serif" font-size="10" fill="#111111">Operations</text>
<rect x="10" y="226" width="780" height="82" fill="#e8f5e9" stroke="#2e7d32" />
<text x="18" y="256" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Level 2</text>
<text x="18" y="270" font-family="Arial, sans-serif" font-size="10" fill="#111111">Supervisory</text>
<text x="18" y="283" font-family="Arial, sans-serif" font-size="10" fill="#111111">(SCADA, HMI)</text>
<rect x="10" y="314" width="780" height="82" fill="#fff8e1" stroke="#f9a825" />
<text x="18" y="344" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Level 1</text>
<text x="18" y="358" font-family="Arial, sans-serif" font-size="10" fill="#111111">Control</text>
<text x="18" y="371" font-family="Arial, sans-serif" font-size="10" fill="#111111">(PLCs, local HMI)</text>
<rect x="10" y="402" width="780" height="58" fill="#eceff1" stroke="#455a64" />
<text x="18" y="426" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Level 0</text>
<text x="18" y="440" font-family="Arial, sans-serif" font-size="10" fill="#111111">Field devices</text>
<line x1="350" y1="82" x2="350" y2="108" stroke="#37474f" stroke-width="2" />
<line x1="270" y1="146" x2="270" y2="172" stroke="#37474f" stroke-width="2" />
<line x1="270" y1="210" x2="270" y2="236" stroke="#37474f" stroke-width="2" />
<line x1="430" y1="210" x2="430" y2="236" stroke="#37474f" stroke-width="2" />
<line x1="590" y1="210" x2="590" y2="236" stroke="#37474f" stroke-width="2" />
<line x1="267" y1="276" x2="267" y2="292" stroke="#2e7d32" stroke-width="2" />
<line x1="412" y1="276" x2="412" y2="292" stroke="#2e7d32" stroke-width="2" />
<line x1="557" y1="276" x2="557" y2="292" stroke="#2e7d32" stroke-width="2" />
<line x1="702" y1="276" x2="702" y2="292" stroke="#2e7d32" stroke-width="2" />
<line x1="200" y1="292" x2="770" y2="292" stroke="#2e7d32" stroke-width="4" />
<line x1="255" y1="292" x2="255" y2="324" stroke="#2e7d32" stroke-width="2" />
<line x1="380" y1="292" x2="380" y2="324" stroke="#2e7d32" stroke-width="2" />
<line x1="505" y1="292" x2="505" y2="324" stroke="#2e7d32" stroke-width="2" />
<line x1="677" y1="292" x2="677" y2="324" stroke="#2e7d32" stroke-width="2" />
<line x1="255" y1="364" x2="255" y2="412" stroke="#37474f" stroke-width="2" />
<line x1="380" y1="364" x2="380" y2="412" stroke="#37474f" stroke-width="2" />
<line x1="555" y1="364" x2="555" y2="412" stroke="#37474f" stroke-width="2" />
<rect x="300" y="44" width="220" height="38" fill="#ffffff" stroke="#8e24aa" stroke-width="1.5" />
<text x="410" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ERP / MES / BI</text>
<rect x="200" y="108" width="200" height="38" fill="#ffffff" stroke="#c62828" stroke-width="1.5" />
<text x="300" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OPC UA gateway</text>
<text x="300" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MQTT broker</text>
<rect x="420" y="108" width="220" height="38" fill="#ffffff" stroke="#c62828" stroke-width="1.5" />
<text x="530" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote access broker</text>
<text x="530" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(VPN, jump host)</text>
<rect x="341" y="91" width="18" height="10" fill="#e53935" />
<text x="350" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="8" font-weight="bold" fill="#ffffff">FW</text>
<rect x="261" y="155" width="18" height="10" fill="#e53935" />
<text x="270" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="8" font-weight="bold" fill="#ffffff">FW</text>
<rect x="200" y="172" width="140" height="38" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="270" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Process historian</text>
<rect x="360" y="172" width="140" height="38" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="430" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Reporting and OEE</text>
<rect x="520" y="172" width="140" height="38" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="590" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Alarm and event DB</text>
<rect x="200" y="236" width="135" height="40" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="267" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SCADA server A</text>
<text x="267" y="267" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">(primary)</text>
<rect x="345" y="236" width="135" height="40" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="412" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SCADA server B</text>
<text x="412" y="267" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">(hot standby)</text>
<rect x="490" y="236" width="135" height="40" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="557" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Operator clients</text>
<text x="557" y="267" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">(thick, web)</text>
<rect x="635" y="236" width="135" height="40" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="702" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Engineering</text>
<text x="702" y="267" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">workstation</text>
<rect x="200" y="324" width="110" height="40" fill="#ffffff" stroke="#f9a825" stroke-width="1.5" />
<text x="255" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC 1</text>
<text x="255" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Mixing, utilities</text>
<rect x="325" y="324" width="110" height="40" fill="#ffffff" stroke="#f9a825" stroke-width="1.5" />
<text x="380" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC 2</text>
<text x="380" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Filling</text>
<rect x="450" y="324" width="110" height="40" fill="#ffffff" stroke="#f9a825" stroke-width="1.5" />
<text x="505" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC 3</text>
<text x="505" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Packaging</text>
<rect x="585" y="324" width="185" height="40" fill="#ffffff" stroke="#f9a825" stroke-width="1.5" />
<text x="677" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Local HMI panels</text>
<text x="677" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">(one or more per machine)</text>
<rect x="200" y="412" width="160" height="36" fill="#ffffff" stroke="#455a64" stroke-width="1.5" />
<text x="280" y="434" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensors, transmitters</text>
<rect x="375" y="412" width="160" height="36" fill="#ffffff" stroke="#455a64" stroke-width="1.5" />
<text x="455" y="434" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Drives, motors, valves</text>
<rect x="550" y="412" width="160" height="36" fill="#ffffff" stroke="#455a64" stroke-width="1.5" />
<text x="630" y="434" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety and utility I/O</text>
<text x="400" y="482" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Red FW = firewall / conduit boundary (IEC 62443). Heavy green line = redundant supervisory network. Levels follow the Purdue model.</text>
</svg>

#### Layer Responsibilities

| Layer | Responsibility | Rule |
| --- | --- | --- |
| Field and PLC | Control, interlocks, alarm detection, sequence, timestamping | Runs safely with all upper layers absent |
| Local HMI | Machine operation and diagnostics | Talks directly to its PLC; no dependency on SCADA |
| SCADA server | Aggregation, plant-wide alarms, logging, security, client services | Redundant; never in the control loop |
| Historian | Long-term storage and retrieval | Receives data through store-and-forward |
| DMZ | Brokered exchange between plant and enterprise | No direct enterprise-to-PLC connection |
| Enterprise | Orders, KPIs, analytics | Consumes data; sends orders and recipes through approved conduits |

### Communication Design

#### Protocol Options

| Protocol | Typical Port | Strengths | Typical Use |
| --- | --- | --- | --- |
| OPC UA | TCP 4840 (default, configurable) | Vendor-neutral, typed address space, built-in security, subscriptions, alarms and history services | PLC to SCADA, SCADA to gateway |
| EtherNet/IP (CIP) | TCP 44818, UDP 2222 | Native Rockwell tag access, implicit I/O | Rockwell PLC to SCADA or HMI |
| S7 communication | TCP 102 | Native Siemens access | Siemens PLC to HMI or SCADA |
| Modbus TCP | TCP 502 | Simple, widely supported | Third-party devices, meters |
| MQTT with Sparkplug B | TCP 1883, or 8883 with TLS | Report by exception, defined topic and payload structure, birth and death certificates | Edge to broker, plant to enterprise |

Available protocols and licensing depend on the controller and software. Verify against the vendor documentation.

#### OPC UA Essentials

OPC UA is a platform-independent, client-server and publish-subscribe industrial communication standard. A server exposes an address space of nodes (variables, objects, methods). A client creates subscriptions with monitored items, so the server reports only changes.

| Concept | Meaning | Project Guidance |
| --- | --- | --- |
| Endpoint | `opc.tcp://host:port/path` plus security policy and mode | Prefer the Sign and Encrypt mode with a current security policy (for example Basic256Sha256 or newer) |
| Sampling interval | How often the server samples a monitored item | 250 to 500 ms for process values, 100 ms for fast status |
| Publishing interval | How often the server sends notifications | Same as or slightly above the sampling interval |
| Queue size | Buffered samples between publishes | Greater than 1 for values that must not be skipped |
| Deadband | Minimum change before a notification (absolute or percent) | Use on analogs to suppress noise traffic |
| Certificates | Mutual trust between client and server | Managed trust list, no blanket auto-accept in production |
| Alarms and Conditions | Standard alarm model | Use only where both ends support it; otherwise use PLC alarm bits |
| Historical Access | Standard history read | Useful for gap-fill after outages |

#### Sparkplug B Topic Namespace

Sparkplug B defines MQTT topics of the form `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`. Message types include `NBIRTH`, `NDEATH`, `DBIRTH`, `DDEATH`, `NDATA`, `DDATA`, `NCMD`, `DCMD`, and `STATE`. Birth messages publish the full tag set and metadata, and death messages mark the edge node or device as offline, so subscribers know data quality without polling.

#### Communication Load Estimate

For polling, the data-only payload rate is:

$$R = \frac{N \cdot B}{T_{poll}}$$

where $N$ is the number of tags, $B$ is the average bytes per tag, and $T_{poll}$ is the poll interval in seconds.

**Example**

$N = 5000$ tags, $B = 8$ bytes, $T_{poll} = 1$ s.

1. $R = 5000 \times 8 / 1 = 40{,}000$ B/s.
2. In bits: $40{,}000 \times 8 = 320$ kbit/s of payload.
3. On a 100 Mbit/s link this is about 0.3 percent before protocol overhead.

**Output**

Bandwidth is rarely the limit. The practical limits are the number of requests the PLC communication processor handles per second and how well tags are grouped into block reads. [Inference] Real overhead can multiply the payload several times depending on protocol and tag layout, so contiguous data blocks and subscriptions are preferred over many single-tag requests.

#### End-to-End Latency Budget

$$t_{update} \approx t_{scan} + t_{poll} + t_{net} + t_{render}$$

**Example**

$t_{scan} = 20$ ms, $t_{poll} = 500$ ms, $t_{net} = 10$ ms, $t_{render} = 100$ ms gives a worst-case displayed value age of about 630 ms, which satisfies requirement R2 (≤ 1 s).

### Tag Model and Naming

#### Naming Convention

Use a hierarchical, human-readable, machine-parsable scheme consistent across PLC, HMI, SCADA, and historian:

`<Site>/<Area>/<Equipment>/<Signal>`

| Example | Meaning |
| --- | --- |
| `Plant1/Mixing/P101/Run` | Mixing area, pump P-101, run status |
| `Plant1/Mixing/FIT101/PV` | Flow transmitter FIT-101, process value |
| `Plant1/Filling/Filler1/Speed_SP` | Filler 1 speed setpoint |
| `Plant1/Utilities/Air/Pressure_PV` | Compressed air header pressure |

Rules: use ISA-5.1 instrument identifiers for instruments, avoid spaces and special characters, keep units in metadata rather than the name, and suffix by role (`_PV`, `_SP`, `_Cmd`, `_Sts`, `_Alm`).

#### Interface Contract Principle

Each equipment type has one typed structure (a User Defined Type in the PLC and a matching template in HMI and SCADA). A change to the type propagates to every instance. Each structure is divided by direction:

| Group | Direction | Content |
| --- | --- | --- |
| Cmd | SCADA/HMI to PLC | Operator requests (start, stop, reset, mode request) |
| Par | SCADA/HMI to PLC | Parameters and setpoints with validated ranges |
| Sts | PLC to SCADA/HMI | State, mode, feedback, permissives, interlock word |
| Alm | PLC to SCADA/HMI | Alarm bits with PLC timestamps |
| Cfg | Engineering only | Limits, scaling, text references |

**Example Interface Table (Motor Type)**

| Member | Type | Group | Description |
| --- | --- | --- | --- |
| `bCmdStart` | BOOL | Cmd | Start request, consumed by the PLC |
| `bCmdStop` | BOOL | Cmd | Stop request, consumed by the PLC |
| `bCmdReset` | BOOL | Cmd | Fault reset request |
| `bRunning` | BOOL | Sts | Run feedback |
| `bPermit` | BOOL | Sts | Start permissives satisfied |
| `bRemoteOk` | BOOL | Sts | Remote authority and live SCADA link |
| `wInterlockWord` | WORD | Sts | Bit-coded reasons a start is blocked |
| `bFault` | BOOL | Alm | Latched fault |
| `lrRunHours` | LREAL | Sts | Accumulated run time |

#### Data Quality

Every value the SCADA shows carries a quality (good, uncertain, bad) from the driver. The PLC adds its own quality (for example `bBadQuality` from analog range checks). The HMI must make bad or stale values visibly different, using hatching, a quality symbol, or a dedicated color, so operators never trust a frozen number.

### PLC-Side Interface Implementation

The code below is a vendor-neutral Structured Text template. Comment syntax, timer behavior, and data layout vary by platform, so adapt it to the target controller.

#### Analog Conditioning

Scaling from a raw count to engineering units:

$$EU = EU_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}}\left(EU_{max} - EU_{min}\right)$$

**Example**

A 4 to 20 mA pressure transmitter spans 0 to 10 bar and maps to raw counts 0 to 27648 (a common nominal range for 4 to 20 mA inputs on some platforms). At raw = 13824:

$$EU = 0 + \frac{13824}{27648}(10) = 5.0 \text{ bar}$$

A current below about 3.6 mA or above about 21 mA is treated as a wire break or device failure (NAMUR NE 43 convention), which corresponds to raw counts of about -691 and 29376 on this scale.

```iecst
FUNCTION_BLOCK FB_AnalogCond
VAR_INPUT
    iRaw        : INT;
    iRawMin     : INT  := 0;        // raw value at 4 mA
    iRawMax     : INT  := 27648;    // raw value at 20 mA
    iFaultLo    : INT  := -691;     // about 3.6 mA
    iFaultHi    : INT  := 29376;    // about 21 mA
    rEuMin      : REAL := 0.0;
    rEuMax      : REAL := 10.0;
END_VAR
VAR_OUTPUT
    rValue      : REAL;
    bBadQuality : BOOL;
END_VAR
VAR
    rLastGood   : REAL;
END_VAR

bBadQuality := (iRaw < iFaultLo) OR (iRaw > iFaultHi);

IF NOT bBadQuality THEN
    rValue := rEuMin + (INT_TO_REAL(iRaw - iRawMin) / INT_TO_REAL(iRawMax - iRawMin))
                       * (rEuMax - rEuMin);
    rLastGood := rValue;
ELSE
    rValue := rLastGood;   // hold last good value; the HMI shows the bad-quality flag
END_IF
```

#### Analog Alarms With Hysteresis and On-Delay

Alarm detection belongs in the PLC, so alarms keep working and are timestamped at the source even when SCADA is offline. Hysteresis (deadband) and an on-delay suppress chatter.

```iecst
FUNCTION_BLOCK FB_AnalogAlarm
VAR_INPUT
    rPV         : REAL;
    bBadQuality : BOOL;
    bEnable     : BOOL := TRUE;     // out-of-service control, set by an authorized request
    rHH, rH, rL, rLL : REAL;
    rDeadband   : REAL;
    tDelay      : TIME := T#3S;
END_VAR
VAR_OUTPUT
    bHH, bH, bL, bLL : BOOL;
END_VAR
VAR
    tonHH, tonH, tonL, tonLL : TON;
END_VAR

tonHH(IN := bEnable AND NOT bBadQuality AND ((rPV >= rHH) OR (bHH AND (rPV > rHH - rDeadband))), PT := tDelay);
tonH (IN := bEnable AND NOT bBadQuality AND ((rPV >= rH ) OR (bH  AND (rPV > rH  - rDeadband))), PT := tDelay);
tonL (IN := bEnable AND NOT bBadQuality AND ((rPV <= rL ) OR (bL  AND (rPV < rL  + rDeadband))), PT := tDelay);
tonLL(IN := bEnable AND NOT bBadQuality AND ((rPV <= rLL) OR (bLL AND (rPV < rLL + rDeadband))), PT := tDelay);

bHH := tonHH.Q;  bH := tonH.Q;  bL := tonL.Q;  bLL := tonLL.Q;
```

The feedback term (`bHH AND ...`) keeps the alarm active until the process value has moved below the limit by the deadband. Where a lower alarm in the same chain (H below HH) is active at the same time, the alarm system shows the highest-severity one and suppresses the lower one by design.

#### SCADA Watchdog and Heartbeat

Both sides exchange a counter. Each side declares the other lost if the counter stops changing.

```iecst
FUNCTION_BLOCK FB_ScadaWatchdog
VAR_INPUT
    iHeartbeatIn  : INT;               // written by SCADA about once per second
    tTimeout      : TIME := T#5S;
END_VAR
VAR_OUTPUT
    bScadaAlive   : BOOL;
    iHeartbeatOut : INT;               // incremented by the PLC; SCADA monitors it
END_VAR
VAR
    iLast         : INT;
    tonStale      : TON;
    tonBeat       : TON;
END_VAR

tonStale(IN := (iHeartbeatIn = iLast), PT := tTimeout);   // timer resets whenever the value changes
iLast := iHeartbeatIn;
bScadaAlive := NOT tonStale.Q;

tonBeat(IN := NOT tonBeat.Q, PT := T#1S);                 // self-retriggering 1 s tick; behavior varies by platform
IF tonBeat.Q THEN
    IF iHeartbeatOut >= 32000 THEN
        iHeartbeatOut := 0;
    ELSE
        iHeartbeatOut := iHeartbeatOut + 1;
    END_IF
END_IF
```

#### Command Handshake and Equipment Module

The PLC consumes commands: it acts on a request, then clears the request bit. A stale or repeated write from the SCADA side therefore cannot re-trigger a command, and a communication retry cannot restart equipment unexpectedly.

```iecst
TYPE ST_MotorHmi :
STRUCT
    bCmdStart      : BOOL;    // Cmd
    bCmdStop       : BOOL;    // Cmd
    bCmdReset      : BOOL;    // Cmd
    bRunning       : BOOL;    // Sts
    bPermit        : BOOL;    // Sts
    bRemoteOk      : BOOL;    // Sts
    wInterlockWord : WORD;    // Sts
    bFault         : BOOL;    // Alm (latched)
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_MotorCtrl
VAR_INPUT
    bScadaAlive      : BOOL;
    bRemoteAuthority : BOOL;                 // control authority selector = Remote
    bInterlockOk     : BOOL;                 // process interlocks satisfied
    bFeedbackRun     : BOOL;
    bFaultIn         : BOOL;                 // overload or drive fault
    tFeedbackTimeout : TIME := T#3S;
END_VAR
VAR_IN_OUT
    Hmi              : ST_MotorHmi;
END_VAR
VAR_OUTPUT
    bRunCmd          : BOOL;
END_VAR
VAR
    tonFb            : TON;
END_VAR

// Fault detection: command given but no run feedback
tonFb(IN := bRunCmd AND NOT bFeedbackRun, PT := tFeedbackTimeout);
IF tonFb.Q OR bFaultIn THEN
    Hmi.bFault := TRUE;
END_IF

// Status published to the interface
Hmi.bRemoteOk := bRemoteAuthority AND bScadaAlive;
Hmi.bPermit   := bInterlockOk AND NOT Hmi.bFault;
Hmi.bRunning  := bFeedbackRun;

// Reset: accepted only when the cause has cleared; command is always consumed
IF Hmi.bCmdReset THEN
    IF NOT bFaultIn THEN
        Hmi.bFault := FALSE;
    END_IF
    Hmi.bCmdReset := FALSE;
END_IF

// Start: requires remote authority, live link, and permissives; command is always consumed
IF Hmi.bCmdStart THEN
    IF Hmi.bRemoteOk AND Hmi.bPermit THEN
        bRunCmd := TRUE;
    END_IF
    Hmi.bCmdStart := FALSE;
END_IF

// Stop: evaluated after start so it wins in the same scan; accepted regardless of authority
IF Hmi.bCmdStop THEN
    bRunCmd := FALSE;
    Hmi.bCmdStop := FALSE;
END_IF

// Interlocks and faults always drop the output
IF Hmi.bFault OR NOT bInterlockOk THEN
    bRunCmd := FALSE;
END_IF
```

**Notes**

- A stop command from an HMI or SCADA screen is an operational stop, not a safety function. Emergency stop and other protective functions run in the safety system (safety-rated controller and devices) independent of this logic.
- The PLC cannot verify a user's identity. Authorization is enforced by the SCADA or HMI security system, and the PLC validates every request against interlocks, ranges, and control authority (defense in depth).
- Parameter writes (setpoints, recipe values) are range-checked in the PLC against configured limits. Out-of-range values are rejected and a status flag reports the rejection.

#### Control Authority

Where both a local panel and SCADA can operate a machine, one owner at a time is selected by a PLC-side authority state.

| Authority | Local HMI Commands | SCADA Commands | Typical Use |
| --- | --- | --- | --- |
| Local | Accepted | Rejected (read-only view) | Maintenance, setup |
| Remote | View only (or limited stop) | Accepted | Normal production |
| Automatic (sequence) | Mode and stop only | Mode and stop only | Sequence-driven operation |

The selector can be a keyswitch or a protected HMI function, and the PLC reports the active authority to every client.

#### Command Flow

```mermaid
sequenceDiagram
    participant OP as Operator
    participant CL as SCADA client
    participant SV as SCADA server
    participant PL as PLC
    OP->>CL: Press Start on the equipment faceplate
    CL->>SV: Command request with user and role
    SV->>SV: Check role, confirm if required, write audit entry
    SV->>PL: Write bCmdStart = 1
    PL->>PL: Check authority, link health, interlocks, permissives
    PL-->>SV: bCmdStart cleared, bRunning set or interlock word updated
    SV-->>CL: Updated status through subscription
    CL-->>OP: Show running state or the reason the start was blocked
```

### HMI Design

#### Design Philosophy (ISA-101)

- Present information, not decoration: operators need situation awareness, quick detection of abnormal conditions, and fast, correct responses.
- Use a neutral background (light gray is common), muted colors for normal state, and saturated colors reserved for abnormal conditions and alarms.
- Avoid 3D effects, gratuitous animation, and constant blinking. Blinking is reserved for unacknowledged alarms.
- Do not rely on color alone. Combine color with shape, text, or position so color-blind operators can distinguish states.
- Show analog values with numeric value, engineering unit, and a graphical indicator against range and alarm limits.
- Keep navigation consistent: the alarm banner, navigation bar, user indicator, and time display sit in the same place on every screen.

#### Screen Hierarchy

```mermaid
flowchart TD
    L1["Level 1: Plant overview, KPIs, alarm summary"] --> L2A["Level 2: Mixing area"]
    L1 --> L2B["Level 2: Filling area"]
    L1 --> L2C["Level 2: Packaging area"]
    L1 --> L2D["Level 2: Utilities"]
    L1 --> AL["Alarm list and history"]
    L1 --> TR["Trends"]
    L2A --> L3A["Level 3: Equipment detail and faceplates"]
    L2B --> L3B["Level 3: Equipment detail and faceplates"]
    L2C --> L3C["Level 3: Equipment detail and faceplates"]
    L2D --> L3D["Level 3: Equipment detail and faceplates"]
    L3A --> L4["Level 4: Diagnostics, interlock view, help, maintenance"]
    L3B --> L4
    L3C --> L4
    L3D --> L4
```

| Level | Purpose | Content |
| --- | --- | --- |
| 1 | Overall situation awareness | Key process indicators, area status, alarm counts by priority, top alarms |
| 2 | Area operation | Process graphic of one area, key values, controls |
| 3 | Equipment detail | Faceplates, setpoints, modes, trends, interlock state |
| 4 | Diagnostics and support | Drive and instrument diagnostics, communication health, procedures |

#### Faceplates and Reusable Objects

A faceplate is a pop-up display bound to one instance of a typed tag structure (for example a motor, valve, or PID loop). Build each faceplate once against the type, then bind it to every instance.

| Faceplate Section | Content |
| --- | --- |
| Header | Equipment name, mode, authority, communication quality |
| Status | Running, stopped, faulted, with state symbol and text |
| Control | Start, stop, reset, mode buttons enabled by permissives and role |
| Interlock and permissive panel | Bit-by-bit reasons why a start is blocked (from `wInterlockWord`) |
| Parameters | Setpoints and limits with entered-range hints |
| Trend | Short trend of the key variables |
| Alarms | Active alarms for this equipment |

Showing the reason a command is blocked is one of the highest-value features, because it replaces a call to maintenance with an immediate diagnosis.

#### Interaction Safeguards

- Critical commands (start of a hazardous sequence, recipe download, alarm shelving) use a two-step confirmation.
- Setpoint entry validates against the engineering range and shows the allowed range.
- Buttons whose action is currently not permitted are disabled and show why.
- Control actions are logged with user, time, old value, and new value.

#### Local HMI vs SCADA Client Differences

| Aspect | Local HMI | SCADA Client |
| --- | --- | --- |
| Scope | One machine | Plant or area |
| Data source | Direct from the machine PLC | SCADA server |
| Startup and survivability | Boots standalone | Needs the server (or runs a cached view) |
| Screen design | Same style guide, simplified | Full hierarchy with navigation |
| Screen size and input | Touch, glove-friendly targets | Mouse and keyboard, multi-monitor |

### Alarm Management

#### Lifecycle (ISA-18.2 / IEC 62682)

The lifecycle runs through philosophy, identification, rationalization, detailed design, implementation, operation, maintenance, monitoring and assessment, management of change, and audit. The alarm philosophy document is written first and defines priorities, definitions, KPIs, and responsibilities.

An alarm is an audible and visible indication that requires a timely operator response. Information that does not require action (events, status changes) is not an alarm and belongs in the event log.

#### Alarm State Model

```mermaid
stateDiagram-v2
    state "Active, Unacknowledged" as ActiveUnack
    state "Active, Acknowledged" as ActiveAck
    state "Returned to Normal, Unacknowledged" as RTNUnack
    state "Shelved" as Shelved
    state "Suppressed by Design" as Suppressed
    state "Out of Service" as OutOfService
    [*] --> Normal
    Normal --> ActiveUnack : Condition becomes true
    ActiveUnack --> ActiveAck : Operator acknowledges
    ActiveUnack --> RTNUnack : Condition clears
    ActiveAck --> Normal : Condition clears
    RTNUnack --> Normal : Operator acknowledges
    RTNUnack --> ActiveUnack : Condition returns
    Normal --> Shelved : Operator shelves with reason and timer
    Shelved --> Normal : Timer expires or operator unshelves
    Normal --> Suppressed : Suppression logic true
    Suppressed --> Normal : Suppression logic false
    Normal --> OutOfService : Authorized removal for maintenance
    OutOfService --> Normal : Authorized return to service
```

#### Priority Assignment

Priority is derived from consequence severity and the time available to respond. A simple example matrix (site-specific):

| Severity \ Time to Respond | Long (> 30 min) | Medium (10 to 30 min) | Short (< 10 min) |
| --- | --- | --- | --- |
| Minor | Low | Low | Medium |
| Major | Low | Medium | High |
| Severe | Medium | High | High |

A commonly cited distribution target is roughly 80 percent low, 15 percent medium, and 5 percent high priority. [Inference] These ratios are guidance that sites adapt to their process.

#### Rationalization Record (Per Alarm)

| Attribute | Example |
| --- | --- |
| Tag and description | `Plant1/Mixing/T101/Level_HH`, "Tank T-101 level very high" |
| Trigger | Level ≥ 92 percent for 3 s |
| Consequence | Overflow, product loss, floor cleanup |
| Operator action | Close inlet valve, stop transfer pump, check level transmitter |
| Time to respond | 5 min |
| Priority | High |
| Class | Process |
| Deadband and on-delay | 2 percent, 3 s |
| Suppression rules | Suppressed during CIP mode (documented condition) |
| Owner and review date | Process engineering, annual |

Every alarm must have a documented consequence and operator action. An alarm with no action is a candidate for deletion or demotion to an event.

#### Performance Targets and Metrics

| Metric | Commonly Cited Target |
| --- | --- |
| Average alarm rate per operator position | About 1 per 10 minutes (about 6 per hour) acceptable, up to about 2 per 10 minutes manageable |
| Peak alarm rate | No more than about 10 alarms in any 10-minute period |
| Time in alarm flood (more than 10 alarms in 10 minutes) | Low single-digit percent of time at most |
| Stale alarms (active longer than 24 h) | Fewer than about 5 on average |
| Chattering and repeating alarms | Eliminated through deadband, delay, and redesign |
| Share of alarms from the top 5 most frequent | Small (many sites aim below about 20 percent) |

[Inference] These are widely used benchmarks from EEMUA 191 and ISA-18.2 practice. Final targets come from the project's alarm philosophy.

**Example**

An 8-hour shift logs 144 alarms at one operator position. That is 480 / 10 = 48 ten-minute intervals, so the average rate is 144 / 48 = 3 alarms per 10 minutes. This is above the manageable level, so the team reviews the top contributors, fixes chattering instruments, adds deadbands and delays, and removes alarms that have no required action.

#### Alarm Flood and Nuisance Controls

- State-based alarming: change limits or suppress alarms by operating state (startup, CIP, idle) through documented logic, not through ad hoc operator action.
- First-out indication: show the earliest alarm in a causally related group.
- Shelving: operator-initiated, time-limited, reason-recorded, visible in a shelved list, and auto-expiring.
- Suppression by design: automatic and documented, visible to the operator.
- Out-of-service: requires authorization and a work order reference.
- Separate alarms from events: store events in the journal and show only actionable items to the operator.

#### Where Alarms Are Generated

| Source | Advantage | Caution |
| --- | --- | --- |
| PLC alarm bits with PLC timestamps | Work without SCADA, accurate timestamps, consistent across clients | Needs disciplined bit mapping and text management |
| SCADA analog limit alarms | Quick to configure | Not generated if SCADA is down; timestamps are from the server |
| PLC alarm instructions or native alarm objects (vendor-specific) | Built-in acknowledgment and timestamp | Platform-specific; verify integration with the SCADA |

This project uses PLC-generated alarm bits for equipment and process alarms, so alarm detection and timestamping persist during SCADA outages, and the SCADA subscribes to them.

### SCADA Server Configuration

| Component | Function |
| --- | --- |
| I/O drivers or OPC UA client | Connect to PLCs and gateways, manage subscriptions |
| Real-time tag database | Holds current values and quality; serves clients |
| Alarm server | Evaluates, stores, and distributes alarms; handles acknowledgment and shelving |
| Historian interface | Streams tag data and events to long-term storage |
| Security service | Authenticates users, enforces roles, writes the audit trail |
| Script and logic engine | Calculated tags, automation, notifications (kept minimal and documented) |
| Client services | Serve thick clients, web clients, and mobile views |
| Gateway services | Provide OPC UA or MQTT data to enterprise systems through the DMZ |

#### Configuration Practices

- Build tag UDTs and screens from templates. Instantiate through scripted import from the I/O list or PLC export to avoid typing errors.
- Group tags into subscriptions by update rate: fast (250 ms), normal (1 s), slow (5 s or more).
- Use read-on-demand for tags that are only needed on a particular screen where the platform supports it.
- Keep the scripting layer thin. Control logic stays in the PLC.
- Version control exported configuration files and keep a changelog.

#### Redundancy Model

| Level | Method |
| --- | --- |
| SCADA servers | Hot standby pair with automatic failover; state and alarm synchronization |
| Clients | Automatic reconnect to the active server |
| Network | Redundant ring (for example MRP, IEC 62439-2) or parallel redundancy (PRP/HSR, IEC 62439-3) |
| PLC | Redundant controller pair for critical processes (optional, platform-specific) |
| Historian | Store-and-forward on edge collectors, mirrored or clustered storage |
| Power | UPS on servers, switches, and critical panels |

### Historian, Trending, and Reporting

#### Logging Strategies

| Strategy | Description | Use |
| --- | --- | --- |
| Periodic | Log at a fixed interval | Critical analogs (for example 1 s) |
| On change with deadband | Log when the value moves by more than the deadband | Most analogs and statuses |
| Compression (for example swinging door) | Store only points needed to reconstruct the trend within a tolerance | Long-term retention |
| Event-triggered | Log when a condition occurs | Batch start and stop, downtime events |

A typical analog deadband is a small fraction of the instrument span. [Inference] A starting value near 0.5 percent of span is common, but the right value depends on the process and the instrument noise.

#### Storage Estimate

$$S = \frac{N \cdot f \cdot b \cdot t}{C}$$

where $N$ is the number of logged tags, $f$ is the average samples per second per tag, $b$ is bytes per sample, $t$ is the time in seconds, and $C$ is the compression ratio.

**Example**

$N = 10{,}000$ tags, one sample per 10 s on average ($f = 0.1$), $b = 24$ bytes (timestamp, value, quality, tag identifier), $C = 5$.

1. Sample rate: $10{,}000 \times 0.1 = 1{,}000$ samples/s.
2. Raw rate: $1{,}000 \times 24 = 24{,}000$ B/s.
3. Raw per day: $24{,}000 \times 86{,}400 \approx 2.07$ GB.
4. Compressed per day: $2.07 / 5 \approx 0.41$ GB.
5. Per year: $0.41 \times 365 \approx 151$ GB.

**Output**

About 0.4 GB per day and 150 GB per year, before indexes, replication, and backups. [Inference] The 5:1 compression ratio is an assumption, and real ratios depend on signal behavior and the historian product.

#### Retention Tiers (Example)

| Tier | Resolution | Retention |
| --- | --- | --- |
| Raw | As logged | 90 days |
| Aggregated (1 min min, max, average) | 1 min | 2 years |
| Aggregated (1 h) | 1 h | 10 years or per policy |
| Alarm and event journal | Each event | 2 years |
| Audit trail | Each change | Per regulation or policy |

#### Store-and-Forward

Edge collectors or the SCADA gateway buffer data when the historian or network is unavailable, and forward it with original timestamps once connection returns. After an outage, verify that no gap exists, using the historian's own gap report or a count of expected vs stored samples.

#### Trending

- Provide a trend library with preconfigured pens grouped by equipment or loop (PV, SP, output).
- Allow operators to add or remove pens and change time ranges without edit rights.
- Show alarm limits and mode changes on the trend so cause and effect are visible.
- Use consistent scaling and the engineering unit on the axis.

#### Reports and OEE

Overall Equipment Effectiveness combines availability, performance, and quality:

$$OEE = A \times P \times Q$$

with

$$A = \frac{t_{run}}{t_{planned}}, \qquad P = \frac{t_{ideal} \cdot n_{total}}{t_{run}}, \qquad Q = \frac{n_{good}}{n_{total}}$$

where $t_{ideal}$ is the ideal cycle time per unit and $n$ is a unit count.

**Example**

A filler has a planned production time of 480 min and 48 min of downtime. The ideal rate is 120 bottles/min ($t_{ideal} = 0.5$ s). It produced 47,520 bottles, of which 46,570 were good.

1. $t_{run} = 480 - 48 = 432$ min, so $A = 432 / 480 = 0.900$.
2. Ideal time for the actual count: $47{,}520 \times 0.5 \text{ s} = 23{,}760 \text{ s} = 396$ min, so $P = 396 / 432 = 0.917$.
3. $Q = 46{,}570 / 47{,}520 = 0.980$.
4. $OEE = 0.900 \times 0.917 \times 0.980 \approx 0.809$.

**Output**

OEE is about 80.9 percent, and the report shows the three loss categories separately so the team can see which one to attack first.

The PLC supplies the raw signals: machine state (for example a PackML-style state model with Execute, Held, Stopped, Aborted, and Idle), good and reject counts, and downtime reason codes selected by the operator or derived from alarms. The reporting system performs the aggregation.

| Report | Content | Trigger |
| --- | --- | --- |
| Shift report | Production counts, OEE, top downtime reasons, alarm summary | End of shift |
| Batch or run report | Recipe, actual parameters, deviations, operator actions | End of batch |
| Alarm performance report | Alarm rate, top alarms, floods, stale alarms | Weekly or monthly |
| Energy and utilities report | Air, water, and electrical consumption | Daily |
| Audit report | Configuration and setpoint changes, logins | On demand |

### Recipe and Parameter Management

Recipes are stored in a controlled database or file area, not in the PLC alone. Download uses a validated, handshaked flow:

1. The operator selects a recipe and the SCADA shows the values and the current product.
2. The SCADA checks the recipe version, status (approved), and the user's authority.
3. The SCADA writes the values to a staging buffer in the PLC (not to live parameters).
4. The PLC validates each value against its engineering range and checks consistency (for example min < max, ordered setpoints).
5. The PLC computes a checksum or version tag and sets a `RecipeValid` status. Rejected values set a reason code.
6. After the operator confirms, the PLC transfers the staging buffer to active parameters at a safe point in the sequence (not during an active cycle).
7. The PLC reports the active recipe ID and checksum, and the SCADA verifies that they match and logs the download.

Upload and change management track who changed what, when, and why, with an approval workflow where required.

### Time Synchronization and Event Logging

- All servers, clients, and PLCs synchronize to one reference time source. NTP typically provides millisecond-class accuracy on a LAN, and IEEE 1588 PTP provides much tighter accuracy where the hardware supports it.
- Store timestamps in UTC and convert to local time only at display. This avoids daylight saving ambiguity.
- PLC-generated alarm timestamps preserve the order of events from the source, which matters for root-cause analysis (sequence-of-events analysis).
- Monitor clock drift and report a time-sync fault as an alarm.
- A SCADA server stamping alarms on arrival adds polling and network delay. Prefer source timestamps where available.

### Cybersecurity

#### Zones and Conduits (IEC 62443)

| Zone | Contents | Allowed Conduits |
| --- | --- | --- |
| Control zone (per area) | PLCs, local HMIs, drives | To the supervisory zone only, on defined ports |
| Supervisory zone | SCADA servers and clients, engineering workstation | To the control zone and the operations zone |
| Operations zone | Historian, reporting | To the supervisory zone and the DMZ |
| DMZ | Gateways, brokers, patch and remote access servers | One side to operations, other side to enterprise; no pass-through |
| Enterprise zone | ERP, BI, office IT | To the DMZ only |

Firewalls sit at each conduit and permit only the required protocols and endpoints (an allow-list). No direct path from enterprise or the internet to a PLC.

#### Controls

| Area | Measures |
| --- | --- |
| Identity and access | Individual accounts, directory integration, role-based access, no shared operator logins, session timeout, multi-factor authentication for remote access |
| Roles | Viewer, Operator, Supervisor, Engineer, Administrator, each with explicit rights |
| Communications | OPC UA Sign and Encrypt, MQTT over TLS, certificate management, disable unused ports and services |
| Hardening | Remove unneeded software, disable USB where policy allows, application allow-listing, endpoint protection suited to OT |
| Patching | Tested patch cycle with vendor compatibility checks, staging before production |
| Network | Segmentation, managed switches, port security, monitoring (passive OT network monitoring is common) |
| Logging | Central log collection, audit trail of configuration and control actions |
| Backup and recovery | Offline copies of PLC, HMI, SCADA, historian, and network device configurations, with tested restore |
| Physical | Locked cabinets, controlled engineering access, removable-media procedure |

**Role Matrix (Example)**

| Action | Viewer | Operator | Supervisor | Engineer | Admin |
| --- | --- | --- | --- | --- | --- |
| View screens and trends | Yes | Yes | Yes | Yes | Yes |
| Acknowledge alarms | No | Yes | Yes | Yes | Yes |
| Start and stop equipment | No | Yes | Yes | Yes | No |
| Change setpoints within range | No | Yes | Yes | Yes | No |
| Shelve alarms | No | Limited | Yes | Yes | No |
| Change alarm limits | No | No | No | Yes (with change control) | No |
| Download recipes | No | Selected | Yes | Yes | No |
| Edit screens and configuration | No | No | No | Yes | Yes |
| Manage users | No | No | No | No | Yes |

The access control matrix comes from the plant's own procedures. Treat it as a starting template.

### Availability and Redundancy Analysis

Steady-state availability of a repairable component:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For two independent redundant units with ideal failover:

$$A_{sys} = 1 - (1 - A)^2$$

**Example**

A SCADA server has MTBF = 20,000 h and MTTR = 8 h.

1. $A = 20000 / 20008 = 0.99960$, so unavailability is about 0.0004.
2. Expected downtime for a single server is about $0.0004 \times 8760 \approx 3.5$ h per year.
3. For a redundant pair, unavailability is about $(0.0004)^2 = 1.6 \times 10^{-7}$.
4. Downtime for the pair is about $1.6 \times 10^{-7} \times 8760 \times 3600 \approx 5$ s per year.

**Output**

Redundancy reduces expected server downtime from hours to seconds per year in the ideal model. [Inference] Real systems fall short of the ideal because of imperfect failover coverage, common-cause failures (shared power, shared software defects, shared network), and human error, so redundancy must be tested, not assumed.

Network recovery times differ by technology: RSTP typically recovers in the order of seconds, MRP (IEC 62439-2) is designed for recovery in the order of hundreds of milliseconds, and PRP/HSR (IEC 62439-3) provide zero recovery time by duplicating frames. [Inference] Exact numbers depend on topology and device configuration, so confirm against the switch documentation and test.

### Platform Mapping

| Platform Family | HMI / SCADA Software | Typical PLC Connectivity |
| --- | --- | --- |
| Siemens | WinCC (Unified, Professional) with TIA Portal for panels and PC runtime; WinCC OA for large systems | S7 communication, OPC UA |
| Rockwell Automation | FactoryTalk View ME (panels), FactoryTalk View SE (supervisory), FactoryTalk Historian, FactoryTalk Alarms and Events | EtherNet/IP through FactoryTalk Linx |
| Inductive Automation | Ignition (Perspective, Vision), tag historian, alarm notification | Built-in OPC UA server and drivers; MQTT modules |
| AVEVA | InTouch, System Platform, AVEVA Historian, Plant SCADA (formerly Citect) | OPC UA, vendor drivers |
| Beckhoff | TwinCAT HMI | ADS, OPC UA |
| CODESYS | CODESYS Visualization and web visualization | Native runtime, OPC UA |
| Mitsubishi Electric | GOT panels with GT Works, MC Works64 SCADA | SLMP, vendor drivers |
| Omron | NA series panels with Sysmac Studio | EtherNet/IP, FINS, OPC UA |

Product names, editions, and capabilities change over time. Verify against current vendor documentation before specifying.

### Project Execution

#### Phases and Deliverables

| Phase | Activities | Key Outputs |
| --- | --- | --- |
| Define | Requirements, scope, standards selection | User requirements, alarm philosophy, HMI style guide |
| Design | Architecture, I/O list, tag model, network and security design | Functional design, interface specification, network drawings, security plan |
| Build | PLC code, templates, screens, SCADA configuration, historian and reports | Versioned projects, template library |
| Factory Acceptance Test (FAT) | Test against simulated I/O and emulated PLCs | Signed FAT report, punch list |
| Site Acceptance Test (SAT) and commissioning | Test with real devices and live process | Signed SAT report, final tuning of alarms |
| Handover | Training, documentation, backups | As-built documents, restore procedure, operator and maintenance training |
| Operate and improve | Alarm and performance reviews, change management | KPI reports, managed changes |

Simulation (PLC emulators, simulated devices, or digital twin tools) lets screens, alarms, and sequences be tested before hardware is available. Check which emulation tools the chosen platform supports.

#### Test Plan

| ID | Test | Expected Result |
| --- | --- | --- |
| T1 | Pull the PLC network cable during operation | SCADA marks values bad within the timeout; local HMI keeps working; PLC continues control |
| T2 | Restart a PLC | SCADA reconnects automatically; tag quality recovers; no spurious commands |
| T3 | Stop the primary SCADA server | Failover within 30 s; clients reconnect; alarm states preserved |
| T4 | Break one network ring segment | Communication recovers within the specified time; no operator-visible loss |
| T5 | Disconnect SCADA heartbeat | PLC sets `bScadaAlive` = FALSE; remote start rejected; running equipment continues per design |
| T6 | Command with an unmet permissive | Command rejected; interlock reason displayed; command bit cleared |
| T7 | Repeat or double-write a command | Only one action occurs |
| T8 | Out-of-range setpoint entry | Rejected at SCADA and, if forced, at the PLC; reason shown |
| T9 | Simulate an alarm flood | Alarm banner stays usable; priorities visible; no client lockup |
| T10 | Chattering input test | Deadband and delay prevent repeated alarms |
| T11 | Disconnect the historian, then reconnect | Store-and-forward fills the gap with original timestamps |
| T12 | Role test per user type | Each role can only do permitted actions; denied actions are logged |
| T13 | Recipe download with corrupted value | PLC rejects the recipe; active parameters unchanged |
| T14 | Time source loss | Time-sync alarm raised; timestamps remain ordered |
| T15 | Backup restore on spare hardware | System restored within the target time with matching configuration |
| T16 | Screen call-up and update under load | Call-up ≤ 2 s; value updates meet the latency budget |

#### Commissioning Order

1. Verify networks, IP addressing, time sync, and security settings.
2. Bring up PLC and local HMI communication; test each I/O point and each interface group (Cmd, Par, Sts, Alm).
3. Connect the SCADA server; check the tag browse, quality, and subscription rates.
4. Verify alarm text, priority, limits, deadbands, and PLC timestamps one alarm at a time.
5. Verify faceplates, interlock panels, and control authority behavior.
6. Configure historian logging; confirm data and gap-fill behavior.
7. Test reports with real and simulated data.
8. Run the failure tests (T1 to T15).
9. Train operators, run a supervised production period, and review alarm KPIs.
10. Back up all components and archive the signed test records.

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Control logic in SCADA scripts | Loss of control when SCADA stops; hard to test | Keep control in the PLC; SCADA only requests |
| Level-triggered HMI commands | Stuck or repeated actions after reconnects | Consume-and-clear handshakes |
| Alarms generated only in SCADA | Missed alarms during outages; poor timestamps | PLC-side alarm bits with PLC timestamps |
| No alarm rationalization | Floods, ignored alarms | Philosophy, rationalization, KPI monitoring |
| Chattering alarms | Nuisance and operator fatigue | Deadband, on-delay, state-based limits |
| Many single-tag requests | Slow updates, overloaded PLC communication | Contiguous blocks, subscriptions, deadbands |
| Inconsistent tag naming | Errors, hard maintenance | Convention enforced by templates and scripted import |
| Color-only status coding | Missed states for color-blind users | Add shape, text, or position |
| Shared operator logins | No accountability | Individual accounts with roles |
| Direct enterprise-to-PLC connectivity | Security risk | DMZ, brokered conduits |
| Untested failover | Redundancy fails when needed | Scheduled failover and restore drills |
| Local HMI dependent on SCADA | Machine cannot be operated during outages | Local HMI talks directly to its PLC |
| Time zone and daylight saving errors | Misaligned history and reports | UTC storage, central time sync |
| Unversioned projects | Cannot trace or roll back changes | Version control, change log, backups |
| HMI stop treated as safety | Hazard if the HMI or network fails | Separate safety functions in the safety system |

### Capstone Deliverables and Acceptance Criteria

**Deliverables**

1. Requirements specification, alarm philosophy, and HMI style guide.
2. Architecture and network drawings with zones, conduits, and addressing.
3. I/O list, tag list, and interface specification (typed structures, groups, naming rules).
4. PLC code for conditioning, alarms, handshakes, watchdog, and equipment modules.
5. HMI and SCADA projects: templates, faceplates, screen hierarchy, navigation, alarm configuration.
6. Alarm rationalization database with priorities, setpoints, consequences, and actions.
7. Historian configuration, retention policy, and report definitions.
8. Recipe management design and download validation logic.
9. Security plan: roles, access matrix, hardening checklist, patch and backup procedures.
10. FAT and SAT protocols with signed results.
11. Backup set, restore procedure, and test record.
12. Operator and maintenance training material.

**Acceptance Criteria**

| Criterion | Pass Condition |
| --- | --- |
| Performance | Call-up time, update latency, and command latency meet R1 to R3 under load |
| Resilience | All failure tests T1 to T15 pass without uncontrolled equipment behavior |
| Local autonomy | Each local HMI operates its machine with SCADA and plant network down |
| Alarm quality | Every alarm has a documented consequence and action; KPI targets met in the supervised trial |
| Data integrity | Historian shows no unexplained gaps; reports reconcile with PLC counts |
| Security | Role matrix verified; no unauthorized conduits; audit trail complete |
| Recovery | Restore completed within the target time |
| Documentation | As-built documents match the delivered system; configuration under version control |

**Key Points**

- Treat the PLC-to-SCADA interface as a designed contract with typed structures, a consistent naming scheme, and consume-and-clear command handshakes.
- Detect and timestamp alarms in the PLC, then rationalize them against a written philosophy and measure them against KPIs.
- Design HMIs per ISA-101 principles: restrained color, consistent navigation, faceplates that show interlock reasons, and visible data quality.
- Size and design communications around request counts and subscriptions, not only bandwidth.
- Build zones and conduits per IEC 62443, with individual accounts and role-based access.
- Prove redundancy, store-and-forward, and restore procedures through tests, because untested resilience is only an assumption.

**Conclusion**

An integrated HMI and SCADA project succeeds when the supervisory layer strengthens the control layer without becoming a dependency of it. The PLCs hold control, interlocks, and source-timestamped alarms. Local HMIs keep each machine operable on its own. The SCADA layer adds plant-wide visibility, history, reporting, and secure remote access. A strict interface contract, an engineered alarm system, a segmented and hardened network, and a test program that deliberately breaks things are what turn a set of screens into a dependable operational platform.

**Related Topics**

- ISA-101 HMI style guide development and high-performance HMI graphics
- ISA-18.2 alarm philosophy, rationalization, and performance monitoring
- OPC UA information modeling, companion specifications, and PubSub
- MQTT Sparkplug B and Unified Namespace architectures
- IEC 62443 risk assessment, security levels, and secure remote access design
- Historian tuning: compression, tag modeling, and asset frameworks
- PackML state models and downtime classification for OEE
- Batch control with ISA-88 and recipe management
- Redundant PLC and SCADA design, PRP/HSR, and MRP networks
- Virtual commissioning and PLC emulation for FAT
- Mobile and web-based operator interfaces
- Edge computing, analytics, and predictive maintenance integration