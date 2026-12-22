## Input and Output Image Tables

### Overview

An **input image table** (also called the process image of inputs) and an **output image table** (the process image of outputs) are reserved areas of PLC CPU memory. They hold a copy of the real-world state of the input and output points. A PLC does not read sensor terminals or drive actuator terminals directly while executing user logic. Instead, it follows a repeating pattern called the **scan cycle**:

1. **Input scan:** the current state of the physical inputs is copied into the input image table.
2. **Program execution:** the user program reads from the input image table and reads and writes the output image table.
3. **Output scan:** the output image table is copied to the physical output modules.

The image tables decouple the program from the physical I/O. Every instruction in a scan works on a stable, consistent data set instead of on signals that may change at any instant.

**Key Points**

- The input image table is a snapshot of the field inputs, taken once per scan (or per task, depending on the platform).
- The output image table is a staging area for output values. Physical outputs change only when the output scan transfers it to the modules.
- The program interacts only with the image tables unless it uses explicit immediate (direct) I/O instructions.
- Image tables give a consistent view of the I/O during a scan, make execution deterministic, and allow forcing, simulation, and diagnostics.
- The cost is latency. A field change can wait up to a full scan before the logic sees it, and another scan before an output reacts.
- Exact update timing varies by vendor, CPU family, firmware, and configuration. Always verify against the manufacturer's documentation.

### Scan Cycle Refresher

The **scan cycle** is the continuous loop a PLC CPU runs in RUN mode: read inputs, execute the program, write outputs, and perform housekeeping such as communications and diagnostics. The total scan time is approximately:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{svc}$$

Here $T_{in}$ is the input update time, $T_{prog}$ is the program execution time, $T_{out}$ is the output update time, and $T_{svc}$ covers communications, diagnostics, and housekeeping. $T_{in}$ and $T_{out}$ generally grow with the number of I/O points and modules [Inference: typically close to linear, but this depends on the backplane or bus technology].

```mermaid
flowchart TD
    A["Start of Scan"] --> B["Housekeeping and Self-Diagnostics"]
    B --> C["Input Scan: copy input modules to Input Image Table"]
    C --> D["Program Execution: read Input Image, read and write Output Image"]
    D --> E["Output Scan: copy Output Image Table to output modules"]
    E --> F["Communications and Service Tasks"]
    F --> A
```

### Data Flow Between Field, Modules, and Image Tables

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 790 430" width="790" height="430" font-family="Arial, Helvetica, sans-serif">
<title>Input and Output Image Tables Data Flow (svg_diagram)</title>
<rect x="0" y="0" width="790" height="430" fill="#ffffff" />
<text x="395" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Input and Output Image Tables Data Flow (svg_diagram)</text>
<rect x="550" y="55" width="220" height="350" rx="10" fill="#f7f7f7" stroke="#666666" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="660" y="72" text-anchor="middle" font-size="11" fill="#444444">CPU Memory and Execution</text>
<rect x="30" y="85" width="180" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="120" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Field Inputs</text>
<text x="120" y="128" text-anchor="middle" font-size="11" fill="#333333">Sensors, switches</text>
<rect x="300" y="85" width="180" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="390" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Input Module</text>
<text x="390" y="128" text-anchor="middle" font-size="11" fill="#333333">Filter, isolate, convert</text>
<rect x="570" y="85" width="180" height="60" rx="6" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="660" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Input Image Table</text>
<text x="660" y="128" text-anchor="middle" font-size="11" fill="#333333">Snapshot, read-only to logic</text>
<rect x="570" y="205" width="180" height="60" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="660" y="230" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">User Program</text>
<text x="660" y="248" text-anchor="middle" font-size="11" fill="#333333">Ladder, ST, FBD</text>
<rect x="570" y="325" width="180" height="60" rx="6" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="660" y="350" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Output Image Table</text>
<text x="660" y="368" text-anchor="middle" font-size="11" fill="#333333">Staged results</text>
<rect x="300" y="325" width="180" height="60" rx="6" fill="#fde8e8" stroke="#333333" stroke-width="1.5" />
<text x="390" y="350" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Output Module</text>
<text x="390" y="368" text-anchor="middle" font-size="11" fill="#333333">Drive, isolate</text>
<rect x="30" y="325" width="180" height="60" rx="6" fill="#fde8e8" stroke="#333333" stroke-width="1.5" />
<text x="120" y="350" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Field Outputs</text>
<text x="120" y="368" text-anchor="middle" font-size="11" fill="#333333">Contactors, valves, lamps</text>
<line x1="210" y1="115" x2="298" y2="115" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />
<line x1="480" y1="115" x2="568" y2="115" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />
<text x="524" y="107" text-anchor="middle" font-size="10" fill="#333333">Input scan</text>
<line x1="660" y1="145" x2="660" y2="203" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />
<text x="670" y="180" font-size="10" fill="#333333">Read</text>
<line x1="660" y1="265" x2="660" y2="323" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />
<text x="670" y="300" font-size="10" fill="#333333">Write</text>
<line x1="570" y1="355" x2="482" y2="355" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />
<text x="526" y="347" text-anchor="middle" font-size="10" fill="#333333">Output scan</text>
<line x1="300" y1="355" x2="212" y2="355" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />
<text x="30" y="418" font-size="11" fill="#444444">The program works on image-table copies; it does not touch the terminals directly.</text>
</svg>

