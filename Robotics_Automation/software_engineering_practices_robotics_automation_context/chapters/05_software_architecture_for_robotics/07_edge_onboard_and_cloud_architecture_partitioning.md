## Edge, Onboard, and Cloud Architecture Partitioning

### Overview

Modern robotic systems increasingly distribute computation across three tiers—onboard compute (running directly on the robot), edge compute (nearby infrastructure, often on the same local network), and cloud compute (remote data centers)—rather than performing all processing on the robot itself. Deciding what runs where is a foundational architectural partitioning decision, driven by latency requirements, connectivity reliability, compute/power constraints, data volume, and the consequences of connectivity loss. Getting this partitioning wrong produces systems that either fail when network connectivity degrades (over-reliance on cloud/edge) or that can't achieve the compute-intensive capabilities the mission requires (over-reliance on constrained onboard hardware).

### The Three Tiers Defined

**Key Points**

- **Onboard**: compute physically integrated into the robot, with guaranteed low latency to sensors/actuators and no dependency on external connectivity, but constrained by the robot's power budget, thermal envelope, weight, and cost limits.
- **Edge**: compute located physically near the robot (a local server, a fixed base station, a nearby gateway device) reachable over a local network with generally low and more predictable latency than cloud, but still dependent on network connectivity and shared potentially across multiple robots.
- **Cloud**: remote, centralized compute with effectively unlimited scale for storage and heavy computation (large model training, fleet-wide analytics), but subject to higher and more variable latency, and full dependency on wide-area network connectivity.

```mermaid
graph TD
    subgraph Onboard - Robot
    A[Safety-Critical Control Loops]
    B[Real-Time Sensor Fusion]
    C[Reactive Obstacle Avoidance]
    end
    subgraph Edge - Local Network
    D[Multi-Robot Coordination]
    E[Local Map Aggregation]
    F[Lower-Latency Heavy Perception]
    end
    subgraph Cloud
    G[Fleet Analytics]
    H[ML Model Training]
    I[Long-Term Data Storage]
    J[Fleet-Wide Mission Planning]
    end
    A -->|telemetry| D
    B -->|aggregated data| E
    D <-->|periodic sync| G
    E -->|batch upload| I
    H -->|model updates, OTA| A
    J -->|mission assignments| D
```

### Partitioning Criteria

**1. Latency Requirements**

**Key Points**

- Hard real-time control loops (motor control, safety-rated stop response) must run onboard—no network round-trip, however fast, can reliably meet millisecond-to-sub-millisecond deadlines with the determinism a safety function requires.
- Latency-tolerant, non-safety-relevant functions (fleet-wide route optimization, long-term map building) are well-suited to edge or cloud placement where the additional latency doesn't compromise correctness.

**2. Connectivity Reliability and Autonomy Requirements**

**Key Points**

- Any function required for the robot to operate safely must not have a hard dependency on network connectivity that could plausibly be lost during operation (a warehouse robot losing WiFi in a dead zone, an outdoor robot losing cellular connectivity)—this drives safety-critical and core navigation functions onboard, with edge/cloud functions treated as *enhancements* that gracefully degrade rather than *requirements* whose loss halts safe operation.
- Systems intended for genuinely disconnected operation (planetary rovers, remote agricultural robots) push substantially more capability onboard than systems operating in a well-connected facility (indoor warehouse robots with reliable WiFi) where edge/cloud reliance is a more reasonable trade-off.

**3. Compute, Power, and Thermal Constraints**

**Key Points**

- Battery-powered mobile robots have hard power budgets that directly constrain onboard compute capability (a more powerful onboard GPU draws more power, reducing runtime)—offloading compute-intensive, latency-tolerant tasks (e.g., periodic large-scale map optimization) to edge/cloud can meaningfully extend runtime.
- This connects directly to the compute-platform trade-off analysis performed during architecture evaluation: partitioning decisions and onboard hardware selection are interdependent, not made independently.

**4. Data Volume and Bandwidth**

**Key Points**

- High-bandwidth sensor data (raw lidar point clouds, high-resolution video) may be impractical to continuously stream to edge/cloud given available network bandwidth—driving a pattern of onboard pre-processing/compression/feature-extraction, with only the reduced-bandwidth derived data (detected objects, compressed maps) sent onward, rather than raw sensor streams.

**5. Update Cadence and Fleet-Wide Learning**

**Key Points**

- Cloud is typically the appropriate tier for aggregating fleet-wide data to retrain perception/planning models, since this requires large-scale data and compute infrastructure impractical to replicate per-robot or even per-edge-node—resulting models are then deployed back onboard via OTA update mechanisms.

### Graceful Degradation Under Connectivity Loss

