## Built-in Self-Test (BIST) Design for Modules


### Overview

Built-in self-test (BIST) is the practice of embedding diagnostic test logic directly into a module — hardware, firmware, or software — so the module can autonomously verify its own correct operation without external test equipment or a human-driven test procedure. BIST is distinct from the fault detection mechanisms covered under fault isolation techniques (heartbeats, watchdogs, staleness checks), which detect a module's *absence* or *unresponsiveness* from the outside; BIST instead asks the module to actively verify its *own internal correctness* from the inside, at a level of detail an external observer cannot infer purely from the module's outputs.

### BIST Categories

```mermaid
flowchart TD
    A[Built-In Self-Test] --> B[Power-On Self-Test - POST]
    A --> C[Periodic/Continuous Self-Test]
    A --> D[On-Demand Diagnostic Self-Test]
    B --> E[Runs Once at Startup/Boot]
    C --> F[Runs Repeatedly During Normal Operation]
    D --> G[Triggered by Operator or Maintenance Procedure]
```

- **Power-on self-test (POST)**: executed once during module initialization/boot, verifying the module's hardware and initial state are correct before the module is allowed to enter normal operation — the robotics analog of the POST sequence in conventional computing hardware.
- **Periodic/continuous self-test**: executed repeatedly during normal operation, often in idle cycles or at a low duty cycle relative to the module's primary function, to detect degradation or intermittent faults that only manifest after extended operation rather than at startup.
- **On-demand diagnostic self-test**: triggered explicitly (by an operator, a maintenance procedure, or a RoboOps remote diagnostic command as described under RoboOps) for deeper diagnostic investigation, typically more invasive or time-consuming than the always-on periodic tests and thus not run continuously.

### Power-On Self-Test Design

POST verifies that a module's hardware and firmware are in a known-good state before the module is trusted to participate in normal system operation — critical because a module with an undetected hardware fault that proceeds directly into normal operation can produce plausible-looking but incorrect output rather than an obvious failure.

```python
class IMUModule:
    def power_on_self_test(self) -> BISTResult:
        results = BISTResult()
        results.add("memory_check", self._verify_memory_integrity())
        results.add("sensor_range_check", self._verify_sensor_within_expected_range())
        results.add("communication_check", self._verify_bus_communication())
        results.add("calibration_checksum", self._verify_calibration_data_checksum())
        return results

    def _verify_sensor_within_expected_range(self) -> bool:
        # A stationary IMU should read gravity magnitude within a known
        # tolerance band — a sensor reading wildly outside this range at
        # startup indicates a hardware fault, not a runtime disturbance
        reading = self.read_raw_accelerometer()
        magnitude = compute_magnitude(reading)
        return abs(magnitude - EXPECTED_GRAVITY_MAGNITUDE) < GRAVITY_TOLERANCE
```

The sensor-range-check pattern above illustrates a general POST design principle: rather than merely verifying the module *responds* (a weaker test), POST should verify the module's response is *physically plausible* given a known, controlled initial condition — a stationary IMU reading gravity magnitude is a known-good reference the module can check itself against without any external test equipment.

### Continuous/Periodic Self-Test Design

Periodic self-tests run during normal operation and must be designed to avoid interfering with the module's primary function, since the test exists to increase confidence in ongoing correctness, not to degrade the very operation it is verifying:

```python
class MotorControllerModule:
    def periodic_self_test(self):
        # Runs during low-activity windows, not during active motion commands
        if self.is_currently_commanding_motion():
            return  # defer test to avoid interfering with active operation

        results = BISTResult()
        results.add("encoder_consistency", self._verify_encoder_matches_commanded_position())
        results.add("current_sensor_offset", self._verify_zero_current_at_rest())
        results.add("watchdog_circuit", self._verify_watchdog_resets_correctly())
        self._publish_bist_status(results)
```

$$d_{test} \ll T_{primary}$$

A key design constraint is that the self-test's execution duration $d_{test}$ must remain small relative to the module's primary operating cycle $T_{primary}$ (or be scheduled during genuinely idle windows, as above), since a self-test consuming a significant fraction of the module's available compute or timing budget defeats its own purpose by degrading the primary function it is meant to help assure.

### On-Demand Diagnostic Self-Test Design

Deeper diagnostic tests — potentially more invasive, time-consuming, or requiring the module to enter a non-operational diagnostic mode — are reserved for explicit invocation, typically during maintenance windows or in response to a suspected fault surfaced through other means (e.g., a RoboOps anomaly detection trigger, as covered under RoboOps):

```python
def on_demand_full_diagnostic(self) -> BISTResult:
    # This test suite may take the module offline briefly — never
    # run automatically during normal operation
    self.enter_diagnostic_mode()
    results = BISTResult()
    results.add("full_range_sweep", self._sweep_actuator_full_range_and_verify_encoder())
    results.add("thermal_response", self._verify_thermal_sensor_response_to_known_load())
    results.add("communication_stress", self._verify_bus_under_saturated_load())
    self.exit_diagnostic_mode()
    return results
```