### Input Image Table

#### Definition and Purpose

The input image table is a block of CPU memory, organized as bits, bytes, or words, that mirrors the signals present at the input modules. Each discrete input point corresponds to one bit, and each analog input channel corresponds to one or more bytes or words.

#### Behavior

- During the **input scan**, the CPU reads the input modules (via the backplane or fieldbus) and overwrites the input image table.
- During **program execution**, the table is not updated, so every reference to the same input within one scan returns the same value, even if the physical signal changes mid-scan.
- Any value the program writes to an input image bit by ordinary logic is typically overwritten at the next input scan. The input table should be treated as read-only.
- Input modules apply **input filtering** (debounce) before the CPU sees the value. This is typically a configurable on/off delay, often in the sub-millisecond to tens-of-milliseconds range depending on the module.

#### Why a Consistent Snapshot Matters

Consider a program in which two rungs depend on the same sensor. If the sensor changed between the two evaluations and each rung read the live terminal, one rung could act on the old state and the other on the new state. The result would be an inconsistent machine state that is difficult to reproduce and debug. The input image table prevents this because both rungs read the same stored value.

### Output Image Table

#### Definition and Purpose

The output image table holds the commanded state of each output point. The program writes results (coils, assignments) into this table. The physical output modules change state only after the **output scan** transfers the table's contents.

#### Behavior

- Output image bits can be written many times during a scan. Only the value present at the end of program execution is transferred to the modules, so it is the **last write** that determines the physical output.
- Reading an output image bit in logic (for example, a seal-in contact) returns the **commanded** state stored in the image table, not the verified state of the physical terminal. A failed output module or blown fuse will not be reflected.
- When the CPU goes to STOP or faults, output modules typically behave according to a configured policy: turn OFF, hold last state, or apply a predefined substitute value. Support and defaults vary by platform and module.

#### Last-Write-Wins (Duplicate Output Writes)

If two statements write the same output address, only the later one in scan order has an effect on the physical output.

**Example**

```iecst
(* IEC 61131-3 Structured Text: duplicate writes to one output *)
%QX0.0 := Condition_A;
%QX0.0 := Condition_B;
```

**Output**

Only `Condition_B` reaches the physical output. If `Condition_A` is TRUE and `Condition_B` is FALSE, the output is OFF at the end of the scan. The recommended practice is to write each output exactly once, in a dedicated output-mapping section, combining the conditions explicitly:

```iecst
%QX0.0 := Condition_A OR Condition_B;
```

### Addressing and Memory Organization

#### Representative Notation by Platform

