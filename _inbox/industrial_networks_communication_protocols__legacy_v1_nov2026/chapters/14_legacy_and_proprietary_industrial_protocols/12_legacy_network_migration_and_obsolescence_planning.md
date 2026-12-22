## Legacy Network Migration and Obsolescence Planning


### Introduction and Scope

Industrial plants routinely run communication networks that are 20 to 40 years old: serial multi-drop links, token-passing buses, proprietary DCS highways, and early fieldbuses. These networks often work reliably, but their hardware is no longer manufactured, their spares are scarce, their engineering software runs only on obsolete operating systems, and the engineers who understand them are retiring. **Legacy network migration** is the planned replacement or encapsulation of such networks. **Obsolescence planning** is the management discipline that decides what to migrate, when, and how, before failure forces an unplanned and costly response.

This reference covers:

- Obsolescence concepts, vendor lifecycle phases, and risk drivers
- Inventory and discovery of legacy networks and assets
- Risk scoring and prioritization
- Migration strategies (retain, wrap, bridge, replace) and their trade-offs
- Target architectures and protocol mapping
- Gateway design, data mapping, and timing impact
- Cutover planning, testing, and rollback
- Security, project governance, cost modeling, and documentation

Lifecycle terminology, dates, and support commitments differ between vendors and change over time. Statements that depend on a specific vendor, product, or release are marked **[Unverified]** and must be confirmed against the vendor's current lifecycle notice. Modeling formulas and thresholds presented here are engineering heuristics, labeled **[Inference]** where they are not from a published standard.

### Obsolescence Fundamentals

#### Types of Obsolescence

| Type | Description | Example |
| --- | --- | --- |
| Component obsolescence | A part (chip, connector, transceiver, memory) is discontinued. | A serial interface module uses a UART chip that is end-of-life. |
| Product obsolescence | The vendor discontinues the module, controller, or gateway. | A communication card is no longer sold or repaired. |
| Software obsolescence | The engineering tool, driver, or OS is no longer supported. | Configuration software requires an unsupported Windows version. |
| Protocol obsolescence | The protocol is superseded and new devices do not implement it. | A proprietary fieldbus has no native support in current controllers. |
| Skills obsolescence | Staff who understand the technology are unavailable. | Only one retiring technician can reconfigure a legacy master. |
| Documentation obsolescence | Drawings, configurations, and manuals are lost or inaccurate. | As-built network drawings do not match the installed plant. |
| Regulatory or standards obsolescence | New requirements cannot be met by old equipment. | A cybersecurity requirement cannot be implemented on a device without authentication. |

#### Vendor Lifecycle Phases

Most vendors publish a phased lifecycle for products. Names differ, but the pattern is similar:

| Phase | Typical Meaning | Planning Implication |
| --- | --- | --- |
| Active / current | Sold, supported, and developed. | No action needed. |
| Mature / limited | Sold with limited enhancement. | Avoid for new projects. |
| Phase-out / end of sale (EOS) | A last-time-buy window is announced. | Decide on stock and migration timing. |
| End of support / classic | New sales stopped; repair and technical support continue for a defined period. | Migration project should be funded. |
| Obsolete / end of life (EOL) | No sales, no repair, and limited or no support. | Run on spares and third-party refurbishers only. |

The exact phase names, durations, and commitments vary by vendor and product family **[Unverified]**. Always use the vendor's own notice as the source of truth.

```mermaid
flowchart LR
    A["Active"] --> B["Mature"]
    B --> C["End of Sale announced"]
    C --> D["Last-time-buy window"]
    D --> E["End of Support"]
    E --> F["Obsolete"]
    C -. "migration planning window" .-> E
```

The window between the end-of-sale announcement and end of support is the practical planning window, and projects that start after end of support operate with little safety margin.

### Why Legacy Networks Persist

Understanding why a legacy network is still running helps determine the right migration approach.

- **It works.** Stable operation lowers the perceived urgency.
- **Downtime is expensive.** In continuous processes, a shutdown to replace network hardware can cost far more than the hardware.
- **Interdependence.** The network is wired into controllers, drives, analyzers, and packaged equipment from several vendors.
- **Qualification burden.** In regulated industries, any change triggers re-validation.
- **Unknown scope.** Without current documentation, the true dependencies are unknown, so the project feels risky.

### Step 1: Inventory and Discovery

A migration cannot be planned without an accurate asset and network inventory. Gather data from several sources and reconcile them.

