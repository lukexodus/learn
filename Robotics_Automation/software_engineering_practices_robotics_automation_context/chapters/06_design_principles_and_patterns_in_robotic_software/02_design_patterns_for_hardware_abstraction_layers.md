## Design Patterns for Hardware Abstraction Layers

### Overview

A Hardware Abstraction Layer (HAL) is the architectural boundary that isolates high-level robotic software from the specifics of the physical hardware it controls, and its effectiveness depends heavily on the design patterns used to structure that boundary. While the Dependency Inversion Principle establishes the general rationale for HALs (high-level logic depends on abstractions, not concrete hardware details), this topic focuses on the specific, well-established design patterns—Strategy, Adapter, Factory, Bridge, and others—that provide concrete, battle-tested structures for implementing HALs in robotic codebases, along with the trade-offs each pattern introduces for real-time performance and testability.

### Strategy Pattern for Interchangeable Hardware Algorithms

**Use Case**: When multiple hardware variants or algorithms implement the same conceptual operation with different internal logic, and the choice can be made at runtime or configuration time.

```cpp
// Strategy interface
class IMotorCommutationStrategy {
public:
    virtual ~IMotorCommutationStrategy() = default;
    virtual void computeCommutation(double angle, double& phase_a,
                                     double& phase_b, double& phase_c) = 0;
};

class SixStepCommutation : public IMotorCommutationStrategy {
public:
    void computeCommutation(double angle, double& phase_a,
                             double& phase_b, double& phase_c) override {
        // six-step trapezoidal commutation logic
    }
};

class FieldOrientedControl : public IMotorCommutationStrategy {
public:
    void computeCommutation(double angle, double& phase_a,
                             double& phase_b, double& phase_c) override {
        // FOC sinusoidal commutation logic
    }
};

class MotorDriver {
    std::unique_ptr<IMotorCommutationStrategy> strategy_;
public:
    explicit MotorDriver(std::unique_ptr<IMotorCommutationStrategy> s)
        : strategy_(std::move(s)) {}
    void setStrategy(std::unique_ptr<IMotorCommutationStrategy> s) {
        strategy_ = std::move(s);
    }
};
```

**Key Points**

- Strategy is appropriate when the *interface* to the operation is stable across variants (same inputs/outputs) but the *algorithm* differs—well-suited to motor commutation schemes, different filtering algorithms, or different gripper grasp strategies selected by configuration.
- Runtime strategy swapping (via `setStrategy`) supports the feature-flag-gated behavior changes discussed in trunk-based development for continuously deployed robots, where a new control strategy can be enabled for a canary subset without a full rebuild.

### Adapter Pattern for Vendor-Specific Sensor/Actuator Integration

**Use Case**: When an existing, fixed vendor SDK or hardware interface must be made compatible with the system's internal abstract interface, without modifying either the vendor SDK or the internal interface's consumers.

```cpp
// System's internal abstract interface
class ILidarSensor {
public:
    virtual ~ILidarSensor() = default;
    virtual PointCloud getScan() = 0;
};

// Vendor SDK with an incompatible interface we cannot modify
class VendorLidarSDK {
public:
    VendorScanFormat fetchRawScan();  // vendor-specific format and method name
};

// Adapter bridges the incompatible interfaces
class VendorLidarAdapter : public ILidarSensor {
    VendorLidarSDK vendor_sdk_;
public:
    PointCloud getScan() override {
        VendorScanFormat raw = vendor_sdk_.fetchRawScan();
        return convertVendorFormatToPointCloud(raw);  // translation logic
    }
};
```

**Key Points**

