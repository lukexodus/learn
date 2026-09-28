## PLC Simulation Software and Emulators


### Overview

PLC simulation software and emulators allow control logic to be developed, tested, and debugged without a physical PLC and, in many cases, without physical field devices connected. This capability spans a spectrum from simple logic-only emulation (verifying program execution and syntax) to full virtual commissioning environments coupling emulated control logic with a physics-based simulation of the machine or process it controls, as introduced in the digital twin and virtual commissioning context.

### Categories of PLC Simulation

**Key Points**

- **Soft PLC / logic emulator**: Software that runs the actual PLC vendor's runtime engine on a standard PC rather than dedicated hardware, executing the real compiled program logic with high fidelity to actual hardware behavior, but typically without real I/O connected unless paired with additional simulation.
- **Offline program simulation (I/O simulation only)**: The engineering software itself provides a mode to force/simulate input values and observe program logic behavior (rung status, variable values) without any physical or virtual process model — useful for logic debugging but not representative of real-world timing or physical behavior.
- **Virtual commissioning (VC) with physics-based process simulation**: A separate simulation platform models the mechanical/physical behavior of the machine or process (motion, sensor triggering, material flow), exchanging virtual I/O signals with the PLC logic (running on real hardware, a soft PLC, or an emulator) in real time or near-real time, providing much higher-fidelity validation than pure logic simulation alone.
- **Hardware-in-the-Loop (HIL) simulation**: A physical PLC (real hardware) is connected to a simulation platform that emulates the field I/O and physical process behavior electronically, allowing the actual production PLC hardware to be tested against a simulated process before connecting to the real machine.

### Simulation Fidelity Spectrum

```mermaid
flowchart LR
    A["Offline Logic Simulation
Syntax + basic logic check"] --> B["Soft PLC Emulation
Real runtime, forced I/O"]
    B --> C["Virtual Commissioning
Soft PLC + physics-based process model"]
    C --> D["Hardware-in-the-Loop
Real PLC hardware + simulated I/O/process"]
```

### Vendor-Provided Simulation Tools

Most major PLC platforms offer some tier of native simulation capability integrated with their engineering software:

| Vendor Ecosystem | Typical Simulation Capability |
| --- | --- |
| Siemens (TIA Portal) | PLCSIM (soft PLC emulation for logic testing); PLCSIM Advanced (adds enhanced virtual I/O and OPC UA/API connectivity for external simulation integration) |
| Rockwell Automation | Studio 5000 Logix Emulate (soft controller emulation compatible with Logix-based programs) |
| Codesys-based platforms (multiple vendors) | Codesys Control Win / SoftMotion simulation, given Codesys' use across numerous PLC vendors' runtime environments |
| Beckhoff | TwinCAT's own runtime can operate in simulation mode on a standard PC, given TwinCAT's software-PLC-oriented architecture |

[Unverified] Exact product names, feature tiers, and licensing models change over time and across software versions; consult current vendor documentation for the specific simulation tool and version being used, since capability differences (particularly around external simulation connectivity) can materially affect suitability for a given virtual commissioning project.

### External Physics-Based Simulation Platforms

For virtual commissioning requiring realistic mechanical/physical behavior beyond what vendor logic emulators alone provide, dedicated simulation platforms model machine kinematics, sensor behavior, and material flow, then connect to the PLC (real or emulated) via a defined interface:

- **Mechanical/kinematic simulation tools**: Model physical machine components, motion, and collision behavior, often originating from or integrated with mechanical CAD/engineering software ecosystems.
- **Discrete event/material flow simulation tools**: Model the flow of discrete parts/material through a line or process, useful for line-level throughput and buffering validation rather than detailed single-machine mechanical behavior.
- **Connection to PLC logic**: Typically via OPC UA, a vendor-specific simulation API, or a shared virtual I/O mapping layer, allowing the physics simulation to both receive PLC output commands (valve/actuator states, motion commands) and feed back simulated sensor/position values to the PLC's inputs in a closed loop.
- [Unverified] Specific integration architectures and supported connectivity vary significantly by simulation platform and PLC vendor pairing; verify compatibility and integration method against both platforms' current documentation before committing to a specific toolchain for a project.

### Virtual Commissioning Signal Flow

