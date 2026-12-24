## Hot Standby and Warm Standby Controllers


A standby controller arrangement pairs two Programmable Logic Controllers (PLCs) so that a second unit can take over the control function when the first fails. Redundancy exists to raise **availability**, the fraction of time the control function is delivered. Steady-state availability is $A = \text{MTBF}/(\text{MTBF}+\text{MTTR})$, where MTBF is the mean time between failures and MTTR is the mean time to restore. A standby controller attacks the MTTR term: instead of waiting hours for a repair, the restoration time becomes the switchover time, which ranges from milliseconds to tens of seconds depending on the standby strategy.

The strategies differ in how "ready" the standby is when the primary fails. A **hot standby** is powered, running, and continuously synchronized with the primary, so it resumes with the process state intact. A **warm standby** is powered and holds the program but is only partially or periodically synchronized, so takeover involves re-initialization and some disturbance. A **cold standby** is an unpowered or unconfigured spare that is swapped in manually. Terminology varies between vendors and standards, and the same word can describe different behavior in different products, so always confirm what a product's documentation actually guarantees.

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Primary (active, master) | The controller that executes the control logic and drives the outputs |
| Secondary (standby, backup) | The controller ready to assume control; its outputs are inhibited while the primary is healthy |
| Redundancy link (sync link) | Dedicated communication path between the pair carrying heartbeats, state data, and program synchronization |
| Heartbeat | Periodic message or counter proving a controller is alive and executing |
| Synchronization | Copying program, configuration, and runtime state from primary to secondary |
| Failover | Automatic role change caused by a detected fault |
| Switchover | Role change commanded by an operator or engineer, for example for maintenance |
| Switchover time | Interval during which no controller is correctly driving the process, from the fault to the new primary controlling outputs |
| Bumpless transfer | A role change that causes no abrupt change in outputs or loop behavior |
| Qualified or disqualified secondary | Vendor-style terms for a secondary that is, or is not, fully synchronized and eligible to take over |
| Split brain (dual-active) | A fault condition in which both controllers believe they are primary and both drive outputs |
| Coverage ($c$) | Probability that a failure is detected and the automatic failover completes correctly |
| Common-cause failure | A single event, such as a shared power disturbance, a surge, or a shared software defect, that disables both controllers |
| Output hold | Behavior in which output modules keep their last value for a limited time while control is transferred |

### The Standby Spectrum

| Attribute | Cold Standby | Warm Standby | Hot Standby | Voting (2oo3) |
| --- | --- | --- | --- | --- |
| Spare powered | No | Yes | Yes | Yes, all three active |
| Program loaded | Loaded manually or not at all | Yes | Yes, kept identical | Yes |
| Runtime state synchronized | No | Partial or periodic | Yes, every scan or continuously | Yes, compared each cycle |
| Typical takeover | Minutes to hours | Seconds to tens of seconds | Often milliseconds to a few hundred milliseconds | No takeover; a failed unit is outvoted |
| Output disturbance | Process restart likely | Possible bump or re-initialization | Minimal if bumpless design is verified | None for a masked single fault |
| Complexity and cost | Lowest | Moderate | High | Highest |
| Typical use | Non-critical, tolerant processes | Processes that tolerate brief disturbance | Continuous and critical processes | High-integrity and safety-related functions |

Takeover times are order-of-magnitude figures [Inference]. Actual values depend on the product, firmware, scan time, I/O architecture, and configuration, and must be verified by test.

