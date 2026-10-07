## Safety Message Structure (Sequence Number, Timeout, CRC, Authenticity)


### Purpose and Context

A **safety message** (also called a **safety PDU**, protocol data unit) is the unit of data exchanged between two safety nodes. Examples are an emergency-stop input module and a safety controller, or a safety controller and a drive's safe-torque-off input.

Most industrial safety protocols use the **black channel principle** (defined in IEC 61784-3 and used by IEC 61508-based designs). The transmission path, which includes cables, switches, gateways, and the standard fieldbus stack, is treated as untrusted. Only the **Safety Communication Layer (SCL)** in the end devices is safety-certified. The SCL wraps the safe process data in extra protective fields so the receiver can detect every relevant communication error. These errors are corruption, repetition, deletion, insertion, resequencing, delay, and masquerade. On detection, the receiver drives the application to a **safe state**.

Four protective mechanisms make up most of the message structure:

| Mechanism | Question it answers | Main errors covered |
| --- | --- | --- |
| **Sequence number** | Is this the next message in order, and is it new? | Repetition, deletion, insertion, resequencing |
| **Timeout (watchdog and time stamp)** | Did it arrive on time? Is it fresh? | Delay, deletion, node or link failure |
| **CRC (data integrity)** | Is the content unchanged, and does it match the expected context? | Corruption, and context mismatches when the CRC is seeded |
| **Authenticity (connection identity)** | Did it come from the expected source, for the expected destination? | Masquerade, insertion, misrouting |

### Generic Safety PDU Anatomy

The layout differs per protocol, but most safety PDUs combine the following field types. Some fields are transmitted explicitly. Others are **virtual**: both sides know them, they enter the CRC calculation, and they never appear on the wire.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 320" width="820" height="320" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="820" height="320" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Generic Safety PDU and CRC Context (svg_diagram)</text>

<text x="20" y="52" font-weight="bold" fill="`#111111`">Transmitted safety PDU (carried as opaque payload of a standard fieldbus frame)</text>

<rect x="20" y="62" width="250" height="52" fill="`#c8e6c9`" stroke="`#2e7d32`" />

<text x="145" y="84" text-anchor="middle" fill="`#111111`">Safe Data</text>

<text x="145" y="102" text-anchor="middle" fill="`#111111`">(process data, n bytes)</text>

<rect x="270" y="62" width="110" height="52" fill="`#bbdefb`" stroke="`#1565c0`" />

<text x="325" y="84" text-anchor="middle" fill="`#111111`">Status / Control</text>

<text x="325" y="102" text-anchor="middle" fill="`#111111`">(toggle, flags)</text>

<rect x="380" y="62" width="100" height="52" fill="`#ffe0b2`" stroke="`#ef6c00`" />

<text x="430" y="84" text-anchor="middle" fill="`#111111`">Sequence No.</text>

<text x="430" y="102" text-anchor="middle" fill="`#111111`">(if explicit)</text>

<rect x="480" y="62" width="100" height="52" fill="`#ffe0b2`" stroke="`#ef6c00`" />

<text x="530" y="84" text-anchor="middle" fill="`#111111`">Time Stamp</text>

<text x="530" y="102" text-anchor="middle" fill="`#111111`">(if used)</text>

<rect x="580" y="62" width="120" height="52" fill="`#e1bee7`" stroke="`#6a1b9a`" />

<text x="640" y="84" text-anchor="middle" fill="`#111111`">Safety CRC</text>

<text x="640" y="102" text-anchor="middle" fill="`#111111`">(16 to 32 bits)</text>

<rect x="700" y="62" width="100" height="52" fill="`#ffe0b2`" stroke="`#ef6c00`" />

<text x="750" y="84" text-anchor="middle" fill="`#111111`">Connection ID</text>

<text x="750" y="102" text-anchor="middle" fill="`#111111`">(if explicit)</text>

<text x="20" y="150" font-weight="bold" fill="`#111111`">Virtual context (known to both ends, included in the CRC, never transmitted)</text>

<rect x="20" y="160" width="190" height="44" fill="`#fafafa`" stroke="`#555555`" stroke-dasharray="6,4" />

