## Mobile Robot Design Constraints and Tradeoffs


### Power and Energy Budget Constraints

Power is typically the most binding constraint on mobile robot design, since (unlike stationary robots) all onboard compute, sensing, and actuation must draw from a finite, weight-limited energy source.

- **Battery chemistry tradeoffs**: Lithium-ion/Lithium-polymer offer high energy density (favoring longer runtime per unit weight) but have narrower safe operating temperature ranges and require protection circuitry against overcharge/over-discharge; Lead-acid offers lower cost and simpler management at substantially lower energy density (favoring heavier, shorter-runtime designs); Nickel-Metal-Hydride sits between these on most axes.
- **Compute-power tradeoff**: higher-performance onboard compute (e.g., GPU-equipped SoCs for deep-learning perception) draws significantly more power than embedded microcontrollers, directly reducing runtime or requiring a larger, heavier battery — a central tension in any AMR that uses learned perception.
- **Runtime vs. payload tradeoff**: battery mass itself subtracts from available payload capacity within a fixed total-weight budget, so runtime and payload capacity compete directly for the same weight allowance.
- **Charging strategy**: autonomous docking/charging (allowing continuous fleet operation via staggered self-charging) adds engineering complexity (precise docking navigation, charging contact alignment) versus manual battery swap or charging, which is simpler but requires human intervention or robot downtime.

### Sensing Suite Tradeoffs

No single sensor modality dominates on all axes; sensor suite selection is a multi-way tradeoff:

| Sensor | Cost | Range | Lighting Sensitivity | Semantic Richness | Weather Robustness |
| --- | --- | --- | --- | --- | --- |
| 2D LIDAR | Moderate | High (10s of meters) | None | Low (geometry only) | Moderate (degraded by fog/rain/dust) |
| 3D LIDAR | High | High | None | Low-moderate | Moderate |
| Monocular camera | Low | N/A (no direct depth) | High | High | Low (degraded by glare, darkness, rain on lens) |
| Stereo camera | Moderate | Moderate | High | High | Low |
| RGB-D camera | Low-moderate | Short-moderate | High (many fail in bright sunlight) | High | Low |
| Ultrasonic/sonar | Low | Short | None | Very low | High |
| Radar | Moderate-high | High | None | Low | High |

**Key Points**

- LIDAR-centric designs favor geometric accuracy and lighting-independence but incur higher cost and provide no semantic (object-class) information without additional processing.
- Vision-centric designs enable rich semantic perception (object detection, scene understanding) at lower unit sensor cost but introduce lighting and weather brittleness and require substantially more onboard compute for real-time processing.
- [Inference] Sensor fusion (combining LIDAR geometric accuracy with camera semantic richness) is generally adopted specifically to offset each modality's individual weaknesses, though the optimal fusion architecture and specific sensor combination depends heavily on the deployment environment's lighting and weather variability.

```mermaid
flowchart TD
    A[Sensor Suite Selection (svg_diagram)] --> B{Environment Lighting Stable?}
    B -->|Yes, controlled indoor| C[Vision-centric feasible: lower cost, rich semantics]
    B -->|No, variable/outdoor| D[LIDAR-centric favored: lighting-independent geometry]
    C --> E[Add LIDAR for redundancy/precision if budget allows]
    D --> F[Add camera for semantic tasks if compute budget allows]
```

### Locomotion Mechanism Tradeoffs

- **Wheeled vs. legged**: wheels offer high energy efficiency and mechanical simplicity on flat terrain but fail on discontinuous terrain (stairs, large gaps); legs traverse discontinuous terrain but at substantially higher mechanical complexity, control complexity, and energy cost per unit distance on flat ground.
- **Differential drive vs. omnidirectional**: differential drive is mechanically simpler and cheaper but non-holonomic (cannot translate laterally without maneuvering); omnidirectional (mecanum) wheels enable holonomic motion valuable in tight aisles but at higher mechanical cost, increased wheel wear, and reduced traction efficiency (mecanum rollers have less consistent ground contact than standard wheels).
- **Wheel size/type vs. terrain**: larger wheels and pneumatic tires handle uneven outdoor terrain and small obstacles better but increase turning radius and reduce precision on smooth indoor floors; small hard casters suit smooth indoor floors but perform poorly outdoors or over thresholds/gaps.