### Hot Standby Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" role="img" aria-label="Hot standby controller architecture">
<title>Hot Standby Controller Architecture (svg_diagram)</title>
<rect width="900" height="500" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111827">Hot Standby Controller Architecture (svg_diagram)</text>
<rect x="340" y="45" width="220" height="40" rx="6" fill="#e0e7ff" stroke="#3730a3" stroke-width="1.5" />
<text x="450" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">HMI, SCADA, Historian</text>
<line x1="450" y1="85" x2="450" y2="115" stroke="#334155" stroke-width="2" />
<rect x="110" y="115" width="680" height="30" rx="4" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="450" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Redundant control network (ring or dual path)</text>
<line x1="230" y1="145" x2="230" y2="200" stroke="#334155" stroke-width="2" />
<line x1="670" y1="145" x2="670" y2="200" stroke="#334155" stroke-width="2" />
<rect x="110" y="200" width="240" height="100" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="230" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Primary controller</text>
<text x="230" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Runs logic, drives outputs</text>
<text x="230" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Role: ACTIVE</text>
<rect x="550" y="200" width="240" height="100" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="2" />
<text x="670" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Secondary controller</text>
<text x="670" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Tracks state, outputs inhibited</text>
<text x="670" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Role: STANDBY</text>
<line x1="350" y1="245" x2="550" y2="245" stroke="#1e40af" stroke-width="4" />
<line x1="350" y1="278" x2="550" y2="278" stroke="#1e40af" stroke-width="2" stroke-dasharray="6,4" />
<text x="450" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Redundancy sync link 1</text>
<text x="450" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">heartbeat and state data</text>
<text x="450" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Link 2 (optional)</text>
<rect x="15" y="225" width="80" height="50" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="55" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Power</text>
<text x="55" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">feed A</text>
<line x1="95" y1="250" x2="110" y2="250" stroke="#334155" stroke-width="2" />
<rect x="805" y="225" width="80" height="50" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="845" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Power</text>
<text x="845" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">feed B</text>
<line x1="790" y1="250" x2="805" y2="250" stroke="#334155" stroke-width="2" />
<line x1="230" y1="300" x2="230" y2="340" stroke="#334155" stroke-width="2" />
<line x1="670" y1="300" x2="670" y2="340" stroke="#334155" stroke-width="2" />
<rect x="110" y="340" width="680" height="30" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="450" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Redundant I/O network (dual path)</text>
<line x1="290" y1="370" x2="290" y2="410" stroke="#334155" stroke-width="2" />
<line x1="610" y1="370" x2="610" y2="410" stroke="#334155" stroke-width="2" />
<rect x="190" y="410" width="200" height="44" rx="6" fill="#f3f4f6" stroke="#374151" stroke-width="1.5" />
<text x="290" y="437" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Remote I/O station 1</text>
<rect x="510" y="410" width="200" height="44" rx="6" fill="#f3f4f6" stroke="#374151" stroke-width="1.5" />
<text x="610" y="437" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Remote I/O station 2</text>
<text x="450" y="484" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Sensors and actuators (field wiring is typically a single point of failure)</text>
</svg>

**Key Points**

- Both controllers run the same firmware revision, hold the same program, and are connected by a dedicated redundancy link that carries heartbeats, synchronization data, and role negotiation.
- Only the primary drives outputs. The secondary either executes the logic with its outputs inhibited or holds a continuously updated copy of the primary's state, depending on the implementation.
- Power, networks, and I/O must also be made redundant or independent. A redundant CPU pair that shares one power supply or one network switch still has a single point of failure.
- Field sensors, actuators, and wiring are usually not redundant, and they often dominate the residual unavailability once the controllers are duplicated.

### Redundancy Link and Synchronization

#### What Gets Synchronized

| Data Class | Why It Matters at Takeover | Typically Synchronized |
| --- | --- | --- |
| Program and configuration | Both units must execute identical logic; online edits must propagate | Yes, via program synchronization |
| Process variables and I/O images | The new primary needs the last known process picture | Yes |
| Retentive and persistent tags | Setpoints, recipes, operator entries, and totalizers must survive | Yes |
| Timers and counters | Elapsed time and counts must continue, not restart | Yes in most hot designs |
| PID and function block internal state | Integral term, filter history, and ramp position avoid output bumps | Yes in hot designs; often partial in warm |
| Sequence and state-machine position | Batch steps and sequence states must not restart from step zero | Yes in hot designs |
| Edge-detection history (previous values) | Prevents false one-shot triggers on the first scan after takeover | Yes when the product synchronizes the whole data memory |
| Communication connections and sessions | Sockets and sessions belong to a specific controller | No; clients must reconnect or use a redundancy-aware address |
| Diagnostic buffers and local temporary variables | Local to each unit | Usually not |

#### Synchronization Approaches

| Approach | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Scan-synchronous state transfer (checkpointing) | At a defined point each scan, the primary sends its state to the secondary | The secondary lags by at most one scan; takeover resumes from the last checkpoint | Adds time to the scan; outputs from the most recent scan may be repeated or lost |
| Lockstep (cycle-synchronous execution) | Both units execute the same logic each scan with identical, synchronized inputs | The secondary state is exact; takeover is nearly instant | Requires deterministic execution and input replication; a logic defect affects both units |
| Change-based synchronization | Only changed or selected data is transferred | Lower link load | Risk of unsynchronized variables; less deterministic |
| Periodic background copy | Selected data copied at an interval, typical of warm designs | Simple and inexpensive | Data age creates a discontinuity at takeover |

These classifications are generic. Which mechanism a given product uses, and what exactly it synchronizes, are vendor-specific.

#### Synchronization Cost

Synchronization adds time to every scan. If $D$ bytes are transferred each scan over a link of effective throughput $B$ with fixed protocol overhead $T_{ovh}$:

$$T_{sync} = \frac{8D}{B} + T_{ovh}, \qquad T_{scan,red} = T_{scan,1} + T_{sync}$$

**Example**

