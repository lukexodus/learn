## Processor-in-the-Loop (PIL) Testing

### Definition and Purpose

Processor-in-the-Loop (PIL) testing executes the production embedded source code after cross-compilation for the actual target processor (or an instruction-accurate simulator/emulator of that processor), while the plant/environment model continues to run on the host development machine. Data is exchanged each simulation step between the host-resident plant model and the target-resident (or emulated-target) controller code, typically over a communication channel such as serial/UART, JTAG, SPI, Ethernet, or a debugger interface.

PIL closes the verification gap that Software-in-the-Loop (SIL) — where code is compiled and run natively on the host — cannot address: it exposes defects arising specifically from cross-compilation, target instruction sets, word length, memory layout, and target-specific arithmetic (e.g., fixed-point or single-precision floating point), without yet requiring the full real-time I/O and electrical integration demanded by Hardware-in-the-Loop (HIL) testing.

### Position in the V-Model / Testing Progression

$$\text{MIL} \rightarrow \text{SIL} \rightarrow \text{PIL} \rightarrow \text{HIL}$$

- **MIL (Model-in-the-Loop):** Abstract controller model tested against a plant model; no source code exists yet.
- **SIL (Software-in-the-Loop):** Production source code compiled for the host, run against a host-based plant model; verifies code logic against the model.
- **PIL (Processor-in-the-Loop):** The same source code cross-compiled for the target processor (or run on a cycle/instruction-accurate simulator of it), interacting with a host-run plant model; verifies target-specific numerical and compilation effects.
- **HIL (Hardware-in-the-Loop):** Target binary executes on real target hardware, interfaced in real time with a plant simulator with real I/O; verifies timing, electrical interfacing, and real-time scheduling.

