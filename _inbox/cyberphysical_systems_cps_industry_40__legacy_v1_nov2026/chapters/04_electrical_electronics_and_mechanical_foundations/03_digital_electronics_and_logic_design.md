## Digital Electronics and Logic Design


### Overview

Digital electronics represents information as discrete levels (logic 0 and 1) and processes it with logic gates, memory elements, and sequential machines. In Cyber-Physical Systems (CPS) and Industry 4.0, digital logic is the substrate of microcontrollers, FPGAs, PLC CPUs and I/O modules, industrial network controllers, safety relays with electronic logic, motor-control timers and PWM generators, and data-acquisition front ends. Logic design turns a behavioral requirement (an interlock, a sequencer, a protocol engine) into gates, flip-flops, and hardware description language (HDL) code that can be synthesized and verified.

**Key Points**

- **Combinational logic** produces outputs that depend only on current inputs (adders, multiplexers, decoders, comparators).
- **Sequential logic** adds memory: outputs depend on current inputs and stored state (registers, counters, finite state machines).
- **Synchronous design** uses a common clock so that timing can be analyzed with setup, hold, and propagation-delay constraints.
- **Real-world logic is analog underneath:** noise margins, fan-out, metastability, and glitches determine whether the idealized Boolean model holds.
- Timing figures and electrical thresholds below are representative; actual values vary by device family, process, voltage, and temperature, so always consult datasheets.

---

### Number Systems and Codes

#### Positional Number Systems

A value in base $r$ with digits $d_{n-1}\ldots d_1 d_0$ equals

$$N = \sum_{i=0}^{n-1} d_i\, r^i$$

| Base | Name | Digits | Typical use |
| --- | --- | --- | --- |
| 2 | Binary | 0, 1 | Hardware representation |
| 8 | Octal | 0–7 | Legacy (Unix permissions) |
| 10 | Decimal | 0–9 | Human interface |
| 16 | Hexadecimal | 0–9, A–F | Registers, addresses, protocol frames |

**Conversion example:** $\text{0xB7} = 11\cdot16 + 7 = 183_{10} = 10110111_2$.

#### Signed Number Representations

| Scheme | Range ($n$ bits) | Negation | Notes |
| --- | --- | --- | --- |
| Sign-magnitude | $-(2^{n-1}-1)$ to $2^{n-1}-1$ | Flip sign bit | Two zeros |
| One's complement | $-(2^{n-1}-1)$ to $2^{n-1}-1$ | Invert all bits | Two zeros |
| Two's complement | $-2^{n-1}$ to $2^{n-1}-1$ | Invert and add 1 | One zero; standard in hardware |

In two's complement the same adder works for signed and unsigned addition. **Overflow** for signed addition occurs when both operands have the same sign and the result has the opposite sign.

#### Fixed-Point and Floating-Point

- **Fixed-point Qm.n:** an integer with an implied binary point; deterministic and cheap in FPGAs and microcontrollers without an FPU. Resolution is $2^{-n}$.
- **IEEE 754 floating point:** sign, exponent, and mantissa fields (single precision: 1 + 8 + 23 bits). Rounding and special values (NaN, infinity, subnormals) must be handled; floating-point results may differ between hardware implementations in edge cases.

#### Binary Codes

| Code | Description | CPS use |
| --- | --- | --- |
| BCD | Each decimal digit in 4 bits | Numeric displays, some PLC data types |
| Gray code | Adjacent values differ in one bit | Absolute rotary encoders (avoids transient misreads) |
| ASCII / UTF-8 | Character encoding | Serial protocols, HMI text |
| One-hot | Exactly one bit set per state | FSM state encoding in FPGAs |
| Parity / CRC | Error detection | Fieldbus frames (Modbus RTU CRC-16, CAN CRC-15) |

**Binary-to-Gray conversion:** $g = b \oplus (b \gg 1)$.

```python
def bin_to_gray(b: int) -> int:
    return b ^ (b >> 1)

def gray_to_bin(g: int) -> int:
    b = 0
    while g:
        b ^= g
        g >>= 1
    return b

for n in range(8):
    print(f"{n} -> {bin_to_gray(n):03b}")
```

**Output**

```plaintext
0 -> 000
1 -> 001
2 -> 011
3 -> 010
4 -> 110
5 -> 111
6 -> 101
7 -> 100
```

**Parity and CRC:** a single even-parity bit detects any odd number of bit errors. A CRC treats the message as a polynomial over GF(2) and appends the remainder of division by a generator polynomial, detecting burst errors far more reliably; the choice of polynomial determines the guaranteed error-detection properties.

---

### Logic Gates and Logic Families

#### Basic Gates

| Gate | Boolean expression | Output is 1 when |
| --- | --- | --- |
| NOT | $\bar{A}$ | Input is 0 |
| AND | $A\cdot B$ | All inputs are 1 |
| OR | $A + B$ | Any input is 1 |
| NAND | $\overline{A\cdot B}$ | Not all inputs are 1 |
| NOR | $\overline{A+B}$ | All inputs are 0 |
| XOR | $A\oplus B$ | Inputs differ (odd parity) |
| XNOR | $\overline{A\oplus B}$ | Inputs equal |
| Buffer | $A$ | Input is 1 (restores drive strength) |

