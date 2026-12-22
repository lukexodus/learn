## Tag Connections and Data Binding


### Overview

An HMI (Human-Machine Interface) does not store process values itself. It reads and writes values that live in a PLC (Programmable Logic Controller), or in another data source such as an OPC UA server or a database. Two mechanisms make this possible:

- **Tag connection**: a configured link between an HMI tag and a variable or memory address in a data source, with a communication driver and connection settings that define how the HMI reaches it.
- **Data binding**: the association between a tag (or an expression built from tags) and a property of a graphical object, such as the text of a numeric display, the fill color of a tank, the visibility of an alarm banner, or the value written by a button.

Together they determine whether an operator sees accurate, timely, and safe information. They also determine how much load the HMI puts on the PLC and the network.

**Key Points**

- A *tag* is a named data point in the HMI runtime. It may be *external* (mapped to a PLC address), *internal* (HMI-local memory), or *derived* (calculated from other tags).
- A *connection* defines the transport (protocol, IP address, rack/slot, port, timeouts). A *tag* defines what is read (address, data type, scaling, update rate).
- A *binding* attaches a tag or expression to an object property, in one direction (read-only or write-only) or both.
- Good tag architecture reduces communication load, simplifies maintenance, and makes screens reusable.
- Terminology and syntax differ by vendor and software version. The concepts below are vendor-neutral, and vendor-specific examples are illustrative.

---

### Data Path Architecture

A value travels through several layers between the PLC program and an on-screen pixel. Each layer adds latency, a possible failure point, and a configuration step.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" role="img" aria-label="Tag data path from PLC memory to HMI screen objects">
<rect x="0" y="0" width="860" height="330" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Tag Data Path (svg_diagram)</text>
<rect x="20" y="70" width="140" height="90" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="90" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">PLC Memory</text>
<text x="90" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DBs / Tags / Registers</text>
<text x="90" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tank1.Level = 3.2</text>
<rect x="200" y="70" width="140" height="90" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="270" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Driver / Protocol</text>
<text x="270" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Modbus, CIP, S7,</text>
<text x="270" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">OPC UA</text>
<rect x="380" y="70" width="140" height="90" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="450" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">HMI Tag Database</text>
<text x="450" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Value, Quality,</text>
<text x="450" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Timestamp, Scaling</text>
<rect x="560" y="70" width="130" height="90" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="625" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Binding Engine</text>
<text x="625" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Expressions,</text>
<text x="625" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Animations, Events</text>
<rect x="730" y="70" width="110" height="90" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="785" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Screen Objects</text>
<text x="785" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Text, Bars,</text>
<text x="785" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Buttons</text>
<line x1="160" y1="105" x2="198" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="340" y1="105" x2="378" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="520" y1="105" x2="558" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="690" y1="105" x2="728" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="728" y1="135" x2="692" y2="135" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<line x1="558" y1="135" x2="522" y2="135" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<line x1="378" y1="135" x2="342" y2="135" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<line x1="198" y1="135" x2="162" y2="135" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="430" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Solid arrows: read path (PLC to operator). Dashed arrows: write path (operator to PLC).</text>
<text x="430" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Latency sources: scan cycle, network RTT, driver poll rate, HMI refresh rate.</text>
<text x="430" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Failure points: connection loss, address mismatch, type mismatch, permission denial.</text>
</svg>

---

### Tag Fundamentals

#### Tag Categories

| Category | Source of value | Typical use | Generates network traffic |
| --- | --- | --- | --- |
| External (device) tag | PLC or remote device address | Process values, commands, statuses | Yes |
| Internal (local/memory) tag | HMI runtime memory only | Screen navigation state, operator selections, UI flags | No |
| System tag | HMI runtime itself | Clock, current user, active screen, connection status, alarm counts | No |
| Derived (expression/calculated) tag | Formula using other tags | Unit conversions, totals, status text | No (uses cached source tags) |
| OPC / gateway tag | OPC UA or OPC DA server | Multi-vendor integration, plant-wide aggregation | Yes (to server) |