```python
sync_bytes = 64 * 1024
link_bps = 100e6
overhead_ms = 1.5
scan_single_ms = 20.0
max_growth = 0.25

t_xfer_ms = sync_bytes * 8 / link_bps * 1000
t_sync_ms = t_xfer_ms + overhead_ms
scan_red_ms = scan_single_ms + t_sync_ms
budget_ms = scan_single_ms * max_growth
max_bytes = (budget_ms - overhead_ms) / 1000 * link_bps / 8

print(f"Sync transfer time: {t_xfer_ms:.3f} ms")
print(f"Total sync time: {t_sync_ms:.3f} ms")
print(f"Redundant scan time: {scan_red_ms:.3f} ms (+{t_sync_ms / scan_single_ms * 100:.1f}%)")
print(f"Max sync payload for +{max_growth * 100:.0f}% scan: {max_bytes:,.0f} bytes")
```

**Output**

```text
Sync transfer time: 5.243 ms
Total sync time: 6.743 ms
Redundant scan time: 26.743 ms (+33.7%)
Max sync payload for +25% scan: 43,750 bytes
```

The figures are illustrative. Real products may use dedicated hardware links, compress data, or send only changes, so the actual overhead can differ considerably. The practical lesson stands: a larger synchronized data set means a longer scan, and a longer scan slows the control response and the failure detection that depends on it.

### Role Management and Arbitration

#### Role State Machine

```mermaid
stateDiagram-v2
    [*] --> Initializing
    Initializing --> Primary: no peer found and configured as primary
    Initializing --> Synchronizing: peer is already primary
    Synchronizing --> Secondary: state copy complete and versions match
    Synchronizing --> Disqualified: version mismatch or sync error
    Secondary --> Primary: primary fault detected
    Secondary --> Disqualified: sync lost or internal fault
    Primary --> Secondary: commanded switchover
    Primary --> PrimaryAlone: secondary lost
    PrimaryAlone --> Primary: secondary resynchronized
    Primary --> Faulted: internal fault
    Disqualified --> Synchronizing: fault cleared and resync requested
    Faulted --> Initializing: repaired and restarted
```

#### Switchover Triggers

| Trigger | Typical Handling |
| --- | --- |
| CPU hardware fault or major program fault | Immediate failover to the secondary |
| Watchdog timeout or loss of scan execution | Failover once the heartbeat times out |
| Loss of power to the primary | Failover; heartbeat stops or the unit disappears from the network |
| Loss of I/O communication on the primary only | Configurable; failover occurs if the peer still sees its I/O |
| Loss of the redundancy link | Primary continues; the secondary is flagged unsynchronized or disqualified |
| Firmware or program mismatch | Secondary is not allowed to become qualified |
| Operator or engineer command | Controlled switchover, usually permitted only when the secondary is qualified |
| Mode change of the primary (for example, to Stop or Program) | Often triggers failover; behavior is product-specific |

#### Preventing Split Brain

If the redundancy link fails while both controllers are healthy, each unit sees a silent peer. If both promote themselves, both drive outputs, which is a dual-active fault that can be more dangerous than losing the controller.

**Mitigations**

- Use two independent redundancy links on separate paths, so a single cable fault does not look like a peer failure.
- Define a deterministic tie-break, such as a configured preferred primary, so that on link loss the current primary stays active and the secondary stays passive.
- Use additional evidence beyond the sync link, such as a second heartbeat across the control network or a hardwired healthy signal.
- Use hardware output arbitration (a transfer relay or enabling signal that only one controller can hold) where dual-active outputs would be hazardous.
- Alarm on any loss of redundancy so the secondary is not left silently unsynchronized.

Timeout values involve a tradeoff. Short timeouts give fast failover but raise the risk of spurious switchovers from transient disturbances. Long timeouts avoid false triggers but lengthen the process interruption.

### Switchover Behavior and Bumpless Transfer

```mermaid
sequenceDiagram
    participant P as Primary CPU
    participant S as Secondary CPU
    participant IO as Remote I/O
    participant H as HMI and SCADA
    P->>S: End of scan state update and heartbeat
    P->>IO: Write outputs
    Note over P: Fault occurs
    S->>S: Heartbeat missed, confirm over second path
    S->>S: Assume primary role, resume from last synced state
    S->>IO: Take over connection and write outputs
    IO-->>S: Inputs and acknowledgements
    S->>H: Serve data as the new primary
    Note over P: Diagnose, repair, resynchronize as secondary
```

#### Failover Time Budget

The total interruption is the sum of detection, arbitration, I/O takeover, and the first valid output scan:

$$T_{sw} = T_{det} + T_{arb} + T_{io} + T_{scan}, \qquad T_{det} = n_{miss} \, T_{hb}$$

