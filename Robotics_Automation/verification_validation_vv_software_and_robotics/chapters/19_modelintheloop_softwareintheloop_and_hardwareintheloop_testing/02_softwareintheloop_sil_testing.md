## Software-in-the-Loop (SIL) Testing

### Definition and Purpose

Software-in-the-Loop (SIL) testing executes the actual production source code — or a compiled version of it — against a simulated environment on a host development machine, without any target embedded hardware present. The controller software (typically auto-generated or hand-written C/C++ from a model, or the final application code) is compiled for the host platform (x86/x64) and linked against a plant/environment simulation, allowing behavioral verification of the real code logic before it is cross-compiled for the target microcontroller or robot compute unit.

SIL sits between Model-in-the-Loop (MIL) — where only an abstract model of the controller runs against a simulated plant — and Hardware-in-the-Loop (HIL) — where the compiled target binary runs on real or emulated target hardware against a real-time simulated plant. SIL's role is to verify that the transition from model/design to source code preserved intended behavior, catching implementation, compiler, and integer/fixed-point arithmetic defects early, while iteration is still fast and cheap.

### Position in the V-Model / Testing Progression

$$\text{MIL} \rightarrow \text{SIL} \rightarrow \text{PIL} \rightarrow \text{HIL}$$

- **MIL (Model-in-the-Loop):** Controller algorithm as a block diagram/model (e.g., Simulink) tested against a plant model. No code exists yet.
- **SIL (Software-in-the-Loop):** Generated or hand-written source code, compiled for the host, tested against the same (or a refined) plant model. Validates code correctness relative to the model.
- **PIL (Processor-in-the-Loop):** The same source code cross-compiled for the target processor (or an instruction-set simulator/emulator of it), still interacting with a host-run plant model. Validates compiler/target-specific behavior (word size, endianness, optimization effects).
- **HIL (Hardware-in-the-Loop):** Target binary runs on actual target hardware, interfaced in real time with a plant simulator (often on dedicated real-time hardware with I/O). Validates timing, electrical interfacing, and real-time constraints.

Each stage progressively closes the gap between the algorithm and its physical realization while progressively increasing cost and setup complexity, which is why defects are intentionally pushed left toward SIL wherever possible.

### Key Points

- **No target hardware required:** Everything executes on the development workstation or a CI runner, enabling fast, parallel, and inexpensive test execution.
- **Real source code, not the abstract model:** Unlike MIL, SIL exercises the code that will (after cross-compilation) actually run on the embedded target — including generated code artifacts, integer/fixed-point math, lookup tables, and manually written glue code.
- **Deterministic and repeatable:** Because it runs on a general-purpose OS without real-time constraints, SIL tests are typically deterministic step-synchronous simulations, well-suited to regression testing and continuous integration.
- **Environment fidelity varies:** The plant/environment model can range from simple analytic equations to high-fidelity physics engines (e.g., for robotics: rigid-body dynamics, sensor noise models, actuator dynamics).
- **Coverage instrumentation is easy:** Since code runs natively on the host, standard host-based tools (gcov/lcov, Valgrind, sanitizers, static analyzers) can be applied directly to the target's source code.
- **Not timing-representative:** SIL does not validate real-time scheduling, interrupt latency, bus timing, or hardware-specific I/O behavior — that is deferred to PIL/HIL.

### Typical SIL Architecture

```mermaid
flowchart LR
    subgraph Host_Machine["Host Development Machine (svg_diagram)"]
        direction LR
        SUT["Controller Source Code<br/>(compiled for host)"]
        PLANT["Plant / Environment Model<br/>(dynamics, sensors, actuators)"]
        HARNESS["Test Harness / Scheduler<br/>(step synchronization, I/O stubs)"]
        LOG["Logging & Assertion Engine"]
    end
    HARNESS -->|"sets inputs"| SUT
    SUT -->|"actuator commands"| PLANT
    PLANT -->|"sensor feedback"| SUT
    HARNESS -->|"advances sim time"| PLANT
    SUT --> LOG
    PLANT --> LOG
    LOG -->|"pass/fail, coverage"| REPORT["Test Report"]
```

