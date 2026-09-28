## Energy Harvesting and Untethered Soft Actuation


### Overview

Energy harvesting and untethered soft actuation addresses the challenge of powering soft robotic end-effectors and grippers without a physical tether — a cable or hose connecting the end-effector to an external power supply, compressor, or control system. Untethered became a fundamental keyword in the mobile robotics area, representing one of the most challenging bottlenecks in the development of the field, since removing the tether is essential for genuinely mobile, remote, or miniaturized gripping applications but conflicts directly with soft actuation's typical reliance on continuously supplied pneumatic pressure or electrical power. This domain sits at the intersection of soft robotics, materials science, and power electronics, and remains substantially more research-oriented than the established industrial tooling categories discussed elsewhere in this material.

### Key Points

- **Two fundamental approaches to eliminating tethers**: Loading the power supply and transduction elements onto the robot itself (onboard batteries, compressors, or fuel), or harvesting energy directly from the external environment during operation, each carrying distinct trade-offs rather than one being universally superior.
- **Miniaturization conflict**: Electrical power supplies and transduction components cannot be easily scaled down due to technological limitations, which forces a size increase in the robot when conventional onboard batteries and motors are used — a central tension for any untethered soft gripper intended to operate at small scale.
- **Soft robotics' distinctive energy bottleneck**: Soft robots are generally regarded as safer, more adaptable, and more efficient in unstructured environments than rigid robots, but the problem of energy "provision" is one of the bottlenecks in the development of soft robots specifically, since soft actuation technologies (particularly pneumatic types) have historically depended on external compressors or pressure sources incompatible with true tetherless operation.
- **Current field status**: Untethered solutions remain comparatively rare within soft robotics specifically, despite being an active and growing research area, indicating this is a domain still working toward practical maturity rather than one with widely deployed industrial solutions.

### Onboard Power Approaches

**Miniaturized batteries and compressors**: The most direct approach to untethering a soft gripper is placing a power source and any necessary transduction hardware (such as a small air compressor for pneumatic actuators) directly onto the robot or gripper itself. One documented patent describes a load-bearing soft robot including pneumatically responsive actuators paired with an electrically powered air compressor and an onboard power source, housed together with the actuators rather than requiring an external pressure line. [Inference] This approach generally offers more straightforward, predictable power availability compared to environmental energy harvesting, since it does not depend on ambient conditions providing sufficient harvestable energy, but it directly inherits the size, weight, and limited operating-duration trade-offs common to any battery- and compressor-powered mobile system.

**Chemical/fuel-powered actuation**: As an alternative to electrical power supplies that resist miniaturization, some researchers have proposed the direct use of chemical energy to obtain mechanical actuation, motivated specifically by the fact that electrical components do not scale down as favorably as chemical reaction-based actuation mechanisms at very small scales. Fuel-powered soft actuators are characterized by high power densities, enabling robots to operate effectively in long-distance or miniaturized environments where conventional battery-electric approaches face size or endurance limitations, representing a comprehensively reviewed and actively developing actuation strategy rather than a single settled technique.

### Environmental Energy Harvesting Approaches

**Electrohydrodynamic (EHD) actuation**: Electrohydrodynamics refers to the direct conversion of electrical energy into mechanical energy of a fluid, and has been explored specifically as an actuation and energy-harvesting mechanism for untethered robots. One demonstrated implementation uses mobile electrodes to harvest energy from an external electric field, powering a millimeter-scale untethered robot designed as an inverted sail-boat generating thrust on a sail submerged in liquid, with the robot's motion experimentally confirmed to be driven by the applied field rather than by thermal fluctuations alone. Related work has specifically pursued low-voltage activation of electrohydrodynamic actuation for untethered robot positioning systems, explicitly targeting energy-saving operation as a design goal alongside the core untethering objective, indicating that reducing the voltage or field strength required for effective actuation is itself an active area of refinement within EHD-based approaches.

**Triboelectric nanogenerators (TENG)**: Environmental mechanical energy collection using triboelectric nanogenerator technology has been identified as a research focus specifically for enabling self-power actuation of soft robots, converting ambient mechanical energy (such as motion, vibration, or contact) directly into usable electrical energy for the robot's own actuation needs, rather than requiring that energy be supplied from an onboard battery or external source.

**Wireless energy transfer**: Beyond harvesting ambient environmental energy, some untethered soft robotic research has explored alignment-tolerant wireless energy transfer as a means of delivering power to a robot without a physical tether, alongside related work in battery-less sensing and untethered magnetic or photothermal actuation — approaches that externally supply energy to the robot through a field (electromagnetic, magnetic, or optical) rather than the robot generating or storing its own power onboard.

