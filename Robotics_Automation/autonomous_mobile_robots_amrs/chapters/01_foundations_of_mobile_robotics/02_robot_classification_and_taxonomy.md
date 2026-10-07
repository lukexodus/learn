## Robot Classification and Taxonomy


### Classification by Mobility Mechanism

The most fundamental taxonomic axis for autonomous mobile robots (AMRs) is the physical mechanism of locomotion, since this determines the robot's kinematic model, terrain suitability, and control complexity.

**Wheeled Robots**

- **Differential drive**: two independently driven wheels on a common axis, plus passive casters for stability. Simplest kinematic model; widely used in indoor AMRs (e.g., service robots, research platforms like TurtleBot).
- **Ackermann steering**: automotive-style front-wheel steering with rear/front drive, non-holonomic. Used where turning radius constraints and high-speed stability matter (autonomous cars, outdoor AMRs).
- **Omnidirectional (mecanum or omni-wheel)**: allows holonomic motion (translation independent of orientation). Common in warehouse AMRs requiring tight maneuvering in aisles.
- **Synchro-drive**: all wheels steer and drive in unison, keeping chassis orientation fixed relative to travel direction; largely historical (e.g., early Nomad robots).

**Legged Robots**

- Classified by leg count: biped (2), quadruped (4), hexapod (6+). Legged locomotion trades mechanical and control complexity for the ability to traverse discontinuous, unstructured terrain (stairs, rubble) that wheeled platforms cannot.
- [Inference] Hexapod and higher-leg-count designs are generally more statically stable (can maintain a stable support polygon while stationary) than bipeds, which typically require active dynamic balance control, though specific stability margins depend on gait and center-of-mass placement.

**Tracked (Continuous Track) Robots**

- Distribute weight over a larger ground-contact area, providing traction on loose or uneven terrain (mud, rubble, snow) superior to wheels. Common in search-and-rescue and military/EOD (explosive ordnance disposal) robots.

**Aerial, Aquatic, and Hybrid**

- Though "AMR" colloquially often implies ground robots, the broader mobile robotics taxonomy includes UAVs (unmanned aerial vehicles), AUVs/ROVs (autonomous/remotely operated underwater vehicles), and hybrid platforms (e.g., amphibious or aerial-ground transformable robots).

```mermaid
flowchart TD
    A[Mobile Robot Locomotion] --> B[Wheeled]
    A --> C[Legged]
    A --> D[Tracked]
    A --> E[Aerial / Aquatic]
    B --> B1[Differential Drive]
    B --> B2[Ackermann Steering]
    B --> B3[Omnidirectional/Mecanum]
    B --> B4[Synchro-drive]
    C --> C1[Biped]
    C --> C2[Quadruped]
    C --> C3[Hexapod+]
```

### Classification by Environment / Operational Domain

- **Indoor AMRs**: structured, typically flat and GPS-denied environments (warehouses, hospitals, offices). Rely primarily on LIDAR, vision, and inertial sensing for localization; often assume relatively static, mapped floorplans.
- **Outdoor AMRs**: unstructured or semi-structured environments (agriculture, delivery, mining). Must handle GPS availability (with multipath/occlusion issues), variable lighting, weather, and dynamic obstacles (pedestrians, vehicles).
- **Off-road / all-terrain**: agricultural and military platforms requiring ruggedized locomotion (tracks or high-clearance wheels) and terrain classification.
- **Aquatic/subsea and aerial domains**: distinct sensing constraints (e.g., sonar and pressure sensing underwater, GPS/barometric/visual-inertial odometry aerially).

### Classification by Degree of Autonomy

A widely referenced framework, adapted from automotive autonomy levels (SAE J3016) and applied more broadly across mobile robotics:

| Level | Descriptor | Human Role |
| --- | --- | --- |
| 0 | No automation | Full manual/teleoperated control |
| 1 | Driver/operator assistance | Robot assists one aspect (e.g., steering correction); human retains overall control |
| 2 | Partial automation | Robot handles both steering and speed under supervision; human monitors continuously |
| 3 | Conditional automation | Robot handles full task in defined conditions; human must be ready to intervene when prompted |
| 4 | High automation | Robot handles full task within a defined operational design domain (ODD) without human intervention |
| 5 | Full automation | Robot operates with no ODD restriction, no human fallback required |

[Unverified] While SAE J3016's levels are a formal, widely cited standard for on-road vehicles, no single universally standardized equivalent exists across *all* mobile robotics subfields (e.g., warehouse AMRs, agricultural robots); many organizations adapt this same 0–5 framing informally rather than citing a domain-specific standard.