Two dominant integration patterns exist:

1. **Co-simulation harness:** The controller code and plant model are compiled into a single executable; a top-level scheduler alternates calling the controller's `step()` and the plant's `step()` functions at a fixed time interval $\Delta t$.
2. **Interface-stubbed SIL:** Hardware abstraction layer (HAL) functions (e.g., `read_adc()`, `write_pwm()`) that would normally touch registers are replaced with stub/mock implementations that read from or write to the plant model, leaving the application logic layer untouched.

### Workflow

1. **Code acquisition:** Obtain the production source — either auto-generated (e.g., from a Simulink/Stateflow model via embedded code generation) or hand-authored application code.
2. **Host compilation:** Compile the source for the host architecture using a standard host compiler (GCC/Clang/MSVC), substituting hardware-dependent headers with host-safe equivalents or stubs.
3. **Plant/environment binding:** Link or interface the compiled controller against a plant model, commonly implemented in the same language, or bridged via a co-simulation interface (e.g., FMI/FMU, Python bindings, or a custom shared-memory protocol).
4. **Test case execution:** Drive the simulation using scripted input scenarios (nominal, boundary, fault-injection) and step the co-simulation loop for a defined duration or until a termination condition.
5. **Result verification:** Compare recorded signals against expected trajectories/tolerances (often the same reference outputs produced during MIL, to confirm model-code equivalence — "back-to-back" testing).
6. **Coverage and static analysis:** Collect code/branch/MC-DC coverage metrics and run memory-safety tooling since the host build supports it natively.
7. **Regression integration:** Package the SIL test suite into CI so every code change is automatically re-verified before promotion to PIL/HIL stages.

### Back-to-Back (Model-Code Equivalence) Testing

A central SIL activity in model-based development workflows is **back-to-back testing**: the same input vectors are applied to both the MIL model and the SIL-compiled code, and outputs are compared within a tolerance band.

$$\left| y_{\text{SIL}}(t) - y_{\text{MIL}}(t) \right| \leq \epsilon$$

Discrepancies beyond $\epsilon$ typically indicate:

- Fixed-point/floating-point quantization differences introduced during code generation.
- Compiler-specific rounding or evaluation-order differences.
- Manual coding errors in hand-written portions not covered by auto-generation.
- Numerical solver mismatches between the model's simulation solver and the code's discrete-time implementation.

This activity is frequently mandated by safety standards in automotive (ISO 26262), aerospace (DO-178C, where it appears as part of source-to-object code traceability arguments), and industrial robotics functional safety (IEC 61508 / ISO 10218) as objective evidence of correct code generation and implementation.

### Example: SIL Test Harness (Conceptual, C-style pseudocode)

```c
// Controller under test (production code, compiled for host)
#include "pid_controller.h"

// Simple plant model: first-order system dx/dt = (-x + K*u) / tau
typedef struct { double x, K, tau; } PlantState;

void plant_step(PlantState *p, double u, double dt) {
    double dx = (-p->x + p->K * u) / p->tau;
    p->x += dx * dt;
}

int main(void) {
    PIDController ctrl;
    PlantState plant = {.x = 0.0, .K = 2.0, .tau = 0.5};
    PID_Init(&ctrl, /*Kp=*/1.2, /*Ki=*/0.8, /*Kd=*/0.05);

    double dt = 0.01;      // 10 ms fixed step, matches target scheduler rate
    double setpoint = 5.0;
    FILE *log = fopen("sil_run.csv", "w");

    for (int step = 0; step < 2000; step++) {   // 20 s simulated time
        double measurement = plant.x;
        double control_output = PID_Update(&ctrl, setpoint, measurement, dt);
        plant_step(&plant, control_output, dt);

        fprintf(log, "%.3f,%.5f,%.5f\n", step * dt, measurement, control_output);

        // Inline assertion example: overshoot bound check
        if (measurement > setpoint * 1.20) {
            fprintf(stderr, "FAIL: overshoot exceeded 20%% at t=%.2f\n", step * dt);
            return 1;
        }
    }
    fclose(log);
    return 0;
}
```