A critical architectural requirement for any onboard/edge/cloud partitioning is explicit, tested behavior when higher tiers become unreachable—connectivity loss should degrade capability, not cause unsafe or undefined behavior.

```mermaid
flowchart TD
    A[Edge/Cloud connectivity available] --> B[Full capability:<br/>fleet coordination, cloud-assisted<br/>perception, remote mission updates]
    A -->|Connection lost| C{Onboard-only fallback mode}
    C --> D[Continue safe local operation<br/>using onboard-only capability]
    D --> E[Queue non-critical data for<br/>later sync when connectivity restored]
    C --> F{Was robot mid-task requiring<br/>edge/cloud-dependent function?}
    F -- Yes --> G[Execute defined safe fallback:<br/>pause, return to safe state, or<br/>continue with reduced capability]
    F -- No --> D
```

**Key Points**

- The fallback behavior for each edge/cloud-dependent function should be explicitly specified as part of that function's requirements (not left as an implicit "it'll figure something out")—e.g., "if fleet coordination is unreachable, robot shall complete its current local task and hold position rather than proceeding with an assignment that assumed fleet-level deconfliction."
- Testing connectivity-loss scenarios (deliberately severing edge/cloud connectivity during operation) should be a standard part of the operational scenario modeling and verification process, not an edge case addressed only if discovered in the field.

### Security Implications of Multi-Tier Partitioning

**Key Points**

- Each tier boundary (onboard-to-edge, edge-to-cloud) is a network attack surface requiring authentication, encryption, and integrity verification—the more tiers and network hops involved, the larger the overall attack surface compared to a fully onboard, air-gapped architecture.
- OTA model/software update paths from cloud back to onboard compute are a particularly sensitive boundary, since a compromised update mechanism could affect the entire fleet—requiring signed updates, verified provenance, and typically a staged rollout (canary deployment) rather than immediate fleet-wide push, echoing the staged-deployment practices used in trunk-based development for continuously deployed robots.

### Common Partitioning Patterns

| Pattern | Description | Typical Use Case |
| --- | --- | --- |
| Onboard-only | All processing local, no network dependency | Disconnected/remote operation (rovers, remote field robots) |
| Onboard + occasional cloud sync | Core operation fully onboard; cloud used for periodic data upload, model updates, fleet analytics | Warehouse robots, agricultural robots with intermittent connectivity |
| Onboard + edge (real-time offload) | Latency-tolerant but compute-heavy tasks offloaded to local edge server; safety-critical remains onboard | Multi-robot facilities with reliable local network, heavy perception workloads |
| Full three-tier | Onboard safety/control, edge for local coordination/heavy compute, cloud for fleet-wide learning and management | Large-scale fleets with well-connected facilities and centralized fleet operations |

### Common Anti-Patterns

- **Placing safety-critical or core navigation functions on edge/cloud tiers**, creating a hard dependency on network connectivity for functions that must remain available even during connectivity loss.
- **No explicitly defined and tested fallback behavior for connectivity loss**, leaving robots to encounter undefined or unsafe behavior the first time a network dependency silently fails in the field.
- **Streaming raw high-bandwidth sensor data to edge/cloud without onboard pre-processing**, exceeding practical network bandwidth and introducing unnecessary latency for functions that could operate on locally-derived, reduced-bandwidth data instead.
- **Treating tier partitioning as a one-time decision** rather than revisiting it as onboard compute capability, network infrastructure, or mission autonomy requirements evolve over a product's lifecycle.
- **Insufficient security hardening at tier boundaries**, particularly OTA update paths, given the fleet-wide impact of a compromised update mechanism.

**Conclusion**

Edge, onboard, and cloud architecture partitioning allocates robotic system functionality across three tiers based primarily on latency requirements, connectivity reliability needs, and compute/power constraints—with safety-critical and hard real-time functions generally bound to onboard compute regardless of other considerations, latency-tolerant heavy-compute or fleet-coordination functions suited to edge, and large-scale data aggregation, model training, and fleet-wide analytics suited to cloud. The architecture must explicitly define and test graceful degradation behavior for connectivity loss at each tier boundary, since edge/cloud dependencies should function as capability enhancements rather than requirements whose loss compromises safe operation. [Inference] The specific tier split for a given robot generally reflects its deployment connectivity profile and mission autonomy requirements rather than a fixed industry-standard partitioning applicable across all robotic products.

**Related Topics**

- Architecture Trade-off Analysis for Cyber-Physical Systems
- Trunk-Based Development for Continuously Deployed Robots
- Layered and Modular Architectures for Robotic Systems
- Fleet-wide OTA update security and staged rollout strategies
- Use Case and Operational Scenario Modeling (connectivity-loss scenarios)
- Client-Server and Service-Oriented Patterns in Automation