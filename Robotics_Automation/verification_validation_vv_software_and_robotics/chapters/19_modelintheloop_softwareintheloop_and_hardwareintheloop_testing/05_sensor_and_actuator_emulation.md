## Sensor and Actuator Emulation

### Definition and Purpose

Sensor and actuator emulation is the practice of generating electrically and behaviorally realistic substitute signals for real sensors (encoders, IMUs, force/torque sensors, cameras, LIDAR, temperature/pressure transducers) and real actuator loads (motors, hydraulic valves, solenoids, heaters) so that a Device Under Test (DUT) — an ECU or robot controller — cannot distinguish the emulated interface from the physical hardware it was designed to drive or read. This is the signal-level foundation that makes Hardware-in-the-Loop (HIL) testing possible: the plant/environment model computes physical quantities (position, current, temperature), and the emulation layer converts those quantities into the exact electrical waveforms, protocol messages, or data streams the DUT's input/output circuitry expects.

Emulation operates at two coupled levels: **behavioral fidelity** (does the emulated signal follow physically correct dynamics and noise characteristics?) and **electrical/protocol fidelity** (does the signal match the real sensor's voltage levels, timing, encoding, and fault behavior at the DUT's physical pins?). Both levels must hold simultaneously, since a DUT's signal-conditioning circuitry, ADC front end, or protocol decoder is itself part of what is being exercised.

### Position Within MIL/SIL/PIL/HIL

$$\text{MIL} \rightarrow \text{SIL} \rightarrow \text{PIL} \rightarrow \text{HIL}$$

Sensor and actuator emulation is largely irrelevant at MIL and SIL (signals there are purely numerical, exchanged as data structures between the model and controller in the same software process) and becomes meaningfully relevant beginning at PIL (where step inputs/outputs cross a physical or protocol boundary, e.g., serial), reaching full electrical significance at HIL, where every controller I/O pin must see a physically valid signal in real time.

### Sensor Emulation Categories

#### Analog Sensor Emulation

Sensors that produce a continuous voltage or current proportional to a physical quantity (e.g., analog pressure transducers, potentiometric position sensors, thermocouples/RTDs via signal conditioning).

