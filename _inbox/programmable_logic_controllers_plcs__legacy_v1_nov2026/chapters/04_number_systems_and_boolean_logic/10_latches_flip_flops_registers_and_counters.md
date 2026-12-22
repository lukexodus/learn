## Latches, Flip Flops, Registers, and Counters


Latches, flip-flops, registers, and counters are the memory and sequencing building blocks of digital logic. A latch or flip-flop stores one bit, a register groups several flip-flops to store a multi-bit value, and a counter is a register whose stored value advances according to a rule (usually increment or decrement on each event). In a PLC these concepts appear as set/reset coils, `SR` and `RS` function blocks, edge-triggered bit copies, `WORD` and `DWORD` data registers, shift instructions, and the standard `CTU`, `CTD`, and `CTUD` counter blocks. Understanding the hardware-level concepts explains why PLC memory instructions behave as they do, particularly regarding dominance, edge sensitivity, initial state, and retention.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Bistable | A circuit with two stable states, able to hold one bit indefinitely |
| Latch | A level-sensitive memory element: its output follows or is set by the input while an enable or set/reset level is active |
| Flip-flop | An edge-triggered memory element: it samples its input only at a clock edge |
| Clock | A signal whose edges determine when state may change |
| Register | A group of flip-flops (or a memory word) holding a multi-bit value |
| Counter | A register that steps through a sequence of values in response to events |
| Modulus ($N$) | The number of distinct states a counter cycles through |
| Preset (PV) | The target count value of a PLC counter |
| Accumulated value (CV) | The current count held by a PLC counter |
| Dominance | Which input (Set or Reset) wins when both are active |
| Retentive | Holds value through power loss or stop-to-run transitions (platform and configuration dependent) |
| Fan-out of state | One state variable feeding several outputs |

**Level-sensitive versus edge-sensitive.** A level-sensitive element responds for as long as an input is at a particular level. An edge-sensitive element responds only at the instant an input changes (0 to 1 for a rising edge, 1 to 0 for a falling edge). Edge sensitivity is what prevents a held pushbutton from causing repeated actions.

### Latches

A latch is the simplest memory element. It holds its output after the input that caused it has disappeared.

#### SR Latch

An SR latch has a Set input and a Reset input. Set drives the output to 1, Reset drives it to 0, and when neither is active the output holds.

| S | R | $Q_{prev}$ | $Q_{next}$ | Action |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | Hold |
| 0 | 0 | 1 | 1 | Hold |
| 1 | 0 | X | 1 | Set |
| 0 | 1 | X | 0 | Reset |
| 1 | 1 | X | undefined (hardware) | Forbidden in a basic hardware latch |

The simultaneous Set and Reset case is undefined or invalid in a basic hardware latch (a basic NOR latch drives both outputs low, and releasing both inputs at once leaves an unpredictable final state). PLC function blocks remove this ambiguity by assigning dominance.

| PLC block | Inputs | Equation | Both active |
| --- | --- | --- | --- |
| `SR` (set dominant) | `S1`, `R` | $Q1 = S1 + (\overline{R} \cdot Q1_{prev})$ | $Q1 = 1$ |
| `RS` (reset dominant) | `S`, `R1` | $Q1 = \overline{R1} \cdot (S + Q1_{prev})$ | $Q1 = 0$ |

```iecst
VAR
    RunLatch : RS;          // reset dominant
    StartCmd, StopCmd, Fault : BOOL;
    RunRequest : BOOL;
END_VAR

RunLatch(SET := StartCmd, RESET1 := StopCmd OR Fault);
RunRequest := RunLatch.Q1;
```

Parameter names vary between vendor libraries (`SET` and `RESET1`, `S` and `R1`, and so on), so check the target library. Reset dominance is generally preferred for stop and fault functions, so that a start command cannot override a stop.

#### Gated (Enable) Latch

A gated latch (D latch) is transparent while its enable input is active and holds the last value when the enable is inactive.

| Enable | D | $Q_{next}$ |
| --- | --- | --- |
| 0 | X | $Q_{prev}$ (hold) |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

```iecst
IF Enable THEN
    Q := D;
END_IF;
```

An `IF` with no `ELSE` creates exactly this behavior, since `Q` holds its old value when `Enable` is FALSE. This can be intentional (a latch) or an accidental memory when combinational logic was intended.