#### Common Tag Attributes

| Attribute | Purpose |
| --- | --- |
| Name | Unique identifier used by bindings, alarms, and trends |
| Connection / data source | Which device or server provides the value |
| Address or symbolic path | Location in the PLC (for example `DB10.DBD4` or `Tank1.Level`) |
| Data type | How raw bits are interpreted (BOOL, INT, DINT, REAL, STRING, and so on) |
| Acquisition cycle / scan class | How often the value is polled, or whether it is subscribed |
| Access mode | Read-only, read/write, or write-only |
| Scaling | Raw-to-engineering-unit conversion |
| Limits | Min/max for operator entry validation, and for alarm thresholds |
| Quality and timestamp | Metadata describing whether and when the value is trustworthy |
| Persistence | Whether the value is retained across HMI restarts (applies to internal tags) |

---

### Configuring Connections

A connection must be established before any external tag can be resolved. Typical parameters:

| Parameter | Description | Notes |
| --- | --- | --- |
| Driver / protocol | Communication standard used | Must match what the PLC supports and has enabled |
| Network address | IP address or hostname, or a serial port and station ID | Verify subnet and VLAN reachability |
| Port | TCP/UDP port | Modbus TCP commonly uses 502; EtherNet/IP uses 44818 for explicit messaging |
| Path / rack and slot | Routing to the CPU | Rack/slot in S7 families; backplane path in Logix families |
| Timeout and retries | How long to wait before declaring a failure | Short timeouts cause nuisance dropouts; long ones slow fault detection |
| Initial state | Whether the connection is online at runtime start | Used for commissioning and simulation |
| Security | Certificates, user credentials, encryption mode | Particularly relevant for OPC UA |

#### Common Protocol Characteristics

| Protocol | Addressing style | Strengths | Considerations |
| --- | --- | --- | --- |
| Modbus TCP/RTU | Numeric register and coil addresses | Simple, widely supported | No native data types or symbolic names; word order varies by device |
| EtherNet/IP (CIP) | Symbolic tag names | Direct tag access in Logix-family controllers | Scope-qualified names for program tags |
| PROFINET/S7 communication | Symbolic or absolute DB addresses | Tight integration with Siemens engineering | Symbolic access typically requires optimized DB access (version-dependent) |
| OPC UA | Node IDs in an address space | Vendor-neutral, secure, self-describing types, subscriptions | Requires server configuration, certificate trust management |
| OPC DA (legacy) | Item IDs via COM/DCOM | Large installed base | Legacy; DCOM configuration is complex and fragile |
| Mitsubishi MC, Omron FINS, others | Device-memory addresses | Native support for those PLC families | Vendor-specific data models |

**Key Points**

- Prefer symbolic or subscription-based access (for example OPC UA, symbolic CIP) where available. It decouples the HMI from physical memory layout.
- Always expose a *connection status* system tag and bind it to a visible indicator so operators can see communication loss.
- Behavior and defaults vary by vendor, driver version, and firmware.

---

### Tag Addressing Methods

#### Absolute (Direct) Addressing

The tag points to a numeric memory location.

| Platform (illustrative) | Example address | Meaning |
| --- | --- | --- |
| Siemens S7 (non-optimized DB) | `DB10.DBD4` | Data block 10, double word at byte offset 4 (often a REAL) |
| Modbus | `40001` (convention) | Holding register 1, protocol offset 0 |
| Allen-Bradley PLC-5/SLC style | `N7:0`, `F8:3` | Integer file 7 element 0; float file 8 element 3 |

Absolute addressing breaks silently if the PLC program is restructured, because the HMI keeps reading the same address while the meaning has moved.

#### Symbolic Addressing

The tag points to a named variable, and the PLC resolves the physical location.

| Platform (illustrative) | Example symbolic reference |
| --- | --- |
| Logix controller-scope tag | `Tank1_Level` |
| Logix program-scope tag | `Program:MainProgram.Tank1_Level` |
| Siemens optimized DB | `"Tank1"."Level"` |
| OPC UA | `ns=2;s=Tank1.Level` |

