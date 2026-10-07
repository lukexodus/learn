## History and Evolution from Fixed Automation to Cobotics


### Overview

The evolution from fixed industrial automation to collaborative robotics spans roughly seven decades and reflects a progressive relaxation of the physical and logical barriers separating humans from robotic machinery. This trajectory was driven by advances in actuator design, control theory, sensing technology, and — critically — by the maturation of safety standards that made shared human-robot workspaces technically and legally viable.

### Phase 1: Fixed Automation and the Caged Robot Era (1950s–1990s)

Industrial robotics began with rigid, high-payload manipulators designed for repetitive tasks such as spot welding, painting, and material handling. These early systems were characterized by:

- **Position-controlled, high-power actuators** with no inherent compliance — any contact with a human posed serious injury risk.
- **Mandatory physical guarding**: fences, light curtains, and interlocked cages were the default (and often only) safety strategy, formalized in early machinery safety standards.
- **Pre-programmed, non-adaptive trajectories**: robots executed fixed point-to-point paths with no perception of, or response to, dynamic changes in their environment.
- **Economics favoring large-scale, high-volume manufacturing** (notably automotive), where the capital cost of full-cell isolation was justified by production volume.

This era established the "separation" paradigm described in the coexistence/cooperation/collaboration taxonomy: robots and humans were assumed never to share physical space during operation.

### Phase 2: Early Compliance and Force-Limited Research (1990s–2000s)

Research into safer human-robot physical interaction predates commercial cobots by roughly two decades. Key developments include:

- **Series Elastic Actuators (SEA)**, introduced in robotics research in the mid-1990s, which added intentional mechanical compliance between motor and joint, enabling force control and passive shock absorption.
- **DLR (German Aerospace Center) lightweight robot arms**, developed from the late 1990s onward, which pioneered torque-sensing joints and low-mass structures explicitly for safer physical interaction — this research lineage later fed into the KUKA LBR iiwa.
- **Early impedance and admittance control research**, establishing the control-theoretic foundations later applied to commercial force-limited cobots.
- Academic and DARPA-funded programs exploring **physical human-robot interaction (pHRI)** as a distinct discipline separate from conventional industrial robotics.

During this phase, collaborative operation remained largely confined to laboratories; no commercial products or safety standards yet existed to support shared workspaces in industry.

### Phase 3: Commercialization and the Birth of "Cobots" (2008–2014)

The term "cobot" (collaborative robot) predates this commercial wave, having been coined in an academic manufacturing-engineering context in the mid-1990s to describe a passive, human-powered assistive device — notably different from today's powered collaborative arms. The modern commercial cobot category emerged later:

- **Universal Robots (Denmark)** released the UR5 in 2008, widely regarded as the first commercially successful force/power-limited robot arm marketed explicitly for deployment without full safety fencing.
- **Rethink Robotics** introduced Baxter (2012) and later Sawyer, emphasizing intuitive programming and inherent safety through series elastic actuation, targeting small and medium manufacturers.
- **KUKA** launched the LBR iiwa (2013), a torque-controlled, sensitive robot arm derived from the DLR lightweight-arm research lineage.
- This period coincided with publication of **ISO 10218-1:2011 and ISO 10218-2:2011**, the first major industrial robot safety standards to formally define collaborative operation as a distinct operating mode, establishing four initial collaborative methods: Safety-Rated Monitored Stop, Hand Guiding, Speed and Separation Monitoring, and Power and Force Limiting.

### Phase 4: Standardization and Market Maturation (2014–2020)

- **ISO/TS 15066:2016**, a technical specification supplementing ISO 10218, provided the first detailed biomechanical guidance — quantitative pressure and force thresholds by body region — for implementing Power and Force Limiting in practice. This filled a critical gap: earlier standards mandated collaborative safety but offered no concrete numerical basis for validating it.
- Major industrial robot manufacturers (**ABB, FANUC, Yaskawa**) entered the collaborative segment (ABB YuMi, FANUC CR series), signaling mainstream industrial acceptance rather than niche adoption.
- Growth of **mobile manipulation**, combining collaborative arms with autonomous mobile robots (AMRs), extended cobot deployment beyond fixed cells.
- Proliferation of **low-code/no-code programming interfaces** and lead-through (hand-guided) teaching lowered the integration barrier for small and medium enterprises lacking dedicated robotics engineering staff.

