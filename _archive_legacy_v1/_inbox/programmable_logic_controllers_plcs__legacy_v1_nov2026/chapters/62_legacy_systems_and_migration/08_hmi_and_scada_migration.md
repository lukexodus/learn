## HMI and SCADA Migration


### Overview

An **HMI (Human-Machine Interface)** is the operator-facing layer for a machine or process area: graphics, controls, alarms, trends, and recipes, usually on a panel terminal or industrial PC. A **SCADA (Supervisory Control and Data Acquisition)** system is the plant-wide or multi-site supervisory layer that collects data from many controllers, presents it to operators, archives it in a historian, manages alarms, and often passes data to MES and enterprise systems.

**HMI and SCADA migration** is the planned transition of these supervisory layers from legacy products (aging operator terminals, older SCADA packages, obsolete operating systems, proprietary drivers) to current platforms, while preserving operator effectiveness, alarm integrity, data continuity, and regulatory records.

HMI and SCADA are the layers operators see and trust. They carry accumulated operator knowledge, alarm philosophy, and historical records. A migration that is technically correct but changes how operators perceive the process can create safety and productivity risks.

**Key Points**

- The supervisory layer has **six migration domains**: runtime platform (software, OS, hardware), communications (drivers, OPC), tag database, graphics and navigation, alarms and events, and data (historian, recipes, reports, audit trails).
- The migration is rarely a file conversion. Vendor import tools translate some objects (screens, tags, simple scripts) but typically leave scripting, custom controls, ActiveX or COM components, alarm logic, security models, and reports for manual rework.
- **Tag database integrity** is the backbone. Every screen object, alarm, trend, and script depends on tag names and data types, so a controlled tag map with a legacy-to-new cross-reference is the central engineering artifact.
- **Operator acceptance is a technical requirement.** Graphics, color conventions, navigation, and alarm behavior should change only deliberately, and operators should be trained and involved before cutover.
- **Alarm management** should be treated as a distinct workstream, using a recognized lifecycle (for example ISA-18.2 / IEC 62682 concepts) rather than a screen-by-screen copy.
- **Historical data and regulatory records** (batch records, audit trails, electronic signatures) may have retention and validation obligations that constrain the migration approach.
- **Cybersecurity** is a major driver. Legacy supervisory systems often run on unsupported operating systems, use DCOM-based communications, and have weak authentication.
- Product capabilities, import tool coverage, licensing, and supported operating systems vary by vendor and version. Verify against current vendor documentation.

### Drivers for Migration

| Driver | Description |
| --- | --- |
| Unsupported operating systems | Runtime depends on an OS that no longer receives security updates |
| Hardware obsolescence | Operator terminals, industrial PCs, and servers cannot be replaced like-for-like |
| Software end of life | Vendor stops maintaining the HMI/SCADA product or its drivers |
| Controller migration | New PLCs need new drivers, tag structures, and protocols |
| Cybersecurity | Need for modern authentication, encryption, patching, and segmentation |
| Scalability | Legacy tag limits, client counts, or performance ceilings |
| Integration | Need for OPC UA, MQTT, web clients, mobile access, MES and cloud connectivity |
| Usability | Need for modern graphics, situational awareness, and alarm rationalization |
| Compliance | Audit findings on data integrity, access control, or alarm management |
| Cost and skills | Shrinking pool of engineers familiar with the legacy product |

### Architecture Landscape

#### Legacy and modern supervisory architectures