Symbolic addressing survives memory reorganization and supports structured data, but renaming a PLC variable still breaks the HMI reference unless the tag list is re-imported or updated.

#### Tag Import and Synchronization

Many HMI environments can import or browse the PLC tag database, which reduces typing errors and keeps names, data types, and structures consistent. Treat imports as a *controlled* step. Define who triggers a re-import, and verify the changes before deploying.

#### Modbus Addressing Pitfall

Documentation often shows 1-based "reference" numbers (for example 40001) while the protocol uses 0-based offsets. Mismatched offsets are a classic source of "value is off by one register" errors. Confirm the convention in both the device manual and the HMI driver documentation.

---

### Data Types and Mapping

| Logical type | Typical PLC representation | Modbus registers | Notes |
| --- | --- | --- | --- |
| Boolean | BOOL | 1 coil, or 1 bit within a 16-bit register | Bit-in-word addressing is common (for example `.3` for bit 3) |
| 16-bit signed integer | INT | 1 | Range −32768 to 32767 |
| 16-bit unsigned integer | UINT / WORD | 1 | Range 0 to 65535 |
| 32-bit signed integer | DINT | 2 | Word order is device-dependent |
| 32-bit float | REAL (IEEE 754 single) | 2 | Word swap issues are common |
| 64-bit float | LREAL | 4 | Not supported by all HMIs or drivers |
| String | STRING | Multiple | Siemens STRING carries a max-length byte and an actual-length byte before the characters; Logix STRING is a structure with a length member and a character array |
| Time/date | TIME, DATE_AND_TIME, and others | Varies | Check the epoch and units used by the driver |
| Structure | UDT / Struct | Many | Better handled as a structured tag than as many separate tags |

#### Byte and Word Order

For 32-bit and larger values transmitted through 16-bit registers, the following layouts occur, where each letter represents a byte of the 32-bit value from most to least significant:

| Layout | Register 1 | Register 2 | Description |
| --- | --- | --- | --- |
| ABCD | AB | CD | Big-endian words, big-endian bytes |
| CDAB | CD | AB | Word-swapped |
| BADC | BA | DC | Byte-swapped |
| DCBA | DC | BA | Fully reversed |

If a REAL value displays as an implausible number such as 1.4e-38 or 3.2e+30, a word or byte order mismatch is a leading suspect.

---

### Scaling and Engineering Units

Analog inputs reach the PLC as raw counts. Scaling can occur in the PLC program, in the HMI tag configuration, or in both. Choose exactly one location per signal to avoid double scaling.

The linear scaling relationship is:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}\left(EU_{max} - EU_{min}\right)$$

where $Raw$ is the unscaled value, $Raw_{min}$ and $Raw_{max}$ are the raw range endpoints, and $EU_{min}$ and $EU_{max}$ are the engineering unit endpoints.

**Example**

A level transmitter measures 0 to 5.0 m and arrives as a raw analog value with a nominal range of 0 to 27648 (a common nominal range for standard analog modules in some Siemens families; confirm for your hardware). The HMI tag uses linear scaling with $Raw_{min}=0$, $Raw_{max}=27648$, $EU_{min}=0$, and $EU_{max}=5.0$.

For a raw value of 13824:

$$EU = 0 + \frac{13824 - 0}{27648 - 0}(5.0 - 0) = 2.5$$

**Output**

```text
Raw = 13824  ->  Level = 2.50 m
Raw = 6912   ->  Level = 1.25 m
Raw = 27648  ->  Level = 5.00 m
```

#### Inverse Scaling for Writes

A setpoint entered in engineering units must be converted back to raw units before being written, if scaling is applied in the HMI:

$$Raw = Raw_{min} + \frac{EU - EU_{min}}{EU_{max} - EU_{min}}\left(Raw_{max} - Raw_{min}\right)$$

#### Where to Scale