```mermaid
flowchart TD
    A[Untethered Soft Actuation Strategy] --> B{Power Source Location}
    B -->|Onboard| C[Miniaturized Battery + Compressor]
    B -->|Onboard| D[Chemical/Fuel-Powered Actuation]
    B -->|External/Harvested| E[Electrohydrodynamic Field Harvesting]
    B -->|External/Harvested| F[Triboelectric Ambient Energy Harvesting]
    B -->|External/Harvested| G[Wireless Energy Transfer - magnetic/photothermal]
    C --> H[Size/Weight vs. Power Availability Trade-off]
    D --> H
    E --> I[Dependent on Ambient Field/Energy Availability]
    F --> I
    G --> I
```

### Pneumatic System Efficiency Improvements

Beyond eliminating the tether entirely, a related and complementary research direction focuses on improving the energy efficiency of gas-driven soft actuation systems themselves, reducing the power burden that any onboard or harvested power source must meet:

- **Internal Exhaust Air Recirculation (IEAR)**: An approach analyzed for its advantages in exhaust gas energy consumption and reuse specifically within gas-driven soft robot actuation systems, aiming to recover and reuse pressurized air that would otherwise be vented and wasted after actuating a pneumatic soft actuator.
- **Bidirectional pneumatic actuators**: Actuator designs capable of using pressurized gas for both actuation directions (rather than requiring a return spring or passive recovery for the reverse stroke), improving overall energy utilization efficiency within the pneumatic system.
- **Intelligent energy management systems**: Energy management approaches based on "mechanical intelligence" or adaptive algorithms have been outlined as a method for optimizing how a soft robot's limited onboard or harvested energy budget is allocated across its actuation needs over time, rather than treating energy supply and actuation demand as independently managed systems.

### Persistent Field Limitations

Current research explicitly identifies several shortcomings that continue to limit practical deployment of untethered soft actuation:

- **Energy density**: Soft robots continue to face limitations in the amount of usable energy that can be stored or harvested relative to the actuator's power requirements, directly constraining operating duration or achievable force/speed for genuinely untethered designs.
- **Integration challenges**: Combining power generation, storage or harvesting, and the soft actuation mechanism itself into a single compact, functional system remains a significant engineering challenge distinct from any single component's individual performance.
- **Environmental adaptability**: Harvesting-based approaches in particular depend on the specific ambient conditions (electric fields, mechanical vibration, available light or heat for photothermal approaches) being present and sufficient at the deployment location, meaning environmental energy harvesting strategies are generally more context-dependent than onboard power approaches.

If the problems of energy integration, intelligent energy scheduling, and system integration can be solved, the long-term autonomous operation of soft robots in complex environments could be realized — framing these as the key remaining barriers between current research-stage demonstrations and genuinely practical, long-duration untethered soft actuation deployment.

### Relevance to End-Effector and Gripper Applications

[Inference] While much of the documented research in this specific area has focused on small-scale mobile robot platforms (swimming or positioning robots) rather than gripper end-effectors specifically, the underlying actuation and power-supply challenges directly apply to untethered soft grippers as well, since a soft gripper mounted on a mobile platform or operating in a remote, cable-inaccessible location faces the same fundamental tension between soft actuation's typical pneumatic or electrical power dependence and the practical need to eliminate a physical tether. The specific application to gripping and manipulation tasks, as opposed to locomotion, was not extensively detailed in currently available research, suggesting this represents an area where locomotion-focused untethering research may need further adaptation before yielding mature gripper-specific solutions.

### Common Pitfalls

- **Assuming environmental energy harvesting is universally applicable regardless of deployment context**, when harvesting approaches such as electrohydrodynamic field-based actuation or triboelectric ambient energy collection depend on specific environmental conditions (electric fields, mechanical vibration sources) being reliably present, which may not hold across all intended deployment environments.
- **Treating onboard battery/compressor miniaturization as a solved problem**, when electrical power supply and transduction components continue to face fundamental scaling limitations that constrain how small an untethered pneumatic soft gripper can practically be made using conventional onboard electrical approaches.
- **Overlooking pneumatic system efficiency improvements as a complementary strategy**, focusing solely on the power source question (onboard versus harvested) while neglecting that techniques such as exhaust air recirculation and bidirectional actuator design can meaningfully reduce the total energy budget the power source must supply in the first place.
- **Generalizing locomotion-focused untethering research directly to gripping applications**, given that much of the current published research explores swimming, positioning, or mobile platform untethering rather than gripper-specific end-effector power supply, meaning direct applicability to a specific grasping task should be verified rather than assumed.
- **Underestimating the current research-stage maturity of this field**, given that multiple approaches (EHD actuation, TENG harvesting, fuel-powered actuation) remain active areas of ongoing academic development rather than established, field-proven industrial solutions, meaning deployment timelines and reliability expectations should be calibrated accordingly.

### Related Topics

- Self-healing and adaptive smart-material grippers
- Bio-hybrid and living-material actuators
- Agricultural and produce-handling end-effectors
- Multi-arm and swarm-coordinated tooling
- Reliability, cost, and manufacturability challenges at scale