Where $n_{miss}$ is the number of consecutive missed heartbeats tolerated and $T_{hb}$ is the heartbeat period. Because the fault can occur at any point in the heartbeat cycle, detection time falls between $n_{miss}\,T_{hb}$ and $(n_{miss}+1)\,T_{hb}$.

The switchover must complete before two limits expire:

$$T_{sw} < \min\left(T_{wd},\, T_{proc}\right), \qquad T_{wd} = k \cdot T_{upd}$$

$T_{wd}$ is the I/O connection watchdog, equal to the I/O update interval $T_{upd}$ times a timeout multiplier $k$. $T_{proc}$ is the longest interruption the process tolerates. If the watchdog expires first, I/O modules drive their outputs to a configured fail-safe state before the new primary regains control.

**Example**

```python
heartbeat_ms = 10
missed_beats = 3
arbitration_ms = 10
io_takeover_ms = 40
first_scan_ms = 25
io_watchdog_ms = 150
process_tolerance_ms = 500

detect_ms = heartbeat_ms * missed_beats
t_switch = detect_ms + arbitration_ms + io_takeover_ms + first_scan_ms

print(f"Detection time: {detect_ms} ms")
for name, limit in (("I/O watchdog", io_watchdog_ms),
                    ("Process tolerance", process_tolerance_ms)):
    margin = limit - t_switch
    status = "PASS" if margin > 0 else "FAIL"
    print(f"{name}: limit={limit} ms, switchover={t_switch} ms, "
          f"margin={margin} ms -> {status}")
```

**Output**

```text
Detection time: 30 ms
I/O watchdog: limit=150 ms, switchover=105 ms, margin=45 ms -> PASS
Process tolerance: limit=500 ms, switchover=105 ms, margin=395 ms -> PASS
```

All timing values are illustrative [Inference]. Use the manufacturer's published worst-case switchover time, and confirm it by testing under realistic load.

#### Achieving Bumpless Transfer

**Key Points**

- **Controller state:** PID integral and derivative terms, rate limiters, and ramp positions must be synchronized, or the new primary must initialize its loops from the last output and process value.
- **Output behavior:** Configure output modules for hold-last-state during the transfer window where the process allows it, rather than driving to zero.
- **Edge detection:** Rising-edge and falling-edge logic keeps a previous-scan value. If it is not synchronized, the first scan after takeover can generate false pulses.
- **Timers and sequences:** Elapsed times and sequence step numbers must carry over so that batch or machine sequences do not restart or skip.
- **Time base:** Both controllers should share a synchronized clock so timestamps and time-based logic remain consistent.
- **Takeover initialization:** Use a "first scan as new primary" flag to apply bumpless initialization code where the product does not do it automatically.

### I/O and Network Considerations

#### I/O Architectures

| Architecture | Description | Considerations |
| --- | --- | --- |
| Local I/O in each controller chassis | Each unit has its own I/O, with inputs mirrored to the secondary | Simple, but field wiring must reach both chassis or use switching |
| Shared remote I/O on a redundant network | Both controllers reach the same I/O stations over a dual-path network | Common in modern designs; the I/O network and the stations become the single points of failure unless duplicated |
| Redundant I/O modules or stations | Duplicated I/O with field devices wired to both | Highest availability; higher wiring and cost |
| Outputs via arbitration hardware | A transfer device ensures only one controller reaches the field | Used where dual-active outputs would be hazardous |

Both controllers should see the same inputs. If inputs reach only the primary, they must be replicated to the secondary, or the secondary's state will diverge. Remote I/O stations are often a single point of failure, so evaluate whether they warrant redundancy.

#### Network and Client Behavior

- **Address handling:** Some redundant pairs present one shared address that moves with the primary role, so clients need no change. Others use two addresses and require clients to know both. Check which model the product uses.
- **Sessions do not transfer:** TCP connections, client subscriptions, and similar sessions belong to the failed unit. Clients must reconnect, so SCADA drivers and gateways should be configured for fast reconnection or for redundancy-aware addressing.
- **OPC UA:** The specification defines server redundancy modes, including cold, warm, and hot, and a service level value that clients use to pick the best server. Support and behavior depend on the product.
- **Network redundancy protocols:** Ring and parallel protocols recover on their own timescales. Ensure the network recovery time is shorter than the I/O watchdog, or a network reconfiguration becomes a process interruption.
- **Time synchronization:** Use a common time source so both units, and the systems that log their data, agree on timestamps.

### Warm Standby Controllers