| Location | Advantages | Disadvantages |
| --- | --- | --- |
| In the PLC | Single source of truth; all clients (HMI, historian, SCADA) see engineering units | Requires PLC program changes for ranges |
| In the HMI tag | Quick to configure; no PLC change | Each client must replicate scaling; easy to desynchronize |

A widely used practice is to scale in the PLC and expose engineering-unit REAL values to all consumers.

---

### Update Rates, Scan Classes, and Polling

Tags are read either by *polling* (the HMI periodically requests values) or by *subscription* (the server pushes changes). Many protocols are polling-based, while OPC UA supports monitored items with sampling and publishing intervals.

#### Scan Class Strategy

| Class | Typical rate | Suitable for |
| --- | --- | --- |
| Fast | 100–250 ms | Active motion, rapidly changing operator feedback |
| Normal | 500 ms–1 s | General process values on the visible screen |
| Slow | 5–60 s | Totals, configuration data, rarely changing statuses |
| On demand / on screen | Only while the tag is displayed | Detail pages, faceplates, diagnostics |

Typical rates are guidelines. Choose them based on the process dynamics and network capacity. [Inference]

#### Block Read Optimization

Drivers can often combine contiguous addresses into a single request. Scattered addresses cause many small requests.

**Example**

A Modbus TCP device allows up to 125 holding registers per read. The HMI needs 500 registers.

- *Contiguous layout*: $\lceil 500/125 \rceil = 4$ requests.
- *Scattered layout* (each register separate): 500 requests.

If each request-response exchange takes about 10 ms, the total cycle time is approximately:

$$T_{cycle} \approx N_{requests} \times t_{request}$$

**Output**

```text
Contiguous: 4   x 10 ms =   40 ms per full refresh
Scattered : 500 x 10 ms = 5000 ms per full refresh
```

This is a simplified model. Real timing depends on device response time, network latency, driver pipelining, and other clients. Actual behavior may vary.

**Key Points**

- Group data the HMI needs into contiguous blocks or structures in the PLC (for example, a dedicated "HMI interface" data block).
- Avoid polling tags that are not currently displayed, unless they feed alarms or trends.
- Excessively fast scan rates can saturate a PLC's communication processing, extending its scan time in some designs.

---

### Data Binding

#### Binding Concept

A binding connects a source (tag or expression) to a *target property* of a screen object.

```text
Source (tag / expression)  --->  Object property
Tank1.Level (REAL)         --->  BarGraph.Value
Pump1.Running (BOOL)       --->  PumpIcon.FillColor (via color map)
Alarm.Active (BOOL)        --->  Banner.Visible
Setpoint.Value (REAL)      <-->  NumericInput.Value
```

#### Binding Types

| Binding type | Direction | Example |
| --- | --- | --- |
| Value (display) | Tag → object | Numeric field shows `Tank1.Level` |
| Appearance / animation | Tag → object | Fill color changes with a state tag |
| Visibility / enable | Tag → object | Button disabled unless `Mode.Auto` is true |
| Position / size / rotation | Tag → object | Gauge needle angle follows a scaled value |
| Text / state lookup | Tag → object | Integer state `2` maps to the text "Running" |
| Input (write) | Object → tag | Operator enters a setpoint |
| Command (event) | Object → tag | Button press sets, resets, toggles, or pulses a bit |
| Two-way | Both | Slider or numeric input that displays and edits the same tag |
| Expression | Multiple tags → object | `Tank1.Level / Tank1.Capacity * 100` drives a percent display |
| Indirect / parameterized | Parameter → tag name → object | One faceplate reused for many pumps |

#### Expression Bindings

An expression combines tags and operators or functions before the result reaches the property. Examples (generic notation, syntax varies by product):

```text
// Percent full, guarded against division by zero
IF(Tank1.Capacity > 0, Tank1.Level / Tank1.Capacity * 100, 0)

// Combined health indicator
Pump1.Fault OR Pump1.CommLoss OR NOT Pump1.Ready

// State text lookup
CHOOSE(Pump1.State, "Stopped", "Starting", "Running", "Fault")
```

