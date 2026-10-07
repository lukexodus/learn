## Convergence Time and Failover Testing


### Overview

**Convergence time** is the interval between the occurrence of a fault (link break, node failure, power loss) and the moment the network again delivers traffic correctly along a valid path. **Failover testing** is the disciplined practice of injecting faults, measuring that interval and its side effects, and comparing results with the requirements of the application.

In industrial networks, the relevant question is rarely "does the network recover?" but "does it recover *fast enough* for the application to survive?" A PLC-to-I/O connection with a 10 ms update rate and a watchdog multiplier of 3 tolerates a disruption of a few tens of milliseconds. A SCADA polling loop with a 2 s timeout tolerates several seconds. A protection relay exchanging GOOSE messages tolerates almost none.

**Key Points**

- Convergence time must be defined relative to the **application tolerance**, not to the protocol's advertised figure.
- The measured value is a **distribution**, not a single number. Worst case, percentiles, and variability matter more than the average.
- Recovery has several phases (detection, decision, reconfiguration, forwarding restoration, application resynchronization), and any of them can dominate.
- Failback (return to the normal state) can cause a second disruption and must be tested separately.
- Vendor figures are typically obtained under ideal conditions [Unverified for any specific installation], so the installed network must be measured.

### Terminology

| Term | Definition |
| --- | --- |
| Convergence time | Time from fault to restoration of a consistent, forwarding topology |
| Recovery time | Time from fault to restoration of end-to-end application traffic (includes application-level effects) |
| Failover | Transfer of traffic or function from the failed element to its redundant counterpart |
| Failback / Fallback | Return to the original element or path after repair |
| Switchover | Deliberate (often manual) transfer to the redundant element |
| Zero recovery time | Redundancy in which no frames are lost during a single fault (PRP, HSR) |
| Packet loss window | Number of frames lost, or the duration during which frames are lost, during a failover |
| Application tolerance | Maximum disruption the process or control application can absorb |
| RTO / RPO | Recovery Time Objective / Recovery Point Objective (service restoration time and tolerable data loss) |
| Blackout time | Period with no traffic delivered on the affected flow |
| Reconvergence | Convergence occurring after a topology change (including repair) |

### Anatomy of a Failover

Total recovery time can be decomposed:

$$T_{recovery} = T_{detect} + T_{propagate} + T_{compute} + T_{program} + T_{app}$$

| Component | Meaning | Typical Influencers |
| --- | --- | --- |
| $T_{detect}$ | Time for the fault to be recognized | Link-down detection, hello/keepalive interval and miss count, loss-of-signal debounce |
| $T_{propagate}$ | Time to inform other nodes | Topology change notification, ring manager notification, frame forwarding delay per hop |
| $T_{compute}$ | Time to select the new path/role | Spanning tree calculation, election, timers |
| $T_{program}$ | Time to reprogram forwarding | MAC table flush and relearning, hardware table updates, multicast group rebuild |
| $T_{app}$ | Time for the application to resume | Connection re-establishment, watchdog re-arming, re-subscription, output resynchronization |

```mermaid
sequenceDiagram
    participant F as Fault Event
    participant D as Detection
    participant N as Network Reconfiguration
    participant W as Forwarding Restored
    participant A as Application Resumes
    F->>D: Link/node failure
    Note over F,D: T_detect
    D->>N: Notify / recompute topology
    Note over D,N: T_propagate + T_compute
    N->>W: Reprogram forwarding tables
    Note over N,W: T_program
    W->>A: Traffic flows again
    Note over W,A: T_app (reconnect, resync)
    Note over F,A: T_recovery (end-to-end)
```

### Convergence Characteristics of Redundancy Mechanisms

The following figures are typical orders of magnitude cited in standards and vendor literature. Actual values depend on topology size, hardware, configuration, and firmware, and must be verified [Unverified for any specific product].

