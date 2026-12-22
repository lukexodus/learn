## Wireless Emergency Stop and Safety Signals


### Overview

A wireless emergency stop (e-stop) lets an operator, a supervisory system or another machine command a robot, AGV, AMR or automation cell into a safe state over a radio link instead of a hardwired loop. Wireless safety signals extend this idea to enabling devices, zone-stop commands, safety heartbeats and safety status exchange.

The engineering difficulty is that radio is an unreliable, shared and attackable medium, while a safety function must have a bounded, quantified probability of failing dangerously. The accepted solution is not "make the radio perfect". It is to **assume the radio is untrusted** (the *black channel* principle), wrap it in a safety protocol that detects every credible communication error, and define a safe reaction, normally a stop, for every detected error, including total loss of the link.

Four concerns interact in every design:

- **Functional safety:** the probability of dangerous failure, the diagnostic coverage and the response time must meet the target Performance Level (PL, ISO 13849-1) or Safety Integrity Level (SIL, IEC 62061 / IEC 61508).
- **Communication integrity:** corruption, loss, delay, repetition, insertion, re-sequencing and masquerade of messages must be detected.
- **Radio availability:** interference, fading and roaming gaps cause spurious stops, so the architecture must make nuisance trips rare without weakening safety.
- **Security:** an attacker must not be able to forge a "run" permission or silently suppress a "stop".

**Key Points**

- A wireless e-stop is **fail-safe by absence**. The machine runs only while valid, fresh, authenticated "run permission" frames keep arriving. Silence is a stop.
- A "stop" frame speeds up the reaction, but safety must never depend on delivering it. The watchdog on missing run frames covers lost stop frames.
- A stop is **latched**. Restoring the link must never restart the machine. A deliberate local reset is required.
- Radio spectrum used by safety radios is almost always licence-exempt and offers no interference protection, so the design must tolerate loss of the link rather than rely on a clean band.
- A non-safety "pause" from fleet software is not an emergency stop. The two must never be conflated in the risk assessment.
- Wired e-stops on the machine normally remain in addition to wireless ones. The wireless device adds convenience and reach and does not replace fixed devices unless the risk assessment justifies it.
- Standards, editions and numerical limits change. Treat values in this document as design starting points and verify them against current editions and national rules.

---

### Core Safety Concepts

#### Emergency Stop and Related Terms

| Term | Meaning |
| --- | --- |
| Emergency stop function (ISO 13850) | A complementary protective measure that lets a person stop a hazard that has become, or is about to become, dangerous. It is not a substitute for safeguarding. |
| Protective stop | A stop initiated automatically by a safeguard (light curtain, laser scanner, interlocked door) |
| Safe state | A machine condition in which the hazard is not present (for example torque removed and brakes applied) |
| Black channel | A communication path that is not trusted. Integrity is ensured end to end by safety layers at both ends (IEC 61784-3). |
| Watchdog / time-out | A timer that triggers the safe state if valid messages stop arriving |
| Survival time | The time an application can continue without receiving an anticipated message (3GPP TS 22.104 terminology). In a safety protocol it corresponds to the watchdog interval. |
| Residual error rate | The rate at which an erroneous message passes all checks undetected |
| Cableless control system (IEC 62745) | A control system using a wireless link between an operator control station and a machine control station |
| Emergency switching off | A different function (IEC 60204-1) aimed at electric shock and fire hazards, not covered by an ordinary e-stop |

#### Stop Categories (IEC 60204-1)

| Category | Behavior | Typical Drive Function (IEC 61800-5-2) | Allowed for E-Stop |
| --- | --- | --- | --- |
| 0 | Immediate removal of power to the actuators (uncontrolled stop) | Safe Torque Off (STO) | Yes |
| 1 | Controlled stop with power available to achieve the stop, then power removed | Safe Stop 1 (SS1), then STO | Yes |
| 2 | Controlled stop with power kept at standstill | Safe Stop 2 (SS2) | No |

Mobile robots often prefer category 1 because an abrupt category 0 stop can tip loads or cause secondary hazards. A brake-application (Safe Brake Control, SBC) path is commonly part of the output stage.

#### Performance Level and SIL Targets

| Level | PFH (dangerous failures per hour) | Notes |
| --- | --- | --- |
| PL a | ≥ 10⁻⁵ to < 10⁻⁴ |  |
| PL b | ≥ 3×10⁻⁶ to < 10⁻⁵ |  |
| PL c | ≥ 10⁻⁶ to < 3×10⁻⁶ |  |
| PL d | ≥ 10⁻⁷ to < 10⁻⁶ | Common target for e-stop; approximately SIL 2 |
| PL e | ≥ 10⁻⁸ to < 10⁻⁷ | Approximately SIL 3 |

| SIL (high demand / continuous) | PFH |
| --- | --- |
| SIL 1 | ≥ 10⁻⁶ to < 10⁻⁵ |
| SIL 2 | ≥ 10⁻⁷ to < 10⁻⁶ |
| SIL 3 | ≥ 10⁻⁸ to < 10⁻⁷ |

ISO 13849-1 derives the achievable PL from the architecture category, the mean time to dangerous failure of each channel ($MTTF_d$), diagnostic coverage (DC) and common cause failure (CCF) measures:

| Category | Principle |
| --- | --- |
| B / 1 | Basic or well-tried components, no fault detection (not adequate for most e-stops with wireless links) |
| 2 | Single channel with periodic testing |
| 3 | Dual channel. A single fault does not cause loss of the safety function, and some faults are detected. |
| 4 | Dual channel. Single faults are detected at or before the next demand, and accumulated faults do not cause loss of the function. |

| $MTTF_d$ band | Years | DC band | Coverage |
| --- | --- | --- | --- |
| Low | 3 to < 10 | None | < 60% |
| Medium | 10 to < 30 | Low | 60% to < 90% |
| High | 30 to 100 | Medium / High | 90% to < 99% / ≥ 99% |

CCF requires a score of at least 65 points in the ISO 13849-1 evaluation. A wireless e-stop is commonly implemented as PL d / Category 3, and some commercial products claim PL e / Category 4. Such claims are vendor and product specific and must be taken from the certificate.

---

### Standards and Regulatory Framework