Heavy expressions evaluated at fast refresh rates can burden the HMI runtime. Pre-computing complex values in the PLC is often more efficient.

#### State-to-Appearance Mapping

| `Pump1.State` | Text | Fill color | Blink |
| --- | --- | --- | --- |
| 0 | Stopped | Gray | No |
| 1 | Starting | Yellow | Yes |
| 2 | Running | Green | No |
| 3 | Fault | Red | Yes |

Combine color with text or shape so that information is not conveyed by color alone. This supports operators with color vision deficiency and aligns with common high-performance HMI practice.

---

### Writing Values to the PLC

Writes are riskier than reads because they change machine state. Design them deliberately.

#### Command Patterns

| Pattern | Behavior | Typical use | Risk |
| --- | --- | --- | --- |
| Set bit while pressed (momentary) | Bit is TRUE only during touch | Jog buttons | Lost release event on communication loss can leave the bit TRUE |
| Set / reset | Separate buttons for each action | Start/stop commands | Race conditions if used without PLC interlocks |
| Toggle | Inverts the current value | Mode switch | The HMI value may be stale when toggling |
| Pulse command (PLC-consumed) | HMI sets a bit, the PLC acts and clears it | Start, acknowledge, reset | Requires PLC logic to clear and confirm |
| Value entry | Numeric or text input written on confirmation | Setpoints, recipes | Needs range checking and confirmation |

**Key Points**

- Never rely on the HMI alone for safety. Safety functions belong in safety-rated hardware and logic. Treat the HMI as a request source.
- Always validate writes in the PLC (range check, interlocks, mode permissions), even if the HMI also validates.
- Use a status or acknowledgment tag that the PLC drives back so the HMI shows what actually happened, not what was requested.

#### PLC-Side Handshake Example

The HMI writes a command bit and the PLC consumes it. This is IEC 61131-3 Structured Text.

```iecst
// HMI interface
VAR
    HMI_Cmd_Start  : BOOL;   // written by HMI
    HMI_Cmd_Stop   : BOOL;   // written by HMI
    Sts_Running    : BOOL;   // read by HMI
    Sts_Rejected   : BOOL;   // read by HMI, indicates refused command
    Fault_Active   : BOOL;
    Motor_Run      : BOOL;
END_VAR

// Stop has priority and always acts
IF HMI_Cmd_Stop THEN
    Motor_Run := FALSE;
    HMI_Cmd_Stop := FALSE;      // PLC consumes the command
END_IF;

// Start is conditional
IF HMI_Cmd_Start THEN
    IF NOT Fault_Active AND NOT HMI_Cmd_Stop THEN
        Motor_Run := TRUE;
        Sts_Rejected := FALSE;
    ELSE
        Sts_Rejected := TRUE;   // HMI shows "start refused"
    END_IF;
    HMI_Cmd_Start := FALSE;     // PLC consumes the command
END_IF;

Sts_Running := Motor_Run;
```

The HMI binds a lamp to `Sts_Running` and a message to `Sts_Rejected`. It does not assume success from the button press.

#### Write Sequence

```mermaid
sequenceDiagram
    participant Op as Operator
    participant HMI as HMI Runtime
    participant Drv as Driver
    participant PLC as PLC Program
    Op->>HMI: Press Start button
    HMI->>HMI: Check user permission and screen state
    HMI->>Drv: Write HMI_Cmd_Start = TRUE
    Drv->>PLC: Protocol write request
    PLC-->>Drv: Write acknowledgment
    PLC->>PLC: Evaluate interlocks in scan cycle
    alt Interlocks satisfied
        PLC->>PLC: Motor_Run = TRUE, clear command bit
        PLC-->>HMI: Sts_Running = TRUE (next poll)
    else Interlocks not satisfied
        PLC->>PLC: Sts_Rejected = TRUE, clear command bit
        PLC-->>HMI: Sts_Rejected = TRUE (next poll)
    end
    HMI-->>Op: Display updated state
```

---

### Quality, Timestamps, and Stale Data

Every external tag value has an associated validity. Operators must be able to tell a live value from a frozen or invalid one.