| Source | What It Reveals |
| --- | --- |
| Existing drawings, network diagrams, and cable schedules | Intended topology and addresses (may be outdated). |
| Controller and gateway configuration backups | Actual protocol settings, node addresses, scan rates, mapped data. |
| Physical walk-down | Installed hardware, firmware labels, cabling condition, terminations, spares. |
| Passive traffic capture | Real nodes, message rates, protocols in use, undocumented devices. |
| Maintenance records and spare-part stock | Failure history and consumption rates. |
| Interviews with operations and maintenance | Workarounds, undocumented dependencies, and tribal knowledge. |

#### Inventory Record Fields

A useful asset record includes:

- Asset ID, location, and function
- Manufacturer, model, hardware revision, and firmware version
- Protocol(s), physical layer, speed, and node address
- Connected devices and upstream/downstream dependencies
- Criticality of the process it serves
- Vendor lifecycle status and date
- Spares on hand and external spare sources
- Last backup of configuration and where it is stored
- Known issues and documentation status

#### Automated Inventory Support

Passive monitoring can enumerate Ethernet-based devices without sending traffic that could disturb a fragile control network. For serial networks, a passive tap and a capture log serve the same purpose. The script below summarizes conversations from an exported flow list (CSV) to identify unexpected devices and protocols.

```python
import csv
from collections import defaultdict

def summarize_flows(path):
    """
    CSV columns expected: src_ip, dst_ip, dst_port, protocol, bytes, packets
    Produces a per-device summary of peers and ports for inventory reconciliation.
    """
    devices = defaultdict(lambda: {"peers": set(), "ports": set(), "bytes": 0})
    with open(path, newline="") as fh:
        for row in csv.DictReader(fh):
            s, d = row["src_ip"], row["dst_ip"]
            devices[s]["peers"].add(d)
            devices[d]["peers"].add(s)
            devices[d]["ports"].add(int(row["dst_port"]))
            devices[s]["bytes"] += int(row["bytes"])
    return devices

def compare_to_inventory(observed, documented_ips):
    unknown = sorted(set(observed) - set(documented_ips))
    missing = sorted(set(documented_ips) - set(observed))
    return unknown, missing

if __name__ == "__main__":
    obs = summarize_flows("flows.csv")
    documented = {"10.1.1.10", "10.1.1.11", "10.1.1.20"}
    unknown, missing = compare_to_inventory(obs, documented)
    print("Observed but undocumented:", unknown)
    print("Documented but silent:", missing)
```

**Output**



```
Observed but undocumented: ['10.1.1.57']
Documented but silent: ['10.1.1.20']
```

Values are illustrative. A documented device that never appears may be decommissioned, offline, or on a segment that the capture point does not see, so confirm before removing it from the inventory.

### Step 2: Risk Assessment and Prioritization

#### Risk Factors

Each asset or network segment can be scored on likelihood of failure or loss of support and on consequence of failure.

| Factor | Higher Risk When |
| --- | --- |
| Vendor lifecycle status | Obsolete or end of support. |
| Spares coverage | Fewer spares than expected failures over the planning horizon. |
| Repair availability | No vendor or third-party repair. |
| Process criticality | Failure stops production, impacts safety, or breaches regulations. |
| Single point of failure | No redundancy in the communication path. |
| Skills dependence | Knowledge held by one or two people. |
| Configuration backup | No verified backup exists. |
| Security posture | No authentication, unsupported operating system, or exposed to other networks. |
| Integration dependence | Many other systems rely on the data. |

#### Scoring Model

A weighted scoring model ranks segments for action. The weights below are an illustrative starting point **[Inference]** and must be tuned to the organization.

$$R = \sum_{i=1}^{n} w_i\,s_i \qquad \text{with} \qquad \sum_{i=1}^{n} w_i = 1$$

where $s_i$ is the score for factor $i$ (for example 1 to 5) and $w_i$ is its weight. Risk can also be expressed as likelihood times consequence:

$$\text{Risk} = P_{\text{loss}} \times C_{\text{loss}}$$

#### Spares Adequacy

A simple Poisson-based model estimates the number of spares needed to cover failures over a planning horizon with a chosen confidence **[Inference: assumes independent, constant-rate failures, which is optimistic for aging hardware]**.

For an installed population of $N$ units with per-unit failure rate $\lambda$ per year over horizon $T$ years, the expected failures are:

$$\mu = N\,\lambda\,T$$

The probability of needing more than $k$ spares is:

$$P(X > k) = 1 - \sum_{j=0}^{k} \frac{e^{-\mu}\mu^{j}}{j!}$$

```python
import math

def spares_needed(n_units, fail_rate_per_year, horizon_years, confidence=0.95):
    """Smallest spare count k such that P(failures <= k) >= confidence (Poisson model)."""
    mu = n_units * fail_rate_per_year * horizon_years
    cumulative, k = 0.0, 0
    while True:
        cumulative += math.exp(-mu) * mu**k / math.factorial(k)
        if cumulative >= confidence:
            return k, mu
        k += 1

def weighted_risk(scores, weights):
    assert abs(sum(weights.values()) - 1.0) < 1e-9
    return sum(scores[f] * weights[f] for f in weights)

weights = {"lifecycle": 0.25, "spares": 0.20, "criticality": 0.25,
           "spof": 0.15, "skills": 0.10, "security": 0.05}
segments = {
    "Line 1 serial network":   {"lifecycle": 5, "spares": 4, "criticality": 5, "spof": 5, "skills": 4, "security": 4},
    "Utilities token bus":     {"lifecycle": 4, "spares": 3, "criticality": 3, "spof": 2, "skills": 3, "security": 3},
    "Packaging ethernet":      {"lifecycle": 2, "spares": 1, "criticality": 2, "spof": 2, "skills": 1, "security": 2},
}

k, mu = spares_needed(n_units=12, fail_rate_per_year=0.08, horizon_years=5, confidence=0.95)
print(f"Expected failures over horizon: {mu:.2f}; spares for 95% cover: {k}")
for name, sc in sorted(segments.items(), key=lambda kv: -weighted_risk(kv[1], weights)):
    print(f"{name:26s} risk = {weighted_risk(sc, weights):.2f}")
```

**Output**



```
Expected failures over horizon: 4.80; spares for 95% cover: 9
Line 1 serial network      risk = 4.65
Utilities token bus        risk = 3.25
Packaging ethernet         risk = 1.85
```

For 12 units at 0.08 failures per unit-year over 5 years, the model expects 4.8 failures. A 95 % cover target requires 9 spares, which illustrates how a seemingly large spare stock may still be justified. In practice, failure rates rise as hardware ages, so treat these numbers as a lower bound. Spares that sit on a shelf can also degrade (capacitors, batteries, flash memory), so test them periodically.

### Step 3: Choose a Migration Strategy

#### Strategy Options

| Strategy | Description | When It Fits | Main Drawback |
| --- | --- | --- | --- |
| **Retain and maintain** | Keep the network, stock spares, and extend support through third-party repair. | Low criticality, stable, short remaining plant life. | Risk increases over time, and skills fade. |
| **Wrap / encapsulate** | Keep the legacy network but add a gateway or protocol converter so new systems access its data over a modern protocol. | The field network must stay but upper-level systems need modern access. | The legacy layer remains a failure point. |
| **Bridge and phase** | Install a bridge between legacy and new networks, then migrate devices in stages. | Large installations that cannot shut down at once. | Longer project with two technologies running side by side. |
| **Replace in place (big bang)** | Replace the network and connected devices during one outage. | Small scope, planned shutdown, strong test capability. | High cutover risk and a hard deadline. |
| **Emulate or virtualize** | Run legacy control or communication software in a virtual machine or emulator. | Software obsolescence with intact application logic. | Hardware-timing-dependent functions may not behave identically. |
| **Retire** | Remove the function altogether if no longer needed. | Redundant or unused networks. | Requires confirmation that nothing depends on it. |

```mermaid
flowchart TD
    A["Legacy network segment"] --> B{"Still needed by the process?"}
    B -- "No" --> R["Retire"]
    B -- "Yes" --> C{"Vendor support and spares adequate for plant life?"}
    C -- "Yes" --> M["Retain and maintain, monitor risk"]
    C -- "No" --> D{"Field devices replaceable in this horizon?"}
    D -- "No" --> W["Wrap: gateway to modern protocol"]
    D -- "Yes" --> E{"Can the plant tolerate a full cutover outage?"}
    E -- "Yes" --> BB["Replace in place"]
    E -- "No" --> P["Bridge and phase migration"]
```

The decision tree is a screening aid. Real decisions also depend on budget, validation requirements, and vendor roadmaps.

### Step 4: Target Architecture

#### Common Target Technologies