A warm standby is powered and online with the program loaded, but it is not continuously synchronized with the primary's runtime state. The term is used loosely. In some products it means a unit that is running with periodic data copies. In others it means a controller that is powered and idle with the program loaded. Confirm the definition for the product in question.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img" aria-label="Failover timeline comparison of hot, warm, and cold standby">
<title>Failover Timeline Comparison (svg_diagram)</title>
<rect width="900" height="330" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111827">Failover Timeline Comparison (svg_diagram)</text>
<line x1="160" y1="46" x2="160" y2="300" stroke="#991b1b" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="160" y="42" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#991b1b">Primary fails</text>

<text x="20" y="85" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Hot standby</text>

<rect x="160" y="65" width="70" height="30" fill="`#fde68a`" stroke="`#854d0e`" />

<text x="195" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Detect</text>

<rect x="230" y="65" width="70" height="30" fill="`#fdba74`" stroke="`#9a3412`" />

<text x="265" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Arbitrate</text>

<rect x="300" y="65" width="90" height="30" fill="`#93c5fd`" stroke="`#1e40af`" />

<text x="345" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">I/O takeover</text>

<rect x="390" y="65" width="60" height="30" fill="`#86efac`" stroke="`#166534`" />

<text x="420" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Resume</text>

<text x="160" y="116" font-family="Arial, sans-serif" font-size="12" fill="`#374151`">Typically milliseconds to sub-second; state already synchronized (vendor- and model-specific)</text>

<text x="20" y="170" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Warm standby</text>

<rect x="160" y="150" width="110" height="30" fill="`#fde68a`" stroke="`#854d0e`" />

<text x="215" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Detect</text>

<rect x="270" y="150" width="80" height="30" fill="`#fdba74`" stroke="`#9a3412`" />

<text x="310" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Decide</text>

<rect x="350" y="150" width="130" height="30" fill="`#c4b5fd`" stroke="`#5b21b6`" />

<text x="415" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">State recovery</text>

<rect x="480" y="150" width="90" height="30" fill="`#93c5fd`" stroke="`#1e40af`" />

<text x="525" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Outputs on</text>

<rect x="570" y="150" width="90" height="30" fill="`#86efac`" stroke="`#166534`" />

<text x="615" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Settle</text>

<text x="160" y="201" font-family="Arial, sans-serif" font-size="12" fill="`#374151`">Typically seconds to tens of seconds; state partly stale and the process may be disturbed</text>

<text x="20" y="255" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Cold standby</text>

<rect x="160" y="235" width="80" height="30" fill="`#fde68a`" stroke="`#854d0e`" />

<text x="200" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Detect</text>

<rect x="240" y="235" width="220" height="30" fill="`#e5e7eb`" stroke="`#374151`" />

<text x="350" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Dispatch and swap</text>

<rect x="460" y="235" width="200" height="30" fill="`#e5e7eb`" stroke="`#374151`" />

<text x="560" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Download and restart</text>

<line x1="660" y1="250" x2="740" y2="250" stroke="`#374151`" stroke-width="2" stroke-dasharray="6,4" />

<text x="160" y="286" font-family="Arial, sans-serif" font-size="12" fill="`#374151`">Minutes to hours; manual action required</text>

<text x="450" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">Segment lengths are schematic and not to scale</text>

</svg>

#### Warm Standby Implementation Variants

| Variant | How It Works | Takeover Consequence |
| --- | --- | --- |
| Periodic data copy | The primary copies selected tags (setpoints, totals, mode flags) to the standby at an interval | Takeover resumes from stale data; recent changes are lost |
| Program mirroring only | The standby holds the identical program and configuration but no runtime state | Takeover cold-starts the logic with default or last-saved retentive values |
| Application-level synchronization | Engineers write logic that exchanges chosen data using peer-to-peer messaging | Flexible, but only as complete and correct as the engineering effort |
| Hardwired arbitration | A transfer relay or enable signal switches the output path between two controllers | Provides clean exclusion but needs deliberate engineering |

#### Handling Stale State at Takeover

After a warm takeover the new primary typically must:

1. Restore retentive data from the last periodic copy and validate its age.
2. Initialize PID loops from the current process value and last known output, then re-enable them gradually.
3. Put sequences into a defined state (often a hold or a safe step) so operators can decide how to resume.
4. Alert the operator that a takeover occurred and that some process data may have been reset.
5. Revalidate permissives and interlocks before re-enabling automatic mode.

**Example: heartbeat monitor for an application-level warm standby**

This function block is illustrative and uses IEC 61131-3 Structured Text. Dialects, function block names, and the method for exchanging the heartbeat differ between products. It relies on an external hardware arbiter to guarantee that only one unit holds the outputs.

