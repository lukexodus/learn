## HMI software and tag database configuration


### Overview

HMI software is the engineering and runtime environment that turns raw PLC data into operator screens, alarms, trends, and control actions. At the center of that software is the **tag database**, a structured list of named data points, each mapped to a PLC address or an internal value. Every screen object (a numeric display, a button, a trend pen, an alarm trigger) binds to a tag rather than to a raw memory address. Correct tag configuration determines whether the HMI shows accurate values, responds quickly, and remains maintainable across years of plant changes.

An HMI software package has two parts:

| Part | Function |
| --- | --- |
| Engineering (development) environment | PC application used to build the project: screens, tags, alarms, scripts, users, recipes, drivers |
| Runtime | Executes the project on the target device (panel, industrial PC, or server), polls the PLC, updates screens, logs data |

**Key Points**

- A tag is an abstraction layer. It hides the PLC address, data type, scaling, and access method behind a meaningful name.
- Tag design affects communication load, alarm behavior, historian storage, and the effort to modify the system later.
- Terminology varies by vendor. The same concepts appear as tags, variables, points, or items depending on the platform.

### Project Architecture

```mermaid
flowchart LR
    PLC[PLC Memory: I/O, DBs, Registers] --> DRV[Communication Driver / Connection]
    DRV --> TAGDB[(Tag Database)]
    TAGDB --> SCR[Screens and Faceplates]
    TAGDB --> ALM[Alarm Engine]
    TAGDB --> LOG[Data Logger / Historian]
    TAGDB --> SCRIPT[Scripts and Events]
    TAGDB --> RCP[Recipes]
    USR[User Security] --> SCR
    SCR --> OP[Operator Input]
    OP --> TAGDB
    TAGDB --> DRV
```

The tag database sits between the drivers and every runtime feature. Reads flow from the PLC upward, and operator writes flow back down through the same path.

### Communication Drivers and Connections

Before tags can be created, the HMI needs a connection (also called a driver, channel, or device) to each PLC.

#### Connection Parameters

| Parameter | Description | Example |
| --- | --- | --- |
| Protocol/driver | Communication protocol used | EtherNet/IP, PROFINET, Modbus TCP, S7, OPC UA |
| Address | Network identity of the PLC | IP address, station number, slot |
| Port | Transport port | 502 for Modbus TCP, 4840 commonly used for OPC UA |
| Timeout and retries | Time before a request is considered failed | Vendor default, tuned to network quality |
| Polling/scan rate | How often the HMI requests data | 100 ms to 1000 ms typical |
| Byte and word order | Multi-register data ordering | Big-endian, word-swapped |

**Note:** Default ports, driver names, and parameters depend on the vendor and firmware version. Confirm them against the device documentation.

#### Choosing a Protocol

| Protocol | Data model | Typical use |
| --- | --- | --- |
| Modbus TCP/RTU | Flat registers and coils, no native names | Simple devices, third-party equipment |
| EtherNet/IP (CIP) | Symbolic tags or assembly instances | Allen-Bradley/Rockwell systems |
| PROFINET / S7 | Data blocks and absolute or symbolic addresses | Siemens systems |
| OPC UA | Browsable, typed node hierarchy with security | Multi-vendor integration |
| Vendor-native drivers | Optimized for a specific PLC family | Machine-level panels |

### Tag Fundamentals

#### Tag Types

| Tag type | Source | Description |
| --- | --- | --- |
| External (direct, I/O) tag | PLC or device | Value read from and written to a PLC address |
| Internal (memory, local) tag | HMI only | Value exists only in the HMI runtime, used for screen navigation, temporary values, and flags |
| Calculated (expression) tag | HMI runtime | Value derived from other tags by an expression |
| System tag | Runtime | Built-in values such as date, time, current user, or connection status |
| Structured (UDT/object) tag | PLC or HMI | Group of related members under one name |

#### Data Types

