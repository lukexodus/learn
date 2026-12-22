## IEC/IEEE 60802 Industrial Automation TSN Profile


### Overview

IEC/IEEE 60802 is a joint IEC and IEEE profile standard that constrains Time-Sensitive Networking (TSN) so that bridges, end stations, and controllers from different vendors can interoperate in industrial automation networks. It introduces few new data-plane mechanisms. It selects features, options, defaults, and parameter ranges from existing IEEE 802.1 and IEEE 802.3 standards, then adds industrial-specific management models in YANG.

Terms used throughout:

- **TSN**: a family of IEEE 802.1 Ethernet extensions for bounded-latency, time-synchronized, optionally redundant Layer 2 communication.
- **gPTP (IEEE 802.1AS)**: the generalized Precision Time Protocol profile that distributes a common time base across a bridged network.
- **Time-Aware Shaper (IEEE 802.1Qbv)**: a per-egress-port gate control list that opens and closes queues at scheduled instants within a repeating cycle.
- **CNC / CUC (IEEE 802.1Qcc)**: the Centralized Network Configuration entity computes and installs schedules and paths. The Centralized User Configuration entity represents application requirements.
- **Profile**: a document that narrows optional behavior in base standards to a testable, interoperable subset.

### Standardization Status and Scope

IEC/IEEE 60802:2026 defines TSN profiles for industrial automation by selecting features, options, configurations, defaults, protocols, and procedures of bridges, end stations, and LANs. It also specifies YANG modules for a digital data sheet and for remote procedure calls. Edition 1.0 was released at the end of June 2026 and runs to roughly 220 pages. The project was run jointly by IEC SC 65C/WG18 and IEEE 802, and IEEE SASB approval came on 2026-03-20. The draft series ran from 0.0 in 2018 through 3.4 in 2025, so older material that cites a specific draft number may differ from the published text. [IEC/IEEE 60802:2026 +2](https://scc-ccn.ca/standardsdb/standards/2058859)

The published table of contents includes clauses on industrial application operation, industrial applications, industrial traffic types, security for TSN-IA, and a profile conformance statement (PCS). [technickenormy](https://www.technickenormy.cz/publicdoc/iec_previews/4265403.pdf)

A draft PAR for a revision of the 2026 edition was circulating in July 2026. It cites the inadequacy of base-standard YANG RPCs for industrial use cases as a reason for profile-defined RPCs. Consult the current IEEE 802.1 project page for revision status. [ieee802](https://ieee802.org/1/files/public/docs2026/60802-2026-rev-PAR-0726-v01.pdf)

### Design Goals and Industrial Requirements

The profile targets converged networks where hard-real-time control traffic shares links with engineering, diagnostic, and IT traffic. Commonly cited drivers:

- **Multi-vendor interoperability**: one conformance target for bridges and end stations regardless of the application-layer protocol above them.
- **Deterministic cyclic communication**: bounded latency and jitter for control loops with cycle times from tens of microseconds to a few milliseconds. [Inference: the exact range depends on the use-case class and edition.]
- **Large, multi-hop topologies**: line, ring, star, and tree topologies with many bridge hops. Drafts used a worst-case diameter on the order of 64 hops as a design target. [Unverified: confirm the exact figure and sync-accuracy target in the published edition.]
- **Machine-readable device capability**: schedulers need delay and capability data without manual datasheet lookup, which motivates the YANG digital data sheet.
- **Engineering-time workflow**: commissioning, replacement, and reconfiguration must be automatable.

### Profile Architecture

**Roles**

| Role | Function |
| --- | --- |
| TSN-IA bridge | Forwards frames, runs gPTP, enforces gate schedules, exposes YANG management and a digital data sheet |
| TSN-IA end station | Talker and/or listener, gPTP slave (or grandmaster), transmits according to the network cycle |
| CNC | Discovers topology, computes paths and schedules, configures bridges |
| CUC | Collects stream requirements from end stations and engineering tools, talks to the CNC |
| Grandmaster(s) | Source of working clock and global time |

```mermaid
flowchart TD
    subgraph CP["Control and Management Plane"]
        CUC["CUC: application stream requirements"]
        CNC["CNC: topology, paths, schedules"]
    end
    subgraph DP["Data Plane"]
        ES1["End Station: Controller"]
        BR1["TSN-IA Bridge A"]
        BR2["TSN-IA Bridge B"]
        ES2["End Station: I/O Device"]
    end
    GM["gPTP Grandmaster"]
    CUC <-->|"UNI: requests and status"| CNC
    CNC -->|"NETCONF and YANG: gate schedule, filters, VLAN"| BR1
    CNC -->|"NETCONF and YANG: gate schedule, filters, VLAN"| BR2
    ES1 --- BR1
    BR1 --- BR2
    BR2 --- ES2
    GM -.->|"802.1AS time distribution"| BR1
    BR1 -.->|"802.1AS"| BR2
    BR2 -.->|"802.1AS"| ES2
```

The profile follows the fully centralized configuration model of IEEE 802.1Qcc. Bridges do not signal reservations hop by hop. They receive complete configuration from the CNC. This suits engineered industrial networks, where the stream set is known at commissioning time.

### Traffic Types and Traffic Classes

The profile defines a set of industrial traffic types and maps them onto the eight IEEE 802.1Q priority code points and traffic classes. The normative tables give the exact list and default PCP-to-class mapping. The table below is a conceptual summary.

| Traffic type | Pattern | Typical requirement | Typical mechanism |
| --- | --- | --- | --- |
| Isochronous | Periodic, aligned to the network cycle | Bounded latency, minimal jitter | Scheduled gate window (802.1Qbv) |
| Cyclic | Periodic, not necessarily cycle-aligned | Bounded latency, tolerant of some jitter | Scheduled or strictly prioritized queue |
| Alarms and events | Sporadic, high importance | Bounded latency | Dedicated priority class |
| Configuration and diagnostics | Sporadic, moderate volume | Reliable, not time-critical | Mid-priority class |
| Network control | Protocol traffic (gPTP, LLDP, management) | Must not be starved | Reserved class or window |
| Best effort | Bulk IT traffic | None | Lowest classes, residual bandwidth |

[Inference: the conceptual grouping above is a teaching summary. Authoritative names, class counts, and PCP values come from the published traffic-type clause.]

### Time Synchronization

The profile builds on IEEE 802.1AS-2020 (gPTP). Key characteristics:

- **Two time domains in parallel**: a *working clock* domain for control-loop coordination, which may use an arbitrary epoch, and a *global time* domain traceable to a common time-of-day reference. Domain numbers and roles are profile-defined.
- **Peer-to-peer delay measurement** on every link, with residence-time correction in each bridge.
- **Redundancy**: multiple grandmaster-capable systems and redundant domains for fast failover. The IEEE 802.1ASdm hot-standby work is the relevant base amendment. [Unverified: confirm the normative linkage and failover-time targets in the published edition.]
- **Accuracy target**: drafts specified a worst-case time error budget between any two end stations across the maximum network diameter, on the order of 1 µs. [Unverified: version-dependent.]

A simplified error model, where $N$ is the hop count and $\epsilon_{hop}$ is the per-hop contribution, bounds the worst case by linear accumulation:

$$\epsilon_{path} \le N \cdot \epsilon_{hop}$$

[Inference: real accumulation depends on oscillator quality, timestamp granularity, and rate-ratio filtering. Statistical accumulation may be closer to $\sqrt{N}$ scaling.]

### Scheduled Traffic with Time-Aware Shaping

Each egress port runs a gate control list (GCL) that repeats every cycle. The configured intervals normally sum to the cycle time:

$$\sum_{k=1}^{N_{gcl}} \Delta t_k = T_{cycle}$$

Each entry assigns an 8-bit gate state, one bit per traffic class, for a duration. A frame may start only if its gate is open and the transmission fits before the gate closes. The **guard band** protects a scheduled window from a long best-effort frame still on the wire:

$$t_{guard} = \frac{8 \cdot B_{wire,max}}{R}$$

where $B_{wire,max}$ is the maximum frame size including header, VLAN tag, FCS, preamble, and inter-frame gap, and $R$ is the link rate. For a 1500-byte payload with a VLAN tag, $B_{wire,max} = 1542$ bytes, so $t_{guard} = 12.336\ \mu s$ at 1 Gbit/s and $123.36\ \mu s$ at 100 Mbit/s.

Frame preemption (IEEE 802.1Qbu with IEEE 802.3br) can shrink the guard band to roughly one fragment time. It is an optional capability, and its use depends on end-to-end support across all links on a path.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img">
<title>Time-aware shaper cycle (svg_diagram)</title>
<rect x="0" y="0" width="760" height="320" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Gate Schedule Over One Cycle (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#111111">
<text x="10" y="70">TC6 isochronous</text>
<text x="10" y="115">TC5 cyclic</text>
<text x="10" y="160">TC3 alarms/events</text>
<text x="10" y="205">TC1-0 best effort</text>
</g>
<rect x="140" y="52" width="600" height="26" fill="#e5e7eb" stroke="#9ca3af" />
<rect x="140" y="97" width="600" height="26" fill="#e5e7eb" stroke="#9ca3af" />
<rect x="140" y="142" width="600" height="26" fill="#e5e7eb" stroke="#9ca3af" />
<rect x="140" y="187" width="600" height="26" fill="#e5e7eb" stroke="#9ca3af" />
<rect x="140" y="52" width="90" height="26" fill="#2563eb" />
<rect x="230" y="97" width="110" height="26" fill="#16a34a" />
<rect x="340" y="142" width="60" height="26" fill="#d97706" />
<rect x="400" y="187" width="300" height="26" fill="#6b7280" />
<rect x="700" y="187" width="40" height="26" fill="#ffffff" stroke="#dc2626" stroke-dasharray="4 3" />
<g font-family="sans-serif" font-size="11" fill="#ffffff" text-anchor="middle">
<text x="185" y="69">open</text>
<text x="285" y="114">open</text>
<text x="370" y="159">open</text>
<text x="550" y="204">open</text>
</g>
<text x="720" y="204" font-family="sans-serif" font-size="11" fill="#dc2626" text-anchor="middle">guard</text>
<line x1="140" y1="240" x2="740" y2="240" stroke="#111111" />
<g stroke="#111111">
<line x1="140" y1="235" x2="140" y2="245" />
<line x1="230" y1="235" x2="230" y2="245" />
<line x1="340" y1="235" x2="340" y2="245" />
<line x1="400" y1="235" x2="400" y2="245" />
<line x1="700" y1="235" x2="700" y2="245" />
<line x1="740" y1="235" x2="740" y2="245" />
</g>
<g font-family="sans-serif" font-size="11" fill="#111111" text-anchor="middle">
<text x="140" y="260">t0</text>
<text x="230" y="260">t1</text>
<text x="340" y="260">t2</text>
<text x="400" y="260">t3</text>
<text x="700" y="260">t4</text>
<text x="740" y="260">t0 + T</text>
</g>
<text x="380" y="292" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Illustrative only, not to scale. Class assignments are examples, not normative PCP mappings.</text>
</svg>

### Stream Management and Configuration

The profile uses IEEE 802.1Qcc concepts:

1. **Discovery**: LLDP (IEEE 802.1AB) provides neighbor and topology information.
2. **Capability retrieval**: the CNC reads bridge capabilities, including delay characteristics, from the digital data sheet or from live YANG state.
3. **Requirement submission**: end stations and engineering tools submit talker and listener requirements (interval, maximum frame size, maximum latency) through the CUC.
4. **Computation**: the CNC computes paths, windows, and gate schedules, accounting for link propagation delay and bridge residence time.
5. **Installation**: the CNC pushes configuration to bridges using YANG-modeled management.
6. **Status return**: the CNC reports success or failure and achieved latency to the CUC.

```mermaid
sequenceDiagram
    participant D as End Station
    participant B as TSN-IA Bridge
    participant N as CNC
    participant U as CUC
    D->>B: Link up and LLDP advertisement
    N->>B: NETCONF get of topology and capabilities
    U->>N: Join request with talker and listener groups
    N->>N: Compute paths and gate schedules
    N->>B: NETCONF edit-config with schedule and filters
    N->>U: Status with configured latency
    U->>D: Enable cyclic application communication
```

Bridge forwarding delay is commonly modeled in two parts, where $L$ is frame length:

$$t_{br}(L) = d_{ind} + d_{dep} \cdot L$$

Here $d_{ind}$ is the length-independent delay and $d_{dep}$ is the length-dependent delay per byte. The end-to-end latency of a fully scheduled stream over $n$ links is then bounded by

$$D_{e2e} = \sum_{i=1}^{n}\left(t_{tx,i} + t_{prop,i}\right) + \sum_{j=1}^{n-1} t_{br,j}$$

This assumes no unplanned queuing, which holds when all scheduled windows are aligned and synchronized. [Inference: the exact delay parameterization used in the profile's data sheet may differ from this simplified form.]

### Management Plane: YANG, Digital Data Sheet, and RPCs

- **Protocol**: NETCONF is the primary configuration protocol, carried over a secure transport. [Unverified: confirm whether RESTCONF is required, optional, or absent in the published edition.]
- **Standard YANG modules**: IEEE 802.1Q bridge and scheduled-traffic modules (802.1Qcp, 802.1Qcw) and IETF `ietf-interfaces`.
- **Digital data sheet**: the standard specifies YANG modules defining read-only information available online and offline as a digital data sheet. A CNC can ingest device capabilities before the device is physically attached, which supports offline engineering. [scc-ccn](https://scc-ccn.ca/standardsdb/standards/2058859)
- **Profile-defined RPCs**: the base-standard RPCs were judged unsatisfactory for industrial use cases, so the profile defines its own. [Unverified: the specific RPC set and semantics should be taken from the published YANG modules.] [ieee802](https://ieee802.org/1/files/public/docs2026/60802-2026-rev-PAR-0726-v01.pdf)

### Per-Stream Filtering, Policing, and Redundancy

- **Per-Stream Filtering and Policing (IEEE 802.1Qci)** protects scheduled windows from misbehaving or mis-scheduled talkers by dropping out-of-contract frames at ingress. Modeled in YANG by the PSFP module.
- **Frame Replication and Elimination for Reliability (IEEE 802.1CB)** provides seamless redundancy over disjoint paths. [Unverified: whether it is mandatory, optional, or deferred in the published edition.]
- **Ring topologies** have historically relied on protocols such as IEC 62439-2 MRP or RSTP for non-seamless recovery. The interaction of those with scheduled traffic is deployment-specific and varies by implementation.

### Security

The standard contains a dedicated security clause for TSN-IA. Relevant building blocks and their typical roles:

- **IEC 62443** zone and conduit thinking for network segmentation.
- **IEEE 802.1X** port-based access control for authenticating devices.
- **IEEE 802.1AR** secure device identity (IDevID and LDevID) for onboarding.
- **IEEE 802.1AE MACsec** for link-layer confidentiality and integrity, where supported.
- **NETCONF access control**, typically SSH or TLS transport plus NACM (RFC 8341), so only the CNC can write schedules.

[Unverified: which mechanisms are mandatory and which are informative should be checked against the published security clause.]

A critical design point is that gPTP and the CNC are high-value attack surfaces. A compromised grandmaster or CNC can break determinism network-wide.

### Conformance and Interoperability

The profile includes a **profile conformance statement (PCS)**: a structured checklist where implementers declare support for each mandatory, conditional, and optional feature. Practical implications:

- Device vendors publish a PCS plus the digital data sheet.
- Test labs verify gPTP behavior, gate-schedule accuracy, YANG model compliance, and policing behavior.
- Behavior beyond the PCS, such as application-layer protocol timing, remains outside the profile.

### Relationship to Other Standards and Ecosystems

| Standard or initiative | Relationship |
| --- | --- |
| IEEE 802.1Q, 802.1AS, 802.1CB, 802.1Qcc | Base standards the profile selects from |
| IEEE 802.1BA | Audio-video bridging profile, an earlier, less industrial profile |
| IEEE 802.1DG | Automotive in-vehicle TSN profile, a sibling profile for a different domain |
| IEC 62443 | Industrial cybersecurity framework referenced for security |
| OPC UA FX, PROFINET, CIP, CC-Link IE TSN | Application-layer or fieldbus ecosystems that use or align with TSN. Alignment with this profile varies by technology and release |

### Practical Schedule Calculation

**Example**

The script computes window sizes for one egress port at 1 Gbit/s with a 1 ms cycle. It ignores propagation and bridge delay offsets, which a real CNC adds.

```python
from dataclasses import dataclass

LINK_BPS = 1_000_000_000


def wire_bytes(payload: int) -> int:
    frame = max(payload + 22, 64)  # 14 hdr + 4 VLAN + payload + 4 FCS, 64 B minimum
    return frame + 20              # 8 preamble/SFD + 12 inter-frame gap


def tx_time_us(payload: int, bps: int = LINK_BPS) -> float:
    return wire_bytes(payload) * 8 / bps * 1e6


@dataclass
class Window:
    name: str
    streams: int
    payload: int


def plan(cycle_us: float, windows: list[Window], be_max_payload: int = 1500) -> None:
    cursor = 0.0
    print(f"cycle = {cycle_us:.1f} us")
    for w in windows:
        dur = w.streams * tx_time_us(w.payload)
        print(f"{w.name:<12} open={cursor:8.3f} us  close={cursor + dur:8.3f} us  ({dur:7.3f} us)")
        cursor += dur
    guard = tx_time_us(be_max_payload)
    be_close = cycle_us - guard
    print(f"{'best-effort':<12} open={cursor:8.3f} us  close={be_close:8.3f} us  ({be_close - cursor:7.3f} us)")
    print(f"guard band = {guard:.3f} us, scheduled utilization = {cursor / cycle_us:.1%}")


plan(1000.0, [
    Window("isochronous", 40, 64),
    Window("cyclic", 20, 200),
    Window("alarms", 10, 100),
])
```

**Output**

```text
cycle = 1000.0 us
isochronous  open=   0.000 us  close=  33.920 us  ( 33.920 us)
cyclic       open=  33.920 us  close=  72.640 us  ( 38.720 us)
alarms       open=  72.640 us  close=  84.000 us  ( 11.360 us)
best-effort  open=  84.000 us  close= 987.664 us  (903.664 us)
guard band = 12.336 us, scheduled utilization = 8.4%
```

### Example Gate Control Configuration

The following NETCONF payload encodes the schedule above for one port. It is illustrative. Module revisions, namespaces, and node names depend on the IEEE 802.1Q YANG revision implemented, and the gate-bit-to-traffic-class mapping is an example only.

```xml
<config xmlns="urn:ietf:params:xml:ns:netconf:base:1.0">
  <interfaces xmlns="urn:ietf:params:xml:ns:yang:ietf-interfaces">
    <interface>
      <name>eth1</name>
      <gate-parameter-table xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-sched">
        <gate-enabled>true</gate-enabled>
        <admin-gate-states>255</admin-gate-states>
        <admin-base-time>
          <seconds>1790000000</seconds>
          <nanoseconds>0</nanoseconds>
        </admin-base-time>
        <admin-cycle-time>
          <numerator>1</numerator>
          <denominator>1000</denominator>
        </admin-cycle-time>
        <admin-control-list>
          <gate-control-entry>
            <index>0</index>
            <operation-name>set-gate-states</operation-name>
            <sgs-params>
              <gate-states-value>64</gate-states-value>
              <time-interval-value>33920</time-interval-value>
            </sgs-params>
          </gate-control-entry>
          <gate-control-entry>
            <index>1</index>
            <operation-name>set-gate-states</operation-name>
            <sgs-params>
              <gate-states-value>32</gate-states-value>
              <time-interval-value>38720</time-interval-value>
            </sgs-params>
          </gate-control-entry>
          <gate-control-entry>
            <index>2</index>
            <operation-name>set-gate-states</operation-name>
            <sgs-params>
              <gate-states-value>8</gate-states-value>
              <time-interval-value>11360</time-interval-value>
            </sgs-params>
          </gate-control-entry>
          <gate-control-entry>
            <index>3</index>
            <operation-name>set-gate-states</operation-name>
            <sgs-params>
              <gate-states-value>3</gate-states-value>
              <time-interval-value>903664</time-interval-value>
            </sgs-params>
          </gate-control-entry>
          <gate-control-entry>
            <index>4</index>
            <operation-name>set-gate-states</operation-name>
            <sgs-params>
              <gate-states-value>0</gate-states-value>
              <time-interval-value>12336</time-interval-value>
            </sgs-params>
          </gate-control-entry>
        </admin-control-list>
        <config-change>true</config-change>
      </gate-parameter-table>
    </interface>
  </interfaces>
</config>
```

The five intervals sum to 1,000,000 ns, matching the 1 ms cycle. The final entry closes all gates for one maximum-frame time to realize the guard band.

### Design Guidelines and Common Pitfalls

- **Verify time sync before enabling schedules.** A schedule applied while bridges disagree on time causes frames to miss windows. Gate the activation on gPTP lock status.
- **Schedule from measured, not nominal, delays.** Use the digital data sheet values, then validate with on-wire timestamps.
- **Leave headroom.** Reserve spare capacity in each window for jitter, reconfiguration, and added streams.
- **Do not starve network control.** Gates that never open for gPTP, LLDP, or management traffic can destabilize synchronization or lock out the CNC.
- **Plan base-time changes.** Activate new schedules at a future base time so all bridges switch together. Behavior during transitions varies by implementation.
- **Enable ingress policing for scheduled classes** so a faulty talker cannot consume another stream's window.
- **Treat the CNC and grandmaster as critical infrastructure** with redundancy, authentication, and monitoring.

**Key Points**

- IEC/IEEE 60802 is a profile: it selects and constrains existing TSN features rather than defining a new forwarding mechanism.
- It was published as Edition 1.0 in June 2026 after a long draft history, so pre-publication drafts may differ from the final text.
- The architecture is fully centralized: a CNC and CUC configure bridges through NETCONF and YANG.
- Determinism depends on gPTP synchronization plus 802.1Qbv gate schedules, with optional preemption, policing, and redundancy.
- YANG modules for the digital data sheet and profile-specific RPCs distinguish the profile from a bare feature list.
- Conformance is expressed through a PCS, enabling multi-vendor interoperability testing.

**Conclusion**

IEC/IEEE 60802 turns the TSN toolbox into a testable industrial interoperability target. It fixes synchronization, shaping, configuration, and management choices so that controllers, I/O, and network infrastructure from different vendors can share one deterministic network. Implementers should treat the published standard's normative tables and YANG modules as authoritative and confirm any version-dependent parameter against the final text.

**Related Topics**

- IEEE 802.1AS-2020 gPTP: multiple domains and hot-standby redundancy (802.1ASdm)
- IEEE 802.1Qbv Time-Aware Shaper and gate control list design
- IEEE 802.1Qbu and IEEE 802.3br frame preemption
- IEEE 802.1Qci per-stream filtering and policing
- IEEE 802.1CB frame replication and elimination for reliability
- IEEE 802.1Qcc stream reservation and centralized configuration models
- NETCONF, RESTCONF, and YANG tooling for TSN configuration
- IEC 62443 security for industrial networks and IEEE 802.1X, 802.1AR, and 802.1AE
- OPC UA FX, PROFINET over TSN, and CIP over TSN
- Schedule synthesis algorithms (SMT, ILP, heuristic) for CNC implementations
- TSN conformance and interoperability testing