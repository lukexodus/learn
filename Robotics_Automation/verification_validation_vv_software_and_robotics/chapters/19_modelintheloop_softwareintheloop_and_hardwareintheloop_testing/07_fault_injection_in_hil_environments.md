## Fault Injection in HIL Environments

### Definition and Purpose

Fault injection in Hardware-in-the-Loop (HIL) environments is the deliberate, controlled introduction of abnormal conditions — electrical faults, sensor/actuator degradations, communication errors, or environmental extremes — into a real-time HIL test rig so that the actual Device Under Test (DUT) hardware and production firmware can be observed responding to failure conditions that would be unsafe, destructive, or impractical to reproduce on a real physical plant. Unlike nominal HIL testing, which validates correct behavior under expected operating conditions, fault injection specifically targets the DUT's diagnostic detection logic, fault-handling state machines, degraded-mode operation, and transition to safe states.

Because the HIL rig sits electrically and/or communicatively between the DUT and the simulated plant, it occupies a uniquely privileged position to introduce faults precisely, repeatably, and safely — at exact moments in a test sequence, at controlled severities, and without risking damage to real actuators, sensors, or personnel.

### Position in the V&V Progression

$$\text{MIL} \rightarrow \text{SIL} \rightarrow \text{PIL} \rightarrow \text{HIL (nominal)} \rightarrow \text{HIL (fault injection)} \rightarrow \text{VIL/RIL}$$

While basic logical fault injection (e.g., forcing a sensor variable to an out-of-range value in software) can begin as early as SIL, HIL fault injection is distinguished by its ability to inject faults at the true **electrical and protocol interface boundary** — wiring opens/shorts, bus errors, timing glitches — exercising not just the application-layer fault-handling logic but the DUT's actual signal-conditioning circuitry, ADC fault-detection thresholds, and communication controller error-handling hardware.

### Fault Categories

#### Electrical/Wiring Faults

Injected via a Fault Insertion Unit (FIU) — a programmable relay or solid-state switch matrix placed between the I/O interface layer and the DUT harness:

- **Open circuit:** Simulates a broken wire, disconnected connector, or failed solder joint.
- **Short-to-ground:** Simulates a signal line shorting to the chassis/ground reference.
- **Short-to-supply:** Simulates a signal line shorting to the battery/supply rail.
- **Cross-wire short:** Simulates two adjacent signal lines shorting together, common in connector/harness failure modes.
- **Series resistance insertion:** Simulates a degraded connection (corrosion, loose contact) producing voltage drop or signal attenuation rather than a hard fault.

#### Sensor and Actuator Degradation Faults

Injected at the emulation/plant-model level rather than purely electrically:

- **Stuck-at faults:** Sensor output frozen at a fixed value regardless of true plant state.
- **Out-of-range/saturation:** Sensor output pinned at a rail value.
- **Excessive noise or drift:** Sensor output corrupted with amplified noise or slowly accumulating bias error.
- **Dropout/intermittent signal loss:** Sensor signal periodically disappears or glitches.
- **Actuator authority reduction:** Actuator responds with reduced gain/range (e.g., a partially seized valve or weakened motor).
- **Actuator stiction/backlash:** Nonlinear response characteristics injected into the plant model's actuator dynamics.

#### Communication Bus Faults

Relevant for CAN, CAN-FD, LIN, EtherCAT, and automotive/industrial Ethernet interfaces:

- **Dropped/lost frames:** Messages the DUT expects are withheld.
- **Corrupted payload/CRC errors:** Frames delivered with intentionally invalid checksums.
- **Bus-off induction:** Sustained error conditions forcing the DUT's communication controller into a bus-off state, testing recovery behavior.
- **Timing violations:** Frames delivered outside expected periodic timing windows (late, early, or jittered).
- **Network node dropout:** Simulating the disappearance of another node the DUT expects to communicate with.

#### Timing and Environmental Faults