| Aspect | Typical legacy | Typical modern |
| --- | --- | --- |
| Runtime | Standalone HMI terminals, single-node SCADA | Client/server or distributed servers, thin and web clients |
| OS | Older desktop or embedded OS versions | Current supported OS, virtualization, containers (product dependent) |
| Communication | Serial drivers, vendor-specific drivers, OPC Classic (COM/DCOM) | Ethernet drivers, OPC UA, MQTT, REST interfaces |
| Data store | Local files, proprietary flat databases | Relational or time-series historians, enterprise databases |
| Redundancy | Hot standby by custom scripts or none | Built-in redundant servers and clients |
| Security | Shared logins, local accounts | Directory-integrated accounts, role-based access, audit logging |
| Configuration | Per-node project files | Centralized configuration, version control, template libraries |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img" aria-label="Supervisory Layer Architecture (svg_diagram)">
<title>Supervisory Layer Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="420" fill="#ffffff" stroke="#999999" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">Supervisory Layer Architecture (svg_diagram)</text>
<rect x="40" y="55" width="700" height="60" rx="8" fill="#e6e0f5" stroke="#5b3f9e" />
<text x="390" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Enterprise Layer</text>
<text x="390" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">MES, ERP, reporting, analytics</text>
<rect x="40" y="135" width="700" height="100" rx="8" fill="#eaf6ea" stroke="#3a7d3a" />
<text x="390" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Supervisory Layer (SCADA)</text>
<rect x="60" y="170" width="150" height="50" rx="6" fill="#ffffff" stroke="#3a7d3a" />
<text x="135" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Servers, drivers</text>
<rect x="230" y="170" width="150" height="50" rx="6" fill="#ffffff" stroke="#3a7d3a" />
<text x="305" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Historian, alarms</text>
<rect x="400" y="170" width="150" height="50" rx="6" fill="#ffffff" stroke="#3a7d3a" />
<text x="475" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Operator clients</text>
<rect x="570" y="170" width="150" height="50" rx="6" fill="#ffffff" stroke="#3a7d3a" />
<text x="645" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Web and mobile</text>
<rect x="40" y="255" width="700" height="70" rx="8" fill="#fdf1e3" stroke="#a8641a" />
<text x="390" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Control Layer</text>
<text x="390" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">PLCs, RTUs, machine HMIs, drives (Ethernet, OPC UA, legacy serial)</text>
<rect x="40" y="345" width="700" height="55" rx="8" fill="#e8f1fb" stroke="#2c5d8f" />
<text x="390" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Field Layer</text>
<text x="390" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Sensors, actuators, instruments</text>
<line x1="390" y1="345" x2="390" y2="327" stroke="#333333" stroke-width="2" marker-end="url(#hsArrow)" />
<line x1="390" y1="255" x2="390" y2="237" stroke="#333333" stroke-width="2" marker-end="url(#hsArrow)" />
<line x1="390" y1="135" x2="390" y2="117" stroke="#333333" stroke-width="2" marker-end="url(#hsArrow)" />
</svg>

### Migration Strategies

| Strategy | Description | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- | --- |
| Like-for-like platform refresh | Upgrade the same product to a current version | Lowest rework, preserves screens and scripts | May defer, not solve, obsolescence or limitations | Supported upgrade path exists |
| Vendor import and rework | Use the new product's import tool, then fix gaps | Faster than rebuild, preserves tag and screen structure | Import coverage is partial, quality of imported graphics varies | Same-vendor or supported source formats |
| Full rebuild | Re-engineer graphics, tags, alarms, and logic using modern standards | Clean architecture, opportunity for improved graphics and alarm design | Highest effort, operator retraining, longest schedule | Poor legacy quality, platform change |
| Phased (area-by-area) migration | Move one area or machine at a time while others stay on legacy | Lower risk per step, learning between phases | Coexistence of two supervisory systems, split operator view | Large plants |
| Parallel run | New system runs alongside legacy with read-only access | Strong verification, operator familiarization | Extra hardware, risk of double writes | High-criticality processes |
| Wrapper or data-bridge | Keep legacy HMI, add a data bridge (OPC, gateway) to expose its data | Fast integration | Obsolescence remains | Temporary or low-priority systems |
| Thin-client and web re-platform | Move to server-hosted clients with browser access | Centralized management and patching | Needs sound network design and security | Multi-site operations |

```mermaid
flowchart TD
    A["Supervisory system at risk"] --> B{"Same-vendor supported upgrade path?"}
    B -->|Yes| C["Like-for-like refresh with regression testing"]
    B -->|No| D{"Legacy project quality good and import tool available?"}
    D -->|Yes| E["Import, then rework gaps and standardize"]
    D -->|No| F["Full rebuild using templates and standards"]
    C --> G{"Plant can be divided into areas?"}
    E --> G
    F --> G
    G -->|Yes| H["Phased cutover by area"]
    G -->|No| I["Single cutover with parallel run"]
    H --> J["Train operators, validate, cutover"]
    I --> J
```

### Discovery and Inventory

A migration starts with a full inventory of what the supervisory layer actually does, since much of it is undocumented.

| Inventory item | What to capture |
| --- | --- |
| Hardware and OS | Node list, roles, OS versions, specs, licenses, dongles |
| Software | Product, version, installed options, add-ons, third-party components |
| Projects | Project files, backups, version history, which copy is live |
| Drivers and links | Protocols, nodes, polling rates, OPC servers, DDE, serial links |
| Tag database | Tags, types, scaling, addresses, descriptions, engineering units, limits |
| Graphics | Screens, templates, popups, symbol libraries, navigation structure |
| Alarms and events | Alarm definitions, priorities, areas, acknowledgment, shelving, annunciation |
| Scripts and logic | Embedded scripts, expressions, timers, VBA or equivalent, external executables |
| Data and historian | Archived tags, sample rates, retention, storage format, size |
| Recipes and batch data | Recipe structures, download procedures, batch records |
| Reports | Reports, schedules, destinations, templates |
| Security | Users, groups, permissions, electronic signature configuration |
| External interfaces | Database links, MES, email and SMS alarm notification, printers, ODBC |
| Custom components | ActiveX/COM controls, DLLs, custom drivers, macros |
| Operating practice | How operators actually use the system, including workarounds |

**Discovery methods**

