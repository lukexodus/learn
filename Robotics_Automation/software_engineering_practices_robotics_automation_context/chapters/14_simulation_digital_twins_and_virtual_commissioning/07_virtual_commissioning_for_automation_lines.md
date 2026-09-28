## Virtual Commissioning for Automation Lines


### Overview

Virtual commissioning (VC) is the practice of validating the control software, mechanical layout, and process logic of an automation line against a virtual 3D/physics model of the plant before the physical line is built or before software is deployed to real hardware. It sits at the intersection of digital twin technology and Hardware/Software-in-the-Loop testing, extending those single-controller validation techniques to an entire production line: multiple PLCs, robots, conveyors, sensors, and safety systems operating together.

The goal is to shift commissioning effort — traditionally done on the shop floor with real equipment, real downtime risk, and real safety exposure — into a simulation environment where errors are cheap and iteration is fast.

### Key Points

- VC validates **control logic against a virtual plant**, not just individual components; the unit under test is typically an entire PLC program, robot cell, or line controller, not a single control loop.
- Two dominant modes exist: **SAT-style VC** (Software-in-the-Loop, validating a *virtual* controller against the virtual plant) and **HAT-style VC** (Hardware-in-the-Loop, validating the *real* PLC/controller hardware against the virtual plant) — mirroring the SIL/HIL distinction but applied at line scale.
- The virtual plant model must capture **kinematics, collision geometry, sensor logic (photoeyes, limit switches, proximity sensors), and cycle timing** with enough fidelity that PLC logic behaves identically to how it would on the real line.
- VC is a core practice within **Industry 4.0 / digital twin** initiatives and is closely tied to the broader manufacturing simulation ecosystem (discrete event simulation, robot cell simulation, PLC simulation).

### Virtual Commissioning vs. Related Techniques

| Technique | Scope | Controller | Plant | Typical Fidelity Goal |
| --- | --- | --- | --- | --- |
| SIL (component-level) | Single control loop | Software model | Software model | Algorithmic correctness |
| HIL (component-level) | Single controller | Real hardware | Real-time simulator | Timing + electrical fault behavior |
| Virtual Commissioning (SAT) | Full automation line | Virtual PLC/software controller | 3D physics + logic model of line | Sequence logic, interlocks, cycle time |
| Virtual Commissioning (HAT) | Full automation line | Real PLC hardware | 3D physics + logic model of line | Same as SAT plus real I/O timing and hardware-specific behavior |
| Physical commissioning | Full automation line | Real PLC hardware | Real physical line | Ground truth |

**HAT** (Hardware-Assisted Testing) here refers to connecting the real PLC to the virtual plant model via real fieldbus I/O (Profinet, EtherCAT, OPC UA) — functionally the HIL pattern applied at the scale of an entire production cell or line rather than a single embedded controller.

### Reference Architecture

```mermaid
flowchart TB
    subgraph ControlLayer["Control Layer"]
        PLC["PLC / Line Controller
(virtual in SAT mode,
real hardware in HAT mode)"]
        HMI["HMI / SCADA"]
        SAFETY["Safety PLC
(interlocks, E-stops)"]
    end

    subgraph CommLayer["Communication Layer"]
        FIELDBUS["Fieldbus / Industrial Ethernet
(Profinet, EtherCAT, OPC UA)"]
    end

    subgraph VirtualPlant["Virtual Plant Model"]
        KIN["Kinematic & Collision Model
(robots, conveyors, actuators)"]
        SENSORS["Virtual Sensor Model
(photoeyes, limit switches,
proximity, vision)"]
        PHYSICS["Physics Engine
(rigid body, contact, motion)"]
        LOGIC["Discrete Event / Process Logic
(part flow, cycle timing)"]
        KIN <--> PHYSICS
        SENSORS --> LOGIC
        PHYSICS --> SENSORS
    end

    PLC <--> FIELDBUS
    HMI --> FIELDBUS
    SAFETY <--> FIELDBUS
    FIELDBUS <--> VirtualPlant
```

