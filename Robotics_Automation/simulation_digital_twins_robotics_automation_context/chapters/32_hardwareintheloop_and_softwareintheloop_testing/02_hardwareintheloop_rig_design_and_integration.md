## Hardware-in-the-loop rig design and integration


### Conceptual Foundations

Hardware-in-the-loop (HIL) rig design is the engineering discipline of building a physical test bench that couples a real-time simulated plant model to actual target hardware — typically the production embedded controller, its I/O interfaces, and in some configurations real actuators or sensors — so that the controller's true hardware/software integration behavior can be validated against realistic dynamics without requiring the complete physical robot or full-scale deployment environment. Where software-in-the-loop (SIL) testing exercises production control software on a development host against a simulated plant, HIL testing exercises that same software running on its **actual target processor**, communicating through its **actual physical I/O interfaces**, against a plant model executed with **hard real-time guarantees** — making HIL the stage where hardware-dependent timing behavior, interrupt handling, communication-bus integration, and processor-specific numerical behavior are validated in a way SIL fundamentally cannot reach.

The defining engineering constraint distinguishing HIL rig design from general-purpose simulation is the **hard real-time requirement**: the plant simulation must compute each timestep's update and deliver corresponding sensor signals to the target controller within a fixed, guaranteed deadline (commonly in the range of tens of microseconds to low milliseconds for motion-control applications), because the target controller's hardware and embedded software will behave exactly as it would against real physical dynamics — including reacting badly to a late or missing sensor sample. A HIL rig that occasionally misses its real-time deadline does not merely produce a slightly less accurate test; it can trigger genuine controller fault responses (watchdog trips, safety shutdowns) that have nothing to do with the software or hardware actually under test, corrupting the validity of the test result.

### HIL Rig Architecture Components

1. **Real-time target/simulator** — a dedicated real-time computing platform (distinct from general-purpose desktop hardware) running the plant simulation model under a real-time operating system or real-time kernel extension, engineered specifically to guarantee deterministic execution timing rather than best-effort throughput.
2. **I/O interface hardware** — physical interface modules (analog I/O, digital I/O including PWM and quadrature encoder inputs, and communication protocol interfaces such as CAN, EtherCAT, SPI, I2C, UDP, Modbus, or DDS-based middleware) that translate the real-time simulator's internal signals into the same physical electrical signals and protocols the target controller would receive from real sensors/actuators, and translate the target controller's real actuator commands back into simulator inputs.
3. **Device/System Under Test (DUT/SUT)** — the actual target embedded controller hardware running production embedded software, wired into the rig exactly as it would be wired in the real robot, so that its physical connectors, wiring harness behavior, and processor-level timing are all genuinely exercised.
4. **FPGA-accelerated I/O (where required)** — for applications demanding especially high-bandwidth or low-latency signal processing (e.g., real-time vision-guided control, high-speed motor commutation), programmable FPGA I/O modules offload time-critical signal processing from the real-time simulator's main processor, since even a capable real-time CPU can be too slow for certain feedback loop bandwidths.
5. **Host development/monitoring workstation** — a non-real-time desktop environment used for model design, test configuration, live data logging, on-the-fly parameter tuning, and post-test analysis, connected to the real-time target but explicitly kept outside the hard real-time execution path.

### HIL Rig Architecture Diagram

```mermaid
flowchart TD
    A[Host Workstation - Model Design, Config, Logging] -->|Deploy Compiled Model| B[Real-Time Target / Simulator]
    B --> C[Plant Simulation: Dynamics, Sensors, Environment]
    C --> D[I/O Interface Hardware: Analog, Digital, PWM, Encoder]
    C --> E[Communication Interfaces: CAN, EtherCAT, SPI, I2C, UDP, DDS]
    D --> F[Device Under Test - Target Controller Hardware]
    E --> F
    F -->|Actuator Commands, Real Wiring/Connectors| D
    F -->|Actuator Commands| E
    G[FPGA I/O Module] -->|High-Bandwidth Signal Processing| D
    C --> G
    B --> H[Real-Time Deadline Enforcement / Watchdog]
    A -->|Live Monitoring, Parameter Tuning| B
    F --> I[Logged Controller Behavior: Timing, Faults, Decisions]
    C --> J[Logged Plant State: Ground Truth]
    I --> K[Test Evaluation Against Pass/Fail Criteria]
    J --> K
```

### Real-Time Simulation Platforms

Commercial real-time HIL platforms are purpose-built to provide the deterministic timing guarantees a general-purpose computer cannot reliably offer, and are the standard infrastructure choice for production HIL rig construction rather than building bespoke real-time computing hardware from scratch:

- **Speedgoat real-time target systems** — designed to transition directly from a MATLAB/Simulink desktop design environment into real hardware testing, rapid controller prototyping, and HIL testing, using Simulink-programmable I/O modules to connect sensors and actuators and allowing engineers to process, log, and analyze data directly from MATLAB/Simulink; Speedgoat systems support model-based design workflows using Robotics System Toolbox and Simscape Multibody to build a digital twin of the robotics platform under test, with FPGA I/O modules available for boosting real-time performance on demanding tasks such as real-time vision-data processing for vision-guided control.
- **OPAL-RT real-time simulation systems** — offer software platforms (RT-LAB, which brings Simulink models to real-time execution, and HYPERSIM, oriented toward large-scale power-system and microgrid HIL applications) paired with dedicated real-time hardware, and are positioned across energy, automotive, aerospace, autonomy, and robotics/electromechanical system testing.
- **dSPACE and National Instruments platforms** — commonly cited alongside Speedgoat and OPAL-RT as established providers in the broader HIL test-execution and control-platform market, reflecting that production HIL rig construction typically draws on a small set of mature commercial real-time simulation ecosystems rather than custom in-house real-time computing solutions, given the engineering difficulty of independently achieving and certifying hard real-time determinism.

[Inference] The consistent emphasis across these commercial platforms on tight MATLAB/Simulink integration and model-based design workflows reflects that HIL rig construction is most commonly approached as a continuation of the same model-based design pipeline used for control-law development (Simulink models), rather than as an independent engineering effort requiring a wholly separate toolchain — allowing the same plant model used for earlier model-in-the-loop and software-in-the-loop stages to be deployed onto real-time target hardware with comparatively low additional re-engineering effort.

### I/O and Interface Design Considerations

- **Physical signal fidelity** — the I/O interface hardware must reproduce the actual electrical characteristics (voltage levels, signal timing, protocol framing) the target controller expects from real sensors and actuators; a rig that communicates with the DUT through an idealized digital channel rather than genuine analog/digital/protocol-level signals fails to exercise the hardware-level integration defects HIL testing exists to catch.
- **Encoder and PWM signal generation** — motion-control HIL rigs commonly require the real-time target to generate simulated quadrature encoder signals and consume PWM motor-command signals at the actual electrical signal level, since these represent the literal physical interface between a motor controller and its motor/encoder hardware in the real system.
- **Communication protocol stack matching** — where the target controller communicates via a specific field bus or middleware (CAN, EtherCAT, or a DDS-based middleware stack, as is common in ROS 2-based robotic systems), the HIL rig's communication interface must implement the genuine protocol stack rather than a simplified equivalent, so protocol-level defects (bus arbitration behavior, message timing, frame corruption handling) remain testable.
- **FPGA offload for high-bandwidth loops** — feedback loops with especially demanding bandwidth or latency requirements (high-speed vision processing feeding real-time motion control, high-frequency motor commutation) frequently exceed what a general-purpose real-time CPU can service within the required deadline, motivating FPGA-based I/O processing specifically for those signal paths while the broader plant dynamics remain on the CPU-based real-time simulator.

### Rig Configuration Spectrum

HIL rigs span a spectrum of how much of the "hardware" side is genuinely physical versus simulated, and rig designers select a configuration point based on which defect classes the test is intended to surface:

| Configuration | Real Hardware in Loop | Simulated | Primary Use |
| --- | --- | --- | --- |
| Controller HIL | Target embedded controller/processor only | Full plant dynamics, sensors, actuators | Validate embedded software timing, real-time scheduling, and controller/plant interface behavior without physical actuator/sensor hardware |
| Signal HIL | Controller plus signal-level sensor/actuator interface electronics | Plant dynamics; sensors driven via signal injection rather than physical stimulus | Add sensor/actuator interface circuit validation while retaining simulated dynamics |
| Power HIL | Controller plus real power electronics (motor drives, amplifiers) | Mechanical/plant dynamics; electrical load emulated at real power levels | Validate power-stage hardware behavior (thermal, switching, real current/voltage) alongside embedded control software |
| Partial physical HIL | Controller plus a subset of real physical actuators or sensors (e.g., a real gripper, a real IMU) | Remaining plant dynamics and environment | Validate specific hardware subsystems whose behavior is difficult to model accurately, while still avoiding full system assembly cost |