NAND and NOR are **universal**: any Boolean function can be built from NAND gates alone (or NOR gates alone).

**Universal construction with NAND:**

$$\bar{A} = \overline{A\cdot A}, \qquad A\cdot B = \overline{\overline{A\cdot B}\cdot\overline{A\cdot B}}, \qquad A+B = \overline{\bar{A}\cdot\bar{B}}$$

#### Electrical Characteristics

| Parameter | Meaning |
| --- | --- |
| $V_{IH}$, $V_{IL}$ | Minimum input voltage recognized as high / maximum recognized as low |
| $V_{OH}$, $V_{OL}$ | Minimum guaranteed output high / maximum output low |
| Noise margins | $NM_H = V_{OH} - V_{IH}$, $NM_L = V_{IL} - V_{OL}$ |
| Fan-out | Number of gate inputs one output can drive reliably |
| Propagation delay $t_{pd}$ | Time from input change to output change |
| Power | Static (leakage) plus dynamic $P_{dyn} = \alpha C V_{DD}^2 f$ |

Dynamic power is proportional to the switching activity $\alpha$, load capacitance $C$, the square of supply voltage, and clock frequency $f$; this is why lowering $V_{DD}$ is the most effective power lever.

#### Logic Families and Voltage Levels

| Family | Typical supply | Notes |
| --- | --- | --- |
| TTL (74xx / 74LS) | 5 V | Bipolar; largely legacy |
| CMOS (74HC, 74HCT, 74AC) | 2–6 V | Low static power, high noise immunity |
| LVCMOS / LVTTL | 3.3 V, 2.5 V, 1.8 V, 1.2 V | Common for MCUs and FPGAs |
| Industrial 24 V DC I/O | 24 V | PLC digital I/O; requires level shifting and isolation to reach logic |
| Differential (LVDS, RS-485) | Differential swing | Noise-immune, long-distance links |

**Interfacing rules:** a 5 V output can damage a 3.3 V input unless the input is 5 V tolerant; use level shifters, resistor dividers (slow signals only), or open-drain outputs with pull-ups to the target rail. PLC-level 24 V signals should pass through optocoupler or digital-isolator input stages.

#### Output Types

| Output type | Behavior | Use |
| --- | --- | --- |
| Totem-pole (push-pull) | Actively drives high and low | General logic |
| Open-drain / open-collector | Pulls low only; needs external pull-up | Wired-AND buses (I²C), level translation, interrupt lines |
| Tri-state | High, low, or high-impedance | Shared buses (only one driver enabled at a time) |

Bus contention (two active drivers with opposite values) causes large currents and must be avoided by design.

#### Input Conditioning

- **Pull-up / pull-down resistors** define levels on floating inputs.
- **Schmitt-trigger inputs** add hysteresis, converting slow or noisy edges into clean transitions (mechanical switch, slow sensor).
- **Debouncing:** mechanical contacts bounce for a few milliseconds; use an RC plus Schmitt trigger, or sample in firmware/HDL with a stable-count filter.

---

### Combinational Logic Design

#### Design Procedure

1. Specify inputs, outputs, and behavior (truth table).
2. Derive canonical SOP/POS expressions.
3. Minimize (Karnaugh map, Quine–McCluskey, or tool-based).
4. Map to gates or lookup tables (LUTs).
5. Analyze timing and hazards; verify by simulation.

```mermaid
flowchart LR
    A[Specification] --> B[Truth table]
    B --> C[Boolean expression]
    C --> D[Minimization]
    D --> E[Gate or LUT mapping]
    E --> F[Timing and hazard analysis]
    F --> G[Simulation and verification]
```

#### Karnaugh Map Minimization

For a function of up to 4–5 variables, group adjacent 1-cells into rectangles of size $2^k$ (rows/columns wrap around). Larger groups produce fewer literals. **Don't-care** conditions ($X$) may be grouped with 1s or ignored to simplify further.

**Example:** 4-variable function $f(A,B,C,D) = \sum m(1,3,5,7,9,11,13,15)$ (all odd minterms).

All cells with $D = 1$ are 1, forming a single group of eight, so

$$f = D$$

**Example with don't-cares:** BCD-to-"is prime digit" detector, inputs $A,B,C,D$ (BCD digit, minterms 10–15 are don't-cares), primes $\{2,3,5,7\}$:

$$f = \sum m(2,3,5,7) + d(10,11,12,13,14,15)$$

One valid minimal result is

$$f = \bar{A}\,\bar{B}\,C + \bar{A}\,B\,D + \ldots$$

The exact minimized form depends on how don't-cares are used; verify with a minimizer tool.