| Platform | Input Image | Output Image | Example Addresses | Notes |
| --- | --- | --- | --- | --- |
| IEC 61131-3 (generic, CODESYS-based) | `%I` area | `%Q` area | `%IX0.3`, `%QW4` | Located variables map to I/O via the device configuration |
| Siemens S7 (TIA Portal) | Process Image Input (PII) | Process Image Output (PIQ) | `%I0.3` / `I0.3`, `%Q4.1` | Process image partitions may be assigned to separate OBs; `:P` suffix accesses peripherals directly |
| Rockwell SLC 500 / MicroLogix | Input file `I1` | Output file `O0` | `I:1/5`, `O:2/0` | Slot-based; the files are the first data table files by default |
| Rockwell Logix 5000 | Controller-scoped I/O tags | Controller-scoped I/O tags | `Local:1:I.Data.5`, `Local:2:O.Data.0` | I/O data is updated per module RPI, asynchronously to the program scan |
| Mitsubishi MELSEC | `X` devices | `Y` devices | `X0`, `Y10` | Hexadecimal numbering; direct access via `DX`/`DY` |
| Omron CJ/CP | CIO area (I/O words) | CIO area (I/O words) | `0.00`, `100.05` | I/O refresh phase follows program execution; `!` prefix for immediate refresh on supported instructions |
| Modicon (Modbus data model) | Discrete inputs / input registers | Coils / holding registers | `%I0.2`, `%Q0.1` | Modbus tables are conceptually similar to image tables |

#### Bit and Byte Mapping

Discrete points are packed 8 per byte (or 16 per word on 16-bit platforms). For a byte-oriented address `B.b` (byte $B$, bit $b$ with $0 \le b \le 7$), the linear bit index is:

$$\text{bit index} = 8B + b$$

For example, `I2.5` is bit index $8 \times 2 + 5 = 21$.

#### Sizing the Image Tables

For discrete modules, the number of image bytes required is:

$$S_{discrete} = \left\lceil \frac{N_{points}}{8} \right\rceil$$

For analog modules, $S_{analog} = N_{channels} \times S_{channel}$, where $S_{channel}$ is the bytes per channel (typically 2 for a 16-bit value, plus optional status bytes on some modules).

**Example**

| Module | Points / Channels | Image Size |
| --- | --- | --- |
| 32-point discrete input | 32 | $\lceil 32/8 \rceil = 4$ bytes (input image) |
| 16-point discrete output | 16 | $\lceil 16/8 \rceil = 2$ bytes (output image) |
| 8-channel analog input, 16-bit | 8 | $8 \times 2 = 16$ bytes (input image) |

Each CPU has a maximum process image size, so total allocated I/O should be checked against the CPU specification.

### Timing and Latency Analysis

#### Response Time Model

For a classic synchronous update model (input scan at the start, output scan at the end of each scan), the worst-case time from a field input change to the corresponding output change is approximately:

$$T_{max} \approx T_{filter} + 2\,T_{scan} + T_{out}$$

The best case, where the change arrives just before the input scan, is approximately:

$$T_{min} \approx T_{filter} + T_{logic} + T_{out}$$

Here $T_{filter}$ is the input module filter delay, $T_{scan}$ is the scan time, $T_{logic}$ is the time from the input scan to the output update in the same scan, and $T_{out}$ is the output module switching delay. With distributed I/O, add the fieldbus update time $T_{bus}$ for both the input and output directions. These are general models, and actual behavior varies by platform and configuration.

**Example**

Assume $T_{scan} = 20\,\text{ms}$, $T_{filter} = 8\,\text{ms}$, and $T_{out} = 2\,\text{ms}$:

$$T_{max} \approx 8 + 2(20) + 2 = 50\,\text{ms}$$

#### Scan-by-Scan Trace

The following trace assumes a 20 ms scan with the input scan at the start and the output scan at the end. The sensor change occurs 2 ms after the input scan of scan N, after passing the module filter.

| Time (ms) | Event | Input Image | Output Image | Physical Output |
| --- | --- | --- | --- | --- |
| 0 | Scan N input scan (sensor OFF) | 0 | 0 | 0 |
| 2 | Sensor turns ON at the terminal | 0 | 0 | 0 |
| 2–19 | Scan N program executes on the old snapshot | 0 | 0 | 0 |
| 20 | Scan N output scan | 0 | 0 | 0 |
| 20 | Scan N+1 input scan captures the sensor | 1 | 0 | 0 |
| 20–39 | Scan N+1 program sets the output image | 1 | 1 | 0 |
| 40 | Scan N+1 output scan | 1 | 1 | 1 |