- Export project and tag data to text or CSV for analysis. Many products provide export utilities, and the formats are product specific.
- Review communication driver configurations and controller message instructions to find every external reader and writer.
- Use authorized, passive network capture to find undocumented clients and servers.
- Walk through the operator stations with experienced operators and maintenance staff.
- Review historian tag lists to find archived values that no screen shows.
- Capture screenshots of every screen and popup as a visual baseline.
- Find hidden dependencies: scripts that write to controllers, reports that read databases, and macros that run on a schedule.

**Hidden writers** are a major risk. A tag that appears read-only on a screen may be written by a script, an OPC client, or a scheduled task.

### The Tag Database and Mapping

The tag database is the contract between controllers, screens, alarms, and historians. A controlled tag map is needed whenever controllers or protocols change.

#### Tag map template

| Field | Purpose |
| --- | --- |
| Legacy tag name | Name in the legacy HMI/SCADA |
| Legacy address | Register, file address, OPC item path |
| New tag name | Name under the new naming convention |
| New address or path | Controller tag path, OPC UA node ID, or driver address |
| Data type | Legacy and new data types |
| Scaling and units | Scale, offset, engineering unit, range |
| Direction | Read, write, or read/write |
| Writers | Every source that writes the tag |
| Alarm or trend use | Alarm, trend, history, recipe, or report references |
| Status | Mapped, verified, or open |

#### Naming conventions

Define a convention before mass conversion. A consistent hierarchical pattern such as `Area.Equipment.Signal` supports templates, search, alarm rationalization, and historian organization. Name and structure changes should be separated from the technical migration where possible: migrate with the mapped names, verify, then rename under change control, or convert once with a reviewed dictionary.

#### Scaling and type pitfalls

When a tag's data type or scaling changes, a value can be silently wrong. For a scaled-integer tag:

$$EU = \frac{raw}{S} + O$$

where $S$ is the scale divisor and $O$ is the offset. If a controller migration changes the signal from a scaled integer to a native floating-point value, applying the old scale again corrupts the reading. Decide where the conversion occurs (device, controller, or supervisory layer), document it once, and test with known values.

**Example** (hypothetical): a legacy tag holds temperature in tenths of a degree, so raw $2375$ with $S=10$ means $237.5$ degrees. The new controller publishes a float $237.5$. If the HMI still divides by $10$, it displays $23.75$ degrees, which is wrong by a factor of $10$.

#### Automating the mapping

A script can validate and transform a tag export. The following Python script reads a legacy tag CSV, applies an address-mapping CSV, and reports unmapped tags, duplicate names, and type conflicts. It is a teaching aid, and column names must be adapted to the real export format.

Legacy export `legacy_tags.csv`:

```text
name,address,type,eu_min,eu_max,description
TT101_PV,N7:10,INT,0,500,Tank 1 temperature
LT102_PV,N7:11,INT,0,5,Tank 1 level
PMP1_RUN,B3:0/0,BOOL,,,Pump 1 running
PMP1_RUN,B3:0/1,BOOL,,,Pump 1 running (duplicate name)
FT103_PV,N7:12,INT,0,100,Feed flow
```

Address map `address_map.csv`:

```text
legacy_address,new_path,new_type
N7:10,Tank1.Temp.PV,REAL
N7:11,Tank1.Level.PV,REAL
B3:0/0,Pump1.Status.Running,BOOL
```

Script `tagmap.py`:

```python
#!/usr/bin/env python3
"""Map legacy HMI tags to new controller paths and report problems.

Checks: duplicate legacy names, unmapped addresses, and data-type changes
(INT to REAL signals a scaling decision that must be made explicitly).
"""
import csv
import sys
from collections import Counter


def load_map(path):
    with open(path, newline="") as f:
        return {r["legacy_address"].strip(): r for r in csv.DictReader(f)}


def main(tags_csv, map_csv):
    amap = load_map(map_csv)
    with open(tags_csv, newline="") as f:
        tags = list(csv.DictReader(f))

    problems = []
    names = Counter(t["name"] for t in tags)
    for name, n in names.items():
        if n > 1:
            problems.append(f"duplicate legacy name: {name} ({n}x)")

    out = []
    for t in tags:
        m = amap.get(t["address"].strip())
        if m is None:
            problems.append(f"unmapped: {t['name']} at {t['address']}")
            continue
        note = ""
        if t["type"] == "INT" and m["new_type"] == "REAL":
            note = "type change INT->REAL: confirm scaling location"
            problems.append(f"{t['name']}: {note}")
        out.append((t["name"], m["new_path"], m["new_type"], note))

    print("legacy_name,new_path,new_type,note")
    for row in out:
        print(",".join(row))
    print(f"\n{len(problems)} problem(s):", file=sys.stderr)
    for p in problems:
        print("  -", p, file=sys.stderr)
    sys.exit(1 if problems else 0)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
```

**Output**

