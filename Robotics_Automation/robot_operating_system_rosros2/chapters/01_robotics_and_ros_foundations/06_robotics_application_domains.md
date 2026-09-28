## Robotics Application Domains


### Definition

Robotics application domains are the major real-world sectors in which robotic systems are deployed, each characterized by distinct environmental constraints, safety requirements, sensing needs, and dominant technical challenges. While the underlying fundamentals (kinematics, perception, planning, control) are shared across domains, the specific engineering priorities — payload capacity versus power efficiency, indoor structured environments versus unstructured outdoor terrain, human proximity versus fully isolated workcells — vary substantially and shape which tools, sensors, and software architectures (including ROS-based ones) are appropriate.

### Industrial and Manufacturing Robotics

The longest-established domain, characterized by fixed-base manipulators operating in structured, largely static environments, historically isolated from human workers by safety fencing.

- **Typical tasks**: welding, painting, pick-and-place, palletizing, assembly, machine tending.
- **Key characteristics**: high repeatability, high payload-to-precision ratios, cycle-time optimization, often programmed via manufacturer-specific teach pendants rather than general-purpose robotics middleware.
- **Emerging shift**: **collaborative robots (cobots)** designed to operate safely alongside humans without fencing, using force/torque sensing and compliant control to limit collision forces.
- **ROS relevance**: ROS-Industrial extends ROS/ROS 2 with drivers and interfaces for industrial manipulator brands, bridging general-purpose robotics software with proprietary industrial controllers.

### Mobile Robotics and Logistics (AGVs/AMRs)

Robots that navigate within a facility (warehouse, factory floor, hospital) to transport goods or materials.