| Mechanism | Layer | Typical Recovery | Determinism | Notes |
| --- | --- | --- | --- | --- |
| STP (IEEE 802.1D) | 2 | 30 to 50 s | Low | Legacy; timer-driven (max age, forward delay) |
| RSTP (IEEE 802.1w) | 2 | Tens of ms to several seconds | Moderate | Depends on topology, edge-port config, proposal/agreement handshake |
| MSTP (IEEE 802.1s) | 2 | Similar to RSTP per instance | Moderate | Multiple instances add complexity |
| MRP (IEC 62439-2) | 2 | Configurable, commonly 10 / 30 / 200 ms profiles | High | Ring manager; ring size limits apply |
| DLR (ODVA) | 2 | Typically in the low tens of ms | High | Ring supervisor; EtherNet/IP device-level rings |
| HSR (IEC 62439-3) | 2 | Zero | Very high | Ring of dual-attached nodes; duplicate frames |
| PRP (IEC 62439-3) | 2 | Zero | Very high | Two independent LANs; duplicate discard at receiver |
| Link aggregation (LACP) | 2 | Tens of ms (detection) to seconds (LACP timers) | Moderate | Fast LACP timers shorten detection |
| VRRP / HSRP | 3 | Sub-second to seconds | Moderate | Tunable timers; BFD accelerates detection |
| OSPF/BGP with BFD | 3 | Sub-second with BFD tuning | Moderate | SPF throttling and LSA timers influence |
| Controller hot-standby | Application | Tens to hundreds of ms | High | Depends on platform and sync |
| OPC UA / SCADA server failover | Application | Seconds to minutes | Low | Reconnect and subscription recreation |

**Consolidated view (approximate ordering, fastest to slowest)**

```plaintext
Zero-recovery (PRP, HSR)  <  Ring protocols (MRP, DLR)  <  Tuned RSTP  <  L3 with BFD  <  Default RSTP/LACP  <  Server/App failover  <  Legacy STP
```

### Detection Mechanisms

Detection is often the largest controllable contributor.

| Mechanism | Detection Basis | Approximate Time Scale |
| --- | --- | --- |
| Physical link-down (loss of signal / link pulse) | Layer 1 | Milliseconds (debounce configurable) |
| Protocol hello/keepalive | Missed messages | Hello interval × miss count (e.g., 3 × 2 s = 6 s for default RSTP-style timers) |
| BFD (Bidirectional Forwarding Detection) | Fast periodic packets | Tens to hundreds of ms |
| Ethernet OAM (IEEE 802.1ag CFM, 802.3ah) | Continuity check messages | Configurable, ms to seconds |
| Ring test frames (MRP) | Test frames on ring | Interval × count, configurable |
| Application heartbeat / watchdog | Missed cyclic data | Update interval × watchdog multiplier |

**Silent failures** (a switch that stops forwarding while links stay up, a unidirectional fiber fault, a hung process) are not detected by link-state alone. They require protocol keepalives, OAM, BFD, or application heartbeats. Loss of a single fiber direction can be masked unless the protocol or the PHY uses far-end fault indication or unidirectional link detection.

Detection time in a heartbeat-based scheme:

$$T_{detect} \le T_{interval} \times N_{miss} + T_{jitter}$$

**Example**

A heartbeat every 100 ms with 3 missed messages tolerated:

$$T_{detect} \le 100 \times 3 = 300\ \text{ms}$$

Reducing the interval to 20 ms with $N_{miss} = 3$ yields 60 ms but increases CPU load and the risk of false positives under congestion.

### Application Tolerance

The network recovery target is derived from what the application can survive.

**Cyclic I/O watchdog**

For a cyclic protocol (for example PROFINET RT, EtherNet/IP implicit I/O), a connection fails when no valid frame arrives within the watchdog time:

$$T_{watchdog} = T_{cycle} \times N_{multiplier}$$

The network disruption must be shorter than the watchdog time, otherwise the connection drops and must be re-established (adding seconds).

**Example**