```text
legacy_name,new_path,new_type,note
TT101_PV,Tank1.Temp.PV,REAL,type change INT->REAL: confirm scaling location
LT102_PV,Tank1.Level.PV,REAL,type change INT->REAL: confirm scaling location
PMP1_RUN,Pump1.Status.Running,BOOL,
PMP1_RUN,Pump1.Status.Running,BOOL,

5 problem(s) (stderr):
  - duplicate legacy name: PMP1_RUN (2x)
  - TT101_PV: type change INT->REAL: confirm scaling location
  - LT102_PV: type change INT->REAL: confirm scaling location
  - unmapped: PMP1_RUN at B3:0/1
  - unmapped: FT103_PV at N7:12
```

The output shows why the script exists. Two tags share one name (an addressing defect that the legacy system tolerated), two tags have a type change that demands a scaling decision, and two tags have no mapping at all. Note that the first `PMP1_RUN` row is mapped but the second is not. The duplicate name makes the tag database ambiguous, so it must be resolved before conversion rather than silently carried forward.

### Communications and Driver Migration

| Legacy mechanism | Typical replacement | Considerations |
| --- | --- | --- |
| Vendor-specific serial drivers | Ethernet-based vendor drivers or OPC UA | Update rates change, addressing model changes |
| DDE | OPC UA or native drivers | DDE is obsolete and fragile. Replace rather than port |
| OPC Classic (COM/DCOM) | OPC UA | DCOM configuration and security problems are eliminated. Use a wrapper or tunneler during transition |
| Proprietary SCADA-to-PLC drivers | Native drivers for the new controller family or OPC UA servers | Tag import from controllers may be available |
| ODBC or custom database links | Native historian or database connectors | Re-test schemas and permissions |

**Practices**

- **Prefer a single, well-defined data path** from controller to supervisory server. Multiple polling paths to one device waste controller resources.
- **Tune scan rates and subscriptions** for the new protocol. Excessive polling can overload a controller's communication resources.
- **Confirm data quality and timestamps.** Understand whether timestamps are generated by the device, the server, or the client, because alarm sequencing and historian accuracy depend on it.
- **Handle communication failure explicitly.** Screens should show bad or stale quality visibly, rather than displaying the last value as though it were current.
- **Use symbolic tag browsing and import** from controller projects where available, to reduce manual address entry.

#### OPC UA considerations

OPC UA provides a vendor-neutral information model, built-in security options, and session-based subscriptions. When adopting it:

- Choose security modes and certificate management deliberately (trusted certificate stores, expiry handling).
- Define sampling and publishing intervals per subscription group.
- Use a structured address space (nodes, namespaces) instead of flat tag lists where the server supports it.
- Verify the behavior of the server on controller disconnect (quality code, reconnection).

### Graphics and Operator Interface Migration

#### Options

| Approach | Description | Consideration |
| --- | --- | --- |
| Automatic screen import | Tool converts screens and objects | Layout and object fidelity vary, so review every screen |
| Manual recreation as-is | Rebuild screens to look like legacy | Keeps familiarity, carries over legacy graphics weaknesses |
| Redesign with a style guide | New graphics based on a standard | Better situational awareness, requires operator involvement and training |
| Template-based generation | Build faceplates and templates, then instantiate from the tag database | Consistent, scalable, requires up-front template design |

#### Design guidance

- **Consistency.** Use one color, symbol, and navigation convention across all screens. Reserve bright saturated colors for abnormal conditions and alarms, and avoid conveying meaning by color alone (include shapes, text, or position for color-vision accessibility).
- **Situational awareness.** Provide overview, area, equipment, and detail levels, with navigation that keeps the operator oriented. High-performance HMI concepts (for example muted normal-state graphics and trends that show context for values) are widely documented in industry guidance, and adoption should be an informed project decision, not an incidental result of migration.
- **Faceplates and templates.** Build reusable faceplates for common objects (valve, motor, PID controller) and instantiate them from tags, so a change is made once.
- **Controls and safety.** Require confirmation or secondary actions for high-consequence commands, and ensure that screen controls do not bypass hardwired safety functions.
- **Resolution and form factor.** Plan for new display sizes, aspect ratios, and touch input where relevant.
- **Preserve what operators rely on.** Collect operator feedback about workarounds and favorite screens. Observing real use often reveals informal practices that are not in any specification.

Changing graphics is a **human factors change** that affects reaction time and error rates. Treat it with the same discipline as a logic change, including operator review, training, and a staged introduction.

### Alarm and Event Migration

#### Why alarms need separate treatment

Legacy alarm configurations often accumulate over years, producing nuisance alarms, floods, duplicate notifications, and unclear priorities. Copying them screen by screen carries those problems into the new system.

Recognized frameworks, such as the ISA-18.2 / IEC 62682 alarm management lifecycle, describe a structured approach: philosophy, identification, rationalization, detailed design, implementation, operation, monitoring and assessment, management of change, and audit.

#### Migration steps

