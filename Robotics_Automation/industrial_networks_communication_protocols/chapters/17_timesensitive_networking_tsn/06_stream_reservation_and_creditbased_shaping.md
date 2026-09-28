## Stream Reservation and Credit-Based Shaping

### Overview

Stream Reservation and Credit-Based Shaping refer to a pair of related, earlier-generation Time-Sensitive Networking mechanisms — the **Stream Reservation Protocol (SRP)**, originally defined for admission control, and the **Credit-Based Shaper (CBS)**, defined in **IEEE 802.1Qav**, for traffic regulation — both originating from the Audio Video Bridging (AVB) era that preceded and formed the technical foundation for the broader TSN standards portfolio. Together, they provide a mechanism for reserving guaranteed bandwidth for a specific traffic stream end-to-end across a bridged network and for shaping that stream's transmission to avoid bursty behavior that could interfere with other reserved or best-effort traffic. While subsequent standards (802.1Qbv scheduled traffic, 802.1Qcc enhanced reservation) have become more central to industrial TSN profiles, SRP and CBS remain foundational concepts and are still relevant in mixed-traffic scenarios, particularly where audio/video-style continuous streaming coexists with industrial control traffic.

### Key Points

- **Credit-Based Shaper (802.1Qav)**: A traffic shaping algorithm that regulates transmission of a queue based on an accumulating/depleting "credit" balance, smoothing bursty traffic into a more evenly-paced transmission pattern that respects a reserved bandwidth allocation.
- **Stream Reservation Protocol (SRP)**: An end-to-end signaling protocol (originally IEEE 802.1Qat, now incorporated into 802.1Q) allowing a Talker (traffic source) to advertise a stream's bandwidth requirements and a Listener (traffic destination) to request reservation of that stream, with bridges along the path admitting or rejecting the reservation based on available capacity.
- **AVB heritage**: Both mechanisms originated in the IEEE 802.1 Audio Video Bridging Task Group (renamed to TSN in 2012) to support professional audio/video applications requiring guaranteed, low-jitter bandwidth for continuous media streams — the design principles carried forward into TSN's broader industrial scope.
- **IEEE 802.1Qcc supersedes/extends SRP's configuration model**: While the core CBS shaping mechanism remains relevant, SRP's original fully-distributed signaling model has been extended by 802.1Qcc with centralized and hybrid configuration options better suited to large, statically-configured industrial networks.

### Credit-Based Shaper (IEEE 802.1Qav) Mechanism

The Credit-Based Shaper regulates transmission from a specific queue by maintaining a **credit** value that increases while the queue has frames waiting to send but is not currently transmitting (accumulating credit at an **idle slope** rate), and decreases while the queue is actively transmitting (depleting credit at a **send slope** rate). A frame from the shaped queue may only begin transmission when the credit value is non-negative (typically ≥ 0), which naturally paces transmission to align with the queue's reserved bandwidth allocation rather than allowing it to burst at full link speed.

```mermaid
flowchart TD
    A["Queue has frames waiting, not transmitting"] --> B["Credit accumulates - idleSlope rate"]
    B --> C{"Credit >= 0?"}
    C -->|Yes| D["Frame transmission permitted"]
    D --> E["Credit depletes during TX - sendSlope rate"]
    E --> F{"More frames queued?"}
    F -->|Yes| C
    F -->|No| G["Credit resets/holds per standard rules"]
    C -->|No, credit negative| H["Transmission withheld until credit recovers"]
```

This credit-based pacing prevents a reserved stream from bursting all its traffic at once (which could starve other traffic sharing the link) while still guaranteeing it access to its reserved bandwidth share over time, providing a smoother, more predictable bandwidth utilization pattern than simple strict-priority queuing alone.

**Credit Parameters**:

| Parameter | Description |
| --- | --- |
| idleSlope | Rate at which credit accumulates while the queue is idle (frames waiting, not transmitting) — corresponds to the reserved bandwidth for the stream class |
| sendSlope | Rate at which credit depletes while the queue is transmitting; typically the negative of (link speed minus idleSlope) |
| hiCredit | Upper bound on accumulated credit, preventing unbounded burst potential |
| loCredit | Lower bound on credit depletion, bounding how much the queue can "borrow" before requiring recovery |

[Inference] Specific credit parameter values and exact recovery/reset behavior at queue-empty transitions can vary slightly by implementation within the bounds the standard permits; deployment-specific tuning should reference the target switch silicon's documented CBS implementation.

### Stream Reservation Protocol (SRP) Signaling Model

SRP provides end-to-end admission control for reserved streams using a Talker/Listener signaling model:

**1. Talker Advertisement**: The source device (Talker) advertises a stream's characteristics — traffic specification (max frame size, max interval frames), stream ID, and destination address — propagating this advertisement through the network toward potential Listeners.

**2. Listener Registration**: A destination device (Listener) interested in receiving the advertised stream registers its interest, propagating back toward the Talker.

**3. Bridge Admission Control**: Each bridge along the path between Talker and Listener evaluates whether it has sufficient available reserved bandwidth capacity to admit the stream, based on the advertised traffic specification and already-committed reservations on that link.

**4. Reservation Confirmation or Failure**: If all bridges along the path can admit the reservation, the stream is confirmed end-to-end and the Credit-Based Shaper parameters are configured accordingly at each hop; if any bridge cannot accommodate the reservation, admission fails and the Talker/Listener are informed.