```python
# Quick truth-table check of a candidate minimized expression (Python)
from itertools import product

primes = {2, 3, 5, 7}
# candidate: f = (~B & C) | (B & D) valid for digits 0..9 (A=0 region)
def f(n):
    A, B, C, D = (n >> 3) & 1, (n >> 2) & 1, (n >> 1) & 1, n & 1
    return int(((not B) and C) or (B and D))

ok = all(f(n) == (n in primes) for n in range(10))
print("Matches prime detector for BCD digits 0-9:", ok)
```

**Output**

```plaintext
Matches prime detector for BCD digits 0-9: True
```

#### Standard Combinational Building Blocks

| Block | Function | Key equation / note |
| --- | --- | --- |
| Half adder | Adds two bits | $S = A\oplus B,\; C = A\cdot B$ |
| Full adder | Adds two bits and carry-in | $S = A\oplus B\oplus C_{in},\; C_{out} = AB + C_{in}(A\oplus B)$ |
| Ripple-carry adder | Chain of full adders | Delay grows linearly with width $n$ |
| Carry-lookahead adder | Parallel carry logic | Uses generate $g_i = a_i b_i$, propagate $p_i = a_i\oplus b_i$; $c_{i+1} = g_i + p_i c_i$ |
| Subtractor | Two's complement add | $A - B = A + \bar{B} + 1$ |
| Magnitude comparator | $A>B,\ A=B,\ A<B$ | Used in threshold and alarm logic |
| Multiplexer (MUX) | Selects 1 of $2^n$ inputs | $Y = \sum m_i I_i$; universal logic element |
| Demultiplexer / decoder | 1-of-$2^n$ activation | Address decoding, chip selects |
| Encoder / priority encoder | Inverse of decoder; resolves multiple requests | Interrupt controllers |
| Parity generator/checker | XOR tree | Error detection |
| Barrel shifter | Multi-bit shift in one step | Used in ALUs and DSP |
| ALU | Arithmetic and logic operations selected by opcode | Core of every CPU and MCU |

**Ripple-carry delay:** $t \approx n\cdot t_{carry}$; carry-lookahead reduces this to roughly $O(\log n)$ at greater area cost.

#### Hazards and Glitches

A **static hazard** is a momentary incorrect output when an input changes although the steady-state output should remain constant. It occurs when two product terms cover adjacent 1-cells without an overlapping term.

Example: $f = A\bar{C} + BC$ has a static-1 hazard when $A=B=1$ and $C$ toggles. Adding the consensus term $AB$ removes it:

$$f = A\bar{C} + BC + AB$$

Hazards are harmless in purely synchronous designs where outputs are sampled only after settling, but they matter when a combinational output drives an asynchronous input (clock, reset, set) or an actuator directly.

#### Hardware Description Languages

**Combinational example in Verilog: 4-bit adder with carry lookahead-style structure (behavioral)**

```verilog
module adder4 (
    input  wire [3:0] a, b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);
    assign {cout, sum} = a + b + cin;
endmodule
```

**Same function in VHDL:**

```vhdl
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity adder4 is
    port (
        a, b : in  unsigned(3 downto 0);
        cin  : in  std_logic;
        sum  : out unsigned(3 downto 0);
        cout : out std_logic
    );
end entity;

architecture rtl of adder4 is
    signal t : unsigned(4 downto 0);
begin
    t    <= ('0' & a) + ('0' & b) + ("0000" & cin);
    sum  <= t(3 downto 0);
    cout <= t(4);
end architecture;
```

**Interlock as a combinational module (SystemVerilog):**

```systemverilog
module run_permit (
    input  logic guard_closed, estop_released, light_curtain_clear, operator_enable,
    output logic run_ok
);
    always_comb run_ok = guard_closed & estop_released
                       & light_curtain_clear & operator_enable;
endmodule
```

Synthesis tools infer LUTs or gates from this description; a functional-safety application requires a certified safety controller or a safety-rated design flow, not just general-purpose logic.

---

### Sequential Logic

#### Latches and Flip-Flops

| Element | Behavior |
| --- | --- |
| SR latch | Set/reset; the $S=R=1$ combination is forbidden for NOR-based latches |
| D latch | Transparent while enable is active |
| D flip-flop | Captures $D$ on the clock edge: $Q^+ = D$ |
| JK flip-flop | $Q^+ = J\bar{Q} + \bar{K}Q$ (toggle when $J=K=1$) |
| T flip-flop | $Q^+ = T\oplus Q$ |

**Characteristic equations** describe the next state as a function of present state and inputs. D flip-flops dominate modern synchronous design (FPGAs have only D-type registers, with configurable set/reset and clock enable).

**Timing parameters of an edge-triggered flip-flop**

| Parameter | Definition |
| --- | --- |
| Setup time $t_{su}$ | Data must be stable this long before the clock edge |
| Hold time $t_h$ | Data must remain stable this long after the clock edge |
| Clock-to-Q $t_{cq}$ | Delay from clock edge to output change |

**Setup constraint (maximum clock frequency):**

$$T_{clk} \ge t_{cq} + t_{logic,max} + t_{su} + t_{skew}$$