The output reacts about 38 ms after the sensor change, which is close to $2\,T_{scan}$.

```mermaid
sequenceDiagram
    participant Field as Field Device
    participant IM as Input Module
    participant IIT as Input Image Table
    participant CPU as Program Execution
    participant OIT as Output Image Table
    participant OM as Output Module
    Field->>IM: Sensor turns ON
    Note over IIT: Not updated until the next input scan
    IM->>IIT: Input scan copies the state
    CPU->>IIT: Reads the snapshot
    CPU->>OIT: Writes the result
    OIT->>OM: Output scan transfers the value
    OM->>Field: Actuator energizes
```

#### Minimum Detectable Pulse Width

A pulse can be missed if it begins and ends between two consecutive input scans. As a rule of thumb, an input pulse should be wider than both the module filter time and one scan time to be reliably captured:

$$W_{pulse} > \max(T_{filter},\, T_{scan})$$

For shorter or faster signals, use hardware features such as latching (pulse-catch) inputs, interrupt inputs, or high-speed counter modules.

```mermaid
flowchart TD
    A["Signal timing requirement"] --> B{"Response needed faster than one scan?"}
    B -- No --> C["Use standard image table access"]
    B -- Yes --> D{"Pulse shorter than scan time?"}
    D -- Yes --> E["Use high-speed counter, interrupt input, or latching input"]
    D -- No --> F["Use immediate I/O instruction or a shorter periodic task"]
```

### Platform-Specific Update Behavior

Update behavior differs by architecture. The summaries below are general, and exact behavior may vary by model, firmware version, and configuration.

- **Siemens S7:** The CPU updates the process image of inputs (PII) before the cyclic OB runs and writes the process image of outputs (PIQ) to the modules after it finishes. Process image partitions can be assigned to different OBs so that fast tasks update only the I/O they need. Reading with the `:P` suffix bypasses the image and accesses the peripheral directly.
- **Rockwell SLC 500 / MicroLogix:** The classic model applies. The input scan precedes ladder execution, and the output scan follows it.
- **Rockwell Logix 5000:** Input and output data are exchanged with modules at the **Requested Packet Interval (RPI)**, independently of program execution. The controller's I/O tags can therefore change while a program is scanning. Output data is sent to modules at the end of the task and/or per the module's update behavior [verify against the vendor manual for the specific platform and module]. When a stable snapshot is required, programs commonly copy input tags into program-scoped tags at the start of the scan.
- **Mitsubishi MELSEC:** Input refresh is performed before program execution (at step 0), and output refresh is performed at END processing. `DX`/`DY` provide direct access.
- **Omron CJ/CP:** I/O refreshing is a distinct phase that follows program execution within the cycle. Immediate refresh can be requested for specific instructions with the `!` prefix.
- **CODESYS-based and IEC runtimes:** I/O mapping binds variables to `%I`/`%Q` addresses, and the update is tied to a task's I/O update cycle, often with a configurable bus cycle task.

### Immediate (Direct) I/O Access

**Immediate I/O** instructions bypass the image tables for a specific operation. They read the physical input directly or write the physical output directly during program execution. They are useful for time-critical logic, but they have drawbacks:

- The value may change within the scan, which breaks the consistent-snapshot property.
- Each access costs backplane or bus time, which increases scan time.
- Behavior with remote or distributed I/O depends on the network and may not be truly immediate.

**Example (Siemens SCL, peripheral access)**

```iecst
// Standard access: reads the process image (snapshot from cycle start)
#sensor_img := %I0.0;

// Direct access: reads the physical input at this moment
#sensor_now := %I0.0:P;

// Direct write: drives the physical output at this moment
// (whether the process image is also updated depends on the CPU family; verify in the documentation)
%Q0.0:P := #urgent_stop_cmd;
```