```mermaid
flowchart TD
    subgraph ControlSide["Control Side"]
        PLC["PLC Logic - Real Hardware, Soft PLC, or Emulator"]
    end
    subgraph SimSide["Simulation Side"]
        PHYSICS["Physics-Based Process/Machine Model"]
    end

    PLC -->|"Virtual outputs: valve commands, motion setpoints"| PHYSICS
    PHYSICS -->|"Virtual inputs: simulated sensor states, position feedback"| PLC
```

### Use Cases Across the Development Lifecycle

**Key Points**

- **Logic development and debugging**: Early-stage development benefits from offline/soft-PLC simulation to catch syntax errors, logic faults, and basic sequencing issues before any hardware or physical model is involved.
- **Pre-commissioning validation**: Virtual commissioning against a physics-based model allows testing of realistic timing, sequencing, and fault-handling logic (as discussed in motion/discrete synchronization) before the physical machine exists or is available for testing.
- **Operator and maintenance training**: A sufficiently realistic simulation (potentially connected to an actual HMI) can serve as a training environment for operators and maintenance personnel without risk to physical equipment, extending the training use case introduced in digital twin applications.
- **Regression testing after program changes**: An established simulation environment allows automated or semi-automated regression testing of program logic changes against known scenarios, verifying that a modification has not introduced unintended behavior elsewhere in the program.
- **Cybersecurity and penetration testing environments**: Emulated PLC environments (soft PLCs, sometimes combined with protocol simulation) are used in security research and CTF-style training contexts to safely study PLC protocol behavior and vulnerability classes without risking a physical control system, connecting to the broader ICS security topics covered elsewhere.

### Practical Considerations and Limitations

- **Timing fidelity differences**: Soft PLC emulation running on a general-purpose PC operating system typically does not provide the same deterministic real-time guarantees as dedicated PLC hardware, meaning very timing-critical logic (particularly involving high-speed motion or precise interrupt-driven behavior) may not simulate with full fidelity to actual hardware timing.
- **I/O module and communication driver differences**: Simulated environments may not fully replicate the behavior of specific physical I/O modules or third-party communication drivers, meaning some hardware-specific faults or edge-case behaviors may not surface until actual hardware integration testing.
- **Licensing and cost of physics-based simulation platforms**: Full virtual commissioning environments combining a dedicated physics simulation platform with PLC connectivity typically represent a more significant tooling investment than basic offline logic simulation, a factor influencing which projects justify the additional setup effort.
- **Model accuracy dependency**: The value of virtual commissioning results is only as good as the physics-based model's accuracy; a poorly calibrated or oversimplified process model can give false confidence in logic that behaves differently against the real physical system.

### Example: Soft PLC Testing Workflow (Conceptual)

```plaintext
1. Develop and compile the PLC program in the vendor's engineering software as normal.
2. Launch the soft PLC/emulator runtime (e.g., a vendor-provided PLCSIM-equivalent) 
   instead of downloading to physical hardware.
3. Connect the engineering software's online/monitoring mode to the emulator runtime 
   just as it would connect to physical hardware.
4. Manually force or simulate input values via the engineering software's I/O 
   simulation table to exercise program logic paths.
5. For higher-fidelity testing, connect the emulator's exposed virtual I/O 
   (via OPC UA or the platform's simulation API) to an external physics-based 
   process model instead of manual forcing, closing the control loop realistically.
6. Iterate on logic based on observed behavior before proceeding to physical 
   hardware deployment.
```

### Common Pitfalls

- **Key Points**
  - Relying solely on offline logic simulation with manually forced I/O for validating timing-sensitive or physically-interactive logic, missing issues that only a physics-based simulation or real hardware would reveal.
  - Assuming a soft PLC's timing behavior is fully representative of dedicated hardware's real-time performance, particularly for high-speed or interrupt-driven logic.
  - Investing in a physics-based simulation model without adequate calibration/validation against real physical behavior, producing misleading virtual commissioning results.
  - Treating successful virtual commissioning as equivalent to full physical commissioning sign-off, skipping necessary physical hardware and I/O verification that only real equipment can confirm.
  - Overlooking licensing/compatibility requirements between a chosen physics-based simulation platform and the specific PLC vendor's emulator or hardware connectivity options before committing project timelines to that toolchain.

### Related Topics

- Digital Twins in Automation Systems
- Motion Control Instructions and Profiles
- Synchronizing Motion and Discrete Logic
- Common ICS Vulnerabilities and Attack Vectors
- Coordinated Multi-Axis Motion Control
- Predictive Maintenance Using PLC Data