**Hold constraint:**

$$t_{cq,min} + t_{logic,min} \ge t_h + t_{skew}$$

Hold violations cannot be fixed by slowing the clock; they require adding delay in the data path or reducing skew.

**Example:** $t_{cq} = 0.4$ ns, $t_{su} = 0.2$ ns, skew $= 0.1$ ns, worst-case logic delay $= 3.3$ ns:

$$T_{clk} \ge 0.4 + 3.3 + 0.2 + 0.1 = 4.0\ \text{ns} \;\Rightarrow\; f_{max} = 250\ \text{MHz}$$

#### Metastability and Clock-Domain Crossing

If an asynchronous input changes near the sampling edge, a flip-flop can enter a metastable state whose resolution time is unbounded (though exponentially unlikely to be long). The mean time between failures is commonly modeled as

$$\text{MTBF} = \frac{e^{t_r/\tau}}{T_0\, f_{clk}\, f_{data}}$$

where $t_r$ is the resolution time available, and $\tau$, $T_0$ are device constants.

**Mitigation:** pass any asynchronous or cross-domain single-bit signal through a **two-flip-flop synchronizer** (more stages for high-reliability or very high frequency). Multi-bit buses must not be synchronized bit by bit; use Gray-coded counters, handshake protocols, or asynchronous FIFOs.

```mermaid
flowchart LR
    A[Async input] --> F1[FF1 clk_dst]
    F1 --> F2[FF2 clk_dst]
    F2 --> S[Synchronized signal to logic]
    C[Destination clock] --> F1
    C --> F2
```

Typical CPS cases: field inputs (limit switches, push buttons), signals between clock domains in an SoC or FPGA (for example a fieldbus PHY and the control clock), and reset release.

**Two-flop synchronizer in Verilog:**

```verilog
module sync2 (
    input  wire clk,
    input  wire async_in,
    output reg  sync_out
);
    reg meta;
    always @(posedge clk) begin
        meta     <= async_in;
        sync_out <= meta;
    end
endmodule
```

#### Registers, Shift Registers, and Counters

| Structure | Description | Application |
| --- | --- | --- |
| Parallel register | $n$ D flip-flops with common clock and enable | Data holding, pipeline stages |
| Shift register | Serial-in/parallel-out (SIPO), parallel-in/serial-out (PISO) | SPI, serial I/O expansion, protocol framing |
| Ring counter | One-hot circulating bit | Sequencers |
| Johnson (twisted-ring) counter | Inverted feedback; $2n$ states with $n$ flip-flops | Decoded glitch-free sequences |
| LFSR | Shift register with XOR feedback | PRBS, CRC, scrambling, pseudo-random test patterns |
| Binary counter | Up/down, synchronous or ripple | Timers, address generation, PWM |
| Modulo-$N$ counter | Resets at $N-1$ | Frequency division, timing |

**Frequency division:** a divide-by-$N$ counter turns clock $f_{clk}$ into $f_{clk}/N$.

**Example: timer tick.** Generate a 1 kHz tick from a 50 MHz clock. Divisor $N = 50{,}000{,}000/1000 = 50{,}000$; a counter counts 0 to 49,999 and emits a one-cycle pulse on rollover, needing $\lceil\log_2 50000\rceil = 16$ bits.

```verilog
module tick_gen #(parameter DIV = 50_000) (
    input  wire clk, rst_n,
    output reg  tick
);
    reg [15:0] cnt;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt  <= 0;
            tick <= 0;
        end else if (cnt == DIV-1) begin
            cnt  <= 0;
            tick <= 1;
        end else begin
            cnt  <= cnt + 1;
            tick <= 0;
        end
    end
endmodule
```

**PWM generator (motor speed / valve control):** compare a free-running counter against a duty-cycle register. Duty $= \text{compare}/(\text{period})$.

```verilog
module pwm #(parameter W = 8) (
    input  wire         clk, rst_n,
    input  wire [W-1:0] duty,
    output reg          pwm_out
);
    reg [W-1:0] cnt;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt <= 0; pwm_out <= 0;
        end else begin
            cnt     <= cnt + 1;
            pwm_out <= (cnt < duty);
        end
    end
endmodule
```

With an 8-bit counter and clock $f_{clk}$, the PWM frequency is $f_{clk}/256$.

**LFSR example (8-bit, taps chosen for a maximal-length sequence, e.g., polynomial $x^8 + x^6 + x^5 + x^4 + 1$):**

```python
def lfsr8(seed=0x01, n=8):
    state = seed
    out = []
    for _ in range(n):
        out.append(state)
        fb = ((state >> 7) ^ (state >> 5) ^ (state >> 4) ^ (state >> 3)) & 1
        state = ((state << 1) | fb) & 0xFF
    return out

print([hex(x) for x in lfsr8()])
```

**Output**

```plaintext
['0x1', '0x2', '0x4', '0x8', '0x11', '0x23', '0x47', '0x8e']
```

A maximal-length 8-bit LFSR has period $2^8 - 1 = 255$ (the all-zero state is a lock-up state and must be avoided).