**Example (Logix Structured Text, buffering inputs for a stable snapshot)**

```iecst
// First routine executed in the program: copy I/O tags into program tags
Sensor_A := Local:1:I.Data.0;
Sensor_B := Local:1:I.Data.1;
// Remaining routines use Sensor_A and Sensor_B only,
// so the values stay constant for the whole program scan.
```

### Worked Example: Motor Start/Stop Seal-In

The following uses `%IX0.0` for a normally open Start pushbutton, `%IX0.1` for a normally closed Stop pushbutton (TRUE when not pressed), and `%QX0.0` for the motor contactor.

**Example**

```iecst
(* Variable mapping *)
(* Start_PB   AT %IX0.0 : BOOL; *)
(* Stop_PB_NC AT %IX0.1 : BOOL; *)
(* Motor_Run  AT %QX0.0 : BOOL; *)

Motor_Run := (Start_PB OR Motor_Run) AND Stop_PB_NC;
```

On the right-hand side, `Start_PB` and `Stop_PB_NC` are read from the input image table. `Motor_Run` is read from the output image table (the commanded state from the previous scan). The result is written to the output image table and reaches the contactor at the next output scan.

#### Minimal Scan Engine Simulation

```python
# Minimal scan-cycle simulator illustrating image tables
class Plc:
    def __init__(self):
        self.field_inputs = {"Start": False, "Stop_NC": True}   # physical terminals
        self.input_image = {"Start": False, "Stop_NC": True}    # input image table
        self.output_image = {"Motor": False}                    # output image table
        self.field_outputs = {"Motor": False}                   # physical output terminals

    def input_scan(self):
        self.input_image = dict(self.field_inputs)              # snapshot copy

    def execute_program(self):
        i, o = self.input_image, self.output_image
        # Terminal changes after input_scan() are invisible here
        o["Motor"] = (i["Start"] or o["Motor"]) and i["Stop_NC"]

    def output_scan(self):
        self.field_outputs = dict(self.output_image)            # transfer to modules

    def scan(self):
        self.input_scan()
        self.execute_program()
        self.output_scan()

plc = Plc()
# Terminal changes applied just before the given scan number
events = {1: {"Start": True}, 2: {"Start": False}, 4: {"Stop_NC": False}}

for n in range(1, 6):
    plc.field_inputs.update(events.get(n, {}))
    plc.scan()
    i = plc.input_image
    print(f"Scan {n}: Start={int(i['Start'])} Stop_NC={int(i['Stop_NC'])} "
          f"-> Motor_image={int(plc.output_image['Motor'])} "
          f"Motor_terminal={int(plc.field_outputs['Motor'])}")
```

**Output**

```plaintext
Scan 1: Start=1 Stop_NC=1 -> Motor_image=1 Motor_terminal=1
Scan 2: Start=0 Stop_NC=1 -> Motor_image=1 Motor_terminal=1
Scan 3: Start=0 Stop_NC=1 -> Motor_image=1 Motor_terminal=1
Scan 4: Start=0 Stop_NC=0 -> Motor_image=0 Motor_terminal=0
Scan 5: Start=0 Stop_NC=0 -> Motor_image=0 Motor_terminal=0
```

The motor stays on after Start is released (scans 2 and 3) because the output image bit is fed back into the logic. It drops out when the Stop input opens (scan 4).

### Operating Modes, Startup, and Faults

- **RUN:** Both image tables are updated cyclically as described above.
- **STOP / PROGRAM:** Behavior varies. Some platforms continue refreshing the input image, and some freeze it. Outputs follow a configured policy (OFF, hold last state, or substitute value). Some runtimes provide an option to update I/O while stopped.
- **Startup (cold or warm start):** Image tables are typically initialized or refreshed before the first program scan. Startup organization blocks or initialization routines can set initial output states.
- **I/O faults:** A failed module, a lost remote I/O connection, or a configuration mismatch may leave stale data in the image table. Many platforms provide module status bits or diagnostic tags that the program should monitor so it does not act on stale values.

### Forcing and Simulation

