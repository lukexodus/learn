## Hardware-in-the-Loop (HIL) Test Rig Design

### Definition and Purpose

A Hardware-in-the-Loop (HIL) test rig is the physical and real-time computational system that allows an actual embedded controller (the Electronic Control Unit, ECU, or robot controller) to run unmodified, in real time, against a simulated plant/environment rather than the real physical system. The rig replaces the physical mechanical, electrical, or robotic system with a real-time simulation that produces the correct electrical signals (analog voltages, digital pulses, communication bus frames) that the controller expects, and consumes the controller's real output signals as if it were the real actuator/plant.

Unlike Processor-in-the-Loop (PIL) testing — where target code runs against a host-based, non-real-time plant model over a debug/serial link — HIL rig design must address genuine real-time execution, electrical signal fidelity, and I/O interfacing so that the controller under test cannot distinguish the simulated plant from the real one at its physical interface boundary.

### Core Architectural Components

```mermaid
flowchart LR
    subgraph DUT["Device Under Test (svg_diagram)"]
        ECU["ECU / Robot Controller<br/>(production hardware + firmware)"]
    end
    subgraph RTSIM["Real-Time Simulation Target (svg_diagram)"]
        RTOS["Real-Time OS / Deterministic Executive"]
        PLANTMODEL["Plant & Environment Model<br/>(dynamics, sensors, faults)"]
    end
    subgraph IOLAYER["I/O Interface Layer (svg_diagram)"]
        DAC["DAC / Analog Output"]
        ADC["ADC / Analog Input"]
        DIO["Digital I/O, PWM"]
        BUS["Bus Interfaces<br/>(CAN, LIN, EtherCAT, SPI)"]
        FAULT["Fault Insertion Unit"]
    end
    subgraph HOST["Host Workstation (svg_diagram)"]
        IDE["Test Automation & Supervisory Software"]
    end

    IDE -->|"deploy model, configure tests"| RTOS
    RTOS --> PLANTMODEL
    PLANTMODEL --> DAC
    PLANTMODEL --> DIO
    PLANTMODEL --> BUS
    DAC -->|"sensor signal emulation"| ECU
    DIO -->|"digital/PWM signals"| ECU
    BUS -->|"bus messages"| ECU
    ECU -->|"actuator commands"| ADC
    ECU -->|"actuator commands"| DIO
    ECU -->|"bus messages"| BUS
    ADC --> PLANTMODEL
    FAULT -.->|"inject opens/shorts/noise"| IOLAYER
    IDE -->|"monitor, log, orchestrate"| RTOS
```

The rig comprises four principal subsystems:

1. **Device Under Test (DUT) interface:** Physical mounting, connectors, wiring harnesses, and power supply for the actual ECU or robot controller, replicating the production electrical environment.
2. **Real-time simulation target:** A deterministic real-time computing platform (dedicated real-time OS hardware, FPGA, or real-time-patched Linux) executing the plant/environment model at a fixed cycle rate synchronized to the controller's expected I/O update rate.
3. **I/O interface layer:** Signal conditioning and conversion hardware (DACs, ADCs, digital I/O, PWM generation/capture, communication bus controllers) that translates between the plant model's numerical signals and the electrical signals the DUT physically expects.
4. **Host supervisory system:** A non-real-time workstation used for test authoring, model deployment, test-case orchestration, data logging, and results analysis; it is decoupled from the real-time loop itself.

### Key Design Requirements

