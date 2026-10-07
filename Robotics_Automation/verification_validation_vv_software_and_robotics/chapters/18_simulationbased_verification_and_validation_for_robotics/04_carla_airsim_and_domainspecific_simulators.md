## CARLA, AirSim, and Domain-Specific Simulators


### Overview

Domain-specific simulators are purpose-built for a particular robotic application area — autonomous ground vehicles, aerial robotics, legged locomotion — rather than serving as general-purpose robotics simulators. CARLA (autonomous driving) and AirSim (aerial/multirotor robotics) are two prominent examples, each optimized for the sensor suites, dynamics models, and scenario types most relevant to their target domain. For Verification & Validation (V&V), domain-specific simulators offer higher relevant fidelity within their intended scope than a general-purpose simulator might achieve, but this specialization is itself a boundary that must be understood: fidelity gains in the targeted domain do not necessarily extend to scenarios or physical effects outside that domain's focus.

### CARLA: Autonomous Driving Simulation

CARLA is an open-source simulator for autonomous driving research, developed from the ground up to support development, training, and validation of autonomous driving systems. Built on Unreal Engine, it provides open digital assets — urban layouts, buildings, and vehicles — created specifically for this purpose, along with flexible specification of sensor suites and environmental conditions.

**Key Capabilities**

- **Photorealistic urban environments**: CARLA supports flexible creation and reuse of 3D models of vehicles, terrain, humans, and animals, enabling simulation of scenarios such as a pedestrian stepping into the street or an oncoming vehicle appearing at a specified speed.
- **Dynamic traffic scenario generation**: purpose-built tooling (e.g., a scenario execution engine) allows scripted traffic scenarios that specifically test whether an autonomous driving system correctly recognizes dynamic actors and responds appropriately, such as braking.
- **ROS integration**: a dedicated ROS bridge connects CARLA to ROS-based autonomous driving stacks, and CARLA has been used to connect to established autonomous-vehicle software stacks for end-to-end testing.
- **Industry adoption for pre-production validation**: CARLA has been used by industry teams for ongoing development and testing of autonomous driving systems specifically as a pre-deployment validation step, reflecting its intended role as a scenario-testing tool rather than purely a research artifact.

### AirSim: Aerial and Multirotor Robotics Simulation

AirSim is a simulation platform focused on physics-accurate multirotor (drone) flight dynamics and associated sensor suites, historically developed to support both traditional flight-control validation and machine-learning-based autonomy research for aerial robots. Its core strength is precise physical simulation of multirotor flight dynamics and drone-relevant sensors, complementing CARLA's ground-vehicle and urban-scene focus.

### Domain Segregation and Its V&V Implications

**Key Points**

- Historically, ground-vehicle and aerial simulation platforms have been domain-segregated: driving simulators such as CARLA provide rich traffic populations but no aerial dynamics, while multirotor simulators such as AirSim offer physics-accurate flight but lack realistic ground scenes.
- Bridge-based co-simulation — connecting two separate simulator processes to jointly model, for example, a drone and a ground vehicle interacting — introduces synchronization overhead and cannot guarantee the strict spatial-temporal consistency that some modern perception and learning pipelines require, since each simulator's physics and rendering tick independently unless tightly synchronized.

```mermaid
flowchart TD
    subgraph Segregated["Domain-Segregated Approach"]
        CARLA_SIM["CARLA - Ground Vehicle Simulation"]
        AIRSIM_SIM["AirSim - Aerial Simulation"]
        CARLA_SIM -.->|Bridge-Based Co-Simulation - Synchronization Overhead| AIRSIM_SIM
    end
    subgraph Unified["Emerging Unified Approach"]
        SHARED["Single Physics/Rendering Process - Shared Tick"]
        SHARED --> GROUND["Ground Agent Dynamics"]
        SHARED --> AERIAL["Aerial Agent Dynamics"]
    end
```

### Emerging Unified Air-Ground Simulation

[Unverified] Recent research (reported in 2026) describes CARLA-Air, an open-source infrastructure unifying CARLA's urban driving simulation and AirSim's multirotor flight stack within a single Unreal Engine process rather than via bridge-based co-simulation, preserving both platforms' native APIs while synchronizing up to 18 sensor modalities per simulation tick across ground and aerial platforms. This is described as addressing the synchronization and spatial-temporal consistency limitations of bridge-based co-simulation specifically for air-ground cooperative scenarios (e.g., a drone and ground robot performing a joint task). Given this is a recent research development, its maturity, adoption, and long-term support status should be verified against current project documentation before being relied upon for production V&V work.