### Classification by Control Architecture

This taxonomy concerns *how* the robot decides and acts, independent of its physical form:

- **Reactive (behavior-based) architectures**: direct sensor-to-actuator coupling with no persistent world model, prioritizing fast response over deliberation (e.g., subsumption architecture).
- **Deliberative architectures**: build and reason over an internal world model before acting (classical Sense-Plan-Act).
- **Hybrid architectures**: layer reactive safety/local behaviors beneath deliberative global planning — the dominant pattern in contemporary commercial AMRs.

### Classification by Task Domain / Application

- **Industrial/logistics AMRs**: warehouse picking, transport, sortation (e.g., Amazon Robotics fleets, forklift-replacement AGVs).
- **Service robots**: hospitality, cleaning, hospital delivery, reception/guidance.
- **Field robots**: agriculture (autonomous harvesting, precision spraying), mining, construction.
- **Defense and public safety**: EOD, reconnaissance, search-and-rescue.
- **Medical/surgical mobile robots**: distinct from fixed surgical arms; includes autonomous mobile telepresence and hospital logistics.
- **Research/educational platforms**: standardized robots (TurtleBot, Clearpath Husky/Jackal) used to prototype and benchmark algorithms independent of custom hardware development.

### AGV vs. AMR: A Critical Terminological Distinction

A frequently tested distinction in industrial contexts:

- **AGV (Automated Guided Vehicle)**: follows fixed, predefined paths using infrastructure-based guidance (magnetic tape, embedded wires, floor markers, reflective tape for laser triangulation). Cannot dynamically replan around unexpected obstacles beyond stopping.
- **AMR (Autonomous Mobile Robot)**: uses onboard sensing (LIDAR, cameras) and SLAM-based localization to navigate freely within a mapped space, dynamically replanning around obstacles without infrastructure modification.

**Key Points**

- AGVs are generally lower-cost and more predictable/repeatable but inflexible to environment changes or route modification (requires re-installing guidance infrastructure).
- AMRs trade higher unit cost and computational complexity for flexibility, faster redeployment, and dynamic obstacle handling.
- Many commercial "AMR" products are architecturally hybrid, e.g., using fixed lanes for high-traffic corridors and free navigation elsewhere.

```mermaid
flowchart LR
    subgraph AGV["AGV: Automated Guided Vehicle"]
        G1[Fixed infrastructure: tape/wire/markers] --> G2[Predefined path following]
        G2 --> G3[Stops on obstacle; no dynamic replanning]
    end
    subgraph AMR["AMR: Autonomous Mobile Robot"]
        M1[Onboard sensors: LIDAR/camera] --> M2[SLAM-based localization & mapping]
        M2 --> M3[Dynamic path planning & obstacle avoidance]
    end
```

### Classification by Sensing Modality (Perception Taxonomy)

Relevant as a cross-cutting taxonomy since sensor suite strongly correlates with achievable autonomy level:

- **Proprioceptive sensors**: wheel encoders, IMU (inertial measurement unit), joint position sensors — measure the robot's own internal state.
- **Exteroceptive sensors**: LIDAR, sonar/ultrasonic, monocular/stereo/RGB-D cameras, radar — measure the external environment.
- **Range-based vs. vision-based navigation stacks**: LIDAR-centric stacks emphasize geometric occupancy mapping; vision-centric stacks (monocular/stereo SLAM, learned depth estimation) trade sensor cost for richer semantic information at the cost of typically higher computational load and sensitivity to lighting.

**Example**

A warehouse AMR might be classified simultaneously across multiple taxonomic axes: *differential-drive* (locomotion) + *indoor* (environment) + *Level 4* (autonomy, within its mapped ODD) + *hybrid reactive/deliberative* (control architecture) + *logistics* (application domain) — illustrating that these taxonomies are orthogonal, not mutually exclusive categories.

**Conclusion**

No single taxonomy fully characterizes an AMR; practical classification requires specifying locomotion mechanism, operational environment, autonomy level, control architecture, application domain, and sensing modality together, since these axes vary independently and jointly determine a robot's real-world capability envelope.

**Related Topics**

- Non-holonomic vs. holonomic kinematic constraints
- SAE J3016 autonomy levels and robotics-specific adaptations
- AGV infrastructure (magnetic tape, wire guidance, reflective laser triangulation)
- Sensor fusion architectures (proprioceptive + exteroceptive)
- Operational Design Domain (ODD) specification
- Gait generation and stability margins in legged robots