| Standard / Instrument | Scope | Relevance |
| --- | --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles | Defines the process that yields the required PL/SIL |
| ISO 13850 | Emergency stop function, design principles | Latching, availability at all times, reset must not restart, stop category 0 or 1 |
| IEC 60204-1 | Electrical equipment of machines | Stop categories, e-stop wiring and function |
| NFPA 79 | US electrical standard for industrial machinery | US counterpart to IEC 60204-1 [verify applicability] |
| IEC 60947-5-5 | Electrical e-stop devices with mechanical latching | Hardware of the pushbutton |
| IEC 60947-5-8 | Three-position enabling switches | Wireless enabling devices |
| ISO 13849-1 / -2 | Safety-related parts of control systems (design, validation) | PL, categories, DC, validation tests |
| IEC 62061 | Functional safety of safety-related control systems of machinery | SIL-based design |
| IEC 61508 | Generic functional safety | Basis for components and safety software |
| IEC 61784-3 | Functional safety fieldbus profiles | Black channel, error model, residual error rate |
| IEC 62745 | Cableless control systems of machinery | The principal product standard for wireless e-stop and enabling functions on machinery |
| IEC 61800-5-2 | Safety functions of power drive systems | STO, SS1, SS2, SBC |
| IEC 61326-3-1 / IEC 61000-6-7 | EMC immunity for functional safety | Higher immunity levels than ordinary EMC |
| ISO 10218-1 / -2 | Industrial robots and robot systems | Wireless teach pendants, enabling devices (2025 revisions exist, verify the edition) |
| ISO 3691-4 | Driverless industrial trucks | E-stop and remote stop requirements for AGVs/AMRs |
| ANSI/RIA R15.08 | Industrial mobile robots (US) | Safety of mobile robots |
| UL 3100 | Automated mobility platforms (US) | [verify current scope] |
| IEC 62280 (formerly EN 50159) | Safety-related communication in transmission systems | Threat model for open and unauthorized-access networks |
| IEC 62443, IEC TR 63074 | Industrial security and its interplay with functional safety | Security of safety communications |
| Directive 2006/42/EC and Regulation (EU) 2023/1230 | EU machinery law | The Regulation replaces the Directive and is scheduled to apply from 20 January 2027 [verify transition details] |
| Radio Equipment Directive 2014/53/EU, FCC Part 15 and national rules | Radio spectrum compliance | Spectrum rules are separate from, and in addition to, safety compliance |

IEC 62745 is typically the first document to consult for wireless e-stop. Among other things it addresses unique association between operator station and machine, indication of link state, behavior on loss of communication and the performance of the stop function. Exact clauses and required levels depend on the edition, so confirm them against the current text.

---

### Fail-Safe Design Principles