1. **Baseline the legacy alarm system.** Extract alarm counts, frequency, top offenders, and standing alarms from logs.
2. **Define or update the alarm philosophy.** Priorities, response time expectations, annunciation rules, and acknowledgment, shelving, and suppression policies.
3. **Rationalize.** For each alarm, document cause, consequence, operator action, and priority. Remove alarms that fail the criteria for being an alarm.
4. **Map configuration.** Limits, deadbands, delays, and priorities move to the new platform with explicit documentation of any differences in behavior.
5. **Verify behavior.** Test activation, return-to-normal, acknowledgment, shelving, suppression, and notification channels.
6. **Monitor after cutover.** Measure alarm rates and compare with the baseline.

**Illustrative alarm KPIs** (commonly cited targets vary by source and industry, and should be adopted per site philosophy):

| KPI | Meaning |
| --- | --- |
| Average alarm rate per operator per hour | Workload indicator |
| Peak alarm rate in 10 minutes | Flood detection |
| Percentage of time in flood | Overload exposure |
| Top 5 alarm contribution | Concentration of nuisance alarms |
| Stale (standing) alarms | Alarms active for extended periods |
| Chattering alarms | Rapid repeated activation |

**Alarm flood check:** a simple rate calculation over a window of $T$ minutes with $N$ alarm activations gives:

$$r = \frac{N}{T}$$

**Example** (hypothetical): 45 alarm activations in a 10-minute period gives $r = 4.5$ per minute. Comparing this to the site's defined flood threshold identifies whether a post-cutover change increased the operator's burden.

#### Alarm behavior differences to verify

| Behavior | Check |
| --- | --- |
| Deadband and delay | Do limits behave the same around the setpoint? |
| Acknowledgment model | Per alarm, per group, or global; effects on annunciators |
| Return-to-normal handling | Does an unacknowledged cleared alarm persist? |
| Timestamping | Source timestamp versus server arrival time, which affects sequence-of-events analysis |
| Shelving and suppression | Allowed operations, time limits, and audit records |
| Notification | Audible output, email, SMS, and pager integration |
| Event persistence | Whether the alarm history is retained across restarts |

Alarm sequence of events depends on **controller-level timestamps** when precise ordering matters. If the legacy system relied on controller time-stamping and the new one stamps at the server, the apparent order of fast events can change.

#### Alarm export check

The following Python script computes alarm rates and chattering candidates from a simple event log. It is a teaching aid for baselining before and after cutover.

Input `alarms.csv`:

```text
timestamp_s,tag,event
10.0,TT101_HI,ACTIVE
12.5,TT101_HI,CLEAR
13.0,TT101_HI,ACTIVE
15.0,TT101_HI,CLEAR
16.0,TT101_HI,ACTIVE
20.0,LT102_LO,ACTIVE
300.0,PMP1_FAIL,ACTIVE
```

Script `alarmstats.py`:

```python
#!/usr/bin/env python3
"""Baseline alarm statistics: activation rate per tag and chatter candidates.

A tag is flagged as chattering when it has at least CHATTER_N activations
within any CHATTER_WINDOW seconds.
"""
import csv
import sys
from collections import defaultdict

CHATTER_N = 3
CHATTER_WINDOW = 60.0


def main(path):
    acts = defaultdict(list)
    with open(path, newline="") as f:
        for r in csv.DictReader(f):
            if r["event"].strip().upper() == "ACTIVE":
                acts[r["tag"]].append(float(r["timestamp_s"]))

    all_times = sorted(t for v in acts.values() for t in v)
    span_min = (all_times[-1] - all_times[0]) / 60.0 if len(all_times) > 1 else 0.0
    total = len(all_times)
    print(f"Total activations: {total} over {span_min:.1f} min")
    if span_min > 0:
        print(f"Average rate: {total / span_min:.2f} per minute")

    print("\nActivations per tag:")
    for tag, v in sorted(acts.items(), key=lambda kv: -len(kv[1])):
        print(f"  {tag}: {len(v)}")

    print("\nChattering candidates:")
    found = False
    for tag, v in acts.items():
        v.sort()
        for i in range(len(v) - CHATTER_N + 1):
            if v[i + CHATTER_N - 1] - v[i] <= CHATTER_WINDOW:
                print(f"  {tag}: {CHATTER_N}+ activations within {CHATTER_WINDOW:.0f} s")
                found = True
                break
    if not found:
        print("  none")


if __name__ == "__main__":
    main(sys.argv[1])
```

**Output**

```text
Total activations: 5 over 4.8 min
Average rate: 1.04 per minute

Activations per tag:
  TT101_HI: 3
  LT102_LO: 1
  PMP1_FAIL: 1

Chattering candidates:
  TT101_HI: 3+ activations within 60 s
```

`TT101_HI` is a chattering candidate, and the usual fix is a deadband, an on-delay, or filtering, decided during rationalization rather than copied as-is into the new system.

### Historian and Data Migration

Historical data supports process analysis, quality records, and regulatory evidence. The approach depends on retention requirements and the formats involved.