### Core Components

1. **Mechanical / kinematic model**: 3D CAD-derived representation of robots, conveyors, fixtures, and end effectors with correct joint limits, degrees of freedom, and collision geometry, imported from CAD tools and typically simplified (decimated meshes, primitive collision volumes) for real-time physics performance.
2. **Physics engine**: Simulates rigid-body dynamics, contact/collision response, and gravity so that part transport, gripping, and mechanical interference can be validated — commonly built on engines such as those underlying Gazebo, NVIDIA Isaac Sim, Vortex Studio, or vendor tools like Siemens Process Simulate and Rockwell Emulate3D.
3. **Sensor emulation layer**: Virtual equivalents of photoeyes, limit switches, proximity sensors, barcode/vision systems, and safety light curtains that fire based on the physics state, feeding the same signal types (discrete I/O, analog, or fieldbus telegrams) the real PLC expects.
4. **Fieldbus/communication bridge**: Middleware that exposes the virtual plant's I/O over the same industrial protocol the real controller uses (Profinet, EtherCAT, OPC UA, Modbus TCP), so PLC code requires no modification when moved from simulation to the real line — this bridge is the single most important integration point for HAT-style VC.
5. **Discrete event / process logic layer**: Higher-level simulation of part flow, buffering, and takt time, often modeled separately from rigid-body physics for computational efficiency, used to validate line balancing and throughput assumptions.

### Typical Workflow

```mermaid
flowchart LR
    A["1. Import mechanical layout
from CAD/line design"] --> B["2. Build kinematic +
collision model"]
    B --> C["3. Define virtual sensors
and signal mapping"]
    C --> D["4. Bridge virtual I/O to
fieldbus protocol"]
    D --> E["5. Connect PLC
(virtual: SAT / real: HAT)"]
    E --> F["6. Validate sequence logic,
interlocks, cycle time"]
    F --> G{"Defects found?"}
    G -- "Yes" --> H["Fix PLC logic or
mechanical layout"]
    H --> E
    G -- "No" --> I["Proceed to
physical commissioning"]
```

### Example: Signal Mapping for a Pick-and-Place Cell

A minimal virtual-to-real signal mapping table, the kind of artifact typically produced when bridging a virtual plant to a real PLC over Profinet:

| PLC Signal | Direction | Virtual Source/Sink | Type |
| --- | --- | --- | --- |
| `Conveyor1_PartPresent` | PLC input | Virtual photoeye at conveyor position 1.2m | Boolean |
| `Robot1_AtHomePos` | PLC input | Virtual joint-position comparator | Boolean |
| `Gripper_Cmd_Close` | PLC output | Virtual gripper actuator | Boolean |
| `Conveyor1_Speed_Cmd` | PLC output | Virtual conveyor belt motor model | Analog (0–100%) |
| `SafetyCurtain1_OK` | PLC input | Virtual light curtain collision zone | Boolean (safety) |

Pseudocode illustrating how a virtual sensor is derived from physics state and exposed over a fieldbus bridge:

```python
# Virtual photoeye sensor, evaluated each physics tick
class VirtualPhotoeye:
    def __init__(self, position, beam_axis, physics_world):
        self.position = position
        self.beam_axis = beam_axis
        self.world = physics_world

    def evaluate(self):
        # Raycast against the physics scene along the beam axis
        hit = self.world.raycast(self.position, self.beam_axis, max_distance=0.05)
        return hit is not None  # True = beam broken = part present

# Fieldbus bridge: exposes virtual signal as a Profinet input byte
def update_fieldbus_inputs(profinet_stack, photoeye: VirtualPhotoeye):
    part_present = photoeye.evaluate()
    profinet_stack.set_input_bit(address="I0.0", value=part_present)
```

In HAT mode, `profinet_stack` communicates with the real physical PLC over an actual Profinet network; in SAT mode, the same signal instead feeds a soft-PLC or PLC simulation engine running on the same host.