- **Distinction**: **AGVs (Automated Guided Vehicles)** typically follow fixed paths (wires, magnetic tape, reflective markers); **AMRs (Autonomous Mobile Robots)** navigate dynamically using onboard perception and SLAM, adapting to obstacles and layout changes without infrastructure modification.
- **Key characteristics**: reliable localization in large indoor spaces, fleet coordination and traffic management among multiple robots, docking/charging automation, safety-rated obstacle detection.
- **Core software stack**: typically relies heavily on SLAM, occupancy grid mapping, and navigation stacks (e.g., ROS 2's `Nav2`).

### Autonomous Vehicles

Ground vehicles operating in outdoor, dynamic, safety-critical environments shared with human drivers, cyclists, and pedestrians.

- **Key characteristics**: extremely high reliability and safety validation requirements, sensor fusion across multiple modalities (camera, LIDAR, radar, GPS/IMU), prediction of other agents' future behavior, regulatory and certification constraints far exceeding indoor robotics.
- **Distinguishing challenge relative to indoor mobile robotics**: the environment is unstructured, populated by non-cooperative dynamic agents, and safety failures carry substantially higher consequence.

### Aerial Robotics (UAVs/Drones)

Robots operating in 3D airspace, ranging from small consumer quadcopters to fixed-wing survey aircraft.

- **Typical tasks**: aerial photography/mapping, agricultural monitoring, infrastructure inspection, package delivery, search and rescue.
- **Key characteristics**: underactuated dynamics (fewer control inputs than degrees of freedom), tight weight/power budgets driving strict computational efficiency requirements, GPS-denied navigation challenges (indoor or urban-canyon flight), regulatory airspace constraints.
- **ROS relevance**: the PX4 and ArduPilot flight-control stacks commonly interface with ROS 2 for higher-level mission planning, perception, and companion-computer processing, while the flight controller itself typically runs dedicated real-time firmware rather than ROS directly.

### Underwater Robotics (AUVs/ROVs)

Robots operating in fluid environments with no GPS access and significant sensing constraints.

- **Distinction**: **AUVs (Autonomous Underwater Vehicles)** operate independently per a pre-planned mission; **ROVs (Remotely Operated Vehicles)** are tethered and human-piloted.
- **Key characteristics**: navigation without GPS (relying on dead-reckoning, acoustic positioning, or terrain-relative navigation), communication severely bandwidth-limited (acoustic modems rather than radio), buoyancy and pressure-related mechanical design constraints.

### Field and Agricultural Robotics

Robots operating in outdoor, unstructured, often GPS-available but visually repetitive environments (farmland, forests, construction sites, mines).

- **Typical tasks**: crop monitoring, autonomous harvesting, precision spraying, soil sampling, autonomous construction equipment.
- **Key characteristics**: terrain variability and traversal challenges, seasonal/weather-dependent operation, often lower-cost sensing constraints than automotive-grade autonomous vehicles due to different economic pressures.

### Medical and Surgical Robotics

Robots that assist or perform tasks in clinical settings, ranging from teleoperated surgical systems to autonomous or semi-autonomous diagnostic/rehabilitation robots.

- **Key characteristics**: extremely high precision requirements, stringent regulatory approval processes (e.g., FDA clearance), human-in-the-loop teleoperation common for surgical systems (haptic feedback, master-slave control architectures), sterility and biocompatibility constraints on hardware design.

### Service and Domestic Robotics

Robots operating in human-populated, unstructured indoor environments (homes, hotels, retail).

- **Typical tasks**: vacuum/floor cleaning, delivery within buildings, reception/concierge interaction, elderly care assistance.
- **Key characteristics**: low cost sensitivity (consumer price points constrain sensor/compute budgets relative to industrial systems), direct and frequent human interaction requiring social/safety-aware behavior, highly variable and cluttered environments.

### Humanoid and Legged Robotics

Robots designed around anthropomorphic or animal-inspired morphology, intended to operate in environments built for humans (stairs, uneven terrain, human-scale tools).

- **Key characteristics**: complex, high-degree-of-freedom dynamics and balance control (whole-body control, dynamic walking/running gaits), typically the most computationally and mechanically demanding domain relative to wheeled platforms, active research area for general-purpose manipulation and locomotion.

### Domain Comparison

```mermaid
graph TD
    A[Robotics Application Domains] --> B[Industrial/Manufacturing<br/>Structured, fixed-base]
    A --> C[Mobile/Logistics<br/>Indoor, AGV/AMR]
    A --> D[Autonomous Vehicles<br/>Outdoor, safety-critical]
    A --> E[Aerial/UAV<br/>3D, underactuated]
    A --> F[Underwater AUV/ROV<br/>GPS-denied, bandwidth-limited]
    A --> G[Field/Agricultural<br/>Unstructured outdoor]
    A --> H[Medical/Surgical<br/>High-precision, teleoperated]
    A --> I[Service/Domestic<br/>Human-populated, cost-sensitive]
    A --> J[Humanoid/Legged<br/>Dynamic balance, high-DOF]
```

| Domain | Primary Environment | Dominant Challenge |
| --- | --- | --- |
| Industrial/Manufacturing | Structured, indoor, fixed | Precision, cycle time, human-collaboration safety |
| Mobile/Logistics (AGV/AMR) | Structured-to-semi-structured indoor | Localization, fleet coordination |
| Autonomous Vehicles | Unstructured outdoor, shared with humans | Safety validation, dynamic agent prediction |
| Aerial (UAV) | 3D airspace | Underactuation, weight/power budget |
| Underwater (AUV/ROV) | Submerged, GPS-denied | Navigation without GPS, bandwidth |
| Field/Agricultural | Unstructured outdoor terrain | Terrain variability, weather dependence |
| Medical/Surgical | Clinical, high-precision | Regulatory approval, precision, teleoperation |
| Service/Domestic | Human-populated indoor | Cost constraints, human interaction safety |
| Humanoid/Legged | Human-built environments | Dynamic balance, high-DOF control |

### Key Points

- Application domains share the same robotics fundamentals but differ sharply in dominant engineering constraints: structured versus unstructured environments, cost sensitivity, safety/regulatory burden, and communication/navigation infrastructure availability (e.g., GPS presence or absence).
- AGVs and AMRs are frequently conflated but differ fundamentally in navigation approach: fixed-infrastructure-following versus dynamic onboard perception and planning.
- GPS-denied navigation is a shared challenge across underwater, indoor mobile, and some aerial applications, despite these domains otherwise having little in common.
- Domains with direct human proximity (cobots, service robots, surgical robots) impose safety and interaction requirements largely absent from isolated industrial or field robotics.
- ROS/ROS 2 usage patterns differ by domain: heavily integrated in mobile robotics and research-oriented aerial/field robotics; more often used as a companion-computer or bridging layer (rather than the primary control system) in industrial and flight-controller-based aerial applications.

### Conclusion

No single robotics application domain fully represents "robotics" as a field; each domain trades off differently among precision, cost, safety criticality, and environmental structure. Recognizing which domain a given project falls into is a prerequisite for selecting appropriate sensors, planning algorithms, safety architecture, and software framework choices — including whether and how ROS 2 is used as the underlying middleware versus a higher-level integration layer atop domain-specific real-time control systems.

### Related Topics

- Collaborative Robots (Cobots) and Force/Torque-Based Safety Control
- AGV vs. AMR Navigation Architectures
- ROS-Industrial: Bridging ROS 2 with Industrial Manipulator Controllers
- PX4/ArduPilot Integration with ROS 2 for UAV Companion Computing
- GPS-Denied Navigation Techniques (Visual-Inertial Odometry, Acoustic Positioning)
- Whole-Body Control for Legged and Humanoid Robots
- Nav2: The ROS 2 Navigation Stack