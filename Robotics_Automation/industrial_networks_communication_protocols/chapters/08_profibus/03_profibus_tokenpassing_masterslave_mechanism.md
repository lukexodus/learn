## PROFIBUS Token-Passing Master-Slave Mechanism


### Introduction

PROFIBUS controls access to the shared bus medium with a **hybrid medium access method** defined in the Fieldbus Data Link layer (FDL, OSI Layer 2) of IEC 61158 (Type 3) and IEC 61784-1 (CPF 3). It combines two mechanisms:

1. **Token passing** among *active stations* (masters). Only the station holding the token may initiate transmission.
2. **Master-slave polling**. The master holding the token addresses *passive stations* (slaves), which respond only when polled.

This gives deterministic access for a single-master system (pure master-slave) and fair, bounded access for multi-master systems (token ring plus polling).

| Term | Definition |
| --- | --- |
| **Active station (master)** | Station that can hold the token and initiate telegrams |
| **Passive station (slave)** | Station that never initiates and only answers requests |
| **Token** | Special 3-byte telegram (SD4) granting the right to transmit |
| **Logical token ring** | Ring of active stations ordered by ascending address |
| **LAS** | List of Active Stations, kept by every master |
| **GAP list** | Addresses between a master's own address and its successor (NS) that are checked for new stations |
| **TS / PS / NS** | This Station, Previous Station, Next Station |
| **HSA** | Highest Station Address for active stations |

**Key Points**

- The token ring is *logical*, not physical. The physical topology is a bus (line), and the token order follows ascending station addresses.
- Slaves never hold the token. They are polled during the token holding time of their assigned master.
- All timing parameters (slot time, target rotation time, and others) must be consistent across every master. The configuration tool normally computes them. Exact numeric behavior may vary by implementation and standard edition.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="720" height="330" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Hybrid Access: Logical Token Ring and Polling (svg_diagram)</text>
<rect x="60" y="60" width="130" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="125" y="82" text-anchor="middle" fill="#111111">Master 2</text>
<text x="125" y="100" text-anchor="middle" fill="#111111">(active)</text>
<rect x="295" y="60" width="130" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="360" y="82" text-anchor="middle" fill="#111111">Master 5</text>
<text x="360" y="100" text-anchor="middle" fill="#111111">(active)</text>
<rect x="530" y="60" width="130" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="595" y="82" text-anchor="middle" fill="#111111">Master 9</text>
<text x="595" y="100" text-anchor="middle" fill="#111111">(active)</text>
<line x1="190" y1="78" x2="295" y2="78" stroke="#166534" stroke-width="2" />
<text x="242" y="72" text-anchor="middle" fill="#166534">token</text>
<line x1="425" y1="78" x2="530" y2="78" stroke="#166534" stroke-width="2" />
<text x="477" y="72" text-anchor="middle" fill="#166534">token</text>
<path d="M595 60 C595 30 125 30 125 60" fill="none" stroke="#166534" stroke-width="2" />
<text x="360" y="42" text-anchor="middle" fill="#166534">token returns to lowest address</text>
<rect x="30" y="220" width="90" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="75" y="245" text-anchor="middle" fill="#111111">Slave 10</text>
<rect x="140" y="220" width="90" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="185" y="245" text-anchor="middle" fill="#111111">Slave 11</text>
<rect x="315" y="220" width="90" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="360" y="245" text-anchor="middle" fill="#111111">Slave 20</text>
<rect x="550" y="220" width="90" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="595" y="245" text-anchor="middle" fill="#111111">Slave 30</text>
<line x1="100" y1="110" x2="75" y2="220" stroke="#92400e" stroke-dasharray="4 3" />
<line x1="150" y1="110" x2="185" y2="220" stroke="#92400e" stroke-dasharray="4 3" />
<line x1="360" y1="110" x2="360" y2="220" stroke="#92400e" stroke-dasharray="4 3" />
<line x1="595" y1="110" x2="595" y2="220" stroke="#92400e" stroke-dasharray="4 3" />

<text x="360" y="292" text-anchor="middle" fill="`#111111`">Solid: token passing among masters. Dashed: master polls its slaves while holding the token.</text>

<text x="360" y="310" text-anchor="middle" fill="`#374151`">Slaves never hold the token.</text>

</svg>

---

### Station Roles and Addressing

| Address | Meaning |
| --- | --- |
| 0 to 125 | Valid station addresses (masters and slaves) |
| 126 | Default address of unconfigured slaves (changeable with `Set_Slave_Add`) |
| 127 | Global broadcast address |