**Forcing** overrides an I/O value for testing or commissioning.

- An **input force** typically makes the logic see the forced value regardless of the physical terminal state.
- An **output force** typically drives the physical output to the forced value regardless of what the program commands. In some implementations, the program-visible image bit continues to show the logic's commanded value.
- Forces persist according to platform rules, and some persist across a power cycle.

Exact semantics differ by vendor and software version. Forcing can cause unexpected machine motion, so it should be used only under a controlled, authorized procedure.

### Programming Patterns and Best Practices

1. **Use input mapping:** At the start of the program, copy raw input bits to named internal tags. This is the place for debouncing, scaling, and inversion for normally closed devices.
2. **Use output mapping:** At the end of the program, write each physical output exactly once from internal command tags.
3. **Avoid duplicate output writes:** Duplicate coils or assignments to one address cause last-write-wins surprises.
4. **Do not write to input image bits** with ordinary logic. Use internal tags for simulation or override, or use the platform's forcing facility.
5. **Prefer image-table access** for general logic. Use immediate I/O sparingly.
6. **Use dedicated mechanisms for fast signals:** high-speed counters, interrupt inputs, latching inputs, or a faster periodic task.
7. **Monitor module and connection health** so stale image data is detected.
8. **Keep scan time bounded and predictable**, since it directly sets the worst-case input-to-output latency.
9. **Separate external writes from physical outputs:** HMI and SCADA commands should write to internal tags, and the program should map them to physical outputs, so the external write is not overwritten by the next logic evaluation.

### Common Problems and Troubleshooting

| Symptom | Probable Cause | Resolution |
| --- | --- | --- |
| Output flickers or never turns on | Duplicate writes to the same output address | Consolidate into a single write combining all conditions |
| Short pulses are missed | Pulse width is shorter than scan time or filter time | Increase pulse width, shorten the scan, or use latching inputs or a high-speed counter |
| Input bit in software is ON but the physical LED is OFF | Input forced, or a simulated value is active | Check the force table and simulation settings |
| Output image bit is ON but the field device is OFF | Output force active, output fault, blown fuse, or wiring error | Check the force table, module diagnostics, and wiring |
| Same sensor appears to give different values within one scan | Asynchronous I/O update (for example, RPI-based tags) or use of direct-access instructions | Buffer inputs at the start of the program |
| HMI-written value reverts | Program rewrites the output or input image bit every scan | Write to an internal command tag and map it in logic |
| Slow response to inputs | Long scan time, filter settings, or fieldbus update time | Profile the scan, tune filter times, or use a periodic or interrupt task |
| Wrong device responds to an address | Address or configuration mismatch (slot, byte offset, byte order) | Verify hardware configuration against the I/O address map |

### Safety Considerations

Image tables are part of the standard (non-safety) data path. Emergency stops and other safety functions should not rely on standard image-table updates and scan latency. They should use hardwired safety circuits or certified safety I/O and safety controllers, designed according to the applicable functional safety standards.

**Conclusion**

Input and output image tables are the mechanism that makes PLC execution orderly and predictable. The input image table freezes the field state for each scan, the output image table collects the program's decisions, and the scan cycle moves data between these tables and the physical I/O. The price of this consistency is latency of up to roughly two scan times (plus filter and bus delays), so designers must account for scan time, pulse widths, and platform-specific update behavior. Careful programming habits (input and output mapping, single writes per output, buffering inputs on asynchronous platforms, and monitoring I/O health) turn the image tables into a reliable foundation for control logic.

**Related Topics**

- PLC scan cycle phases and scan time measurement
- Watchdog timers and scan time faults
- Immediate I/O instructions and periodic or interrupt tasks
- Process image partitions and task-based I/O updates
- Distributed I/O, fieldbus update cycles, and Requested Packet Interval (RPI)
- Input filtering, debouncing, and latching (pulse-catch) inputs
- High-speed counter and interrupt input modules
- Forcing, simulation, and I/O mapping in PLC software
- Output hold-last-state and safe-state configuration
- Analog I/O scaling and data representation in image tables
- Functional safety I/O and safety controllers