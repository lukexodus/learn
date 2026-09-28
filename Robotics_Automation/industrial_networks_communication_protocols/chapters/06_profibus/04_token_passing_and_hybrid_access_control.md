## Token Passing and Hybrid Access Control

### Overview

PROFIBUS's bus access mechanism — introduced at a high level under PROFIBUS's architecture and protocol stack — is a hybrid scheme combining token passing among masters with master/slave polling beneath each master's token possession. This topic examines that mechanism in detail: how the logical token ring is formed and maintained among masters sharing a physical segment, how it provides formally bounded worst-case access latency, and how it coexists with the underlying master/slave data exchange that actually carries the network's payload traffic.

### Why a Hybrid Scheme

**Key Points**

Pure token-passing schemes (as used in some other legacy network technologies) provide excellent determinism among peer stations but are not naturally suited to a network where a small number of masters need to conduct extensive, repeated request/response exchanges with many subordinate slave devices — a pure token-passing model would require every slave device to also participate in the token ring, adding unnecessary protocol overhead to devices that never need general peer-to-peer communication rights, only the ability to respond when polled. Conversely, a pure master/slave scheme (as used by classic serial Modbus, covered under Modbus's master/slave architecture) works well with exactly one master but has no native mechanism for multiple masters to fairly and deterministically share the same bus. PROFIBUS's hybrid design addresses both needs simultaneously: token passing governs access among the (typically few) masters, while master/slave polling governs each master's own subordinate slave traffic during its token-holding window.

### The Logical Token Ring

**Key Points**

- **Token as a bus-access permission, not a physical object**: The "token" is a specially formatted data-link-layer frame passed from one master to the next in a defined sequence, granting the receiving master exclusive permission to transmit on the bus until it either completes its allotted work or its token-holding time expires, at which point it passes the token onward.
- **Address-ordered ring**: Masters are logically organized into a ring based on their station addresses, in ascending order, wrapping from the highest-addressed master back to the lowest — the token circulates around this logical ring continuously during normal operation, regardless of the masters' actual physical position on the bus (which, being a shared multidrop medium, has no inherent "ring" topology at the physical layer; the ring is purely a logical addressing construct layered atop the physical bus).
- **Target Rotation Time (TTR)**: A configured parameter representing the maximum time the token is expected to take to complete one full circulation around the ring of all active masters. Each master tracks actual elapsed time since it last held the token and compares this against TTR to determine how much of its own token-holding window it can use for lower-priority traffic (described further below) without risking other masters missing their expected access window.

### Illustration: Token Ring Circulation Among Masters (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280">
\<style\>
.master { fill: #e3edfb; stroke: #1a5fb4; stroke-width: 2; }
.token { stroke: #a87b00; stroke-width: 2.5; fill: none; marker-end: url(#arrow4); }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">Logical Token Ring (svg_diagram)</text>
<rect x="60" y="40" width="130" height="45" class="master" />
<text x="70" y="67" class="lbl">Master Addr 2</text>
<rect x="500" y="40" width="130" height="45" class="master" />
<text x="510" y="67" class="lbl">Master Addr 8</text>
<rect x="500" y="200" width="130" height="45" class="master" />
<text x="510" y="227" class="lbl">Master Addr 15</text>
<rect x="60" y="200" width="130" height="45" class="master" />
<text x="70" y="227" class="lbl">Master Addr 22</text>
<path d="M190,60 C300,20 400,20 500,60" class="token" />
<path d="M630,85 C650,140 650,150 630,205" class="token" />
<path d="M500,222 C400,260 300,260 190,222" class="token" />
<path d="M60,200 C40,140 40,130 60,85" class="token" />

<text x="230" y="290" class="lbl">Token circulates in ascending address order, wrapping back to lowest address</text>

</svg>

### Token Loss and Recovery

**Key Points**

Because the token is a transient logical construct rather than a persistent physical signal, mechanisms must exist to detect and recover from a lost token (e.g., due to a transmission error corrupting the token frame, or a master failing/disconnecting while holding it):

- **Timeout-based token regeneration**: If no master observes any bus activity for a defined timeout period, one or more masters (typically the one with the lowest station address, per the protocol's defined recovery rule) will generate a new token, re-establishing the ring.
- **Multiple simultaneous token claims**: If more than one master times out and attempts to regenerate the token simultaneously, a defined arbitration rule (again generally favoring the lowest station address) resolves the conflict, ensuring only one token ultimately circulates.

### GAP Maintenance: Admitting New Masters to the Ring

**Key Points**

The **GAP (Gap between stations)** is the range of station addresses between a given master and the next active master in the logical ring — including any addresses in that range not currently occupied by an active master. Periodically (governed by the **GAP update factor**, a configurable parameter controlling how many token rotations occur between each such check), each master polls its GAP range to check whether a new master has been connected to the bus at one of those previously inactive addresses. If a new master responds, it is admitted into the logical token ring at its address's correct position, and subsequent token passes include it going forward.

**Example**

A larger GAP update factor (checking the gap less frequently) improves overall cyclic performance, since less of each master's token-holding window is spent on this maintenance check, at the cost of a longer delay before a newly connected master is actually admitted into the ring and able to begin communicating; a smaller GAP update factor admits new masters more quickly at a proportional cost to steady-state cyclic throughput. This is the specific mechanism underlying the general cycle-time tuning tradeoff introduced under PROFIBUS DP's performance-tuning discussion. [Inference: exact default GAP update factor values and their specific performance impact are DPM1-vendor and configuration-tool dependent; consult the specific master implementation's documentation for concrete tuning guidance.]

### Master/Slave Exchange Within a Token-Holding Window

**Key Points**

While a given master holds the token, it conducts its own master/slave request/response cycle with each of its assigned slaves in turn — sending a request frame and awaiting that specific slave's response before proceeding to the next assigned slave, precisely mirroring the request/response discipline covered generally under serial protocol error checking and flow control's discussion of polled application-layer flow control, but here occurring only during the master's bounded token-holding interval rather than continuously. Once the master has completed its full cycle of assigned slaves (or its allotted token-holding time under TTR-based budgeting is reached, whichever comes first), it passes the token to the next master in the ring.

### Illustration: Token-Holding Window Internal Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220">
\<style\>
.box { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.high { fill: #e3edfb; stroke: #1a5fb4; stroke-width: 1.5; }
.low { fill: #fdf3d0; stroke: #a87b00; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 11px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">One Master's Token-Holding Window (svg_diagram)</text>
<rect x="30" y="60" width="640" height="60" class="box" />
<rect x="30" y="60" width="180" height="60" class="high" />
<text x="40" y="95" class="lbl">Poll Slave 1 (high priority)</text>
<rect x="210" y="60" width="180" height="60" class="high" />
<text x="220" y="95" class="lbl">Poll Slave 2 (high priority)</text>
<rect x="390" y="60" width="180" height="60" class="low" />
<text x="400" y="95" class="lbl">Low-priority/acyclic traffic</text>
<text x="400" y="112" class="lbl">(if time remains under TTR)</text>

<text x="30" y="150" class="lbl">Master completes all assigned slaves, or reaches TTR-derived time budget</text>

<text x="30" y="170" class="lbl">-&gt; Passes token to next master in address order</text>

</svg>

### Priority Classes: High-Priority and Low-Priority Traffic

**Key Points**

PROFIBUS distinguishes between **high-priority** cyclic data exchange (the core, timing-critical I/O polling with assigned slaves) and **low-priority** traffic (acyclic operations such as parameterization, diagnostics retrieval, or DPM2 engineering-tool access, as covered under PROFIBUS DP's device classes). A master's token-holding budget is preferentially allocated to completing its high-priority cyclic exchange first; only remaining time within the token-holding window (as governed by the TTR-derived budget) is available for low-priority traffic. This priority scheme ensures that occasional diagnostic or engineering-tool activity (DPM2 traffic) cannot indefinitely starve or degrade the network's core, timing-critical cyclic I/O performance — directly the mechanism referenced at a summary level under PROFIBUS's protocol stack's acyclic/cyclic data exchange distinction.

### Determinism Guarantee and Its Practical Limits

**Key Points**

The combination of address-ordered token circulation and TTR-bounded token-holding windows gives PROFIBUS DP a formally analyzable worst-case bound on how long any given master must wait to regain the token — a property generally described as **bounded, deterministic access latency**. This is a meaningful architectural advantage over unmanaged contention-based access schemes, but the practical determinism guarantee still depends on correct network configuration: an improperly configured TTR value, an excessive number of masters, or a GAP update factor that is too aggressive can each degrade the effective real-world cyclic performance even though the underlying token-passing mechanism itself remains formally deterministic. [Inference: the specific numeric relationship between TTR, GAP update factor, number of masters, and resulting worst-case cycle time is governed by the PROFIBUS DIN/IEC specification's formal timing model; exact calculation formulas are best obtained from the current official PROFIBUS specification or a specific DPM1 vendor's configuration tool, which typically performs this calculation automatically during network configuration.]

### Common Token-Passing-Related Issues

**Example**

- **Token loss under electrical noise**: A corrupted token frame (from EMI, as covered under electromagnetic interference and noise immunity, or from a bus fault) triggers the timeout-based regeneration mechanism, producing a brief, generally self-healing disruption, though frequent recurrence indicates an underlying noise or wiring integrity problem worth investigating rather than a normal operating condition.
- **Excessive number of masters degrading cyclic performance**: Since every additional master in the ring adds its own token-holding window to the total rotation time, adding masters (particularly ones conducting substantial low-priority traffic) can noticeably degrade overall network cyclic throughput even though every individual master's access remains formally bounded.
- **Misconfigured GAP update factor causing slow DPM2 admission**: An engineering laptop connected to diagnose a live network may experience an unexpectedly long delay before being admitted to the token ring if the GAP update factor is configured for maximum cyclic throughput rather than responsive master admission — a common point of field confusion during commissioning or troubleshooting sessions.

### Mermaid Diagram: Token-Passing and Recovery Logic

```mermaid
flowchart TD
    A[Master Holds Token] --> B[Poll All Assigned Slaves - High Priority]
    B --> C{Time Remaining Under TTR Budget?}
    C -->|Yes| D[Conduct Low-Priority/Acyclic Traffic]
    C -->|No| E[Skip Low-Priority Traffic This Cycle]
    D --> F[Check GAP Range for New Masters per GAP Update Factor]
    E --> F
    F --> G[Pass Token to Next Master in Address Order]
    G --> H{Token Successfully Received by Next Master?}
    H -->|Yes| A
    H -->|No, Timeout Elapses| I[Lowest-Address Master Regenerates Token]
    I --> A
```

**Related Topics**

- PROFIBUS Architecture and Protocol Stack
- PROFIBUS DP for Decentralized Periphery
- Electromagnetic Interference and Noise Immunity
- Serial Protocol Error Checking and Flow Control
- RS-485 Multidrop Network Design
- PROFINET Architecture and Real-Time Ethernet