- Masters are limited to addresses up to **HSA** (default 126, but configurable lower to shorten GAP maintenance).
- One RS-485 segment holds up to 32 devices. Repeaters extend this, but the network remains limited to 126 addresses.

#### Master Classes (DP Context)

| Class | Function |
| --- | --- |
| **Class 1 master (DPM1)** | Cyclic data exchange, parameterization, configuration, and diagnostics for its assigned slaves |
| **Class 2 master (DPM2)** | Engineering, commissioning, and monitoring. It is usually a temporary station that joins the token ring. |

A slave is *owned* by exactly one class 1 master that can write outputs. Other masters can normally only read inputs and diagnostics.

---

### Token Telegram and Layer 2 Frames

Each character uses 11 bits: 1 start bit, 8 data bits, 1 even-parity bit, 1 stop bit.

| Delimiter | Code | Telegram type |
| --- | --- | --- |
| SD1 | `0x10` | Fixed length, no data field |
| SD2 | `0x68` | Variable length data field |
| SD3 | `0xA2` | Fixed length, 8-byte data field |
| SD4 | `0xDC` | Token telegram |
| SC | `0xE5` | Short acknowledgment |

The token telegram has the shape:

```text
| SD4 | DA | SA |
|0xDC |dst |src |
```

`DA` is the address of the next master receiving the token, and `SA` is the address of the sender. No frame check or end delimiter is used, so the format is only three characters (33 bits).

The token transmission time is:

$$t_{token} = 3 \cdot 11 \cdot t_{bit} = 33 \cdot t_{bit}, \qquad t_{bit} = \frac{1}{f_{baud}}$$

At 1.5 Mbit/s, $t_{token} = 22\ \mu\text{s}$. At 12 Mbit/s, $t_{token} \approx 2.75\ \mu\text{s}$.

#### Layer 2 Services Used by the Mechanism

| Service | Acknowledged? | Response data? | Use in the mechanism |
| --- | --- | --- | --- |
| SDA | Yes (short ack SC) | No | Acyclic writes |
| SDN | No | No | Broadcast/multicast, Global_Control |
| SRD | Yes | Yes | Cyclic data exchange, polling of slaves |
| CSRD | Yes | Yes | Cyclic polling (FMS) |

#### Function Code and Frame Count Bit

The function code (FC) byte contains a **Frame Count Bit (FCB)** and **Frame Count Valid (FCV)**. The initiator toggles FCB on each new request to a given station. This lets the responder distinguish a **repeated** request (same FCB, after a lost response) from a **new** request, and so avoid processing data twice.

---

### Token Passing Mechanism

#### Logical Token Ring

Each master keeps a **List of Active Stations (LAS)** built by monitoring the bus. It identifies:

- **TS**: its own address
- **PS**: the previous active station, from which it receives the token
- **NS**: the next active station, to which it passes the token

The token passes from the lowest master address to the highest, then back to the lowest, forming a ring.

```mermaid
flowchart LR
    M2["Master 2"] -->|"token"| M5["Master 5"]
    M5 -->|"token"| M9["Master 9"]
    M9 -->|"token (wrap-around)"| M2
    M2 -.->|"SRD polling"| S10["Slave 10"]
    M2 -.->|"SRD polling"| S11["Slave 11"]
    M5 -.->|"SRD polling"| S20["Slave 20"]
    M9 -.->|"SRD polling"| S30["Slave 30"]
```

#### Token Rotation Timing

The **target token rotation time** $T_{TR}$ is a configured parameter: the time within which one full token rotation should complete. Each master measures the **real rotation time** $T_{RR}$ (the time since it last received the token) and computes its token holding time:

$$T_{TH} = T_{TR} - T_{RR}$$

| Condition | Behavior at the master |
| --- | --- |
| $T_{TH} > 0$ | The master may process **high-priority** messages first, then **low-priority** messages until $T_{TH}$ expires |
| $T_{TH} \le 0$ (token late) | The master may send **only one high-priority message** and then must pass the token |

Cyclic polling (e.g. DP `Data_Exchange`) uses high-priority messages, so cyclic exchange continues even when the token is late. Low-priority messages (diagnostics, acyclic services, engineering access) are the ones deferred under load.

A simplified estimate of the actual rotation time in a multi-master system is:

$$T_{RR} \approx \sum_{m=1}^{M} \left( T_{cyc,m} + t_{token} + T_{SDR} + T_{ID} \right)$$

where $M$ is the number of masters, $T_{cyc,m}$ is the time master $m$ spends on its cyclic and acyclic traffic, and the other terms cover token transmission and idle/response delays.