- The Adapter pattern is the typical entry point for integrating third-party sensor/actuator SDKs (common in robotics, where vendor hardware rarely ships with an interface matching the system's internal conventions) without letting vendor-specific naming, data formats, or calling conventions leak into the rest of the codebase.
- Conversion logic inside the adapter (coordinate frame transforms, units conversion, data format translation) is a common source of subtle bugs—this logic should be unit-tested specifically and thoroughly, since it's the boundary where a vendor's conventions (e.g., a different coordinate handedness or units) are reconciled with the system's internal conventions.

### Factory Pattern for Hardware-Variant Instantiation

**Use Case**: When the specific concrete hardware implementation to instantiate depends on runtime configuration (hardware revision detected, deployment-specific config) rather than being known at compile time.

```cpp
class IImuSensor {
public:
    virtual ~IImuSensor() = default;
    virtual ImuReading read() = 0;
};

class ImuFactory {
public:
    static std::unique_ptr<IImuSensor> create(const HardwareConfig& config) {
        if (config.hardware_revision == "RevB") {
            return std::make_unique<BoschBMI088Driver>();
        } else if (config.hardware_revision == "RevC") {
            return std::make_unique<InvenSenseICM20948Driver>();
        }
        throw std::runtime_error("Unsupported hardware revision for IMU");
    }
};
```

**Key Points**

- Centralizing hardware-variant instantiation logic in a factory keeps the "which concrete driver for which hardware revision" decision in one place, directly supporting the hardware-variant compatibility matrix approach from firmware/software/config versioning—the factory can even be generated from or validated against the same compatibility matrix data.
- Failing loudly (throwing/erroring) on an unrecognized hardware revision, rather than silently defaulting to some implementation, prevents a misconfigured deployment from running with an incorrect driver undetected.

### Bridge Pattern for Decoupling Abstraction from Implementation Hierarchies

**Use Case**: When both the abstraction (what operations are conceptually available) and the implementation (how they're realized on specific hardware) need to vary independently, avoiding a combinatorial explosion of subclasses that Strategy or simple inheritance alone would produce.

```cpp
// Implementation hierarchy - hardware-specific communication
class ICommunicationBus {
public:
    virtual ~ICommunicationBus() = default;
    virtual void send(const std::vector<uint8_t>& data) = 0;
};
class CANBus : public ICommunicationBus { /* CAN-specific send() */ };
class EtherCATBus : public ICommunicationBus { /* EtherCAT-specific send() */ };

// Abstraction hierarchy - conceptual operation, bridged to any bus implementation
class ActuatorCommand {
protected:
    ICommunicationBus& bus_;
public:
    explicit ActuatorCommand(ICommunicationBus& bus) : bus_(bus) {}
    virtual void execute() = 0;
};
class SetPositionCommand : public ActuatorCommand {
public:
    using ActuatorCommand::ActuatorCommand;
    void execute() override { bus_.send(encodePositionCommand()); }
};
class SetVelocityCommand : public ActuatorCommand {
public:
    using ActuatorCommand::ActuatorCommand;
    void execute() override { bus_.send(encodeVelocityCommand()); }
};
```

**Key Points**

- Without Bridge, supporting N command types across M communication buses via inheritance alone would require N×M subclasses; Bridge decouples the two hierarchies so any command type can be paired with any bus implementation, needed particularly where a robotics platform must support multiple fieldbus protocols (CAN, EtherCAT, Modbus) across a family of actuator command types.

### Facade Pattern for Simplifying Complex Multi-Component Hardware Interaction

**Use Case**: When a high-level operation requires coordinating several hardware subsystems in a specific sequence, and consumers shouldn't need to know that sequencing detail.

```cpp
class GripperFacade {
    IPneumaticValve& valve_;
    IForceSensor& force_sensor_;
    IPositionSensor& position_sensor_;
public:
    GripperFacade(IPneumaticValve& v, IForceSensor& f, IPositionSensor& p)
        : valve_(v), force_sensor_(f), position_sensor_(p) {}

    GraspResult grasp(double target_force) {
        valve_.open();
        while (!position_sensor_.isClosed()) {
            if (force_sensor_.read() >= target_force) break;
        }
        return force_sensor_.read() >= target_force
            ? GraspResult::Success : GraspResult::Failure;
    }
};
```

**Key Points**

- The Facade hides the multi-sensor, multi-step coordination logic behind a single `grasp()` call—callers (e.g., a task-sequencing layer) interact with a simple, high-level operation rather than needing to know the specific valve/sensor choreography, which can change (a different gripper hardware revision with a different sensing approach) without affecting callers.

### Choosing Among These Patterns

| Situation | Recommended Pattern |
| --- | --- |
| Same interface, swappable algorithm/hardware variant, selected at runtime or config | Strategy |
| Reconciling a fixed vendor SDK with your internal interface | Adapter |
| Selecting a concrete hardware implementation based on runtime-detected config | Factory |
| Independent variation of "what operation" and "how it communicates" | Bridge |
| Simplifying a multi-step, multi-component hardware interaction sequence | Facade |

**Key Points**

- These patterns are frequently combined rather than used in isolation: a Factory might instantiate a concrete Adapter-wrapped vendor driver, exposed behind a Strategy interface, and coordinated within a Facade—the patterns address different, complementary structural concerns rather than being competing alternatives for the same problem.

### Performance and Real-Time Considerations

**Key Points**

- All of these patterns typically rely on virtual dispatch (or equivalent runtime indirection) to achieve their flexibility, introducing a small per-call overhead and complicating static worst-case-execution-time analysis, similarly to the OCP/DIP tension discussed for SOLID principles generally.
- For the tightest real-time control loops, teams sometimes implement these same structural patterns using compile-time polymorphism (C++ templates with `constexpr`/CRTP) to preserve the abstraction and hardware-variant benefits while eliminating runtime dispatch cost—at the expense of longer compile times and, typically, a separate binary per hardware variant rather than one binary capable of runtime hardware detection.
- The choice between runtime and compile-time implementations of these patterns should be made deliberately per use case (is this HAL boundary on a hard real-time path, or a configuration/initialization-time path where runtime dispatch cost is irrelevant) rather than defaulting uniformly to one approach across the entire codebase.

### Testability Benefits

**Key Points**

- Every pattern above enables substituting a mock/simulated implementation behind the same abstract interface for unit and HIL-adjacent testing—a mock `ICommunicationBus` can validate `ActuatorCommand` logic without real hardware, a mock `IImuSensor` (returned by a test-configured Factory) can validate `StateEstimator` logic with synthetic IMU data—directly supporting the component-level and simulation-based testing strategies used throughout robotics development.

### Common Anti-Patterns

- **Leaking vendor-specific types or naming conventions through an Adapter's public interface**, defeating the purpose of the abstraction by still coupling consumers to vendor-specific details.
- **Using Factory to instantiate hardware implementations without a fail-loud default for unrecognized configuration**, risking silent misconfiguration in the field.
- **Applying Bridge where a simpler Strategy would suffice** (i.e., when only one hierarchy actually varies), adding unnecessary structural complexity.
- **Choosing virtual-dispatch-based pattern implementations uniformly across all code, including microsecond-budget control loops**, without evaluating whether a compile-time-polymorphic alternative is warranted for that specific timing-critical path.
- **Facades that leak internal coordination failure modes as generic, unhelpful errors**, obscuring which specific hardware subsystem failed during a multi-step operation—facades should preserve enough diagnostic detail for fault investigation even while simplifying the calling interface.

**Conclusion**

Strategy, Adapter, Factory, Bridge, and Facade each address a distinct structural need in building a robotics Hardware Abstraction Layer—interchangeable algorithms, vendor SDK reconciliation, runtime-configured hardware selection, independently-varying operation/communication hierarchies, and simplified multi-component coordination, respectively—and are frequently composed together rather than used as isolated alternatives. Each introduces some runtime indirection cost that should be weighed deliberately against real-time budget constraints on a per-boundary basis, with compile-time polymorphic alternatives available where that cost genuinely matters, while the substitutability these patterns provide is what makes component-level and simulated testing practical without requiring physical hardware for every test.

**Related Topics**

- SOLID Principles Applied to Robotic Codebases
- Component-Based Software Engineering for Robots
- Branching Strategies for Hardware-Coupled Codebases
- Versioning Firmware, Software, and Configuration Together
- Hardware-in-the-loop (HIL) test infrastructure design
- Real-time scheduling and worst-case execution time analysis