1. **De-energize to trip.** A stop is the natural state. Run permission is an active, continuously renewed signal.
2. **Heartbeat plus explicit stop.** The transmitter sends periodic run frames. On actuation it sends stop frames immediately and stops sending run frames. The receiver reacts to either event.
3. **Latch the stop.** After any stop, the receiver stays latched until a deliberate local reset. A restored link, a re-pressed button or a new "run" frame alone must not restart motion.
4. **Never let the radio remove a stop.** Wireless commands may only withdraw permission to run. The reset path must be local, or justified separately in the risk assessment.
5. **Unique association.** Each transmitter-receiver pair has a unique identity and key, so a nearby system cannot respond to, or be stopped by, the wrong device unintentionally.
6. **Two independent channels.** Dual contacts, dual microcontrollers and dual outputs with cross-monitoring avoid single-fault loss of the function.
7. **Bounded time.** Both the actuation response time and the loss-of-link detection time are specified, measured and used in stopping-distance calculations.
8. **Visible link state.** Operators and nearby personnel must be able to see whether the wireless e-stop is currently connected and healthy.
9. **Independence from non-safety traffic.** Safety frames must not depend on the robot's general-purpose network, middleware or operating system for their integrity.
10. **Security does not replace safety, and safety does not replace security.** Authentication blocks forgery. The watchdog handles jamming.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="100%" role="img" aria-label="Wireless E-Stop Safety Chain (svg_diagram)">
<title>Wireless E-Stop Safety Chain (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Wireless E-Stop Safety Chain (svg_diagram)</text>
<rect x="20" y="50" width="200" height="200" rx="8" fill="#4a90d9" fill-opacity="0.12" stroke="#4a90d9" stroke-width="1.5" />
<text x="120" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Transmitter</text>
<rect x="35" y="85" width="170" height="40" rx="4" fill="none" stroke="currentColor" />
<text x="120" y="102" text-anchor="middle" font-size="11" fill="currentColor">Dual-contact E-stop</text>
<text x="120" y="116" text-anchor="middle" font-size="11" fill="currentColor">(two NC channels)</text>
<rect x="35" y="138" width="80" height="40" rx="4" fill="none" stroke="currentColor" />
<text x="75" y="162" text-anchor="middle" font-size="11" fill="currentColor">MCU A</text>
<rect x="125" y="138" width="80" height="40" rx="4" fill="none" stroke="currentColor" />
<text x="165" y="162" text-anchor="middle" font-size="11" fill="currentColor">MCU B</text>
<rect x="35" y="192" width="170" height="44" rx="4" fill="none" stroke="currentColor" />
<text x="120" y="210" text-anchor="middle" font-size="11" fill="currentColor">Safety layer:</text>
<text x="120" y="225" text-anchor="middle" font-size="11" fill="currentColor">ID + counter + MAC</text>
<rect x="270" y="50" width="210" height="200" rx="8" fill="#888888" fill-opacity="0.12" stroke="#888888" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="375" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Black channel (untrusted)</text>
<text x="375" y="110" text-anchor="middle" font-size="11" fill="currentColor">Radio link: FHSS / Wi-Fi / 5G</text>
<text x="375" y="142" text-anchor="middle" font-size="11" fill="currentColor">Errors: corruption, loss,</text>
<text x="375" y="157" text-anchor="middle" font-size="11" fill="currentColor">delay, replay, jamming</text>
<text x="375" y="195" text-anchor="middle" font-size="11" fill="currentColor">No safety credit is taken</text>
<text x="375" y="210" text-anchor="middle" font-size="11" fill="currentColor">for this segment</text>
<rect x="530" y="50" width="160" height="200" rx="8" fill="#5cb85c" fill-opacity="0.12" stroke="#5cb85c" stroke-width="1.5" />
<text x="610" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Receiver</text>
<rect x="540" y="85" width="140" height="40" rx="4" fill="none" stroke="currentColor" />
<text x="610" y="102" text-anchor="middle" font-size="11" fill="currentColor">Check ID, MAC,</text>
<text x="610" y="116" text-anchor="middle" font-size="11" fill="currentColor">counter, age</text>
<rect x="540" y="138" width="140" height="40" rx="4" fill="none" stroke="currentColor" />
<text x="610" y="162" text-anchor="middle" font-size="11" fill="currentColor">Watchdog timer</text>
<rect x="540" y="192" width="140" height="44" rx="4" fill="none" stroke="currentColor" />
<text x="610" y="210" text-anchor="middle" font-size="11" fill="currentColor">Dual-channel</text>
<text x="610" y="225" text-anchor="middle" font-size="11" fill="currentColor">compare and latch</text>
<rect x="730" y="50" width="150" height="200" rx="8" fill="#d9534f" fill-opacity="0.12" stroke="#d9534f" stroke-width="1.5" />
<text x="805" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Safe outputs</text>
<rect x="740" y="85" width="130" height="40" rx="4" fill="none" stroke="currentColor" />
<text x="805" y="102" text-anchor="middle" font-size="11" fill="currentColor">OSSD or dual</text>
<text x="805" y="116" text-anchor="middle" font-size="11" fill="currentColor">relay outputs</text>
<rect x="740" y="138" width="130" height="40" rx="4" fill="none" stroke="currentColor" />
<text x="805" y="162" text-anchor="middle" font-size="11" fill="currentColor">EDM feedback</text>
<rect x="740" y="192" width="130" height="44" rx="4" fill="none" stroke="currentColor" />
<text x="805" y="210" text-anchor="middle" font-size="11" fill="currentColor">STO, brakes,</text>
<text x="805" y="225" text-anchor="middle" font-size="11" fill="currentColor">contactors</text>
<line x1="220" y1="150" x2="270" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="480" y1="150" x2="530" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="690" y1="150" x2="730" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="20" y="280" width="860" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="1" />
<text x="40" y="304" font-size="12" fill="currentColor">Fail-safe rule: no valid RUN frame within the watchdog time leads to the safe state (de-energize to trip).</text>
<text x="40" y="327" font-size="12" fill="currentColor">Latched stop: link recovery never restarts the machine. Reset is local and deliberate.</text>
<text x="40" y="350" font-size="12" fill="currentColor">Fixed wired e-stop buttons on the machine stay independent of this chain.</text>
</svg>

#### Architecture Patterns

| Pattern | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| A. Point-to-point wireless e-stop | Certified transmitter and receiver pair with dual relay or OSSD outputs wired into the machine's safety circuit | Simple, certifiable as a unit, independent of plant network | Limited scalability, each machine needs a receiver |
| B. Safety protocol over general wireless | PROFIsafe, CIP Safety, Safety over EtherCAT (FSoE) or similar safety layers carried over managed Wi-Fi or private 5G as the black channel | Reuses existing infrastructure, integrates with F-PLCs | Inherits network availability, roaming and latency behavior |
| C. Zone or fleet broadcast stop | A dedicated safety radio network (or safety-rated broadcast over wireless) issues zone-wise or global stop to many robots | Scales to fleets, fast group reaction | Needs careful design for cascading effects and for lost frames at individual robots |
| D. On-robot distributed safety | Each robot has a local safety controller with wired chassis e-stop loop. Wireless receivers feed that loop. | Robot remains safe when disconnected | Requires per-robot certification effort |
| E. Hybrid wired plus wireless | Wireless e-stop in addition to fixed wired buttons and docking-station wired connections | Defense in depth, practical fallback | Additional installation effort |
| F. Diverse redundant radios | Two radios in different bands or technologies carry the same safety data | Higher availability under interference | Complexity, requires cross-checking and defined behavior when one path is lost |

```mermaid
sequenceDiagram
    participant OP as Operator
    participant TX as Transmitter (dual channel)
    participant RF as Black channel
    participant RX as Receiver (safety layer)
    participant SC as Safety controller / STO
    loop every Tc while button released
        TX->>RF: RUN frame (ID, counter, MAC)
        RF->>RX: frame (may be lost, delayed or corrupted)
        RX->>RX: verify MAC, ID, counter, age and restart watchdog
        RX->>SC: enable (dual channel)
    end
    OP->>TX: press E-stop
    TX->>RF: STOP frame (immediate, repeated)
    RF->>RX: STOP frame
    RX->>SC: remove enable
    SC->>SC: execute SS1 or STO and latch
    Note over TX,RX: If every STOP frame is lost, RUN frames cease and the watchdog trips
    Note over RX,SC: Link recovery does not restart the machine. Local reset is required.
```

---

### Safety Communication Layer (Black Channel)

#### Error Model and Defenses

The safety layer must detect every communication error considered credible by IEC 61784-3 and IEC 62280. The exact mapping varies by protocol, but the typical set is:

| Threat | Typical Radio-Link Cause | Typical Defense |
| --- | --- | --- |
| Corruption | Interference, fading, faulty radio firmware | Safety CRC or cryptographic MAC covering the whole safety frame |
| Unintended repetition | Retransmission, buffering, replay | Sequence counter, time-stamp |
| Deletion (loss) | Fading, collisions, jamming | Sequence counter, watchdog |
| Insertion | Frames from another pair or a faulty node | Source and destination identifiers, sequence counter, connection authentication |
| Re-sequencing | Multipath routing, mesh forwarding | Sequence counter, time-stamp |
| Unacceptable delay | Congestion, roaming, retries, buffering in queues | Time-out, time-stamp, feedback message |
| Masquerade | Spoofed transmitter, cloned device | Unique ID, key-based MAC, challenge or session establishment |
| Addressing errors | Misrouted frames | Source and destination identifiers inside the MAC-protected data |
| Memory or stuck-at faults in endpoints | Hardware faults | Inverted data copy, redundant channels, cross-comparison |

For radio links, IEC 62280 treats open networks with possible unauthorized access as the most demanding category. Wireless safety communication should be analyzed against that category unless the access path is physically restricted.

#### Frame Structure

A compact safety frame, shown here for illustration, can look like this:

| Field | Size | Purpose |
| --- | --- | --- |
| Protocol version | 1 B | Compatibility and rejection of unknown formats |
| Source ID | 2 B | Identifies the transmitter |
| Destination ID | 2 B | Identifies the intended receiver |
| Counter | 4 B | Detects loss, repetition, re-sequencing |
| State | 1 B | RUN or STOP using bit-complementary patterns |
| MAC / safety code | 8 B | Detects corruption and forgery |

Using bit-complementary codes (for example `0x5A` for RUN and `0xA5` for STOP) makes a single-bit or small-burst error unable to turn one valid state into the other. Any value other than RUN is treated as STOP.

#### Residual Error Rate Budget

The residual error rate is the product of the message rate $\nu$ (messages per hour), the probability that a message is corrupted, and the probability that a corrupted message passes the check. Under the conservative assumption that every message is corrupted and corruption looks random, the check passes with probability about $2^{-n}$ for $n$ effective check bits:

$$\Lambda_{res} \approx \nu \cdot 2^{-n}$$

IEC 61784-3 practice allots the communication layer about 1% of the PFH budget of the target SIL. For SIL 3, this is $10^{-9}\,\text{h}^{-1}$, so:

$$n \ge \log_2\left(\frac{\nu}{10^{-9}}\right)$$

**Example** (100 messages per second, so $\nu = 3.6\times10^{5}\,\text{h}^{-1}$):

| Check bits $n$ | $\Lambda_{res}$ (h⁻¹) | Meets 10⁻⁹ h⁻¹ |
| --- | --- | --- |
| 16 | about 5.5 | No |
| 32 | about 8.4×10⁻⁵ | No |
| 48 | about 1.3×10⁻⁹ | No (marginal) |
| 49 | about 6.4×10⁻¹⁰ | Yes |
| 64 | about 2×10⁻¹⁴ | Yes |

This is a worst-case bound. Real analyses may credit measured error probabilities and properties of the code, but those credits must be justified. A truncated 64-bit MAC gives large margin and also provides authentication. Safety CRC polynomials must be chosen for the message length and residual error behavior, and a generic 32-bit Ethernet CRC is not necessarily adequate. Credit must not be taken for CRCs of the unsafe layers beneath the safety layer.

---

### Receiver Behavior and Reference Implementation

#### Receiver State Machine

```mermaid
stateDiagram-v2
    [*] --> SAFE_LATCHED: power-up
    SAFE_LATCHED --> ARMED: valid fresh RUN frames
    ARMED --> RUN: local deliberate reset
    ARMED --> SAFE_LATCHED: link lost or STOP frame
    RUN --> SAFE_LATCHED: STOP frame
    RUN --> SAFE_LATCHED: watchdog expiry
    RUN --> SAFE_LATCHED: integrity or address fault
    SAFE_LATCHED --> LOCKOUT: output feedback fault
    RUN --> LOCKOUT: output feedback fault
    LOCKOUT --> SAFE_LATCHED: service reset after repair
```

#### Educational Implementation

The code below illustrates the protocol logic (authentication, replay protection, watchdog and latching). It is **not** certifiable safety software. Real implementations run on safety-rated hardware and software developed under IEC 61508 (or equivalent) processes, with redundant execution, and are validated per ISO 13849-2.

```python
import hmac, hashlib, struct
from dataclasses import dataclass

KEY = bytes.fromhex("00112233445566778899aabbccddeeff")  # demo only; provision per-pair keys securely
HDR = struct.Struct(">BHHIB")     # version, src, dst, counter, state (10 bytes)
MAC_LEN = 8
RUN, STOP = 0x5A, 0xA5            # bit-complementary patterns (Hamming distance 8)

def build_frame(src, dst, counter, state, key=KEY):
    body = HDR.pack(1, src, dst, counter, state)
    return body + hmac.new(key, body, hashlib.sha256).digest()[:MAC_LEN]

@dataclass
class SafetyReceiver:
    own_id: int
    peer_id: int
    key: bytes
    wd_ms: int
    last_counter: int = -1
    last_rx_ms: int = 0
    last_state: int = 0
    latched: bool = True              # power-up in the safe state

    def on_frame(self, raw, now_ms):
        if len(raw) != HDR.size + MAC_LEN:
            return "REJECT:length"
        body, tag = raw[:HDR.size], raw[HDR.size:]
        good = hmac.new(self.key, body, hashlib.sha256).digest()[:MAC_LEN]
        if not hmac.compare_digest(tag, good):
            return "REJECT:mac"
        ver, src, dst, ctr, state = HDR.unpack(body)
        if ver != 1 or src != self.peer_id or dst != self.own_id:
            return "REJECT:address"
        if ctr <= self.last_counter:  # real designs handle wrap-around and re-synchronization
            return "REJECT:replay"
        self.last_counter, self.last_rx_ms, self.last_state = ctr, now_ms, state
        if state != RUN:              # any value other than RUN is treated as STOP
            self.latched = True
            return "STOP:commanded"
        return "ACCEPT:run"

    def tick(self, now_ms):
        if now_ms - self.last_rx_ms > self.wd_ms:
            self.latched = True
            return "STOP:watchdog"
        return None

    def local_reset(self, now_ms):    # must be tied to a physical, deliberate action
        fresh = now_ms - self.last_rx_ms <= self.wd_ms
        if fresh and self.last_state == RUN:
            self.latched = False
        return not self.latched

    def output_enabled(self, now_ms):
        return (not self.latched) and (now_ms - self.last_rx_ms <= self.wd_ms)

rx = SafetyReceiver(own_id=0x0010, peer_id=0x0001, key=KEY, wd_ms=40)

def show(t, res):
    print(f"t={t:3d} ms | {res} | output={rx.output_enabled(t)}")

f1 = build_frame(0x0001, 0x0010, 1, RUN);  show(0,  rx.on_frame(f1, 0))
show(5, f"reset -> {rx.local_reset(5)}")
f2 = build_frame(0x0001, 0x0010, 2, RUN);  show(10, rx.on_frame(f2, 10))
show(15, rx.on_frame(f2, 15))                                    # replayed frame
bad = bytearray(build_frame(0x0001, 0x0010, 3, RUN)); bad[9] ^= 0x01
show(20, rx.on_frame(bytes(bad), 20))                            # corrupted state byte
show(25, rx.on_frame(build_frame(0x0001, 0x0011, 3, RUN), 25))   # wrong destination
show(30, rx.on_frame(build_frame(0x0001, 0x0010, 3, STOP), 30))  # operator pressed E-stop
show(35, rx.on_frame(build_frame(0x0001, 0x0010, 4, RUN), 35))   # link recovered, still latched
show(36, f"reset -> {rx.local_reset(36)}")
show(70, rx.tick(70))
show(76, rx.tick(76))                                            # RUN frames stopped arriving
```

**Output** (derived by tracing the code for this deterministic input)



```
t=  0 ms | ACCEPT:run | output=False
t=  5 ms | reset -> True | output=True
t= 10 ms | ACCEPT:run | output=True
t= 15 ms | REJECT:replay | output=True
t= 20 ms | REJECT:mac | output=True
t= 25 ms | REJECT:address | output=True
t= 30 ms | STOP:commanded | output=False
t= 35 ms | ACCEPT:run | output=False
t= 36 ms | reset -> True | output=True
t= 70 ms | None | output=True
t= 76 ms | STOP:watchdog | output=False
```

Points demonstrated: output is disabled at power-up even though a valid run frame arrives, replayed and tampered frames are rejected without effect, a restored link at 35 ms does not release the latched stop, and silence beyond the watchdog yields a stop at 76 ms.

---

### Timing: Response Time, Watchdog and Stopping Distance

#### Timing Equations

For an operator pressing the button:

$$T_{resp} = T_{in} + T_{enc} + T_{air}^{wc} + T_{dec} + T_{logic} + T_{out}$$

where $T_{in}$ is input debounce and discrepancy filtering, $T_{enc}$ is encoding plus waiting for a transmit slot, $T_{air}^{wc}$ is worst-case air time including permitted retries, $T_{dec}$ is receive decoding and MAC check, $T_{logic}$ is the safety logic scan, and $T_{out}$ is output switching plus brake or drive reaction.

For loss of link, with cycle time $T_c$ and a watchdog that allows $m$ consecutive missed cycles:

$$T_{wd} = m \cdot T_c, \qquad T_{loss} = T_{wd} + T_{logic} + T_{out}$$

Stopping distance with initial speed $v$ and braking deceleration $a$:

$$s = v \cdot T_{resp} + \frac{v^{2}}{2a}$$

```python
def stop_distance(v_mps, t_resp_s, decel_mps2):
    return v_mps * t_resp_s + v_mps ** 2 / (2 * decel_mps2)

actuation_ms = {"input debounce + discrepancy": 10, "encode + TX slot": 5,
                "air time (worst case, 1 retry)": 15, "RX decode + MAC check": 3,
                "safety logic scan": 8, "STO + brake application": 50}
loss_ms = {"watchdog timeout (4 x 10 ms)": 40, "safety logic scan": 8,
           "STO + brake application": 50}

for name, d in (("E-stop actuation", actuation_ms), ("Link loss", loss_ms)):
    t = sum(d.values())
    print(f"{name:<17}T_resp={t:3d} ms  stop distance={stop_distance(2.0, t/1000, 2.0):.3f} m")
```

**Output** (for $v = 2.0$ m/s and $a = 2.0$ m/s²; the budget values are illustrative and must be measured on the real product)



```
E-stop actuation T_resp= 91 ms  stop distance=1.182 m
Link loss        T_resp= 98 ms  stop distance=1.196 m
```

Braking dominates the distance ($v^2/2a = 1.0$ m), while the electronic response adds about 0.18 to 0.20 m. This is why brake performance, load and floor friction belong in the safety case. They are usually larger contributors than the radio.

#### Watchdog Tuning: Availability Versus Reaction Time

A short watchdog improves reaction time but raises the rate of spurious stops. If frame losses were independent with probability $p$ per cycle, the rate of watchdog expiries is approximately:

$$\lambda_{trip} \approx \frac{1}{T_c}(1-p)\,p^{m}$$

**Example** ($T_c = 10$ ms, so 360,000 cycles per hour):

| Missed cycles $m$ | $T_{wd}$ | Trips per hour, $p = 0.01$ | Trips per hour, $p = 0.05$ |
| --- | --- | --- | --- |
| 3 | 30 ms | about 0.36 (one per 2.8 h) | about 42.8 |
| 4 | 40 ms | about 3.6×10⁻³ (one per 281 h) | about 2.14 |
| 5 | 50 ms | about 3.6×10⁻⁵ (one per 28,000 h) | about 0.107 |

Real radio losses are bursty (fades, interferer bursts, roaming gaps), so real trip rates are higher than this independence model [Inference]. Design for the burst-length distribution measured on site, not only for the average loss rate. The best levers are **diversity** (frequency hopping, multiple antennas, redundant radios) and a **short cycle with in-cycle retransmission** so that more independent chances fit inside the watchdog.

---

### Radio Link Design for Safety Signals

#### Interference and Coexistence Refresher

Radio interference lowers the signal-to-interference-plus-noise ratio (SINR) at the receiver, which raises packet loss. Coexistence mechanisms include frequency-hopping spread spectrum (FHSS, which spreads transmissions over many channels), listen-before-talk adaptivity (sensing before transmitting), dynamic frequency selection (DFS, which vacates 5 GHz channels when radar is detected) and regulatory duty-cycle limits (a cap on the fraction of time a transmitter may be on air). Licence-exempt bands give no protection, so the safety design assumes that any link can be lost for a period and reacts safely.

#### Technology Options

| Technology | Typical Cycle / Latency Class | Determinism | Interference Exposure | Notes |
| --- | --- | --- | --- | --- |
| Dedicated 2.4 GHz FHSS safety radio | Roughly 10 to 50 ms cycles [Inference] | Slot-based, high | Moderate, mitigated by hopping | Common for wireless e-stops and enabling devices |
| Dedicated sub-GHz safety radio (868 / 915 MHz) | Often 50 to 500 ms, limited by duty cycle in some regions [Inference] | Moderate | Lower congestion, regulatory duty limits | Good penetration, slower reaction |
| Wi-Fi with safety protocol (PROFIsafe, CIP Safety) | 10 to 100+ ms [Inference] | Statistical | High in shared bands | Needs engineered RF, fast roaming, dedicated SSID or band |
| Private 5G with safety protocol | 10 ms class cycles feasible [Inference] | Scheduled | Low to moderate | Survival-time and redundancy features, still emerging in safety deployments |
| Bluetooth LE / 802.15.4 | Variable | Low to moderate | Moderate | Usually for commissioning, status or non-safety signals |
| UWB | Ranging exchanges | Time-of-flight based | Low | Supplementary proximity and distance bounding, not typically the sole safety channel |
| Infrared / optical | Short | High within line of sight | Immune to RF | Niche, line-of-sight only |
| Wired backup loop | Microseconds to ms | Highest | EMC only | Fixed e-stops, docking-station connections |

Safety use of Wi-Fi and 5G relies on the same black-channel safety layers described above. The network's job is to make the safety layer's watchdog rarely expire.

- **Wi-Fi roaming:** if the handover gap exceeds the watchdog interval, the robot stops. Use fast roaming (IEEE 802.11r with 802.11k/v), a small channel set, tested minimum-RSSI thresholds, or robot radios that can connect make-before-break. Vendor-specific rapid roaming mechanisms exist, and their availability varies.
- **5G:** 3GPP defines delay-critical guaranteed-bit-rate QoS identifiers for discrete automation (see TS 23.501 for the current table), and service availability and survival time concepts in TS 22.104. Release 16 URLLC work added redundant transmission paths. Test each deployment, because results depend on radio configuration, core network and device.

#### Link Budget Example

Maximum tolerable path loss:

$$PL_{max} = P_{tx} + G_{tx} + G_{rx} - S_{rx}$$

Using a log-distance model with exponent $n$, a reference loss $PL(d_0)$ and a fade margin $M_f$:

$$d = d_0 \cdot 10^{\frac{PL_{max} - M_f - PL(d_0)}{10n}}$$

**Example** (2.44 GHz): transmit power 10 dBm, antenna gains 2 dBi each, receiver sensitivity −95 dBm, giving $PL_{max} = 109$ dB. In free space this allows about 2.8 km. With a 25 dB fade margin, $PL(1\,\text{m}) = 40.2$ dB and an industrial exponent $n = 3$, the usable range is:

$$d = 10^{\frac{109-25-40.2}{30}} \approx 29\ \text{m}$$

The practical range is orders of magnitude below the free-space figure. Safety radios need generous fade margin because a margin deficit appears as repeated watchdog stops at the edge of the working area.

#### Regulatory Duty-Cycle Constraint on Heartbeat Rate

Regulators may limit the fraction of time a device can transmit. The minimum cycle time follows from frame airtime $t_{air}$ and duty-cycle limit $DC_{max}$:

$$T_{c,min} = \frac{t_{air}}{DC_{max}}$$

**Example:** a 30-byte frame at 100 kbit/s occupies $30\times 8/100{,}000 = 2.4$ ms.

| Sub-band duty limit | Minimum $T_c$ | Consequence |
| --- | --- | --- |
| 10% (for example some EU 868 MHz sub-bands) | 24 ms | Acceptable for many AMRs with $m = 4$, giving $T_{wd}$ about 96 ms |
| 1% | 240 ms | With $m = 3$ the watchdog exceeds 700 ms, too slow for fast mobile robots |

Verify sub-band limits against the current ETSI and national text, because they change. Listen-before-talk adds non-deterministic delay, which must be included in worst-case timing.

#### Spectrum Planning for Safety Radios

- Place the safety radio in a band separate from the plant's general Wi-Fi or reserve channels for it. Where safety and Wi-Fi share 2.4 GHz, plan channels and hopping sequences deliberately.
- Define the maximum number of co-located transmitter-receiver pairs per area according to the vendor's tested hopping and addressing limits.
- Use antenna diversity, mount antennas high and clear of metal masts and motor cables, and keep them away from USB 3.x ports and switching converters.
- Retransmit across different channels within one cycle (frequency diversity) instead of repeating on the same channel.
- Region-lock the regulatory configuration in firmware and keep one certified variant per region.
- Radio compliance is required in addition to safety compliance. In the EU this means the Radio Equipment Directive with applicable ETSI standards (EN 300 328 for 2.4 GHz, EN 300 220 for sub-GHz, EN 301 489 for EMC). In the US it means FCC Part 15 (FHSS rules in 47 CFR 15.247, for example). Other countries have their own approvals.
- Spectrum rules say nothing about safety priority. Never assume that a licence-exempt band will be quiet.

---

### Safety Signals Beyond the Emergency Stop

| Signal | Purpose | Wireless Considerations |
| --- | --- | --- |
| Enabling device (three-position) | Permits motion only while held at the middle position. Release and panic grip both stop. | Same fail-safe link rules as e-stop, typically with a tighter time budget. Requirements for wireless teach pendants appear in ISO 10218-1 and IEC 62745 (verify the edition). |
| Hold-to-run / jog | Motion only while pressed | Same as enabling devices |
| Protective stop from safeguards | Triggered by scanners, light curtains, interlocked doors | Prefer wired paths. Wireless coded interlocks must meet ISO 14119 and the required PL. |
| Zone speed limit (Safe Limited Speed) | Reduced speed in defined areas | Zone identity must come from a safety-rated source. Localization from SLAM or Wi-Fi positioning is generally not safety-rated. |
| Mode selection (automatic, manual, maintenance) | Changes the active safety behavior | Avoid wireless mode switching unless safety-rated, authenticated and risk-assessed |
| Safety heartbeat / liveness | Shows that controllers and links are alive | Core of the watchdog |
| Restart permission | Allows motion after a stop | Local, deliberate action. Remote reset only if the risk assessment justifies it and the operator has a clear view of the hazard zone. |
| Status indication (beacons, stack lights) | Informs nearby persons | Non-safety unless a safety claim is made for it |
| Robot-to-robot proximity or intersection messages | Traffic management | Coordination only. Not a substitute for safeguarding. |

---

### Fleet and Multi-Machine Architectures

#### Fleet Safety Topology

```mermaid
flowchart LR
    subgraph NS["Non-safety domain"]
        FM["Fleet manager"]
        WIFI["Wi-Fi / 5G network"]
    end
    subgraph SF["Safety domain"]
        HH["Handheld wireless e-stop"]
        ZM["Zone master (safety radio)"]
        WB["Wired e-stop buttons"]
        SPLC["Safety PLC"]
    end
    subgraph R["Each AMR"]
        SR["Safety radio receiver"]
        SCON["Safety controller"]
        STO["STO and brakes"]
        NAV["Navigation stack (ROS 2)"]
    end
    FM --> WIFI --> NAV
    HH -.->|"safety frames"| ZM
    WB --> SPLC --> ZM
    ZM -.->|"zone safety frames"| SR
    SR --> SCON --> STO
    NAV -->|"commands (advisory)"| SCON
    SCON -->|"status (non-safety)"| NAV
```

#### Pause Versus Safety Stop

| Attribute | Fleet pause / hold (non-safety) | Safety-rated stop |
| --- | --- | --- |
| Path | Wi-Fi or 5G plus fleet software | Safety radio, safety protocol or hardwired |
| Integrity | Best effort | PL / SIL rated, bounded error rate |
| Failure behavior | Unspecified, the robot may continue moving | Safe state |
| Intended use | Traffic management, convenience | Risk reduction |
| Credit in risk assessment | None | Yes |

#### Design Considerations

- **Scope of the stop:** global, zone or single robot. Each scope has different hazards (for example, a robot stopped inside a crossing or in a fire exit path). Define scope in the risk assessment.
- **Cascading effects:** abruptly stopping all robots can cause collisions, dropped loads or blocked emergency routes. Prefer category 1 stops with ramp-down limits where acceptable.
- **Lost-frame handling at individual robots:** a broadcast stop frame that reaches 59 of 60 robots must still stop the sixtieth. The per-robot watchdog on run permission is what guarantees this, so zone masters should keep sending zone-specific run frames and the stop is "run permission withdrawn".
- **Time synchronization:** with several robots, plan for the spread in reaction times across the fleet and use the worst case in distance calculations.
- **Mesh forwarding:** every extra hop adds delay and jitter and increases re-sequencing risk. Include hop count in the worst-case timing.
- **Docking and charging:** a robot connected to a charger or a service station should be able to use a wired stop path.

---

### Integration with ROS 2 and Robot Software

General-purpose middleware such as DDS (the default ROS 2 transport layer) is not a safety-rated channel. The architecture should therefore be:

- **Authoritative stop:** hardware safety chain (safety controller, STO, brakes).
- **Advisory status:** the safety controller publishes the e-stop state to the software stack so that planners, UIs and fleet managers can react gracefully.
- **Conservative defaults:** the software stack treats a missing or stale status as "stopped" and never as "OK".

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy
from geometry_msgs.msg import Twist
from std_msgs.msg import Bool

class EstopGate(Node):
    """Non-safety convenience gate. The authoritative stop is the hardware safety chain.
    Assumes a bridge publishes safety/estop_active at about 10 Hz from the safety controller."""
    def __init__(self):
        super().__init__("estop_gate")
        qos = QoSProfile(reliability=ReliabilityPolicy.RELIABLE,
                         durability=DurabilityPolicy.TRANSIENT_LOCAL,
                         history=HistoryPolicy.KEEP_LAST, depth=1)
        self.stopped = True                       # default to stopped
        self.last_status = self.get_clock().now()
        self.create_subscription(Bool, "safety/estop_active", self.on_estop, qos)
        self.create_subscription(Twist, "cmd_vel_raw", self.on_cmd, 10)
        self.pub = self.create_publisher(Twist, "cmd_vel", 10)
        self.create_timer(0.05, self.check_status_age)

    def on_estop(self, msg: Bool):
        self.stopped = msg.data
        self.last_status = self.get_clock().now()

    def check_status_age(self):
        age = (self.get_clock().now() - self.last_status).nanoseconds * 1e-9
        if age > 0.5:                             # status feed lost: treat as stopped
            self.stopped = True

    def on_cmd(self, msg: Twist):
        self.pub.publish(Twist() if self.stopped else msg)   # zero Twist when stopped

def main():
    rclpy.init()
    rclpy.spin(EstopGate())

if __name__ == "__main__":
    main()
```

QoS names and behaviors vary slightly across ROS 2 distributions and RMW implementations. Use this pattern only for advisory gating. A robot must be safe even if this node, DDS or the whole compute stack hangs.

---

### Pairing, Identity, Power and Human Factors

- **Pairing:** use a deliberate, physically supervised procedure (cable, NFC, USB or an on-device key button) to bind transmitter and receiver, provision keys and record the association. Pairing over the open radio link without authentication is a weakness.
- **Identity uniqueness:** enforce unique IDs per site and detect cloned IDs. Define behavior when two transmitters claim the same identity (stop and raise a fault).
- **Link indication:** transmitter and receiver show link state (connected, degraded, lost) in a way that the operator notices immediately. A wireless e-stop that is silently disconnected is not available.
- **Battery and power:** monitor battery state, warn well before cut-off, and treat battery exhaustion as link loss (a stop). Specify runtime for a full shift and provide hot-swap or docking procedures that keep behavior defined.
- **Ergonomics:** the e-stop actuator must remain accessible and unambiguous (red mushroom head on a yellow background per ISO 13850), protected against accidental actuation only to the extent compatible with fast activation, and robust against drops.
- **Range and zones:** define the working area, indicate when the operator leaves it, and test behavior at the boundary.
- **Authority:** limit how many active transmitters can control a machine simultaneously, and define what happens if a second one connects.
- **Training:** operators need to know that the wireless e-stop stops only what it is paired with, that a stop is latched, and how to check function at the start of a shift.

---

### Cybersecurity of Safety Signals

Security threats against wireless safety links:

| Threat | Impact | Mitigation |
| --- | --- | --- |
| Jamming (constant or reactive) | Link loss, stops (denial of availability) | Frequency hopping and diversity, detection, fail-safe watchdog. Jamming must lead to a safe state, never to a hazard. |
| Spoofing or forging RUN frames | A machine continues to run or starts when it should not | Per-pair keys, MAC over the whole frame, counters |
| Replay of old RUN frames | Stale permission accepted | Monotonic counters, session nonces, freshness window |
| Suppression of STOP frames | Delayed reaction | Withdrawal-by-absence semantics: run permission expires |
| Relay (wormhole) attack | The transmitter appears present while the operator is far away | Tight round-trip time bounds, distance bounding such as UWB ranging [Inference] |
| Cloned transmitter | Unauthorized control | Secure element for keys, pairing control, clone detection |
| Malicious firmware update | Safety function compromised | Secure boot, signed updates, controlled change management with revalidation |

Practices:

- Use well-established primitives (HMAC-SHA-256, AES-CMAC, AES-CCM) with at least 128-bit keys, per-session or per-pair key derivation, and counters large enough not to wrap during the product's life.
- Keep cryptographic and safety functions coherent. Adding encryption must not break the timing budget, and any change to the radio firmware may require revalidation.
- Align the security design with IEC 62443 (component and system requirements) and IEC TR 63074 (the interplay of security and functional safety). Assess whether the Regulation (EU) 2023/1230 essential requirements on protection against corruption apply to your product.
- Operating a jammer is illegal in most jurisdictions. Mitigations are architectural and defensive.

---

### Diagnostics, Validation and Proof Testing

#### Diagnostic Measures

| Measure | Fault Detected |
| --- | --- |
| Dual-contact discrepancy monitoring | Welded or stuck contact, wiring fault |
| Test pulses on safety outputs | Short circuits, stuck outputs |
| External device monitoring (EDM) with force-guided relays or contactors | Welded output contacts |
| Cross-monitoring between two microcontrollers | Computation and memory faults |
| Independent watchdog on each controller | Software hang |
| Frozen-counter and stuck-data detection | Transmitter lock-up, buffering faults |
| Self-tests at start-up and cyclic memory and CPU tests | Latent hardware faults |
| Link-quality monitoring (non-safety) | Early warning of degrading RF conditions |

#### Failure Mode Analysis

| Failure Mode | Effect | Detection | Safe Reaction |
| --- | --- | --- | --- |
| Link lost or operator out of range | No RUN frames | Watchdog | Stop and latch |
| Strong interference or jamming | Frame losses | Watchdog | Stop and latch (availability loss) |
| Transmitter contact welded | Button press not seen on one channel | Dual-channel discrepancy | Stop request or fault, depending on design |
| Transmitter MCU hung | Counter frozen | Counter check | Stop |
| Replayed frames | Stale RUN accepted | Counter, MAC, freshness | Reject, watchdog |
| Cloned transmitter | Unauthorized control | Key binding, duplicate ID detection | Reject, alarm |
| Receiver output relay welded | Output cannot drop | EDM feedback | Lockout, redundant output path trips |
| Radio module firmware hang | Link lost | Independent watchdog | Stop |
| Congestion adds delay | Late frames | Time-out, age check | Stop |
| Wrong or foreign ID | Cross-talk | Address check | Reject |
| Antenna detached | Margin collapses | Watchdog | Stop |
| Battery depleted | Link loss | Low-battery warning, then watchdog | Stop |

#### Validation Test Plan

| Test | What It Verifies |
| --- | --- |
| Functional actuation, measured stop time over many trials | $T_{resp}$ and stopping distance, including worst case |
| Link-loss tests (battery removal, receiver power cycle, path blocking) | Watchdog and safe reaction |
| Range-edge walk test | Behavior at the boundary of the working area |
| Coexistence tests (saturated Wi-Fi, microwave, other safety radios on site) | Spurious-trip rate and unaffected safety |
| Multi-pair cross-talk test | Address isolation and absence of unintended stops |
| Fault injection (stuck contacts, bit errors, frozen counters, delayed frames) | Detection and safe reaction |
| Replay and spoofing test | Security controls |
| EMC and immunity tests (IEC 61326-3-1, IEC 61000-6-7 levels) | Immunity of the safety function |
| Environmental tests (temperature, vibration, ingress protection, drops) | Robustness of the device |
| Software verification (static analysis, coding standards, structural coverage) | Software integrity per the safety lifecycle |

#### Proof Testing and Operation

- Operators test the wireless e-stop at defined intervals (often each shift or each day for handhelds), and confirm that the machine stops and that the link indication behaves correctly.
- Periodic formal proof tests cover output stages and any diagnostics that need external stimulation.
- Mission time is conventionally taken as 20 years in ISO 13849-1 calculations. Components with shorter life (batteries, buttons, relays) need replacement intervals.
- Place firmware, key and configuration changes under change control, with revalidation proportional to impact.

---

### Worked Example: AMR Fleet with Wireless E-Stops

**Scenario:** 60 AMRs operate in a 20,000 m² facility with maintenance zones. Maintenance staff carry handheld e-stops, and the risk assessment requires zone-wise stops with PL d / Category 3.

| Decision | Choice | Rationale |
| --- | --- | --- |
| Safety radio | Dedicated 2.4 GHz FHSS safety radio network separate from the robots' 5 GHz Wi-Fi | Separates safety traffic from fleet traffic and gives frequency diversity |
| Handhelds | Certified dual-channel units, PL d / Category 3 | Meets the assessed risk |
| Zone masters | Hardwired to the safety PLC and wired e-stop buttons | Wired and wireless e-stops act on the same zone |
| Cycle and watchdog | $T_c = 20$ ms, $m = 5$, so $T_{wd} = 100$ ms | Balances reaction time and nuisance trips |
| On-robot safety | Local safety controller with STO and brakes, wireless receiver feeding the chassis loop | Robot stays safe when disconnected |
| Stop type | Category 1 (SS1 then STO) | Avoids load tipping from abrupt stops |
| Reset | Local reset button on the robot and zone reset at the zone panel | Operator has a view of the hazard |
| Security | Per-pair keys, MAC-protected frames, signed firmware | Prevents forgery and unauthorized updates |
| Fleet software | Pause or hold commands via Wi-Fi remain non-safety | Avoids conflating pause with e-stop |

**Reaction and distance** (assumptions: $v = 1.5$ m/s, $a = 1.5$ m/s², loss-of-link response with 3 ms decoding, 8 ms logic and 50 ms output):

$$T_{loss} = 100 + 3 + 8 + 50 = 161\ \text{ms}, \qquad s = 1.5\times0.161 + \frac{1.5^2}{2\times1.5} \approx 0.99\ \text{m}$$

**Nuisance trips** (assumption: independent frame loss $p = 0.01$ per cycle, 180,000 cycles per hour): each link trips about $180{,}000\times0.99\times10^{-10} \approx 1.8\times10^{-5}$ per hour. Across 60 links this is about $1.1\times10^{-3}$ per hour, or roughly one spurious stop in 935 hours. With $m = 4$ the rate would be about 100 times higher (about one per 9.4 hours), which is why $m = 5$ was chosen. This model is optimistic for bursty channels and must be replaced by measured data from a pilot [Inference].

**Acceptance:** measure response times on every robot type, walk-test all zone boundaries, test with maximum Wi-Fi load and known interferers, run replay and spoof tests, and record results in the safety validation report.

---

### Emerging Trends

- **Safety over 5G and TSN:** industry groups (for example 5G-ACIA) describe functional safety over 5G using the black-channel approach, with URLLC features, redundant transmission and survival-time awareness. Productization is progressing at different speeds [Unverified].
- **Wi-Fi 7 and later:** multi-link operation, restricted target wake time and preamble puncturing improve latency and reliability prospects. Their use for safety signals still relies on safety layers over a black channel.
- **IO-Link Wireless and wireless safety extensions:** IO-Link Wireless targets cyclic factory-floor communication at the 2.4 GHz band, and safety variants for wireless are under development in industry [Unverified].
- **OPC UA Safety and OPC UA FX:** vendor-neutral safety communications over OPC UA and TSN networks.
- **Distance bounding and UWB:** ranging-based proximity checks to counter relay attacks and verify operator presence [Speculation on adoption in certified e-stops].
- **Updated robot standards:** ISO 10218-1/-2 were revised in 2025, ISO 13849-1 has a 2023 edition and the EU Machinery Regulation 2023/1230 is due to apply from 20 January 2027. Verify how each affects wireless control and cybersecurity obligations for new products.
- **Machine-learning components:** perception and AI components are generally not accepted as the sole basis of a safety function. Standards for AI in functional safety are under development [Unverified].

---

### Common Pitfalls

- Treating a fleet "pause" command as an emergency stop.
- Relying on an explicit STOP frame instead of withdrawal of run permission, so a lost frame means no stop.
- Allowing a restored link or a new RUN frame to clear a stop without a local reset.
- Sharing a general-purpose Wi-Fi channel and software stack with the safety function without a safety layer and engineering of the RF environment.
- Choosing a watchdog from average packet loss, ignoring burst losses, roaming gaps and DFS channel moves.
- Ignoring the regulatory duty-cycle limit when choosing the heartbeat rate in sub-GHz bands.
- Crediting the CRC of an underlying unsafe layer when computing the residual error rate.
- Omitting a visible link indication, so operators believe a disconnected e-stop is active.
- Using a weak or shared key, or a pairing procedure that an attacker can trigger over the air.
- Neglecting stopping distance and brake performance, which usually dominate the radio delay.
- Forgetting to revalidate after changing radio firmware, antennas, channel plans or key management.
- Testing only in the lab and not near real interferers, metal structures and edge-of-range positions.
- Removing fixed wired e-stops because a wireless one is available, without a risk assessment justifying it.

---

### Design Checklist

1. Perform a risk assessment per ISO 12100 and derive the required PL or SIL, stop category and e-stop scope.
2. Select the architecture pattern (point-to-point, safety protocol over network, fleet broadcast) and define wired fallbacks.
3. Specify the safety layer: identity, keys, counters, MAC or safety CRC, bit-complementary states and residual error budget.
4. Define $T_c$, $m$, $T_{wd}$, the response-time budget and the stopping-distance calculation, including the worst case.
5. Engineer the radio: band, antennas, fade margin, hopping or channel plan, roaming behavior, duty-cycle limits and regional approvals.
6. Specify latching, reset location and restart behavior.
7. Provide link-state indication, battery management and pairing procedures.
8. Add diagnostics: dual channels, EDM, cross-monitoring and independent watchdogs.
9. Apply security measures: authentication, secure update, key storage and relay-attack considerations.
10. Validate with functional, fault-injection, coexistence, EMC, range and security tests, and document results.
11. Set operating procedures: shift-start tests, proof-test intervals, change control and incident handling.

---

**Conclusion**

A wireless emergency stop is safe not because the radio link is reliable but because the system is designed so that every unreliability of the link leads to a stop. Run permission is a renewed, authenticated, fresh message, the stop is latched, and the response time is measured and fed into stopping-distance calculations. Radio engineering (spectrum, antennas, roaming, duty cycle) determines how rarely the watchdog trips, security keeps adversaries from forging permission, and validation proves the behavior under faults and interference. Standards, editions and radio rules differ by region and change over time, so a certified product and a documented safety case remain the only basis for claiming a performance level.

**Related Topics**

- ISO 13849-1 PL calculation and architecture categories in practice
- IEC 61784-3 safety profiles (PROFIsafe, CIP Safety, Safety over EtherCAT, openSAFETY)
- Safe drive functions (STO, SS1, SBC) and brake design for mobile robots
- Safety-rated laser scanners and protective fields for AMRs
- Wireless teach pendants and enabling devices for industrial robots
- Private 5G for industrial automation, URLLC and survival time
- Wi-Fi roaming and RF design for mobile robots
- Time-Sensitive Networking and deterministic wireless
- IEC 62443 and IEC TR 63074 for safety-related security
- EMC for functional safety (IEC 61326-3-1, IEC 61000-6-7)
- Radio equipment certification workflows (RED, FCC, national approvals)
- Safety case documentation and validation under ISO 13849-2