#### Latch and Unlatch Instructions

Many ladder platforms provide set and reset output instructions (drawn as `(S)` and `(R)`, or `OTL` and `OTU` on some platforms).

```plaintext
|--[ Start ]-------------------( S )-- Pump --|
|--[ Stop  ]-------------------( R )-- Pump --|
```

When the reset rung executes after the set rung in a scan, reset wins if both conditions are true, and the reverse order gives set dominance. This order dependence is implementation specific, so confirm it for the target PLC or use `RS` and `SR` blocks, whose dominance is defined.

**Example 1: Order dependence of a latch built with assignments.**

```iecst
// Order A: reset last, so reset dominates
Motor := Motor OR Start;
Motor := Motor AND NOT Stop;

// Order B: set last, so set dominates
Motor := Motor AND NOT Stop;
Motor := Motor OR Start;
```

**Output:** With `Start` and `Stop` both TRUE, order A leaves `Motor` FALSE and order B leaves `Motor` TRUE. The expressions are identical but the behavior differs, so dominance should be stated in the specification.

#### Seal-In (Holding) Circuit

The relay-origin form of a latch uses an output contact in parallel with the start contact.

$$Motor_{next} = (Start + Motor) \cdot Stop \cdot OL$$

Here `Stop` and `OL` are wired so that 1 means healthy (normally closed field devices).

```plaintext
|--+--[ Start ]--+--[ Stop ]--[ OL ]------( Motor )--|
|  |             |
|  +--[ Motor ]--+
```

This is functionally a reset-dominant latch: opening `Stop` or `OL` drops the output regardless of `Start`. It is volatile unless the output bit is configured as retentive.

### Flip-Flops

A flip-flop changes state only on a clock edge, so its output is stable between edges even if the data input changes.

| Type | Behavior at the active clock edge | Characteristic equation |
| --- | --- | --- |
| D | Captures the data input | $Q_{next} = D$ |
| T | Toggles when $T=1$, holds when $T=0$ | $Q_{next} = T \oplus Q$ |
| JK | $J$ sets, $K$ resets, both toggle, neither holds | $Q_{next} = J\overline{Q} + \overline{K}Q$ |
| SR | Set, reset, or hold (both active invalid) | $Q_{next} = S + \overline{R}Q$ (with $SR = 0$) |

**JK truth table:**

| J | K | $Q_{next}$ | Action |
| --- | --- | --- | --- |
| 0 | 0 | $Q$ | Hold |
| 0 | 1 | 0 | Reset |
| 1 | 0 | 1 | Set |
| 1 | 1 | $\overline{Q}$ | Toggle |

#### Latch versus Flip-Flop

| Property | Latch | Flip-flop |
| --- | --- | --- |
| Sensitivity | Level | Edge |
| Transparent while enabled | Yes | No |
| Typical hardware use | Simple storage, holding | Synchronous design, counters, registers |
| Typical PLC counterpart | `SR`, `RS`, set/reset coils | Edge-triggered action (`R_TRIG` plus assignment) |

#### Edge Detection as the PLC Clock

In a PLC, the equivalent of a clock edge is the transition detected by comparing the present value with the value stored from the previous scan.

$$Rising = A \cdot \overline{A_{prev}} \qquad Falling = \overline{A} \cdot A_{prev}$$

| Block | Output TRUE when |
| --- | --- |
| `R_TRIG` | `CLK` changes from FALSE to TRUE |
| `F_TRIG` | `CLK` changes from TRUE to FALSE |

Each edge-detector instance stores the previous value of one signal, so one instance must be used per signal. Sharing an instance corrupts its history. A signal shorter than one scan can be missed, so very short pulses need hardware filtering, interrupt inputs, or latching inputs.

#### D Flip-Flop in a PLC

```iecst
VAR
    ClkEdge : R_TRIG;
    DataIn  : BOOL;
    Q       : BOOL;
END_VAR

ClkEdge(CLK := Clock);
IF ClkEdge.Q THEN
    Q := DataIn;          // sample data only on the rising edge of Clock
END_IF;
```

**Output:** `Q` changes only on rising edges of `Clock`. Changes in `DataIn` between edges have no effect.

#### T Flip-Flop: Push-On / Push-Off

```iecst
VAR
    PB      : BOOL;
    PBEdge  : R_TRIG;
    Running : BOOL;
END_VAR

PBEdge(CLK := PB);
IF PBEdge.Q THEN
    Running := NOT Running;
END_IF;
```

