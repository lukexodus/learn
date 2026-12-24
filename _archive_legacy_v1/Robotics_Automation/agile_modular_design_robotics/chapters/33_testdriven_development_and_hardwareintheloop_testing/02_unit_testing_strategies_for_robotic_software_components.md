## Unit Testing Strategies for Robotic Software Components


### Overview

Unit testing for robotic software is the practice of verifying individual components — algorithms, state machines, drivers' logical layers, message-handling code — in isolation, without a running robot, physics simulator, or hardware bus. Where Test-Driven Development is a *process discipline* (test-first, red-green-refactor), unit testing strategy is the *technical design* question of how to structure robotic components so they are unit-testable at all, and which testing techniques best suit each kind of component. The two are complementary: TDD tells you when to write the test; unit testing strategy tells you how to write a test that is fast, deterministic, and meaningful for code that will eventually run on physical hardware.

### The Core Constraint: Isolating Logic From I/O

Robotic components almost universally combine two concerns: **decision/computation logic** (control laws, planning algorithms, state transitions) and **I/O with the physical or middleware world** (reading a sensor bus, publishing a message, actuating a motor). Unit testing strategy for robotics centers on separating these cleanly, since only the former is unit-testable in the conventional sense.

```mermaid
flowchart TD
    A[Robotic Component] --> B[Computation/Decision Logic]
    A --> C[Hardware/Middleware I/O]
    B --> D[Unit Testable - Fast, Deterministic]
    C --> E[Requires Integration/Simulation/HIL Testing]
    D --> F[Isolated via Interface Abstraction]
    F --> C
```

### Component Classification for Testing Strategy

| Component Type | Example | Primary Unit Test Technique |
| --- | --- | --- |
| Pure algorithms | Coordinate transforms, path smoothing, geometric collision checks | Exact/deterministic assertions |
| Filters/estimators | Kalman filter, complementary filter, particle filter update step | Tolerance-based assertions over synthetic input sequences |
| State machines | Mission logic, fault-handling supervisor | Transition-table coverage testing |
| Message/interface handlers | Serialization, message validation, protocol parsing | Fuzzing and boundary-value testing |
| Hardware drivers (logical layer) | Command encoding, register mapping, checksum computation | Mocked bus/hardware interface |
| Control loops | PID controller, trajectory tracker | Simulated plant response over fixed time horizon |

### Pure Algorithm Testing

Deterministic, hardware-independent algorithms should be tested with exact or near-exact assertions and a broad set of edge cases, since there is no excuse for non-determinism at this layer:

```cpp
TEST(CoordinateTransform, ConvertsBodyFrameToWorldFrame) {
    Pose2D robot_pose{.x = 2.0, .y = 1.0, .theta = M_PI / 2};
    Point2D point_in_body_frame{.x = 1.0, .y = 0.0};
    Point2D result = transformToWorldFrame(point_in_body_frame, robot_pose);
    EXPECT_NEAR(result.x, 2.0, 1e-9);
    EXPECT_NEAR(result.y, 2.0, 1e-9);
}

TEST(CoordinateTransform, HandlesZeroRotation) {
    Pose2D robot_pose{.x = 0.0, .y = 0.0, .theta = 0.0};
    Point2D point{.x = 5.0, .y = 3.0};
    Point2D result = transformToWorldFrame(point, robot_pose);
    EXPECT_NEAR(result.x, 5.0, 1e-9);
    EXPECT_NEAR(result.y, 3.0, 1e-9);
}
```

Edge cases meriting explicit tests for this category include boundary angles (0, $\pi/2$, $\pi$, wraparound at $2\pi$), degenerate geometry (zero-length vectors, coincident points), and numerical edge conditions (near-singular matrix inversions in transform chains).

### Filter and Estimator Testing

Filters accumulate state over a sequence of inputs, so testing strategy must construct a **synthetic, fully controlled input sequence** with a known ground truth, then assert convergence within tolerance rather than exact output:

```python
def test_complementary_filter_rejects_accelerometer_noise_spike():
    filt = ComplementaryFilter(alpha=0.98)
    true_angle_deg = 10.0
    # Feed consistent gyro integration with one corrupted accelerometer sample
    for i in range(100):
        gyro_rate = 0.0  # stationary
        accel_angle = true_angle_deg if i != 50 else 45.0  # spike at sample 50
        filt.update(gyro_rate_dps=gyro_rate, accel_angle_deg=accel_angle, dt=0.01)
    # A single spike should be substantially attenuated, not fully tracked
    assert abs(filt.angle_estimate - true_angle_deg) < 1.0
```

This test encodes a specific, deliberate claim about robustness (a single-sample outlier should not swing the estimate) that would be invisible in a test only checking steady-state convergence — filter testing strategy should include both convergence tests and deliberate disturbance/outlier-rejection tests.

### State Machine Transition Coverage

For discrete mission/fault-handling logic, unit testing strategy should aim for **explicit transition coverage** — one test per valid transition, plus tests asserting that invalid transitions are correctly rejected or ignored:

```python
def test_invalid_transition_is_rejected():
    sm = MissionStateMachine(initial_state=State.IDLE)
    # TASK_COMPLETE is not a valid event from IDLE; state must not change
    sm.handle_event(Event.TASK_COMPLETE)
    assert sm.current_state == State.IDLE

def test_emergency_stop_preempts_any_state():
    for start_state in [State.IDLE, State.NAVIGATING, State.OBSTACLE_AVOIDANCE]:
        sm = MissionStateMachine(initial_state=start_state)
        sm.handle_event(Event.OBSTACLE_TOO_CLOSE)
        assert sm.current_state == State.EMERGENCY_STOP
```