| Data type | Typical size | Range (typical) | Use |
| --- | --- | --- | --- |
| Bool/Bit | 1 bit | 0 or 1 | Status, commands |
| Int8 / SInt | 8 bits | -128 to 127 | Small counters |
| Int16 / Int | 16 bits | -32,768 to 32,767 | Raw analog counts |
| UInt16 / Word | 16 bits | 0 to 65,535 | Status words, registers |
| Int32 / DInt | 32 bits | -2,147,483,648 to 2,147,483,647 | Totals, counters |
| Real / Float32 | 32 bits | IEEE 754 single precision | Engineering values |
| LReal / Float64 | 64 bits | IEEE 754 double precision | High-precision values |
| String | Variable | Character sequences | Messages, names |
| Date/Time | Varies | Vendor-specific | Timestamps |

The HMI tag data type must match the PLC data type and byte layout. A mismatch, such as reading a 32-bit float as two 16-bit integers with the wrong word order, yields wrong values without any error message.

### Tag Attributes

Each tag carries attributes that control its behavior.

| Attribute | Purpose |
| --- | --- |
| Name | Unique identifier used in screens and scripts |
| Description | Human-readable purpose, often displayed in alarms |
| Data type | Interpretation of the raw value |
| Address / path | PLC location or symbolic path |
| Access mode | Read-only, write-only, or read/write |
| Scan class / update rate | How often the value is refreshed |
| Scaling | Conversion from raw counts to engineering units |
| Engineering units | Display units such as °C, bar, L/min |
| Limits | Minimum and maximum permitted values |
| Alarm configuration | Thresholds, priority, deadband, delay |
| Logging configuration | Whether and how the value is archived |
| Security | Permission or user group required to write |
| Default/initial value | Value at runtime start (internal tags) |

### Scaling and Engineering Units

Analog inputs arrive from the PLC as raw integer counts. The tag scales those counts into engineering units using linear interpolation:

$$EU = EU_{min} + \frac{(Raw - Raw_{min})}{(Raw_{max} - Raw_{min})} \times (EU_{max} - EU_{min})$$

For a 4-20 mA pressure transmitter spanning 0 to 10 bar, scaled by the PLC analog input card to 0 to 27648 counts (a range used by some PLC families; other families use different count ranges), a raw value of 13824 gives:

$$EU = 0 + \frac{13824 - 0}{27648 - 0} \times (10 - 0) = 5.0\ \text{bar}$$

**Example** (scaling function for verification or scripted tags):

```python
def scale(raw, raw_min, raw_max, eu_min, eu_max):
    """Linear scaling from raw counts to engineering units."""
    if raw_max == raw_min:
        raise ValueError("raw_max and raw_min must differ")
    return eu_min + (raw - raw_min) / (raw_max - raw_min) * (eu_max - eu_min)

print(scale(13824, 0, 27648, 0.0, 10.0))
```

**Output**

```text
5.0
```

**Key Points**

- Decide where scaling happens, either in the PLC or in the HMI, and apply it in only one place. Scaling in both places produces incorrect values.
- Scaling in the PLC keeps all clients (HMI, historian, SCADA) consistent. Scaling in the HMI keeps the PLC program simpler.
- For write tags, the inverse scaling must be applied, and limits should be enforced to prevent out-of-range setpoints.

### Addressing Methods

| Method | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Absolute (direct) addressing | Uses memory location, such as a register number or byte offset | Works with any device | Fragile when PLC memory changes, hard to read |
| Symbolic addressing | Uses PLC variable names | Readable, resilient to layout changes | Requires tag import or browse support, name changes break links |
| Structured (UDT) addressing | Uses a whole structure with members | Consistent, scalable, template-friendly | Requires compatible PLC data structures |
| Browse/import | Imports tags from the PLC project or by online browsing | Fast, reduces typos | Import quality depends on the PLC program's naming |

**Example** (generic address patterns; syntax varies by vendor):

```text
Modbus holding register 40001 (2 registers, Float32)  -> Tank1_Level
Symbolic tag path:  Program:Main.Pump1.Speed_SP       -> Pump1_Speed_SP
Data block access:  DB10.DBD4 (Real)                  -> Line2_Temp
OPC UA node:        ns=2;s=Line1.Mixer.Speed          -> Mixer_Speed
```

### Naming Conventions and Organization

A consistent naming standard makes a database with thousands of tags navigable.

#### Recommended Structure

Use a hierarchical, delimiter-based name, such as:

