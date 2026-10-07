## Cable Redundancy


Cable redundancy in EtherCAT converts the normal open-ended line topology into a **physical ring** so that a single cable break, connector failure, or slave power loss does not interrupt communication with the remaining slaves (SubDevices). The master (MainDevice) uses **two Ethernet ports** and sends every frame out of both. Because the EtherCAT Slave Controller (ESC) automatically closes the loop at any open port, a ring behaves as two independent lines the instant it is broken. No special slave hardware is required beyond the standard ESC loopback behavior, which is why redundancy is available on essentially all EtherCAT slaves. The behavior is described in ETG.1000 (protocol) and ETG.1500 (master requirements), with master-specific detail in vendor documentation; the details below should be verified against those sources and the master vendor's manual.

### Purpose and Principle

**Key Points**

- A ring of $N$ slaves is wired as a line whose **last slave is connected back to the master's second port**.
- The master sends each cyclic frame on **both ports** (primary and secondary). In normal operation, the frame sent on port A travels through all slaves in one direction and returns to port B, and the frame sent on port B does the same in the opposite direction.
- In a **healthy ring**, each ESC processes a frame from only one direction. A frame arriving from the other direction is forwarded without data processing, so no datagram is processed twice.
- On a **break**, each half of the network becomes a normal line: the ESC at the break sees an open port and loops the frame back to the master through the same path. The master receives the two half-frames on the two ports and merges the data.
- Recovery is **seamless in the ideal case**: data for all slaves is still delivered in the very next cycle after the break, with no communication restart required [Inference: exact behavior in the cycle where the break occurs depends on the master implementation].
- The mechanism protects against **one** fault. A second break isolates the segment between the two breaks.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="12">
<title>EtherCAT Cable Redundancy Ring (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">Cable Redundancy: Healthy Ring and Single Break (svg_diagram)</text>
<text x="190" y="46" text-anchor="middle" font-weight="bold">Healthy ring</text>
<rect x="20" y="70" width="90" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="65" y="92" text-anchor="middle">Master</text>
<text x="65" y="108" text-anchor="middle">Port A / Port B</text>
<rect x="150" y="70" width="60" height="40" fill="#dcfce7" stroke="#166534" />
<text x="180" y="95" text-anchor="middle">S1</text>
<rect x="250" y="70" width="60" height="40" fill="#dcfce7" stroke="#166534" />
<text x="280" y="95" text-anchor="middle">S2</text>
<rect x="250" y="170" width="60" height="40" fill="#dcfce7" stroke="#166534" />
<text x="280" y="195" text-anchor="middle">S3</text>
<rect x="150" y="170" width="60" height="40" fill="#dcfce7" stroke="#166534" />
<text x="180" y="195" text-anchor="middle">S4</text>
<line x1="110" y1="85" x2="150" y2="85" stroke="#111" stroke-width="2" />
<line x1="210" y1="90" x2="250" y2="90" stroke="#111" stroke-width="2" />
<line x1="280" y1="110" x2="280" y2="170" stroke="#111" stroke-width="2" />
<line x1="250" y1="190" x2="210" y2="190" stroke="#111" stroke-width="2" />
<line x1="150" y1="190" x2="65" y2="190" stroke="#111" stroke-width="2" />
<line x1="65" y1="190" x2="65" y2="120" stroke="#111" stroke-width="2" />
<text x="190" y="250" text-anchor="middle" fill="#444">Both master ports connected; frames circulate in both directions</text>
<text x="570" y="46" text-anchor="middle" font-weight="bold">Single cable break</text>
<rect x="420" y="70" width="90" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="465" y="92" text-anchor="middle">Master</text>
<text x="465" y="108" text-anchor="middle">Port A / Port B</text>
<rect x="550" y="70" width="60" height="40" fill="#dcfce7" stroke="#166534" />
<text x="580" y="95" text-anchor="middle">S1</text>
<rect x="650" y="70" width="60" height="40" fill="#dcfce7" stroke="#166534" />
<text x="680" y="95" text-anchor="middle">S2</text>
<rect x="650" y="170" width="60" height="40" fill="#dcfce7" stroke="#166534" />
<text x="680" y="195" text-anchor="middle">S3</text>
<rect x="550" y="170" width="60" height="40" fill="#dcfce7" stroke="#166534" />
<text x="580" y="195" text-anchor="middle">S4</text>
<line x1="510" y1="85" x2="550" y2="85" stroke="#111" stroke-width="2" />
<line x1="610" y1="90" x2="650" y2="90" stroke="#111" stroke-width="2" />
<line x1="680" y1="110" x2="680" y2="140" stroke="#111" stroke-width="2" />
<line x1="680" y1="150" x2="680" y2="170" stroke="#b91c1c" stroke-width="2" stroke-dasharray="4,3" />
<text x="705" y="150" fill="#b91c1c" font-weight="bold">X</text>
<line x1="650" y1="190" x2="610" y2="190" stroke="#111" stroke-width="2" />
<line x1="550" y1="190" x2="465" y2="190" stroke="#111" stroke-width="2" />
<line x1="465" y1="190" x2="465" y2="120" stroke="#111" stroke-width="2" />
<text x="570" y="250" text-anchor="middle" fill="#444">Break between S2 and S3: two lines, each closed by ESC loopback</text>
</svg>

### Physical Topology Requirements

| Requirement | Detail |
| --- | --- |
| Master ports | Two independent Ethernet ports (two NICs, or a dual-port NIC) dedicated to EtherCAT |
| Slave ports | Standard slaves with two ports can be chained in a ring; the last slave's free port is cabled to the master's second port |
| Branches | Junction slaves (3 or 4 ports) can be used, but only the **main line** forms the ring. Branch segments hang off the ring as ordinary stubs and are **not protected** because a break on a branch isolates only that branch |
| Switches | Standard Ethernet switches must not be placed inside the ring |
| Cabling | Standard EtherCAT cabling (Ethernet copper, or E-Bus inside a modular coupler system) |

**Protected and unprotected parts**

- Slaves on the ring are protected against a single cable failure between any two adjacent ring devices.
- A **slave power failure** or device failure in the ring is equivalent to a break at that device. Slaves before and after it remain reachable from the two sides, but the failed slave itself is naturally lost. Some slaves (for example, those with a physical-layer bypass or with power routed through the bus) may retain forwarding capability without power; this is device-specific [Unverified: verify in the slave documentation].
- **Master failure** is not protected by cable redundancy; that requires master redundancy (see below).

### Frame Flow in Normal Operation

In a closed ring the master transmits the same frame content on both ports:

1. **Frame A** leaves Port A and travels through S1, S2, ..., SN, then arrives at Port B.
2. **Frame B** leaves Port B and travels through SN, ..., S2, S1, then arrives at Port A.
3. Each ESC has a **processing direction**: it processes datagrams on the path from its lowest-numbered port (typically port 0) toward the next port, and forwards traffic entering from the opposite direction without modifying data. With both frames in the ring, each slave therefore processes exactly one of them, and the working counter reflects that.
4. The master receives both frames and uses **one as the valid data path** (the processed frame). The other frame, having passed unprocessed through every slave, acts as a **link-integrity probe**: it proves that the ring is closed.

The unprocessed frame is compared with the frame originally sent. If it returns with an unchanged working counter (zero increments) and unchanged data, the master concludes that the ring is intact.

$$WKC_{processed} = WKC_{expected}, \qquad WKC_{probe} = 0 \;\Rightarrow\; \text{ring intact}$$

The **C (circulating frame) bit** in the datagram header supports loop protection: an ESC sets it when a frame passes an open loop path, so that a frame that has already circulated is discarded on the next pass rather than looping forever. [Inference: detailed use of the flag by the ESC depends on the ESC type and configuration.]

### Frame Flow After a Cable Break

Consider a break between slave $k$ and slave $k+1$.

1. Frame A leaves Port A, passes S1 through Sk, and reaches the open port of Sk. Sk's ESC **loops the frame back** and it returns to the master through S(k-1) ... S1, arriving at **Port A**.
2. Frame B leaves Port B, passes SN through S(k+1), reaches the open port of S(k+1), loops back, and returns to **Port B**.
3. Slaves S1 to Sk process Frame A. Slaves S(k+1) to SN process Frame B.
4. The master combines the two returning frames, obtaining process data from all slaves, and the total working counter equals the expected value.

```mermaid
flowchart LR
    MA[Master Port A] --> S1 --> S2 --> Sk
    Sk -. break .- Sk1[S k+1]
    Sk1 --> SN
    SN --> MB[Master Port B]
    MB --> SN
    Sk1 --> Sk1L[loopback at S k+1]
    Sk --> SkL[loopback at S k]
    SkL --> S2R[S2] --> S1R[S1] --> MAR[Master Port A]
    Sk1L --> SNR[S N] --> MBR[Master Port B]
```

Because the two returning frames each carry part of the working counter, the master **adds** the partial working counters and compares the sum with the expected value:

$$WKC_{total} = WKC_{A} + WKC_{B} = WKC_{expected}$$

A total that matches the expectation means all slaves are still being served, even though the topology has changed.

### Detecting and Localizing the Break

| Mechanism | Description |
| --- | --- |
| **Link status of the master ports** | If the break is adjacent to the master, the NIC reports link down; this alone does not identify breaks deeper in the ring |
| **Probe frame behavior** | The unprocessed frame no longer returns on the opposite port, or a processed frame arrives on both ports |
| **Working counter split** | Partial working counters on Port A and Port B reveal how many slaves each half serves |
| **ESC port status registers** | Register 0x0110 (DL Status) shows link and communication status for each port; registers around 0x0300 hold RX error and lost-link counters for each port |
| **Topology scan** | The master reads DL Status from all slaves and finds the pair of ports that lost communication |

The broken location is where two neighboring slaves both report **no link** on their facing ports. The master or diagnostic tool can report "cable break between slave $k$ and slave $k+1$".

**Selected ESC registers for diagnostics** (addresses typical for ET1100-class ESCs; verify in the data sheet)

| Register | Address | Use |
| --- | --- | --- |
| DL Status | 0x0110 | Physical link, loop state, and communication state per port |
| DL Control | 0x0100 | Loop control per port (auto-close, forced open or closed) |
| Invalid Frame Counter | 0x0300 (per port) | Counts corrupted frames received |
| RX Error Counter | 0x0301 (per port) | Physical layer errors |
| Lost Link Counter | 0x0310 (per port) | Number of link losses |
| Forwarded RX Error Counter | 0x0308 (per port) | Errors seen by earlier slaves and forwarded |

Frequent lost-link counts on a port are a strong indication of a marginal cable or connector even before a hard failure occurs. A **forwarded** RX error counter helps identify which segment introduced the error, because the slave immediately after the fault increments the forwarded counter.

### Master Implementation Requirements

Cable redundancy is a **master feature**. The master must:

1. Drive **two network interfaces** and transmit every cyclic frame on both.
2. Receive frames on both interfaces and **merge** data and working counters correctly for ring and broken-ring states.
3. Distinguish the **processed** path from the **probe** path in a closed ring.
4. Detect **topology changes** and report them to the application (for example through a diagnostic flag or callback).
5. Continue to send **DC drift compensation** datagrams (ARMW/FRMW) in a way that keeps the reference clock reachable from both halves after a break. [Inference: handling differs between masters; a break may require selecting the reference clock's side as authoritative.]
6. Optionally attempt **automatic re-closing** and revalidation of the ring when the cable is repaired.

**Cycle time impact**

Sending on both ports typically **does not increase the cycle time significantly**, because the two frames travel in parallel. However, the master needs enough CPU and NIC capacity to handle twice the frame processing per cycle, and jitter on two interfaces must be managed [Unverified: overhead depends on master implementation and hardware].

**Example (pseudo-flow of the receive logic)**

```c
/* Illustrative, master-neutral pseudo-code; not a real API */
typedef struct {
    uint16_t wkc;
    uint8_t  data[MAX_LEN];
    int      valid;
} rx_result_t;

int process_redundant_cycle(rx_result_t *a, rx_result_t *b, uint16_t wkc_expected)
{
    uint16_t total = 0;
    if (a->valid) total += a->wkc;
    if (b->valid) total += b->wkc;

    if (total == wkc_expected) {
        if (a->valid && b->valid && a->wkc == 0 && b->wkc > 0) {
            /* closed ring: B processed, A is the unprocessed probe */
            return RING_OK;
        }
        if (a->valid && b->valid && a->wkc > 0 && b->wkc > 0) {
            /* both frames processed different slave subsets: broken ring */
            return RING_BROKEN_SERVICED;
        }
        return RING_OK;
    }
    return RING_DEGRADED;   /* wkc mismatch: additional fault, slave loss, or lost frame */
}
```

**Output** (illustrative)

```text
Cycle 4811: ring OK, WKC 24/24
Cycle 4812: break detected between slave 7 and slave 8, WKC A=14 B=10 total=24/24
Cycle 4813: operating as two lines, application notified
```

### Master Configuration in Practice

| Master or tool | Typical way to enable cable redundancy |
| --- | --- |
| **TwinCAT** | Enable the **Cable Redundancy** option on the EtherCAT device and assign a second adapter |
| **acontis EC-Master** | Redundancy mode configured at master initialization with a second link-layer instance |
| **IgH EtherCAT Master** | Supports a **redundancy** option with a backup device (for example via `backup_devices` configuration); check the version documentation |
| **SOEM** | Provides a redundancy mode through a redundant port structure (`ecx_redport`) and `ec_init_redundant` [Unverified: verify in the SOEM version used] |
| **Other commercial stacks** | Usually a configuration flag plus a second network adapter |

Exact option names, supported driver combinations, and behavior vary by product and version.

### Recovery and Ring Re-closure

After the cable is repaired:

1. The ports at the former break come up, and the ESCs open the loop path for the reconnected segment.
2. The master notices that the probe frame returns again (or that DL Status shows link on the previously open ports).
3. The master verifies the **topology and slave order**, since a wrongly reconnected cable could change the ring order.
4. The master returns to normal ring operation, typically without any state change for the slaves.

If a slave lost power during the fault, it restarts in Init, and the master must bring it back through the EtherCAT State Machine (Init, Pre-Op, Safe-Op, Op) and rejoin the process image. Because the master already knows the configuration, this is usually automatic, but it may require the slave's **Hot Connect** or restart handling to be configured.

### Interaction with Other Mechanisms

| Mechanism | Interaction with cable redundancy |
| --- | --- |
| **Distributed Clocks** | Propagation delays and the reference clock are position-dependent; after a break, the second half still receives system time distributed from the reference clock through the master. Some masters re-evaluate the reference clock or delay values after topology changes. |
| **Working counter monitoring** | The master must compare the **summed** working counter; a per-frame comparison would raise false alarms on a broken ring. |
| **Mailbox communication** | Mailbox traffic continues per slave; a request in flight during the break may need a **repeat** using the mailbox repeat service. |
| **Hot Connect** | Groups of slaves can attach or detach at runtime; combining hot connect with redundancy requires that the ring closure is not affected by the group's connection state. |
| **Safety over EtherCAT (FSoE)** | The black channel principle keeps safety independent of the redundancy mechanism, but a break with lost frames can still trigger FSoE timeouts if recovery exceeds the watchdog time. |
| **Master redundancy** | Cable redundancy does not protect against master failure. Hot-standby master concepts exist but are vendor-specific. |

### Availability Considerations

A ring improves availability because a single fault no longer stops the network. As a simple illustration, if the probability of a given segment failing within a period is $p$ and the network has $n$ segments, then:

- **Line topology**: any single segment failure loses communication to part of the network. The probability that all slaves remain reachable is $(1-p)^n$.
- **Ring topology**: all slaves remain reachable after any single segment failure. The probability of losing reachability requires at least two segment failures, approximately $\binom{n}{2}p^2$ for small $p$.

$$P_{loss,ring} \approx \binom{n}{2}\,p^2 \;\ll\; P_{loss,line} \approx n\,p \quad (p \ll 1)$$

This simplified model ignores slave failures, repair times, and common-cause faults such as a cable tray being severed at one point, which take out both directions at once. Routing the return path of the ring **physically separately** from the outgoing path reduces common-cause risk.

### Design Considerations

**Key Points**

- Use **two dedicated NICs** with identical driver quality; unequal driver latency causes asymmetric jitter.
- Route the **return cable separately** from the outgoing cable where possible so a single physical event cannot cut both.
- Configure diagnostic reporting so that a break **raises an alarm** even though communication continues; an unnoticed first break leaves the system without protection against the second.
- Monitor the ESC **lost-link and RX error counters** to detect degrading cables before failure.
- Verify the master's behavior for **DC-synchronous** applications during a break, including reference clock selection and possible cycle jitter.
- Test redundancy by **deliberately unplugging** cables at several positions (near the master, mid-ring, at the last slave) and by **powering down** a slave, and record the recovery behavior.
- Keep branches short and understand that **branch segments are unprotected**.
- Behavior on multiple faults, timing of recovery, and diagnostic detail varies by master and slave implementation; consult the vendor documentation.

### Common Pitfalls

- **Only one master port connected**: The network runs as a normal line, and redundancy does not exist even though it is configured.
- **Standard switch inside the ring**: Breaks determinism and can create uncontrolled loops or duplicated frames.
- **Comparing working counters per frame**: Produces false errors on a broken ring. Compare the sum.
- **Ignoring the first fault**: The system continues running and the operator never learns that redundancy is already used up.
- **Expecting branch protection**: Junction branches are not part of the ring.
- **Assuming zero disturbance**: The cycle in which the break occurs may lose or delay a frame, so applications must tolerate a single missed update [Inference: master dependent].
- **DC reference clock behind the fault**: The isolated half may lose clock synchronization if the master cannot supply system time to it.
- **Different NIC performance on the two ports**: Skews arrival times and increases jitter on the merged process image.
- **Forgetting to re-verify topology after repair**: A cable reconnected to the wrong port changes the ring order.

### Conclusion

Cable redundancy turns an EtherCAT line into a ring by connecting the last slave back to a second master port and transmitting every frame on both ports. In a healthy ring each slave processes one frame while the other acts as an unprocessed probe, and after a single break the ESC loopback at each side of the fault splits the ring into two working lines whose partial working counters sum to the expected total. It requires no special slave hardware, only a two-port master that merges both receive paths, monitors the summed working counter, and reports topology changes. A robust deployment routes cables separately, monitors ESC error counters, tests recovery deliberately, and pairs cable redundancy with a master redundancy strategy where master failure must also be tolerated.

**Related Topics**

- ESC Loop Control and DL Status Registers
- Working Counter Diagnostics
- Hot Connect Groups
- Master Redundancy and Hot-Standby Concepts
- Distributed Clocks Reference Clock Handover
- ESC Error Counters and Cable Diagnostics
- Junction Slaves and Branch Topologies
- Safety over EtherCAT (FSoE) Timeout and Watchdog Design
- Wireshark Analysis of Redundant Ring Traffic