## Message Delivery Semantics


### Overview

**Message delivery semantics** are the contractual guarantees a communication system makes about what happens to a message between a sender's decision to send it and a receiver's observable effect. A complete contract covers more than "does it arrive?":

| Dimension | Question answered |
| --- | --- |
| **Delivery count** | Can a message be lost? Can it arrive more than once? |
| **Ordering** | Do messages arrive in the order sent (per sender, per key, per topic, globally)? |
| **Timeliness** | Is a late message still valid? What is its deadline or lifespan? |
| **Freshness** | Does a newer message supersede an older one? |
| **Durability** | Does the message survive sender, broker, or receiver restarts, and reach receivers that join late or reconnect? |
| **Acknowledgment point** | What does an acknowledgment confirm: transmission, receipt by a hop, persistence, or completed processing? |
| **Atomicity** | Are groups of messages and their side effects applied all-or-nothing? |
| **Authenticity and integrity** | Is the message from who it claims, unmodified, and not replayed? |

In robotics and automation these semantics determine whether a duplicated "move relative 100 mm" command damages a workpiece, whether a stale velocity setpoint drives an axis, whether a late-joining node receives the static map, and whether a safety stop is guaranteed to be noticed within a bounded time.

**Key Points**

- The three classic delivery guarantees are **at-most-once** (may lose, never duplicates), **at-least-once** (never loses while retries continue, may duplicate), and **exactly-once** (neither loss nor duplication). Exactly-once *delivery* cannot be guaranteed in general over an unreliable channel with crash failures; practical systems provide **effectively-once** *processing* by combining at-least-once delivery with idempotent or deduplicating receivers.
- **Delivery is not processing.** A transport acknowledgment usually confirms receipt by a network stack or broker, not that the application acted on the message. Where the acknowledgment is placed relative to the side effect decides whether a crash produces loss or duplication.
- **Reliable is not always better.** For streaming sensor and setpoint data, retransmitting stale samples causes head-of-line blocking and delivers old data late. Latest-value semantics with deadlines is usually correct for cyclic data.
- **Guarantees compose to the weakest link.** An end-to-end path through several hops (MCU link, agent, DDS, broker bridge, cloud) has only the semantics that the application itself enforces end to end.
- **Physical side effects are not rollbackable.** Command design (absolute targets, unique IDs, expiry, state feedback) matters more than transport QoS for actuators.
- Semantics must be **specified per message class**, not per system. A single robot carries cyclic setpoints, events, configuration, goals, telemetry, and safety signals, each needing different guarantees.

---

### Foundational Model

#### Failure Model

Delivery semantics are defined relative to a failure model. A typical model for robotic and industrial networks includes:

| Failure | Cause | Effect on delivery |
| --- | --- | --- |
| **Loss (omission)** | Bit errors, queue overflow, radio fade, collisions, receiver buffer full | Message never arrives |
| **Duplication** | Retransmission after lost ack, multipath, bridge replay, link-layer retries | Message arrives more than once |
| **Reordering** | Multipath, retransmission, multiple queues or priorities | Later message arrives before earlier one |
| **Corruption** | EMI, faulty hardware | Content altered (usually detected by CRC) |
| **Delay** | Congestion, scheduling, retransmission, roaming | Message arrives after its useful time |
| **Insertion / masquerade** | Misrouted frame, faulty node, attacker | Message from the wrong source or none |
| **Partition** | Cable break, AP failure, network segmentation | Groups of nodes cannot communicate |
| **Sender crash** | Power loss, process kill, watchdog reset | Unsent or partially sent messages; unknown send state after restart |
| **Receiver crash** | Same | Received-but-unprocessed messages; unknown processing state |
| **Broker/relay crash** | Middleware failure | Buffered messages lost unless persisted |
| **Byzantine behavior** | Malfunction or compromise | Arbitrary or malicious messages |

#### Why Exactly-Once Delivery Cannot Be Guaranteed in General

The **Two Generals problem** shows that two parties communicating over a channel that can lose messages cannot reach common knowledge that a message was delivered. Consider a sender that transmits a command and waits for an acknowledgment:

- If the acknowledgment never arrives, the sender cannot distinguish "command lost" from "command received, acknowledgment lost."
- Retrying risks duplication (the command was received). Not retrying risks loss (the command was not received).

The sender must therefore choose between at-most-once (do not retry) and at-least-once (retry). The remaining option is to make duplicates harmless at the receiver, which yields **exactly-once effect**.

The **end-to-end argument** (Saltzer, Reed, Clark) generalizes this. Reliability functions implemented inside a lower layer (per-hop acknowledgment, TCP) cannot replace application-level checks, because only the application endpoints know whether the intended effect occurred. Lower-layer reliability is a performance optimization, not a correctness guarantee.

---