PROFINET cycle 4 ms with a watchdog factor of 3:

$$T_{watchdog} = 4 \times 3 = 12\ \text{ms}$$

A network with a 200 ms MRP profile would cause a connection loss and a subsequent I/O outputs fail-safe action, whereas an MRP profile at 10 ms, or HSR/PRP, would maintain the connection.

**Indicative application tolerances** (order of magnitude, application-specific):

| Application | Typical Tolerance |
| --- | --- |
| Protection relaying / GOOSE / sampled values | Zero to a few ms |
| Motion control (isochronous) | Sub-ms to a few ms |
| Discrete manufacturing I/O (PLC to I/O) | 10 to ~300 ms depending on watchdog settings |
| Process control (DCS loops) | Hundreds of ms to a few seconds |
| SCADA polling/HMI | Seconds to tens of seconds |
| Historian and MES data flows | Seconds to minutes, with buffering |
| Video/voice | 50 ms to a few hundred ms for perceptible glitches |

**Rule of thumb for design**: choose a mechanism whose **worst-case measured** recovery is comfortably below the application tolerance, with a margin (commonly 2x or more, an engineering convention rather than a standard).

### Convergence in Common Industrial Protocols

#### RSTP

RSTP converges quickly on point-to-point links using a proposal/agreement handshake, but times depend on:

- Whether the failed link was on the **root path**, a **designated** link, or an **alternate/backup** port.
- Edge port configuration (PortFast/edge) so end devices do not trigger topology changes.
- Network diameter, since the handshake propagates hop by hop.
- Behaviour when a **shared/half-duplex** link is involved (falls back to timer-based operation).
- Root bridge placement and priority configuration.

Direct failure of the root path can converge in tens of ms per hop in well-designed small topologies, but topologies with many bridges or misconfigured ports can reach seconds. RSTP also flushes MAC tables on topology change, which can cause temporary flooding [behavior varies by implementation].

#### MRP