This harness compiles `pid_controller.c` — the exact file destined for the embedded target — directly on the host, alongside a lightweight plant model, and asserts a behavioral bound (overshoot) purely in software, without any target hardware.

### Fault Injection in SIL

Because the plant model and HAL stubs are fully controllable software constructs, SIL is well suited for injecting conditions difficult or unsafe to reproduce on real hardware:

- Sensor dropout or stuck-at values (e.g., forcing an encoder reading to freeze).
- Actuator saturation or degraded response.
- Communication bus errors (dropped CAN frames, corrupted checksums) via the stubbed HAL layer.
- Out-of-range or NaN/Inf propagation to verify defensive coding (input validation, watchdogs).

[Inference] The practical value of fault injection at the SIL stage is generally considered highest for logic-level fault handling (e.g., detection and fallback state transitions), since timing-dependent fault responses are better validated at PIL/HIL where real scheduling and I/O latency are present.

### SIL for Robotics-Specific Applications

In robotics, SIL commonly integrates the controller/software stack with rigid-body dynamics and sensor simulators rather than simple transfer-function plants:

- **Physics engines / simulators:** Gazebo, MuJoCo, PyBullet, or Webots can serve as the "plant" for a robot's control stack, providing realistic multi-body dynamics, contact forces, and sensor emulation (LIDAR, cameras, IMU).
- **Middleware-in-the-loop:** For ROS/ROS 2-based stacks, SIL often means running the actual navigation/control nodes unmodified against a simulated robot description (URDF/SDF) and simulated sensor topics, exercising the same message-passing code paths used on the physical robot.
- **Behavioral and mission-level SIL:** For autonomous systems, SIL extends beyond low-level control loops to validate perception-to-planning-to-actuation pipelines against synthetic or replayed sensor data streams.

### Advantages

- Low cost and no hardware dependency; scales easily across parallel CI workers.
- Fast iteration cycles compared to PIL/HIL.
- Full observability: internal variables, memory, and state can be inspected/logged without instrumentation constraints imposed by embedded targets.
- Enables aggressive fault injection and edge-case exploration safely.
- Supports host-native tools for coverage, static analysis, and dynamic memory checking.

### Limitations

- Does not validate target-specific numerical behavior (e.g., differences between host double-precision floating point and target fixed-point or single-precision arithmetic) — this gap is addressed at the PIL stage.
- No real-time scheduling, interrupt, or bus-timing verification.
- Hardware-dependent code paths (register access, DMA, low-level drivers) must be stubbed, meaning that portion of the code remains unverified until HIL.
- Fidelity of results is bounded by the fidelity of the plant/environment model; an inaccurate plant model can mask real defects or produce false failures.

### Related Standards and Practices

- **ISO 26262 (automotive functional safety):** References model-code equivalence testing (an outcome typically achieved through SIL back-to-back testing) as verification evidence for ASIL-classified software components.
- **DO-178C (airborne software):** Supports structural coverage analysis (statement, decision, MC/DC) that is frequently gathered during host-based SIL execution before object-code-level verification.
- **IEC 61508 / ISO 10218/15066 (industrial and collaborative robot safety):** SIL-stage testing of safety-related control functions (e.g., speed/separation monitoring logic) supports systematic capability arguments prior to hardware integration.

**Next Steps**

- Processor-in-the-Loop (PIL) Testing
- Hardware-in-the-Loop (HIL) Testing
- Back-to-Back Testing and Model-Code Equivalence Metrics
- Fixed-Point vs. Floating-Point Numerical Verification
- Code Coverage Metrics (Statement, Branch, MC/DC) in Embedded Verification
- Fault Injection Techniques for Embedded and Robotic Systems
- Continuous Integration Pipelines for Embedded V&V