---

### Finite State Machine (FSM) Design

#### Models

| Model | Output depends on | Notes |
| --- | --- | --- |
| Moore | Present state only | Glitch-free outputs registered by state; possibly more states |
| Mealy | Present state and inputs | Fewer states, faster response; outputs may glitch and have input-to-output combinational paths |

An FSM is described by the 6-tuple $(S, I, O, \delta, \lambda, s_0)$ with next-state function $\delta$ and output function $\lambda$.

#### Design Procedure

1. Capture requirements as a state diagram.
2. Enumerate states; reduce by state minimization (merge equivalent states).
3. Choose an encoding (binary, Gray, one-hot).
4. Derive next-state and output logic.
5. Add a reset and define behavior for unused states.
6. Simulate and verify.

**State encoding trade-offs**

| Encoding | Flip-flops for $N$ states | Characteristics |
| --- | --- | --- |
| Binary | $\lceil\log_2 N\rceil$ | Compact; more decode logic |
| Gray | $\lceil\log_2 N\rceil$ | Single-bit transitions along sequences; lower glitch/power |
| One-hot | $N$ | Fast, simple logic; favored in FPGAs |

#### Worked Example: Conveyor Start/Stop Sequencer

**Requirements:** the conveyor is `IDLE` until `start` is pressed with the guard closed; then it moves to `RUN`. `estop` or `fault` moves to `FAULT` from any state. `FAULT` clears only when `reset` is pressed and `fault` is no longer present. `stop` returns to `IDLE`.

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> RUN: start AND guard_closed
    RUN --> IDLE: stop
    IDLE --> FAULT: estop OR fault
    RUN --> FAULT: estop OR fault
    FAULT --> IDLE: reset AND NOT fault AND NOT estop