- **Real-time determinism:** The plant model execution and I/O update must complete within the controller's expected sample period with bounded jitter; overruns can produce false failures or mask real defects. A deterministic real-time OS/executive (not a general-purpose OS scheduler) is required for the simulation core.
- **Electrical signal fidelity:** Output signal ranges, impedances, and timing characteristics (voltage levels, current sourcing/sinking capability, PWM resolution) must match what real sensors/actuators would produce, since the DUT's own signal-conditioning circuitry is part of what is being validated.
- **I/O channel count and type matching:** The rig must provide sufficient analog, digital, and bus channels to represent every sensor and actuator interface on the DUT, matched in electrical type (voltage vs. current loop, single-ended vs. differential) and sample rate.
- **Bus network emulation:** For controllers integrated via CAN, CAN-FD, LIN, EtherCAT, or automotive/industrial Ethernet, the rig must emulate the full node network the controller expects to see (other ECUs' messages, network management frames, diagnostic sessions), not just the plant physics.
- **Fault insertion capability:** A Fault Insertion Unit (FIU) — typically a relay/switch matrix — enables injection of wiring faults (open circuit, short-to-ground, short-to-supply, cross-wire shorts) directly at the electrical interface, which is difficult or unsafe to reproduce on a real plant.
- **Traceable timing synchronization:** All I/O boards, the real-time core, and (where used) FPGA-based fast-loop elements must share a common timing reference to maintain signal coherence across subsystems.
- **Safety and interlocks:** Since real power electronics and, in robotics, real actuator drive stages may be present, the rig requires emergency-stop circuitry and interlocks independent of the software under test.

### Real-Time Execution Loop Timing

The fundamental HIL constraint is that one full simulation step — reading DUT outputs, computing the plant model, and updating DUT inputs — must complete within the fixed real-time budget $T_{step}$:

$$T_{compute} + T_{IO} \leq T_{step}$$

For fast electrical/control loops (e.g., motor current control, often in the tens-of-microseconds range), the plant model is frequently partitioned across a real-time OS core (for slower/complex dynamics) and an FPGA (for the fastest inner loops, such as motor electrical models or power-electronics switching behavior), since FPGA logic can achieve sub-microsecond deterministic update rates that a software RTOS loop cannot guarantee.

### Plant Model Fidelity Tiers

| Tier | Typical Content | Typical Update Rate |
| --- | --- | --- |
| Slow dynamics | Vehicle/robot rigid-body motion, thermal models, kinematics | 1–10 ms |
| Fast electrical/mechanical | Motor electrical dynamics, sensor signal generation, actuator response | 10–100 µs |
| Switching/power electronics | PWM-level inverter/converter switching behavior | Sub-microsecond (FPGA-resident) |

[Inference] Rig designers generally allocate the fastest, most timing-critical dynamics to FPGA fabric specifically because software-based real-time loops, even on dedicated RTOS hardware, typically cannot guarantee the sub-microsecond determinism that power-electronics switching models require.

### Example: I/O Channel Mapping Table (Robotics Joint Controller HIL Rig)

| DUT Signal | Direction (DUT→Rig / Rig→DUT) | Rig Interface | Plant Model Source |
| --- | --- | --- | --- |
| Motor phase current sense (×3) | DUT→Rig | Analog input, ±10 V, 16-bit ADC | Motor electrical model |
| Encoder A/B/Z quadrature | Rig→DUT | Digital output, differential RS-422 | Rigid-body + gearbox kinematic model |
| PWM gate drive signals (×6) | DUT→Rig | High-speed digital input, FPGA-captured | Power electronics switching model |
| Joint torque sensor | Rig→DUT | Analog output, ±5 V | Load/dynamics model |
| CAN bus (joint status, commands) | Bidirectional | CAN transceiver + controller | Network node emulation |
| E-stop input | Rig→DUT | Digital output (relay-driven) | Safety supervisory logic |

### Test Automation and Supervisory Layer

The host supervisory system typically provides:

- **Scenario scripting:** Parameterized test sequences (e.g., step inputs, ramps, fault injection timelines) authored in a scripting language or graphical sequencer.
- **Automated pass/fail evaluation:** Signal-based assertions (overshoot limits, response time bounds, safety-function activation timing) applied to logged real-time data.
- **Regression orchestration:** Batch execution of large test suites overnight/in CI-like pipelines, often numbering in the hundreds to thousands of scenarios for safety-critical programs.
- **Requirements traceability:** Linking each automated test case back to a system/software requirement, supporting certification evidence packages.

### Fault Insertion Unit (FIU) Design

A representative FIU is a programmable relay or solid-state switch matrix placed between the I/O interface layer and the DUT harness, capable of:

- Opening a signal line (simulating a broken wire/connector).
- Shorting a signal line to a reference rail (ground, supply, or an adjacent signal) to simulate short-circuit faults.
- Inserting series resistance to emulate degraded connections or sensor drift.
- Injecting configurable noise or signal offset onto an otherwise valid signal.

This capability is central to demonstrating diagnostic trouble code (DTC) detection logic and safe-state transition behavior required by functional safety standards, without risking damage to real actuators or personnel.

### Advantages

- Validates the complete signal path from real controller hardware through real signal-conditioning circuitry to (simulated) plant response, closing the fidelity gap left by PIL.
- Enables safe, repeatable testing of fault conditions, edge cases, and destructive-limit scenarios impossible or hazardous to reproduce on the real plant.
- Supports 24/7 automated regression testing without wear on physical prototypes or risk to personnel.
- Provides a controlled environment for validating real-time scheduling, interrupt handling, and timing-critical behavior that SIL/PIL cannot exercise.

### Limitations

- High non-recurring engineering cost: rig design, I/O interface hardware, and plant model fidelity development require significant upfront investment.
- Plant model fidelity is bounded by modeling assumptions; unmodeled dynamics or unmodeled failure modes in the simulated plant can produce false confidence.
- Rig maintenance and calibration overhead grows with channel count and system complexity.
- Behavior of the rig itself (I/O board latency, DAC/ADC quantization, timing jitter) becomes part of the system under test and must itself be characterized and bounded to avoid masking or introducing artifacts. [Unverified] Specific latency/jitter tolerances vary substantially by program and are typically defined in a rig-specific verification plan rather than a universal standard figure.

### Related Standards and Practices

- **ISO 26262 Part 4/6:** References HIL testing as a verification method for hardware-software integration and system-level safety requirement validation.
- **IEC 61508 / ISO 13849 / ISO 10218-15066:** Support functional safety validation of safety-related control functions (e-stop response, speed/separation monitoring) via fault-insertion HIL scenarios for industrial and collaborative robots.
- **DO-178C / DO-254:** In aerospace contexts, an analogous "Iron Bird" or systems-integration rig fulfills a comparable role for combined hardware/software integration verification.

**Next Steps**

- Fault Insertion Unit (FIU) Design Patterns
- Real-Time Operating Systems for HIL Simulation Cores
- FPGA-Based Fast-Loop Plant Modeling
- HIL Test Automation and Requirements Traceability
- Signal Conditioning and I/O Interface Calibration
- Back-to-Back Testing Across MIL/SIL/PIL/HIL Stages
- Functional Safety Validation for Collaborative Robots (ISO 10218/15066)