MRP uses a **Media Redundancy Manager (MRM)** that blocks one ring port during normal operation and sends test frames around the ring. On a fault, the MRM unblocks the port and sends topology change frames so clients flush MAC tables. Profile choices (for example 500 ms, 200 ms, 30 ms, 10 ms in the specification's recovery classes) trade recovery speed against test-frame load and maximum ring size. The achievable recovery time depends on ring size and the switch hardware.

#### DLR

The **ring supervisor** sends beacon frames in both directions. Loss of beacons signals a fault, and the supervisor reconfigures the ring. Typical recovery is in the low tens of milliseconds for standard-size rings; consult ODVA documentation for limits.

#### PRP and HSR

Both provide zero-time recovery for a single fault because every frame is duplicated across two paths and the receiver discards the duplicate. The recovery is not "convergence" in the classical sense, because there is no reconfiguration. Testing therefore focuses on:

- Absence of frame loss when one LAN/ring path is broken.
- Correct duplicate discard (no duplicated application data).
- Supervision frame behaviour and detection of a degraded path.
- Latency and jitter differences between the two paths.

#### Controller and Server Failover

Application-level failover includes switchover time of the redundant pair plus client reconnect. Test both the **primary failure** and the **client reconnection time**.

### Failover Testing Methodology

#### Objectives

1. **Verify** that the redundant path/element exists and functions.
2. **Measure** recovery time against requirements.
3. **Characterize** side effects (frame loss, duplicates, reordering, MAC flooding, broadcast storms, transient congestion).
4. **Validate** monitoring and alarming of the fault.
5. **Verify failback** behavior.
6. **Establish a baseline** for later regression testing (after firmware updates, topology changes).

#### Test Lifecycle

```mermaid
flowchart TD
    A[Define requirements and tolerances] --> B[Design test plan and fault matrix]
    B --> C[Prepare test bed and instrumentation]
    C --> D[Establish baseline traffic and health]
    D --> E[Inject fault]
    E --> F[Measure recovery metrics]
    F --> G[Restore fault / failback]
    G --> H[Measure reconvergence metrics]
    H --> I{Repeat N times?}
    I -- Yes --> E
    I -- No --> J[Analyze statistics vs. requirements]
    J --> K{Requirements met?}
    K -- No --> L[Tune configuration / redesign] --> D
    K -- Yes --> M[Document and archive baseline]
```

#### Fault Matrix

Test every credible single fault and selected multiple/sequential faults.

| Fault Category | Examples |
| --- | --- |
| Link faults | Unplug cable; disable port; break one fiber direction; degrade link (introduce errors) |
| Node faults | Power off switch; reload switch; hang control plane; remove line card |
| Power faults | Remove one PSU input; trip feeder; UPS transfer |
| Topology events | Add/remove switch; ring closure; root bridge change |
| Controller/server faults | Halt CPU; stop service; fail sync link; network isolation |
| Software/config events | Firmware upgrade; configuration push; loop introduction |
| Recovery events | Repair link; power restore; failback |
| Multiple faults | Two simultaneous or sequential faults (where the design claims to tolerate them) |

Include the **location** of each fault (near the root or ring manager, at the far end, at an inter-ring coupling point) since recovery differs by position.

#### Fault Injection Methods

| Method | Realism | Repeatability | Notes |
| --- | --- | --- | --- |
| Manual cable pull | High | Low | Physical connector bounce; inconsistent timing |
| Administrative port shutdown | Medium | High | Bypasses physical link-loss detection |
| Programmable fiber/copper switch or optical attenuator | High | High | Precise and repeatable link break |
| Smart PDU / relay-controlled power | High | High | Emulates power loss |
| Impairment emulator (delay, loss, errors) | Medium | High | For degradation and asymmetry |
| Software fault injection (kill process, block port with firewall rule) | Medium | High | Application-level testing |
| Physical component removal (PSU, module) | High | Low | For hot-swap validation |

Because administrative shutdown may generate different detection behavior than a real cable pull, use both, and treat real-fault injection as authoritative for detection time.

#### Measurement Techniques

**1. Continuous traffic with sequence numbers (frame-loss method)**

Send a stream of test frames at a fixed rate $f$ (frames/s) with sequence numbers and timestamps between two endpoints across the path under test. Recovery time is estimated from the number of lost frames $N_{lost}$:

$$T_{recovery} \approx \frac{N_{lost}}{f}$$

The resolution is $1/f$. For 1 ms resolution use at least 1000 frames per second; for 100 µs resolution use 10,000 frames per second.

**Example**

A stream at 2000 frames/s shows 46 consecutive frames lost:

$$T_{recovery} \approx \frac{46}{2000} = 23\ \text{ms}$$

Verify that losses are contiguous. Non-contiguous losses indicate flapping or multiple recovery phases.

**2. Timestamp-gap method**

Record receive timestamps and compute the maximum inter-arrival gap around the fault:

$$T_{recovery} \approx \max(\Delta t_{arrival}) - T_{nominal}$$

This method is independent of sequence numbers and useful for existing cyclic traffic.

**3. Hardware traffic generator/analyzer**

Commercial testers (RFC 2544/RFC 6349 style, or ITU-T Y.1564-style tools) provide hardware timestamps with sub-microsecond accuracy. The IETF benchmarking methodology for *convergence* is described in RFC 4061/4062/4063 (control plane and forwarding plane convergence benchmarking) and is referenced for Layer 3 tests; adapt principles for Layer 2 industrial networks.

**4. Packet capture with synchronized clocks**

Use network TAPs or SPAN/mirror ports and capture at multiple points. Synchronize capture clocks with PTP (IEEE 1588) or use a single multi-port capture device. Compute the recovery time from the timestamp of the last successful frame before the fault and the first successful frame after.

**5. Application-level measurement**

Measure at the application layer: PLC diagnostic buffer entries, I/O connection loss events, OPC UA session status and `ServiceLevel` transitions, HMI communication-fault alarms, historian gaps. Application-level recovery may exceed network recovery time because of reconnection and resynchronization.

**Comparison of measurement points**

| Measurement Point | Captures | Misses |
| --- | --- | --- |
| Link-state logs on switches | Detection timing | Forwarding restoration, app effects |
| Protocol event logs (topology change counters) | Protocol phases | End-to-end effect |
| Test-stream frame loss | End-to-end network recovery | Application resync |
| Application diagnostics | True service impact | Root cause detail |

Use more than one to attribute time correctly.

### Example: Frame-Loss Measurement Tool

```python
# Illustrative UDP sender/receiver for failover measurement.
# Timing accuracy depends on OS scheduling; use hardware testers or
# kernel/hardware timestamping for sub-millisecond precision.
import socket, struct, time, sys

PORT = 5005
RATE = 1000           # frames per second -> 1 ms resolution
DURATION = 60         # seconds

def sender(dst_ip):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    interval = 1.0 / RATE
    seq = 0
    next_t = time.perf_counter()
    end = next_t + DURATION
    while next_t < end:
        s.sendto(struct.pack("!QQ", seq, time.time_ns()), (dst_ip, PORT))
        seq += 1
        next_t += interval
        delay = next_t - time.perf_counter()
        if delay > 0:
            time.sleep(delay)

def receiver():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.bind(("0.0.0.0", PORT))
    s.settimeout(5)
    expected = None
    gaps = []           # (start_seq, lost_count)
    dups = reordered = 0
    seen = set()
    try:
        while True:
            data, _ = s.recvfrom(64)
            seq, _ts = struct.unpack("!QQ", data)
            if seq in seen:
                dups += 1
                continue
            seen.add(seq)
            if expected is None:
                expected = seq + 1
                continue
            if seq == expected:
                expected += 1
            elif seq > expected:
                gaps.append((expected, seq - expected))
                expected = seq + 1
            else:
                reordered += 1
    except socket.timeout:
        pass
    for start, lost in gaps:
        print(f"gap at seq {start}: {lost} frames lost "
              f"~ {lost * 1000.0 / RATE:.1f} ms")
    print(f"duplicates={dups} reordered={reordered}")

if __name__ == "__main__":
    receiver() if sys.argv[1] == "rx" else sender(sys.argv[2])
```

**Output (illustrative)**

```plaintext
gap at seq 18432: 27 frames lost ~ 27.0 ms
duplicates=0 reordered=0
```

Interpretation: one contiguous 27 ms loss window at a 1 kHz stream. Repeat the test many times and record each gap. Note that a software sender/receiver on a general-purpose OS introduces jitter of a millisecond or more, so treat results as approximate.

### Statistical Analysis of Results

A single trial is insufficient. Run $n$ trials per fault scenario (commonly 20 to 100 or more for critical requirements, an engineering choice), and report:

| Statistic | Purpose |
| --- | --- |
| Minimum / maximum | Bounds; the maximum is the worst case observed |
| Mean and median | Typical behavior |
| Standard deviation | Variability |
| 95th / 99th percentile | Tail behavior |
| Count of trials exceeding the requirement | Compliance rate |

Sample mean and standard deviation:

$$\bar{T} = \frac{1}{n}\sum_{i=1}^{n} T_i \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(T_i - \bar{T})^2}$$

