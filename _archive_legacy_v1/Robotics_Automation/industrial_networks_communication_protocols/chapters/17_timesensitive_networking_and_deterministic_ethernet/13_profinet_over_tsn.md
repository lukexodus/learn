## PROFINET over TSN


### Overview

PROFINET over TSN runs the PROFINET IO application model on standard IEEE 802.1 Time-Sensitive Networking (TSN) Ethernet mechanisms instead of the dedicated hardware scheduling used by PROFINET IRT. PROFINET IO uses controllers, devices, supervisors, application relationships and communication relationships, all exchanged as Ethertype `0x8892` frames. TSN supplies the layer-2 determinism: synchronized time, scheduled transmission, stream reservation and seamless redundancy.

PI integrated TSN into PROFINET specification V2.4 as an additional layer-2 technology within the existing PROFINET architecture. The aim is that proven PROFINET applications and architectures remain usable. [profibus](https://www.profibus.com/technologies/profinet-over-tsn)

**Key Points**

- The PROFINET IO engineering model (GSDML, modules/submodules, AR/CR) is preserved. Only the real-time transport and its configuration change.
- TSN removes the need for proprietary IRT ASICs, so control traffic, OPC UA, MQTT and IT traffic can share one converged network.
- Determinism comes from a time-aware schedule computed by a central configuration entity, not from priority alone.
- Coexistence with legacy PROFINET RT devices is a design goal, so brownfield plants can migrate incrementally.

### Background Refreshers

- **Time-Sensitive Networking (TSN):** a family of IEEE 802.1 and 802.3 standards that add bounded latency, time synchronization, traffic shaping, reservation and redundancy to standard switched Ethernet.
- **gPTP (IEEE 802.1AS):** the generalized Precision Time Protocol profile used to distribute a common time base to bridges and end stations.
- **Time-Aware Shaper (TAS, IEEE 802.1Qbv):** a per-egress-port gate on each traffic-class queue, driven by a periodic Gate Control List (GCL), which opens and closes queues at exact times.
- **PROFINET IRT:** the earlier isochronous mechanism, which reserves a dedicated "red" time phase in each cycle using PTCP synchronization and dedicated switch hardware.

### Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="780" height="420" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">PROFINET over TSN Reference Architecture (svg_diagram)</text>
<rect x="60" y="45" width="200" height="60" rx="6" fill="#e8f0fe" stroke="#1a56b0" stroke-width="1.5" />
<text x="160" y="68" text-anchor="middle" fill="#111111" font-weight="bold">Engineering Tool / CUC</text>
<text x="160" y="88" text-anchor="middle" fill="#111111">GSDML import, stream requests</text>
<rect x="520" y="45" width="200" height="60" rx="6" fill="#e8f0fe" stroke="#1a56b0" stroke-width="1.5" />
<text x="620" y="68" text-anchor="middle" fill="#111111" font-weight="bold">CNC</text>
<text x="620" y="88" text-anchor="middle" fill="#111111">Topology + schedule computation</text>
<line x1="260" y1="75" x2="520" y2="75" stroke="#1a56b0" stroke-width="1.5" />
<text x="390" y="68" text-anchor="middle" fill="#111111">802.1Qcc UNI / user-network</text>
<rect x="290" y="150" width="200" height="50" rx="6" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="390" y="171" text-anchor="middle" fill="#111111" font-weight="bold">TSN Bridge A (gPTP GM path)</text>
<text x="390" y="189" text-anchor="middle" fill="#111111">TAS + 802.1Qci + 802.1CB</text>
<rect x="110" y="250" width="180" height="50" rx="6" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="200" y="271" text-anchor="middle" fill="#111111" font-weight="bold">TSN Bridge B</text>
<text x="200" y="289" text-anchor="middle" fill="#111111">TAS + LLDP</text>
<rect x="490" y="250" width="180" height="50" rx="6" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="580" y="271" text-anchor="middle" fill="#111111" font-weight="bold">TSN Bridge C</text>
<text x="580" y="289" text-anchor="middle" fill="#111111">TAS + LLDP</text>
<line x1="350" y1="200" x2="230" y2="250" stroke="#333333" stroke-width="2" />
<line x1="430" y1="200" x2="550" y2="250" stroke="#333333" stroke-width="2" />
<line x1="290" y1="275" x2="490" y2="275" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" />
<text x="390" y="268" text-anchor="middle" fill="#111111">redundant path (802.1CB)</text>
<line x1="620" y1="105" x2="440" y2="150" stroke="#1a56b0" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="620" y1="105" x2="200" y2="250" stroke="#1a56b0" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="620" y1="105" x2="580" y2="250" stroke="#1a56b0" stroke-width="1.5" stroke-dasharray="3,3" />
<text x="700" y="140" fill="#1a56b0">NETCONF / YANG</text>
<text x="700" y="156" fill="#1a56b0">(GCL, filters)</text>
<rect x="30" y="350" width="150" height="46" rx="6" fill="#e6f4ea" stroke="#1e7a34" stroke-width="1.5" />
<text x="105" y="370" text-anchor="middle" fill="#111111" font-weight="bold">IO Controller</text>
<text x="105" y="386" text-anchor="middle" fill="#111111">PLC (talker/listener)</text>
<rect x="215" y="350" width="150" height="46" rx="6" fill="#e6f4ea" stroke="#1e7a34" stroke-width="1.5" />
<text x="290" y="370" text-anchor="middle" fill="#111111" font-weight="bold">IO Device (TSN)</text>
<text x="290" y="386" text-anchor="middle" fill="#111111">Drive / I/O block</text>
<rect x="415" y="350" width="150" height="46" rx="6" fill="#e6f4ea" stroke="#1e7a34" stroke-width="1.5" />
<text x="490" y="370" text-anchor="middle" fill="#111111" font-weight="bold">IO Device (TSN)</text>
<text x="490" y="386" text-anchor="middle" fill="#111111">Sensor node</text>
<rect x="600" y="350" width="150" height="46" rx="6" fill="#f3f3f3" stroke="#666666" stroke-width="1.5" />
<text x="675" y="370" text-anchor="middle" fill="#111111" font-weight="bold">Legacy RT Device</text>
<text x="675" y="386" text-anchor="middle" fill="#111111">Priority-tagged only</text>
<line x1="105" y1="350" x2="170" y2="300" stroke="#333333" stroke-width="2" />
<line x1="290" y1="350" x2="230" y2="300" stroke="#333333" stroke-width="2" />
<line x1="490" y1="350" x2="560" y2="300" stroke="#333333" stroke-width="2" />
<line x1="675" y1="350" x2="610" y2="300" stroke="#333333" stroke-width="2" />
</svg>

The architecture follows the IEEE 802.1Qcc **fully centralized** configuration model:

| Role | Function in PROFINET over TSN |
| --- | --- |
| CUC (Centralized User Configuration) | Typically integrated with the engineering system and IO controller. It knows the IO cycle times, frame sizes and device relationships, and turns them into stream requirements. |
| CNC (Centralized Network Configuration) | Discovers the topology (LLDP), computes gate schedules and paths, and programs the bridges. |
| TSN Bridges | Enforce schedules with TAS, police streams with 802.1Qci, and replicate and eliminate frames with 802.1CB. |
| IO Controller / IO Device | Talkers and listeners of cyclic PROFINET RT frames. They must be time-synchronized and, for scheduled streams, must transmit at the scheduled instants. |

### Protocol and Standards Mapping

| Function | PROFINET IRT (legacy) | PROFINET over TSN |
| --- | --- | --- |
| Time sync | PTCP (IEC 61158) | gPTP, IEEE 802.1AS |
| Scheduled transmission | Red phase in dedicated ASICs | IEEE 802.1Qbv TAS |
| Interference control | Reserved phase and fragmentation | Guard bands, optionally frame preemption (IEEE 802.1Qbu / 802.3br) |
| Stream policing | Not applicable | IEEE 802.1Qci (per-stream filtering and policing) |
| Redundancy | MRP (ring) and MRPD | IEEE 802.1CB FRER (seamless) alongside MRP for non-critical use |
| Topology discovery | LLDP + PROFINET extensions | LLDP (IEEE 802.1AB) plus PROFINET extensions, also used by the CNC |
| Network configuration | Engineering-tool-derived, vendor-specific | IEEE 802.1Qcc UNI and NETCONF/YANG (e.g. IEEE 802.1Qcp, 802.1Qcw) |
| Application layer | PROFINET IO | PROFINET IO (unchanged) |

The V2.4 announcement describes the TSN gains as guaranteed latency and quality of service, high-precision time synchronization and seamless media redundancy on standard Ethernet hardware. [arcweb](https://www.arcweb.com/blog/profinet-tsn-specification-complete)

### Conformance Classes and Compatibility

PROFINET defines Conformance Classes A, B and C. Class A covers basic RT communication, Class B adds network diagnostics and topology, and Class C adds IRT synchronization. Vendor material refers to the TSN-based class as Conformance Class D. Final designations, certification scope and test availability are version- and vendor-dependent [Unverified], so consult the current PI documentation before committing to a product plan. [profinet](https://us.profinet.com/resources/development/)

**Key Points**

- IRT and TSN-scheduled traffic are **not wire-compatible**. An IRT red phase cannot be reinterpreted as a TAS window, so IRT and TSN-scheduled devices belong in separate domains or separate cells.
- Non-scheduled PROFINET RT devices can coexist on a TSN network if the bridges classify their frames (VLAN PCP) into a non-scheduled class.
- The mechanisms are the same across vendors, but engineering tooling for schedule generation remains largely vendor-specific.

### Traffic Classes and Gate Mapping

A typical eight-queue mapping for a PROFINET over TSN cell is shown below. The exact PCP-to-class assignments are defined by the PI specification and the applicable profile, so this is an illustrative design pattern [Inference].

| Traffic type | Example PCP/TC | Shaping |
| --- | --- | --- |
| Scheduled cyclic PROFINET RT (isochronous) | 7 | TAS-protected window |
| Non-scheduled cyclic RT (legacy RT_CLASS_1-like) | 6 | Strict priority or reserved bandwidth |
| Alarms and time-critical acyclic | 5 | Strict priority, policed |
| gPTP | 4 or reserved | Highest-priority or protected window |
| Diagnostics, DCP, RPC/UDP | 1-3 | Weighted / strict priority |
| Best effort (IT, OPC UA, HTTP) | 0 | Open outside protected windows |

### Timing Model

**Frame transmission time.** For a frame of $L_f$ bytes (including FCS) on a link of rate $R$, adding 8 bytes of preamble/SFD and 12 bytes of inter-frame gap:

$$t_{tx}=\frac{8\,(L_f+8+12)}{R}$$

**End-to-end latency bound.** For a store-and-forward path through $h$ bridges (so $h+1$ links), with a scheduled stream and no queueing:

$$D_{e2e}=(h+1)\,(t_{tx}+t_{prop})+h\,t_{proc}$$

**Guard band.** Without preemption, the TAS must close lower-priority gates early by at least one maximum-size frame so that no frame is still on the wire when a protected window opens:

$$t_{guard}\ge t_{tx}(L_{max})$$

**Example**

A controller sends 32 cyclic output frames per 1 ms cycle over a 100 Mbit/s link, each carrying 40 bytes of IO data.

- Frame length: 14 (MAC header) + 4 (VLAN tag) + 2 (FrameID) + 40 (data) + 4 (APDU status) + 4 (FCS) = 68 bytes, so 88 bytes on the wire.
- $t_{tx}=\dfrac{8\cdot 88}{100\times10^{6}}=7.04\ \mu s$
- 32 frames need $32\times7.04=225.3\ \mu s$, which is 22.5% of the cycle on the controller egress port.
- A 250 µs scheduled window holds up to 35 such frames.
- For $h=3$ bridges, with $t_{prop}=0.5\ \mu s$ and an assumed $t_{proc}=3\ \mu s$: $D_{e2e}=4(7.04+0.5)+3(3)\approx39.2\ \mu s$.
- Guard band for a 1522-byte frame at 100 Mbit/s: $\dfrac{8\cdot1542}{100\times10^{6}}\approx123.4\ \mu s$, which is about 12% of the cycle. At 1 Gbit/s it drops to about 12.3 µs, or about 1.2%.

The guard-band overhead at 100 Mbit/s is the main motivation for frame preemption or higher link rates.

### Example Gate Control List

A 1 ms TAS cycle on a 100 Mbit/s egress port. Gate mask bit $n$ corresponds to traffic class $n$.

| Entry | Duration | Gate mask (TC7 to TC0) | Purpose |
| --- | --- | --- | --- |
| 0 | 250 µs | `1000 0000` (0x80) | Scheduled PROFINET cyclic |
| 1 | 150 µs | `0100 0000` (0x40) | Non-scheduled RT / reserved streams |
| 2 | 476 µs | `0011 1111` (0x3F) | Alarms, acyclic, best effort |
| 3 | 124 µs | `0000 0000` (0x00) | Guard band before next cycle |

The entries sum to the 1000 µs cycle. gPTP frames are often given their own protected class or a permanently open high-priority slot, depending on the device's shaper design [Inference].

### Bridge Configuration (NETCONF/YANG)

A CNC typically programs bridges through the IEEE 802.1Q scheduling YANG model. The snippet below is illustrative. Element names and model revisions vary by bridge vendor and standard revision.

```xml
<interfaces xmlns="urn:ietf:params:xml:ns:yang:ietf-interfaces">
  <interface>
    <name>eth1</name>
    <bridge-port xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-bridge">
      <gate-parameters xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-sched">
        <gate-enabled>true</gate-enabled>
        <admin-gate-states>255</admin-gate-states>
        <admin-control-list-length>4</admin-control-list-length>
        <admin-control-list>
          <index>0</index>
          <operation-name>set-gate-states</operation-name>
          <sgs-params>
            <gate-states-value>128</gate-states-value>
            <time-interval-value>250000</time-interval-value>
          </sgs-params>
        </admin-control-list>
        <admin-cycle-time>
          <numerator>1000000</numerator>
          <denominator>1000000000</denominator>
        </admin-cycle-time>
        <config-change>true</config-change>
      </gate-parameters>
    </bridge-port>
  </interface>
</interfaces>
```

### End-Station Example (Linux)

On a Linux-based controller or gateway, a TAS-aligned transmit schedule can be configured with `taprio`. The device must be synchronized first, for example with `linuxptp`. This is a generic end-station illustration, not a PROFINET stack configuration.

```bash
# 1. Synchronize NIC clock and system clock (gPTP profile)
ptp4l -i eth0 -f /usr/share/doc/linuxptp/configs/gPTP.cfg -m &
phc2sys -s eth0 -c CLOCK_REALTIME -w -m &

# 2. Time-aware transmit schedule (1 ms cycle, TC2 = scheduled)
tc qdisc replace dev eth0 parent root handle 100 taprio \
  num_tc 3 \
  map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 \
  queues 1@0 1@1 2@2 \
  base-time 1000000000 \
  sched-entry S 04 250000 \
  sched-entry S 02 150000 \
  sched-entry S 01 600000 \
  clockid CLOCK_TAI \
  flags 0x2
```

**Output**

`ptp4l` reports the servo state (`s0`, `s1`, `s2`) and the master offset. Locked operation (`s2`) with a small offset is a precondition for a scheduled stream. `tc qdisc show dev eth0` lists the active `taprio` entries. Behavior depends on NIC driver and offload support (`flags 0x2` requests full hardware offload).

### Engineering and Startup Workflow

```mermaid
sequenceDiagram
    participant ENG as Engineering Tool (CUC)
    participant CNC as CNC
    participant BR as TSN Bridges
    participant IOC as IO Controller
    participant IOD as IO Device
    ENG->>ENG: Import GSDML and define IO cycle times
    BR->>CNC: LLDP topology and capabilities
    ENG->>CNC: Stream requests (talker, listener, size, interval, max latency)
    CNC->>CNC: Compute paths and gate schedules
    CNC->>BR: NETCONF/YANG gate control lists, filters, FRER
    CNC->>ENG: Stream status and configuration result
    ENG->>IOC: Download configuration
    IOC->>IOD: DCP discovery and RPC Connect (AR establishment)
    IOD-->>IOC: Connect response
    IOC->>IOD: Cyclic RT frames in scheduled windows
    IOD->>IOC: Cyclic RT frames in scheduled windows
```

**Key Points**

- The schedule must be installed on every bridge along the path before cyclic data flows. A misaligned or missing GCL on one hop can break the guarantee.
- gPTP must be locked before scheduled transmission starts, and the bridges' base times must reference the same time domain.
- Changing IO cycle times, adding devices or altering the topology generally requires schedule recomputation.

### Time Synchronization Considerations

- IEEE 802.1AS-2020 supports multiple time domains. The IEC/IEEE 60802 industrial profile work distinguishes a **working clock** domain, used to align schedules, from a **global time** domain traceable to an external reference such as UTC. Exact requirements are draft- and version-dependent [Unverified].
- Industrial profiles target sub-microsecond to about 1 µs accuracy across large hop counts. Achievable accuracy depends on hardware timestamping, cable asymmetry compensation and grandmaster quality.
- Sync loss must be handled deterministically. Devices typically fall back to a safe state or raise a PROFINET diagnostic when the time base is invalid.

### Redundancy

Legacy PROFINET redundancy uses the Media Redundancy Protocol (MRP, IEC 62439-2), which reconfigures a ring after a fault with a recovery time that is not zero. TSN adds **Frame Replication and Elimination for Reliability (FRER, IEEE 802.1CB)**. Frames are duplicated at the source or a bridge, sent over disjoint paths, and duplicates are removed at the listener using sequence numbers.

$$P_{loss}\approx p_1\cdot p_2$$

for independent paths with individual loss probabilities $p_1$ and $p_2$. FRER doubles bandwidth consumption for protected streams, so use it selectively for critical control and safety-related traffic.

### Standardization Status and Ecosystem

- PI has said the V2.4 specification work is complete, and the three parts of the document are downloadable from the PI website. [profibus](https://www.profibus.com/technologies/profinet-over-tsn)
- A TSN profile for industrial automation, based on use cases and the relevant IEEE Ethernet standards, was described as still under development, with the PROFINET specification also being updated through the IEC 61158 maintenance cycle. That IEC/IEEE 60802 profile is what will drive multi-vendor interoperability. Check the current publication status, which may have changed. [profibus](https://www.profibus.com/technologies/profinet-over-tsn)
- PI launched a PROFINET community stack project, a shared C library holding the core PROFINET telegram structures and state machines. Device manufacturers and technology suppliers adapt it to their own hardware, operating system and application interfaces. [controleng](https://www.controleng.com/profinet-community-stack-launched-to-support-tsn/)
- The V2.4 announcement noted that field experience and the joint IEC/IEEE 60802 work still had to be incorporated, along with new topics such as 10 Mbit/s, APL and cybersecurity. [arcweb](https://www.arcweb.com/blog/profinet-tsn-specification-complete)
- Vendor engineering environments generally act as the CUC/CNC front end today, and interoperable third-party CNC use is still maturing [Inference].

### Migration Strategy

1. **Assess brownfield:** inventory RT, IRT and non-PROFINET traffic, cycle times, topologies and Netload.
2. **Introduce TSN-capable bridges at the core or aggregation layer** first, keeping legacy devices on priority-tagged RT classes.
3. **Deploy gPTP** and validate synchronization quality with logging before enabling schedules.
4. **Move critical cells** to scheduled streams device by device, verifying per-hop latency and jitter.
5. **Enable policing (802.1Qci) and FRER** for critical streams once baseline behavior is stable.
6. **Retire IRT-only segments** as the devices reach end of life, since IRT and TSN scheduling are not interchangeable.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Cyclic frames arrive with jitter | gPTP not locked, or a gate misaligned on one hop | `ptp4l` offset logs, per-bridge GCL base time and cycle time |
| Periodic frame drops at cycle boundary | Guard band too small, or best-effort frame overrunning | Recompute $t_{guard}$, and check for preemption support on both link partners |
| AR fails to establish | DCP/RPC traffic blocked by class or VLAN mapping | Verify the acyclic traffic class is open in a window and VLAN membership is correct |
| Policed frames dropped | 802.1Qci filter more restrictive than actual traffic | Compare stream ID and max frame size or interval against the configured filter |
| Stream rejected by CNC | Insufficient windows or path conflict | Review requested interval, size and latency against link capacity |

Useful Wireshark display filters include `pn_rt` (PROFINET real-time), `pn_dcp` and `ptp`. Capture with hardware timestamping where possible so schedule adherence can be verified against sub-microsecond timing.

### Design Guidelines

- Choose the cycle time from the fastest actual application need. Faster cycles enlarge the fixed guard-band share of each cycle.
- Prefer 1 Gbit/s trunks in scheduled domains. Use 100 Mbit/s edge links only where the frame budget demands little scheduled bandwidth.
- Keep hop counts and TAS window counts modest, since schedule complexity grows quickly with topology and stream count.
- Reserve headroom of 20-30% in scheduled windows for engineering changes [Inference, common practice].
- Separate the time-domain design (which devices share a working clock) from the traffic design early in the project.
- Treat security as a layered concern. TSN provides isolation and policing, not authentication or encryption, so combine it with PROFINET security mechanisms and network segmentation.

**Conclusion**

PROFINET over TSN keeps the PROFINET IO application model and replaces the proprietary IRT scheduling with standard IEEE 802.1 mechanisms: gPTP synchronization, TAS gating, stream policing, FRER redundancy and centralized YANG-based configuration. The main engineering effort shifts from hardware selection to schedule design, time-sync quality and configuration tooling. Interoperability across vendors depends on the maturing IEC/IEEE 60802 profile and PROFINET tooling. Behavior and certification details may vary by specification revision and product.

**Related Topics**

- IEEE 802.1AS-2020 gPTP: multiple time domains, hardware timestamping, sync accuracy budgets
- IEEE 802.1Qbv Time-Aware Shaper: GCL design, guard bands and schedule synthesis algorithms
- IEEE 802.1Qbu / 802.3br: frame preemption and its interaction with guard bands
- IEEE 802.1Qcc and YANG models: CUC/CNC interfaces, NETCONF, RESTCONF
- IEEE 802.1CB FRER: sequence recovery, path disjointness, latent error detection
- IEEE 802.1Qci: per-stream filtering and policing, and 802.1Qcr Asynchronous Traffic Shaping
- IEC/IEEE 60802: TSN profile for industrial automation
- PROFINET IRT vs TSN migration and mixed-network design
- PROFINET security classes and network segmentation
- Interworking with OPC UA over TSN, EtherNet/IP over TSN and CC-Link IE TSN
- PROFINET APL and 10BASE-T1L integration
- TSN schedule synthesis: ILP, SMT and heuristic approaches