### Validation Targets

Virtual commissioning is typically used to validate:

- **Sequence and interlock logic**: correct ordering of PLC steps, correct handling of safety interlocks and E-stops, and absence of deadlocks in the state machine governing the line.
- **Mechanical collision and reachability**: whether robot end-effectors can physically reach required poses without colliding with fixtures, conveyors, or other robots — particularly important in multi-robot cells with shared workspace.
- **Cycle time and throughput**: whether the line meets its designed takt time under the process logic model, including a buffer and starvation/blocking analysis for conveyors and buffers.
- **I/O and timing correctness**: whether the real PLC's scan cycle and communication timing produce correct behavior when driven by realistic sensor signal timing rather than idealized instantaneous signals.
- **Recipe and changeover logic**: for lines producing multiple part variants, whether changeover sequences and recipe-driven parameter changes behave correctly across all variants without physical trial and error.

[Inference] The relative emphasis placed on each validation target varies substantially by industry and line type — high-mix low-volume lines tend to prioritize changeover/recipe validation, while high-volume single-product lines tend to prioritize cycle time and throughput validation.

### Benefits and Limitations

**Key Points (Benefits)**

- Commissioning defects are found before physical installation, avoiding costly on-site debugging and line downtime.
- Multiple engineering disciplines (mechanical, electrical, controls, safety) can validate against a shared model concurrently rather than sequentially.
- Enables reuse of the same PLC code and communication configuration across virtual and physical stages when the fieldbus bridge is implemented correctly, reducing "simulation-only" throwaway logic.
- Supports what-if analysis (line rebalancing, layout changes, robot reach studies) at near-zero marginal cost compared to physical reconfiguration.

**Limitations**

- Physics engine fidelity is a persistent constraint: friction, part flexibility, and non-rigid material behavior (fabrics, cables, deformable packaging) are difficult to simulate with the accuracy needed to fully replace physical testing.
- [Unverified] The degree to which any particular commercial VC toolchain achieves "bit-identical" PLC code reuse between virtual and physical stages depends heavily on vendor-specific fieldbus bridge implementation and PLC programming discipline; behavior may vary by product and version.
- Building and maintaining an accurate virtual plant model requires ongoing synchronization with the real line's as-built state, which can drift over the line's lifecycle if not treated as a maintained digital twin artifact.

### Common Tooling in Practice

- **Siemens Process Simulate / Tecnomatix**: Widely used for robot cell simulation and virtual commissioning in automotive and heavy manufacturing.
- **Rockwell Automation Emulate3D**: PLC-centric virtual commissioning with tight integration to Studio 5000/RSLogix control code.
- **Visual Components**: 3D factory simulation with PLC connectivity for line-level VC.
- **NVIDIA Isaac Sim / Omniverse**: Increasingly used for physics-rich robot cell and line simulation with OPC UA connectivity, particularly in newer Industry 4.0 deployments.
- **CODESYS SoftMotion / Simulation**: Soft-PLC simulation used in SAT-style virtual commissioning workflows.

### Conclusion

Virtual commissioning extends the SIL/HIL validation pattern from a single controller to an entire automation line, using a physics-based virtual plant to validate sequence logic, collision-free motion, cycle time, and interlock behavior before physical installation. Its effectiveness depends heavily on the fidelity of the virtual plant model and the integrity of the fieldbus bridge connecting virtual or real controllers to that model — treating the virtual plant as a continuously maintained digital twin, rather than a one-time pre-installation artifact, is what allows the same validation infrastructure to keep delivering value after the line goes live.

**Related Topics**

- Digital twin lifecycle management for production lines
- Discrete event simulation for line balancing and throughput analysis
- OPC UA as a unifying fieldbus abstraction for virtual/real controller interchangeability
- Robot cell collision and reachability analysis
- PLC code reuse strategies across SAT and HAT commissioning stages
- Safety-rated I/O simulation and functional safety validation in virtual environments