| Approach | Description | Considerations |
| --- | --- | --- |
| Archive and retain | Keep the legacy historian read-only and accessible for the retention period | Requires keeping the legacy runtime or a viewer functional |
| Export and import | Export to CSV or a neutral format and import to the new historian | Check timestamp resolution, time zones, quality codes, and compression behavior |
| Bridge or federated query | Query both historians through a front end | Adds complexity, can support transition |
| Cut and start fresh | Begin a new history at cutover | Acceptable only where no retention obligation or analysis need exists |

**Issues to resolve**

- **Timestamps and time zones.** Confirm the time base (UTC or local) and daylight-saving handling. Mixed conventions produce shifted or duplicated hours.
- **Compression and deadband.** Historian compression settings affect which samples are stored, so imported data and new data may not be comparable at the same resolution.
- **Quality codes.** Legacy and new systems use different quality models, so mapping must be defined.
- **Tag naming.** Historical data remains under old names unless remapped. Keep an alias table so queries and reports span the change.
- **Volume.** Estimate storage and migration time.

**Storage estimate**

$$V = N_{tags} \times f_s \times t \times B_{sample}$$

where $N_{tags}$ is the tag count, $f_s$ is the average stored sample rate in samples per second (after compression), $t$ is the retention period in seconds, and $B_{sample}$ is the bytes per stored sample including timestamp and quality.

**Example** (hypothetical): 5,000 tags, an average stored rate of $0.1$ samples per second after compression, one year of retention ($31{,}536{,}000$ s), and $16$ bytes per sample:

$$V = 5000 \times 0.1 \times 31{,}536{,}000 \times 16 \approx 2.52\times10^{11}\ \text{bytes} \approx 252\ \text{GB}$$

Real storage depends on the product's storage engine, indexing, and compression, so confirm against vendor sizing guidance.

### Recipes, Batch Data, and Reports

- **Recipes.** Map recipe structures to the new platform, preserving parameter names, units, limits, and versioning. Verify download and upload sequences, handshakes with the controller, and the behavior on communication failure mid-download.
- **Batch records.** Where batch execution or records are involved, treat the migration as a validated change. Preserve the ability to retrieve and report old records.
- **Reports.** Rebuild or migrate reports, and compare outputs from old and new systems for the same data period to confirm equivalence. Scheduled reports, destinations (email, file shares, printers), and formats (PDF, CSV) must all be verified.
- **Scripts and macros.** Inventory every script. Reimplement in the target scripting language, document intent, and test. Move logic that belongs in the controller out of the supervisory layer when appropriate, but handle that as a separate controlled change.

### Security, Users, and Access Control

| Area | Migration action |
| --- | --- |
| Accounts | Replace shared or local logins with individual accounts, preferably integrated with a directory service, following site policy |
| Roles and permissions | Define roles (operator, supervisor, engineer, administrator) with least privilege, and map legacy permissions deliberately |
| Audit trail | Enable logging of operator actions, setpoint changes, alarm acknowledgments, and configuration changes |
| Electronic signatures | Where regulated, revalidate signature and authority workflows |
| Remote access | Use controlled, authenticated, logged remote access paths, with segmentation and multi-factor authentication where the policy requires it |
| Patching | Define patch and update procedures for the operating system and application, including testing before deployment |
| Network zoning | Place supervisory servers and clients in appropriate zones with controlled conduits, consistent with IEC 62443 concepts |
| Application allow-listing and hardening | Disable unused services, apply hardening guidance from the vendor, and restrict removable media |
| Backup and recovery | Back up configuration, project files, and historian data, and test restores |
| Credentials in projects | Remove or rotate default or embedded credentials found in legacy projects and scripts |

[Unverified] Many legacy systems contain embedded default credentials or shared accounts. Check every project, script, and driver configuration during discovery.

### Redundancy and Availability

| Element | Common approach | Consideration |
| --- | --- | --- |
| Servers | Primary and standby pair with automatic failover | Failover time, data synchronization, and alarm state continuity |
| Network | Redundant paths, dual network interfaces | Verify that clients and servers handle path failure |
| Clients | Multiple operator stations, thin clients | Any station can take over, so keep configuration centrally managed |
| Historian | Redundant collectors, store-and-forward buffers | Buffer size and gap recovery after outages |
| Power | UPS and generator coverage | Shutdown and restart behavior |
| Virtualization | Virtual machines with snapshots and high-availability clusters | Resource contention, licensing, and time synchronization |

**Availability estimate**

For a redundant pair of independent components each with availability $A$:

$$A_{pair} = 1 - (1 - A)^2$$

**Example** (hypothetical): a single server with availability $0.99$ gives a pair availability of $1-(0.01)^2 = 0.9999$. The estimate assumes independent failures and perfect failover, so real results are lower because of common-cause failures, shared dependencies (network, power, software defects), and imperfect switchover.