- **Signal path:** Plant model computes the physical quantity → scaled to the sensor's characteristic transfer function (including nonlinearity, offset, gain) → output via a DAC through appropriate signal conditioning (current-loop drivers for 4–20 mA sensors, voltage dividers/amplifiers for voltage-output sensors).
- **Fidelity considerations:** DAC resolution and settling time, output impedance matching, and reproduction of sensor-specific nonlinearities (e.g., a thermocouple's non-linear voltage-temperature curve) must be modeled, not just a linear scale factor.

#### Digital Encoder / Position Sensor Emulation

Incremental and absolute encoders (quadrature A/B/Z, SSI, BiSS, resolver-based).

- **Quadrature emulation:** Requires generating A/B channel pulse trains with correct phase relationship and frequency corresponding to simulated velocity, plus an index (Z) pulse per revolution — typically implemented on an FPGA or dedicated encoder-emulation card because pulse timing must track simulated velocity with microsecond-level precision.
- **Absolute encoder emulation (SSI/BiSS):** Requires implementing the correct synchronous serial protocol timing and word framing so the DUT's decoder correctly extracts position data each request cycle.

$$f_{pulse} = \frac{N_{PPR} \cdot \omega}{2\pi}$$

where $N_{PPR}$ is pulses per revolution and $\omega$ is simulated angular velocity — the emulator must regenerate this pulse train in real time as $\omega$ evolves from the plant dynamics model.

#### Inertial and Force Sensor Emulation

IMUs (accelerometer/gyroscope), force/torque sensors, load cells.

- Typically emulated via a digital communication bus (SPI, I²C) rather than raw analog signals on modern designs, since most production IMUs and smart force sensors expose digital register interfaces.
- The emulator must implement the sensor's register map, including status/fault bits, output data rate (ODR) behavior, self-test registers, and realistic noise/bias characteristics (e.g., white noise plus slowly varying bias drift for gyroscopes), since control and estimation algorithms (e.g., Kalman filters) are sensitive to these statistical properties, not just mean values.

#### Vision, LIDAR, and Range Sensor Emulation

- **Camera emulation:** Synthetic image frames rendered from a simulated scene (via a rendering/physics engine) delivered over the sensor's native interface (MIPI CSI-2, GigE Vision, USB3 Vision), matching frame timing, resolution, and pixel format expected by the DUT's vision pipeline.
- **LIDAR emulation:** Synthetic point-cloud or scan data generated via ray-casting against a simulated environment, delivered over the sensor's native protocol (often Ethernet-based UDP packet streams), replicating scan rate, angular resolution, and characteristic noise/dropout patterns.
- [Inference] Full photorealistic or physically-based sensor emulation (camera/LIDAR) is generally reserved for perception-stack validation rather than low-level control-loop HIL, since the computational cost of high-fidelity rendering typically exceeds what a hard real-time control-loop budget can accommodate.

#### Bus-Based Virtual Sensors

Many modern sensors report exclusively over a vehicle/industrial network (CAN, CAN-FD, EtherCAT) as a virtual signal rather than a discrete wire — emulation here means generating correctly-timed, correctly-formatted bus frames (including cyclic redundancy checks, message IDs, and network management behavior) rather than any analog/digital pin-level signal.

### Actuator Emulation Categories

Actuator emulation is the inverse problem: the rig must present an electrical *load* to the DUT's output stage that behaves like the real actuator, and it must measure the DUT's actual output command (voltage, current, PWM duty cycle) to feed back into the plant model.

#### Passive Electronic Load Emulation

For simple actuators (resistive heaters, solenoids treated as ideal loads), a programmable electronic load or resistor/inductor network can approximate the real load's impedance characteristics well enough for the DUT's output-stage protection and diagnostic circuitry to behave correctly (e.g., detecting open-load or short-load fault conditions).

#### Power Hardware-in-the-Loop (PHIL) for Motors and Drives

When the DUT is a motor controller/drive, true closed-loop electrical emulation is required: a power amplifier, controlled by the real-time plant model, sources/sinks real current at the DUT's motor terminals to replicate the back-EMF and impedance the real motor winding would present.

$$V_{emulated} = R_m i + L_m \frac{di}{dt} + K_e \omega$$

where $R_m$, $L_m$ are the simulated motor's electrical parameters, $K_e$ is the back-EMF constant, and $\omega$ is the simulated mechanical speed — the power amplifier must track this equation in real time based on measured DUT output current.

[Inference] Power HIL for motor drives is generally the most demanding form of actuator emulation in the sensor/actuator emulation space, because it requires a bidirectional real-time power electronics interface rather than a passive load or simple digital protocol — errors here directly stress both the plant model's real-time loop and the power amplifier's control bandwidth.

#### Digital/Protocol Actuator Emulation

For actuators commanded purely via digital protocol (e.g., a smart servo drive commanded over EtherCAT with feedback reported digitally), emulation means implementing the actuator's slave-side protocol stack (process data objects, state machine behavior) so the DUT's motion controller believes it is communicating with a real drive, while the emulator internally converts commanded torque/velocity into the plant model's actuator input.

### Architecture Diagram

```mermaid
flowchart LR
    subgraph DUT["Device Under Test (svg_diagram)"]
        CTRL["ECU / Robot Controller"]
    end
    subgraph EMU["Sensor & Actuator Emulation Layer (svg_diagram)"]
        SENSEMU["Sensor Emulator<br/>(DAC, encoder pulse gen,<br/>bus frame gen, image/scan gen)"]
        ACTEMU["Actuator Emulator<br/>(electronic load, power amp,<br/>protocol slave stack)"]
    end
    subgraph SIM["Real-Time Plant Model (svg_diagram)"]
        DYN["Dynamics / Physics Model"]
        NOISE["Sensor Noise & Fault Model"]
    end

    DYN --> NOISE
    NOISE --> SENSEMU
    SENSEMU -->|"analog, digital, bus, image signals"| CTRL
    CTRL -->|"actuator commands"| ACTEMU
    ACTEMU -->|"measured current/voltage/torque"| DYN
```

### Fidelity Requirements Summary

| Sensor/Actuator Type | Electrical/Protocol Fidelity Need | Timing Criticality |
| --- | --- | --- |
| Analog transducer | DAC resolution, output impedance | Moderate (ms-scale) |
| Incremental encoder | Pulse phase/frequency accuracy | High (µs-scale) |
| IMU (digital bus) | Register map, ODR, noise statistics | Moderate–High |
| Camera / LIDAR | Frame/scan timing, data format | Application-dependent |
| Motor drive (PHIL) | Real-time back-EMF/impedance tracking | Very High (sub-µs, FPGA/power-amp) |
| Digital protocol actuator | State-machine and message-timing compliance | Moderate–High |

### Fault and Degradation Emulation

Realistic V&V requires emulating not just nominal sensor/actuator behavior but degraded and failed states:

- **Sensor faults:** Stuck-at value, out-of-range saturation, dropout/no-data, excessive noise, drifting bias, intermittent connection.
- **Actuator faults:** Reduced authority (weak actuator response), stiction/backlash emulation, complete loss of actuation, asymmetric response (e.g., can push but not pull).
- **Electrical-level faults:** Open circuit, short-to-ground, short-to-supply — typically injected via a Fault Insertion Unit (FIU) at the wiring level rather than within the emulator's numerical model, since these must be validated as true electrical fault conditions at the DUT's physical interface.

### Example: Quadrature Encoder Emulation (FPGA Pseudocode Logic)

```plaintext
// Executed each FPGA clock cycle (e.g., 100 MHz)
// omega_sim: simulated angular velocity, updated by real-time plant model each control step

phase_accumulator += (omega_sim * PULSES_PER_REV * FPGA_CLOCK_PERIOD) / (2 * PI)

if (phase_accumulator >= 1.0) {
    toggle_channel_A_or_B()      // Advance quadrature state machine by one count
    phase_accumulator -= 1.0
    if (revolution_complete)
        pulse_Z_index()
}
```

This logic must execute deterministically at the FPGA clock rate (not the slower RTOS simulation rate) because encoder pulse timing errors on the order of microseconds can cause the DUT's velocity-estimation algorithm to report incorrect readings.

### Advantages

- Enables complete HIL-level validation of the DUT's actual signal-conditioning, ADC/DAC, and protocol-decoding hardware/firmware, not just its high-level control algorithm.
- Supports safe, repeatable fault and degradation testing (stuck sensors, weak actuators, wiring faults) without risking real hardware damage.
- Allows systematic sweep testing across noise levels, sensor nonlinearities, and dynamic ranges beyond what physical test benches conveniently allow.

### Limitations

- High-fidelity emulation (especially PHIL motor emulation and photorealistic camera/LIDAR emulation) carries significant hardware and computational cost.
- Emulator-introduced artifacts (DAC quantization, pulse-generation jitter, power-amplifier bandwidth limits) become part of the measured system and must themselves be characterized to avoid masking real DUT defects.
- Protocol and register-map emulation must be kept synchronized with the real sensor's actual firmware/behavior revisions; a stale or incomplete sensor emulation model can produce false test confidence. [Unverified] The degree of behavioral divergence between a given emulation model and its corresponding real sensor's latest firmware revision is program- and vendor-specific and is not something that can be generalized.

### Related Standards and Practices

- **ISO 26262:** Fault emulation at sensor/actuator interfaces supports diagnostic coverage and safety mechanism validation required for ASIL-classified functions.
- **IEC 61508 / ISO 13849 / ISO 10218-15066:** Sensor/actuator fault injection is used to validate safety-related monitoring functions (e.g., speed and separation monitoring) in industrial and collaborative robotics.
- **SAE/vendor-specific HIL guidelines:** Many automotive and aerospace HIL programs maintain internal specifications for required sensor/actuator emulation fidelity tiers per component criticality class.

**Next Steps**

- Hardware-in-the-Loop (HIL) Test Rig Design
- Fault Insertion Unit (FIU) Design Patterns
- Power Hardware-in-the-Loop (PHIL) for Motor Drives
- FPGA-Based Fast-Loop Signal Generation
- Sensor Noise and Fault Modeling for Estimation Algorithm Validation
- Vision and LIDAR Simulation for Perception Stack Validation
- Bus Network Emulation (CAN/CAN-FD/EtherCAT) for ECU Integration Testing