<text x="115" y="180" text-anchor="middle" fill="`#111111`">Source + Destination</text>

<text x="115" y="196" text-anchor="middle" fill="`#111111`">address / Connection ID</text>

<rect x="220" y="160" width="170" height="44" fill="`#fafafa`" stroke="`#555555`" stroke-dasharray="6,4" />

<text x="305" y="180" text-anchor="middle" fill="`#111111`">Expected sequence</text>

<text x="305" y="196" text-anchor="middle" fill="`#111111`">number (virtual)</text>

<rect x="400" y="160" width="190" height="44" fill="`#fafafa`" stroke="`#555555`" stroke-dasharray="6,4" />

<text x="495" y="180" text-anchor="middle" fill="`#111111`">Parameter signature</text>

<text x="495" y="196" text-anchor="middle" fill="`#111111`">(watchdog, length, config ID)</text>

<line x1="115" y1="204" x2="115" y2="240" stroke="#111111" stroke-width="1.5" />
<line x1="305" y1="204" x2="305" y2="240" stroke="#111111" stroke-width="1.5" />
<line x1="495" y1="204" x2="495" y2="240" stroke="#111111" stroke-width="1.5" />
<line x1="145" y1="114" x2="145" y2="130" stroke="#111111" stroke-width="1.5" />
<line x1="145" y1="130" x2="10" y2="130" stroke="#111111" stroke-width="1.5" />
<line x1="10" y1="130" x2="10" y2="262" stroke="#111111" stroke-width="1.5" />
<line x1="10" y1="262" x2="60" y2="262" stroke="#111111" stroke-width="1.5" />
<rect x="60" y="240" width="520" height="44" rx="4" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="320" y="260" text-anchor="middle" font-weight="bold" fill="#111111">Seeded CRC engine</text>
<text x="320" y="276" text-anchor="middle" fill="#111111">CRC over: virtual context + safe data + status</text>
<polyline points="580,262 640,262 640,116" fill="none" stroke="#111111" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="650" y="200" fill="#111111">result placed</text>
<text x="650" y="216" fill="#111111">in CRC field</text>
<text x="20" y="308" fill="#111111">Field presence, widths, and explicit/virtual choices vary by protocol and version.</text>
</svg>

**Typical field roles**

| Field | Explicit or virtual | Role |
| --- | --- | --- |
| Safe data | Explicit | The process data protected by the message (inputs, outputs, commands) |
| Status/control | Explicit | Device state, fault indication, toggle or handshake bits, reintegration requests |
| Sequence number | Explicit or virtual | Orders messages and detects repetition and loss |
| Time stamp | Explicit (some profiles) | Lets the receiver judge message age |
| Connection ID / addresses | Explicit or virtual | Binds the message to one source and destination pair |
| Parameter signature | Usually virtual | Binds the CRC to the verified configuration |
| Safety CRC | Explicit | Integrity check over data and context |

**Key Points**

- Putting identity, sequence, and parameter data into the CRC without transmitting it is a bandwidth-efficient design pattern. The receiver rebuilds the context from its own expectation. A mismatch in any element produces a CRC failure.
- A CRC failure does not reveal the cause, such as noise, loss, or wrong address. The safety reaction is the same in every case, so this is acceptable. Diagnostic counters outside the safety layer help with troubleshooting.
- All field widths and layouts are protocol- and version-dependent. Always confirm against the profile specification and the device safety manual.

### Sequence Number

#### Role

The sequence number gives each safety message a position in a stream. The receiver keeps an expected value, accepts a message only if it matches, and advances the expectation after each valid message.

| Error | How the sequence number exposes it |
| --- | --- |
| Repetition | The old value is lower than the expected value |
| Deletion | The received value is higher than expected, so a gap exists |
| Insertion | A foreign or extra message carries a value that does not fit the expected progression |
| Resequencing | The values arrive out of order |

#### Counter Width and Wrap-Around

A counter of $n$ bits wraps after $2^{n}$ messages. A stale message could be accepted if it is still buffered somewhere in the network when the counter returns to its value. The design condition is that the **wrap period must exceed the maximum lifetime of any message in the black channel**:

$$T_{wrap} = 2^{n}\cdot T_{cycle} > T_{age,max}$$

where $T_{cycle}$ is the message cycle time and $T_{age,max}$ is the longest time a frame could remain in the network, including queues, retransmissions, and faulty buffers.

**Example**

An 8-bit counter with $T_{cycle} = 10\ \text{ms}$ gives:

$$T_{wrap} = 256 \times 10\ \text{ms} = 2.56\ \text{s}$$

If the worst-case buffered-frame age is bounded well below $2.56\ \text{s}$, wrap-around aliasing is not a concern. A 2-bit counter at the same rate wraps in 40 ms, which is why narrow explicit counters are usually combined with other protections (such as the CRC and a short watchdog). Treat these numbers as illustrative.

#### Checking Policies

- **Strict increment:** the next value must be exactly the previous value plus one. This is the most common safety policy because it detects any gap immediately.
- **Windowed acceptance:** a bounded jump is tolerated (for example for slow or tolerated-loss channels). This weakens deletion detection and must be justified in the safety analysis.
- **Reserved values:** some counters reserve a value (such as zero) for connection start or reset. The receiver must not accept a reserved value as a normal cyclic message.

#### Explicit vs Virtual Counters

- **Explicit:** the counter is transmitted in a field and covered by the CRC. This is simple and helps diagnostics.
- **Virtual:** the counter is not transmitted. It is included only in the CRC calculation, and the receiver supplies its own expected value. This saves payload and gives the same detection power, but a single lost message de-synchronizes the CRC until the connection is re-established or an explicit resynchronization step runs.
- Some protocols transmit only a small toggle bit and keep a larger counter virtual. The balance varies by version, so [Unverified] generalizations should be checked per profile (for example, early PROFIsafe versions used a small counter in the status/control byte, while later versions moved to a larger virtual counter inside the CRC).

### Timeout

#### Types of Timing Supervision

| Supervision | Where it runs | What it detects |
| --- | --- | --- |
| **Receive watchdog** | Receiver | No valid message within the permitted interval (deletion, delay, link or node failure) |
| **Time-stamp age check** | Receiver | A message that arrived but is older than the permitted age |
| **Acknowledgment / response timeout** | Sender | No valid response from the partner within the permitted interval |
| **Connection-establishment timeout** | Both | Parameterization or startup handshake that does not complete |

**Receive watchdog.** The receiver starts a timer on each valid message. If the timer expires before the next valid message, the connection is declared failed and the safe state is entered.

#### Sizing the Watchdog

A common sizing rule is:

$$T_{WD} \ge (n_{tol}+1)\cdot T_{cycle} + T_{jitter,max} + T_{transit,max}$$

where:

- $n_{tol}$ is the number of consecutive lost or late messages the application tolerates (often 0 or 1).
- $T_{cycle}$ is the safety message cycle time.
- $T_{jitter,max}$ is the worst-case variation in arrival time.
- $T_{transit,max}$ is the worst-case network transit time.

**Example**

With $T_{cycle} = 10\ \text{ms}$, $n_{tol} = 1$, $T_{jitter,max} = 4\ \text{ms}$, and $T_{transit,max} = 6\ \text{ms}$:

$$T_{WD} \ge (1+1)\cdot 10 + 4 + 6 = 30\ \text{ms}$$

The time from a communication fault to the safe reaction is bounded by:

$$T_{fault} \le T_{WD} + T_{logic} + T_{out}$$

With $T_{logic} = 8\ \text{ms}$ and $T_{out} = 10\ \text{ms}$, $T_{fault} \le 48\ \text{ms}$. This value must be no larger than the process safety time derived from the hazard analysis. The watchdog therefore trades two risks:

- **Too long:** the reaction is too slow for the hazard.
- **Too short:** normal jitter causes nuisance trips and hurts availability.

#### Time Stamps and Time Coordination

A watchdog cannot tell if a message that did arrive is old. Some profiles add a **time stamp** so the receiver can check message age:

$$\Delta t = t_{rx} - t_{ts} \le T_{age,max}$$

Two approaches exist:

- **Synchronized clocks:** both nodes share a time base. This needs clock distribution and its own failure handling.
- **Time coordination (handshake):** the consumer periodically sends a reference or correction message, and the producer's time stamp is interpreted relative to it, so no global clock is required. CIP Safety uses a scheme of this type. Details vary by profile and version.

```mermaid
sequenceDiagram
    participant P as Producer
    participant C as Consumer
    P->>C: Connection setup with identity and parameter signature
    C-->>P: Parameter check result
    loop Every safety cycle
        P->>C: Safety PDU with sequence n and seeded CRC
        Note over C: Verify CRC and sequence, restart watchdog
        C-->>P: Response or time-coordination message
        Note over P: Verify response, restart response timer
    end
    Note over C: No valid PDU within watchdog time
    C->>C: Latch fail-safe state and report diagnostic
```

### CRC (Data Integrity)

#### Definition

A CRC treats the message $M$ as a polynomial over $GF(2)$. For a generator polynomial $G(x)$ of degree $r$:

$$C(x) = \left(M(x)\cdot x^{r}\right) \bmod G(x)$$

The transmitted codeword is $T(x) = M(x)\cdot x^{r} + C(x)$, which is divisible by $G(x)$. An error pattern $E(x)$ goes undetected only if $G(x)$ divides $E(x)$.

#### Detection Properties

- All **burst errors** up to $r$ bits long are detected (for a generator with a nonzero constant term).
- All error patterns with fewer than $d$ bit flips are detected, where $d$ is the **Hamming distance** of the code for that message length.
- The Hamming distance **shrinks as the message gets longer** for a fixed polynomial. Safety designers choose a polynomial that keeps a high Hamming distance at the specific message length.
- For error patterns beyond the guaranteed range, a good CRC leaves an undetected-error probability of roughly $2^{-r}$.

For a binary symmetric channel with bit error probability $p$, codeword length $N$, minimum Hamming distance $d$, and $A_d$ minimum-weight codewords, the residual error probability per message is approximately:

$$R(p) \approx A_d \, p^{d}\,(1-p)^{N-d}$$

Profile assessments evaluate $R(p)$ up to a stated worst-case $p$ (a commonly cited design value is $10^{-2}$, but the certificate states the exact assumption).

#### Residual Error Budget

The safety layer's contribution to the dangerous failure rate is:

$$\Lambda_{SC} = m\cdot \nu \cdot R(p)$$

where $m$ is the number of safety connections, $\nu$ is the message rate per connection in messages per hour, and $R(p)$ is the residual error probability per message. A frequently used allocation gives the communication layer 1% of the PFH (Probability of dangerous Failure per Hour) limit of the target SIL (Safety Integrity Level). For SIL 3, whose PFH limit is below $10^{-7}$, that is $\Lambda_{SC} \le 10^{-9}\ \text{h}^{-1}$.

**Example**

For $m = 10$ connections, $\nu = 3.6\times 10^{5}$ messages per hour (100 messages per second), and an illustrative $R(p) = 10^{-16}$:

$$\Lambda_{SC} = 10 \times 3.6\times 10^{5} \times 10^{-16} = 3.6\times 10^{-10}\ \text{h}^{-1}$$

This fits the SIL 3 allocation. Doubling the connection count or message rate halves the margin, so large networks or fast cycles may require a stronger CRC.

#### CRC Width and Message Length

Safety profiles often choose the CRC width based on the payload length. A short payload may use a 16-bit or 24-bit CRC, and a longer payload a 32-bit one. Published polynomial surveys show Hamming distance decreasing with length. For example, [Unverified] the commonly cited IEEE 802.3 32-bit polynomial is reported to keep a Hamming distance of 6 only for messages up to a few hundred bits, and 4 up to tens of thousands of bits. Use the actual figures from the profile specification or an independent polynomial analysis.

#### Seeding, Initial Value, and Final XOR

A bare CRC with zero initial value has a weakness: an all-zero message produces an all-zero CRC. A stuck-at-zero fault in a buffer or transceiver would then produce a perfectly valid-looking frame. Countermeasures:

- Use a **non-zero initial value** and often a **final XOR** so that all-zero and all-one frames are not valid codewords.
- **Seed the CRC with virtual context** (connection identity, expected sequence number, parameter signature). Because the CRC is linear, a different seed always changes the CRC of an equal-length message, so a context mismatch is always detected.

#### Different From the Lower-Layer Checksum

The standard network layer already carries its own check (for example the 32-bit Ethernet frame check sequence). Safety CRCs should use a **different polynomial, width, or seeding** so that a fault in a common component, such as a switch that regenerates the frame check sequence after corrupting data, cannot produce a frame that passes both checks. The black channel assumption requires the safety layer not to depend on the lower layers' integrity.

#### Limits of a CRC

- A CRC is built against random faults. It is **not a cryptographic protection**, and a party who knows the polynomial and seed can forge a valid CRC.
- Detection of errors beyond the guaranteed Hamming distance is probabilistic.
- A fault inside the CRC computation hardware itself needs separate coverage, usually through redundant channels or software diversity in the device.

### Authenticity

#### Meaning in Functional Safety

In functional safety, **authenticity** means the receiver can verify that the message came from the **expected safety source** and is intended for the **expected safety destination**. It protects against **masquerade** (a standard message or the wrong device appearing as the safety source), insertion, and misrouting.

This is **not cryptographic authentication**. There is no secret key and no message authentication code. It is protection against accidental misidentification, such as duplicate addresses, a swapped device, or a misconfigured gateway.

#### Mechanisms

| Mechanism | How it works |
| --- | --- |
| **Unique connection identity** | A source and destination address pair, or a connection ID, unique within the safety domain |
| **Identity in the CRC** | The identity enters the CRC (explicitly or virtually), so a wrong identity breaks the check |
| **Parameter signature** | A CRC or ID over the configured parameters is exchanged at connection setup, so mismatched configuration is rejected |
| **Feedback message** | The partner echoes or acknowledges, confirming the connection is bidirectionally correct |
| **Integrity scheme differing from the standard layer** | A standard-layer frame cannot accidentally satisfy the safety check |

#### Identity Elements in Common Profiles

The following is a high-level summary. Field widths and exact semantics vary by version, so consult the protocol specification.

| Protocol | Identity and configuration elements |
| --- | --- |
| **PROFIsafe** | Source and destination F-addresses, a watchdog time parameter, and a parameter CRC, all bound into the CRC |
| **CIP Safety** | A Safety Network Number combined with a node address to form a unique network ID (UNID) for originator and target, plus a Safety Configuration ID (SCID) |
| **FSoE (Safety over EtherCAT)** | A connection ID and slave address, with a watchdog timeout parameter |
| **openSAFETY** | A safety node address and a safety domain number |

#### Commissioning Matters

Authenticity is only as strong as its **uniqueness and commissioning process**. Typical systematic faults include:

- Two devices with the same safety address, or a device left at its factory-default address.
- A replacement device that silently inherits another device's identity.
- A configuration that differs between the two ends (for example watchdog or data length).

Mitigations are address-uniqueness checks in the engineering tool, parameter signatures verified at connection setup, and a commissioning step where the engineer confirms the address and configuration signature on the device before validation.

### How the Four Mechanisms Combine

**Coverage matrix** (● primary, ○ supporting; the exact mapping depends on the profile):

| Error | Sequence number | Timeout | CRC | Authenticity |
| --- | --- | --- | --- | --- |
| Corruption |  |  | ● |  |
| Repetition | ● | ○ (time stamp) | ○ (if seeded) |  |
| Deletion | ● | ● | ○ (if seeded) |  |
| Insertion | ● |  | ○ | ● |
| Resequencing | ● | ○ (time stamp) | ○ (if seeded) |  |
| Delay |  | ● |  |  |
| Masquerade |  |  | ○ (if seeded) | ● |

**Receive-side validation order.** The receiver checks every message in a fixed order, and any failure leads to the safe state:

```mermaid
flowchart TD
    A["Safety PDU arrives from black channel"] --> B{"Length and format valid?"}
    B -- No --> X["Latch safe state"]
    B -- Yes --> C{"CRC matches expected identity, sequence and parameters?"}
    C -- No --> X
    C -- Yes --> D{"Explicit sequence number matches expectation?"}
    D -- No --> X
    D -- Yes --> E{"Within watchdog window and time stamp age limit?"}
    E -- No --> X
    E -- Yes --> F["Accept safe data"]
    F --> G["Advance expected sequence and restart watchdog"]
    X --> H["Apply fail-safe values and report diagnostic"]
```

**Safe state behavior.** After any failure, the layer should latch the fault and not resume silently, because an intermittent fault could otherwise let unsafe data through during recovery. Typical reactions are fail-safe output values (usually de-energized or zero), fail-safe substitute values for inputs, a diagnostic code, and a restart that requires full connection re-establishment, often with operator acknowledgment.

### Protocol Comparison

This summary is high level. Field names, widths, and counter schemes change between versions, so verify against the current specification.

| Protocol | Sequence handling | Timing supervision | Integrity | Authenticity |
| --- | --- | --- | --- | --- |
| **PROFIsafe** | Consecutive number (small explicit counter in early versions, larger virtual counter in later ones) | F-watchdog time and acknowledgment monitoring | Safety CRC chosen by payload length | F-source and F-destination addresses |
| **CIP Safety** | Time stamp and time coordination with ping counting rather than a classic counter | Time-based expectation and consumer correction | Multiple safety CRCs by data format | UNID plus configuration ID |
| **FSoE** | Sequence number used in the CRC | Watchdog timeout | 16-bit CRC per safe data block | Connection ID and slave address |
| **openSAFETY** | Handled together with time distribution | Timeout monitoring | CRC over frame content | Node address and safety domain number |

### Worked Example: Safety PDU with Seeded CRC

This is a **teaching model** of the pattern described above. It is not a certified implementation. A real safety layer uses a profile-specified polynomial, counter scheme, and startup handshake. The example uses a CRC-32C generator in MSB-first form, a non-zero initial value, a final XOR, and virtual context (connection ID and sequence number) that is never transmitted.

```python
POLY = 0x1EDC6F41
MASK = 0xFFFFFFFF

def crc32(data: bytes, init: int = 0xFFFFFFFF, xorout: int = 0xFFFFFFFF) -> int:
    reg = init
    for byte in data:
        reg ^= byte << 24
        for _ in range(8):
            if reg & 0x80000000:
                reg = ((reg << 1) ^ POLY) & MASK
            else:
                reg = (reg << 1) & MASK
    return reg ^ xorout

def hidden(conn_id: int, seq: int) -> bytes:
    # Virtual context: included in the CRC, never transmitted
    return conn_id.to_bytes(2, "big") + seq.to_bytes(3, "big")

def build_pdu(conn_id: int, seq: int, payload: bytes) -> bytes:
    crc = crc32(hidden(conn_id, seq) + payload)
    return payload + crc.to_bytes(4, "big")

def verify(conn_id: int, expected_seq: int, pdu: bytes) -> bool:
    payload, rx_crc = pdu[:-4], int.from_bytes(pdu[-4:], "big")
    return crc32(hidden(conn_id, expected_seq) + payload) == rx_crc

def flip(pdu: bytes, start: int, length: int) -> bytes:
    # Flip a contiguous burst of `length` bits starting at bit `start` (MSB-first)
    nbits = len(pdu) * 8
    mask = ((1 << length) - 1) << (nbits - start - length)
    return (int.from_bytes(pdu, "big") ^ mask).to_bytes(len(pdu), "big")

CONN = 0x1001
pdu = build_pdu(CONN, 1, b"\xA5\x5A\x01\x02\x03\x04\x05\x06")
nbits = len(pdu) * 8   # 96 bits

print("valid frame accepted        :", verify(CONN, 1, pdu))

single = sum(not verify(CONN, 1, flip(pdu, i, 1)) for i in range(nbits))
print(f"single-bit flips detected   : {single}/{nbits}")

detected = total = 0
for length in range(1, 33):
    for start in range(nbits - length + 1):
        total += 1
        detected += not verify(CONN, 1, flip(pdu, start, length))
print(f"burst errors (1-32 bits)    : {detected}/{total}")

print("masquerade (wrong conn ID)  :",
      "rejected" if not verify(0x2002, 1, pdu) else "ACCEPTED")
print("replay (stale sequence)     :",
      "rejected" if not verify(CONN, 2, pdu) else "ACCEPTED")

# Weak scheme: zero init, no final XOR, no context -> all-zero frame is a valid codeword
weak_ok = crc32(bytes(8), init=0, xorout=0) == int.from_bytes(bytes(4), "big")
print("all-zero frame, zero-init CRC:", "accepted (weak)" if weak_ok else "rejected")
print("all-zero frame, seeded CRC   :",
      "accepted" if verify(CONN, 1, bytes(12)) else "rejected")
```