The explicit `enter_diagnostic_mode()`/`exit_diagnostic_mode()` bracketing is a deliberate safety discipline: a module should never silently enter a state where it stops performing its normal safety-relevant function in order to run diagnostics, without that transition being an explicit, auditable, and reversible state change.

### BIST Result Reporting and Integration With Fault Isolation

BIST results should feed into the same health-reporting infrastructure described under fault isolation techniques, rather than existing as an isolated diagnostic silo only checked manually:

```mermaid
flowchart TD
    A[Module BIST Execution] --> B[BIST Result]
    B --> C{All Checks Pass?}
    C -- Yes --> D[Publish Healthy Status]
    C -- No --> E[Publish Degraded/Faulted Status with Specific Failed Check ID]
    D --> F[System Health Aggregation]
    E --> F
    F --> G[Fault Isolation / Degraded-Mode Response Logic]
```

Reporting the *specific failed check*, not merely an aggregate pass/fail, is a deliberate design choice: a module reporting "encoder_consistency check failed" gives downstream fault-response logic and RoboOps diagnostic tooling immediately actionable information, whereas an undifferentiated "module unhealthy" status requires additional investigation to even determine which subsystem is implicated.

### BIST Coverage Design: What to Test

Effective BIST design requires identifying which internal faults are both (a) plausible for the specific hardware/software involved and (b) not otherwise detectable from the module's external behavior alone:

| Fault Class | Example BIST Check |
| --- | --- |
| Memory corruption | Checksum/CRC verification of critical firmware regions or calibration data |
| Sensor drift/miscalibration | Comparison against a known physical reference (e.g., gravity magnitude, a fixed calibration target) |
| Communication interface fault | Loopback test or known-response query over the bus |
| Actuator response fault | Commanded-vs-observed position/current consistency check |
| Timing/watchdog circuit fault | Deliberate watchdog timeout test verifying correct recovery behavior |
| Power supply integrity | Voltage rail monitoring against expected nominal range |

[Inference: the specific fault classes most worth testing are highly dependent on the module's actual hardware failure modes — a thorough BIST design process typically starts from a failure mode and effects analysis (FMEA) for the specific hardware rather than a generic checklist.]

### BIST and Safety-Critical Certification Contexts

In domains with formal functional safety requirements, BIST coverage is often not merely a good engineering practice but a documented requirement — regulatory and industry safety standards for safety-related systems frequently mandate diagnostic coverage metrics (the fraction of possible hardware faults detectable by the module's self-test mechanisms) as part of a certified safety case. [Unverified: specific standards and required diagnostic coverage thresholds vary significantly by industry, jurisdiction, and system safety classification, and should be confirmed against the applicable standard for a given deployment context rather than assumed from general practice.]

### BIST Failure Response Integration

A BIST failure, particularly at POST, must have a clearly defined consequence rather than being logged and otherwise ignored:

```mermaid
flowchart TD
    A[POST Executes at Module Startup] --> B{All Critical Checks Pass?}
    B -- Yes --> C[Module Enters Normal Operation]
    B -- No, Non-Critical Check Failed --> D[Enter Degraded Mode, Log Warning]
    B -- No, Safety-Critical Check Failed --> E[Refuse to Enter Operation, Alert Operator]
```

Distinguishing which failed checks are safety-critical (blocking normal operation entirely) versus which merely warrant a degraded-mode entry is a deliberate design decision made when the BIST suite is authored, not an ad-hoc judgment made at the moment of failure — this mirrors the degraded-mode contract discipline described under fault isolation techniques, applied specifically to self-detected internal faults rather than externally-observed collaborator faults.

### Common Pitfalls

- **BIST that only verifies responsiveness, not correctness**: a self-test that merely confirms a sensor or subsystem "responds to a query" without checking the response against a known-plausible value can pass even when the underlying hardware is subtly malfunctioning — the sensor-range-check pattern above exists specifically to avoid this weaker, less useful test.
- **Continuous self-tests that meaningfully degrade primary function performance**: a periodic BIST implementation that consumes excessive compute or timing budget relative to the module's primary operating cycle can itself become a source of the very degraded performance it is meant to help prevent.
- **Undifferentiated pass/fail reporting**: aggregating all BIST checks into a single boolean result discards diagnostically valuable information about which specific subsystem failed, slowing both automated fault-isolation response and human root-cause investigation.
- **No defined consequence for BIST failure**: implementing self-test logic that logs a failure without a corresponding, deliberately-designed response (blocking operation, entering degraded mode, alerting an operator) leaves the diagnostic information collected but functionally inert.

**Related Topics:**

- Failure mode and effects analysis (FMEA) as a basis for BIST coverage design
- Diagnostic coverage metrics in functional safety certification contexts
- Integration of BIST status reporting with system-wide health aggregation
- Watchdog and timing circuit self-verification techniques
- Degraded-mode contract design shared between BIST and external fault isolation
- On-demand diagnostic modes and their interaction with RoboOps remote diagnostics