```pascal
FUNCTION_BLOCK FB_WarmStandbyMonitor
VAR_INPUT
    PeerHeartbeat        : UDINT;  // counter incremented every scan by the peer
    SyncDataValid        : BOOL;   // last periodic state copy passed its integrity check
    OutputEnableFeedback : BOOL;   // from the hardware arbiter: TRUE if this unit owns the outputs
    ManualRelease        : BOOL;   // engineer command to hand control back
END_VAR
VAR_OUTPUT
    HeartbeatOut         : UDINT;
    RequestOutputEnable  : BOOL;
    IsActive             : BOOL;
    TakeoverEvent        : BOOL;   // one-scan pulse when this unit becomes active
END_VAR
VAR
    PrevPeerHeartbeat    : UDINT;
    StaleIn              : BOOL;
    StaleTimer           : TON;
    PrevIsActive         : BOOL;
END_VAR

HeartbeatOut := HeartbeatOut + 1;

// The peer heartbeat is stale while the counter does not change
IF PeerHeartbeat <> PrevPeerHeartbeat THEN
    PrevPeerHeartbeat := PeerHeartbeat;
    StaleIn := FALSE;
ELSE
    StaleIn := TRUE;
END_IF;

StaleTimer(IN := StaleIn, PT := T#2s);

// Request the outputs only when the peer is silent AND our synced data is trustworthy
IF StaleTimer.Q AND SyncDataValid THEN
    RequestOutputEnable := TRUE;
END_IF;

IF ManualRelease THEN
    RequestOutputEnable := FALSE;   // latched until an engineer releases it
END_IF;

IsActive := OutputEnableFeedback;
TakeoverEvent := IsActive AND NOT PrevIsActive;
PrevIsActive := IsActive;
END_FUNCTION_BLOCK
```

The calling program uses `TakeoverEvent` to run bumpless initialization (for example, seeding PID outputs from the last known value) and to raise an operator alarm. The request is latched so a returning peer cannot cause the outputs to flip back unexpectedly.

### Hot Versus Warm Standby Selection

| Criterion | Hot Standby | Warm Standby |
| --- | --- | --- |
| Tolerable interruption | Sub-second | Seconds to tens of seconds |
| Process state continuity | Preserved | Partial; some state re-initialized |
| Bump on takeover | Minimal when verified | Possible |
| Scan-time overhead | Higher, due to synchronization | Lower |
| Engineering effort | Mostly product configuration | Often application-level design and testing |
| Hardware | Matched, typically from a purpose-built redundant platform | Can use standard controllers plus arbitration hardware |
| Cost | Higher | Lower |
| Suited to | Continuous processes, critical utilities, high-cost interruptions | Batch or discrete lines that tolerate a short pause |

```mermaid
flowchart TD
    A[Define the maximum tolerable control interruption] --> B{Is an outage of minutes or more acceptable}
    B -->|Yes| C[Cold standby with on-site spares and restore procedures]
    B -->|No| D{Is a pause of seconds with re-initialization acceptable}
    D -->|Yes| E[Warm standby with periodic sync and bumpless init logic]
    D -->|No| F{Is a sub-second interruption acceptable}
    F -->|Yes| G[Hot standby with synchronized state]
    F -->|No| H[Fault-tolerant voting architecture or process redesign]
```

### Availability Analysis

#### Model

Consider a redundant pair with per-controller failure rate $\lambda = 1/\text{MTBF}$ and mean time to repair $\text{MTTR}$. Let $\rho = \lambda \cdot \text{MTTR}$. Four contributions determine the annual controller-function downtime:

1. **Double fault.** Both units are down at the same time. For a single repair crew, the steady-state probability is $P_0 = \dfrac{2\rho^2}{1+2\rho+2\rho^2}$.
2. **Uncovered failures.** The failover does not work, with probability $1-c$. The outage then lasts roughly one repair time, so the contribution is $(1-c)\,\lambda\,\text{MTTR}$.
3. **Common-cause failures.** A fraction $\beta$ of the failure rate disables both units, contributing $\beta\,\lambda\,\text{MTTR}$.
4. **Switchover interruptions.** Each active-unit failure causes an interruption of $T_{sw}$. Over a year this is $\lambda \cdot 8760 \cdot T_{sw}$ seconds. It counts as an outage only to the extent the process cannot ride through it.

A latent fault in the standby makes the pair behave like a single unit. If $\lambda_u$ is the undetected failure rate of the standby and $T$ is the interval between tests that would reveal it, the probability the standby is already failed and unnoticed is approximately $\lambda_u T/2$. For example, if undetected faults are 10% of the controller failure rate ($\lambda_u = 3.33\times10^{-7}$ per hour) and the standby is tested once a year ($T = 8760$ h), the probability is about $0.15\%$. Quarterly testing reduces it to about $0.04\%$. Coverage should be reduced accordingly.

**Example**

All parameters are illustrative [Inference]. Coverage, $\beta$, and switchover times must be justified for the actual product and installation.