```text
<Area>_<Equipment>_<Signal>
Example: Mix01_Pump02_RunCmd
```

| Rule | Reason |
| --- | --- |
| Use a fixed case style (for example, PascalCase) | Predictable search and sorting |
| Avoid spaces and special characters | Many runtimes and scripts restrict them |
| Keep names within the platform's length limit | Some platforms truncate or reject long names |
| Include equipment identifiers matching P&IDs | Traceability to plant documentation |
| Suffix by role (`_PV`, `_SP`, `_Cmd`, `_Sts`, `_Alm`) | Immediate clarity on function |
| Keep names identical between PLC and HMI where possible | Simplifies import and troubleshooting |

#### Folder and Group Structure

Organize tags into folders by area, equipment, or function. Folders also enable bulk operations, such as applying a scan rate or alarm template to a whole group.

### Structured Tags, UDTs, and Templates

When many devices share the same layout (for example, 40 identical motors), define the structure once and instantiate it many times.

**Example** (motor structure and its members):

```text
UDT: Motor
  Cmd_Start   : Bool   (write)
  Cmd_Stop    : Bool   (write)
  Sts_Running : Bool   (read)
  Sts_Fault   : Bool   (read)
  Speed_PV    : Real   (read, unit: rpm)
  Speed_SP    : Real   (write, limits: 0 - 1800)
```

Instances such as `Conveyor01` and `Conveyor02` then inherit every member. Combined with a screen faceplate (a reusable popup or object bound to the structure), one design serves all instances. If a member is added to the definition, all instances update.

**Key Points**

- Templates reduce configuration errors and speed up project changes.
- Changing a type definition after many instances exist can have wide effects. Behavior varies by platform, so test on a copy of the project first.
- Where the PLC has a matching UDT, importing it keeps names and layout synchronized.

### Update Rates and Communication Performance

The HMI runtime requests values from the PLC in blocks. Efficient tag design reduces the number of requests.

#### Factors Affecting Performance

| Factor | Effect |
| --- | --- |
| Number of tags polled | More tags mean longer scan cycles |
| Update rate | Faster rates increase network and CPU load |
| Address contiguity | Contiguous addresses can be read in a single block request |
| Tags on visible screens only | Some runtimes poll only tags currently in use, others poll all |
| Connection count | Each PLC connection consumes resources on both ends |
| PLC request limits | PLCs limit simultaneous connections and request sizes |

A rough estimate of the polling cycle time:

$$T_{cycle} \approx N_{requests} \times T_{request}$$

where $N_{requests}$ is the number of block reads per cycle and $T_{request}$ is the average round-trip time per request. [Inference: real behavior also includes driver overhead, PLC response time, and network conditions, so measure on the actual system.]

#### Practical Tuning

1. Assign scan classes: fast (100-250 ms) for operator-critical values, medium (500 ms-1 s) for general status, slow (5-60 s) for temperatures and levels that change gradually.
2. Group related tags in contiguous PLC memory so the driver can read them in one block.
3. Avoid polling tags that are not displayed or logged, where the platform allows on-demand polling.
4. Keep event-like signals (alarms, commands) in the PLC as latched bits so a slow poll does not miss short pulses.
5. Monitor connection statistics, such as response time and error counts, during commissioning.

### Alarm Configuration on Tags

Alarms can be defined per tag, either as discrete (bit-triggered) or analog (limit-triggered).

| Analog alarm level | Typical meaning |
| --- | --- |
| Low-low (LL) | Critical low condition |
| Low (L) | Warning low condition |
| High (H) | Warning high condition |
| High-high (HH) | Critical high condition |
| Rate of change | Value changing too fast |
| Deviation | PV departing from SP |

Parameters to set on each alarm:

- **Limit or trigger condition**
- **Priority/severity** (for example, critical, high, medium, low)
- **Deadband (hysteresis)**, which prevents chatter when a value hovers near a limit
- **On-delay**, which requires the condition to persist before the alarm activates
- **Message text**, including tag description and actionable information
- **Acknowledgement requirement**

Deadband example: with a high limit of 80 °C and a deadband of 2 °C, the alarm activates above 80 °C and clears only below 78 °C.