### Core Delivery Guarantees

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" aria-label="Delivery Guarantees Message Flow (svg_diagram)">
<title>Delivery Guarantees Message Flow (svg_diagram)</title>
<rect width="900" height="420" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Delivery Guarantees Message Flow (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#222222" text-anchor="middle">



```

<text x="150" y="52" font-weight="bold" font-size="14">At-most-once</text>
<rect x="30" y="60" width="80" height="26" rx="4" fill="#4a90d9" stroke="#1f4e79" />
<text x="70" y="78" fill="#ffffff">Sender</text>
<rect x="190" y="60" width="80" height="26" rx="4" fill="#e8a33d" stroke="#8a5a00" />
<text x="230" y="78">Receiver</text>
<line x1="70" y1="86" x2="70" y2="390" stroke="#777777" stroke-dasharray="4,3" />
<line x1="230" y1="86" x2="230" y2="390" stroke="#777777" stroke-dasharray="4,3" />
<line x1="72" y1="125" x2="228" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#ahDG)" />
<text x="150" y="118">msg #1</text>
<line x1="72" y1="200" x2="150" y2="200" stroke="#333333" stroke-width="1.5" />
<text x="110" y="193">msg #2</text>
<line x1="156" y1="192" x2="172" y2="208" stroke="#c0392b" stroke-width="2.5" />
<line x1="156" y1="208" x2="172" y2="192" stroke="#c0392b" stroke-width="2.5" />
<text x="150" y="310">No ack, no retry</text>
<text x="150" y="330">Loss possible</text>
<text x="150" y="350">Duplicates impossible</text>


<text x="450" y="52" font-weight="bold" font-size="14">At-least-once</text>
<rect x="330" y="60" width="80" height="26" rx="4" fill="#4a90d9" stroke="#1f4e79" />
<text x="370" y="78" fill="#ffffff">Sender</text>
<rect x="490" y="60" width="80" height="26" rx="4" fill="#e8a33d" stroke="#8a5a00" />
<text x="530" y="78">Receiver</text>
<line x1="370" y1="86" x2="370" y2="390" stroke="#777777" stroke-dasharray="4,3" />
<line x1="530" y1="86" x2="530" y2="390" stroke="#777777" stroke-dasharray="4,3" />
<line x1="372" y1="115" x2="528" y2="115" stroke="#333333" stroke-width="1.5" marker-end="url(#ahDG)" />
<text x="450" y="108">msg #1</text>
<line x1="528" y1="155" x2="470" y2="155" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="500" y="148">ack</text>
<line x1="456" y1="147" x2="472" y2="163" stroke="#c0392b" stroke-width="2.5" />
<line x1="456" y1="163" x2="472" y2="147" stroke="#c0392b" stroke-width="2.5" />
<text x="450" y="195">timeout</text>
<line x1="372" y1="230" x2="528" y2="230" stroke="#333333" stroke-width="1.5" marker-end="url(#ahDG)" />
<text x="450" y="223">msg #1 (retry)</text>
<line x1="528" y1="270" x2="372" y2="270" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#ahDG)" />
<text x="450" y="263">ack</text>
<text x="450" y="320">Receiver sees msg #1 twice</text>
<text x="450" y="340">Needs idempotent handling</text>


<text x="750" y="52" font-weight="bold" font-size="14">Effectively-once</text>
<rect x="630" y="60" width="80" height="26" rx="4" fill="#4a90d9" stroke="#1f4e79" />
<text x="670" y="78" fill="#ffffff">Sender</text>
<rect x="790" y="60" width="80" height="26" rx="4" fill="#e8a33d" stroke="#8a5a00" />
<text x="830" y="78">Receiver</text>
<line x1="670" y1="86" x2="670" y2="390" stroke="#777777" stroke-dasharray="4,3" />
<line x1="830" y1="86" x2="830" y2="390" stroke="#777777" stroke-dasharray="4,3" />
<line x1="672" y1="115" x2="828" y2="115" stroke="#333333" stroke-width="1.5" marker-end="url(#ahDG)" />
<text x="750" y="108">msg #1 (id=A)</text>
<line x1="828" y1="155" x2="770" y2="155" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="800" y="148">ack</text>
<line x1="756" y1="147" x2="772" y2="163" stroke="#c0392b" stroke-width="2.5" />
<line x1="756" y1="163" x2="772" y2="147" stroke="#c0392b" stroke-width="2.5" />
<text x="750" y="195">timeout</text>
<line x1="672" y1="230" x2="828" y2="230" stroke="#333333" stroke-width="1.5" marker-end="url(#ahDG)" />
<text x="750" y="223">msg #1 (id=A, retry)</text>
<text x="750" y="248" font-size="11">duplicate: discard, re-ack</text>
<line x1="828" y1="275" x2="672" y2="275" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#ahDG)" />
<text x="750" y="268">ack</text>
<text x="750" y="320">Receiver deduplicates by message ID</text>
<text x="750" y="340">Effect applied once</text>
```

</g>
</svg>

#### Definitions

| Guarantee | Sender behavior | Receiver behavior | Loss | Duplicates | Typical mechanism |
| --- | --- | --- | --- | --- | --- |
| **At-most-once** (fire-and-forget) | Send once, no retry | Process whatever arrives | Possible | Never (from the sender) | UDP, MQTT QoS 0, DDS best-effort, CAN frames in one-shot mode |
| **At-least-once** | Retain until acknowledged, retry on timeout | Process every arrival | None while retries continue and the sender survives | Possible | TCP-style ARQ, MQTT QoS 1, DDS reliable, AMQP manual ack |
| **Exactly-once (effective)** | At-least-once with stable message ID | Deduplicate or apply idempotently, record effect atomically | None | None in effect | MQTT QoS 2 (per hop), Kafka transactions (within Kafka), idempotency keys, outbox/inbox pattern |

Related informal terms: **best-effort** (no guarantee, usually at-most-once), **reliable** (usually at-least-once with transport-level duplicate suppression, so duplicates are hidden from the application only while the connection or session state survives), and **maybe** (RPC term for a request with no retry and no reply guarantee).

#### Quantitative Model of Retries and Acknowledgments

Let $p_d$ be the data-frame loss probability and $p_a$ the acknowledgment loss probability, independent across attempts. A single attempt completes a full round trip with probability:

$$q=(1-p_d)(1-p_a)$$

With at most $n$ attempts:

$$P_{recv}=1-p_d^{\,n}\qquad P_{conf}=1-(1-q)^{n}$$

where $P_{recv}$ is the probability the receiver gets the message at least once and $P_{conf}$ is the probability the sender receives a confirmation. The gap between them is the **ambiguity window**, the probability that the message was delivered but the sender believes it failed:

$$P_{amb}=(1-q)^{n}-p_d^{\,n}$$

With unbounded retries, the expected number of transmissions per message is $1/q$, and the expected number of arrivals at the receiver is:

$$E[A]=\frac{1-p_d}{q}=\frac{1}{1-p_a}$$

So acknowledgment loss alone generates duplicates: with $p_a=0.2$, the receiver sees 1.25 arrivals per message on average, so 25% of messages are processed again unless the receiver deduplicates.

**Example: Verifying the Model by Simulation**

The simulation sends 1000 non-idempotent "increment counter" commands over a channel with $p_d=p_a=0.2$ and a maximum of 10 attempts. The three strategies differ only in retry and receiver behavior.

```python
import random

def run(strategy, n_msgs=1000, p_data=0.2, p_ack=0.2, max_attempts=10, seed=42):
    rng = random.Random(seed)
    counter = 0
    seen = set()
    delivered = set()
    tx = arrivals = unsure = 0
    attempts = 1 if strategy == "at-most-once" else max_attempts
    for msg_id in range(n_msgs):
        acked = False
        for _ in range(attempts):
            tx += 1
            if rng.random() >= p_data:                      # data frame delivered
                arrivals += 1
                delivered.add(msg_id)
                if strategy == "at-least-once + dedup":
                    if msg_id not in seen:                  # apply the effect once per ID
                        seen.add(msg_id)
                        counter += 1
                else:
                    counter += 1                            # apply on every arrival
                if strategy != "at-most-once" and rng.random() >= p_ack:
                    acked = True                            # ack delivered, stop retrying
                    break
        if strategy != "at-most-once" and not acked:
            unsure += 1
    return tx, arrivals, len(delivered), counter, unsure

print(f"{'strategy':<24}{'tx':>6}{'arrivals':>9}{'unique':>8}{'applied':>9}{'extra':>7}{'lost':>6}")
for s in ("at-most-once", "at-least-once", "at-least-once + dedup"):
    tx, arr, uniq, applied, unsure = run(s)
    print(f"{s:<24}{tx:>6}{arr:>9}{uniq:>8}{applied:>9}{applied-uniq:>7}{1000-uniq:>6}")
```

**Output**



```
strategy                    tx arrivals  unique  applied  extra  lost
at-most-once              1000      822     822      822      0   178
at-least-once             1521     1221    1000     1221    221     0
at-least-once + dedup     1521     1221    1000     1000      0     0
```

At-most-once loses about 18% of commands (analytically $p_d=20\%$; sampling variation accounts for the difference). At-least-once loses none but applies 221 commands twice or more, so the final counter is wrong (1221 instead of 1000). Adding deduplication keyed by message ID restores the correct effect (1000) with identical network traffic. The measured 1.221 arrivals per message agrees with the analytical $E[A]=1.25$ (the cap of 10 attempts and sampling variation cause the small difference).

**Example: Ambiguity Window for Different Loss Rates**

```python
def analyse(p_d, p_a, n):
    q = (1 - p_d) * (1 - p_a)
    recv = 1 - p_d ** n
    conf = 1 - (1 - q) ** n
    return recv, conf, recv - conf

print(f"{'p_d=p_a':>8}{'n':>3}{'P(recv>=1)':>13}{'P(confirmed)':>14}{'P(ambiguous)':>14}")
for p in (0.01, 0.05, 0.20):
    for n in (1, 3, 5):
        r, c, a = analyse(p, p, n)
        print(f"{p:>8.2f}{n:>3}{r:>13.6f}{c:>14.6f}{a:>14.6f}")
```

**Output**



```
 p_d=p_a  n   P(recv>=1)  P(confirmed)  P(ambiguous)
    0.01  1     0.990000      0.980100      0.009900
    0.01  3     0.999999      0.999992      0.000007
    0.01  5     1.000000      1.000000      0.000000
    0.05  1     0.950000      0.902500      0.047500
    0.05  3     0.999875      0.999073      0.000802
    0.05  5     1.000000      0.999991      0.000008
    0.20  1     0.800000      0.640000      0.160000
    0.20  3     0.992000      0.953344      0.038656
    0.20  5     0.999680      0.993953      0.005727
```

Even with excellent delivery probability, a residual ambiguity window remains. Whenever the sender gives up without confirmation, it does not know whether the effect happened. The correct response is **reconciliation** (query the actual state), not blind retry or blind abandonment.

---

### Acknowledgment Placement and Crash Windows

Delivery semantics at the receiving application depend on the order of three steps: **receive**, **process (side effect)**, and **acknowledge**. A crash between steps determines the outcome.

| Receiver order | Crash after receive, before side effect | Crash after side effect, before ack | Resulting semantics |
| --- | --- | --- | --- |
| Ack, then process | Message lost (sender believes delivered) | Not applicable | **At-most-once processing** |
| Process, then ack | Redelivered, processed once later | Redelivered, **processed twice** | **At-least-once processing** |
| Process and record the message ID in one atomic step, then ack | Redelivered, processed once | Redelivered, recognized as duplicate and skipped | **Effectively-once processing** |

The same analysis applies on the sender side:

| Sender order | Crash window | Outcome |
| --- | --- | --- |
| Send, then mark as sent in local store | After send, before mark | Re-sent after restart (duplicate possible) |
| Mark as sent, then send | After mark, before send | Message lost |
| Write message and "to send" record atomically (**transactional outbox**), separate relay publishes and marks complete | Relay crash after publish, before mark | Re-published (duplicate), handled by receiver dedup |

The atomic recording of the effect and the message ID is the crux of effectively-once processing. When the effect is a physical actuation that cannot be recorded in the same transaction, the receiver must instead make the command idempotent by construction (see Command Design) or verify state before acting.

---

### Beyond Delivery Count

#### Ordering

| Ordering guarantee | Meaning | Mechanism | Cost |
| --- | --- | --- | --- |
| **None** | Arbitrary arrival order | Best-effort datagrams | None |
| **FIFO per sender (per channel)** | Messages from one sender on one channel arrive in send order | Sequence numbers, single ordered connection, single-writer topic | Head-of-line blocking if retransmission is in-order |
| **Per-key ordering** | Order preserved for messages sharing a key (e.g., robot ID) | Partitioning by key (log-based brokers) | Parallelism limited to number of keys |
| **Causal** | If message A could have influenced B, all receivers see A before B | Vector clocks, dependency tracking | Metadata, buffering |
| **Total order** | All receivers see the same global order | Consensus or sequencer (atomic broadcast) | Latency, availability under partition |

Ordering and delivery count interact. Retries break FIFO order unless the receiver reorders (buffer and release by sequence number) or the sender waits for each acknowledgment (stop-and-wait). A common robotic compromise is **last-writer-wins by sequence or source timestamp**: discard any message older than one already applied.

#### Timeliness and Freshness

A message's value decays with time. Real-time systems therefore attach timing semantics:

- **Deadline**: the maximum interval between consecutive samples (a publisher or subscriber contract; violation raises an event).
- **Lifespan / TTL / expiry**: the maximum age at which a message is still valid; older messages are discarded rather than delivered.
- **Latest-value semantics**: only the newest sample matters; older unread samples are overwritten (keep-last depth 1).
- **Watchdog**: the consumer treats absence of messages for a set time as a failure and enters a defined safe state.

For control and setpoint streams, **freshness beats completeness**: retransmitting a lost 5 ms-old setpoint that is now superseded wastes bandwidth and can deliver stale commands.

#### Durability and Late Joiners

| Durability level | Behavior | Examples |
| --- | --- | --- |
| **Volatile** | Only current receivers get the message; no history | DDS volatile, MQTT without retain, UDP multicast |
| **Last-value (latched)** | The most recent message is stored and delivered to later joiners | DDS/ROS 2 transient-local, MQTT retained message |
| **Queued for offline receivers** | Messages are stored for a disconnected subscriber and delivered on reconnect | MQTT persistent session with QoS 1/2, AMQP durable queues |
| **Persistent log** | Messages are stored durably and can be replayed by position | Log-based brokers, edge historian buffers |

Mobile robots with intermittent connectivity need **store-and-forward**: durable local buffering on the robot with ordered replay and deduplication on reconnect.

#### Atomicity and Transactions

Some operations involve multiple messages that must succeed or fail together (e.g., "release tool A, then grant tool A to robot 2"). Options are:

- **Two-phase commit** across participants (blocks if the coordinator fails at the wrong moment).
- **Saga** pattern: a sequence of local steps with compensating actions (e.g., "re-lock tool A").
- **Declarative desired-state reconciliation**: publish the desired end state; a controller repeatedly drives the actual state toward it. This avoids atomic multi-message protocols and tolerates duplicates and loss.

For physical systems, compensation often means moving to a safe state, not reversing the action.

#### Back-Pressure and Overload

When a receiver is slower than a sender, the system must choose among:

| Policy | Effect | Appropriate for |
| --- | --- | --- |
| **Drop oldest** (keep-last) | Bounded memory, freshest data retained | Sensor streams |
| **Drop newest** | Preserves earlier backlog | Rarely right for robotics |
| **Block sender** (back-pressure) | No loss, sender stalls | Commands, files, never inside a hard real-time loop |
| **Reject with error** | Sender is informed and decides | Task submission, admission control |
| **Unbounded queue** | Hides the problem until memory exhaustion or unbounded latency | None (an anti-pattern) |

---

### Mechanisms

#### Automatic Repeat reQuest (ARQ)

| Scheme | Description | Window constraints |
| --- | --- | --- |
| **Stop-and-wait** | One outstanding frame; wait for ack | Efficiency $\eta=\frac{t_f}{t_f+2t_p}$ (frame time $t_f$, propagation $t_p$, ack time ignored) |
| **Go-back-N** | Sliding window; on loss, retransmit from the lost frame onward; receiver accepts only in order | $W\le 2^{n}-1$ for $n$-bit sequence numbers |
| **Selective repeat** | Sliding window; only lost frames retransmitted; receiver buffers out-of-order frames | $W\le 2^{n-1}$ |

With a window of $W$ frames, link utilization is:

$$\eta=\min\!\left(1,\;\frac{W\,t_f}{t_f+2t_p}\right)$$

Acknowledgment variants include cumulative ACKs, selective ACKs (SACK), and negative acknowledgments (NACK). NACK-driven schemes suit one-to-many (multicast) reliable delivery because receivers stay silent when data arrives, avoiding an acknowledgment implosion.

#### Retransmission Timeout (RTO) Estimation

The widely used estimator (RFC 6298, TCP) smooths round-trip time samples $R'$:

$$\text{RTTVAR}\leftarrow(1-\beta)\,\text{RTTVAR}+\beta\,|\text{SRTT}-R'|$$



$$\text{SRTT}\leftarrow(1-\alpha)\,\text{SRTT}+\alpha\,R'$$



$$\text{RTO}=\text{SRTT}+\max(G,\,4\cdot\text{RTTVAR})$$

with $\alpha=1/8$, $\beta=1/4$, and clock granularity $G$. Each successive retransmission typically **doubles** the timeout (exponential backoff), $\text{RTO}_k=\text{RTO}_0\cdot2^{k}$, to avoid congestion collapse. Minimum RTO floors and constants vary by implementation. Industrial and robotic protocols often use fixed, engineered timeouts derived from the cycle time and worst-case latency instead.

#### Sequence Numbers and Duplicate Detection

A sequence number (or unique message ID) enables three checks: **duplicate** (seen before), **gap** (missing messages), and **reorder** (arrived late). Sequence numbers wrap, so comparisons use **serial-number arithmetic** (RFC 1982 style): $a$ is older than $b$ when $(b-a)\bmod 2^{k}<2^{k-1}$.

The deduplication state (window or ID set) must be retained at least as long as a duplicate can still arrive:

$$N_{window}\ge\lambda\,(T_{retx,max}+T_{net,max})$$

where $\lambda$ is the message rate, $T_{retx,max}$ the maximum span over which the sender may retransmit, and $T_{net,max}$ the maximum network delay of a stray copy. [Inference] A time-bounded ID cache is usually a better fit than an unbounded set for long-running robots. The CoAP specification, for example, derives an exchange lifetime (about 247 s with default parameters) from its retransmission span and maximum latency, and receivers keep message IDs for that period.

**Example: Sliding-Window Duplicate Filter with Wraparound-Safe Comparison**

```python
class DedupWindow:
    """Sliding-window duplicate filter over a 64-bit bitmap (bit i set => highest-i seen)."""
    W = 64
    def __init__(self):
        self.highest = -1
        self.bitmap = 0
    def check(self, seq):
        if self.highest < 0:
            self.highest, self.bitmap = seq, 1
            return "NEW"
        if seq > self.highest:
            shift = seq - self.highest
            self.bitmap = ((self.bitmap << shift) | 1) & ((1 << self.W) - 1)
            self.highest = seq
            return "NEW"
        offset = self.highest - seq
        if offset >= self.W:
            return "STALE"                       # older than the window: cannot tell, reject
        if (self.bitmap >> offset) & 1:
            return "DUP"
        self.bitmap |= 1 << offset
        return "NEW (late)"                      # out-of-order but not seen before

def seq_lt(a, b, bits=16):
    """Serial-number arithmetic (RFC 1982 style): is a 'older than' b?"""
    return a != b and ((b - a) % (1 << bits)) < (1 << (bits - 1))

w = DedupWindow()
for s in [1, 2, 2, 4, 3, 3, 70, 5, 71, 71]:
    print(f"seq {s:>3} -> {w.check(s)}")
print("seq_lt(65530, 3)  =", seq_lt(65530, 3))
print("seq_lt(3, 65530)  =", seq_lt(3, 65530))
print("seq_lt(10, 20)    =", seq_lt(10, 20))
```

**Output**



```
seq   1 -> NEW
seq   2 -> NEW
seq   2 -> DUP
seq   4 -> NEW
seq   3 -> NEW (late)
seq   3 -> DUP
seq  70 -> NEW
seq   5 -> STALE
seq  71 -> NEW
seq  71 -> DUP
seq_lt(65530, 3)  = True
seq_lt(3, 65530)  = False
seq_lt(10, 20)    = True
```

The filter distinguishes genuine late arrivals (`seq 3`) from duplicates and from messages older than its memory (`seq 5` after the window has advanced to 70). The `STALE` result is a policy decision: rejecting is safe for commands, while a telemetry pipeline might accept and flag it. The wraparound check shows that `65530` is "older than" `3` in a 16-bit space.

#### Idempotency

An operation is **idempotent** if applying it multiple times has the same effect as applying it once: $f(f(x))=f(x)$. Idempotency converts at-least-once delivery into effectively-once effect without a dedup store.

| Idempotent | Not idempotent |
| --- | --- |
| Set joint target to 1.20 rad | Move joint by +0.10 rad |
| Set gripper state to CLOSED | Toggle gripper |
| Assign task T-481 to robot 3 (keyed by task ID) | Add a new task |
| Write register 40001 = 500 | Increment a counter register |
| HTTP PUT, DELETE (by definition) | HTTP POST (unless an idempotency key is used) |

Where an operation is inherently non-idempotent, attach a **unique command ID** and deduplicate in the executor.

#### Command Design for Actuators

A robust actuator command carries: a unique **ID**, an **absolute target** (or a target state version), an **expiry time**, and optionally a **precondition** (compare-and-set on the expected current state).

**Example: Command Executor with Reply Cache and Expiry**

```python
class Naive:
    def __init__(self): self.x = 0.0
    def handle(self, cmd):
        if cmd["type"] == "move_abs": self.x = cmd["value"]
        else: self.x += cmd["value"]
        return self.x

n1, n2 = Naive(), Naive()
for _ in range(2):                                   # same command delivered twice
    n1.handle({"type": "move_rel", "value": 100.0})
    n2.handle({"type": "move_abs", "value": 100.0})
print(f"naive, relative +100 delivered twice -> x = {n1.x:.1f} mm")
print(f"naive, absolute 100 delivered twice  -> x = {n2.x:.1f} mm")

class Executor:
    def __init__(self, clock, ttl=60.0):
        self.clock, self.ttl = clock, ttl
        self.x = 0.0
        self.cache = {}                              # cmd_id -> (result, cache_expiry)
    def handle(self, cmd):
        now = self.clock()
        self.cache = {k: v for k, v in self.cache.items() if v[1] > now}
        if cmd["id"] in self.cache:                  # duplicate: replay result, no new effect
            return self.cache[cmd["id"]][0] + " [replayed]"
        if now > cmd["expires_at"]:                  # stale command: refuse to actuate
            return "REJECTED expired"
        if cmd["type"] == "move_abs": self.x = cmd["value"]
        else: self.x += cmd["value"]
        res = f"OK x={self.x:.1f}"
        self.cache[cmd["id"]] = (res, now + self.ttl)
        return res

t = [0.0]
ex = Executor(lambda: t[0])
a = {"id": "cmd-A", "type": "move_rel", "value": 100.0, "expires_at": 30.0}
c = {"id": "cmd-C", "type": "move_rel", "value": 50.0,  "expires_at": 5.0}
print("t=0  cmd-A      ->", ex.handle(a))
t[0] = 1.0
print("t=1  cmd-A retry->", ex.handle(a))
t[0] = 10.0
print("t=10 cmd-C late ->", ex.handle(c))
t[0] = 100.0
print("t=100 cmd-A retry (cache expired, cmd expired) ->", ex.handle(a))
```

**Output**



```
naive, relative +100 delivered twice -> x = 200.0 mm
naive, absolute 100 delivered twice  -> x = 100.0 mm
t=0  cmd-A      ->  OK x=100.0
t=1  cmd-A retry->  OK x=100.0 [replayed]
t=10 cmd-C late ->  REJECTED expired
t=100 cmd-A retry (cache expired, cmd expired) -> REJECTED expired
```

The absolute command tolerates duplication without any extra machinery. The relative command needs the ID cache. The expiry check provides a second defense: a very late retry (after the cache entry has aged out) is refused rather than re-executed. The cache retention time must exceed the maximum time a duplicate can still arrive, and the command expiry should be shorter than the cache retention so the two defenses overlap.

---

### Request-Reply (RPC) Call Semantics

Remote procedure calls have their own classical semantics, defined by what the caller can infer after a timeout:

| Semantics | Caller behavior | Server behavior | Execution count |
| --- | --- | --- | --- |
| **Maybe** | Send once, no retry | Execute if received | 0 or 1 |
| **At-least-once** | Retry until a reply arrives | Execute every received copy | 1 or more |
| **At-most-once** | Retry with the same request ID | Cache replies; execute once per ID | 0 or 1 (and the caller learns which when a reply arrives) |
| **Exactly-once** | Retry with the same request ID | Cache replies and recover execution state after crashes | Exactly 1 (assuming server state survives crashes) |

A timeout leaves the caller in an unknown state. The safe pattern is **retry with the same ID**, **query the state** when the call is not idempotent, and **bound the total retry time** by an application deadline. ROS 2 services, OPC UA method calls, Modbus transactions, and REST calls do not by themselves provide at-most-once or exactly-once execution. The application must add request IDs and server-side deduplication when side effects are not idempotent.

**ROS 2 actions** (goal, feedback, result, cancel) provide a better pattern for long-running robot operations. The goal carries a UUID chosen by the client, the server tracks goal state (accepted, executing, succeeded, canceled, aborted), and the client can always query or cancel by ID, which makes reconciliation after an ambiguous timeout possible.

---

### Cyclic and Real-Time Data

Periodic control data (setpoints, feedback, I/O images) is usually delivered with **latest-value, best-effort semantics plus loss detection**, and not by retransmission. Reasons:

1. A lost frame is superseded by the next cycle, so retransmission delivers obsolete data.
2. Retransmission consumes bandwidth precisely when the link is degraded.
3. Retransmission delay would exceed the cycle time and hurt determinism.

Loss is handled by **detection and tolerance**:

- **Sequence counters / cycle counters** reveal gaps.
- **Working counters, consumer status, and validity flags** report whether data was processed or is valid.
- **Watchdogs** trigger a defined reaction after $k$ consecutive missed cycles.
- **Hold-last-value, extrapolate, or fail-safe** policies define behavior during tolerated loss.

With independent per-cycle loss probability $p$ and a watchdog that trips after $k+1$ consecutive losses, the spurious-trip rate is approximately:

$$\lambda_{trip}\approx f\,(1-p)\,p^{\,k+1}$$

where $f$ is the cycle frequency. For $f=1000\ \text{Hz}$, $p=10^{-3}$, $k=2$: $\lambda_{trip}\approx10^{-6}\ \text{s}^{-1}$, roughly one false trip per 278 hours. Real losses are **bursty** (EMI events, radio fades), so the independence assumption underestimates the trip rate. Measure burst-length distributions on the actual network.

#### Head-of-Line Blocking: Why Reliable In-Order Delivery Hurts Streams

An in-order reliable transport holds back newer samples until a lost sample is retransmitted. The following simplified model compares best-effort delivery with reliable in-order delivery for a 100 Hz sensor stream with 2% loss, 5 ms one-way delay, and a 20 ms retransmission timeout.

```python
import random

def simulate(mode, f=100, n=5000, loss=0.02, owd=0.005, rto=0.020, seed=7):
    rng = random.Random(seed)
    period = 1 / f
    prev = 0.0
    ages = []
    for i in range(n):
        ts = i * period
        if mode == "best-effort":
            if rng.random() < loss:
                continue                              # lost sample is simply skipped
            ages.append(owd * 1000)
        else:
            k = 0
            while rng.random() < loss:                # each loss costs one RTO
                k += 1
            arr = ts + owd + k * rto
            deliv = max(arr, prev)                    # in-order: cannot overtake a blocked sample
            prev = deliv
            ages.append((deliv - ts) * 1000)
    ages_sorted = sorted(ages)
    p99 = ages_sorted[int(0.99 * len(ages_sorted)) - 1]
    stale = sum(a > 15 for a in ages) / n
    return len(ages), sum(ages)/len(ages), p99, max(ages), stale

print(f"{'mode':<22}{'delivered':>10}{'mean_ms':>9}{'p99_ms':>8}{'max_ms':>8}{'stale>15ms':>12}")
for m in ("best-effort", "reliable in-order"):
    d, mean, p99, mx, st = simulate(m)
    print(f"{m:<22}{d:>10}{mean:>9.2f}{p99:>8.1f}{mx:>8.1f}{st:>11.2%}")
```

**Output**



```
mode                   delivered  mean_ms  p99_ms  max_ms  stale>15ms
best-effort                 4896     5.00     5.0     5.0      0.00%
reliable in-order           5000     5.67    25.0    45.0      3.56%
```

Best-effort drops about 2% of samples but every delivered sample is fresh (5 ms). Reliable in-order delivers every sample, yet 3.56% arrive more than 15 ms old and the worst case reaches 45 ms. For a control loop, tail latency matters more than completeness. For a map, configuration, or command message, completeness matters more. The model ignores fast retransmit, congestion control, and other real-stack behavior, so use it to reason about the trade-off rather than to predict a specific stack.

---

### Protocol and Middleware Mapping

#### General Transports

| Transport | Delivery semantics | Notes |
| --- | --- | --- |
| **UDP** | Best-effort, may lose, duplicate, or reorder | Foundation for DDS, CoAP, OPC UA PubSub, many real-time protocols |
| **TCP** | Reliable, ordered byte stream while the connection lasts | Acknowledgment means the peer's TCP stack received data, not that the application processed it. Data in flight is lost when the connection breaks. No message boundaries. Head-of-line blocking. |
| **QUIC** | Reliable streams, independent per stream | Reduces cross-stream head-of-line blocking; unreliable datagram extension available |
| **SCTP** | Message-oriented, multi-stream, optional partial reliability | Less common in robotics |
| **Wi-Fi (802.11) MAC** | Acknowledged unicast with bounded retries, then drop | Link-layer retries hide loss but add delay and jitter; receivers filter duplicates by sequence control. Multicast frames are typically unacknowledged. |
| **5G / cellular** | Link-layer retransmission (HARQ/ARQ) | Latency and reliability depend on configuration and radio conditions |

#### Messaging Middleware

| Middleware | At-most-once | At-least-once | Exactly-once / effective | Durability and ordering notes |
| --- | --- | --- | --- | --- |
| **MQTT** | QoS 0 | QoS 1 (PUBLISH/PUBACK) | QoS 2 (four-step handshake, per hop) | Persistent sessions queue QoS 1/2 messages for offline clients. Retained message gives last-value semantics. Order preserved per client-broker connection within limits. |
| **DDS / ROS 2** | Best-effort reliability | Reliable reliability (history-bounded) | Not provided; use IDs and idempotency | Durability policies provide last-value for late joiners. Keep-last history can drop old samples even in reliable mode. |
| **AMQP 0-9-1 (e.g., RabbitMQ)** | Auto-ack consumers | Manual ack plus publisher confirms | Not provided; use dedup | Durable queues plus persistent messages survive broker restart. Redelivered flag marks possible duplicates. |
| **AMQP 1.0** | Pre-settled transfers | Sender waits for settlement | Two-phase settlement mode available | Settlement modes expose the acknowledgment protocol explicitly. |
| **Kafka-style log brokers** | Producer acks=0 | acks=all with retries | Idempotent producer and transactions (within the broker ecosystem) | Per-partition ordering. Consumer offset commit placement determines at-most- or at-least-once processing. Defaults are version-dependent. |
| **CoAP** | Non-confirmable (NON) | Confirmable (CON) with ACK and exponential backoff | Message-ID deduplication gives duplicate suppression during the exchange lifetime | Constrained devices over UDP |
| **gRPC** | Single attempt | Retries (policy-configured) | Not provided; make methods idempotent | Deadlines propagate; retries can duplicate non-idempotent calls |
| **micro-ROS / XRCE-DDS** | Best-effort stream | Reliable stream (heartbeat/ack-nack) | Not provided | Agent bridges to DDS; the agent is a single point of failure for its clients |

#### MQTT in Detail

```mermaid
sequenceDiagram
    participant P as Publisher
    participant B as Broker
    Note over P,B: QoS 1 (at least once)
    P->>B: PUBLISH id=7 QoS 1
    B-->>P: PUBACK id=7
    Note over P,B: If PUBACK is lost, the sender resends PUBLISH with DUP=1 after reconnect
    Note over P,B: QoS 2 (exactly once between the two parties)
    P->>B: PUBLISH id=8 QoS 2
    B-->>P: PUBREC id=8
    P->>B: PUBREL id=8
    B-->>P: PUBCOMP id=8
```

- **Two independent legs.** Publisher-to-broker and broker-to-subscriber each have their own QoS handshake. The effective QoS for a subscriber is the **minimum** of the publish QoS and the QoS granted to the subscription. A PUBACK or PUBCOMP confirms receipt by the broker (transfer of responsibility), **not** processing by any subscriber.
- **Retransmission happens on reconnect.** MQTT relies on TCP for in-connection reliability. Per the specification, unacknowledged QoS 1/2 packets are resent when a client reconnects with an existing session, using their original packet identifiers. Duplicates therefore arise mainly from connection failures and lost acknowledgments.
- **Session state is the guarantee.** QoS 2 deduplication depends on the broker and client retaining packet-identifier state. If a session is discarded (clean session or session expiry), the guarantee is lost for in-flight messages.
- **Last Will and Testament** publishes a message on abnormal disconnect, providing liveness semantics (combine with retained status topics).
- **Application-level IDs remain necessary** for end-to-end effectively-once semantics, because the subscriber's application may crash after receiving but before acting.

**Example: MQTT Publisher with Persistent Session and Last Will (not executed here)**

```python
import paho.mqtt.client as mqtt

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                     client_id="robot-07", clean_session=False)   # keep session state
client.will_set("fleet/robot-07/status", payload="offline", qos=1, retain=True)
client.connect("broker.example.local", 1883, keepalive=10)
client.loop_start()
client.publish("fleet/robot-07/status", payload="online", qos=1, retain=True)

info = client.publish("fleet/robot-07/telemetry",
                      payload='{"seq": 1842, "battery": 71}', qos=1)
info.wait_for_publish(timeout=5)       # returns when PUBACK arrives, or on timeout
if not info.is_published():
    # Outcome unknown: the message stays in the client's session queue and may be resent
    # on reconnect, so the consumer must tolerate duplicates (here: dedup on "seq").
    pass
```

Library API details vary by version. The `seq` field in the payload is what lets the cloud consumer deduplicate regardless of the transport QoS.

#### DDS and ROS 2 QoS

DDS (the middleware beneath ROS 2) exposes delivery semantics as **QoS policies** negotiated between each publisher and subscriber pair using a **request-offered** model: a connection forms only if the offered QoS satisfies the requested QoS.

| Policy | Values | Semantic effect |
| --- | --- | --- |
| **Reliability** | Best-effort, Reliable | Reliable uses acknowledgment/negative-acknowledgment and retransmission from the writer's history cache |
| **History** | Keep-last (depth N), Keep-all | How many samples are retained for delivery or retransmission. Reliable with keep-last still discards samples overwritten before delivery. |
| **Durability** | Volatile, Transient-local (also Transient, Persistent in DDS; support varies by implementation) | Whether a late-joining reader receives previously published samples |
| **Deadline** | Period | Expected maximum interval between samples; violations raise events |
| **Lifespan** | Duration | Samples older than this are discarded |
| **Liveliness** | Automatic, Manual-by-topic; lease duration | Detects a publisher that has stopped |
| **Resource limits** | Max samples, instances, samples per instance | Bounds memory; with keep-all can block or reject writers |
| **Ownership, destination order, presentation, time-based filter** | Various | Multi-writer arbitration, ordering by reception or source time, coherent sets, rate limiting (availability varies by implementation; some are not exposed through ROS 2) |

**QoS compatibility (publisher offers, subscriber requests)** for the policies ROS 2 exposes most:

| Policy | Compatible | Incompatible |
| --- | --- | --- |
| Reliability | Reliable pub with reliable or best-effort sub; best-effort pub with best-effort sub | Best-effort pub with reliable sub |
| Durability | Transient-local pub with transient-local or volatile sub; volatile pub with volatile sub | Volatile pub with transient-local sub |
| Deadline | Publisher period $\le$ subscriber period | Publisher period $>$ subscriber period |
| Liveliness | Publisher kind at least as strong as requested, lease duration $\le$ requested | Weaker kind or longer lease |

An incompatible pair **silently fails to communicate** (the middleware only reports the incompatibility through a QoS event or log). This is a frequent cause of "the topic exists but no data arrives."

ROS 2 default publisher/subscriber profile: reliable, volatile, keep-last depth 10. The built-in sensor-data profile is best-effort, volatile, keep-last depth 5. Services use reliable profiles. Exact defaults can vary by distribution and RMW implementation.

**Example: Choosing QoS per Message Class in rclpy**

```python
from rclpy.qos import (QoSProfile, ReliabilityPolicy, DurabilityPolicy,
                       HistoryPolicy, LivelinessPolicy, qos_profile_sensor_data)
from rclpy.duration import Duration

# 1. High-rate sensor stream: newest sample wins, never wait on retransmission
sensor_qos = qos_profile_sensor_data          # best-effort, volatile, keep-last 5

# 2. Cyclic setpoints: latest-value with freshness enforcement
setpoint_qos = QoSProfile(
    reliability=ReliabilityPolicy.BEST_EFFORT,
    durability=DurabilityPolicy.VOLATILE,
    history=HistoryPolicy.KEEP_LAST, depth=1,
    deadline=Duration(nanoseconds=5_000_000),           # expect a sample every 5 ms
    lifespan=Duration(nanoseconds=20_000_000),          # discard samples older than 20 ms
    liveliness=LivelinessPolicy.AUTOMATIC,
    liveliness_lease_duration=Duration(nanoseconds=50_000_000),
)

# 3. State that late joiners must receive (map, static transforms, configuration)
latched_qos = QoSProfile(
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,
    history=HistoryPolicy.KEEP_LAST, depth=1,
)

# 4. Events that must not be silently dropped (alarms): reliable with bounded depth
event_qos = QoSProfile(
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.VOLATILE,
    history=HistoryPolicy.KEEP_LAST, depth=50,
)
```

Deadline, lifespan, and liveliness support, and the event-callback module name (`rclpy.qos_event` in older distributions, `rclpy.event_handler` in newer ones), depend on the ROS 2 distribution and the RMW implementation, so verify them on the target stack. Even a `RELIABLE` profile does not make processing exactly-once: a restarted subscriber receives no history unless durability is transient-local, and duplicates are not tagged.

#### Fieldbus and Industrial Protocols

| Technology | Loss/error detection | Recovery behavior | Effective semantics |
| --- | --- | --- | --- |
| **EtherCAT cyclic process data** | Working counter per datagram; missing-frame timeout at the master | No retransmission of process data; the next cycle carries fresh data | Latest-value, at-most-once per cycle |
| **EtherCAT mailbox (CoE, etc.)** | Mailbox counter and repeat service (toggle-bit based) | Master can request repeat of a lost mailbox response | Confirmed, at-least-once with duplicate protection |
| **PROFINET RT/IRT cyclic** | Cycle counter, data status, provider/consumer status, consumer watchdog (data-hold time) | No retransmission; alarm on watchdog expiry | Latest-value with watchdog |
| **PROFINET acyclic (RPC/records)** | Confirmed request-response over UDP RPC | Retries at the RPC layer | Confirmed call |
| **CAN / CAN FD** | CRC, bit stuffing, error frames, ACK slot (any receiver may acknowledge) | Automatic retransmission by the controller, bounded by error confinement (error-active, error-passive, bus-off) | Broadcast, normally consistent; the ACK bit means at least one node received it, not all |
| **CANopen PDO** | None built in; optional event timers, SYNC | Application-level | Unconfirmed, at-most-once |
| **CANopen SDO** | Client-server confirmation, abort codes, toggle bit for segments | Client retries | Confirmed transfer |
| **CANopen heartbeat / node guarding** | Producer heartbeat time, consumer timeout | Emergency (EMCY) and NMT reaction | Liveness semantics |
| **Modbus RTU / TCP** | CRC (RTU), TCP stream, transaction identifier (TCP); master timeout | Master retries | At-least-once if the master retries. Write functions are idempotent for set operations, unsafe for relative semantics at the application level. |
| **OPC UA subscriptions** | Notification sequence numbers, acknowledgments, keep-alive, lifetime count | Republish service replays unacknowledged notifications; monitored-item queues (size, discard-oldest) | Reliable delivery of changes within queue limits, with explicit gap handling |
| **OPC UA PubSub (UDP)** | Sequence numbers in network messages | None | Best-effort |

On CAN, the literature documents rare **inconsistent frame omission and duplication** scenarios involving errors in the last bits of a frame. Systems with strict consistency needs add an application-level protocol (sequence numbers and acknowledgment or agreement) instead of relying on the bus alone. Behavior varies by controller and configuration, so verify against the controller documentation.

#### Safety Communication

Safety protocols (PROFIsafe, CIP Safety, Fail Safe over EtherCAT) use the **black channel** principle: the underlying network is treated as untrusted and the safety layer detects every relevant communication error itself. The errors considered in IEC 61784-3, and typical countermeasures, are:

| Error | Typical countermeasure |
| --- | --- |
| Corruption | CRC (data integrity assurance) |
| Unintended repetition | Sequence/consecutive number |
| Incorrect sequence | Sequence number |
| Loss | Sequence number, timeout, acknowledgment/feedback message |
| Unacceptable delay | Timeout, timestamp, watchdog |
| Insertion | Sequence number, source/destination identifiers |
| Masquerade | Source/destination identifiers, authentication |
| Addressing | Unique connection and device identifiers |

The safety layer guarantees **detection**, and the reaction is a defined safe state. The availability of the safety function still depends on the network: frequent detected errors produce frequent safe stops. Safety signals therefore need engineered timeout budgets and should not share unbounded best-effort paths.

---

### Composition Across Hops

```mermaid
flowchart LR
    IMU["IMU sensor"] -->|"SPI: synchronous, no ack"| MCU["MCU firmware"]
    MCU -->|"XRCE reliable stream"| AG["micro-ROS agent"]
    AG -->|"DDS reliable, keep-last 10"| N["ROS 2 node"]
    N -->|"MQTT QoS 1"| BR["MQTT broker"]
    BR -->|"consumer ack after DB commit"| DB["Cloud service and database"]
```

Each hop offers its own semantics, and the end-to-end semantics are bounded by the weakest hop and by every place where state can be lost: MCU buffers, agent memory, DDS history depth, broker session expiry, consumer crash windows. Reliability multiplies along a path:

$$P_{e2e}=\prod_{i=1}^{h}P_i$$

and **bridges** can silently change semantics (for example, converting transient-local topics into retained MQTT messages, merging QoS levels, dropping message IDs, or replaying messages after reconnect). Design rules:

1. Put the **message ID, timestamp, and sequence number in the payload**, not only in transport headers, so they survive bridges and protocol changes.
2. Place the **authoritative acknowledgment at the final consumer** (after the effect is durable).
3. Make every bridge **stateless or durable**, and document what it does on overflow and reconnect.
4. Verify end-to-end with **injected sequence numbers**, counting gaps, duplicates, and reorderings at the destination.

---

### Specifying Semantics per Message Class

| Message class | Delivery | Ordering and freshness | Durability | Failure reaction |
| --- | --- | --- | --- | --- |
| Cyclic joint setpoints | Best-effort, latest-value | Newest wins, deadline = cycle, lifespan of a few cycles | Volatile | Watchdog after $k$ missed cycles, hold or safe state |
| Joint state / feedback | Best-effort or reliable keep-last small | Timestamped at source | Volatile | Estimator flags stale data |
| Camera / lidar streams | Best-effort, small depth | Drop oldest | Volatile | Perception degrades gracefully |
| Static map, calibration, transforms | Reliable | Single latest value | Transient-local or retained | Late joiners receive state automatically |
| Parameter changes | Request-reply, reliable | Versioned, absolute values | Persistent store | Retry same request ID, verify by reading back |
| Motion or task goals | Action with goal UUID | Per-goal state machine | Goal state persisted if long-running | Query goal state after timeout, cancel by ID |
| Safety signals (E-stop, safe torque off requests) | Dedicated safety channel (black channel) | Consecutive number, short timeout | Not applicable | Safe state on loss or delay |
| Fleet task assignment | At-least-once plus dedup by task ID | Per-robot order | Durable queue | Lease or timeout, then reassign |
| Cloud telemetry | At-least-once, buffered store-and-forward | Per-robot sequence, timestamps | Local disk buffer with bounded size | Dedup at ingestion, flag gaps |
| Audit / compliance events | At-least-once, effectively-once effect | Per-source order | Durable on both ends | Idempotent insert keyed by event ID |

This table is a template. Write an equivalent entry for each message class during interface design and review it alongside the message schemas.

```mermaid
flowchart TD
    S["New message class"] --> Q1{"Does a newer sample supersede an older one?"}
    Q1 -->|"Yes"| L["Latest-value: best-effort, keep-last small, deadline, lifespan, watchdog"]
    Q1 -->|"No"| Q2{"Is the effect harmless when repeated?"}
    Q2 -->|"Yes"| A["At-least-once: ack, retry with backoff, bounded attempts"]
    Q2 -->|"No"| Q3{"Can it be redesigned as an absolute or keyed state?"}
    Q3 -->|"Yes"| A
    Q3 -->|"No"| E["Effectively-once: unique ID, dedup store, atomic effect record"]
    A --> Q4{"Must it survive restarts or offline periods?"}
    E --> Q4
    Q4 -->|"Yes"| D["Persist: durable queue, outbox, retained or transient-local state"]
    Q4 -->|"No"| M["Volatile bounded buffers, explicit overflow policy"]
    L --> Z["Define reaction to missing data: hold, extrapolate, safe state"]
    D --> Z
    M --> Z
```

---

### Testing and Observability

**Fault injection.** Verify semantics under controlled network faults rather than assuming them. On Linux, `netem` can emulate loss, delay, duplication, and reordering:

```bash
# Behavior varies by kernel and interface; run on a test network, not production
sudo tc qdisc add dev eth0 root netem delay 20ms 5ms loss 2% duplicate 1% reorder 10% 50%
# ... run the test ...
sudo tc qdisc del dev eth0 root
```

Test at least these scenarios: random loss, burst loss, duplicate frames, reordering, link flap, receiver crash between receive and acknowledge, sender crash after send, broker restart, session expiry, partition and heal, clock jump, and queue overflow.

**Instrumentation.** Every message stream should carry a sequence number and a source timestamp so the receiver can compute, continuously:

| Metric | Meaning |
| --- | --- |
| Gap count / loss rate | Missing sequence numbers |
| Duplicate count | Repeated sequence numbers |
| Reorder count and depth | Late arrivals |
| Age at consumption (p50, p99, max) | Source timestamp vs. use time (requires synchronized clocks) |
| Queue depth and drop count | Back-pressure and overflow |
| Deadline misses and liveliness losses | Timing contract violations |
| Redelivery and retry counts | Ambiguity windows being exercised |

**Analysis and verification.** For stateful protocols (idempotent handlers, session recovery, outbox relays), model the crash and retry interleavings explicitly (for example with a model checker or property-based tests that inject crashes at every step) because the dangerous cases are rare orderings that random testing rarely hits.

---

### Common Pitfalls

- **Treating transport acknowledgment as processing confirmation.** TCP ACK, MQTT PUBACK, and DDS reliable acknowledgment do not mean the application finished the work.
- **Relative commands over at-least-once links.** Duplicate "move by" or "increment" messages cause cumulative error. Use absolute targets or command IDs.
- **Acknowledging before processing.** A crash converts the message into a silent loss.
- **Using `RELIABLE` for everything.** Streams suffer head-of-line blocking, retransmission storms, and stale data. Match reliability to the message class.
- **Unbounded queues and retries.** They convert transient faults into growing latency and memory exhaustion. Bound both and define overflow behavior.
- **Retrying without backoff and jitter.** Synchronized retries amplify congestion and can overload a recovering broker or access point.
- **Dedup state that expires before duplicates stop arriving.** Size retention from the maximum retransmission span plus network delay.
- **Incompatible QoS silently blocking communication.** Check endpoint matching and QoS events.
- **Assuming a bridge preserves semantics.** Verify QoS mapping, durability mapping, and replay-on-reconnect behavior.
- **Ignoring the ambiguity window.** After a timeout the effect may or may not have occurred. Query state before retrying non-idempotent operations.
- **Using wall-clock timestamps for expiry across devices without synchronization.** Clock offsets or NTP step adjustments turn valid commands into "expired" ones, or the reverse. Use a synchronized time base (for example, IEEE 1588 PTP) for cross-device expiry.
- **Relying on message order across independent topics or channels.** No global order exists unless one is constructed.
- **Replay vulnerability.** Sequence numbers and timestamps provide duplicate detection but not authentication. Secured deployments need message authentication and replay protection (for example DDS-Security/SROS 2, TLS with authenticated sessions, or authenticated safety frames).
- **Exposing actuators to stale-session redelivery.** A persistent session can redeliver an old motion command after a reconnect. Attach expiry times and reject stale commands.

---

**Conclusion**

Message delivery semantics are a multi-dimensional contract covering delivery count, ordering, freshness, durability, acknowledgment meaning, and atomicity. Because a sender cannot distinguish a lost message from a lost acknowledgment, no transport can promise exactly-once delivery in general. Robust systems instead choose a deliberate combination per message class: latest-value best-effort with deadlines and watchdogs for cyclic control data, at-least-once with idempotent or deduplicating receivers for commands and events, durable and replayable channels for state that late joiners and reconnecting robots need, and black-channel safety layers for safety functions. The decisive practices are to place acknowledgments after durable effects, design actuator commands to be idempotent and expiring, carry IDs and timestamps in the payload so they survive every hop, bound all queues and retries, and verify the whole path with injected faults and end-to-end sequence accounting.

**Related Topics**

- DDS QoS tuning, discovery, and RMW selection for ROS 2 deployments
- MQTT 5 features (session expiry, message expiry, shared subscriptions, request-response)
- Transactional outbox, inbox, and saga patterns for fleet orchestration
- Idempotent command and desired-state reconciliation design for actuators
- Clock synchronization and timestamp semantics (IEEE 1588 PTP, 802.1AS)
- Time-Sensitive Networking stream reservation and frame replication (802.1Qcc, 802.1CB)
- Safety communication profiles and the black channel (PROFIsafe, CIP Safety, FSoE)
- CAN worst-case response-time analysis and error confinement behavior
- Distributed consensus, atomic broadcast, and leader election for multi-robot coordination
- Store-and-forward edge architectures for intermittently connected mobile robots
- Network fault-injection and formal verification (netem, chaos testing, model checking)
- Message authentication, replay protection, and SROS 2 / DDS-Security