### Compute Architecture Tradeoffs

- **Onboard vs. offboard (cloud/edge-server) compute**: onboard compute avoids network latency and dependency on connectivity (critical for real-time obstacle avoidance and safety-critical control) but is constrained by the robot's power and thermal budget; offboard compute allows more powerful processing (e.g., large deep-learning models) but introduces latency and a network-reliability single point of failure — generally unacceptable for safety-critical reactive behaviors, more acceptable for non-time-critical tasks like fleet-level route optimization.
- **CPU vs. GPU/accelerator**: GPU/NPU (neural processing unit) acceleration is effectively required for real-time deep-learning inference (object detection, learned SLAM front-ends) but adds significant power draw and cost versus CPU-only designs adequate for classical (non-learned) navigation stacks.
- [Unverified] The specific compute platform choice (e.g., embedded ARM SoC with integrated NPU versus discrete GPU module) involves cost/power/performance tradeoffs that shift frequently as new embedded AI hardware is released, so any specific platform recommendation should be validated against current hardware generations rather than assumed static.

### Structural and Mechanical Tradeoffs

- **Chassis material**: aluminum offers a favorable strength-to-weight ratio at moderate cost; carbon fiber offers superior strength-to-weight at substantially higher cost and manufacturing complexity; steel offers low cost and high durability at a significant weight penalty.
- **Footprint size**: a larger footprint generally improves static stability (larger support polygon, lower tip-over risk) and allows larger payload/battery capacity, but reduces maneuverability in tight spaces and increases the minimum aisle width the robot can navigate — a direct constraint in warehouse aisle-width-driven deployments.
- **Ground clearance**: higher clearance improves outdoor/rough-terrain traversal but raises the center of mass (reducing tip-over stability) and can increase turning radius requirements for a given chassis geometry.

### Safety and Redundancy Tradeoffs

- **Sensor redundancy**: duplicating critical sensors (e.g., dual LIDAR units with overlapping fields of view) improves fault tolerance against single-sensor failure or occlusion but increases cost, power draw, and data-fusion software complexity.
- **Mechanical safety features**: physical bumpers and emergency-stop buttons add cost and mass but provide a safety layer independent of software correctness — relevant because software-only obstacle avoidance can fail due to sensor blind spots, software bugs, or unmodeled edge cases.
- **Compliance certification** (e.g., ISO 3691-4 for industrial AMRs): meeting formal safety certification standards typically requires validated redundant safety systems (safety-rated LIDAR, certified emergency-stop circuits), adding cost and engineering validation time but being a prerequisite for deployment in many industrial and public environments.

### Cost vs. Capability: The Central Meta-Tradeoff

**Example**

Two AMRs designed for the identical warehouse-transport task can differ by an order of magnitude in unit cost depending on design choices: a budget design might use 2D LIDAR-only localization, differential drive, CPU-only compute, and no sensor redundancy, achieving basic point-to-point navigation at low cost but with reduced obstacle-avoidance robustness and reliance on a well-maintained, static floorplan; a premium design might add 3D LIDAR, stereo cameras, GPU-accelerated learned perception, mecanum drive, and redundant safety-rated sensors, achieving robust operation in dynamic, cluttered, or partially unmapped environments at substantially higher bill-of-materials cost and power draw.

**Key Points**

- [Inference] Design tradeoffs in mobile robotics are rarely resolved by a universally "correct" choice; the appropriate point on each tradeoff axis (power vs. compute, cost vs. sensor redundancy, mechanical simplicity vs. holonomic capability) is generally determined by the specific deployment environment's structure, safety requirements, and economic constraints rather than by a single best-practice configuration applicable across all AMR use cases.

**Conclusion**

Mobile robot design is fundamentally an exercise in navigating interdependent, often zero-sum constraints — power versus compute versus payload, sensing cost versus robustness, mechanical simplicity versus maneuverability — where deployment environment characteristics (structure, dynamism, safety criticality, budget) should drive each tradeoff resolution rather than any universally optimal configuration.

**Related Topics**

- Battery management systems and autonomous docking/charging design
- Sensor fusion architectures for combining LIDAR and vision modalities
- ISO 3691-4 and other AMR safety certification standards
- Thermal design constraints for onboard GPU/NPU compute
- Static stability and tip-over margin analysis