**Confidence in worst case**: Observing zero violations in $n$ independent trials bounds the true violation probability $p$. With confidence level $C$, the "rule of three" approximation for 95 percent confidence gives:

$$p \lesssim \frac{3}{n}$$

**Example**

Zero violations of a 50 ms requirement in 60 trials implies, at approximately 95 percent confidence, a violation probability no higher than about $3/60 = 5\%$. This shows that even a clean set of 60 trials does not demonstrate very high reliability. Tests demonstrate behavior under tested conditions and do not guarantee behavior in all conditions.

**Example data analysis**

```python
import statistics as st

# Recovery times in ms from 20 trials of the same ring-break scenario
trials = [12, 14, 11, 13, 15, 12, 11, 48, 13, 12,
          14, 12, 13, 11, 12, 15, 13, 12, 14, 12]
REQ_MS = 30

trials_sorted = sorted(trials)
p95 = trials_sorted[int(0.95 * len(trials_sorted)) - 1]
print("min/median/mean/max:",
      min(trials), st.median(trials), round(st.mean(trials), 1), max(trials))
print("stdev:", round(st.stdev(trials), 1))
print("p95:", p95)
print("violations:", sum(t > REQ_MS for t in trials), "of", len(trials))
```

The single 48 ms outlier is more important than the mean of about 15 ms: it exceeds the 30 ms requirement and should be investigated (for example, a specific fault location, an occasional timer alignment, or a MAC table flush).