| Concept | Description |
| --- | --- |
| Quality | Indicator of trustworthiness: *Good*, *Uncertain*, or *Bad* (OPC convention, with differing numeric encodings in OPC DA and OPC UA) |
| Timestamp | Time the value was sampled by the source or received by the client |
| Stale data | Last known value retained after the source stops updating |

OPC DA commonly encodes quality in the upper bits of a quality word, with values such as 0xC0 for Good, 0x40 for Uncertain, and 0x00 for Bad. OPC UA uses a status code, where codes beginning with 0x80 are Bad. Verify against your platform.

#### Handling Bad Quality in Bindings

| Approach | Description |
| --- | --- |
| Quality overlay | Show a standard indicator (for example a gray hatched box or an X) over any object whose tags are Bad |
| Value masking | Display dashes or hash symbols in place of numbers when quality is Bad |
| Alarm on comm loss | Raise an alarm tied to connection status or a PLC heartbeat tag |
| PLC watchdog | The PLC increments a counter each scan; the HMI detects when it stops changing |

A tag value that continues to show the last good number after communication loss is dangerous because it looks valid. Design for an explicit failure presentation.

---

### Structured Tags, UDTs, and Reusable Faceplates

Rather than binding dozens of loose tags per device, group related data in a structure (User-Defined Type, UDT) in the PLC and mirror it in the HMI.

**Example**

PLC-side structure (conceptual):

```text
UDT_Pump
  Cmd_Start    : BOOL
  Cmd_Stop     : BOOL
  Sts_Running  : BOOL
  Sts_Fault    : BOOL
  Speed_SP     : REAL
  Speed_PV     : REAL
  Hours        : DINT
```

Instances: `Pump01`, `Pump02`, `Pump03`.

An HMI faceplate is defined once and bound relative to a parameter:

```text
Faceplate parameter:  Instance = "Pump01"

Bindings inside the faceplate:
  Lamp.State      <- {Instance}.Sts_Running
  Fault.Visible   <- {Instance}.Sts_Fault
  SpeedField.Val  <- {Instance}.Speed_PV
  SetpointField   <-> {Instance}.Speed_SP
  StartButton     -> {Instance}.Cmd_Start (pulse)
```

Opening the faceplate with `Instance = "Pump02"` rebinds every property to `Pump02` without duplicating screen design. Many platforms support this through indirect tags, parameters, or faceplate interfaces. Notation differs between products, for example numbered parameters such as `#1` in some products and `{1}` placeholders in others.

**Benefits**

| Benefit | Explanation |
| --- | --- |
| Consistency | Every pump looks and behaves the same |
| Maintenance | Change the faceplate once, and all instances update |
| Scalability | Adding Pump04 requires only a new instance |
| Fewer errors | Reduced manual address entry |

---

### Alarm and Trend Binding

Tags also feed other HMI subsystems:

| Subsystem | Binding behavior |
| --- | --- |
| Alarm | A trigger tag (a bit, or an analog tag with limits) defines the alarm condition. Alarms may be evaluated in the HMI or in the PLC. |
| Trend / history | A tag is logged at an interval or on change, optionally with compression |
| Recipe | A set of tags is written as a group from stored data |
| Report / audit | Operator writes are logged with user, time, old value, and new value |

#### Where to Generate Alarms

| Location | Advantages | Disadvantages |
| --- | --- | --- |
| PLC-generated (bit per alarm or alarm function blocks) | Detected at PLC scan speed; independent of HMI uptime; consistent across clients | Requires PLC programming and a mapping to HMI alarm text |
| HMI-generated (limit-based) | Quick setup; no PLC change | Depends on HMI polling rate and uptime; events between polls can be missed |

#### Deadband and Change Reporting

To limit noise and traffic, a tag can apply an *absolute deadband* $DB$: a new value is accepted only if

$$\left|x_{new} - x_{last}\right| \ge DB$$

Deadband reduces trend and network load but hides small variations. Set it below the smallest change that matters to the process.

---

### Security and Access Control