```python
SEC_PER_YEAR = 8760 * 3600
HOURS_PER_YEAR = 8760

mtbf_h = 300_000.0
mttr_h = 8.0
lam = 1.0 / mtbf_h
rho = lam * mttr_h

def pair_downtime(coverage, beta, t_switch_s):
    double_fault = 2 * rho**2 / (1 + 2 * rho + 2 * rho**2) * SEC_PER_YEAR
    uncovered = (1 - coverage) * lam * mttr_h * SEC_PER_YEAR
    common_cause = beta * lam * mttr_h * SEC_PER_YEAR
    switchover = lam * HOURS_PER_YEAR * t_switch_s
    return double_fault, uncovered, common_cause, switchover

single = mttr_h / (mtbf_h + mttr_h) * SEC_PER_YEAR
print(f"Single CPU: downtime={single:.3f} s/yr, A={1 - single / SEC_PER_YEAR:.8f}")

cases = {
    "Hot standby": (0.99, 0.05, 0.2),
    "Warm standby": (0.95, 0.05, 20.0),
}
for name, (c, b, t_sw) in cases.items():
    parts = pair_downtime(c, b, t_sw)
    total = sum(parts)
    print(f"{name}: double={parts[0]:.3f} uncovered={parts[1]:.3f} "
          f"common-cause={parts[2]:.3f} switchover={parts[3]:.3f} "
          f"total={total:.3f} s/yr, A={1 - total / SEC_PER_YEAR:.8f}, "
          f"improvement={single / total:.1f}x")
```

**Output**

```text
Single CPU: downtime=840.938 s/yr, A=0.99997333
Hot standby: double=0.045 uncovered=8.410 common-cause=42.048 switchover=0.006 total=50.508 s/yr, A=0.99999840, improvement=16.6x
Warm standby: double=0.045 uncovered=42.048 common-cause=42.048 switchover=0.584 total=84.725 s/yr, A=0.99999731, improvement=9.9x
```

**Conclusions from the example**

- Both standby schemes cut controller downtime substantially, but the benefit is far smaller than ideal independence would suggest. The common-cause term dominates, and it is identical for hot and warm designs.
- The switchover interruption contributes little to annual downtime in either case. Its real cost is the process disturbance each failover causes, which availability percentages do not capture.
- The warm design loses mainly through lower coverage, since a less deterministic takeover fails more often.
- Reducing $\beta$ through independent power feeds, physical separation, and diversity usually improves availability more than a faster switchover.

### Configuration Parameters

The following table lists the kinds of parameters a redundant pair typically exposes. Names and defaults vary widely between products, and the values are illustrative only.

| Parameter | Purpose | Illustrative Setting |
| --- | --- | --- |
| Heartbeat period | Rate of liveness messages | 10 ms |
| Missed-heartbeat count | Failures tolerated before declaring peer lost | 3 |
| Preferred primary | Tie-break when both units start together | Unit A |
| Sync data scope | Which memory regions are synchronized | Process data and retentive tags |
| Auto-resynchronize | Restore redundancy automatically after repair | Enabled, with operator confirmation for the first sync |
| I/O update interval and multiplier | Sets the I/O watchdog | 50 ms with multiplier 3 |
| Output behavior during transfer | Hold last state or fail to a defined value | Hold last state for a bounded time |
| Failover on I/O loss | Whether loss of I/O on the primary triggers failover | Enabled |
| Online change policy | Whether program edits propagate while running | Enabled, with revision check |

### Commissioning and Testing

Redundancy that is never tested may not work. Run these tests during acceptance and repeat them periodically.

| Test | Method | Expected Result |
| --- | --- | --- |
| Initial synchronization | Power both units, load the program, and observe sync status | Secondary reaches the qualified state |
| Commanded switchover | Issue a controlled switchover under load | Role change within the specified time; no output disturbance beyond the specification |
| Primary power loss | Remove power from the primary | Secondary takes over; HMI data resumes after reconnect |
| Primary stop or fault | Force a major fault or stop mode on the primary | Failover occurs as designed |
| Redundancy link failure | Disconnect one link, then both | Primary continues; alarms raised; no split brain |
| Network path failure | Break one network path or switch | Network recovers inside the I/O watchdog time |
| Secondary loss and return | Remove and reinsert the secondary | Primary continues; secondary resynchronizes |
| Online program change | Edit the running program | Change propagates to the secondary with matching revision |
| Process disturbance measurement | Record key loop outputs and process values during each test | Bump within acceptance limits |

Record the measured switchover time for each test and compare it with the time budget.

### Maintenance and Operations