### Migration Workflow

```mermaid
flowchart LR
    A["Discover and inventory"] --> B["Define standards: tags, graphics, alarms, security"]
    B --> C["Build platform, templates, drivers"]
    C --> D["Migrate tags, graphics, alarms, scripts, reports"]
    D --> E["Verify offline: simulation, FAT"]
    E --> F["Parallel run, read-only against live controllers"]
    F --> G["Operator training and review"]
    G --> H{"Go/no-go"}
    H -->|Go| I["Cutover"]
    H -->|No-go| J["Fix and retest"]
    J --> E
    I --> K["Stabilize, monitor alarms, decommission legacy"]
```

**Step details**

1. **Discover and inventory.** Build the inventory and the hidden-writer list.
2. **Define standards.** Tag naming, graphic style guide, alarm philosophy, security roles, and backup policy.
3. **Build the platform.** Install servers, drivers, templates, and symbol libraries. Prepare networks, certificates, and directory integration.
4. **Migrate content.** Use import tools where useful, then correct, standardize, and document. Generate screens from templates where possible.
5. **Verify offline.** Test against a controller simulator or a bench controller. Compare every screen, alarm, trend, script, and report against the legacy baseline.
6. **Parallel run.** Connect the new system to live controllers in read-only mode where practical, so operators and engineers can compare it with the legacy system. Keep write access disabled until cutover, to avoid two systems commanding one process.
7. **Train operators.** Use the new system on a simulator or training environment. Train for normal operation, abnormal situations, and alarm response.
8. **Go/no-go and cutover.** Evaluate against predefined criteria, then switch operators to the new system with the legacy system kept available on hot standby for a defined period.
9. **Stabilize.** Monitor alarm rates, communication health, and operator feedback. Track and close issues.
10. **Decommission.** Retire the legacy system after retention and rollback needs have been met, with data archived.

### Cutover Considerations

#### Write authority