| Mechanism | Purpose |
| --- | --- |
| User groups and security levels | Restrict which users may write specific tags or open specific screens |
| Per-tag write permission | Prevent accidental or unauthorized changes |
| Confirmation dialogs | Reduce accidental commands |
| Audit trail | Record writes for traceability and regulated industries |
| Transport security | Encrypt and authenticate (for example OPC UA SignAndEncrypt mode with trusted certificates) |
| Network segmentation | Limit which hosts can talk to the PLC |
| PLC-side protection | Restrict external writes to designated "HMI interface" memory |

Many legacy protocols (including standard Modbus) provide no authentication or encryption. Treat networks carrying them as trusted zones and protect them at the network level.

---

### Naming and Organization Conventions

A consistent naming scheme speeds engineering and troubleshooting.

| Element | Convention example |
| --- | --- |
| Hierarchy | `Area.Unit.Device.Attribute` such as `Mixing.Tank1.LT101.PV` |
| Prefixes | `Cmd_` for commands, `Sts_` for status, `SP_` for setpoints, `PV_` for process values |
| Case and characters | Letters, digits, and underscores only; avoid spaces and special characters |
| Units | Document engineering units in a tag attribute, not in the name (or use a consistent suffix) |
| Folders | Group by area, equipment, or function |
| Descriptions | Provide descriptions that populate alarm and trend text |

---

### Vendor-Illustrative Examples

The following illustrate how the same concepts appear in different engineering environments. Menu names, syntax, and defaults vary by product and version, so verify against current documentation.

#### Siemens TIA Portal (Comfort/Unified-style panels)

| Step | Action |
| --- | --- |
| 1 | Define a connection to the controller in the HMI project's *Connections* editor |
| 2 | Create an HMI tag, set its connection, and select the PLC tag symbolically (preferred) or enter an absolute address |
| 3 | Set the acquisition cycle |
| 4 | Bind a screen object property to the HMI tag via the object's *Properties* or *Animations* configuration |

Symbolic access commonly requires the PLC data block to use optimized access. Absolute addressing requires standard (non-optimized) access. Details depend on CPU family and software version.

#### Rockwell FactoryTalk View

Tags are referenced with a *direct reference* that includes a data server shortcut:

```text
{[PLC1]Tank1_Level}
```

Here `PLC1` is a configured shortcut to the controller's data server, and `Tank1_Level` is the controller tag. Direct references can be used in object connections, expressions, and animations. Parameter files and numbered parameters (such as `#1`) allow a single display to be reused for multiple device instances.

#### Inductive Automation Ignition

Tags live in a tag provider and are addressed by path:

```text
[default]Mixing/Tank1/Level
```

In Perspective, a view parameter can be combined with an indirect tag binding so one view displays any selected instance. Expression bindings reference tags in curly braces:

```text
{[default]Mixing/Tank1/Level} / {[default]Mixing/Tank1/Capacity} * 100
```

---

### Design Workflow

```mermaid
flowchart TD
    A[Define PLC HMI interface: tags, UDTs, units] --> B[Create connection: driver, address, timeouts]
    B --> C[Import or define HMI tags: type, address, scaling, scan class]
    C --> D[Verify read values against PLC online data]
    D --> E{Values correct?}
    E -- No --> F[Check address, data type, word order, scaling]
    F --> D
    E -- Yes --> G[Bind objects: display, animation, commands]
    G --> H[Add quality handling and comm-loss indication]
    H --> I[Test writes: limits, permissions, PLC interlocks]
    I --> J[Review scan classes and network load]
    J --> K[Commission and document tag list]
```

