## Real-Time Communication Classes and Performance Categories

### Framing: What "Real-Time" Actually Means

**Key Points**

- "Real-time" does not mean "fast" — it means the system provides a **guaranteed response within a defined time bound**, whether that bound is a microsecond or a second.
- Real-time systems are classified by the *consequence of missing a deadline*, not by their absolute speed.

### The Three Canonical Real-Time Classes

#### 1. Hard Real-Time

A missed deadline constitutes a **system failure**, potentially with safety or catastrophic consequences. There is no acceptable tolerance for late delivery.

- **Example domain**: Motion control synchronization across multiple axes, safety interlocks (emergency stop propagation).
- **Typical cycle times**: 31.25 µs – 1 ms
- **Design implication**: Networks serving hard real-time applications typically use fixed time-slot scheduling that eliminates contention entirely, since even rare worst-case delays are unacceptable.

#### 2. Soft Real-Time

A missed deadline causes **degraded performance or quality**, but does not constitute outright failure. Occasional lateness is tolerable if infrequent.

- **Example domain**: SCADA supervisory polling, HMI screen updates, non-critical alarm reporting.
- **Typical cycle times**: 100 ms – several seconds
- **Design implication**: Standard switched Ethernet with QoS prioritization is generally sufficient; occasional delay is absorbed without operational consequence.

#### 3. Firm Real-Time

A missed deadline makes that particular result **useless, but not harmful** — the system discards late data rather than acting on it, distinguishing this from hard real-time where late data is actively dangerous.

- **Example domain**: Video frame delivery for machine vision quality inspection, where a late frame is simply dropped rather than used.
- **Design implication**: Systems are designed to detect and discard late-arriving data rather than guaranteeing its timely arrival.

### Comparative Summary

| Class | Deadline Miss Consequence | Typical Cycle Time | Example Application |
| --- | --- | --- | --- |
| Hard real-time | System failure / safety risk | 31.25 µs – 1 ms | Servo motion synchronization, safety interlocks |
| Firm real-time | Result discarded as useless | Variable, application-dependent | Machine vision frame capture |
| Soft real-time | Degraded quality, tolerable | 100 ms – seconds | SCADA polling, HMI updates |

### IEC 61784-2 Performance Classes

Beyond the conceptual hard/firm/soft classification, industrial Ethernet standards define more granular **Real-Time Ethernet (RTE) classes** to characterize specific protocol implementations. IEC 61784-2 groups real-time Ethernet performance broadly as follows:

| Class Category | Mechanism | Approximate Achievable Cycle Time |
| --- | --- | --- |
| Class 1 (TCP/IP-based) | Standard Ethernet with priority tagging | ~5-10 ms |
| Class 2 (Modified stack) | Time-slot injection alongside standard traffic | ~1 ms |
| Class 3 (Dedicated hardware/summation frame) | Full determinism via specialized frame handling or dedicated ASICs | < 1 ms, into the low microsecond range |

[Unverified] Exact cycle time boundaries between these classes vary somewhat depending on the specific source document and protocol implementation; the categories above represent the general ordering of determinism/performance rather than precise universal thresholds.

### Mapping Application Requirements to Performance Classes

```mermaid
flowchart TD
    A[Application: Safety Interlock] --> B[Hard Real-Time]
    C[Application: Servo Motion Sync] --> B
    D[Application: Machine Vision Frame Capture] --> E[Firm Real-Time]
    F[Application: SCADA Polling] --> G[Soft Real-Time]
    H[Application: HMI Screen Refresh] --> G
    B --> I[Class 3: Dedicated Hardware / Summation Frame]
    E --> J[Class 2: Modified Stack Time-Slot]
    G --> K[Class 1: Standard TCP/IP with Priority Tagging]
```

### Illustration: Deadline Consequence Spectrum (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Real-Time Class Consequence Spectrum (svg_diagram)</text>
<rect x="40" y="60" width="170" height="140" fill="#ff9e9e" stroke="#8b0000" stroke-width="1.5" />
<text x="125" y="100" text-anchor="middle" font-size="12" font-weight="bold">Hard Real-Time</text>
<text x="125" y="120" text-anchor="middle" font-size="10">Missed deadline =</text>
<text x="125" y="135" text-anchor="middle" font-size="10">system failure</text>
<text x="125" y="160" text-anchor="middle" font-size="9">e.g. safety interlocks</text>
<rect x="235" y="60" width="170" height="140" fill="#ffe08a" stroke="#b8860b" stroke-width="1.5" />
<text x="320" y="100" text-anchor="middle" font-size="12" font-weight="bold">Firm Real-Time</text>
<text x="320" y="120" text-anchor="middle" font-size="10">Missed deadline =</text>
<text x="320" y="135" text-anchor="middle" font-size="10">result discarded</text>
<text x="320" y="160" text-anchor="middle" font-size="9">e.g. vision frames</text>
<rect x="430" y="60" width="170" height="140" fill="#a8e6a1" stroke="#2e7d32" stroke-width="1.5" />
<text x="515" y="100" text-anchor="middle" font-size="12" font-weight="bold">Soft Real-Time</text>
<text x="515" y="120" text-anchor="middle" font-size="10">Missed deadline =</text>
<text x="515" y="135" text-anchor="middle" font-size="10">degraded quality</text>
<text x="515" y="160" text-anchor="middle" font-size="9">e.g. SCADA polling</text>
</svg>

### Practical Example: Classifying an Application

Consider a robotic arm performing pick-and-place operations synchronized with a conveyor via an encoder feedback signal:

- **Position feedback loop** (encoder → controller → servo drive): classified as **hard real-time**, since a delayed position correction could cause a collision or dropped part. Cycle time requirement: typically sub-millisecond.
- **HMI display of cycle count to the operator**: classified as **soft real-time**, since a display lag of a few hundred milliseconds has no operational consequence.
- **Vision system checking part orientation before grip**: classified as **firm real-time**, since a late frame is simply skipped and the system waits for the next one rather than acting on stale image data.

This illustrates that a single machine typically contains **multiple real-time classes operating simultaneously** on different communication paths, which is why industrial networks often need to support prioritized, mixed traffic classes (cyclic hard real-time, acyclic firm/soft data, and diagnostic/best-effort traffic) concurrently rather than applying one uniform timing policy across the whole system.

### Determinism Verification Considerations

Because performance class claims are protocol- and configuration-dependent, verifying real-time behavior for a given installation typically involves:

- Measuring actual cycle time and jitter under realistic network load (not just idle-network conditions)
- Accounting for the specific number of nodes, topology depth (hop count), and frame sizes in the target installation
- Distinguishing datasheet/standard-conformance figures (measured under controlled test conditions) from field-deployed performance, which can differ due to cabling, EMI, and device-specific implementation quality [Inference: this gap between specification and field performance is a commonly cited practical concern rather than a guaranteed occurrence in every installation.]

### Common Pitfalls

- Assuming "real-time" means "fast" rather than "predictably bounded," leading to inappropriate protocol selection for hard real-time applications based solely on throughput figures.
- Applying a single real-time class label to an entire machine or system when different functions within it require different classes.
- Comparing performance class figures across vendors without verifying they were measured under comparable test conditions (topology, node count, frame size).

**Related Topics**

- Determinism, Latency, and Jitter in Control Networks
- IEC 61784-2 Real-Time Ethernet Classification
- Time-Sensitive Networking (TSN) Standards Overview
- Machine Vision Communication Requirements
- Motion Control Network Synchronization (EtherCAT, SERCOS)