### Fidelity Trade-offs of Domain-Specific Simulators

| Aspect | CARLA (Driving-Focused) | AirSim (Aerial-Focused) |
| --- | --- | --- |
| Primary fidelity investment | Urban scene realism, traffic/pedestrian behavior modeling | Multirotor flight dynamics, aerodynamic effects |
| Sensor emphasis | Automotive sensor suites (camera, LiDAR, radar, GNSS) | Aerial-relevant sensors (IMU, barometry, GNSS, camera/LiDAR) |
| Scenario generation strength | Scripted traffic/pedestrian interaction scenarios | Flight dynamics and control validation scenarios |
| Domain outside primary focus | Aerial dynamics generally absent or limited | Complex ground-vehicle traffic interaction generally absent or limited |

[Inference] Because each domain-specific simulator concentrates its fidelity investment on its target domain's most relevant physics and scenario types, a simulator's strength in its home domain should not be assumed to extend to adjacent or combined scenarios (e.g., assuming CARLA's traffic realism implies equally realistic aerial dynamics) without explicit verification of the specific capability in question.

### V&V Considerations for Domain-Specific Simulators

**Scenario Coverage Alignment with Domain Focus**

Verify that the simulator's scenario-generation capabilities (e.g., CARLA's traffic scenario engine) actually cover the specific hazardous or edge-case scenarios relevant to the system under test, rather than assuming general "autonomous driving simulator" capability implies coverage of every specific scenario type needed.

**Sensor Model Fidelity for the Target Domain**

Since domain-specific simulators typically invest most heavily in sensor models relevant to their target domain (e.g., CARLA's automotive sensor suite), verify that any sensor modality used outside the simulator's primary focus area has been separately validated for fidelity, rather than assuming uniform sensor fidelity across all supported sensor types.

**Cross-Domain / Multi-Agent Scenario Validation**

For systems requiring interaction between domains the simulator was not originally designed to jointly model (e.g., air-ground cooperative robotics using a ground-focused or air-focused simulator via bridge-based co-simulation), explicitly verify the synchronization and spatial-temporal consistency of the joint simulation, since bridge-based approaches can introduce timing artifacts not present in either simulator's native, single-domain operation.

**Version and Ecosystem Compatibility**

Domain-specific simulators often maintain their own versioned ecosystems of ROS bridges, scenario-execution engines, and third-party integrations (e.g., CARLA's ROS-bridge, scenario runner, and stack-specific connectors); explicitly pin and document the specific simulator version and associated tooling versions used for a validated test campaign, since compatibility between these components can be version-sensitive.

**Transfer of Validation Claims Across Domains**

A system validated extensively within a domain-specific simulator's scope (e.g., an autonomous driving perception stack validated in CARLA) should not have that validation evidence implicitly extended to claim coverage of scenarios or physical effects the simulator was not designed to represent (e.g., off-road terrain dynamics, or aerial operation if later adapted to a different platform).

### Summary

| V&V Question | Domain-Specific Simulator Contribution |
| --- | --- |
| Does the system correctly respond to domain-typical dynamic scenarios (traffic, pedestrians, flight maneuvers)? | High — directly targeted by the simulator's design |
| Does the system's sensor processing handle domain-relevant sensor characteristics correctly? | High for domain-relevant sensors — verify separately for others |
| Does the system behave correctly for cross-domain or multi-agent interactions outside the simulator's original scope? | Limited — requires explicit synchronization/fidelity verification, especially for bridge-based co-simulation |
| Does simulator-validated performance transfer to physical deployment? | Subject to the same general sim-to-real gap caveats as any simulator |

**Conclusion**

Domain-specific simulators such as CARLA and AirSim provide high-value, focused scenario and fidelity coverage for their respective domains — a strength general-purpose simulators may not match within that specific scope. However, this specialization is itself a validation boundary: fidelity and scenario-coverage claims should be understood as scoped to the simulator's designed domain, with cross-domain, bridge-based, or emerging unified simulation approaches requiring their own explicit synchronization and fidelity verification before being trusted as evidence of correctness for a combined or adjacent-domain system.

**Next Steps**

- CARLA Scenario Runner and Traffic Scenario Design for AV Validation
- AirSim Flight Dynamics Modeling and Sensor Suite Configuration
- Bridge-Based Co-Simulation Synchronization Challenges
- Emerging Unified Air-Ground Simulation Platforms
- Domain-Specific Sim-to-Real Gap Characterization for Driving and Aerial Systems