- **Power supply transients:** Voltage sag, brownout, overvoltage spikes, or power-cycling events applied through a programmable power supply.
- **Clock/timing perturbation:** Simulated real-time loop overruns or jitter to probe DUT sensitivity to timing variance (used cautiously, since this can also reveal rig-induced artifacts rather than genuine DUT defects).
- **Thermal/environmental extremes:** When the rig includes environmental chambers, temperature/humidity extremes applied concurrently with electrical fault injection to probe combined-stress failure modes.

### Fault Insertion Unit (FIU) Architecture

```mermaid
flowchart LR
    subgraph RTSIM["Real-Time Simulation Core (svg_diagram)"]
        PLANT["Plant Model"]
        FAULTMGR["Fault Scenario Manager"]
    end
    subgraph FIU["Fault Insertion Unit (svg_diagram)"]
        RELAY["Relay / Solid-State Switch Matrix"]
        RESNET["Series Resistance / Load Network"]
    end
    subgraph DUT["Device Under Test (svg_diagram)"]
        ECU["ECU / Controller"]
    end

    FAULTMGR -->|"fault schedule: type, timing, channel"| RELAY
    PLANT -->|"nominal signal"| RELAY
    RELAY -->|"open / short / degraded signal"| ECU
    ECU -->|"actuator command"| RELAY
    RELAY -->|"measured response"| PLANT
    RESNET -.->|"series degradation"| RELAY
```

The Fault Scenario Manager coordinates fault timing precisely relative to the ongoing test sequence — faults are typically injected at scripted moments (e.g., "5 seconds into a braking maneuver" or "during peak torque command") rather than only at test start, since fault-response behavior is often state-dependent.

### Fault Injection Test Design Principles

- **Single-fault and multi-fault campaigns:** Most functional safety programs require systematic single-fault injection across every relevant signal/channel first, followed by targeted multi-fault (concurrent or cascading) scenarios informed by failure mode and effects analysis (FMEA) or hazard analysis.
- **Fault timing variation:** The same fault type is tested at multiple points in a scenario timeline (e.g., during startup, during steady-state operation, during a dynamic maneuver) since detection latency and system response can vary significantly by operating state.
- **Detection time measurement:** For each injected fault, the time between fault injection and DUT detection (diagnostic trouble code set, fault flag raised) is measured and compared against required detection-time bounds.

$$t_{detect} = t_{DTC\_set} - t_{fault\_injected} \leq t_{req}$$

- **Safe-state transition verification:** Beyond detection, the DUT's transition to a defined safe or degraded-operation state must be verified against required behavior (e.g., graceful torque reduction rather than abrupt actuator cutoff, where abrupt cutoff itself constitutes a hazard).
- **Fault clearing and recovery behavior:** Testing must also cover fault removal — does the DUT correctly clear the diagnostic condition and resume nominal operation, or does it require a power cycle, and is that requirement itself the intended design behavior?
- **Traceability to hazard analysis:** Each fault injection test case is typically traced back to a specific failure mode identified in FMEA/FMEDA (Failure Mode, Effects, and Diagnostic Coverage Analysis) to provide objective evidence of diagnostic coverage for certification purposes.

### Example: Fault Injection Test Case Specification

| Field | Example Value |
| --- | --- |
| Test ID | FI-042 |
| Target signal | Wheel speed sensor, front-left |
| Fault type | Short-to-ground |
| Injection timing | 3.0 s into 60 km/h braking maneuver |
| Expected DUT response | Set DTC within 200 ms; transition ABS to degraded mode; illuminate warning indicator |
| Pass criterion | $t_{detect} \leq 200\text{ ms}$ AND braking force reduction $\leq 15\%$ of nominal |
| Traceback | FMEA-ID: WSS-003 (sensor short circuit) |

