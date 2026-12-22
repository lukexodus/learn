## Immediate Input and Output Instructions


### Overview

**Immediate input and output instructions** (also called **direct I/O**, **immediate I/O**, or **peripheral access**) are PLC instructions or addressing modes that bypass the image tables for a specific operation. A standard instruction reads from the **input image table** (a snapshot of the input modules taken once per scan) and writes to the **output image table** (a staging area transferred to the output modules after program execution). An immediate instruction instead reads the physical input module at the moment of execution, or writes the physical output module at the moment of execution, without waiting for the normal input scan or output scan.

The purpose is to reduce **I/O latency** for time-critical logic. The cost is a longer and less predictable scan time, loss of the consistent-snapshot property, and platform-specific behavior that frequently differs from what the name "immediate" suggests, especially with distributed I/O.

This reference covers the principle of operation, timing analysis, platform-specific implementations, programming patterns, limitations, alternatives, and troubleshooting. Instruction names, syntax, supported modules, and exact timing behavior vary by manufacturer, CPU family, and firmware, so always confirm against the vendor documentation.

**Key Points**

- An immediate input instruction reads the physical input at the instant of execution. An immediate output instruction writes the physical output at the instant of execution.
- Standard I/O access reads from and writes to the image tables, giving a consistent snapshot of the I/O across the whole program scan. Immediate access breaks that consistency for the addresses it touches.
- Immediate instructions reduce the delay between a field event and the controller's reaction, but they do not shorten the module's own filter time, the output module switching time, or the fieldbus delay.
- Each immediate access consumes backplane or bus time, so it lengthens scan time. Using many of them can cost more than it saves.
- Support is often limited to local or specific modules. Remote and distributed I/O may not be truly immediate.
- Whether an immediate write also updates the output image table varies by platform [verify in the manufacturer's documentation].
- Immediate I/O is a performance tool, not a safety function. Safety functions require certified safety hardware and software.

### Background: Image Tables and the Latency Problem

The **scan cycle** is the repeating CPU loop of input update, program execution, output update, and service tasks. The **input image table** is a CPU memory area holding a copy of the input states captured at the start of the scan. The **output image table** is a CPU memory area holding the commanded output states, which are copied to the modules at the end of the scan. The scan time is approximately:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{svc}$$

where $T_{in}$ is the input update time, $T_{prog}$ the program execution time, $T_{out}$ the output update time, and $T_{svc}$ the service time for communications and housekeeping.

With standard image-table access, the worst-case time from a field input change to the corresponding output change is approximately:

$$T_{resp,max} \approx T_{filter} + 2\,T_{scan} + T_{out,delay}$$

where $T_{filter}$ is the input module filter delay and $T_{out,delay}$ is the output module switching delay. Distributed I/O adds fieldbus update time in each direction. The $2\,T_{scan}$ term arises because a change can occur just after the input update (waiting almost a full scan to be captured) and then wait for the output update at the end of the following program execution.

When $T_{scan}$ is long relative to the required response, immediate I/O is one of the available remedies.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" font-family="Arial, Helvetica, sans-serif">
<title>Standard versus Immediate I/O Paths (svg_diagram)</title>
<rect x="0" y="0" width="800" height="440" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Standard versus Immediate I/O Paths (svg_diagram)</text>
<rect x="30" y="60" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="105" y="86" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Input Module</text>
<text x="105" y="104" text-anchor="middle" font-size="11" fill="#333333">Physical terminals</text>
<rect x="290" y="60" width="170" height="60" rx="6" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="375" y="86" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Input Image Table</text>
<text x="375" y="104" text-anchor="middle" font-size="11" fill="#333333">Snapshot per scan</text>
<rect x="560" y="150" width="210" height="80" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="665" y="182" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">User Program</text>
<text x="665" y="202" text-anchor="middle" font-size="11" fill="#333333">Instruction execution</text>
<rect x="290" y="330" width="170" height="60" rx="6" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="375" y="356" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Output Image Table</text>
<text x="375" y="374" text-anchor="middle" font-size="11" fill="#333333">Staged results</text>
<rect x="30" y="330" width="150" height="60" rx="6" fill="#fde8e8" stroke="#333333" stroke-width="1.5" />
<text x="105" y="356" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Output Module</text>
<text x="105" y="374" text-anchor="middle" font-size="11" fill="#333333">Physical terminals</text>
<line x1="180" y1="90" x2="288" y2="90" stroke="#333333" stroke-width="1.8" marker-end="url(#imarrow)" />
<text x="234" y="82" text-anchor="middle" font-size="10" fill="#333333">Input scan</text>
<line x1="460" y1="90" x2="640" y2="90" stroke="#333333" stroke-width="1.8" />
<line x1="640" y1="90" x2="640" y2="148" stroke="#333333" stroke-width="1.8" marker-end="url(#imarrow)" />
<text x="550" y="82" text-anchor="middle" font-size="10" fill="#333333">Standard read</text>
<line x1="640" y1="232" x2="640" y2="360" stroke="#333333" stroke-width="1.8" />
<line x1="640" y1="360" x2="462" y2="360" stroke="#333333" stroke-width="1.8" marker-end="url(#imarrow)" />
<text x="550" y="352" text-anchor="middle" font-size="10" fill="#333333">Standard write</text>
<line x1="290" y1="360" x2="182" y2="360" stroke="#333333" stroke-width="1.8" marker-end="url(#imarrow)" />
<text x="236" y="352" text-anchor="middle" font-size="10" fill="#333333">Output scan</text>
<path d="M 105 60 L 105 38 L 700 38 L 700 148" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#imarrowred)" />
<text x="400" y="52" text-anchor="middle" font-size="10" fill="#c0392b">Immediate read: bypasses image</text>
<path d="M 740 232 L 740 415 L 105 415 L 105 392" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#imarrowred)" />
<text x="420" y="430" text-anchor="middle" font-size="10" fill="#c0392b">Immediate write: bypasses image</text>
</svg>

### Principle of Operation

#### Immediate Input

When the CPU executes an immediate input instruction:

1. Program execution of the current instruction pauses while the CPU requests the current state from the input module over the backplane or bus.
2. The module returns its present filtered state.
3. The instruction uses that value directly in its logic. Depending on the platform, the input image table bit may or may not be updated with the value read.

The value obtained is the module's current state after the module's own hardware filtering. Input filtering (debounce) still applies, so an immediate read cannot see a pulse shorter than the filter time.

#### Immediate Output

When the CPU executes an immediate output instruction:

1. The CPU sends the new output state to the module over the backplane or bus right away.
2. The module updates its output circuit after its own internal processing and switching delay.
3. Depending on the platform, the output image table bit is updated at the same time, updated only at the normal output scan, or both.

The physical output changes well before the end of the scan, but never faster than the module's switching characteristics allow.

#### Timing Behavior

```mermaid
sequenceDiagram
    participant Field as Field Device
    participant IM as Input Module
    participant CPU as CPU Program Execution
    participant OM as Output Module
    Field->>IM: Sensor changes state
    Note over IM: Module filter delay applies
    CPU->>IM: Immediate input instruction requests state
    IM-->>CPU: Returns current filtered state
    CPU->>CPU: Evaluates logic using the fresh value
    CPU->>OM: Immediate output instruction sends command
    Note over OM: Module switching delay applies
    OM->>Field: Actuator energizes
    Note over CPU: Remaining program and normal output scan continue
```

The response time with immediate input and output instructions placed at the optimal points in the program is approximately:

$$T_{resp,imm} \approx T_{filter} + T_{access,in} + T_{logic} + T_{access,out} + T_{out,delay}$$

where $T_{access,in}$ and $T_{access,out}$ are the backplane or bus access times of the immediate instructions and $T_{logic}$ is the execution time between them. This can be far smaller than $2\,T_{scan}$ when the scan is long, but it is not independent of the program: the immediate instructions must be positioned so the CPU reaches them soon after the field event. In a long program, an immediate read placed late in the scan is still reached only once per scan, so the worst-case wait before it is executed is still up to one full scan:

$$T_{wait} \le T_{scan}$$

This is a common misunderstanding: immediate I/O reduces the staleness of the data at the point of use, but it does not make the instruction execute more often than once per scan. To react more often than the scan allows, the logic must be placed in a faster periodic task or an interrupt task.

### Benefits and Costs

| Aspect | Immediate I/O | Standard Image-Table I/O |
| --- | --- | --- |
| Data freshness at the instruction | Current module state | Snapshot from the start of the scan |
| Consistency across the program | Not guaranteed; value may change during the scan | Guaranteed for the whole scan |
| Execution cost per access | Backplane or bus transaction (typically microseconds to hundreds of microseconds, platform dependent) | Memory access (very fast) |
| Effect on scan time | Increases it in proportion to the number of immediate accesses | None beyond the normal I/O update |
| Determinism | Lower, since the values can change mid-scan | Higher |
| Applicability | Often restricted to certain modules or local I/O | Works with all configured I/O |
| Diagnostic and force behavior | May differ from standard access (forces may or may not be honored) | Standard, well-defined |

### Platform-Specific Implementations

The summaries below are general. Exact instruction names, syntax, behavior, and restrictions vary by model, firmware, and software version, and must be verified in the manufacturer's documentation.

| Platform | Immediate Input | Immediate Output | Notes |
| --- | --- | --- | --- |
| Siemens S7-1200/1500 | Peripheral input access, address with `:P` suffix (for example, `%I0.0:P`) | Peripheral output access, address with `:P` suffix (for example, `%Q0.0:P`) | Reading `:P` accesses the module directly. For writes, the output is sent to the module and the process image output is also updated for that address in S7-1200/1500 (verify per CPU family and version) |
| Siemens S7-300/400 | Direct peripheral access using `PIB`, `PIW`, `PID` (read) | Direct peripheral access using `PQB`, `PQW`, `PQD` (write) | Peripheral addresses are separate from the process image addresses; reading or writing them does not touch the image table |
| Rockwell SLC 500 / MicroLogix | `IIM` (Immediate Input with Mask) | `IOM` (Immediate Output with Mask) | Instruction operates on a word of an I/O slot with a mask; `IIM` updates the input image words for the masked bits, and `IOM` updates the physical output for the masked bits and the output image |
| Rockwell Logix 5000 | `IIN` (Immediate Input) | `IOT` (Immediate Output) | Operate on tags associated with a module's data; the update is controller-to-module data via the module's connection; behavior with remote I/O depends on the network and module type |
| Mitsubishi MELSEC | `DX` (direct input device) | `DY` (direct output device) | Direct access devices read or write the module state immediately (for example, `DX0` and `DY10`); also refresh instructions on some series |
| Omron CJ/CP | `!` prefix on input bit or word operands (immediate refresh) and `IORF` (I/O Refresh instruction) | `!` prefix on output operands and `IORF` | `IORF` refreshes a specified range of I/O words; the `!` prefix applies immediate refresh to that operand for supported instructions |
| Modicon / Schneider | Immediate or event-based input access in specific modules or tasks | Immediate output access in specific modules or tasks | Often implemented via event or fast tasks with specialized I/O (verify per platform) |
| CODESYS-based runtimes | Not generally a single standard instruction; achieved by a fast task, direct I/O access functions, or hardware-specific libraries | Same | Behavior is determined by the runtime vendor and the I/O driver |

#### Siemens: Peripheral Access with `:P`

In TIA Portal (S7-1200/1500), appending `:P` to an I/O address makes the instruction access the peripheral directly instead of the process image.

**Example (SCL)**

```iecst
// Standard access: reads the process image (snapshot from cycle start)
#sensor_img := %I0.0;

// Direct access: reads the physical input at this moment
#sensor_now := %I0.0:P;

// Direct write: sends the value to the physical output at this moment
%Q0.0:P := #fast_reject_cmd;
```

Typical points to verify for the target CPU:

- Whether the write with `:P` also updates the process image output for that address.
- Whether the same bit written later by a standard assignment (to `%Q0.0`) will overwrite the direct write at the next output scan. A later standard write to the same address can override the direct command at the end of the cycle, so use one consistent access method per output.
- That the module is in the central rack or supports direct access. Distributed I/O such as PROFINET devices is accessed through the network and its timing is determined by the update cycle of the connection (see the distributed I/O section below).

**Example (S7-300/400 STL-style direct word read, illustrative)**

```plaintext
L PIW 256      // load peripheral input word at address 256 directly from the module
T MW 10        // transfer to a memory word
```

#### Rockwell SLC 500 and MicroLogix: `IIM` and `IOM`

`IIM` and `IOM` operate on a slot's word with a **mask** that selects which bits are updated, so unmasked bits are not affected.

| Parameter | Meaning |
| --- | --- |
| Slot | The I/O slot address of the module (for example, `I:1` for input slot 1) |
| Mask | A hexadecimal or integer mask selecting the bits to update |
| Length | Number of words (for supported modules) |

**Example (illustrative ladder-style notation)**

```plaintext
|--[ ]--- Start_Cmd ----------------------( IOM  Slot O:2   Mask 0001h )--|
|--[ ]--- Rung_Enable -------------------( IIM  Slot I:1   Mask 0003h )--|
```

Here `IIM` updates the image bits for the first two inputs of input slot 1 from the module immediately, and `IOM` drives the first output bit of slot 2 immediately. Exact parameter names and the I/O address format vary by processor and software; verify with the instruction set reference.

For `IIM`, the CPU reads the specified bits from the module and updates the input image for those bits, so subsequent standard contacts on the same bits see the new value for the remainder of the scan. For `IOM`, the CPU writes the specified bits of the output image word to the module immediately.

#### Rockwell Logix 5000: `IIN` and `IOT`

In Logix 5000 controllers, `IIN` (Immediate Input) updates input data for a module's tags from the module immediately, and `IOT` (Immediate Output) sends output data to the module immediately. They apply to the tags of the module specified in the instruction operand and work with modules on the local chassis; they are intended for use in tasks where the scan or update time is critical.

**Example (Structured Text, illustrative)**

```iecst
// Update the input tags of the module immediately, then use them
IIN(Local:1:I);
IF Local:1:I.Data.0 THEN
    Reject_Cmd := TRUE;
END_IF;

// Send the output tags of the module immediately
Local:2:O.Data.0 := Reject_Cmd;
IOT(Local:2:O);
```

Points to verify:

- The instruction operates at the **module (connection) level**, not on individual bits.
- With remote I/O over EtherNet/IP, the data exchange follows the **Requested Packet Interval (RPI)** of the connection, and an immediate instruction may not make the data truly instantaneous across the network. Behavior depends on the module and the firmware.
- `IOT` can interact with the normal end-of-task output update of the same data. Writing the same tag in standard code can overwrite the value at the next regular update.

#### Mitsubishi MELSEC: Direct Devices `DX` and `DY`

Mitsubishi MELSEC provides direct devices that bypass the I/O refresh. A contact on `DX0` reads input `X0` directly from the module at execution time, and a coil on `DY10` drives output `Y10` directly.

**Example (illustrative ladder-style notation)**

```plaintext
|--[ DX0 ]------------------------------( DY10 )--|
```

The contact reads the module directly, and the coil writes the module directly. Direct devices are usually limited to modules on the base unit and are subject to scan time overhead on each access. Refer to the programming manual of the specific series (for example, iQ-R or iQ-F) for supported modules and limits.

#### Omron CJ/CP: `!` Prefix and `IORF`

In Omron CJ and CP series, I/O refresh normally occurs once per cycle after program execution. Two methods give earlier access:

- **Immediate refresh prefix (`!`):** prefixing a bit or word operand with `!` (for example, `!0.00` for an input or `!100.00` for an output) makes the instruction refresh that bit or word from or to the module at the time of execution (for supported instruction types).
- **`IORF` (I/O REFRESH):** refreshes a specified range of I/O words on demand, for example, to refresh a block of input words in the middle of the program.

**Example (illustrative notation)**

```plaintext
IORF 000 000          // refresh input word 000 immediately (range start and end)
LD   0.00             // now reads the freshly refreshed bit
OUT  100.00
IORF 100 100          // refresh output word 100 immediately
```

Exact operand syntax and the I/O ranges permitted differ between CJ, CP, and NJ/NX families, so verify them in the instruction reference.

### Programming Patterns

#### Pattern 1: Place Immediate Reads Close to Their Use

Because the value is fresh only at the instant of the read, position the immediate instruction directly before the logic that depends on it, and use the result in that logic.

**Example**

```iecst
// Read the sensor immediately, then decide in the same code block
Sensor_Now := %I0.0:P;                 // platform-specific direct read
IF Sensor_Now AND Part_Present_Armed THEN
    %Q0.2:P := TRUE;                   // platform-specific direct write: fire the diverter
END_IF;
```

#### Pattern 2: Buffer the Immediate Value for Consistent Use

If several rungs need the same fresh value, read it once into an internal tag and use the tag, so the logic remains consistent within the scan.

```iecst
Sensor_Fresh := %I0.0:P;               // read once
Reject_Cmd   := Sensor_Fresh AND Bad_Part;
Alarm_Cmd    := Sensor_Fresh AND Jam_Detect;
```

Reading the same physical input with direct access in several places can produce different values in different rungs of the same scan, which creates the inconsistency the image table was designed to prevent.

#### Pattern 3: Single Writer for Each Output

An output should have one owner. If a program uses an immediate write for an output, avoid also writing that same output through the image table elsewhere.

**Example (problem)**

```iecst
%Q0.0:P := Fast_Condition;             // immediate write
%Q0.0   := Slow_Condition;             // standard write overwrites at the output scan
```

In this example, the standard write sets the image bit, and the normal output scan can later drive the physical output to the value of `Slow_Condition`, undoing the immediate write [Inference: the exact outcome depends on whether the platform also updates the image on an immediate write].

**Example (recommended)**

```iecst
Out_Cmd := Fast_Condition OR Slow_Condition;
%Q0.0:P := Out_Cmd;                    // single writer, one combined command
```

#### Pattern 4: Pulse Capture Using Immediate Read Inside a Fast Task

For pulses shorter than the scan time, an immediate read executed once per scan still misses pulses that begin and end between executions. A better approach is to place the logic in a short periodic task and read the input there.

$$W_{pulse} > \max(T_{filter},\, T_{task})$$

where $T_{task}$ is the periodic task interval. If this is still insufficient, use latching inputs, interrupt inputs, or a high-speed counter.

#### Pattern 5: Using Immediate Output for Early Actuation

For example, a diverter that must fire as soon as a vision system result is available, even if the rest of the program takes several milliseconds to finish.

```iecst
// Placed immediately after the result is computed, early in the program
IF Vision_Result_Bad THEN
    %Q0.5:P := TRUE;                   // fire the diverter now, not at the end of the scan
END_IF;
```

The timing benefit is bounded by the module switching time and by the position of this code in the scan.

### Worked Example: Response Time with and without Immediate I/O

**Scenario.** A reject station uses a photoeye and a solenoid. The measured values are:

| Item | Value |
| --- | --- |
| Scan time $T_{scan}$ | 20 ms |
| Input filter $T_{filter}$ | 2 ms |
| Output module delay $T_{out,delay}$ | 1 ms |
| Immediate input access time $T_{access,in}$ | 0.2 ms |
| Immediate output access time $T_{access,out}$ | 0.2 ms |
| Logic between the instructions $T_{logic}$ | 0.1 ms |
| Required worst-case response | 30 ms |

**Step 1: Standard access**

$$T_{resp,max} \approx 2 + 2(20) + 1 = 43\,\text{ms}$$

This exceeds the 30 ms requirement.

**Step 2: Immediate access, immediate instructions placed at the top of the program**

In the worst case the photoeye changes just after the immediate read has executed, so the change waits for the next scan to reach the instruction:

$$T_{wait} \le T_{scan} = 20\,\text{ms}$$



$$T_{resp,imm,max} \approx T_{filter} + T_{wait} + T_{access,in} + T_{logic} + T_{access,out} + T_{out,delay}$$



$$T_{resp,imm,max} \approx 2 + 20 + 0.2 + 0.1 + 0.2 + 1 = 23.5\,\text{ms}$$

This meets the 30 ms requirement with 6.5 ms of margin.

**Step 3: Cost in scan time**

Each immediate access adds backplane time. With one immediate read and one immediate write per scan, the added scan time is about:

$$\Delta T_{scan} \approx T_{access,in} + T_{access,out} = 0.4\,\text{ms}$$

so the scan becomes approximately 20.4 ms, which is a 2 percent increase.

**Step 4: Alternative using a 5 ms periodic task**

If the reject logic is moved into a 5 ms periodic task with standard image-table access updated at the task rate:

$$T_{resp,max} \approx 2 + 2(5) + 1 = 13\,\text{ms}$$

**Output**

| Approach | Worst-case response | Meets 30 ms? | Side effects |
| --- | --- | --- | --- |
| Standard access, 20 ms scan | 43 ms | No | None |
| Immediate I/O at top of program | 23.5 ms | Yes (6.5 ms margin) | +0.4 ms scan time, loss of snapshot consistency for those two points |
| 5 ms periodic task, standard access | 13 ms | Yes (17 ms margin) | Task design effort, data coherency between tasks |

The periodic-task approach gives the larger margin here, because the logic executes four times as often. Immediate I/O gives a smaller, simpler improvement when the logic must stay in the main task. All three assume the module and platform behave as described, and the results must be verified on the target hardware.

### Python Simulation of Standard versus Immediate Access

The following script simulates a field input that goes high during a scan and compares when a standard read and an immediate read first see it.

```python
# Simulation: the field input goes high at t = 3 ms into a 20 ms scan.
# The program has a standard read at the start of the scan snapshot
# and an immediate read executed at t = 10 ms.

SCAN_MS = 20.0
INPUT_RISE_MS = 3.0          # field event time within the scan
IMMEDIATE_READ_MS = 10.0     # time at which the immediate instruction executes

def field_input(t_ms):
    return t_ms >= INPUT_RISE_MS

# Input image is captured at t = 0 (start of scan)
image_value = field_input(0.0)

# Immediate read executes at t = 10 ms
immediate_value = field_input(IMMEDIATE_READ_MS)

print(f"Input image (snapshot at 0 ms): {int(image_value)}")
print(f"Immediate read at {IMMEDIATE_READ_MS:.0f} ms: {int(immediate_value)}")

# Next scan starts at t = 20 ms, so the image sees the event then
next_image_value = field_input(SCAN_MS)
print(f"Input image in next scan (20 ms): {int(next_image_value)}")

latency_standard = SCAN_MS - INPUT_RISE_MS          # until the next snapshot
latency_immediate = IMMEDIATE_READ_MS - INPUT_RISE_MS
print(f"Detection delay, standard access : {latency_standard:.1f} ms")
print(f"Detection delay, immediate access: {latency_immediate:.1f} ms")
```

**Output**

```plaintext
Input image (snapshot at 0 ms): 0
Immediate read at 10 ms: 1
Input image in next scan (20 ms): 1
Detection delay, standard access : 17.0 ms
Detection delay, immediate access: 7.0 ms
```

In this scenario the immediate read detects the event 10 ms earlier. The simulation ignores module filter delay and backplane access time.

### Immediate I/O with Distributed and Remote I/O

Distributed I/O (for example, remote racks and field devices connected by PROFINET, EtherNet/IP, EtherCAT, or PROFIBUS) exchanges data with the controller cyclically over a network. An immediate instruction applied to remote I/O generally cannot bypass the network update:

- The data the CPU can access is limited to the most recently received network frame (inputs) or the next frame to be sent (outputs).
- The effective freshness is therefore bounded by the connection update time (such as the RPI or send clock), not by the CPU.
- Some platforms reject immediate access to remote I/O, accept the instruction but treat it as a standard access, or only update the local copy of the data.

The response time with remote I/O is approximately:

$$T_{resp,remote} \approx T_{filter} + T_{net,in} + T_{wait} + T_{logic} + T_{net,out} + T_{out,delay}$$

where $T_{net,in}$ and $T_{net,out}$ are the network update times in each direction. Immediate instructions do not reduce $T_{net,in}$ or $T_{net,out}$.

For fast control with distributed I/O, the usual approaches are:

- Set the connection update rate (RPI or send clock) to match the requirement.
- Use isochronous or synchronized modes where the platform supports them.
- Use local high-speed I/O or technology modules for the time-critical signals.
- Use drive- or module-level functions (for example, a fast input directly connected to a drive's function) to bypass the controller loop.

```mermaid
flowchart TD
    A["Need faster I/O response"] --> B{"I/O located in local rack or on remote network?"}
    B -- "Local rack" --> C{"Response within one scan acceptable?"}
    B -- "Remote / distributed" --> D["Reduce RPI / send clock, use isochronous mode, or local fast I/O"]
    C -- "Yes" --> E["Use immediate I/O instructions"]
    C -- "No, faster than scan" --> F{"Pulse shorter than scan?"}
    F -- "Yes" --> G["Use latching input, interrupt input, or high-speed counter"]
    F -- "No" --> H["Use periodic or interrupt task"]
```

### Interaction with Forcing, Simulation, and Diagnostics

- **Forces:** In many platforms, an input force is applied to the input image table and an output force is applied at the output stage. Whether an immediate instruction honors a force varies: an immediate input read may return the real module state and ignore an input force, or it may return the forced value. Test force behavior on the target platform before relying on it during commissioning.
- **Simulation:** Simulators and virtual commissioning tools may not implement direct access, may treat it as a standard access, or may report errors. Timing results from simulation are not valid for immediate I/O.
- **Monitoring:** Online monitoring displays often show the image table value, which may differ from the value the immediate instruction obtained. When troubleshooting, a bit that appears in one state in the monitor might have been read as another state by the immediate instruction at the moment of execution.
- **Diagnostics:** A failed or removed module can cause an immediate instruction to raise a fault or return an error (for example, a module access fault), where a standard access would simply use stale image data. Handle these conditions in the fault routine or diagnostic logic.

### Limitations and Restrictions

1. **Instruction cost.** Each access is a bus transaction that takes longer than a memory access and extends the scan.
2. **Consistency loss.** The value may change between two reads in one scan, causing inconsistent decisions.
3. **Module restrictions.** Many platforms support immediate access only for certain modules, typically discrete modules in the local chassis. Analog, specialty, and remote modules may be unsupported or need specific methods.
4. **Granularity.** Some platforms operate on a word or module (with masks), not on single bits, so unintended bits can be affected if masks are wrong.
5. **Interaction with the image.** Whether the image table is updated by the immediate instruction is platform-specific, and this affects later logic in the same scan.
6. **Filter time.** The module's input filter still applies, so short pulses are not captured by reading faster.
7. **Output delay.** Output module switching time (for example, several milliseconds for relay outputs) is unaffected.
8. **Unit of work per scan.** The instruction executes at most once per scan unless it is placed in a loop or a faster task. Loops that call immediate instructions repeatedly can extend the scan significantly and risk a watchdog fault.
9. **Task context.** Immediate instructions in a low-priority task may be delayed by preemption from higher-priority tasks.
10. **Maintainability.** Mixed access methods make logic harder to understand and troubleshoot.

### Alternatives to Immediate I/O

| Requirement | Alternative | Notes |
| --- | --- | --- |
| Shorter effective scan for specific logic | Periodic task at a shorter interval | Preserves image-table consistency within the task; requires data coherency design |
| Event response faster than any scan | Interrupt input or event task | Executes on a hardware event; keep the routine short |
| Very short pulses | Latching (pulse-catch) inputs | The module stores the event until the next read |
| Fast pulse counting | High-speed counter module or on-board HSC | Counts independently of the scan |
| Precise positioning or cam control | Motion or technology module | Hardware-level response |
| Fast output timing | Hardware output functions (for example, PTO, time-based or position-based output) | Output timing independent of the scan |
| Fast I/O handling on distributed systems | Smaller RPI, isochronous mode, local I/O at the point of control, drive-based fast inputs | Reduces network contribution |
| Overall slow scan | Optimize the program or use a faster CPU | Improves all logic, not just selected I/O |

### Design Guidelines and Best Practices

1. **Start from a measured requirement.** Confirm by calculation or measurement that standard access cannot meet the response time before adding immediate I/O.
2. **Prefer faster tasks and hardware features** (periodic tasks, interrupt inputs, high-speed counters, latching inputs) over scattered immediate instructions.
3. **Use immediate instructions sparingly** and only for the few signals that need them.
4. **Place them deliberately.** Put immediate reads early in the program (just before they are needed) and immediate writes as soon as the result is available.
5. **Buffer immediate reads in internal tags** when several parts of the logic need the same value.
6. **Maintain a single owner per output** and avoid mixing immediate and image-table writes to the same address.
7. **Confirm the platform behavior** for image updating, force handling, and remote I/O before relying on it.
8. **Re-measure scan time and response time** after adding immediate instructions, on real hardware and under realistic load.
9. **Keep watchdog margin.** Each immediate access increases scan time and must be included in the maximum scan time used to size the watchdog.
10. **Document each use** with the reason, the signals involved, and the expected timing benefit.
11. **Handle module faults.** Include diagnostic handling for module access errors.
12. **Do not use immediate I/O for safety functions.** Emergency stops and other safety functions require hardwired safety circuits or certified safety controllers and I/O designed according to the applicable functional safety standards.

### Common Pitfalls

1. **Assuming "immediate" means "instant" and independent of the scan.** The instruction still executes only when the program reaches it, and the module filter and output delays remain.
2. **Using immediate instructions on remote I/O** and expecting sub-scan response, when the network update time dominates.
3. **Scattering immediate reads of the same input** across the program, producing inconsistent decisions within one scan.
4. **Mixing immediate and standard writes to one output,** causing the later standard write to overwrite the immediate result.
5. **Overusing immediate instructions in loops,** which inflates scan time and can trigger watchdog faults.
6. **Ignoring masks on word-level instructions,** which can overwrite neighboring bits.
7. **Relying on simulation results** for timing, which does not model backplane access.
8. **Forgetting module faults,** because an immediate access to a missing module can raise a fault that standard access would not.
9. **Using immediate I/O to compensate for a poorly structured program,** when optimizing the scan or using tasks would solve the root cause.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Scan time increased noticeably after adding immediate instructions | Many bus transactions per scan, or immediate instructions in loops | Reduce the number of accesses, remove them from loops, re-measure |
| Output pulses briefly then returns to the earlier state | A later standard write to the same output overwrote the immediate write at the output scan | Use one writer, combine conditions, and choose one access method per output |
| The same input shows different values in different rungs | Direct reads at multiple places within one scan | Read once into an internal tag |
| No improvement in response time | Module filter time, output switching delay, or remote I/O network time dominates | Re-calculate the response budget, and shorten the dominant term |
| Immediate instruction ignored with remote I/O | Platform does not support immediate access for the module or network | Check the documentation, use a periodic task, smaller RPI, or local fast I/O |
| Online monitor shows a bit state that does not match behavior | The monitor shows the image, while the instruction used the module state | Compare with module diagnostics and an external measurement |
| Force does not affect an immediate instruction | The immediate path bypasses the force mechanism on this platform | Test the behavior and avoid relying on forces for these addresses |
| Module access fault when the instruction runs | Module removed, failed, or configured differently | Check the diagnostic buffer, hardware configuration, and module status |
| Neighboring bits change unexpectedly after `IOM` or similar | Mask includes more bits than intended | Correct the mask and verify the word layout |

**Conclusion**

Immediate input and output instructions bypass the input and output image tables for selected I/O points, so the program reads the current state of the module or drives the module without waiting for the normal scan-cycle updates. They can reduce the data staleness seen by time-critical logic, but they do not remove the module's input filter time, the output module switching time, or the network update time of distributed I/O, and they execute only when the program reaches them. They also lengthen the scan, reduce determinism, break the snapshot consistency of the image tables for the affected points, and behave differently across platforms. Effective use depends on measuring the real timing requirement, using the instructions sparingly and deliberately, buffering fresh values, keeping a single writer per output, and considering periodic tasks, interrupt inputs, latching inputs, and hardware technology functions as alternatives. Because instruction names, syntax, image-table behavior, force handling, and remote I/O support vary across manufacturers, CPU families, and firmware versions, each project should verify the behavior against the documentation and confirm it by measurement on the target hardware.

**Related Topics**

- Input and output image tables and process image partitioning
- Scan time measurement and optimization
- Watchdog timers and scan time faults
- Periodic, event, and interrupt task configuration
- Interrupt inputs, latching inputs, and high-speed counters
- Requested Packet Interval (RPI), send clock, and isochronous I/O
- Input filtering, debouncing, and output module switching characteristics
- Forcing and simulation of I/O
- Technology modules, motion control, and hardware-timed outputs
- Data coherency between tasks
- Module diagnostics and I/O fault handling
- Functional safety I/O and safety controllers