| Legacy Pattern | Typical Modern Target | Notes |
| --- | --- | --- |
| RS-232/RS-485 master/slave links (for example Modbus RTU, proprietary serial) | Modbus TCP, EtherNet/IP, PROFINET, or OPC UA via a gateway | A serial-to-Ethernet gateway is the usual stepping stone. |
| Proprietary PLC-to-PLC networks | Ethernet-based peer-to-peer with the controller family's current protocol, or OPC UA | Check controller support for the target. |
| Token-passing or coax DCS control networks | Vendor's current Ethernet-based control network | Vendors typically supply bridge and migration components. |
| Early fieldbuses (older PROFIBUS, DeviceNet, Interbus, FIP variants) | Current fieldbus generation or industrial Ethernet with remote I/O | I/O replacement often requires rewiring or adaptors. |
| Point-to-point hardwired signals | Remote I/O on industrial Ethernet | A larger project, usually justified for other reasons. |
| Proprietary SCADA drivers | OPC UA, MQTT, or standard drivers | Decouples supervisory software from the field protocol. |

#### Reference Layered Architecture

```mermaid
flowchart TB
    ENT["Enterprise: ERP, MES, analytics"] --> DMZ["Industrial DMZ: historian replica, OPC UA gateway, patch and remote access servers"]
    DMZ --> SUP["Supervisory: SCADA, HMI, engineering workstations"]
    SUP --> CTRL["Control network: redundant industrial Ethernet"]
    CTRL --> GW["Protocol gateways and bridges"]
    GW --> LEG["Legacy segment: serial or proprietary bus"]
    CTRL --> NEW["New controllers and remote I/O"]
    LEG --> OLD["Legacy field devices"]
    NEW --> FLD["New field devices"]
```

The gateway layer is the migration pivot. In phased migrations, devices move from the legacy segment to the new network one at a time while the supervisory layer continues to see a single data model.