**Output:** Each press of `PB` toggles `Running`. Without the edge detector, `Running` would toggle on every scan while the button is held.

#### JK Flip-Flop

```iecst
IF ClkEdge.Q THEN
    IF J AND K THEN
        Q := NOT Q;
    ELSIF J THEN
        Q := TRUE;
    ELSIF K THEN
        Q := FALSE;
    END_IF;
END_IF;
```

### Registers

A register is a group of flip-flops sharing a clock, holding a multi-bit value. In a PLC, a register corresponds to a data word in memory: a `BYTE` (8 bits), `WORD` (16 bits), `DWORD` (32 bits), or `LWORD` (64 bits), or an array of `BOOL`.

| Register type | Description | PLC form |
| --- | --- | --- |
| Storage (parallel) register | Loads all bits at once on a load signal | `Reg := Data;` on an edge or condition |
| Shift register | Moves bits one position per clock | `SHL`, `SHR`, `ROL`, `ROR`, bit-shift instructions, array loop |
| Status/flag register | Packs several flags in one word | Bit-packed `WORD` |
| Holding register (communications) | Word accessible over a fieldbus | Modbus holding register |

#### Parallel Load Register

```iecst
VAR
    LoadEdge : R_TRIG;
    DataIn   : WORD;
    Reg      : WORD;
END_VAR

LoadEdge(CLK := LoadCmd);
IF LoadEdge.Q THEN
    Reg := DataIn;
END_IF;
```

A register that loads only on an edge captures a consistent snapshot of the data, which is useful for freezing a measurement at the moment of an event (for example, capturing a counter value when a sensor trips).

#### Shift Registers

Shift registers move stored bits one position on each trigger. Types include serial-in/serial-out (SISO), serial-in/parallel-out (SIPO), and parallel-in/serial-out (PISO), plus circular (ring) forms.

| Operation | Structured Text | Effect on a 8-bit value `0000 1101` |
| --- | --- | --- |
| Shift left by 1 | `SHL(x, 1)` | `0001 1010` (zero fills the right) |
| Shift right by 1 | `SHR(x, 1)` | `0000 0110` (zero fills the left) |
| Rotate left by 1 | `ROL(x, 1)` | `0001 1010` (the leftmost bit wraps to the right) |
| Rotate right by 1 | `ROR(x, 1)` | `1000 0110` (the rightmost bit wraps to the left) |

For the value `0000 1101` (decimal 13), a left shift by one is equivalent to multiplication by 2 (26), and a right shift by one to integer division by 2 (6), provided no significant bits are shifted out.

**Example 2: Bit shift register for part tracking on a conveyor.**

Each position in the register represents a station. A new part sensor reading enters at one end, and the whole register shifts once per index pulse, so a bit reaching the reject position identifies a part to eject.

```iecst
VAR
    IndexEdge  : R_TRIG;
    Track      : WORD;           // bit 0 = entry, bit 7 = reject station
    PartPresent: BOOL;           // sensor at entry
    RejectNow  : BOOL;
END_VAR

IndexEdge(CLK := IndexPulse);
IF IndexEdge.Q THEN
    Track := SHL(Track, 1);                 // advance all parts one station
    IF PartPresent THEN
        Track := Track OR 16#0001;          // new part enters at bit 0
    END_IF;
END_IF;

RejectNow := (Track AND 16#0080) <> 0;      // bit 7 reaches reject station
```

**Output:** `RejectNow` is TRUE when a tracked part occupies the reject station. Bits shifted past the top of the used range accumulate in bits 8 and above of the `WORD`, so a production design should mask or clear them (for example, `Track := Track AND 16#00FF`) to prevent stale data. Shift instruction syntax and the handling of bits shifted out vary by platform.

#### Bit-Packed Status Words

| Bit | Meaning |
| --- | --- |
| 0 | Running |
| 1 | Fault active |
| 2 | Auto mode |
| 3 | Ready |
| 4–15 | Spare |

```iecst
Status := 16#0000;
IF Running THEN Status := Status OR 16#0001; END_IF;
IF Fault   THEN Status := Status OR 16#0002; END_IF;
FaultFlag := (Status AND 16#0002) <> 0;
```