---

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| All tags show bad quality or no data | Connection down, wrong IP or port, firewall, PLC in a state that blocks access, driver not enabled in the PLC | Ping the PLC; verify the connection settings and status tag; confirm the PLC has the matching communication feature enabled |
| One tag shows an unrealistic value (huge, tiny, or NaN) | Data type mismatch, word or byte order mismatch | Compare the tag type with the PLC variable; test alternate word orders |
| Value is offset by one register | 0-based vs 1-based addressing confusion | Check the driver's addressing convention |
| Value is correct in the PLC but wrong on screen by a constant factor | Double scaling, or scaling configured in the wrong place | Check both the PLC logic and the HMI tag scaling |
| Value updates slowly or in bursts | Too many scattered requests, scan class too slow, PLC communication load | Review block grouping and scan rates; examine driver diagnostics |
| Symbolic tag not found after PLC change | Variable renamed or moved; stale tag import | Re-import or refresh tags; verify names and scope |
| Write appears successful but value reverts | PLC logic overwrites the variable each scan; write to an input image; wrong memory area | Inspect PLC code for the writer; write to a dedicated HMI command tag |
| Button works intermittently | Momentary bit is lost when comm drops or the scan misses a short pulse | Use PLC-consumed command bits with acknowledgment |
| Operator cannot write a value | Security level too low, tag marked read-only, object input disabled | Check user rights, tag access mode, and the object's enable binding |
| Display freezes without an alarm | No stale-data detection | Add quality overlay and a heartbeat watchdog |

---

### Best Practices

- Define a dedicated HMI interface in the PLC with grouped, documented, contiguous data, and avoid binding directly to internal logic variables.
- Scale in one place, preferably the PLC, and document engineering units.
- Use structured tags and reusable faceplates for repeated equipment.
- Make operator commands PLC-consumed with status feedback, and never assume that a write has taken effect.
- Show communication and data quality visibly, and design explicit behavior for loss of communication.
- Validate all writes in the PLC even when the HMI restricts input.
- Set scan classes by process need, and prefer subscriptions or on-screen-only polling where supported.
- Keep naming consistent, and maintain the tag list as controlled documentation.
- Test with the actual PLC, or a faithful simulation, before deployment, including failure scenarios such as cable removal and PLC stop mode.
- Avoid overly complex expressions in bindings; compute heavy logic in the PLC.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Binding every object to its own absolute address | Fragile project and slow polling |
| Relying on HMI-only interlocks | Unsafe or inconsistent behavior from other clients |
| Ignoring quality | Operators act on stale data |
| Mixing signed and unsigned interpretations | Negative or wrapped values |
| Using internal tags for values that must survive a restart without enabling persistence | Loss of operator settings |
| Allowing multiple writers to the same PLC variable | Conflicting commands |
| Unversioned tag imports | Silent breakage after PLC edits |

---

### Commissioning Checklist

| Item | Verified |
| --- | --- |
| Connection parameters and status indicator operational | ☐ |
| Every tag's data type matches the PLC variable | ☐ |
| Word and byte order confirmed for 32-bit and larger values | ☐ |
| Scaling checked at minimum, midpoint, and maximum | ☐ |
| Read-only and read/write access modes confirmed | ☐ |
| Command patterns tested, including the rejection path | ☐ |
| Security levels and audit logging tested | ☐ |
| Behavior on connection loss and recovery tested | ☐ |
| Scan rates and network load reviewed | ☐ |
| Tag list and bindings documented | ☐ |

**Conclusion**

Tag connections establish *where* data comes from and *how* it is transported. Data binding determines *how* that data is presented and manipulated on screen. Reliable HMI behavior depends on correct addressing and data types, clear scaling responsibility, efficient scan and grouping strategies, visible quality handling, and disciplined write patterns that treat the PLC as the authority. Structured tags and reusable faceplates make these practices scalable across large projects.

**Related Topics**

- OPC UA information modeling and subscriptions
- Modbus register mapping and word-order handling
- User-Defined Types (UDTs) and Add-On Instructions (AOIs) for HMI interfaces
- Faceplate design and parameterized screens
- Alarm management (ISA-18.2 concepts) and alarm priority design
- High-performance HMI design principles
- Data logging, trending, and historian integration
- Recipe management and batch data transfer
- HMI security, user authentication, and audit trails
- Network diagnostics and communication load analysis
- Redundant PLC and HMI communication strategies
- HMI simulation and offline testing methods