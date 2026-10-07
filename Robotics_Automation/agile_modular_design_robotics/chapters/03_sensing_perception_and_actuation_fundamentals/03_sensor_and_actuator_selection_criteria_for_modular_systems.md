## Sensor and Actuator Selection Criteria for Modular Systems


### Overview

Modular robotic systems assemble independent, interchangeable units (joints, links, end-effectors) into larger machines. Selecting sensors and actuators for such systems requires optimizing not only for individual component performance but for interface compatibility, interchangeability, and predictable behavior when modules are recombined in different configurations. This differs from monolithic robot design, where components can be tightly co-optimized for a single fixed morphology.

### Core Selection Dimensions

#### 1. Interface Standardization

- **Mechanical interface**: Consistent bolt patterns, shaft diameters, and coupling geometries across modules so any actuator module can physically mate with any adjacent link or joint module
- **Electrical interface**: Shared connector standard for power delivery and signal/communication lines (e.g., a common voltage bus and a serial or CAN-based communication bus)
- **Communication protocol**: A uniform bus protocol (CAN bus, RS-485, EtherCAT) allows a controller to address any module without module-specific driver code, provided all modules expose the same command/telemetry schema

#### 2. Electrical and Power Compatibility

- Operating voltage and peak/continuous current draw must fall within the shared power bus specification
- Actuators with regenerative braking (common in BLDC-driven joints) can inject current back into the bus; the power system must tolerate or dissipate this
- Sensors with analog outputs need compatible reference voltages and noise immunity relative to the shared power rail; digital/bus-based sensors avoid analog compatibility issues entirely

#### 3. Mechanical Form Factor and Mass Budget

- Actuator mass and volume must fit within the module's kinematic envelope without exceeding the payload budget of upstream joints (a heavier distal actuator increases torque demand on every proximal joint)
- $\tau_{proximal} \propto \sum m_i \cdot d_i$, where $m_i$ is the mass of each distal module and $d_i$ its moment arm — this compounding effect makes distal actuator mass disproportionately costly in serial chains (e.g., robotic arms)

#### 4. Performance Envelope Matching

For actuators:

- Torque/force density (Nm/kg or N/kg)
- Speed range and required bandwidth for the control loop
- Backdrivability, relevant for compliant or force-controlled interaction
- Duty cycle and thermal limits, since a module reused across tasks may see a different load profile than it was originally sized for

For sensors:

- Resolution and accuracy required by the control or perception task
- Sampling rate versus the control loop's required bandwidth
- Range (e.g., a force sensor rated below the actuator's maximum output will saturate or be damaged)

#### 5. Fault Isolation and Redundancy

- A module should fail in a way that is detectable and does not silently corrupt the shared bus (e.g., a stuck sensor should be identifiable via heartbeat/timeout rather than returning a plausible-looking stale value)
- Selection should favor components with built-in self-diagnostics (encoder fault flags, motor driver overcurrent/overtemperature reporting) that can be queried over the same standardized bus

#### 6. Calibration and Interchangeability

- Sensors should either require no per-unit calibration or store their calibration parameters onboard (e.g., in local EEPROM) so that swapping a module does not require re-calibrating the whole system
- Actuator units with integrated encoders and closed-loop control (smart servos/actuators) reduce integration variance versus bare motors requiring external tuning per install

#### 7. Software/Firmware Abstraction

- A hardware abstraction layer (HAL) should expose a common command interface (e.g., `setPosition()`, `setTorque()`, `readForce()`) regardless of the underlying actuator or sensor technology
- This allows heterogeneous actuator types (electric, pneumatic) to be swapped without changing higher-level motion planning or control code, provided each module's driver implements the shared interface

### Selection Criteria Matrix

| Criterion | Actuator Considerations | Sensor Considerations |
| --- | --- | --- |
| Interface | Mechanical coupling, power bus voltage | Connector type, communication protocol |
| Performance | Torque/speed envelope, backdrivability | Resolution, sampling rate, range |
| Mass/Volume | Payload compounding in serial chains | Minimal added mass near distal ends |
| Thermal/Power | Duty cycle, peak vs. continuous rating | Power draw, self-heating effects on accuracy |
| Fault Behavior | Overcurrent/overtemp reporting | Timeout/heartbeat, stale-data detection |
| Calibration | Onboard closed-loop control preferred | Onboard calibration storage preferred |

### Selection Process Flow (svg_diagram)

```mermaid
flowchart TD
    A[Define Task/Module Requirements] --> B[Determine Torque/Force and Sensing Needs]
    B --> C{Fits Standard Interface?}
    C -- No --> D[Reject or Design Adapter]
    C -- Yes --> E{Meets Power Budget?}
    E -- No --> D
    E -- Yes --> F{Mass Within Payload Chain Limit?}
    F -- No --> D
    F -- Yes --> G{Supports Fault Reporting?}
    G -- No --> H[Flag as Lower-Reliability Option]
    G -- Yes --> I[Approve Module for Integration]
    H --> I
```

**Example**

```plaintext
Candidate joint actuator: Smart BLDC servo, 12 Nm continuous, 24V bus
System bus: 24V, CAN 2.0B, max 10A per node
Actuator peak draw: 8A -> within bus limit
Mechanical interface: 42mm bolt circle -> matches module standard
Decision: Approved for integration
```

#### Key Points

- Selection in modular systems optimizes for system-level compatibility, not just standalone component specs
- Distal mass and payload compounding in serial-chain robots (e.g., arms) make actuator mass a disproportionately important criterion
- Standardized communication buses and self-diagnostic reporting are what make hot-swapping and fault isolation practical
- Onboard calibration and closed-loop control reduce integration effort when modules are recombined into new configurations

**Next Steps**

- Modular communication bus design: CAN bus, EtherCAT, and daisy-chained serial buses
- Hardware abstraction layers and driver architecture for heterogeneous modules
- Thermal management and duty-cycle derating in reused actuator modules
- Fault detection, isolation, and hot-swap protocols in modular robotics
- Kinematic chain payload analysis and proximal/distal mass optimization