### Phase 5: Integration, AI, and Sensing Convergence (2020–2025)

- Convergence of **depth sensing, 3D vision, and machine learning** enabled robots to perceive and react to unstructured human presence rather than relying solely on pre-mapped safety zones.
- Growth of **Speed and Separation Monitoring (SSM)** using LiDAR and vision-based human tracking, allowing dynamic (rather than static) safety zones that shrink or expand based on relative human-robot velocity.
- Emergence of **imitation learning and reinforcement learning** for skill acquisition, reducing dependence on manual trajectory programming.
- Early exploration of **vision-language-action models** and general-purpose robot policies, foreshadowing a shift from task-specific programming toward instructable, adaptable collaborative behavior.

### Phase 6: Standards Consolidation and Physical AI (2025–present)

- **ISO 10218-1:2025 and ISO 10218-2:2025** represent a substantial revision consolidating collaborative requirements that were previously split across the base standard and ISO/TS 15066, integrating biomechanical limit guidance more directly into the primary safety standard rather than a separate technical specification.
- [Inference] The industry has increasingly framed this period as the convergence of "Physical AI" — foundation models trained across robot embodiments — with collaborative hardware, extending beyond fixed-arm cobots toward humanoid and dual-arm platforms positioned as general-purpose collaborative co-workers.
- Continued growth in **cross-embodiment robot foundation models**, intended to generalize learned manipulation skills across different robot hardware without full retraining.

### Timeline Summary

```mermaid
timeline
    title Evolution from Fixed Automation to Cobotics
    1950s-1990s : Fixed automation, caged robots, position control only
    Mid-1990s : Series Elastic Actuators research; term "cobot" coined (passive assist devices)
    Late 1990s : DLR lightweight arm research (torque-sensing joints)
    2008 : Universal Robots UR5 - first commercial force-limited cobot
    2011 : ISO 10218-1/-2:2011 defines collaborative operation modes
    2012-2013 : Rethink Robotics Baxter/Sawyer, KUKA LBR iiwa launched
    2016 : ISO/TS 15066 - biomechanical force/pressure limits published
    2014-2020 : ABB, FANUC, Yaskawa enter cobot market; mobile manipulation grows
    2020-2025 : Vision-based SSM, imitation learning, early VLA models
    2025 : ISO 10218-1/-2:2025 consolidates collaborative requirements
    2025-present : Physical AI, humanoid cobots, cross-embodiment foundation models
```

### Key Points

- The shift from fixed to collaborative automation was enabled jointly by **hardware innovation** (compliant actuation, torque sensing) and **standards development** (ISO 10218, ISO/TS 15066), neither of which alone would have enabled safe commercial deployment.
- The term "cobot" has shifted meaning over time — from a 1990s passive, human-powered assistive mechanism to today's powered, sensor-rich, force-limited robot arm.
- Standards evolution has trended toward **consolidation**: separate technical specifications (like ISO/TS 15066) have progressively been folded into primary safety standards (ISO 10218:2025) as collaborative operation became mainstream rather than exceptional.
- Recent evolution extends collaboration beyond fixed-base arms toward **mobile and humanoid platforms**, reflecting a broader trend of embodied AI convergence.

### Related Topics

- Defining Human-Robot Collaboration versus Coexistence and Cooperation
- ISO 10218-1:2025 and ISO 10218-2:2025 Overview
- Transition from ISO/TS 15066:2016 to Integrated Collaborative Requirements
- Series Elastic Actuators and Variable Stiffness Actuation
- Industrial Drivers for Cobotics Adoption
- Humanoid versus Traditional Cobot Form Factors