Only one supervisory system should have write authority to a controller at a time. During parallel operation, keep the new system read-only. At cutover, transfer write authority deliberately and disable legacy write paths (for example by disabling the legacy driver's write capability or the controller-side permission), then verify that no remaining client can write.

#### Loss of view

During cutover, the operator may lose supervisory visibility for a short time. For processes that run safely without it, schedule the switch in a stable period. For processes that cannot tolerate loss of view, use phased or redundant arrangements, and maintain independent indications (local panels, hardwired instruments) as defined by the site's risk assessment.

#### Rollback

- Keep the legacy servers, clients, and project backups intact and powered (or readily restorable) during the stabilization period.
- Define a rollback trigger (for example, unrecoverable loss of key displays or alarms) and time limit in advance.
- Test the rollback procedure, including re-enabling write authority on the legacy system.

#### Hot-standby legacy

Where practical, keep the legacy system read-only and available during the stabilization period so operators can compare and fall back.

### Safety and Regulatory Considerations

- **Safety functions.** The HMI and SCADA are generally not safety systems. Emergency stops, interlocks, and safety-rated functions belong to certified safety systems and hardwired circuits. A migration must not make operator-screen commands a substitute for these, and must preserve independent safety indications.
- **Alarm integrity.** Alarms that serve as risk-reduction layers may be subject to specific performance and testing requirements under site safety procedures. Treat changes to them as managed changes with verification.
- **Regulated industries.** Pharmaceutical, food, and similar sectors may require validation of computerized systems, audit trails, and electronic records and signatures. Follow the applicable regulations and the site's validation procedures.
- **Management of change.** Apply the site's MOC process to HMI and SCADA changes, including graphics and alarm changes.
- **Human factors.** Review operator workload, display usability, and training as part of the safety case where the process is high consequence.

### Testing and Verification

| Test stage | Purpose |
| --- | --- |
| Tag verification | Compare each tag's value, type, scaling, units, and limits against the controller and a known source |
| Screen review | Verify every screen, popup, navigation path, and object animation against the baseline |
| Command test | Verify that every control action writes to the correct address, with confirmations and permissions |
| Alarm test | Verify activation, return-to-normal, acknowledgment, priority, annunciation, shelving, and notification |
| Trend and history test | Verify trend pens, historian collection, retrieval, and gaps |
| Script and logic test | Verify each script's behavior under normal and abnormal conditions |
| Report test | Compare outputs for equivalent periods |
| Communication fault test | Disconnect controllers, networks, and servers, and verify bad-quality indication and recovery behavior |
| Redundancy test | Fail over servers and networks while observing alarms, history, and clients |
| Performance and load test | Verify response times, update rates, and client counts at peak load |
| Security test | Verify roles, logging, segmentation, and removal of default accounts |
| Operator acceptance test | Have operators run representative scenarios, including abnormal situations |

**Tag verification table (example)**

| Tag | Source value | Legacy HMI display | New HMI display | Result |
| --- | --- | --- | --- | --- |
| TT101_PV | 237.5 degC | 237.5 | 23.75 | Fail, scale applied twice |
| LT102_PV | 2.50 m | 2.50 | 2.50 | Pass |
| PMP1_RUN | Running | ON | ON | Pass |
| FV104_CMD | Write 50% | Valve at 50% | Valve at 5% | Fail, scaling on write path |

Failures should be traced to the mapping source and fixed there, then retested, rather than patched on individual screens.

### Documentation Deliverables

| Deliverable | Contents |
| --- | --- |
| Inventory and as-is baseline | Nodes, software, projects, interfaces, screenshots |
| Tag map | Legacy to new tags with type, scaling, writers, and status |
| Graphic standard and template library | Style guide, faceplates, symbol library |
| Alarm philosophy and master alarm database | Priorities, limits, consequences, responses |
| Architecture and network drawings | Servers, clients, redundancy, zones, protocols |
| Security design | Roles, permissions, authentication, remote access |
| Historian and data migration plan | Retention, mapping, validation of imported data |
| Test records | Tag, alarm, command, failover, and operator acceptance results |
| Backup and recovery procedures | What is backed up, how often, and tested restore steps |
| Training material | Operator and maintenance guides, quick reference cards |
| Decommissioning record | What was retired, what was archived, and where |

### Common Mistakes

- **Treating migration as a screen copy.** Alarms, scripts, security, historian, and reports are equally important.
- **Ignoring hidden writers and consumers.** Scripts, OPC clients, reports, and scheduled tasks often use controller data without appearing on screens.
- **Carrying legacy alarm problems forward.** Nuisance alarms and floods become the new system's problem unless rationalized.
- **Double-applying scaling.** Decide once where conversion occurs, document it, and test with known values on both read and write paths.
- **Letting two systems write to one controller.** Control write authority explicitly during parallel run and cutover.
- **Skipping operator involvement.** Unannounced graphics changes can slow response and cause errors.
- **Displaying stale values as current.** Show bad or stale quality clearly on screens when communication fails.
- **Assuming historian equivalence.** Time zones, compression, and quality models can differ and distort comparisons.
- **Neglecting time synchronization.** Alarm sequencing and historian alignment depend on consistent time across controllers, servers, and clients.
- **Underestimating custom components.** ActiveX/COM controls, DLLs, and custom drivers often have no direct equivalent.
- **Forgetting regulatory records.** Audit trails, batch records, and signatures may require preserved retrieval for years.
- **Leaving default credentials and shared accounts.** Migration is the chance to correct them.
- **Decommissioning too early.** Keep the legacy system available until rollback is no longer needed and retention obligations are met.
- **Changing process behavior during migration.** Combining redesign of control logic with supervisory migration makes defects difficult to attribute.

### Final Readiness Checklist

**Before cutover**

1. Inventory, hidden-writer list, and as-is baseline complete.
2. Tag map approved, with scaling and write paths verified.
3. Alarm rationalization complete or a documented decision to migrate as-is, with differences recorded.
4. Screens, scripts, reports, and recipes tested against the baseline.
5. Parallel run completed with documented differences resolved.
6. Security roles, audit logging, and backups configured and tested.
7. Redundancy and communication-failure tests passed.
8. Operators trained and have signed off on the acceptance scenarios.
9. Go/no-go criteria, rollback procedure, and time limit agreed.
10. Historian and record retention plan approved.

**After cutover**

1. Write authority confirmed to rest solely with the new system.
2. Alarm rates compared with the baseline, and top offenders reviewed.
3. Communication health and historian collection monitored.
4. Operator feedback collected and issues tracked to closure.
5. Documentation updated to the as-built state.
6. Legacy system retained for the agreed period, then archived and decommissioned.
7. Post-implementation review scheduled.

**Conclusion**

HMI and SCADA migration modernizes the layer through which operators see and command the process, and it carries data, alarms, and records that the plant depends on every day. The most reliable projects begin with a thorough inventory that includes hidden writers and undocumented practices, treat the tag map as a controlled engineering artifact, and handle alarms, historian data, security, and operator experience as distinct workstreams rather than side effects of a file conversion. They verify behavior on a simulator or bench, run in parallel with write access controlled, train operators before cutover, and keep a tested rollback and the legacy system available through stabilization. Done this way, the migration delivers supported platforms, better security, and improved usability without sacrificing the operational continuity and data integrity of the process.

**Related Topics**

- Tag Database Design and Naming Conventions
- OPC Classic to OPC UA Migration
- Alarm Management and Rationalization (ISA-18.2 / IEC 62682)
- High-Performance HMI Design Principles
- Historian Design and Data Migration
- Communication Protocol Migration
- Cybersecurity for SCADA Systems and IEC 62443 Zoning
- Redundancy and High-Availability SCADA Architectures
- Validation of Computerized Systems and Electronic Records
- Operator Training and Simulator Environments
- Cutover Planning, Rollback, and Commissioning
- Management of Change for Control System Migrations