Alarm philosophy, including rationalization and priority distribution, should follow a recognized standard such as ISA-18.2 or IEC 62682 where the site requires it.

### Data Logging and Trending

Tags can be archived for trends, reports, and diagnostics.

| Setting | Description |
| --- | --- |
| Logging trigger | Cyclic (fixed interval), on change, or on event |
| Deadband/compression | Record only when the value moves by more than a threshold |
| Storage target | Local file, database, historian server |
| Retention | How long data is kept and how it is rolled over |
| Timestamp source | HMI clock or PLC clock |

**Key Points**

- Logging every tag at fast rates consumes storage quickly and can slow the runtime. Log only what is needed.
- On-change logging with a deadband reduces volume for slowly varying signals.
- Using the PLC's timestamp for events gives more precise sequence-of-events data than the HMI's polling time. Support depends on the PLC and driver.

### User Security and Tag Permissions

Write access to tags should follow a role-based model.

| Role | Typical rights |
| --- | --- |
| Operator | Start/stop, setpoint changes within limits, alarm acknowledgment |
| Supervisor | Operator rights plus recipe management and limit changes |
| Maintenance | Manual mode, forcing, calibration values |
| Engineer/Administrator | Configuration, user management, screen editing |

Best practices:

1. Restrict critical write tags to authorized groups.
2. Enforce minimum and maximum limits on all setpoints.
3. Enable an audit trail (who changed what, when) for regulated or safety-relevant processes.
4. Use individual accounts rather than shared logins.
5. Set automatic logout timers for unattended stations.

### Screen-to-Tag Binding

Screen objects link to tags through animations or properties.

| Screen object | Bound to | Behavior |
| --- | --- | --- |
| Numeric display | Real/Int tag | Shows scaled value |
| Numeric input | Setpoint tag | Writes the value with limit checking |
| Push button | Bool tag | Set, reset, momentary, or toggle action |
| Indicator lamp | Bool or word tag | Color or visibility changes with state |
| Bar graph / gauge | Analog tag | Fill or needle follows value |
| Trend | Logged tag(s) | Plots history and live data |
| Alarm viewer | Alarm database | Lists active and historical alarms |

Button actions have important design implications. A momentary command should be written as a pulse or held bit and reset by the PLC logic where possible. Relying on the HMI to set and later clear a bit can leave a command stuck if communication drops.

### Scripting and Events

Most platforms provide scripting for logic that does not belong in the PLC, such as screen navigation, data formatting, and report generation.

**Example** (generic pseudocode for a tag change event; syntax depends on the platform):

```python
# Pseudocode: runs when Tank1_Level changes
def on_tank_level_change(new_value):
    if new_value > 90.0:
        set_tag("Tank1_HighLevelBanner_Visible", True)
    else:
        set_tag("Tank1_HighLevelBanner_Visible", False)
```

**Key Points**

- Keep control logic and interlocks in the PLC. HMI scripts should not be the only protection for any safety- or process-critical function.
- Long-running or blocking scripts can freeze the user interface. Follow the platform's guidance on threading and execution time.

### Recipes and Data Sets

A recipe is a named collection of tag values, such as setpoints for a particular product, that can be saved and loaded as a group.

| Step | Description |
| --- | --- |
| Define the recipe structure | Choose tags that make up the recipe |
| Store recipe records | Save named value sets in the HMI or a database |
| Download | Write the values to the PLC |
| Upload | Read current PLC values into a recipe record |
| Validate | Check limits and confirm the PLC accepted the values |

Use a handshake (a request bit and an acknowledgment bit) so the PLC can confirm the recipe transfer completed before starting production.

### Configuration Workflow

```mermaid
flowchart TD
    A[Gather I/O list and PLC tag export] --> B[Define naming convention and folder structure]
    B --> C[Create PLC connections and verify communication]
    C --> D[Import or create tags]
    D --> E[Set data types, scaling, units, and limits]
    E --> F[Assign scan classes]
    F --> G[Configure alarms and logging]
    G --> H[Bind tags to screens and faceplates]
    H --> I[Set user security and write permissions]
    I --> J[Test in simulation or offline mode]
    J --> K[Commission with live PLC and verify values]
    K --> L[Back up project and document]
```