#### Token Handling Sequence

1. Master TS receives the token (a valid SD4 telegram addressed to TS).
2. It computes $T_{TH}$ and processes its message queues (see priorities above).
3. It performs **GAP maintenance** if scheduled (checks one address in its GAP list).
4. It passes the token to NS using an SD4 telegram.
5. It listens to the bus to confirm that NS is active (see token pass verification below).

#### Token Pass Verification

After sending the token, the master monitors the bus for the **slot time** $T_{SL}$:

- If it detects activity from NS (any valid telegram start), the pass is confirmed.
- If nothing appears, it repeats the token once.
- If the second attempt also fails, it declares NS as absent, removes it from the LAS, and tries the next station after NS. If no station accepts the token, the master keeps trying until it finds one or finally assumes it is alone and starts polling its own slaves.

---

### Master-Slave Polling Mechanism

While holding the token, a master addresses its slaves in turn. The typical DP cyclic exchange uses the **SRD** service:

```text
Master -> Slave:  SD2 | LE | LEr | SD2 | DA=slave | SA=master | FC=SRD | output data | FCS | ED
Slave  -> Master: SD2 | LE | LEr | SD2 | DA=master | SA=slave | FC=response | input data | FCS | ED
                  (or short ack SC / SD1 if no data to return)
```

The exchange is a strict **request-response pair**. The master sends the request, waits for the response for at most $T_{SL}$, and retries on failure (`max_retry_limit`).

#### Response Timing Parameters

| Parameter | Meaning |
| --- | --- |
| $T_{SYN}$ | Synchronization time: bus must be idle (33 bit times) before a new request |
| $T_{SDR}$ (min/max) | Station delay of responder: time between the end of a request and the start of the response |
| $T_{SL}$ | Slot time: maximum wait for a response before retry |
| $T_{ID1}$, $T_{ID2}$ | Idle times after an acknowledgment/response and after an unacknowledged telegram |
| $T_{QUI}$ | Quiet time: transmitter-to-receiver switching time |
| $T_{SET}$ | Setup time before reacting to an event |

Parameters are expressed in bit times ($t_{bit}$) in the bus parameter set. The slot time must exceed the worst case of the request duration, the cable and repeater delays, the maximum slave response delay, and the response duration:

$$T_{SL} \ge T_{SDR,max} + T_{req} + T_{resp} + T_{delays} + \text{margin}$$

The exact formula depends on the standard and tool. The configuration software should be used to compute the bus parameters.

**Example (illustrative).** A single-master system has 20 slaves, each with 4 bytes of outputs and 4 bytes of inputs at 1.5 Mbit/s.

- Each SD2 request has $9 + 4 = 13$ characters, and each response also has 13 characters.
- Per slave: $(13 + 13) \cdot 11 = 286$ bits of telegram traffic.
- Adding $T_{SYN} = 33$ bits and an assumed $T_{SDR} = 11$ bits gives about 330 bits per slave, so a cycle of $20 \times 330 = 6600$ bits.
- At 1.5 Mbit/s, that is $6600 \times 0.667\ \mu\text{s} \approx 4.4\ \text{ms}$, plus a small overhead for token and GAP maintenance.

Real-world numbers differ with device response delays and master hardware.

```python
# Illustrative estimate of a single-master PROFIBUS DP cycle.
# Values are approximate; real timing depends on the master and slaves.

def cycle_time_ms(baud, slaves, tsyn=33, tsdr=11, overhead_bits=110):
    """slaves: list of (out_bytes, in_bytes). SD2 frame = 9 overhead chars + data."""
    total_bits = overhead_bits
    for out_b, in_b in slaves:
        total_bits += (9 + out_b) * 11 + (9 + in_b) * 11
        total_bits += tsyn + tsdr
    return total_bits * (1 / baud) * 1000

if __name__ == "__main__":
    slaves = [(4, 4)] * 20
    print(f"{cycle_time_ms(1_500_000, slaves):.2f} ms")
```

#### Retries and Slave Failure Handling

- If no valid response arrives within $T_{SL}$, the master repeats the request up to `max_retry_limit` times (commonly 1 to 3, configured).
- If all retries fail, the master marks the slave as failed, reports a diagnostic to the application, and typically continues polling other slaves. It may re-poll the failed slave at reduced frequency, depending on the implementation and the "auto-clear" setting.
- Depending on the master configuration, a failed slave may cause all slaves to be put in a safe state (auto-clear mode), and the master then leaves cyclic operation.
- Each slave supervises the master with a **watchdog**. If no valid request arrives before it expires, the slave leaves data exchange and applies safe outputs.