```python
# Conceptual fault injection scenario script
def run_fault_scenario(fiu, plant, dut_monitor):
    plant.start_scenario("braking_60kmh")
    plant.wait_until(t=3.0)
    fiu.inject_fault(channel="wheel_speed_FL", fault_type="short_to_ground")
    detect_time = dut_monitor.wait_for_dtc(dtc_code="C0035", timeout=1.0)
    assert detect_time is not None and detect_time <= 0.200, "Detection time exceeded requirement"
    fiu.clear_fault(channel="wheel_speed_FL")
    recovery_time = dut_monitor.wait_for_dtc_clear(dtc_code="C0035", timeout=2.0)
    plant.end_scenario()
    return detect_time, recovery_time
```

### Robotics-Specific Fault Injection Applications

- **Joint sensor faults for safety-rated motion control:** Injecting encoder dropout or stuck-at faults to verify a collaborative robot's controller correctly transitions to a protective stop rather than continuing motion on stale position data, relevant to ISO 10218/ISO 15066 power-and-force-limiting requirements.
- **Communication bus faults on distributed robot controllers:** EtherCAT frame loss or timing violation injection to validate that a multi-axis robot controller's synchronized motion coordination degrades safely rather than producing uncoordinated axis motion.
- **Actuator authority faults:** Simulating a partially failed joint motor to verify that whole-body or manipulator control logic detects reduced torque capability and adjusts trajectory execution or triggers a safe-stop rather than attempting to complete a trajectory beyond actual actuator capability.

### Advantages

- Enables systematic, repeatable coverage of failure modes that are unsafe, destructive, or impractical to reproduce on real physical hardware/plant.
- Exercises the DUT's actual electrical fault-detection circuitry (ADC saturation detection, communication controller error frames) rather than only its software fault-handling logic.
- Provides objective, traceable evidence of diagnostic coverage required by functional safety certification processes (ISO 26262 FMEDA, IEC 61508 diagnostic coverage arguments).
- Supports precise timing control of fault injection relative to dynamic scenario state, enabling exploration of state-dependent fault-response behavior.

### Limitations

- Fault coverage is bounded by the FIU's physical capability (channel count, switch matrix topology); not every conceivable physical failure mode (e.g., certain complex intermittent connector failures) can be precisely reproduced.
- Rig-introduced artifacts (relay bounce, switching transients) can themselves produce signal characteristics not present in real-world fault occurrences, requiring careful FIU design and characterization to avoid false conclusions.
- Multi-fault and cascading-fault test space grows combinatorially with the number of monitored signals, generally requiring risk-based prioritization (via FMEA) rather than exhaustive combinatorial testing. [Inference] Exhaustive multi-fault combinatorial testing is generally considered computationally and operationally infeasible beyond a small number of concurrent faults, which is why hazard-analysis-driven prioritization is the typical practical approach.
- Fault injection at HIL does not replace real-world fault testing entirely; certain fault modes (e.g., genuine long-term corrosion-induced intermittent faults) may still warrant physical durability/environmental testing beyond the HIL rig's scope.

### Related Standards and Practices

- **ISO 26262 Part 5/9:** Requires diagnostic coverage and safety mechanism verification evidence, commonly produced via systematic HIL fault injection tied to FMEDA results.
- **IEC 61508:** Defines diagnostic coverage categories and safe-failure-fraction metrics that fault injection campaigns are designed to demonstrate.
- **ISO 10218 / ISO/TS 15066:** Collaborative robot safety functions (protective stop, speed and separation monitoring) commonly validated through targeted sensor/actuator/communication fault injection at HIL.
- **DO-178C / DO-254 (aerospace):** Analogous fault/failure injection practices support software and hardware verification objectives for airborne systems, often within an "Iron Bird" style integration rig.

**Next Steps**

- Hardware-in-the-Loop (HIL) Test Rig Design
- Sensor and Actuator Emulation
- Failure Mode, Effects, and Diagnostic Coverage Analysis (FMEDA)
- Diagnostic Coverage and Safe Failure Fraction Metrics (IEC 61508)
- Vehicle-in-the-Loop and Robot-in-the-Loop Testing
- Safe-State and Degraded-Mode Behavior Verification
- Communication Bus Error Injection (CAN/CAN-FD/EtherCAT)