```mermaid
sequenceDiagram
    participant T as Talker (svg_diagram)
    participant B1 as Bridge 1
    participant B2 as Bridge 2
    participant L as Listener
    T->>B1: Talker Advertise (stream spec)
    B1->>B2: Propagate advertisement
    B2->>L: Propagate advertisement
    L->>B2: Listener Ready (registration)
    B2->>B2: Admission control check
    B2->>B1: Propagate registration (if admitted)
    B1->>B1: Admission control check
    B1->>T: Propagate registration (if admitted)
    Note over T,L: Stream reserved end-to-end; CBS parameters configured at each hop
```

### Traffic Classes: SR Class A and SR Class B

The original AVB/SRP model defines two Stream Reservation traffic classes with different latency and observation interval characteristics:

| Class | Typical Max Latency Target | Typical Use Case |
| --- | --- | --- |
| SR Class A | Tighter (commonly cited around 2 ms across up to 7 hops in AVB literature) | Highest-priority, most latency-sensitive streams |
| SR Class B | Looser (commonly cited around 50 ms across up to 7 hops) | Less latency-sensitive reserved streams |

[Inference] These latency figures originate from the AVB professional audio/video application domain's original design targets; industrial TSN deployments using SRP/CBS concepts may define different effective latency requirements appropriate to their specific control application, and should not assume the original AVB figures directly apply without validation against the industrial use case's actual timing needs.

### Relationship to IEEE 802.1Qcc

IEEE 802.1Qcc, "Stream Reservation Protocol Enhancements," extends the original SRP signaling model with additional configuration options better suited to larger, more centrally-managed networks — relevant because SRP's original fully-distributed, peer-to-peer signaling model can become less practical to manage and less deterministic in scheduling outcome as network scale and the number of coexisting streams grows.

| Configuration Model | Signaling Approach | Relationship to Original SRP |
| --- | --- | --- |
| Fully Distributed | Original SRP peer-to-peer signaling | Direct continuation of original AVB-era model |
| Centralized Network / Distributed User | Central entity computes schedules; devices still signal via SRP-like mechanism | Hybrid extension |
| Fully Centralized | Central controller has full topology knowledge; SRP signaling largely superseded by centralized configuration | Most divergent from original distributed model, most common in industrial contexts |

### Relationship to 802.1Qbv Scheduled Traffic

SRP/CBS and 802.1Qbv scheduled traffic represent two different, complementary approaches to guaranteeing bandwidth and latency within TSN:

- **CBS (802.1Qav)** shapes traffic within a queue's allocated bandwidth share using continuous credit-based pacing, well suited to continuous, relatively steady-rate streams (its original AVB audio/video use case).
- **802.1Qbv scheduling** reserves explicit time windows for specific queues within a repeating cycle, well suited to periodic, cyclic industrial control traffic with hard deadlines aligned to a control loop's cycle time.

Many industrial TSN deployments favor 802.1Qbv-based scheduling as the primary mechanism for their most time-critical, cyclic control traffic, while CBS/SRP concepts remain relevant for coexisting streaming-style traffic (e.g., video monitoring feeds) or as a complementary shaping mechanism for lower-priority reserved classes not covered by the tightest scheduled windows. [Inference] The specific combination and relative emphasis of CBS versus 802.1Qbv scheduling in a given industrial TSN profile depends on that profile's specification and should be verified against the relevant protocol's (e.g., PROFINET over TSN, CC-Link IE TSN) current documentation.

### Example: Simplified SRP Reservation Request

```text
Talker Advertisement:
  Stream ID: 00-1B-19-XX-XX-XX:0001
  Traffic Class: SR Class A
  Max Frame Size: 256 bytes
  Max Interval Frames: 1
  Requested Bandwidth: ~2.05 Mbit/s (derived from frame size/rate)

Bridge Admission Control (per hop):
  Available SR Class A bandwidth on link: checked against 
  already-reserved streams + link's configured SR Class A allocation limit
  Result: ADMIT (sufficient capacity) or DENY (insufficient capacity)

Listener Registration: Confirms interest, triggers CBS parameter 
  configuration (idleSlope/sendSlope) at each admitting bridge
```

[Inference] This example reflects the general structural pattern of SRP signaling and admission control; actual bandwidth values, traffic specifications, and admission control thresholds are deployment- and application-specific, and must be configured per the specific network's engineering requirements.

### Conclusion

Stream Reservation Protocol and Credit-Based Shaping form the AVB-era foundation of Time-Sensitive Networking's bandwidth reservation and traffic shaping capabilities, providing end-to-end admission control (SRP) and smooth, credit-paced transmission regulation (CBS) for reserved traffic streams. While subsequent standards — particularly 802.1Qbv scheduled traffic and 802.1Qcc's enhanced, often centralized configuration models — have become more central to industrial TSN profiles' hard real-time guarantees, SRP and CBS concepts remain relevant for continuous streaming-style traffic and as complementary shaping mechanisms within the broader TSN toolbox.

**Related Topics**

- IEEE 802.1Qbv Time-Aware Shaper as a complementary/alternative scheduling mechanism
- IEEE 802.1Qcc centralized network configuration models
- Audio Video Bridging (AVB) historical context and professional media applications
- Traffic class prioritization and 802.1Q priority code points
- Bandwidth admission control algorithms in bridged networks
- Industrial TSN profile traffic engineering (PROFINET over TSN, CC-Link IE TSN)