---

### Ring Maintenance: Dynamic Station Handling

#### GAP List and GAP Update

The GAP for a master TS is the range of addresses from TS+1 up to NS−1 (wrapping through HSA as needed). Addresses in the GAP are not part of the ring. To detect stations that joined, each master periodically checks one address in its GAP:

1. The master sends an **FDL_Status_Request** telegram (SD1) to that address.
2. If a response indicates a **ready-for-ring** master, the master takes it as its new NS and passes the token to it. The new master then integrates into the ring.
3. If a response indicates a passive station, or if there is no response, the address stays in the GAP (and is marked accordingly).

The check happens once every **G** token rotations, where G is the **GAP update factor** (typically 1 to 100).

$$\text{GAP check frequency} = \frac{1}{G \cdot T_{RR}}$$

A large G lowers the load, but a new master then needs longer to join the ring. A small G speeds up joining, but adds more overhead per rotation.

#### Station States in the Ring

| State | Description |
| --- | --- |
| **Offline** | Not communicating |
| **Listen_Token** | Monitors traffic to build the LAS and learn the ring |
| **Claim_Token** | Attempts to generate a token (initialization or token loss) |
| **Active_Idle** | Waiting for the token |
| **Use_Token** | Holding the token, processing messages |
| **Await_Status_Response / Pass_Token** | Checking GAP addresses or verifying token pass |

```mermaid
stateDiagram-v2
    [*] --> Offline
    Offline --> ListenToken: Power on
    ListenToken --> ActiveIdle: LAS complete (two identical token rotations seen)
    ListenToken --> ClaimToken: Bus silent for timeout
    ClaimToken --> UseToken: Token generated
    ActiveIdle --> UseToken: Token received
    UseToken --> PassToken: Messages done or T_TH expired
    PassToken --> ActiveIdle: Token pass confirmed
    UseToken --> UseToken: GAP status request
    ActiveIdle --> ListenToken: Address conflict or fault
```

#### Joining the Ring

A new master starts in `Listen_Token`, observes token telegrams for two full rotations to build its LAS, and then waits until a predecessor's GAP check addresses it. After it answers as "ready for ring", it receives the token and joins. This process is why hot-plugging a class 2 master can be slightly delayed.

#### Leaving the Ring

A master leaves when it goes offline or fails. Its predecessor fails to pass the token (no activity after the retry), removes it from the LAS, and then passes the token to the next station. The ring thereby closes automatically. Other masters update their LAS after observing the new token sequence.

---

### Token Loss and Recovery

#### Token Timeout

Each master runs a **time-out timer** $T_{TO}$ monitoring bus activity:

$$T_{TO} = 6 \cdot T_{SL} + 2 \cdot n \cdot T_{SL}$$

where $n$ is the master's own station address. Because $n$ differs per master, each master has a unique timeout, and the **lowest-address master** detects silence first. This gives an ordered, collision-free recovery.

#### Recovery Procedure

1. The token is lost (for example, because the master holding it failed).
2. All masters detect bus silence, and the one with the shortest $T_{TO}$ (lowest address) expires first.
3. That master enters `Claim_Token`, generates a new token, and passes it to its NS. It first tries to re-establish the ring based on its LAS.
4. If the LAS is stale, ring reconstruction follows through GAP maintenance and token pass verification.

#### Duplicate Token and Duplicate Address

A master that receives a token while holding one, or sees a token telegram from an unexpected source, may conclude that a duplicate token or address exists. It then goes to `Listen_Token` and rebuilds its ring information. Duplicate addresses can lead to unpredictable behavior and are mainly a commissioning error. Diagnostic tools can locate them.

---

### Single-Master vs. Multi-Master Operation

| Aspect | Single master | Multi-master |
| --- | --- | --- |
| Token | Master holds the token permanently (never passes it to another station) | Token circulates among masters |
| Cycle time | Deterministic. It depends only on slaves, telegram sizes, and baud rate. | Depends on the number of masters and the load of each. Bounded by $T_{TR}$. |
| Configuration | Simplest, with the smallest bus parameter set | Requires consistent $T_{TR}$, HSA, G, and slot time on all masters |
| Typical use | Machine with one PLC and remote I/O | Plant with several controllers, a supervisory master, or an engineering station |
| Slave ownership | One owner | Each slave belongs to one class 1 master. Others can only read. |

#### Bus Parameter Consistency