**Output**

```text
valid frame accepted        : True
single-bit flips detected   : 96/96
burst errors (1-32 bits)    : 2576/2576
masquerade (wrong conn ID)  : rejected
replay (stale sequence)     : rejected
all-zero frame, zero-init CRC: accepted (weak)
all-zero frame, seeded CRC   : rejected
```

The first two checks and the burst check follow from CRC theory: a degree-32 generator detects every burst of up to 32 bits. The masquerade and replay results hold because the virtual context differs, and the all-zero rejection holds with overwhelming probability (a coincidental match has probability on the order of $2^{-32}$). The timeout mechanism is not shown here because it depends on elapsed time between messages.

### Design Guidelines

- Choose the sequence counter width so that $2^{n}\cdot T_{cycle}$ exceeds the worst-case message age in the network.
- Size the watchdog from cycle time, tolerated losses, jitter, and transit time. Then verify the resulting fault reaction time against the process safety time.
- Use a safety CRC that differs from the lower-layer checksum, with a non-zero seed or initial value.
- Cover identity, sequence, and parameters inside the CRC so a single check detects context mismatches.
- Budget the residual error rate $\Lambda_{SC}$ against the SIL allocation for the actual connection count and message rate.
- Treat the address and configuration process as part of the safety function, and verify uniqueness and signatures before release.
- Latch failures and require a controlled re-establishment instead of silent automatic recovery.
- Add security measures (such as zone segmentation under IEC 62443) separately, because safety fields do not stop deliberate forgery.

### Common Pitfalls

- Reusing the Ethernet frame check polynomial as the safety CRC, which risks correlated undetected errors.
- Using a counter too narrow for the maximum message age, which allows stale messages to alias.
- Setting the watchdog by guesswork, which is either unsafe or trips unnecessarily.
- Letting gateways rebuild safety payloads outside the safety layer.
- Using zero-initialized CRCs, so a stuck-at-zero frame passes.
- Leaving duplicate or factory-default safety addresses on the network.
- Assuming authenticity in the safety sense provides protection against a malicious sender.
- Automatically resuming after a latched error without acknowledgment or re-parameterization.

**Conclusion**

A safety message protects process data with four cooperating mechanisms. The sequence number detects repetition, loss, insertion, and reordering. Timeouts, through watchdogs and optional time stamps, catch delay and missing messages. A seeded safety CRC detects corruption and, when it covers hidden context, also detects wrong identity, wrong sequence, and wrong configuration. Authenticity ties each message to a unique source and destination through addresses, connection IDs, and parameter signatures. Together with a latched safe-state reaction and a residual-error budget, these fields let the end devices detect every credible fault of an untrusted network path.

**Related Topics**

- Black channel principle and safety communication layer architecture
- IEC 61784-3 functional safety communication profiles
- CRC polynomial selection and Hamming distance analysis
- Residual error rate and PFH budgeting for safety networks
- Safety function response time and process safety time calculation
- Time coordination and time stamp schemes in safety protocols
- PROFIsafe, CIP Safety, FSoE, and openSAFETY frame formats
- Safety parameterization, address assignment, and commissioning
- Safety and security integration with IEC 62443
- Fault injection testing for safety communication