The second test pattern — asserting a safety-critical transition holds *regardless of starting state* — is a testing strategy specific to safety-relevant state machines: rather than testing each starting state's happy path only, explicitly parametrize the safety-critical transition test across all reachable states to catch a missed case in the transition table.

### Message and Interface Handler Testing

Serialization/deserialization and protocol-parsing code benefits from **boundary-value and malformed-input testing**, since this code is often the boundary between trusted internal logic and less-trusted external input (another node, a sensor bus, a network message):

```cpp
TEST(MessageParser, RejectsChecksumMismatch) {
    auto raw_bytes = buildTestFrame(/*payload=*/{0x01, 0x02}, /*corrupt_checksum=*/true);
    auto result = parseFrame(raw_bytes);
    EXPECT_FALSE(result.has_value());
}

TEST(MessageParser, HandlesTruncatedFrame) {
    std::vector<uint8_t> truncated = {0xAA, 0x01};  // incomplete frame
    auto result = parseFrame(truncated);
    EXPECT_FALSE(result.has_value());
}

TEST(MessageParser, HandlesMaximumPayloadSize) {
    auto raw_bytes = buildTestFrame(/*payload=*/std::vector<uint8_t>(MAX_PAYLOAD_SIZE, 0xFF));
    auto result = parseFrame(raw_bytes);
    ASSERT_TRUE(result.has_value());
    EXPECT_EQ(result->payload.size(), MAX_PAYLOAD_SIZE);
}
```

Fuzz testing (feeding randomized or mutated byte sequences and asserting the parser never crashes, only accepts or cleanly rejects) is a natural extension for this component category, since parser robustness against malformed input has direct safety implications if a corrupted message could otherwise cause undefined behavior.

### Hardware Driver Logic Testing (Mocked Bus)

The logical layer of a hardware driver — command encoding, register address computation, response decoding — can be unit tested by mocking the underlying bus transport, isolating driver logic from the transport layer itself:

```cpp
class MockI2CBus : public II2CBus {
public:
    std::vector<uint8_t> last_written;
    std::vector<uint8_t> next_read_response;

    void write(uint8_t addr, const std::vector<uint8_t>& data) override {
        last_written = data;
    }
    std::vector<uint8_t> read(uint8_t addr, size_t len) override {
        return next_read_response;
    }
};

TEST(IMUDriver, EncodesReadRegisterCommandCorrectly) {
    MockI2CBus bus;
    IMUDriver driver(bus, /*device_addr=*/0x68);
    driver.readAccelerometer();
    EXPECT_EQ(bus.last_written, std::vector<uint8_t>{ACCEL_REGISTER_ADDR});
}

TEST(IMUDriver, DecodesRawAccelBytesToPhysicalUnits) {
    MockI2CBus bus;
    bus.next_read_response = {0x10, 0x00};  // raw sensor bytes
    IMUDriver driver(bus, 0x68);
    double accel_g = driver.readAccelerometer();
    EXPECT_NEAR(accel_g, expectedGFromRaw(0x1000), 1e-6);
}
```

This strategy validates the driver's *encoding/decoding correctness* independent of whether the physical bus and device behave as datasheet-specified — that latter question belongs to hardware-in-the-loop testing, covered separately.

### Control Loop Testing via Simulated Plant Response

Control loops occupy a boundary case: their logic is deterministic given a fixed input sequence, but meaningful correctness assertions (settling time, overshoot, steady-state error) require simulating a plant response rather than testing the controller in total isolation:

```python
def test_pid_controller_settles_within_tolerance():
    plant = SimulatedFirstOrderPlant(time_constant=0.5)
    controller = PIDController(kp=2.0, ki=0.5, kd=0.1)
    setpoint = 1.0
    state = 0.0
    for step in range(1000):
        control_signal = controller.update(setpoint - state, dt=0.01)
        state = plant.step(control_signal, dt=0.01)
    assert abs(state - setpoint) < 0.02  # steady-state error tolerance
```

$$M_p = \frac{x_{peak} - x_{ss}}{x_{ss}} \times 100\%$$

A control-loop unit test suite typically asserts bounds on standard control metrics — steady-state error, percent overshoot $M_p$, and settling time — against a *simplified, fast-executing* plant model, distinct from the higher-fidelity physics simulation used in later-stage simulation gating; the unit-test-tier plant model should be just realistic enough to validate the control law's mathematical properties, not to validate real-world physical behavior.

### Common Pitfalls

- **Testing against the real hardware bus in "unit" tests**: any test requiring a connected device is an integration test, not a unit test, regardless of what test runner it's registered in — mislabeling these degrades CI feedback speed and portability, as covered under automated build and test infrastructure.
- **Exact-equality assertions on filter/estimator output**: as with TDD practice generally, asserting bit-exact convergence values on inherently floating-point, noise-driven code produces brittle tests that break on irrelevant implementation changes.
- **Missing invalid-transition and fault-path coverage in state machines**: testing only valid, happy-path transitions leaves fault-handling and invalid-input-rejection logic unverified, which is disproportionately risky given that fault paths are exactly the code least likely to be exercised in normal operation.
- **Conflating driver logic tests with hardware behavior verification**: a passing mocked-bus driver test confirms encoding/decoding correctness, not that the physical device actually responds as the datasheet claims — treating the former as a substitute for hardware-in-the-loop verification is a category error with real safety implications.

**Related Topics:**

- Hardware abstraction interfaces and mock design patterns for drivers
- Fuzz testing strategies for message parsing and protocol handlers
- Transition-table coverage analysis for safety-critical state machines
- Simulated plant modeling for control loop unit tests
- Test-Driven Development discipline applied to robotics (process vs. structure)
- Hardware-in-the-loop testing as the verification layer beyond unit tests