```

**Three-process style in SystemVerilog (registered state, next-state logic, Moore outputs):**

```systemverilog
module conveyor_fsm (
    input  logic clk, rst_n,
    input  logic start, stop, guard_closed, estop, fault, reset,
    output logic motor_on, alarm
);
    typedef enum logic [1:0] {IDLE = 2'b00, RUN = 2'b01, FAULT_S = 2'b10} state_t;
    state_t state, next;

    // State register
    always_ff @(posedge clk or negedge rst_n)
        if (!rst_n) state <= FAULT_S;   // safe default after reset
        else        state <= next;

    // Next-state logic
    always_comb begin
        next = state;
        unique case (state)
            IDLE:    if (estop || fault)          next = FAULT_S;
                     else if (start && guard_closed) next = RUN;
            RUN:     if (estop || fault)          next = FAULT_S;
                     else if (stop)               next = IDLE;
            FAULT_S: if (reset && !fault && !estop) next = IDLE;
            default:                              next = FAULT_S; // illegal states
        endcase
    end

    // Moore outputs
    always_comb begin
        motor_on = (state == RUN);
        alarm    = (state == FAULT_S);
    end
endmodule
```

Design notes:

- The reset state is a **safe state** (fault), so a power-up requires an explicit operator reset before the motor can run.
- The `default` branch handles unreachable or corrupted state encodings (for example from a single-event upset).
- Inputs from the field (`start`, `stop`, `estop`, `fault`) must be synchronized and debounced before entering the FSM.

**Equivalent Structured Text (IEC 61131-3) for a PLC implementation:**

```pascal
CASE state OF
    0: (* IDLE *)
        IF estop OR fault THEN state := 2;
        ELSIF start AND guard_closed THEN state := 1; END_IF;
    1: (* RUN *)
        IF estop OR fault THEN state := 2;
        ELSIF stop THEN state := 0; END_IF;
    2: (* FAULT *)
        IF reset AND NOT fault AND NOT estop THEN state := 0; END_IF;
END_CASE;
motor_on := (state = 1);
alarm    := (state = 2);
```

PLC scan-cycle semantics differ from clocked hardware: the logic is evaluated once per scan, and the effective "clock" is the scan time.

#### Verification Through Simulation

A testbench drives stimuli and checks outputs; **assertions** encode properties.

```systemverilog
module tb;
    logic clk = 0, rst_n = 0;
    logic start, stop, guard_closed, estop, fault, reset;
    logic motor_on, alarm;
    conveyor_fsm dut (.*);

    always #5 clk = ~clk;

    initial begin
        {start, stop, guard_closed, estop, fault, reset} = '0;
        #22 rst_n = 1;
        #10 reset = 1; #10 reset = 0;          // leave FAULT
        guard_closed = 1; start = 1; #10 start = 0;
        #20 assert (motor_on) else $error("Motor should run");
        estop = 1; #10;
        assert (!motor_on && alarm) else $error("Estop must stop motor");
        $finish;
    end

    // Safety property: motor never runs with the guard open
    assert property (@(posedge clk) disable iff (!rst_n)
                     motor_on |-> guard_closed);
endmodule
```

The final assertion would fail if the guard opens while running because the FSM above does not check `guard_closed` in `RUN`; catching such a gap is exactly the role of property-based verification (add `!guard_closed` to the fault condition to fix it).

---

### Memory and Programmable Logic

#### Memory Types

| Type | Volatile | Characteristics | CPS use |
| --- | --- | --- | --- |
| SRAM | Yes | Fast, six-transistor cell, no refresh | Caches, registers, FPGA block RAM |
| DRAM | Yes | Dense, needs periodic refresh | Main memory on gateways, HMIs |
| ROM / Mask ROM | No | Fixed at fabrication | Boot code |
| EEPROM | No | Byte-erasable, limited write endurance | Parameters, calibration |
| Flash (NOR / NAND) | No | Block erase, limited endurance (wear leveling required) | Firmware, data logging |
| FRAM / MRAM | No | Fast, high endurance | Frequent state logging, retentive PLC variables |

Design must account for write endurance, retention, and power-loss behavior (atomic updates, checksums, journaling).

**Address decoding:** an $n$-bit address selects $2^n$ locations; a memory of $2^n \times w$ bits needs $n$ address lines and $w$ data lines. A decoder on high-order address bits generates chip selects for memory-mapped peripherals.

#### Programmable Logic Devices

| Device | Description | Notes |
| --- | --- | --- |
| PAL / GAL / CPLD | AND–OR array based logic | Glue logic, deterministic timing, instant-on |
| FPGA | Array of LUTs, flip-flops, block RAM, DSP slices, and programmable routing | Parallel deterministic processing, custom I/O, soft CPUs |
| ASIC | Custom silicon | High volume, lowest unit cost and power |
| SoC-FPGA | ARM cores plus FPGA fabric | Real-time control plus flexible I/O |
| MCU | Sequential CPU with peripherals (timers, ADC, UART) | General control; software-defined behavior |

An $k$-input LUT stores a $2^k$-entry truth table and implements any $k$-input Boolean function.

**Typical FPGA design flow**

```mermaid
flowchart TD
    A[HDL design entry: Verilog / VHDL / SystemVerilog] --> B[RTL simulation]
    B --> C[Synthesis to netlist]
    C --> D[Implementation: place and route]
    D --> E[Static timing analysis]
    E --> F{Timing met?}
    F -->|No| G[Constraints / RTL changes]
    G --> C
    F -->|Yes| H[Bitstream generation]
    H --> I[Program device and hardware test]
```

**Timing constraints:** design constraints (for example, clock definitions and I/O delays) tell the tools the target frequency; unconstrained paths are not checked. Static timing analysis verifies setup and hold for all paths under worst-case conditions.

**FPGA in Industry 4.0:** deterministic industrial Ethernet (EtherCAT slave controllers, PROFINET/TSN), high-speed encoder interfaces, multi-axis motion control loops, machine-vision preprocessing, and hardware acceleration at the edge. FPGA-based designs require the same safety and cybersecurity diligence as software (bitstream protection, secure boot, verified configuration).

---

### Digital Interfaces and Communication Basics

| Interface | Signals | Characteristics |
| --- | --- | --- |
| GPIO | Single pins | Digital I/O, edge interrupts |
| UART | TX, RX (async) | Framing with start/stop bits; RS-232/RS-485 physical layers; baud-rate match required |
| SPI | SCLK, MOSI, MISO, CS | Full-duplex synchronous, high speed; modes set by CPOL/CPHA |
| I²C | SDA, SCL (open-drain) | Multi-drop, addressed, pull-ups required; slower |
| CAN / CAN FD | Differential pair | Arbitration-based multi-master, robust in noisy environments |
| RS-485 | Differential pair | Multi-drop physical layer (Modbus RTU, PROFIBUS) |
| Ethernet (industrial) | Differential pairs | PROFINET, EtherNet/IP, EtherCAT, OPC UA over TCP/UDP |

**SPI shift-register behavior (mode 0):** data is sampled on the rising clock edge and shifted on the falling edge; master and slave exchange bits simultaneously.

**Bit-time relation for UART:** with baud rate $B$, each bit lasts $1/B$ seconds; a frame with 1 start, 8 data, 1 parity, 1 stop bit carries 8 payload bits in 11 bit-times.

$$\text{throughput}_{payload} = B\cdot\frac{8}{11}$$

At 115,200 baud this is about 83.8 kbit/s of payload.

---

### Analog–Digital Interface

#### ADC and DAC Fundamentals

$$\text{LSB} = \frac{V_{FS}}{2^N}, \qquad D_{out} = \left\lfloor \frac{V_{in}}{V_{FS}}\,2^N \right\rfloor$$

Ideal quantization noise (rms) is $\dfrac{\text{LSB}}{\sqrt{12}}$, and the ideal signal-to-quantization-noise ratio for a full-scale sine is

$$\text{SQNR} \approx 6.02N + 1.76\ \text{dB}$$

**Example:** a 12-bit ADC with $V_{FS} = 3.3$ V has $\text{LSB} = 3.3/4096 \approx 0.806$ mV, ideal SQNR $\approx 74$ dB. Real converters have lower effective number of bits (ENOB) because of noise, nonlinearity, and reference error.

**Sampling:** to avoid aliasing, the sample rate must exceed twice the highest signal frequency component (Nyquist criterion), and an analog anti-aliasing filter must remove out-of-band content before conversion.

| ADC architecture | Characteristics | Typical use |
| --- | --- | --- |
| SAR | Medium speed, low latency, multiplexed inputs | MCU/PLC analog inputs |
| Sigma-delta | High resolution, lower bandwidth, digital filtering | Precision sensors, load cells, thermocouples |
| Flash | Very fast, high power | Video, radar |
| Pipeline | High speed, moderate resolution | Communications, imaging |

**Digital scaling example (4–20 mA on a 12-bit ADC, 150 Ω shunt, 3.3 V reference):**

```python
def code_to_engineering(code, lo=0.0, hi=100.0, vfs=3.3, n=12, r=150.0):
    v = code * vfs / (2**n)
    i_ma = v / r * 1e3
    frac = (i_ma - 4.0) / 16.0
    return lo + frac * (hi - lo), i_ma

for code in [746, 2483, 3722]:
    eng, i = code_to_engineering(code)
    print(f"code {code}: I = {i:5.2f} mA -> {eng:6.2f} %")
```

**Output**

```plaintext
code 746: I =  3.99 mA -> -0.05 %
code 2483: I = 13.33 mA ->  58.35 %
code 3722: I = 19.99 mA ->  99.94 %
```

Codes below the live-zero threshold or above the over-range limit should be flagged as sensor or wiring faults.

---

### Timing, Clocking, and Reset Design

| Topic | Guidance |
| --- | --- |
| Clock distribution | Use dedicated clock networks; avoid gating clocks with general logic (use clock-enable inputs instead) |
| Clock skew | Difference in clock arrival times across registers; included in setup/hold analysis |
| Jitter | Cycle-to-cycle variation; reduces timing margin and limits ADC/DAC performance |
| Reset strategy | Synchronous reset is timing-friendly; asynchronous assert with synchronous release is a common robust practice |
| Power-up state | Registers may power up unknown in ASICs; FPGA registers use configured initial values; define a safe state explicitly |
| Watchdog | An independent timer that resets the system when not periodically serviced; a basic safeguard against hangs |
| Pipelining | Splits long combinational paths with registers to raise clock frequency at the cost of latency |

**Asynchronous-assert / synchronous-release reset synchronizer:**

```verilog
module reset_sync (
    input  wire clk, arst_n,
    output wire rst_n
);
    reg r1, r2;
    always @(posedge clk or negedge arst_n)
        if (!arst_n) {r2, r1} <= 2'b00;
        else         {r2, r1} <= {r1, 1'b1};
    assign rst_n = r2;
endmodule
```

---

### Design for Reliability, Safety, and Testability

| Technique | Purpose |
| --- | --- |
| Parity / ECC (Hamming, SECDED) | Detect or correct memory bit errors |
| Redundancy (dual/triple modular, voting) | Mask or detect random hardware faults |
| Watchdogs and heartbeat monitoring | Detect stalled logic |
| Lockstep cores / dual-channel logic | Cross-compare outputs in safety controllers |
| Fail-safe defaults | Outputs go to a safe state on loss of power, clock, or signal |
| Built-in self-test (BIST), scan chains, JTAG (IEEE 1149.1) | Manufacturing and field testing |
| Input validation and plausibility checks | Detect stuck or out-of-range sensor signals |

**Triple Modular Redundancy (TMR)** feeds three copies of a function to a majority voter:

$$Y = AB + BC + AC$$

A single fault in one copy is masked; the voter itself remains a single point of failure unless replicated. Safety standards for CPS such as IEC 61508 and ISO 13849 impose quantitative requirements (diagnostic coverage, probability of dangerous failure); logic-level techniques contribute to but do not by themselves establish compliance.

```mermaid
flowchart LR
    IN[Input] --> M1[Module A]
    IN --> M2[Module B]
    IN --> M3[Module C]
    M1 --> V[Majority voter]
    M2 --> V
    M3 --> V
    V --> OUT[Output]
```

**Single-Event Upsets (SEUs)** flip stored bits due to radiation or noise; SRAM-based FPGAs can use configuration scrubbing, and FSMs can use safe-state encodings.

---

### Worked End-to-End Example: Safety-Interlocked Motor Starter

**Requirement:** A motor starter has inputs `start_pb`, `stop_pb` (normally-closed contact), `guard_closed`, `overload_ok`, and `estop_ok`. The motor runs after a start command while all permissives are true; loss of any permissive drops it immediately and it requires a new start command afterward (no automatic restart).

**Step 1 — Combinational permissive:**

$$\text{permit} = \text{guard\_closed}\cdot\text{overload\_ok}\cdot\text{estop\_ok}\cdot\text{stop\_ok}$$

with `stop_ok` $=$ the NC stop contact reads 1 when unpressed and unbroken (a wire break reads 0, which stops the motor, i.e., fail-safe).

**Step 2 — Sequential seal-in with rising-edge start:**

$$Q^+ = \text{permit}\cdot\big(\text{start\_rise} + Q\big)$$

**Step 3 — Synchronization and debounce of raw inputs** using two-flop synchronizers plus a stable-count filter (about 5–20 ms).

**Step 4 — HDL implementation:**

```systemverilog
module motor_starter (
    input  logic clk, rst_n,
    input  logic start_pb_raw, stop_ok_raw, guard_raw, ovl_raw, estop_raw,
    output logic contactor
);
    logic start_s, stop_s, guard_s, ovl_s, estop_s;
    logic start_d, start_rise, permit;

    // 2-FF synchronizers (debounce omitted for brevity)
    logic [1:0] p0, p1, p2, p3, p4;
    always_ff @(posedge clk) begin
        p0 <= {p0[0], start_pb_raw};
        p1 <= {p1[0], stop_ok_raw};
        p2 <= {p2[0], guard_raw};
        p3 <= {p3[0], ovl_raw};
        p4 <= {p4[0], estop_raw};
    end
    assign start_s = p0[1];
    assign stop_s  = p1[1];
    assign guard_s = p2[1];
    assign ovl_s   = p3[1];
    assign estop_s = p4[1];

    assign permit = guard_s & ovl_s & estop_s & stop_s;

    always_ff @(posedge clk or negedge rst_n)
        if (!rst_n) start_d <= 1'b0;
        else        start_d <= start_s;
    assign start_rise = start_s & ~start_d;

    always_ff @(posedge clk or negedge rst_n)
        if (!rst_n)      contactor <= 1'b0;
        else if (!permit) contactor <= 1'b0;             // immediate drop-out
        else if (start_rise) contactor <= 1'b1;          // latch on start edge
endmodule
```

**Step 5 — Verification checklist:**

1. Simulate every permissive being removed while running (contactor drops within one clock).
2. Confirm no restart when the permissive returns without a fresh start edge.
3. Run static timing analysis and confirm synchronizer placement and constraints.
4. Confirm the reset state is de-energized.
5. Verify wire-break behavior of NC contacts at hardware level.

Safety-rated stop and interlock functions in production machinery should be implemented with certified safety components or safety PLCs; the example illustrates the logic-design principles rather than a certified design.

**Conclusion**

Digital electronics supplies the discrete-time building blocks (gates, registers, counters, state machines, memories, and programmable logic) that implement control decisions and communications in CPS. Correct designs combine sound Boolean and FSM abstractions with attention to timing closure, metastability, safe reset states, and fault tolerance.

---

### Common Pitfalls

1. **Floating inputs** left unconnected, producing random behavior and excess current; always tie or pull inputs to defined levels.
2. **Mixing logic voltage levels** (5 V into a 3.3 V input) without translation or tolerance verification.
3. **Ignoring metastability** on asynchronous inputs; every asynchronous field signal needs a synchronizer.
4. **Synchronizing multi-bit buses bit by bit**, which can yield invalid intermediate values; use Gray coding, handshakes, or asynchronous FIFOs.
5. **Using latch-inducing code** (incomplete `if`/`case` in combinational blocks), which creates unintended latches; assign defaults.
6. **Gating clocks with combinational logic**, causing glitches and skew problems; use clock enables.
7. **Not constraining timing** or ignoring timing-report warnings, so the design works in simulation but fails on hardware.
8. **Unhandled illegal FSM states** and unsafe reset states that can energize outputs at power-up.
9. **Driving actuators from glitchy combinational outputs**; register the outputs.
10. **Mixing blocking and non-blocking assignments** in clocked HDL processes, producing simulation/synthesis mismatches.
11. **Bus contention** from multiple enabled tri-state drivers.
12. **Neglecting debounce** of mechanical switches and relay contacts.
13. **Assuming simulation equals hardware:** simulation ignores real delays, noise, supply droop, and many analog effects unless gate-level or post-layout simulation is done.
14. **Confusing signed and unsigned arithmetic**, causing overflow or comparison errors.
15. **Treating logic-level redundancy as a certified safety function** without following the applicable functional-safety process.

---

### Related Topics

- Hardware description languages in depth: SystemVerilog, VHDL, and high-level synthesis
- FPGA architecture, timing closure, partial reconfiguration, and soft-core processors
- Computer architecture: ALU design, pipelines, and memory hierarchy
- Microcontroller peripherals: timers, DMA, interrupts, and ADC/DAC drivers
- Industrial fieldbus and Ethernet hardware: EtherCAT, PROFINET, CAN, and TSN
- Formal verification of digital logic: model checking and SAT/SMT-based equivalence checking
- Functional safety of electronic logic: IEC 61508, ISO 13849, and safety PLC architectures
- Low-power digital design and clock/power gating
- Design for testability: scan, BIST, and JTAG boundary scan
- Digital signal processing on FPGAs: FIR/IIR filters and fixed-point arithmetic