- **Rolling firmware upgrade:** Where supported, upgrade the secondary first, resynchronize, perform a controlled switchover, then upgrade the former primary. Confirm that the vendor supports mixed firmware versions during the upgrade, because many products require identical versions for a qualified secondary.
- **Replacing a failed unit:** Install the replacement with the same hardware revision and firmware as the survivor, then let it synchronize. Carefully verify which unit is the healthy one before removing hardware.
- **Configuration backup:** Keep an offline copy of the program and configuration. Synchronization copies defects as faithfully as good code.
- **Repair promptly:** Until the failed unit is replaced, the system has no redundancy, so the MTTR directly sets the exposure to a second failure.
- **Periodic switchover:** Switching roles on a schedule exposes latent faults in the standby and keeps staff practiced.

### Monitoring and Diagnostics

| Signal | Why It Matters |
| --- | --- |
| Redundancy status (qualified, unsynchronized, disqualified) | Shows whether the system is actually protected |
| Sync link health and error counters | Early warning of link degradation |
| Switchover count and timestamps | Reveals unexplained or repeated failovers |
| Scan time and sync time | Detects scan growth that erodes detection speed |
| Firmware and program revision on each unit | Catches mismatches before they disqualify the secondary |
| Per-unit diagnostics (temperature, memory, battery) | Predicts hardware wear-out |
| Loss-of-redundancy alarm | Prompts repair during the exposure window |

Alarm on loss of redundancy as a priority event. A pair that has silently degraded to a single controller offers no protection but still looks healthy to operators.

### Safety and Cybersecurity Considerations

- **Safety is separate from availability.** Hot standby raises the availability of a standard control function. It is not a safety function. Safety functions that must meet a required Safety Integrity Level (SIL) use certified safety controllers and architectures assessed under IEC 61508 and IEC 61511, where a redundant arrangement can increase spurious trips even as it improves safety.
- **Systematic faults replicate.** Synchronization copies the program and state to both units, so a logic error, a bad configuration, or a corrupted variable affects both. Redundancy protects against random hardware failures, not against software defects.
- **Cybersecurity.** The redundancy link should be isolated and not routable from outside the control zone. Restrict who can command a switchover or change the preferred primary, log role changes, and protect firmware and configuration changes with the same rigor on both units, because an attacker who reaches one controller can propagate malicious logic through synchronization.

### Common Pitfalls

- Treating a redundant CPU pair as complete redundancy while power, networks, I/O, and field wiring remain single points of failure.
- Assuming the standby is healthy without monitoring its qualification status or testing failover.
- Underestimating switchover time and discovering that the I/O watchdog expires first.
- Over-sizing the synchronized data set until scan time grows enough to threaten loop performance.
- Omitting state from synchronization, such as edge-detection history or sequence steps, causing false triggers or restarts after takeover.
- Allowing dual-active outputs when the redundancy link fails, because no tie-break or arbitration exists.
- Setting heartbeat timeouts so short that normal network jitter causes spurious switchovers.
- Failing to configure clients (SCADA, historians, gateways) to reconnect after a role change.
- Running mismatched firmware or program revisions and leaving the secondary permanently disqualified.
- Leaving a failed unit unrepaired because the process "is still running".
- Relying on a vendor's quoted switchover time without verifying it under the plant's actual load and configuration.
- Expecting redundancy to protect against a software defect or a cyberattack that affects both controllers identically.

**Conclusion**

Hot and warm standby controllers shorten the interruption caused by a controller failure from the hours of a manual repair to seconds or less. A hot standby keeps the secondary continuously synchronized, so takeover is fast and the process state is preserved. A warm standby accepts partial synchronization and a longer, more disruptive takeover in exchange for lower cost and complexity. In both cases, the benefits depend on the details around the controller pair: independent power and networks, deterministic role arbitration that prevents split brain, accurate synchronization of the right data, I/O watchdogs longer than the switchover time, and clients that reconnect cleanly. Quantitative analysis shows that common-cause failures, imperfect coverage, and latent standby faults, not the raw switchover speed, usually limit the achievable availability. Because behavior varies by vendor, product, and firmware, every claim about switchover time, synchronization scope, and failover behavior should be confirmed against product documentation and verified by testing in the installed system.

**Related Topics**

- Redundant Industrial Network Topologies and Recovery Protocols
- Voting Architectures and Fault-Tolerant Controllers
- Redundant Power Supply and Uninterruptible Power Design
- Redundant I/O and Field Device Wiring
- Bumpless Transfer and PID Initialization Techniques
- Common-Cause Failure Analysis and the Beta-Factor Model
- Reliability Block Diagrams and Markov Availability Modeling
- Online Program Changes and Rolling Firmware Upgrades
- OPC UA Server Redundancy and SCADA Failover
- Redundancy Diagnostics, Alarming, and Periodic Testing
- Functional Safety Architectures and Spurious Trip Rates
- Cybersecurity of Redundant Controller Pairs