Every master in the ring must operate with the same bus parameter set, including baud rate, $T_{SL}$, $\min T_{SDR}$, $\max T_{SDR}$, $T_{SET}$, $T_{QUI}$, $T_{TR}$, GAP update factor G, and HSA. Inconsistent parameters may cause token loss, false slave failure, or ring instability. Engineering tools generally distribute one common set. Behavior may vary by vendor.

---

### Determinism and Performance Considerations

| Factor | Effect on the mechanism |
| --- | --- |
| **Baud rate** | Lower rates increase every telegram time, so cycles and rotation times grow linearly |
| **Number of slaves** | The cycle time grows roughly linearly with the number of slaves and their data sizes |
| **Number of masters** | Adds token overhead, the other masters' traffic, and GAP maintenance |
| **$T_{TR}$ setting** | Too small: the token is nearly always late, so low-priority traffic is starved. Too large: long delays for other masters, and higher jitter. |
| **GAP update factor G** | Trades ring-join latency against overhead |
| **HSA** | A lower HSA shortens the address range that the GAP maintenance has to scan |
| **Repeaters and OLMs** | Add delays that must be included in $T_{SL}$ and other parameters |
| **Slave $T_{SDR}$** | Slow responders lengthen every exchange |

**Example: Effect of HSA.** A plant uses masters at addresses 1 to 3 and slaves at addresses 10 to 60. Setting HSA = 3 restricts GAP scanning to a very small range, so the ring maintenance overhead stays small. With HSA = 126, the GAP of the highest master spans a large address range, which takes many rotations to scan fully, and the scan wastes bus time on unused addresses.

**Note on isochronous mode:** DP-V2 adds an isochronous mode, in which the master sends a global-control clock telegram at fixed intervals, and the bus cycle is divided into a cyclic and an acyclic phase, with the token allotted within the acyclic phase. This changes timing behavior relative to plain token rotation.

---

### Diagnostics and Troubleshooting

| Symptom | Possible cause | Check |
| --- | --- | --- |
| Frequent token loss or "ring rebuild" events | Physical faults (termination, EMC), inconsistent bus parameters, duplicate addresses | Compare bus parameter sets on all masters, run a bus tester, check for duplicate addresses |
| New master takes very long to join | Large GAP update factor G, large HSA gap, high token rotation time | Reduce G or HSA within project limits |
| Slaves flagged as failed occasionally | $T_{SL}$ too small for the network, slow slaves, cable or repeater delays not accounted for | Recompute the bus parameters with the actual topology, then check the retry counters |
| Class 2 tool cannot see slaves | Missing token participation, HSA below the tool's address, low-priority traffic starved due to $T_{TH} \le 0$ | Check the tool address versus HSA, and check the $T_{TR}$ setting |
| Long, irregular cycle times | $T_{TR}$ too large, or many acyclic services | Inspect the master's cycle statistics and reduce non-cyclic load |
| Two stations reacting to the same address | Duplicate address | Scan the bus with a class 2 master or an analyzer |

**Tools:** Protocol analyzers that decode SD4 tokens and SRD telegrams, master diagnostic buffers (LAS view, token rotation counters, retry counters), and handheld testers for physical layer checks.

**Key Points**

- Token problems are often symptoms of physical-layer or parameter problems, so check termination, shielding, and the bus parameter set first.
- Only the token holder transmits. Collisions on a healthy bus are therefore not expected, so any collision-like corruption points at wiring, EMC, or duplicate addresses.
- The behavior of retries, auto-clear, and ring recovery varies across vendors. Consult the master manual.

---

### Conclusion

The PROFIBUS medium access mechanism unites token passing among masters with master-slave polling of slaves. The token guarantees that only one master transmits at a time and bounds the rotation via the target rotation time $T_{TR}$. Polling with SRD provides deterministic cyclic exchange. Dynamic maintenance through the LAS, the GAP list, token pass verification, and timeout-based token recovery lets the logical ring adapt to stations joining, leaving, or failing without a central arbiter. Correct, consistent bus parameters and a clean physical layer are the prerequisites for stable behavior.

**Related Topics**

- Fieldbus Data Link (FDL) Telegram Formats and Service Access Points
- PROFIBUS Bus Parameters and Timing Calculation ($T_{SL}$, $T_{SDR}$, $T_{TR}$, G, HSA)
- PROFIBUS DP Slave Start-Up and Data Exchange State Machine
- Multi-Master Design and Slave Ownership
- DP-V2 Isochronous Mode and Slave-to-Slave Communication
- PROFIBUS Diagnostics with Protocol Analyzers
- Comparison of Token Passing with Ethernet CSMA/CD and Time-Sliced Access