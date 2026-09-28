## Integration Testing Across Hardware Boundaries

### Overview

Integration testing across hardware boundaries validates that multiple modules — often spanning different processors, buses, or physical subsystems — correctly exchange data and coordinate behavior once combined, in contrast to unit testing, which verifies isolated logic with mocked dependencies. In robotic and cyber-physical systems, "hardware boundaries" refers to the physical and electrical interfaces where one subsystem's output becomes another subsystem's input: a sensor board handing data to a compute module over I2C, a motor driver receiving commands over CAN, or a perception computer publishing to a motion controller over Ethernet.

The defining challenge is that many defects only manifest at the boundary itself — timing mismatches, protocol misinterpretation, electrical noise, and unit/scaling errors — and are invisible to unit tests that mock those same boundaries away.

### Key Points

- Integration tests exercise **real communication paths** (buses, network protocols, message-passing middleware) between components, rather than mocking them as unit tests do.
- A **hardware boundary** is any interface where signal representation, timing domain, or physical medium changes — bus-to-bus, board-to-board, processor-to-processor, or software-to-firmware.
- Integration testing sits between unit tests and full SIL/HIL system tests in the testing pyramid, and is where **cross-boundary contract violations** (wrong units, incorrect byte ordering, timing assumptions) are most commonly caught.
- Effective integration testing requires **explicit interface contracts** (message schemas, timing budgets, electrical specifications) that can be tested against directly.

### Where Integration Testing Fits

```mermaid
flowchart TB
    UNIT["Unit Tests
(single module, mocked boundaries)"]
    INTEG["Integration Tests
(real buses/protocols between
real or realistic-fidelity modules)"]
    SIL["Software-in-the-Loop
(full controller stack + simulated plant)"]
    HIL["Hardware-in-the-Loop
(full controller stack + real-time simulator)"]
    FIELD["Field Testing"]

    UNIT --> INTEG --> SIL --> HIL --> FIELD
```

Integration tests specifically target the transitions unit tests deliberately avoid: they verify that what module A actually sends is what module B actually expects, over the real transport mechanism connecting them.

### Types of Hardware Boundaries in Robotic Systems

```mermaid
flowchart LR
    subgraph Sensing["Sensing Subsystem"]
        IMU["IMU"] -- "SPI/I2C" --> SENSORMCU["Sensor MCU"]
    end
    subgraph Compute["Compute Subsystem"]
        SENSORMCU -- "UART/CAN" --> SBC["Single-Board Computer
(runs perception/planning)"]
    end
    subgraph Actuation["Actuation Subsystem"]
        SBC -- "Ethernet/EtherCAT" --> MOTORCTRL["Motor Controller"]
        MOTORCTRL -- "PWM/Current Loop" --> MOTOR["Motor + Encoder"]
    end
```

Each arrow in this diagram represents a hardware boundary: a distinct protocol, timing domain, and often a distinct electrical standard, each of which is a candidate for boundary-specific integration testing rather than being assumed correct by extension from unit tests on either side.

Common boundary categories:

| Boundary Type | Example | Typical Failure Modes |
| --- | --- | --- |
| Sensor-to-MCU | IMU over SPI/I2C | Clock stretching, register misconfiguration, endianness mismatch |
| MCU-to-compute | Sensor board to SBC over UART/CAN | Baud rate mismatch, framing errors, buffer overrun under load |
| Compute-to-compute | Perception node to planner over ROS 2/DDS | Message schema drift, QoS mismatch, serialization incompatibility |
| Compute-to-actuator | Motion controller to motor drive over EtherCAT | Cycle time violations, byte-order/unit mismatches, address map errors |
| Software-to-firmware | Application layer to embedded firmware via shared memory or IPC | Race conditions, stale data reads, structure padding/alignment mismatches |

### Defining Interface Contracts

Integration tests are only as good as the interface contract they test against. A contract should specify, for every boundary: message/data format, units and scaling, timing/rate requirements, and error/fault signaling behavior.

**Example** — an interface contract for a sensor-to-compute boundary, expressed as a schema with explicit units:

```yaml
# imu_data_contract.yaml
interface: imu_to_compute
transport: CAN
message_id: 0x210
rate_hz: 200
fields:
  - name: accel_x
    type: int16
    unit: milli_g          # NOT raw ADC counts, NOT m/s^2 — must be pre-scaled by sender
    scale_factor: 0.001     # raw_value * scale_factor = milli_g -> g
  - name: gyro_z
    type: int16
    unit: milli_deg_per_sec
    scale_factor: 0.001
  - name: timestamp_us
    type: uint32
    unit: microseconds
    epoch: sensor_boot       # NOT system epoch — receiver must apply offset
fault_signaling:
  stale_data_timeout_ms: 20  # receiver must flag fault if no message within this window
```

Encoding the contract explicitly (units, scaling, epoch reference, timeout behavior) turns ambiguous assumptions into testable assertions — a large share of real cross-boundary defects are unit or scaling mismatches that a contract like this makes trivially checkable.

### Example: Integration Test Against a Real Bus

**Example** — a Python integration test validating that a real CAN-connected motor controller correctly interprets velocity commands sent from the compute side, run against physical hardware or a bus-level simulator rather than a mock:

```python
import can
import pytest
import time

@pytest.fixture
def can_bus():
    bus = can.interface.Bus(channel="can0", bustype="socketcan")
    yield bus
    bus.shutdown()

def test_motor_controller_acks_velocity_command(can_bus):
    """Integration test: sends a real CAN frame to the physical motor controller
    and verifies a real acknowledgment frame is received within the timing budget."""
    velocity_cmd = can.Message(
        arbitration_id=0x300,
        data=[0x01, 0x00, 0x64, 0x00, 0x00, 0x00, 0x00, 0x00],  # cmd=SET_VELOCITY, value=100
        is_extended_id=False,
    )
    can_bus.send(velocity_cmd)

    ack = can_bus.recv(timeout=0.05)  # contract specifies 50ms max ack latency

    assert ack is not None, "No acknowledgment received within timing budget"
    assert ack.arbitration_id == 0x301, "Unexpected response ID"
    assert ack.data[0] == 0x01, "Controller did not acknowledge SET_VELOCITY command"

def test_motor_controller_rejects_out_of_range_velocity(can_bus):
    """Verifies fault signaling behavior at the boundary for an invalid command."""
    invalid_cmd = can.Message(
        arbitration_id=0x300,
        data=[0x01, 0xFF, 0xFF, 0x00, 0x00, 0x00, 0x00, 0x00],  # value exceeds valid range
        is_extended_id=False,
    )
    can_bus.send(invalid_cmd)

    ack = can_bus.recv(timeout=0.05)
    assert ack.data[0] == 0xFE, "Controller should NACK out-of-range command"
```

This test exercises the real CAN transport and real (or bus-simulated) motor controller firmware — it will catch defects such as incorrect byte ordering, scaling errors, or missing bounds checking that a mocked unit test would never expose, because the mock would simply return whatever the test author assumed was correct.

### Test Environment Strategies

Integration testing across hardware boundaries can be conducted at several fidelity levels, trading realism for practicality:

| Strategy | Description | When to Use |
| --- | --- | --- |
| **Bench-level integration** | Real boards/modules connected on a test bench, outside the full mechanical assembly | Early boundary validation once both sides of a boundary have working prototypes |
| **Bus simulator / protocol analyzer** | A tool (e.g., a CAN bus simulator) stands in for one side of the boundary, injecting scripted traffic | Testing one module's boundary behavior before the counterpart module exists |
| **Partial HIL rig** | One or two real boards connected to a real-time simulator standing in for the rest of the system | Validating a specific boundary's timing behavior under realistic load |
| **Full system integration** | All hardware boundaries present simultaneously, on the actual or near-final mechanical platform | Late-stage validation before field testing, closest to real operating conditions |

[Inference] Teams commonly progress through these levels roughly in the order listed, since each stage isolates a smaller number of variables and is cheaper to debug than the next, though the exact progression depends on hardware availability and program schedule constraints.

### Common Failure Categories Specific to Hardware Boundaries

- **Timing domain mismatches**: one side assumes a synchronous, bounded-latency response; the real link introduces jitter, retries, or bus arbitration delay not present in any mock.
- **Electrical/signal integrity issues**: noise, ground loops, or cable length effects that corrupt data intermittently — a category of defect that by definition cannot appear in software-only testing.
- **Endianness and structure packing mismatches**: particularly common when the two sides of a boundary are implemented in different languages or on different processor architectures with different default alignment/padding rules.
- **Version and schema drift**: one side of the boundary is updated (e.g., a new firmware version changes a message field) while the other side's integration tests are not updated to match, allowing a boundary contract violation to pass undetected until deployment.
- **Resource contention under combined load**: a bus or processor that performs correctly under each subsystem's individual test load may violate timing budgets once multiple subsystems' combined real traffic is present — a failure mode integration testing is specifically positioned to catch, since unit tests test each producer/consumer in isolation.

### Tooling Landscape

| Category | Examples | Notes |
| --- | --- | --- |
| Bus analyzers/injectors | PCAN, Vector CANoe/CANalyzer, Saleae logic analyzers | Used to inject scripted traffic and inspect real bus timing during integration tests |
| Middleware-level integration testing | ROS 2 `launch_testing`, DDS QoS validation tools | Validates message-passing behavior across real node boundaries, including QoS/serialization mismatches |
| Contract/schema validation | JSON Schema, Protocol Buffers with `.proto` definitions, DBC files (CAN) | Encodes the interface contract in a machine-checkable form usable by both test and production code |
| Continuous integration with hardware | Hardware-in-the-loop CI runners (e.g., self-hosted CI agents wired to bench hardware) | Runs boundary-crossing integration tests automatically on every commit against real or bench hardware |

[Unverified] Specific vendor tool feature sets and supported protocols change over product releases; consult current vendor documentation for capability claims relevant to a specific toolchain selection.

### Conclusion

Integration testing across hardware boundaries closes the gap unit testing deliberately leaves open: it validates that the real transport, real timing, and real electrical behavior between two subsystems actually match the assumptions each side's unit tests encoded as mocks. Making interface contracts explicit — units, scaling, timing budgets, and fault signaling — turns boundary-crossing defects from intermittent field failures into reproducible, automatable test assertions, and positions the system for the next validation stage of SIL and HIL testing with a materially lower rate of "surprise" integration defects.

**Related Topics**

- Interface contract and schema definition practices (Protocol Buffers, DBC files, JSON Schema)
- Bus analyzers and traffic injection tools (CANoe, Saleae, PCAN)
- DDS Quality of Service (QoS) configuration and mismatch failure modes
- Hardware-in-the-loop CI pipelines with bench-connected test runners
- Timing budget analysis across multi-hop communication chains
- Endianness and structure packing pitfalls in cross-language embedded interfaces