### Import, Export, and Bulk Editing

Large projects benefit from bulk methods rather than manual entry.

- **Import from PLC project**: many platforms can read PLC symbol tables or export files (for example, CSV or XML) directly.
- **Spreadsheet-based editing**: export the tag list to CSV, edit in bulk, and re-import. Always keep a backup of the original.
- **Generation by script**: for repetitive structures, a script can generate the tag list from a device list.

**Example** (generating a CSV tag list for repeated equipment; column names are illustrative and must be adapted to the target platform's import format):

```python
import csv

columns = ["Name", "DataType", "Address", "Access", "ScanClass", "Description"]
rows = []
for n in range(1, 5):
    base = 100 * n
    rows.append([f"Pump{n:02d}_Run_Sts", "Bool", f"DB{n}.DBX0.0", "Read", "Medium", f"Pump {n} running"])
    rows.append([f"Pump{n:02d}_Speed_PV", "Real", f"DB{n}.DBD2", "Read", "Fast", f"Pump {n} speed"])
    rows.append([f"Pump{n:02d}_Speed_SP", "Real", f"DB{n}.DBD6", "ReadWrite", "Medium", f"Pump {n} speed setpoint"])

with open("tags.csv", "w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(columns)
    writer.writerows(rows)

print(f"Wrote {len(rows)} tags")
```

**Output**

```text
Wrote 12 tags
```

### Testing and Commissioning

| Check | Method |
| --- | --- |
| Connection status | Verify each driver reports a healthy connection |
| Read accuracy | Compare HMI values with the PLC online monitor for several points |
| Write accuracy | Write test values and confirm they arrive in the PLC |
| Scaling | Inject known raw values, or use a calibrator on the loop, and compare readings at low, mid, and high points |
| Alarm behavior | Trigger each alarm and verify text, priority, deadband, and acknowledgment |
| Failure handling | Disconnect the network and confirm the HMI shows a clear communication-loss indication |
| Security | Log in with each role and confirm permissions |
| Restart behavior | Reboot the HMI and PLC and confirm tag states and logging resume correctly |

Use the HMI platform's simulator or an offline mode, where available, to test screens before connecting to live equipment. Simulator behavior may differ from real PLC communication, so live testing remains necessary.

### Common Problems and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Tag shows bad quality or stale value | Connection down, wrong address, timeout too short | Driver diagnostics, ping, address review |
| Value is wrong but plausible | Data type, byte/word order, or scaling mismatch | Compare with PLC monitor, review order settings |
| Value changes only after long delay | Slow scan class, overloaded connection | Check update rate and number of tags |
| Writes do not take effect | Read-only access, PLC logic overwriting, security permission | Review access mode and PLC program |
| Momentary button unreliable | Poll interval misses short pulse, HMI-side reset fails | Use PLC-latched or held commands |
| Alarms chatter | No deadband or on-delay | Add hysteresis and delay |
| Tags lost after import | Name collisions or mismatched symbols | Review import log and naming |
| Runtime slow with many screens | Excess polling, heavy scripts, large logs | Reduce polled tags, optimize scripts |

### Documentation and Version Control

- Keep a tag list document (or the exported CSV) under version control with the project files.
- Record the connection parameters, scan class definitions, alarm philosophy, and user roles.
- Label project versions with dates and change notes, and store a known-good backup before each modification.
- Where the platform supports text-based project formats, use standard version control tools to track changes. Binary project files usually need manual versioning.

**Conclusion**

HMI software configuration is built on the tag database. Sound results come from a consistent naming scheme, correct data types and scaling, structured tags for repeated equipment, scan classes tuned to actual need, well-designed alarms and logging, and role-based write permissions. Keeping protective logic in the PLC, testing each tag against live values, and maintaining backups and documentation make the resulting system reliable and maintainable.

**Related Topics**

- HMI screen design and ISA-101 principles
- Alarm management and rationalization (ISA-18.2, IEC 62682)
- OPC UA information modeling and browsing
- Faceplate and object library design
- Historian and data logging architecture
- HMI user management and audit trails
- PLC UDT design and HMI-PLC tag synchronization
- Recipe management and batch handling
- HMI project backup, version control, and migration