Packing bits into words reduces communication register usage, but the bit order and word order must be documented for any external system reading the data.

#### Register Capacity

An $n$-bit register can hold $2^n$ distinct values.

| Width | Unsigned range | Signed range (two's complement) |
| --- | --- | --- |
| 8 bits (`BYTE`, `USINT`, `SINT`) | 0 to 255 | -128 to 127 |
| 16 bits (`WORD`, `UINT`, `INT`) | 0 to 65,535 | -32,768 to 32,767 |
| 32 bits (`DWORD`, `UDINT`, `DINT`) | 0 to 4,294,967,295 | -2,147,483,648 to 2,147,483,647 |

### Counters

A counter is a register that changes value by a fixed rule on each event. The hardware view distinguishes asynchronous (ripple) counters, where each stage is clocked by the previous stage, from synchronous counters, where all stages share one clock. In a PLC, a counter instruction implements a synchronous behavior inside the scan.

#### Counter Terminology and Modulus

An $n$-bit binary counter has up to $2^n$ states, counting from 0 to $2^n - 1$ and then wrapping to 0.

$$N_{max} = 2^n \qquad f_{out} = \frac{f_{in}}{N}$$

A modulo-$N$ counter divides the input frequency by $N$.

| Counter type | Sequence |
| --- | --- |
| Binary up | 0, 1, 2, ..., $2^n - 1$, 0 |
| Binary down | $2^n - 1$, ..., 1, 0, $2^n - 1$ |
| BCD (decade) | 0 to 9, then 0 |
| Ring | A single 1 rotates through the bits |
| Johnson (twisted ring) | $2n$ states from $n$ bits |
| Gray-code | One bit changes per step |

**Example 3: Number of flip-flops needed.** To count 60 events (a modulo-60 counter):

$$n = \lceil \log_2 60 \rceil = 6$$

Six flip-flops provide 64 states, so the counter must be forced back to 0 after state 59.

#### Standard IEC 61131-3 Counters

| Block | Counts | Key inputs | Key outputs |
| --- | --- | --- | --- |
| `CTU` | Up on each rising edge of `CU` | `CU`, `RESET`, `PV` | `Q` (TRUE when `CV >= PV`), `CV` |
| `CTD` | Down on each rising edge of `CD` | `CD`, `LOAD`, `PV` | `Q` (TRUE when `CV <= 0`), `CV` |
| `CTUD` | Up and down | `CU`, `CD`, `RESET`, `LOAD`, `PV` | `QU` (`CV >= PV`), `QD` (`CV <= 0`), `CV` |

Counter blocks detect rising edges internally, so a held input counts once. Parameter names, data types, and reset behavior vary between platforms. Some vendor counters (such as legacy Allen-Bradley `CTU`) use different structures with `.PRE`, `.ACC`, `.DN` members, so consult the target documentation.

**Example 4: Batch counter.**

```iecst
VAR
    cBottle   : CTU;
    BottleSns : BOOL;
    ResetBtn  : BOOL;
    BatchFull : BOOL;
    Count     : INT;
END_VAR

cBottle(CU := BottleSns, RESET := ResetBtn, PV := 24);
BatchFull := cBottle.Q;
Count     := cBottle.CV;
```

**Output:** `BatchFull` becomes TRUE when 24 rising edges have been counted, and `Count` shows the running total. Resetting clears `CV` to 0.

**Example 5: Auto-reset batch with diverter pulse.**

```iecst
VAR
    cBox      : CTU;
    DoneEdge  : R_TRIG;
    PartSns   : BOOL;
    AutoReset : BOOL;
    DiverterPulse : TP;
END_VAR

cBox(CU := PartSns, RESET := AutoReset, PV := 12);

DoneEdge(CLK := cBox.Q);
DiverterPulse(IN := DoneEdge.Q, PT := T#500MS);

AutoReset := DiverterPulse.Q;     // reset while the pulse is active
```

**Output:** When the 12th part is counted, a 500 ms diverter pulse fires, and the counter resets during that pulse. The reset is driven from a signal that is TRUE only after completion, which avoids a reset-before-done race. If a part arrives while the counter is being reset, it can be lost, so the timing of the reset relative to the sensor should be validated.

#### Up/Down Counter for Inventory

```iecst
VAR
    cStock : CTUD;
    ItemIn, ItemOut, ClearStock : BOOL;
END_VAR

cStock(CU := ItemIn, CD := ItemOut, RESET := ClearStock, LOAD := FALSE, PV := 100);
Full  := cStock.QU;
Empty := cStock.QD;
Level := cStock.CV;
```

#### Software Counter with Plain Variables

```iecst
VAR
    PartEdge : R_TRIG;
    Total    : UDINT;
END_VAR

PartEdge(CLK := PartSns);
IF PartEdge.Q THEN
    Total := Total + 1;
END_IF;
IF ResetCmd THEN
    Total := 0;
END_IF;
```

A hand-built counter is useful when a larger range (`UDINT` or `ULINT`) or custom behavior is needed. The counter ranges of standard blocks depend on the data type (`INT` by default, with `DINT`, `UINT`, `UDINT`, and similar variants in the standard).

#### Counter Limits and Overflow

| Concern | Description |
| --- | --- |
| Overflow | Incrementing past the type maximum wraps or saturates depending on platform and block |
| Preset exceeding range | A preset larger than the type's maximum is never reached |
| Negative counts | Count-down below zero is possible with signed types |
| Rate limit | Software counters can only count edges that last longer than the scan and input filter time |

**Example 6: Maximum countable frequency.** If the effective scan time is $T_{scan} = 10\ ms$ and a rising edge must be seen in at least one scan, then a conservative upper bound on the counting rate is:

$$f_{max} \approx \frac{1}{2 \, T_{scan}} = \frac{1}{2 \times 0.010} = 50\ \text{Hz}$$

The factor of two reflects that the signal must be both low and high across scans for an edge to be seen (a sampling-theory argument). Input filter settings and scan jitter lower this further. High-speed sensors, encoders, and flow pulses therefore use dedicated high-speed counter (HSC) inputs, whose maximum frequencies are given in the hardware manual and vary by model.

#### High-Speed Counters

| Feature | Description |
| --- | --- |
| Hardware counting | Input module or CPU counts pulses independently of the scan |
| Quadrature decoding | Two phase-shifted channels give direction and position |
| Compare/capture | Outputs or interrupts trigger at preset counts, or the count is latched on an event |
| Marker/zero reset | A reference pulse zeroes the count |

Configuration, register mapping, and instruction names are vendor specific, so refer to the manual for the target hardware.

### Counters Built from Flip-Flops (Concept)

A 3-bit synchronous up counter increments on each clock edge. T flip-flop inputs for each stage are:

$$T_0 = 1, \qquad T_1 = Q_0, \qquad T_2 = Q_0 \cdot Q_1$$

| Clock pulse | $Q_2$ | $Q_1$ | $Q_0$ | Decimal |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 |
| 2 | 0 | 1 | 0 | 2 |
| 3 | 0 | 1 | 1 | 3 |
| 4 | 1 | 0 | 0 | 4 |
| 5 | 1 | 0 | 1 | 5 |
| 6 | 1 | 1 | 0 | 6 |
| 7 | 1 | 1 | 1 | 7 |
| 8 | 0 | 0 | 0 | 0 |

Each stage toggles when all lower-order bits are 1, which mirrors the carry in binary addition. The frequency at output $Q_k$ is $f_{in} / 2^{k+1}$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>3-Bit Synchronous Counter with T Flip-Flops (svg_diagram)</title>
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#111111">3-Bit Synchronous Up Counter (svg_diagram)</text>
<line x1="30" y1="260" x2="590" y2="260" stroke="#333333" stroke-width="2" />
<text x="30" y="282" font-family="monospace" font-size="12" fill="#111111">CLK (common to all stages)</text>
<rect x="60" y="80" width="110" height="80" fill="#cfe2ff" stroke="#333333" stroke-width="2" />
<text x="115" y="108" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">FF0 (T)</text>
<text x="115" y="128" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">T0 = 1</text>
<text x="115" y="148" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">Q0</text>
<rect x="270" y="80" width="110" height="80" fill="#d4edda" stroke="#333333" stroke-width="2" />
<text x="325" y="108" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">FF1 (T)</text>
<text x="325" y="128" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">T1 = Q0</text>
<text x="325" y="148" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">Q1</text>
<rect x="480" y="80" width="110" height="80" fill="#ffe5b4" stroke="#333333" stroke-width="2" />
<text x="535" y="108" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">FF2 (T)</text>
<text x="535" y="128" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">T2 = Q0.Q1</text>
<text x="535" y="148" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">Q2</text>
<line x1="170" y1="120" x2="270" y2="120" stroke="#333333" stroke-width="2" />
<line x1="380" y1="120" x2="480" y2="120" stroke="#333333" stroke-width="2" />
<line x1="215" y1="120" x2="215" y2="200" stroke="#333333" stroke-width="2" />
<line x1="215" y1="200" x2="425" y2="200" stroke="#333333" stroke-width="2" />
<line x1="425" y1="200" x2="425" y2="140" stroke="#333333" stroke-width="2" />
<line x1="425" y1="140" x2="480" y2="140" stroke="#333333" stroke-width="2" />
<text x="320" y="218" text-anchor="middle" font-family="monospace" font-size="11" fill="#111111">AND of Q0 and Q1 feeds T2</text>
<line x1="115" y1="260" x2="115" y2="160" stroke="#333333" stroke-width="2" />
<line x1="325" y1="260" x2="325" y2="160" stroke="#333333" stroke-width="2" />
<line x1="535" y1="260" x2="535" y2="160" stroke="#333333" stroke-width="2" />
<text x="320" y="62" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">Each stage toggles when all lower bits are 1</text>
</svg>

### Relationship Between These Elements

```mermaid
flowchart TD
    A["Latch: level-sensitive, 1 bit"] --> B["Flip-flop: edge-sensitive, 1 bit"]
    B --> C["Register: several flip-flops, multi-bit value"]
    C --> D["Shift register: bits move per clock"]
    C --> E["Counter: value steps by a rule per event"]
    E --> F["PLC counter blocks: CTU, CTD, CTUD"]
    D --> G["PLC shift and rotate instructions"]
    B --> H["PLC edge detection: R_TRIG, F_TRIG"]
    A --> I["PLC latches: SR, RS, set/reset coils"]
```

### Initial State, Power-Up, and Retention

| Topic | Guidance |
| --- | --- |
| Initial value | Declare an initial value for every latch, register, and counter so the first scan starts from a defined state |
| First-scan routine | Force known values after download or cold start (flag names and availability vary by platform) |
| Retentive data | Mark only data that must survive power loss (production totals, recipes, sequence step) as retentive |
| Run latches | A retained run latch can restart equipment unexpectedly after power returns, so run states are normally cleared at startup |
| Counters | Decide whether counts survive a stop-to-run transition, and test both warm and cold restarts |
| Edge detectors | The first scan can produce a false edge if the stored previous value starts at FALSE while the input is TRUE |

**Example 7: Preventing a false edge on the first scan.**

```iecst
VAR
    FirstScan : BOOL := TRUE;
    PB        : BOOL;
    PBPrev    : BOOL;
    PBEdge    : BOOL;
END_VAR

IF FirstScan THEN
    PBPrev := PB;          // align history with the present input
    FirstScan := FALSE;
END_IF;

PBEdge := PB AND NOT PBPrev;
PBPrev := PB;
```

**Output:** If `PB` is already TRUE at start-up, no spurious edge is generated. Many platforms provide a system first-scan bit, and function block edge detectors may behave differently at start-up, so test cold starts on the target.

Restart behavior of equipment is a risk-assessment matter, and safety-related restart interlocks should use certified safety components and the applicable machine safety standards.

### Choosing the Right Element

| Need | Use |
| --- | --- |
| Hold a request until cleared, stop must win | `RS` block (reset dominant) |
| Hold a request, start must win | `SR` block (set dominant) |
| Act once per button press | `R_TRIG` plus action, or T-style toggle |
| Freeze a value at an event | Edge-triggered register load |
| Track items along a line | Shift register |
| Count parts up to a quantity | `CTU` |
| Count items in and out | `CTUD` |
| Count fast pulses or encoders | High-speed counter hardware |
| Pack flags for communication | Bit-packed status word |
| Ordered multi-step logic | State machine or Sequential Function Chart |

### Testing Memory and Counting Logic

| Element | Test approach |
| --- | --- |
| Latch | Initial state, set, reset, simultaneous set and reset, hold with both inactive, power cycle |
| Flip-flop / edge logic | One edge per transition, no action while held, first-scan behavior, input shorter than scan time |
| Register | Load, hold, boundary values, masking of unused bits |
| Shift register | Entry, each shift, exit position, overflow of bits beyond the used range, reset |
| Counter | Count to preset and beyond, reset during counting, simultaneous count and reset, overflow, bounce on the input |
| Retention | Warm restart, cold restart, download, stop-to-run |

Forcing I/O on a live machine can create hazards, so follow site procedures and use simulation when possible.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Output stays on after the cause is gone | Latch with no reset path, or `IF` without `ELSE` creating unintended memory | Add the reset path or assign in every branch |
| Toggle or count changes on every scan | Level used where an edge was needed | Add `R_TRIG` or `F_TRIG` |
| Edge detector misses events | Pulse shorter than scan time, or one detector instance shared by several signals | Use one instance per signal, filter or use interrupt/high-speed inputs |
| Latch behaves differently after reordering rungs | Set/reset dominance depends on order | Use `RS` or `SR` blocks, or document the order |
| Counter counts extra or too few | Sensor bounce, double-counting, or missed pulses | Debounce, check input filter, or use a high-speed counter |
| Counter never reaches preset | Preset larger than data type range, or reset held active | Check type limits and reset logic |
| Count resets unexpectedly | Reset driven by a condition that is also true during counting | Trace the reset source |
| Count lost after power cycle | Counter not retentive | Configure retention and test restarts |
| Machine restarts after power loss | Retained run latch | Clear run states in the startup routine |
| Shift register shows ghost parts | Bits beyond the used range, or no clear on line stop | Mask unused bits and clear on reset |
| Wrong bit read by external system | Bit or word order mismatch | Document and verify bit numbering and byte order |
| Spurious action on start-up | False edge on first scan | Initialize edge history |
| Counter value wraps to 0 or a negative number | Overflow of the data type | Use a larger type or add a saturation limit |

### Best Practices

- State dominance explicitly: use `RS` for stop and fault functions, and `SR` only when set priority is required.
- Use edge detection for events (presses, counts) and level logic for conditions, with one edge instance per signal.
- Write each latch, register, or counter output from one place in the program.
- Use standard counter and edge blocks rather than improvised feedback where they fit.
- Choose data types with sufficient range, and guard against overflow.
- Declare initial values, decide retention deliberately, and clear run states at startup.
- Use hardware high-speed counters for signals faster than the scan can reliably see.
- Document bit assignments of packed words and the byte order of registers exposed to other systems.
- Keep safety functions in certified safety hardware or safety-rated function blocks.
- Test sequences, start-up, and restart behavior, and not just the input/output combinations.

**Key Points**

- A latch is level-sensitive and a flip-flop is edge-sensitive, and both store one bit.
- `SR` is set dominant and `RS` is reset dominant, and reset dominance is generally preferred for stop and fault functions.
- In a PLC the clock edge is simulated by comparing the present input with the previous scan's value, using `R_TRIG` and `F_TRIG` with one instance per signal.
- A register is a group of bits (`BYTE`, `WORD`, `DWORD`) that holds a value, and an $n$-bit register has $2^n$ possible values.
- Shift and rotate instructions move bits, and shifting left by one multiplies by 2 and shifting right by one divides by 2 when no significant bits are lost.
- A counter is a register that steps by a rule, and a modulo-$N$ counter needs $\lceil \log_2 N \rceil$ bits and divides the input frequency by $N$.
- `CTU`, `CTD`, and `CTUD` count rising edges, and their parameters, types, and reset behavior vary by platform.
- Software counting is limited by scan time, so fast pulses need high-speed counter hardware.
- Initial values, retention, and first-scan behavior must be defined, because memory elements make the program's behavior depend on history.

**Conclusion**

Latches, flip-flops, registers, and counters provide the memory that lets a PLC program remember events, hold values, sequence operations, and count. Choosing the correct element depends on whether behavior should be level- or edge-driven, which input dominates, how many bits must be stored, and what must survive a restart. Testing these elements means testing sequences and start-up conditions, not just input combinations.

**Related Topics**

- Combinational and Sequential Logic
- Edge Detection with R_TRIG and F_TRIG
- Timers (TON, TOF, TP)
- Bit Shift and Rotate Instructions
- High-Speed Counters and Encoder Interfacing
- State Machines and Sequential Function Charts
- Retentive Memory and Power-Cycle Behavior
- Data Types, Ranges, and Overflow
- Safety Logic and Safety-Rated Controllers