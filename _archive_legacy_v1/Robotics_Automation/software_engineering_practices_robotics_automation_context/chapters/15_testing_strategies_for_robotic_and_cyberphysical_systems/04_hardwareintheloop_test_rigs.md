## Hardware-in-the-Loop Test Rigs

### Overview

A Hardware-in-the-Loop (HIL) test rig is the physical and software infrastructure that implements HIL testing: a real-time simulation computer, signal-conditioning I/O hardware, and supporting fixtures assembled into a repeatable, often permanently installed bench used to validate real controller hardware against a simulated plant. Where HIL as a methodology describes the *concept* of testing real hardware against a simulated environment, a HIL test rig is the concrete *implementation* of that concept — the actual rack of equipment, wiring, and software an engineering team builds and maintains.

### Key Points

- A HIL rig's defining components are a **real-time target computer**, **I/O interface hardware** (signal conditioning, DAC/ADC, bus interface cards), and a **fixture/harness** that connects the controller under test using its production connectors and wiring.
- Rigs are typically built around a **fixed real-time operating system and solver architecture** so that plant model step timing remains deterministic regardless of model complexity changes.
- A well-designed rig separates **test authoring** (scenario definition, done on a host PC) from **real-time execution** (done on the dedicated target), so scenario changes do not require recompiling real-time code.
- Rig fidelity is a deliberate engineering trade-off: higher signal-level fidelity (real electrical loads, real connectors, fault injection matrices) costs more and constrains throughput, while lower fidelity rigs run faster and cheaper but validate less of the real electrical/timing behavior.

### Physical Architecture

```mermaid
flowchart TB
    subgraph HostPC["Host PC (Test Authoring & Monitoring)"]
        IDE["Scenario/Test Authoring
Environment"]
        LOGVIEW["Live Data Logging
& Visualization"]
    end

    subgraph RealTimeTarget["Real-Time Target Computer"]
        RTOS["Real-Time OS
(deterministic scheduler)"]
        MODEL["Plant Model
(compiled, fixed-step solver)"]
        RTOS --> MODEL
    end

    subgraph IOChassis["I/O Chassis"]
        DAC["D/A Converters
(simulated sensor voltages)"]
        ADC["A/D Converters
(commanded actuator signals)"]
        DIO["Digital I/O
(discrete signals, limit switches)"]
        BUSCARD["Bus Interface Cards
(CAN, EtherCAT, LIN)"]
    end

    subgraph FaultUnit["Fault Injection Unit"]
        RELAY["Relay/Switch Matrix
(open/short/ground faults)"]
    end

    subgraph DUT["Device Under Test"]
        ECU["Controller Hardware
(ECU / PLC / motor drive)"]
    end

    HostPC <-- "Ethernet: test config,
results, live monitoring" --> RealTimeTarget
    RealTimeTarget <--> IOChassis
    IOChassis <--> FaultUnit
    FaultUnit <--> DUT
```

### Component Breakdown

1. **Real-time target computer**: Executes the plant model under a deterministic scheduler. Common implementations include dedicated real-time OS platforms (e.g., vendor-specific RTOS used by dSPACE SCALEXIO, NI VeriStand/PXI, Speedgoat), or a general-purpose OS with real-time patches (e.g., Linux with `PREEMPT_RT`) for lower-cost custom rigs.
2. **I/O interface chassis**: Houses signal conditioning and conversion hardware. Digital-to-analog converters synthesize simulated sensor voltages (e.g., a simulated thermocouple or pressure sensor signal); analog-to-digital converters sample the controller's commanded actuator signals (e.g., PWM duty cycle, current command) so they can feed back into the plant model.
3. **Bus interface cards**: Translate between the plant model's internal representation and real network protocols the controller communicates over — CAN, CAN-FD, LIN, EtherCAT, Profinet — allowing the controller to send and receive actual protocol-compliant frames rather than abstracted data.
4. **Fault injection unit**: A relay or switch matrix capable of introducing electrical faults (open circuit, short-to-ground, short-to-supply, resistive degradation) onto specific signal lines under test-script control, used for diagnostic and safety coverage testing.
5. **Fixture/harness**: Physical wiring and connectors matching the controller's production wiring harness as closely as possible, so the controller experiences electrically realistic conditions (connector impedance, wire length effects) rather than idealized lab connections.
6. **Host PC**: Runs test authoring tools, scenario scripting, and live data visualization, communicating with the real-time target over Ethernet without itself needing real-time guarantees.

### Rig Fidelity Levels

| Fidelity Level | I/O Characteristics | Fault Injection | Typical Use |
| --- | --- | --- | --- |
| **Signal-level (low)** | Digital signals only, simplified analog | None or minimal | Early logic validation, protocol conformance |
| **Electrical-level (medium)** | Real analog voltage/current ranges, real bus protocols | Basic open/short faults | Standard HIL regression, most production rigs |
| **Full electrical/mechanical (high)** | Real electrical loads (e.g., actual motor windings or load emulators), production connectors and harness | Full fault matrix, resistive degradation, intermittent faults | Safety certification, diagnostic coverage validation |

[Inference] Most production HIL rigs in industrial and robotics contexts operate at the electrical-level fidelity tier as a practical balance between validation value and rig cost/complexity, reserving full electrical/mechanical fidelity for safety-critical certification campaigns, though the appropriate tier depends on the specific application's risk profile and certification requirements.

### Real-Time Scheduling Considerations

The plant model executing on the real-time target must complete its computation within a fixed time budget every cycle. Rig designs typically enforce this through:

- **Fixed-step solvers**: rather than variable-step numerical integration (common in offline simulation), HIL plant models use fixed-step methods (e.g., fixed-step Runge-Kutta or Euler) so each step's computation time is bounded and predictable.
- **Deterministic scheduling**: the real-time OS guarantees the plant model's execution thread preempts lower-priority tasks, bounding worst-case latency (jitter) to a known value.
- **Overrun detection and handling**: rigs instrument each execution step's duration and flag or halt the test if a step exceeds its time budget, since an undetected overrun silently invalidates the timing relationship between simulated and real time.

For a controller with a control loop period $T_c$, the rig's plant model step time $T_s$ must satisfy:

$$T_s \leq T_c$$

with overrun monitoring configured to flag any violation rather than allow simulated time to silently drift behind wall-clock time.

### Example: Test Scenario Definition for a Rig

**Example** — a scenario script for a HIL rig testing a motor controller's response to a sensor fault, illustrating the separation between host-authored scenario logic and real-time target execution:

```python
# Host-side scenario script — communicates with real-time target over Ethernet API
# Does NOT execute in real time itself; only issues commands/queries to the RT target

from hil_rig_client import HilRigClient  # vendor or in-house rig control API

def test_speed_sensor_open_circuit_fault():
    rig = HilRigClient(target_ip="192.168.1.50")

    rig.load_plant_model("motor_plant_v3.rtmdl")
    rig.set_parameter("load_inertia_kgm2", 0.015)
    rig.start_realtime_execution()

    # Command a nominal operating condition
    rig.set_signal("commanded_rpm", 1500)
    rig.wait_for_steady_state(signal="measured_rpm", tolerance=10, timeout_s=5.0)

    # Inject an open-circuit fault on the speed sensor line via the fault injection unit
    rig.fault_injection.open_circuit(channel="speed_sensor_signal")

    # Verify the controller detects the fault and enters a safe state
    fault_detected = rig.wait_for_signal(
        signal="controller_dtc_active", expected_value=True, timeout_s=0.5
    )
    safe_state = rig.get_signal("controller_state")

    rig.fault_injection.clear_fault(channel="speed_sensor_signal")
    rig.stop_realtime_execution()

    assert fault_detected, "Controller failed to detect speed sensor open circuit"
    assert safe_state == "SAFE_STOP", f"Expected SAFE_STOP, got {safe_state}"
```

The host script contains no real-time constraints itself; it issues commands and polls signals over a non-real-time Ethernet link, while all timing-critical plant simulation and fault application occurs on the real-time target — this separation is what allows scenario logic to be authored, version-controlled, and reviewed like ordinary test code even though it drives a hard-real-time system.

### Rig Calibration and Maintenance

- **Sensor/actuator model calibration**: DAC output ranges and ADC input ranges must be calibrated against the controller's expected signal ranges (voltage, current, impedance) to ensure the plant model's simulated signals are electrically indistinguishable from real sensor/actuator signals within the controller's tolerance.
- **Plant model validation against physical test data**: [Inference] rig plant models are generally validated periodically against data captured from the physical system (dynamometer data, field logs) to confirm the model continues to represent real plant behavior as the physical design evolves, since an uncalibrated or stale plant model undermines the validity of every test run against it.
- **Configuration management**: rig software (plant models, fault injection scripts, scenario definitions) should be version-controlled alongside the controller code it validates, so a given controller software version can be traced to the exact rig configuration it was validated against.
- **Rig availability as a shared resource**: because HIL rigs are capital-intensive and often shared across a team or program, scheduling and queuing test runs (particularly for pre-release regression campaigns) is a practical operational concern distinct from the rig's technical design.

### Common Vendor and Open-Source Platforms

| Platform | Category | Notes |
| --- | --- | --- |
| dSPACE SCALEXIO / MicroLabBox | Commercial, automotive/industrial | Widely used in automotive ECU and industrial motion control HIL |
| NI PXI + VeriStand | Commercial, general-purpose | Common in aerospace, industrial automation, and general HIL applications |
| Speedgoat real-time target machines | Commercial, MATLAB/Simulink-integrated | Tightly coupled to Simulink Real-Time workflow |
| OPAL-RT | Commercial, power systems and industrial | Common in power electronics and grid-connected system HIL |
| Custom Linux `PREEMPT_RT` rigs | Open-source/custom | Lower cost, used where commercial rig licensing cost is prohibitive; requires more in-house real-time engineering effort |

[Unverified] Specific real-time performance specifications (achievable step rates, I/O channel counts, jitter guarantees) vary by product generation and configuration; current vendor documentation should be consulted for any procurement or capability-planning decision.

### Conclusion

A HIL test rig is the concrete engineering realization of hardware-in-the-loop testing: a real-time target computer, calibrated I/O interface hardware, and a fault injection layer assembled into a repeatable bench that lets real controller hardware be exercised against a simulated plant under deterministic timing. The rig's value is directly tied to the fidelity of its I/O and plant model calibration and the rigor of its configuration management — an uncalibrated or unmaintained rig produces tests that pass or fail without meaningfully predicting real-world controller behavior.

**Related Topics**

- Real-time operating systems and fixed-step solver design for HIL targets
- Fault injection matrix design for diagnostic coverage certification
- Plant model calibration against physical test/dynamometer data
- Rig configuration management and traceability to controller software versions
- Signal conditioning and DAC/ADC calibration for sensor/actuator emulation
- Scheduling and resource management for shared HIL rig infrastructure