### Failback and Reconvergence Testing

Restoration is a topology change and can cause disruption comparable to the original fault.

| Scenario | What to Observe |
| --- | --- |
| Link repair in a ring | Does the ring manager re-block gracefully? Any temporary loop or frame loss? |
| Root bridge return (RSTP) | Root re-election, topology change storms, MAC flush |
| Controller returns as standby | Sync completion time, no unintended role switch |
| Server failback | Client reconnect, data consistency |
| PRP/HSR path restore | Path re-validation, no duplicate delivery to application |
| Power restore and reboot of switch | Boot time, port bring-up order, temporary flooding or blocked ports |

**Preemption and automatic failback** are commonly disabled for critical functions so that the return is a planned operation. Test both settings if configurable.

Also test **flapping** (repeated up/down cycles). Configure link-flap dampening, hold-down timers, or debounce so an unstable link does not cause repeated topology changes.

### Load and Condition Dependence

Convergence should be tested under representative conditions, not on an idle network.

| Condition | Why It Matters |
| --- | --- |
| Nominal production traffic | Realistic buffer and CPU state |
| Peak traffic / burst load | Control-plane starvation, delayed protocol frames |
| Broadcast/multicast heavy periods | Flooding after MAC flush amplifies load |
| Large MAC table | Relearning time |
| Maximum ring/topology size | Timer and propagation limits |
| Different fault locations | Varying hop counts and roles |
| Device CPU load (e.g., during logging or SNMP polling) | Delayed protocol processing |
| Mixed vendor equipment | Interoperability differences in timers and behavior |

Traffic priority: ensure redundancy protocol frames (BPDUs, MRP test frames, DLR beacons) are prioritized (for example, using appropriate VLAN priority/QoS) so congestion does not delay detection.

### Multicast and Layer 2 Side Effects

After a topology change:

- **MAC table flush**: switches forget learned addresses and flood unknown-unicast traffic until relearning, producing a transient traffic spike.
- **IGMP snooping**: multicast group memberships may need to be relearned, and multicast streams (EtherNet/IP implicit I/O, PROFINET in some modes, GOOSE) can be interrupted longer than unicast traffic. Ensure a redundant **IGMP querier** and verify the querier's failover, since a lost querier makes group state age out.
- **Gratuitous ARP** after IP failover (floating IP) so neighbors update their ARP caches.
- **Spanning tree topology change notifications** may cascade across interconnected domains, so consider domain isolation techniques.

Include multicast flows explicitly in the test streams, since unicast-only tests can overstate performance.

### Tuning Convergence