(svg_diagram) The following figure shows a phased migration from a serial legacy network to industrial Ethernet through a gateway.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img" aria-label="Phased migration through a gateway (svg_diagram)">
<title>Phased Migration Through a Gateway (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Phased Migration Through a Gateway (svg_diagram)</text>
<text x="225" y="56" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Phase 1: Wrap</text>
<text x="675" y="56" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Phase 3: Complete</text>
<rect x="150" y="70" width="150" height="34" rx="5" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<text x="225" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">SCADA / OPC UA</text>
<line x1="225" y1="104" x2="225" y2="130" stroke="currentColor" stroke-width="2" />
<rect x="150" y="130" width="150" height="34" rx="5" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<text x="225" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Gateway</text>
<line x1="225" y1="164" x2="225" y2="190" stroke="currentColor" stroke-width="2" />
<rect x="60" y="190" width="330" height="26" rx="4" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="225" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Legacy serial bus (all devices)</text>
<rect x="60" y="240" width="70" height="30" rx="4" fill="none" stroke="currentColor" />
<rect x="150" y="240" width="70" height="30" rx="4" fill="none" stroke="currentColor" />
<rect x="230" y="240" width="70" height="30" rx="4" fill="none" stroke="currentColor" />
<rect x="320" y="240" width="70" height="30" rx="4" fill="none" stroke="currentColor" />
<text x="95" y="259" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Old A</text>
<text x="185" y="259" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Old B</text>
<text x="265" y="259" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Old C</text>
<text x="355" y="259" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Old D</text>
<line x1="95" y1="216" x2="95" y2="240" stroke="currentColor" />
<line x1="185" y1="216" x2="185" y2="240" stroke="currentColor" />
<line x1="265" y1="216" x2="265" y2="240" stroke="currentColor" />
<line x1="355" y1="216" x2="355" y2="240" stroke="currentColor" />
<text x="450" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Phase 2: Move</text>
<text x="450" y="178" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">device by device</text>
<path d="M 400 190 L 500 190" stroke="currentColor" stroke-width="2" fill="none" />
<polygon points="500,185 510,190 500,195" fill="currentColor" />
<rect x="600" y="70" width="150" height="34" rx="5" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<text x="675" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">SCADA / OPC UA</text>
<line x1="675" y1="104" x2="675" y2="190" stroke="currentColor" stroke-width="2" />
<rect x="510" y="190" width="330" height="26" rx="4" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="675" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Industrial Ethernet (all devices)</text>
<rect x="510" y="240" width="70" height="30" rx="4" fill="none" stroke="currentColor" />
<rect x="600" y="240" width="70" height="30" rx="4" fill="none" stroke="currentColor" />
<rect x="680" y="240" width="70" height="30" rx="4" fill="none" stroke="currentColor" />
<rect x="770" y="240" width="70" height="30" rx="4" fill="none" stroke="currentColor" />
<text x="545" y="259" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">New A</text>
<text x="635" y="259" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">New B</text>
<text x="715" y="259" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">New C</text>
<text x="805" y="259" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">New D</text>
<line x1="545" y1="216" x2="545" y2="240" stroke="currentColor" />
<line x1="635" y1="216" x2="635" y2="240" stroke="currentColor" />
<line x1="715" y1="216" x2="715" y2="240" stroke="currentColor" />
<line x1="805" y1="216" x2="805" y2="240" stroke="currentColor" />
<text x="450" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">The supervisory layer keeps one data model while devices migrate beneath the gateway</text>
</svg>

### Step 5: Gateway and Data Mapping Design

Gateways are the most common migration tool and the most common source of subtle faults. Design them as engineered components, not as plug-and-play adapters.

#### Design Considerations

| Topic | Guidance |
| --- | --- |
| Protocol coverage | Confirm that the gateway supports the exact function codes, object types, and quirks of the legacy protocol, not only the protocol name. |
| Data model | Define a single mapping table from legacy addresses to modern tags, with units, scaling, data types, and byte/word order. |
| Polling versus event | Legacy masters usually poll cyclically. Gateways cache data, so the modern side may see data that is as old as one poll cycle plus processing time. |
| Timing | Measure end-to-end latency before and after. Control loops closed over the gateway need explicit latency budgets. |
| Quality and status | Propagate communication-fault status and data quality so consumers can distinguish a stale value from a good one. |
| Write handling | Define which side owns each writable point, and prevent conflicting writes during parallel operation. |
| Redundancy | Use redundant gateways for critical links, with defined failover behavior. **[Unverified: failover details differ by product]** |
| Diagnostics | Expose gateway health, error counters, and per-device communication status to monitoring systems. |
| Configuration backup | Store the gateway configuration under version control. |

#### Latency Budget

For data crossing a polling gateway, the worst-case age of a value seen by a client is approximately:

$$T_{age} \approx T_{poll} + T_{proc} + T_{client}$$

where $T_{poll}$ is the legacy poll cycle for that point, $T_{proc}$ is the gateway's processing and mapping time, and $T_{client}$ is the modern client's update or scan interval **[Inference: simplified worst case]**.

For a serial legacy network, the poll cycle for $n$ slaves with $T_{txn}$ per transaction is:

$$T_{poll} \approx n \cdot T_{txn}$$

**Example**

A 19200 bit/s serial network with 12 slaves, each transaction taking about 40 ms including turnaround, gives $T_{poll} \approx 480$ ms. Adding a 20 ms gateway processing time and a 500 ms SCADA scan, the worst-case value age is about:

**Output**

$$T_{age} \approx 480 + 20 + 500 = 1000\ \text{ms}$$

If the process requires data fresher than this, the migration must include faster polling, fewer devices per segment, or moving those devices to the new network first.

#### Mapping Table as Code

A machine-readable mapping table lets the same source generate the gateway configuration, the SCADA tag list, and the test cases.

```python
from dataclasses import dataclass
import struct

@dataclass
class TagMap:
    tag: str            # modern tag name
    legacy_addr: int    # legacy register or object address
    dtype: str          # "u16", "i16", "f32"
    scale: float        # engineering = raw * scale + offset
    offset: float
    unit: str
    word_swap: bool = False   # True if 32-bit values arrive with words swapped

def decode(tag: TagMap, regs: list) -> float:
    """regs: list of 16-bit register values read from the legacy device."""
    if tag.dtype == "u16":
        raw = regs[0]
    elif tag.dtype == "i16":
        raw = struct.unpack(">h", struct.pack(">H", regs[0]))[0]
    elif tag.dtype == "f32":
        hi, lo = (regs[1], regs[0]) if tag.word_swap else (regs[0], regs[1])
        raw = struct.unpack(">f", struct.pack(">HH", hi, lo))[0]
    else:
        raise ValueError(tag.dtype)
    return raw * tag.scale + tag.offset

TAGS = [
    TagMap("TT101.PV", 100, "i16", 0.1, 0.0, "degC"),
    TagMap("FT102.PV", 102, "f32", 1.0, 0.0, "m3/h", word_swap=True),
]

print(decode(TAGS[0], [253]))                 # 25.3 degC
print(decode(TAGS[1], [0xE979, 0x42F6]))      # word-swapped float
```

**Output**



```
25.3
123.45600128173828
```

The mapping table is where most migration defects originate (wrong scaling, wrong byte or word order, off-by-one addressing). Verify every mapped point end to end during commissioning, using a known applied value.

### Step 6: Planning the Project

#### Phases

| Phase | Key Activities | Deliverables |
| --- | --- | --- |
| 1. Assess | Inventory, risk scoring, lifecycle review, stakeholder interviews | Asset register, risk ranking |
| 2. Strategize | Choose strategy per segment, define target architecture, estimate cost and outage needs | Migration roadmap, business case |
| 3. Design | Detailed network design, mapping tables, gateway specification, security zoning | Design package, FAT plan |
| 4. Build and test | Factory acceptance testing with simulators and replicas, configuration builds | Tested configurations, test reports |
| 5. Cutover | Staged installation, parallel running, switchover during planned outages | Commissioned segments, as-built records |
| 6. Stabilize | Monitoring, tuning, issue resolution, spare reduction | Handover, lessons learned |
| 7. Decommission | Remove or isolate legacy equipment, update records, recycle or archive spares | Updated inventory and documents |

#### Timeline

```mermaid
gantt
    title Example phased migration timeline (illustrative)
    dateFormat  YYYY-MM-DD
    section Assess
    Inventory and risk scoring     :a1, 2027-01-04, 60d
    section Design
    Architecture and mapping       :a2, after a1, 75d
    section Build and test
    Gateway build and FAT          :a3, after a2, 60d
    section Cutover
    Phase 1 segment (outage 1)     :a4, after a3, 14d
    Phase 2 segment (outage 2)     :a5, after a4, 90d
    Phase 3 segment (outage 3)     :a6, after a5, 90d
    section Close-out
    Stabilize and decommission     :a7, after a6, 60d
```

Cutovers should align with planned shutdowns or low-demand windows, which in many plants occur only once or twice per year. A missed window can delay the project by many months, so each window needs a pre-approved scope, a tested plan, and a rollback decision point.

### Step 7: Testing and Validation

| Test Stage | Purpose | Method |
| --- | --- | --- |
| Bench / FAT | Verify gateway mapping and logic before site installation | Use a replica or simulator of the legacy device and a test client. |
| Network performance | Confirm scan times, latency, and load | Measure under realistic and worst-case traffic. |
| Failover | Verify redundant paths, gateways, and controllers | Pull cables, power down units, and record switchover behavior. |
| Point-to-point verification | Confirm every mapped signal end to end | Apply known inputs and check the value at the consumer. |
| SAT / integration | Verify the installed system with the real process equipment | Run during commissioning, using procedures reviewed by operations. |
| Parallel run | Compare old and new data paths side by side | Log both sources and compare values and timing. |
| Regression | Confirm that unrelated functions are unaffected | Re-run existing test procedures. |
| Validation (regulated sectors) | Produce documented evidence for quality and regulatory requirements | Follow the site's validation procedures. **[Unverified: requirements vary by industry and jurisdiction]** |

A parallel-run comparison script highlights discrepancies between the legacy and new data paths:

```python
def compare_paths(legacy, modern, tolerance_abs=0.0, tolerance_rel=0.005):
    """
    legacy, modern: dict {tag: list of (timestamp, value)}.
    Pairs samples by nearest timestamp and flags differences beyond tolerance.
    """
    report = {}
    for tag in legacy.keys() & modern.keys():
        diffs = []
        m = modern[tag]
        for t, v in legacy[tag]:
            nearest = min(m, key=lambda s: abs(s[0] - t))
            allowed = max(tolerance_abs, abs(v) * tolerance_rel)
            if abs(nearest[1] - v) > allowed:
                diffs.append((t, v, nearest[1]))
        report[tag] = diffs
    return report
```

Systematic offsets between the two paths usually point to a scaling or byte-order error. Random differences within the poll-cycle age are expected and acceptable if they fall inside the agreed latency budget.

### Step 8: Cutover and Rollback

A cutover plan should be written as a step-by-step procedure with times, owners, and verification points.

**Key elements**

- **Pre-checks:** verified backups of every affected configuration, spares on site, tools and cables staged, communication paths to the control room confirmed.
- **Freeze:** no unrelated changes in the days before the cutover.
- **Sequenced steps:** isolate, disconnect, install, power up, load configuration, verify, and hand back to operations. Each step has an expected result.
- **Go/no-go gates:** explicit decision points with criteria, usually at the end of each major step.
- **Rollback plan:** the legacy network and configurations stay intact and reconnectable until the new system is proven. State the latest time at which rollback is still feasible within the outage window.
- **Communication:** a single coordinator, clear radio or phone protocols, and agreed escalation contacts.
- **Post-cutover monitoring:** elevated surveillance for the first days or weeks, with engineering staff on call.

```mermaid
sequenceDiagram
    participant PM as Project lead
    participant OPS as Operations
    participant ENG as Engineering
    PM->>OPS: Request permission to start (checklist complete)
    OPS-->>PM: Process in safe state, approved
    PM->>ENG: Step 1: back up and isolate legacy segment
    ENG-->>PM: Backups verified
    PM->>ENG: Step 2: connect gateway, load configuration
    ENG-->>PM: Point-to-point checks passed
    PM->>OPS: Go/no-go gate
    alt All checks pass
        OPS-->>PM: Go, return to service
    else Failure or timeout
        OPS-->>PM: No-go, execute rollback
        PM->>ENG: Restore legacy segment
    end
```

### Step 9: Security During and After Migration

Legacy networks often lack authentication and encryption, and migration can either improve or worsen exposure.

- **Do not expose legacy devices directly.** A serial device gaining an Ethernet gateway may become reachable from networks it was previously isolated from. Place gateways in a controlled zone and restrict who can talk to them.
- **Segment by zone and conduit.** Apply the zone-and-conduit model of IEC 62443, with firewalls enforcing narrow rules between zones. **[Unverified: apply the edition and requirements used by your organization]**
- **Secure the migration tooling.** Laptops, engineering software, and remote vendor connections used during the project are a common entry point. Use dedicated, scanned equipment and controlled remote access.
- **Use secure protocols on the new side.** Where available, use OPC UA with signed and encrypted sessions rather than unauthenticated legacy-style protocols over Ethernet.
- **Harden gateways.** Change default credentials, disable unused services, restrict management interfaces, and record configuration changes.
- **Monitor.** Passive OT network monitoring establishes a baseline and detects unusual commands or new devices.
- **Account for unsupported software.** If an engineering workstation must run an obsolete operating system, isolate it, restrict removable media, and keep it offline when not needed.

### Cost and Business Case

A migration business case compares the cost of acting with the cost of waiting. A simple annualized cost comparison **[Inference: simplified model]**:

$$C_{\text{retain}} = C_{\text{spares}} + C_{\text{support}} + p_{\text{fail}}\,C_{\text{downtime}}$$



$$C_{\text{migrate}} = \frac{C_{\text{capex}}}{L} + C_{\text{opex}}$$

where $C_{\text{downtime}}$ is the expected loss per outage, $p_{\text{fail}}$ is the expected number of unplanned outages per year, $C_{\text{capex}}$ is the one-time project cost, $L$ is the expected service life in years, and $C_{\text{opex}}$ is the ongoing annual cost.

```python
def annual_cost_retain(spares_cost, support_cost, outages_per_year, cost_per_outage):
    return spares_cost + support_cost + outages_per_year * cost_per_outage

def annual_cost_migrate(capex, life_years, opex):
    return capex / life_years + opex

retain = annual_cost_retain(spares_cost=30_000, support_cost=20_000,
                            outages_per_year=0.4, cost_per_outage=250_000)
migrate = annual_cost_migrate(capex=600_000, life_years=15, opex=15_000)
print(f"Retain : {retain:,.0f} per year")
print(f"Migrate: {migrate:,.0f} per year")
```

**Output**



```
Retain : 150,000 per year
Migrate: 55,000 per year
```

The figures are illustrative. The most sensitive input is usually the expected outage frequency and cost, which is hard to estimate and tends to be underestimated for aging equipment. Include soft benefits that are real but harder to quantify, such as reduced safety exposure, faster fault finding, access to modern diagnostics, and ability to integrate analytics.

### Obsolescence Management as an Ongoing Program

Migration projects end, but obsolescence does not. Mature organizations run a continuous program.

| Activity | Frequency | Description |
| --- | --- | --- |
| Lifecycle monitoring | Quarterly | Review vendor lifecycle notices against the asset register. |
| Risk re-scoring | Annually or after major changes | Update scores and the migration roadmap. |
| Spares audit | Annually | Count, test, and verify the storage condition of critical spares. |
| Backup verification | Semiannually | Restore a configuration to a test device to prove that backups work. |
| Knowledge capture | Continuous | Record procedures, tribal knowledge, and recorded walk-throughs. |
| Last-time-buy decisions | As announced | Compare buying stock against planned migration timing. |
| Roadmap alignment | Annually | Align network migrations with controller, SCADA, and plant-expansion plans. |
| Standards for new projects | Continuous | Mandate documented, supported, open protocols for new equipment. |

#### Last-Time-Buy Sizing

When a vendor announces end of sale, the stock needed to bridge until migration can be approximated by the Poisson spares model above, plus a margin for hardware that ages faster than modeled. Weigh the purchase against the holding cost and the risk that the migration completes earlier than expected, leaving unused stock.

### Documentation and Knowledge Transfer

- **As-built network drawings** showing topology, addresses, speeds, cable routes, and termination points.
- **Configuration baselines** for every controller, gateway, and switch, stored under version control with a restore procedure that has been tested.
- **Mapping tables and tag lists** as controlled documents.
- **Test records** from FAT, SAT, and parallel runs.
- **Operating and maintenance procedures** for the new network, including fault-finding guides and escalation contacts.
- **Training** for operations and maintenance staff before the cutover, not after.
- **Lessons learned** captured and fed back into the standards for future migrations.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Starting after end of support | No safety margin, so urgent and expensive purchases | Begin planning at the end-of-sale announcement. |
| Inaccurate inventory | Surprises during cutover, such as hidden devices | Reconcile drawings, backups, walk-downs, and traffic capture. |
| Treating the gateway as transparent | Latency, data-quality, and mapping errors | Engineer the gateway, define latency budgets, and test end to end. |
| Byte/word order and addressing errors | Wrong values reach operators | Point-to-point tests with known applied inputs. |
| Underestimating outage windows | Incomplete cutover and forced rollback | Rehearse on a bench, and define go/no-go gates. |
| No rollback path | A failed cutover becomes a prolonged outage | Keep the legacy system reconnectable until the new one is proven. |
| Ignoring security of the new connectivity | Exposure of previously isolated devices | Zone design, firewalls, hardened gateways, monitoring. |
| Loss of knowledge during the project | Future maintainers cannot support the result | Document continuously and train staff. |
| Migrating everything at once | High risk and cost | Prioritize by risk and migrate in phases. |
| Unsupported replacement choices | A new obsolescence problem within years | Select products with published, long lifecycle commitments. **[Unverified: confirm per vendor]** |

**Key Points**

- Obsolescence takes several forms (component, product, software, protocol, skills, documentation), and each creates a distinct risk.
- An accurate inventory, reconciled from drawings, configuration backups, walk-downs, and passive traffic capture, is the foundation of every migration plan.
- Risk scoring and spares modeling turn a vague concern into a ranked, defensible roadmap, although the models are simplified.
- The main strategies are retain, wrap, bridge and phase, replace in place, emulate, and retire, and the right choice depends on criticality, outage tolerance, and remaining plant life.
- Gateways are the migration pivot and need explicit data mapping, latency budgets, quality propagation, and end-to-end verification.
- Cutover needs a rehearsed plan with go/no-go gates and a rollback path, and security must be designed into the new connectivity.
- Obsolescence management is a continuing program with lifecycle monitoring, spares audits, backup verification, and knowledge capture.

**Conclusion**

Legacy network migration is a risk-management exercise as much as a technical one. Success depends on knowing what is installed, understanding which parts of it threaten the plant's operation, and choosing the least disruptive path to a supportable architecture. Staged migrations built around well-engineered gateways, tested mapping tables, rehearsed cutovers, and a standing obsolescence program let a plant retire aging networks without surrendering production or safety. Because vendor lifecycles, regulations, and plant conditions differ, each decision should be confirmed against current vendor documentation and the site's own requirements.

**Related Topics**

- Vendor lifecycle policies and last-time-buy management
- Protocol gateway selection and configuration
- OPC UA as a migration abstraction layer
- Serial-to-Ethernet conversion (Modbus RTU to Modbus TCP)
- DCS and PLC migration kits and phased cutover techniques
- Remote I/O replacement and field rewiring strategies
- IEC 62443 zones, conduits, and security levels for brownfield sites
- Passive OT network monitoring for asset discovery
- Industrial network redundancy (PRP, HSR, RSTP, ring topologies)
- Computerized maintenance management and spare-part strategy
- Validation and change control in regulated plants
- Reverse engineering of undocumented protocols