PIL is the stage where the question shifts from "is the algorithm correctly implemented in code?" (SIL's concern) to "does the code behave identically once compiled and executed by the actual target instruction set and memory model?"

### Two PIL Variants

1. **On-target PIL:** The cross-compiled binary is flashed onto or loaded into RAM on the actual target microcontroller/SoC/DSP. A monitor/stub program on the target receives step inputs from the host, invokes the controller's step function, and returns outputs — all via a debug or communication link.
2. **Instruction Set Simulator (ISS) PIL:** Instead of physical silicon, a cycle-accurate or instruction-accurate simulator of the target architecture (e.g., an ARM Cortex-M ISS, a DSP simulator) executes the cross-compiled binary. This variant is useful when target hardware is scarce, still in development, or needs to run in parallel across many CI jobs.

[Inference] On-target PIL is generally considered to give the highest-fidelity numerical and memory-behavior results since it uses the real silicon, while ISS-based PIL trades a small amount of fidelity (particularly around peripheral timing quirks) for scalability and availability.

### Architecture

```mermaid
flowchart LR
    subgraph Host["Host Development Machine (svg_diagram)"]
        PLANT["Plant / Environment Model"]
        DRIVER["PIL Driver / Test Harness<br/>(step sync, I/O marshaling)"]
    end
    subgraph Target["Target Processor or ISS (svg_diagram)"]
        STUB["Target Monitor / Comms Stub"]
        CODE["Cross-Compiled Controller Code<br/>(production binary)"]
    end
    DRIVER <--"Serial / JTAG / Ethernet<br/>(inputs, outputs)"--> STUB
    STUB --> CODE
    CODE --> STUB
    DRIVER --> PLANT
    PLANT --> DRIVER
```

Communication between host and target is inherently step-synchronous: the host sends input values, waits for the target to execute one control step and return outputs, then advances the plant model by one timestep — repeated for the test duration.

### Key Points

- **Same binary path as production:** The exact toolchain, compiler flags, optimization level, and linker settings used for production firmware are exercised, so compiler-introduced defects (undefined behavior exploited by optimizers, alignment issues, stack overflows) can surface here rather than in the field.
- **Target-specific numerics exposed:** Differences between host double-precision arithmetic and target fixed-point or single-precision floating-point implementations often first appear as small but nonzero back-to-back deviations at the PIL stage.
- **No real-time constraint enforcement:** Communication with the host over a debug/serial link is generally not deterministic or real-time; PIL therefore does not validate scheduling or interrupt latency — that remains HIL's responsibility.
- **Throughput is lower than SIL:** The added host-target communication round trip per simulation step makes PIL significantly slower than SIL, so PIL test suites are typically a curated subset of the full SIL regression suite (e.g., critical algorithms, boundary conditions, previously-found discrepancies).
- **Toolchain and memory validation:** PIL can reveal stack/heap overflows, uninitialized memory issues, and pointer/alignment bugs that a host compiler (with different ABI and memory model) would not reproduce.

### Workflow

1. **Cross-compilation:** Build the production source using the actual target toolchain (e.g., a specific version of GCC-ARM, IAR, TI Code Composer, or a proprietary embedded compiler) with production optimization settings.
2. **Target harness integration:** Link the cross-compiled controller code against a lightweight communication stub responsible for receiving step inputs and transmitting step outputs (commonly generated automatically by model-based design tools, or hand-written).
3. **Deployment:** Load the binary onto physical target hardware (flash/RAM download via JTAG/SWD) or onto an instruction set simulator.
4. **Step synchronization:** The host-side harness transmits input vectors for the current timestep, signals the target to execute one control step, and awaits the resulting outputs.
5. **Plant advancement:** The host plant model consumes the target's outputs, advances its state by $\Delta t$, and computes new sensor inputs for the next step.
6. **Result capture and comparison:** Log all input/output pairs and compare against SIL (or MIL) reference results within a numerical tolerance $\epsilon$, specifically to isolate cross-compilation and target-numerics discrepancies.
7. **Discrepancy triage:** Any deviation beyond tolerance is investigated as either expected target-numeric behavior (e.g., fixed-point quantization) or an actual defect (e.g., compiler optimization altering execution order in a way that violates a timing/ordering assumption).

### Back-to-Back Testing at the PIL Stage

The same back-to-back methodology used between MIL and SIL is reapplied between SIL and PIL:

$$\left| y_{\text{PIL}}(t) - y_{\text{SIL}}(t) \right| \leq \epsilon_{\text{target}}$$

Common sources of legitimate (non-defect) deviation at this stage:

- Fixed-point scaling and quantization error introduced by target-specific numeric representations.
- Compiler-specific floating-point rounding differences (e.g., use of fused multiply-add instructions, differing IEEE-754 rounding modes).
- Differences in library implementations of transcendental functions (`sin`, `sqrt`, etc.) between host and target math libraries.
- Undefined-behavior-dependent results (e.g., signed integer overflow) that differ between host and target compilers — these typically do indicate defects requiring remediation, not tolerance widening.

### Example: PIL Test Step Protocol (Conceptual)

```c
// Target-resident stub (compiled and flashed to the target processor)
#include "controller.h"   // Same production source used in SIL
#include "comms_stub.h"   // Target-specific serial/JTAG transport

int main(void) {
    Controller_Init();
    StepInput  in;
    StepOutput out;

    while (1) {
        Comms_ReceiveInput(&in);        // Blocks until host sends next step's inputs
        out = Controller_Step(&in);     // Exact production control-step function
        Comms_SendOutput(&out);         // Returns results to host harness
    }
}
```

```python
# Host-side PIL driver (conceptual)
import serial, csv

target = serial.Serial("/dev/ttyUSB0", baudrate=921600, timeout=1)
plant_state = 0.0
K, tau, dt = 2.0, 0.5, 0.01

with open("pil_run.csv", "w", newline="") as f:
    writer = csv.writer(f)
    for step in range(2000):
        send_step_input(target, measurement=plant_state, setpoint=5.0)
        control_output = read_step_output(target)          # Round trip to target processor
        plant_state += (-plant_state + K * control_output) / tau * dt
        writer.writerow([step * dt, plant_state, control_output])
```

The controller logic itself is unmodified from the SIL stage; only the execution target and the transport mechanism for exchanging step data have changed.

### PIL in Robotics-Specific Contexts

- **Motor control and actuator firmware:** PIL is commonly applied to low-level joint/motor controllers (e.g., BLDC field-oriented control loops) running on the actual target DSP/MCU, verified against a host-simulated motor/load model, to catch fixed-point control-law implementation errors before physical actuation.
- **Sensor fusion firmware:** IMU/encoder fusion algorithms (e.g., Kalman filter variants) cross-compiled for the target are validated against synthetic sensor streams generated on the host, exposing numeric precision loss from target-specific floating-point units (or absence thereof).
- **Safety-rated logic:** Emergency-stop and speed/separation-monitoring logic (relevant to ISO 10218/15066-class collaborative robots) is frequently PIL-tested on the exact safety-rated processor to confirm that compiled safety functions behave identically to their verified model/source representations.

### Advantages

- Validates the actual production toolchain and target instruction set, catching compiler- and architecture-specific defects invisible to SIL.
- Surfaces target numeric precision effects (fixed-point quantization, single-precision rounding) early, before HIL/field deployment.
- Can detect memory-layout defects (stack overflows, alignment faults) specific to the target's ABI and memory map.
- Retains most of the reduced cost/complexity of SIL relative to full HIL, since a real-time plant rig is not required.

### Limitations

- Slower execution than SIL due to host-target communication overhead, limiting practical test suite size.
- Does not validate real-time scheduling, interrupt latency, or peripheral timing — deferred to HIL.
- Requires target hardware (or a validated ISS) and a working communication/debug link, adding setup complexity relative to SIL.
- ISS-based PIL may not perfectly replicate all silicon-specific peripheral or timing quirks. [Inference] The degree of this gap is generally most significant for peripherals with complex internal state machines (e.g., certain ADC/DMA configurations), and least significant for pure arithmetic/core-execution behavior.

### Related Standards and Practices

- **ISO 26262:** Recognizes PIL-stage back-to-back testing as supporting evidence for verifying that object code (or target-executed code) preserves the behavior verified in source code review and SIL testing.
- **DO-178C / DO-330 (tool qualification):** Cross-compilation toolchains used to produce PIL binaries may themselves require qualification evidence when relied upon for verification credit.
- **IEC 61508 / ISO 13849:** Safety-function verification on the target processor (PIL) is used to support systematic and hardware-fault-tolerance arguments prior to full HIL and field validation.

**Next Steps**

- Hardware-in-the-Loop (HIL) Testing
- Instruction Set Simulators vs. On-Target Execution Trade-offs
- Fixed-Point vs. Floating-Point Numerical Verification
- Compiler Toolchain Qualification (DO-330-style Arguments)
- Back-to-Back Testing and Model-Code Equivalence Metrics
- Memory and Stack Analysis on Embedded Targets
- Continuous Integration Pipelines for Embedded V&V