| Lever | Effect | Risk |
| --- | --- | --- |
| Shorter hello/keepalive intervals | Faster detection | Higher CPU load; false positives under congestion |
| Fewer missed messages tolerated | Faster detection | Higher false-positive rate |
| Edge/PortFast configuration on end-device ports | Prevents unnecessary topology changes | Misconfiguration on a bridge port can cause loops (use BPDU guard) |
| Root bridge/ring manager placement | Shorter propagation, predictable role | Placement errors cause suboptimal paths |
| Limiting network diameter / ring size | Faster propagation | Requires topology partitioning |
| Selecting faster MRP profile | Shorter recovery | Heavier test-frame load; ring size limits |
| BFD on L3 links | Sub-second failure detection | Increased control-plane load |
| Prioritizing protocol frames (QoS) | Protects detection under load | Requires consistent QoS design |
| Link debounce settings | Filters brief glitches | Delays true detection if set too long |
| Fast LACP timers | Faster member detection | Increased LACP traffic |
| Zero-recovery technologies (PRP/HSR) | Eliminates recovery blackout | Cost, duplicated infrastructure, latency considerations |

Tuning must be re-validated by testing. Aggressive settings that pass a lab test can cause instability in the field.

### Monitoring and Continuous Verification

Convergence performance can degrade silently as networks grow.

- **Event logging**: collect syslog and SNMP traps for link changes, topology change events, redundancy state changes (ring open/closed, redundancy manager role), and controller role switches.
- **Counters**: topology change counters (RSTP), ring-open events (MRP/DLR), PRP/HSR duplicate-discard and supervision counters, CRC/FCS error counters, and optical power (DDM/DOM).
- **Synthetic probes**: permanent low-rate probe streams between key points, with alarm on gap detection.
- **Redundancy health tags** exposed to SCADA (ring status, standby sync status, path A/B status).
- **Periodic re-testing** scheduled per maintenance plan and after any relevant change (firmware, topology, configuration).
- **Time synchronization**: consistent timestamps (NTP/PTP) across devices make root-cause analysis of failover sequences possible.

**Example: Alarm rule (pseudo-configuration)**

```plaintext
IF ring_status == "OPEN" FOR > 0 s          -> Alarm severity HIGH ("Redundancy lost")
IF topology_change_count increases > 5/min  -> Alarm severity MEDIUM ("Unstable topology")
IF probe_gap_ms > REQUIREMENT_MS            -> Alarm severity HIGH ("Failover exceeded")
IF prp_lan_b_traffic == 0 FOR > 10 s        -> Alarm severity HIGH ("PRP LAN B silent")
```

### Test Documentation and Acceptance

Document each test with:

1. **Test ID and objective** (requirement traced).
2. **Configuration snapshot** (firmware versions, protocol parameters, topology diagram).
3. **Procedure** (fault type, location, method, timing).
4. **Instrumentation** (tools, capture points, clock synchronization method, resolution).
5. **Results** (raw data, statistics, screenshots/logs).
6. **Pass/fail criteria** and outcome.
7. **Observations** (side effects, anomalies, follow-up actions).
8. **Sign-off** (FAT, SAT, or periodic verification).

**Sample test record**

| Field | Example |
| --- | --- |
| Test ID | FT-RING-03 |
| Requirement | Ring recovery ≤ 30 ms, no I/O connection loss |
| Fault | Disconnect ring link between Switch 4 and Switch 5 (real cable pull) |
| Load | Nominal production + 1 kHz test stream |
| Trials | 30 |
| Result | max 27 ms, p95 22 ms, 0 connection losses |
| Failback | Max disruption 9 ms |
| Verdict | Pass |
| Notes | Alarm received at SCADA in 1.2 s |

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Testing only on an idle network | Optimistic results | Test under representative and peak load |
| Using only administrative shutdown | Detection time underestimated | Also perform real physical fault injection |
| Single trial per scenario | Missed outliers | Statistical sample size and percentile reporting |
| Ignoring failback | Unplanned outage on restoration | Test repair and reconvergence explicitly |
| Measuring network recovery but not application recovery | Hidden connection drops | Add application-level diagnostics |
| Test tool clock/timestamp limitations | Inaccurate values | Hardware timestamping or synchronized clocks; state measurement uncertainty |
| Testing only unicast | Multicast interruptions missed | Include multicast/IGMP flows |
| Only one fault location tested | Position-dependent worst case missed | Test all segments/roles |
| Vendor datasheet accepted as proof | Mismatch in the installed network | Measure on the installed system |
| Shared physical path between "redundant" links | Both paths fail together | Verify physical independence |
| No re-test after firmware/config change | Silent regression | Regression test plan |
| Ignoring degraded (partial) faults | Flapping and errors not covered | Include error injection and flap tests |
| Safety of test execution neglected | Unintended process trips | Coordinate with operations; use test windows, bypasses, or simulation where appropriate |