Rig designers typically start with controller HIL for the broadest, lowest-cost coverage of timing and software/hardware integration defects, then selectively add power HIL or partial physical HIL configurations for specific subsystems where simulated models carry the highest validated uncertainty or the greatest safety consequence if wrong, directly mirroring the risk-informed rigor-scaling principle used elsewhere in verification and validation practice.

### Practical Example — HIL Rig Timing Budget Specification

```python
# Illustrative structure for specifying and checking a HIL rig's
# real-time timing budget, reflecting the deadline-enforcement
# discipline that distinguishes HIL rig design from general-purpose
# (non-real-time) SIL simulation.

from dataclasses import dataclass

@dataclass
class HILTimingBudget:
    control_loop_rate_hz: float
    plant_model_compute_budget_us: float
    io_latency_budget_us: float
    max_allowed_jitter_us: float

    @property
    def total_cycle_time_us(self) -> float:
        return 1_000_000.0 / self.control_loop_rate_hz

    def validate_budget_feasible(self, measured_compute_us: float,
                                   measured_io_latency_us: float) -> dict:
        total_used = measured_compute_us + measured_io_latency_us
        margin_us = self.total_cycle_time_us - total_used
        return {
            "cycle_budget_us": self.total_cycle_time_us,
            "measured_total_us": total_used,
            "margin_us": margin_us,
            "deadline_met": margin_us > 0,
            "margin_below_jitter_tolerance": margin_us < self.max_allowed_jitter_us,
        }

# Example: a 1 kHz motion-control HIL rig with tight timing margins
budget = HILTimingBudget(
    control_loop_rate_hz=1000.0,
    plant_model_compute_budget_us=600.0,
    io_latency_budget_us=150.0,
    max_allowed_jitter_us=50.0,
)

result = budget.validate_budget_feasible(
    measured_compute_us=580.0,
    measured_io_latency_us=170.0,
)
# A negative or thin margin here signals the rig itself may introduce
# deadline violations unrelated to genuine DUT defects, and must be
# resolved (faster real-time target, reduced plant model complexity,
# FPGA offload) before rig results can be trusted.
```

This distinction — validating that the *rig itself* reliably meets its timing budget, independent of and prior to evaluating the DUT's behavior — is a HIL-specific integration concern with no direct SIL equivalent, since a non-real-time SIL setup has no hard deadline to violate in the first place.

### Integration and Commissioning Process

- **Model-in-the-loop to HIL migration** — plant models developed and validated at earlier model-in-the-loop and software-in-the-loop stages are typically ported to run on the real-time target's specific compilation/deployment toolchain, requiring verification that the real-time-compiled model preserves the numerical behavior validated at earlier stages, since real-time code generation can introduce its own discretization or fixed-step-size constraints not present in offline simulation.
- **I/O commissioning and loopback testing** — before connecting the actual DUT, rig I/O channels are typically verified independently (loopback tests confirming signals generated by the real-time target are correctly received back through the physical interface hardware) to isolate rig-induced signal integrity issues from genuine DUT behavior.
- **Timing budget validation** — as illustrated above, confirming the rig's own real-time execution reliably meets its deadline budget under the specific plant model complexity and I/O load of the test scenario, before attributing any observed deadline-related DUT behavior to the DUT itself.
- **Fault injection capability integration** — HIL rigs are frequently extended with the capability to inject simulated sensor faults, signal dropouts, or out-of-range values directly at the I/O interface level, supporting the fault-injection test case categories discussed under test case design in a way that is safe and repeatable specifically because the "faulty" signal is generated by the rig rather than requiring physical damage to real sensors.
- **Safety interlocks for partial physical HIL configurations** — rig configurations incorporating real physical actuators (power HIL, partial physical HIL) require their own independent safety interlocks and emergency-stop provisions, since a real motor or actuator driven by a DUT under test can cause genuine physical harm or equipment damage if the DUT commands unsafe behavior — a consideration entirely absent from pure controller-HIL or SIL configurations.

[Unverified] Specific real-time deadline figures, I/O protocol choices, and rig configuration selection shown here are illustrative of common practice patterns rather than fixed universal requirements; appropriate values and configuration depend heavily on the specific control loop bandwidth, safety criticality, and available commercial real-time platform capabilities for a given robotic system.

**Related Topics:**

- Software-in-the-loop testing architectures as the stage preceding HIL in a staged V&V pipeline
- Real-time operating systems and deterministic scheduling for embedded control
- FPGA-based signal processing for high-bandwidth HIL feedback loops
- Power HIL safety interlock design for physical-actuator test configurations
- Model-based design workflows connecting Simulink/Simscape models across MIL, SIL, and HIL stages
- Fault injection methodology at the physical I/O interface level