### Test Safety and Operational Considerations

- Perform intrusive tests during **planned maintenance windows** or on a **staging/factory acceptance environment** whenever possible.
- Confirm that outputs go to a safe state, and use process simulation or force-inhibit where a live process could be disturbed.
- Have a **rollback plan** and clear communication with operations.
- Ensure **change control** approvals for tests on live systems.
- Protect test equipment access (mirror ports, management interfaces) in line with security policy (IEC 62443), and remove temporary test configurations afterward.
- In safety-related functions, follow the applicable **proof-test** procedures and record them per functional safety requirements (IEC 61508/61511).

### Design Guidelines

- Derive **quantitative recovery requirements** from the application (watchdog times, process dynamics) before selecting redundancy mechanisms.
- Choose mechanisms with **bounded, deterministic** recovery where requirements are tight (MRP fast profiles, DLR, PRP, HSR).
- Keep topologies within tested **size limits** of the chosen protocol.
- Prioritize and protect **redundancy protocol traffic** from congestion.
- Provide **independent physical paths and power** so the tested logical redundancy is real.
- Instrument the network for **continuous monitoring** of redundancy health.
- Build **failover testing into the lifecycle**: FAT, SAT, periodic tests, and post-change regression.
- Report **worst-case and percentile** values, not only averages.
- Treat any measured value as valid **only for the tested configuration**, with results that may vary with firmware, load, and topology.

### Relevant Standards and References

- IEC 62439 series: High-availability automation networks (MRP, PRP, HSR, and others)
- IEEE 802.1D / 802.1w / 802.1Q (STP, RSTP, MSTP)
- IEEE 802.1ag (Connectivity Fault Management) and IEEE 802.3ah (Ethernet OAM)
- IEEE 1588 (PTP) for measurement clock synchronization
- ODVA EtherNet/IP specification (Device Level Ring)
- PROFINET specifications from PI (MRP, system redundancy)
- IETF RFC 2544, RFC 4061, RFC 4062, RFC 4063 (benchmarking methodology; convergence benchmarking for routing)
- IETF RFC 5880 (BFD)
- ITU-T Y.1564 (service activation testing)
- IEC 62443 (industrial cybersecurity)
- IEC 61508 / IEC 61511 (functional safety, proof testing)

**Conclusion**

Convergence time and failover testing turn redundancy from a design intention into a verified property. Recovery time is the sum of detection, propagation, computation, forwarding reprogramming, and application resynchronization, and each phase must be understood and measured. Effective testing uses realistic fault injection, high-resolution measurement, adequate trial counts, load-representative conditions, and explicit failback and multicast checks, and it compares statistically summarized results against requirements derived from the application's tolerance. Because networks evolve, verification must continue through monitoring and periodic regression testing.

**Related Topics**

- Rapid Spanning Tree Protocol (RSTP) Timers and Optimization
- Media Redundancy Protocol (MRP) Profiles and Ring Sizing
- Device Level Ring (DLR) Supervisor Operation
- Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)
- Bidirectional Forwarding Detection (BFD) and Ethernet OAM
- IGMP Snooping and Multicast Convergence
- Network Test Equipment and Hardware Timestamping
- Precision Time Protocol (PTP) for Measurement Synchronization
- Factory and Site Acceptance Testing (FAT/SAT) for Networks
- Network Monitoring, SNMP Traps, and Syslog for Redundancy Health
- Controller and Server Failover Validation
- Availability Modeling and Reliability Block Diagrams