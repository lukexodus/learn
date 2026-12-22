## FPGAs and Hardware Description Languages


### Introduction

A **Field-Programmable Gate Array (FPGA)** is an integrated circuit whose logic functions and interconnect are configured after manufacturing by loading a **configuration bitstream**. A **Hardware Description Language (HDL)** is a textual language for describing the structure and behavior of digital circuits. The same source is used for simulation (to check behavior) and for synthesis (to generate the configuration that implements it).

In Cyber-Physical Systems (CPS) and Industry 4.0 equipment, FPGAs sit between the physical process and the software stack. They perform deterministic, cycle-accurate work that software cannot guarantee: multi-axis motor control, industrial Ethernet timestamping, high-speed sensor capture, machine-vision pre-processing, protocol bridging, and hardware-in-the-loop simulation.

> Device capabilities, tool behavior, primitive names, and pragma semantics vary by vendor, device family, and tool version. Verify details against the device datasheet, the user guide for the exact tool release, and the language standard.

**Key Points**

- An FPGA implements **spatial parallelism**. Every described circuit exists physically and operates concurrently, unlike a processor that executes instructions sequentially.
- Latency is counted in clock cycles and is deterministic. There is no operating-system scheduling jitter, and the only variation comes from clock-domain crossings and external interfaces.
- HDL code describes hardware, not a program. A `for` loop usually replicates circuitry, and every `always` block runs concurrently with the others.
- The fabric is built from **Look-Up Tables (LUTs)**, flip-flops, routing, block RAM, DSP slices, clock-management tiles, and I/O blocks.
- Design success depends on three disciplines: **synchronous design**, **correct clock-domain-crossing (CDC) handling**, and **timing closure** against constraints.
- SoC FPGAs pair hard processor cores with programmable logic, enabling hardware/software co-design for CPS gateways and controllers.
- Functional safety and security need extra care: configuration-memory upsets, bitstream protection, and tool and IP qualification.

---

### FPGA Fundamentals

#### Fabric Organization

An FPGA is an array of configurable logic tiles connected by a programmable routing network, surrounded by I/O blocks. Columns of specialized hard blocks (memory, multipliers) are interleaved with the logic.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-labelledby="fab-title">
<title id="fab-title">FPGA Fabric Overview (svg_diagram)</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">FPGA Fabric Overview (svg_diagram)</text>
<rect x="30" y="44" width="580" height="320" rx="8" fill="#f3f4f6" stroke="#333333" stroke-width="2" />
<text x="320" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I/O banks, serial transceivers, configuration logic</text>
<rect x="60" y="76" width="520" height="250" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<rect x="70" y="84" width="500" height="26" fill="#fde68a" stroke="#333333" stroke-width="1" />
<text x="320" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Clock management (PLL/MMCM) and global clock network</text>
<rect x="70" y="120" width="95" height="150" fill="#dbeafe" stroke="#333333" stroke-width="1" />
<text x="117" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">CLB</text>
<text x="117" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">LUT + FF</text>
<rect x="175" y="120" width="60" height="150" fill="#bbf7d0" stroke="#333333" stroke-width="1" />
<text x="205" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">BRAM</text>
<rect x="245" y="120" width="95" height="150" fill="#dbeafe" stroke="#333333" stroke-width="1" />
<text x="292" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">CLB</text>
<text x="292" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">LUT + FF</text>
<rect x="350" y="120" width="60" height="150" fill="#fecaca" stroke="#333333" stroke-width="1" />
<text x="380" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">DSP</text>
<rect x="420" y="120" width="95" height="150" fill="#dbeafe" stroke="#333333" stroke-width="1" />
<text x="467" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">CLB</text>
<text x="467" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">LUT + FF</text>
<rect x="525" y="120" width="45" height="150" fill="#e9d5ff" stroke="#333333" stroke-width="1" />
<text x="547" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Hard</text>
<text x="547" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">IP</text>
<rect x="70" y="282" width="500" height="34" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="320" y="303" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Programmable routing (switch matrices connect every block)</text>
<text x="320" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Configuration memory (SRAM, flash, or antifuse) defines logic and routing</text>
</svg>

#### Logic Cell: LUT and Flip-Flop

The basic logic element is a **LUT** feeding an optional **flip-flop (FF)**. A $k$-input LUT is a $2^k$-bit memory addressed by its inputs. It therefore implements any of $2^{2^k}$ Boolean functions of $k$ variables. A 6-input LUT stores 64 configuration bits and can realize any of $2^{64}$ functions. Functions with more inputs are decomposed across several LUTs and dedicated wide multiplexers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 310" width="640" height="310" role="img" aria-labelledby="le-title">
<title id="le-title">Logic Element: LUT and Flip-Flop (svg_diagram)</title>
<rect width="640" height="310" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Logic Element: LUT and Flip-Flop (svg_diagram)</text>
<text x="50" y="89" font-family="Arial, sans-serif" font-size="12" fill="#111111">I0</text>
<line x1="80" y1="85" x2="140" y2="85" stroke="#333333" stroke-width="1.5" />
<text x="50" y="119" font-family="Arial, sans-serif" font-size="12" fill="#111111">I1</text>
<line x1="80" y1="115" x2="140" y2="115" stroke="#333333" stroke-width="1.5" />
<text x="50" y="149" font-family="Arial, sans-serif" font-size="12" fill="#111111">I2</text>
<line x1="80" y1="145" x2="140" y2="145" stroke="#333333" stroke-width="1.5" />
<text x="50" y="179" font-family="Arial, sans-serif" font-size="12" fill="#111111">I3</text>
<line x1="80" y1="175" x2="140" y2="175" stroke="#333333" stroke-width="1.5" />
<rect x="140" y="60" width="140" height="140" fill="#dbeafe" stroke="#333333" stroke-width="1.5" />
<text x="210" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">LUT</text>
<text x="210" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">truth table stored</text>
<text x="210" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">in configuration SRAM</text>
<line x1="280" y1="130" x2="320" y2="130" stroke="#333333" stroke-width="1.5" />
<circle cx="320" cy="130" r="3" fill="#333333" />
<polyline points="320,130 320,100 470,100" fill="none" stroke="#333333" stroke-width="1.5" />
<polyline points="320,130 320,175 350,175" fill="none" stroke="#333333" stroke-width="1.5" />
<rect x="350" y="145" width="80" height="70" fill="#fde68a" stroke="#333333" stroke-width="1.5" />
<text x="358" y="179" font-family="Arial, sans-serif" font-size="11" fill="#111111">D</text>
<text x="415" y="179" font-family="Arial, sans-serif" font-size="11" fill="#111111">Q</text>
<text x="390" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">D-FF</text>
<polyline points="430,175 450,175 450,160 470,160" fill="none" stroke="#333333" stroke-width="1.5" />
<rect x="470" y="80" width="50" height="100" fill="#bbf7d0" stroke="#333333" stroke-width="1.5" />
<text x="495" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MUX</text>
<line x1="495" y1="56" x2="495" y2="80" stroke="#333333" stroke-width="1.5" />
<text x="495" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">config bit</text>
<line x1="520" y1="130" x2="585" y2="130" stroke="#333333" stroke-width="1.5" />
<text x="596" y="134" font-family="Arial, sans-serif" font-size="12" fill="#111111">OUT</text>
<line x1="390" y1="255" x2="390" y2="215" stroke="#333333" stroke-width="1.5" />
<text x="390" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CLK, CE, SR</text>
<line x1="210" y1="200" x2="210" y2="235" stroke="#333333" stroke-width="1.5" />
<text x="210" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">carry chain / wide-mux paths</text>
<text x="320" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">The config bit selects a combinational output (LUT) or a registered output (FF).</text>
</svg>

#### Major Resource Types

| Resource | Purpose | Notes (vendor-dependent) |
| --- | --- | --- |
| LUT | Combinational logic | 4-input (iCE40, ECP5), 6-input fracturable (AMD), adaptive 8-input ALM (Altera) |
| Flip-flop / register | State storage | Usually paired with each LUT, with clock enable and set/reset |
| Carry chain | Fast adders, counters, comparators | Dedicated low-delay path through a column of cells |
| Block RAM | Dual-port on-chip memory, FIFOs, buffers | For example 18/36 Kb blocks in AMD 7-series, M20K (20 Kb) in Altera devices |
| Distributed RAM | Small memories built from LUTs | Fast, cheap for tens of words |
| DSP slice | Multiply-accumulate, pre-adders, pattern detect | For example 25×18 (DSP48E1) or 27×18 (DSP48E2) signed multipliers |
| Clock management | PLL/MMCM for multiplication, division, phase shift | Global buffers distribute low-skew clocks |
| I/O block | Level standards, termination, DDR registers, delay lines, SerDes | Bank voltage must match the I/O standard |
| Serial transceivers | Multi-gigabit links (PCIe, Ethernet, JESD204) | Present on mid- and high-end devices |
| Hard IP | PCIe, memory controllers, Ethernet MACs, processors | Saves fabric and closes timing more easily |

#### Configuration Technologies

| Technology | Volatility | Characteristics |
| --- | --- | --- |
| SRAM | Volatile | Reconfigurable, needs an external boot source or a processor to load the bitstream, config bits can be upset by radiation |
| Flash | Non-volatile | Instant-on, lower configuration-upset susceptibility, examples include Microchip PolarFire and Lattice MachXO |
| Antifuse | One-time programmable | High security and radiation tolerance, no field re-programming |

#### Device Families

| Vendor | Representative Families | Toolchain |
| --- | --- | --- |
| AMD (Xilinx) | Spartan, Artix, Kintex, Virtex, Zynq-7000, Zynq UltraScale+ MPSoC/RFSoC, Versal | Vivado, Vitis |
| Altera (previously Intel PSG) | Cyclone, Arria, Stratix, Agilex, SoC variants | Quartus Prime |
| Lattice | iCE40, ECP5, MachXO, Certus-NX, CrossLink-NX, Avant | Radiant, Diamond, open-source flows for iCE40/ECP5 |
| Microchip | PolarFire, PolarFire SoC (RISC-V), IGLOO2, SmartFusion2, RTG4 | Libero SoC |
| Gowin, Efinix | Low-cost and mid-range families | Vendor IDEs, partial open-source support for some Gowin parts |

#### Comparison with Other Compute Platforms

| Attribute | MCU / MPU | FPGA | ASIC | GPU |
| --- | --- | --- | --- | --- |
| Execution model | Sequential instructions plus interrupts | Spatial parallel circuits | Fixed circuits | Massively threaded (SIMT) |
| Latency determinism | Good on bare metal, weaker under an OS | Excellent (cycle-accurate) | Excellent | Moderate |
| Flexibility after deployment | Firmware update | Bitstream update (even in the field) | None | Software update |
| Non-recurring cost | Low | Low to moderate | Very high | Low |
| Development effort | Lowest | Higher (hardware design, timing) | Highest | Moderate |
| Typical CPS role | Supervisory logic, protocols, UI | Real-time control, I/O, protocol cores, acceleration | Very high volume products | Heavy ML and vision workloads |

---

### Hardware Description Languages

#### Abstraction Levels

| Level | Description | Typical Use |
| --- | --- | --- |
| Behavioral | Algorithm-level, may include non-synthesizable constructs | Models, testbenches |
| Register-Transfer Level (RTL) | Registers plus combinational logic between them, driven by clocks | Main design entry for synthesis |
| Gate / netlist | Technology-mapped primitives (LUTs, FFs) | Synthesis output, post-implementation simulation |
| Physical | Placed and routed cells with delays | Timing analysis and bitstream generation |

#### Language Landscape

| Language | Standard | Characteristics |
| --- | --- | --- |
| Verilog | IEEE 1364 | Compact C-like syntax, weak typing, widespread in legacy code |
| SystemVerilog | IEEE 1800 | Superset of Verilog with `logic`, `always_ff`/`always_comb`, enums, structs, packages, and a large verification feature set |
| VHDL | IEEE 1076 (VHDL-2008, VHDL-2019) | Strong typing, verbose, explicit entity/architecture split, strong in aerospace, defense, and European industry [Inference: regional and sector preferences vary] |
| High-Level Synthesis (HLS) | C/C++ with vendor pragmas | Algorithm-first, tool schedules operations into RTL |
| Embedded-DSL HDLs | Chisel and SpinalHDL (Scala), Amaranth and MyHDL (Python), Clash (Haskell), Bluespec | Generate Verilog or VHDL and enable software-style abstraction and testing |

#### Concurrency and Simulation Semantics

HDL simulators are **event-driven**. Processes (`always` blocks, VHDL processes, continuous assignments) are all conceptually concurrent. Simulators evaluate them in *delta cycles* so that simultaneous events resolve deterministically.

- In Verilog/SystemVerilog, **blocking assignments** (`=`) update immediately within a process. **Non-blocking assignments** (`<=`) sample right-hand sides first and update after all active events in the time step (the NBA region). This models flip-flops correctly, because all registers sample values from before the clock edge.
- In VHDL, **signals** update at the end of the delta cycle, like non-blocking assignments. **Variables** update immediately.

| Situation | Rule |
| --- | --- |
| Clocked (sequential) process | Use non-blocking assignments (`<=`) or VHDL signals |
| Combinational process | Use blocking assignments (`=`) in `always_comb`, and assign every output on every path |
| Mixing assignment types to one variable | Avoid; it causes simulation and synthesis disagreement |

#### The Synthesizable Subset

Synthesis tools infer hardware from recognized coding patterns. Constructs like `#10` delays, `initial` blocks used for behavior, file I/O, and dynamic memory are simulation-only. Some `initial` assignments map to register power-up values on FPGAs, but that support is tool- and device-specific.

---

### Design Flow

```mermaid
flowchart TD
    A["Requirements and specification"] --> B["HDL, HLS, or IP integration"]
    B --> C["Behavioral simulation and lint"]
    C -->|"functional bug"| B
    C --> D["Synthesis: HDL to technology-mapped netlist"]
    D --> E["Implementation: place and route"]
    E --> F["Static timing analysis and power report"]
    F -->|"timing or utilization fails"| B
    F --> G["Bitstream generation"]
    G --> H["Program device and on-chip debug"]
    H --> I["Regression and hardware-in-the-loop test"]
```

| Stage | What Happens |
| --- | --- |
| Elaboration | Parses HDL, resolves parameters and generates, builds a hierarchy |
| Synthesis | Infers registers, memories, and arithmetic, optimizes logic, maps to LUTs, FFs, BRAM, and DSP primitives |
| Place | Assigns each primitive to a physical site, guided by timing constraints |
| Route | Selects routing resources to connect placed primitives |
| Static timing analysis (STA) | Checks every register-to-register path against the clock constraints without simulation vectors |
| Bitstream generation | Produces the configuration file |
| Programming | Loads via JTAG, SPI flash, or a processor; SoC devices often load from a boot image |

**Example:** non-project batch flow for an AMD 7-series device with Vivado Tcl (command options vary by tool version).

```tcl
read_verilog -sv [glob src/*.sv]
read_xdc constraints/top.xdc
synth_design -top top -part xc7a35tcpg236-1
opt_design
place_design
route_design
report_timing_summary -file reports/timing.rpt
report_utilization    -file reports/util.rpt
write_bitstream -force build/top.bit
```

**Example:** constraints file (pin and clock names are board-specific).

```tcl
create_clock -name sys_clk -period 10.000 [get_ports clk_100m]
set_property PACKAGE_PIN W5 [get_ports clk_100m]
set_property IOSTANDARD LVCMOS33 [get_ports clk_100m]

# Asynchronous external input feeding a synchronizer
set_false_path -from [get_ports estop_n]

# Two clocks with no synchronous relationship
# set_clock_groups -asynchronous -group [get_clocks clk_sys] -group [get_clocks clk_adc]

# Source-synchronous input timing budget
# set_input_delay -clock sys_clk -max 2.0 [get_ports adc_data*]
```

---

### RTL Design Essentials

#### Synchronous Design Principles

- Use one clock edge for state updates. Combinational logic sits between registers.
- Drive registers from a clock through dedicated clock buffers. Use **clock enables** rather than gating clocks with fabric logic.
- Register outputs of modules where practical to keep timing paths local.
- Initialize state with a defined reset strategy.
- Every signal crossing between unrelated clocks, or entering from outside the device, passes through a synchronizer or a proper CDC structure.

#### Counter

**Example**

```systemverilog
module counter #(parameter int WIDTH = 8) (
    input  logic             clk,
    input  logic             rst_n,
    input  logic             en,
    output logic [WIDTH-1:0] count
);
    always_ff @(posedge clk) begin
        if (!rst_n)  count <= '0;
        else if (en) count <= count + 1'b1;
    end
endmodule
```

**Example:** the same function in VHDL.

```vhdl
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter is
  generic (WIDTH : positive := 8);
  port (
    clk   : in  std_logic;
    rst_n : in  std_logic;
    en    : in  std_logic;
    count : out std_logic_vector(WIDTH-1 downto 0)
  );
end entity;

architecture rtl of counter is
  signal cnt : unsigned(WIDTH-1 downto 0) := (others => '0');
begin
  process (clk)
  begin
    if rising_edge(clk) then
      if rst_n = '0' then
        cnt <= (others => '0');
      elsif en = '1' then
        cnt <= cnt + 1;
      end if;
    end if;
  end process;

  count <= std_logic_vector(cnt);
end architecture;
```

#### Input Synchronizer and Debouncer

Mechanical switches (limit switches, push buttons) are asynchronous and bounce. The design first synchronizes the input, then accepts a level change only after it has been stable for a debounce interval.

**Example**

```systemverilog
module sync_debounce #(
    parameter int CLK_HZ      = 100_000_000,
    parameter int DEBOUNCE_US = 1000
)(
    input  logic clk,
    input  logic rst_n,
    input  logic async_in,
    output logic clean_out
);
    localparam int unsigned CNT_MAX = (CLK_HZ / 1_000_000) * DEBOUNCE_US;

    (* ASYNC_REG = "TRUE" *) logic s0, s1;      // attribute is AMD-specific
    logic [$clog2(CNT_MAX+1)-1:0] cnt;

    always_ff @(posedge clk) begin
        s0 <= async_in;
        s1 <= s0;
    end

    always_ff @(posedge clk) begin
        if (!rst_n) begin
            cnt       <= '0;
            clean_out <= 1'b0;
        end else if (s1 == clean_out) begin
            cnt <= '0;                           // input agrees with output: restart timer
        end else if (cnt == CNT_MAX) begin
            clean_out <= s1;                     // stable long enough: accept change
            cnt       <= '0;
        end else begin
            cnt <= cnt + 1'b1;
        end
    end
endmodule
```

An emergency-stop or safety input should not rely on a debounce delay of this length. Safety functions normally use dedicated, hardwired or safety-rated paths, with the FPGA logic as a supplementary path.

#### Finite State Machine

An FSM is a register holding the current state plus combinational next-state and output logic. The two-process style below separates the state register from the next-state and output logic.

**Example:** machine-control FSM that powers up in a safe (fault) state and requires an explicit re-arm.

```systemverilog
module machine_fsm (
    input  logic clk,
    input  logic rst_n,
    input  logic start_cmd,
    input  logic estop_n,     // must already be synchronized
    input  logic fault,       // must already be synchronized
    output logic drive_en,
    output logic fault_led
);
    typedef enum logic [1:0] {S_IDLE, S_RUN, S_FAULT} state_t;
    state_t state, next;

    always_ff @(posedge clk) begin
        if (!rst_n) state <= S_FAULT;            // fail-safe power-up state
        else        state <= next;
    end

    always_comb begin
        next = state;
        unique case (state)
            S_IDLE:  if (!estop_n || fault) next = S_FAULT;
                     else if (start_cmd)    next = S_RUN;
            S_RUN:   if (!estop_n || fault) next = S_FAULT;
            S_FAULT: if (estop_n && !fault && !start_cmd) next = S_IDLE;
            default: next = S_FAULT;             // recover from illegal encodings
        endcase
    end

    assign drive_en  = (state == S_RUN);
    assign fault_led = (state == S_FAULT);
endmodule
```

```mermaid
stateDiagram-v2
    [*] --> S_FAULT: reset
    S_FAULT --> S_IDLE: estop released and no fault and start_cmd low
    S_IDLE --> S_RUN: start_cmd
    S_IDLE --> S_FAULT: estop or fault
    S_RUN --> S_FAULT: estop or fault
```

#### Memory Inference

Synthesis infers block RAM from a recognized array-access pattern. Read-during-write behavior (old data, new data, or undefined) depends on the coding style and the device, so check the tool's inference guide.

**Example:** simple dual-port RAM.

```systemverilog
module sdp_ram #(parameter int AW = 10, parameter int DW = 16) (
    input  logic          clk,
    input  logic          we,
    input  logic [AW-1:0] waddr,
    input  logic [AW-1:0] raddr,
    input  logic [DW-1:0] wdata,
    output logic [DW-1:0] rdata
);
    logic [DW-1:0] mem [0:(1\<\<AW)-1];

    always_ff @(posedge clk) begin
        if (we) mem[waddr] <= wdata;
        rdata <= mem[raddr];           // synchronous read lets the tool use block RAM
    end
endmodule
```

#### Coding Guidelines

| Guideline | Reason |
| --- | --- |
| Assign every output of `always_comb` on every path | Prevents unintended latches |
| Use `always_ff`, `always_comb` (or VHDL clocked/combinational processes) | Tools flag wrong intent |
| Do not write the same signal from two processes | Multiple drivers, simulation-synthesis mismatch |
| Avoid combinational feedback loops | Unstable, untimeable logic |
| Parameterize widths and depths | Reuse without copy-paste errors |
| Use named port connections (`.clk(clk)`) | Avoids positional mistakes |
| Use `default` branches and recoverable FSM encodings | Robustness against upsets and bad states |
| Avoid internal tri-states | Fabric typically lacks them |
| Keep logic depth small between registers | Enables higher clock rates |

---

### Clocking, Reset, and Clock Domain Crossing

#### Clock Management

- A PLL or MMCM multiplies, divides, and phase-shifts an input clock. Lock status should gate reset release.
- Global clock buffers provide low-skew distribution. Fabric-generated clocks (a flip-flop output used as a clock) should be avoided, because they create timing and routing problems. Use a clock enable instead.
- DDR I/O registers and dedicated delay elements support source-synchronous interfaces.

#### Reset Strategy

A **reset synchronizer** asserts reset asynchronously (for fast safe-state entry) but releases it synchronously to avoid recovery/removal timing violations.

**Example**

```systemverilog
module reset_sync (
    input  logic clk,
    input  logic arst_n,
    output logic srst_n
);
    (* ASYNC_REG = "TRUE" *) logic [1:0] r;

    always_ff @(posedge clk or negedge arst_n) begin
        if (!arst_n) r <= 2'b00;
        else         r <= {r[0], 1'b1};
    end

    assign srst_n = r[1];
endmodule
```

Many FPGA guides recommend limiting reset use to registers that truly need it, because resets consume routing and can lower clock rates. Synchronous resets also map well to flip-flop control pins.

#### Metastability and Synchronizers

When a signal changes near a flip-flop's sampling window, the flip-flop output can linger at an intermediate level (**metastability**) before resolving. A chain of two or more flip-flops clocked by the destination clock gives time for resolution. The mean time between failures is commonly modeled as:

$$MTBF=\frac{e^{t_r/\tau}}{T_0\,f_{clk}\,f_{data}}$$

where $t_r$ is the resolution time available, $\tau$ and $T_0$ are device-dependent constants, $f_{clk}$ is the sampling clock frequency, and $f_{data}$ is the rate of asynchronous transitions. Increasing $t_r$ (adding a stage, lowering frequency) improves MTBF exponentially.

**Example:** two-flop synchronizer for single-bit signals.

```systemverilog
module sync_2ff #(parameter int W = 1) (
    input  logic         dst_clk,
    input  logic [W-1:0] d_in,
    output logic [W-1:0] d_out
);
    (* ASYNC_REG = "TRUE" *) logic [W-1:0] q1, q2;

    always_ff @(posedge dst_clk) begin
        q1 <= d_in;
        q2 <= q1;
    end

    assign d_out = q2;
endmodule
```

Use this for wider vectors only when at most one bit can change per source cycle (for example, a Gray-coded value). Arbitrary multi-bit buses can arrive with bits resolved from different cycles, which yields corrupted values.

#### CDC Techniques

| Technique | Use Case |
| --- | --- |
| Two-flop synchronizer | Single-bit level signals |
| Pulse synchronizer (toggle plus edge detect) | Single-cycle events across clock domains |
| Gray-coded counter plus synchronizers | Pointers of asynchronous FIFOs |
| Handshake (request/acknowledge) | Occasional multi-bit transfers |
| Asynchronous FIFO | Streaming multi-bit data between domains |
| Vendor CDC primitives/IP | Preferred when available and qualified |

**Gray code** changes one bit per increment, so a sampled value in another domain is either the old or the new count, never a corrupted intermediate.

```systemverilog
function automatic logic [7:0] bin2gray(input logic [7:0] b);
    return b ^ (b \>\> 1);
endfunction

function automatic logic [7:0] gray2bin(input logic [7:0] g);
    logic [7:0] b;
    b[7] = g[7];
    for (int i = 6; i >= 0; i--) b[i] = b[i+1] ^ g[i];
    return b;
endfunction
```

For an asynchronous FIFO with $2^{AW}$ entries and $AW+1$-bit pointers, standard flag conditions are:

- **Empty** (read domain): the read Gray pointer equals the synchronized write Gray pointer.
- **Full** (write domain): the next write Gray pointer equals the synchronized read Gray pointer with its top two bits inverted.

---

### Timing Closure

#### Timing Fundamentals

For a path from a launch register to a capture register, with clock period $T_{clk}$ and clock skew $t_{skew}$ defined as capture-clock arrival minus launch-clock arrival:

$$T_{clk}\ge t_{c\to q}+t_{logic}+t_{route}+t_{su}-t_{skew}$$



$$t_{c\to q}+t_{logic,min}+t_{route,min}\ge t_{hold}+t_{skew}$$

The first inequality is the **setup** check and the second is the **hold** check. Setup slack is the required time minus the arrival time. The achievable period is approximately:

$$T_{min}\approx T_{clk}-WNS$$

where $WNS$ is the worst negative (or smallest positive) slack, and $f_{max}=1/T_{min}$.

**Example** (illustrative values): 200 MHz target, so $T_{clk}=5\,\text{ns}$.

| Component | Delay (ns) |
| --- | --- |
| $t_{c\to q}$ | 0.40 |
| Logic (3 LUT levels) | 1.20 |
| Routing | 2.40 |
| $t_{su}$ | 0.10 |
| Skew | 0.00 |
| **Total arrival** | **4.10** |
| **Setup slack** | **+0.90** |

#### Techniques for Closing Timing

| Technique | Effect |
| --- | --- |
| Pipelining | Splits long combinational paths by inserting registers, adding latency but raising $f_{max}$ |
| Register duplication | Reduces fan-out of high-fanout nets |
| Retiming | Moves registers across logic to balance stages (tool option) |
| Use DSP/BRAM internal registers | Hard-block registers give the best timing |
| Floorplanning (for example, Pblocks) | Constrains related logic together |
| Reducing logic depth through restructuring | Fewer LUT levels per stage |
| Correct constraints | Wrong false paths or multicycle paths hide real violations or waste effort |

Pipelining adds latency but keeps throughput at one result per clock. For a pipeline with $N$ stages at clock frequency $f$:

$$t_{latency}=\frac{N}{f}$$



---

### Arithmetic and Digital Signal Processing

#### Fixed-Point Representation

FPGAs typically use fixed-point arithmetic, because it maps efficiently to DSP slices. A signed **Qm.n** format uses $m$ integer bits (including the sign) and $n$ fractional bits:

$$x=\frac{I}{2^{n}},\qquad x\in\left[-2^{m-1},\;2^{m-1}-2^{-n}\right]$$

For Q1.15 the range is $[-1,\,1-2^{-15}]$ with resolution $2^{-15}$. Multiplying Qa.b by Qc.d gives Q(a+c).(b+d), so a Q1.15 × Q1.15 product is Q2.30 and must be shifted or truncated back with attention to rounding and saturation.

The ideal quantization signal-to-noise ratio for a full-scale sine wave is approximately:

$$SNR\approx 6.02\,N+1.76\ \text{dB}$$

for $N$ bits. Real signal chains are limited by sensor and ADC noise before they reach this bound.

#### Sizing Parallelism

For an $N$-tap FIR filter at sample rate $f_s$ with a DSP clock $f_{clk}$, the multiply-accumulate rate is $N f_s$, and the number of multipliers needed if time-multiplexed is:

$$N_{DSP}=\left\lceil\frac{N\,f_s}{f_{clk}}\right\rceil$$

**Example:** $N=128$, $f_s=1\,\text{MS/s}$, $f_{clk}=200\,\text{MHz}$ gives $128\times10^{6}/200\times10^{6}=0.64$, so one time-multiplexed DSP slice suffices. A fully parallel implementation would use 128 DSP slices and produce one output per clock.

#### Fixed-Point PI Controller

The discrete PI law with sample time folded into the integral gain is:

$$u[k]=K_p\,e[k]+I[k],\qquad I[k]=I[k-1]+K_i\,e[k]$$

**Example:** saturating PI controller with conditional-integration anti-windup.

```systemverilog
module pi_ctrl #(
    parameter int W    = 16,    // Q1.15 data
    parameter int FRAC = 15
)(
    input  logic clk,
    input  logic rst_n,
    input  logic valid_in,
    input  logic signed [W-1:0] err,
    input  logic signed [W-1:0] kp,
    input  logic signed [W-1:0] ki,
    input  logic signed [W-1:0] out_max,   // must be positive
    output logic signed [W-1:0] u,
    output logic valid_out
);
    logic signed [2*W-1:0] kp_e, ki_e;
    logic signed [2*W+1:0] integ, integ_nxt, sum;

    assign kp_e = kp * err;                    // Q2.30 for Q1.15 inputs
    assign ki_e = ki * err;

    always_comb begin
        integ_nxt = integ + (ki_e >>> FRAC);
        sum       = (kp_e >>> FRAC) + integ_nxt;
    end

    always_ff @(posedge clk) begin
        if (!rst_n) begin
            integ     <= '0;
            u         <= '0;
            valid_out <= 1'b0;
        end else begin
            valid_out <= valid_in;
            if (valid_in) begin
                if (sum > out_max) begin
                    u <= out_max;
                    if (err < 0) integ <= integ_nxt;   // integrate only toward leaving saturation
                end else if (sum < -out_max) begin
                    u <= -out_max;
                    if (err > 0) integ <= integ_nxt;
                end else begin
                    u     <= sum[W-1:0];
                    integ <= integ_nxt;
                end
            end
        end
    end
endmodule
```

This version computes multiply, add, and saturate in a single stage. At higher clock rates, split it into pipeline stages so the multipliers map to registered DSP slices.

---

### Interfaces and Memory

#### AXI4 Family

The **AMBA AXI4** protocols are the standard on-chip interconnect for SoC FPGAs and IP blocks.

| Protocol | Purpose |
| --- | --- |
| AXI4-Lite | Simple memory-mapped control and status registers, single transfers |
| AXI4 (full) | High-throughput memory-mapped bursts (for example, to DDR) |
| AXI4-Stream | Unidirectional streaming data without addresses (samples, frames, packets) |

All channels use a **valid/ready handshake**: the source asserts `VALID` when data is available, the sink asserts `READY` when it can accept data, and a transfer happens on each clock edge where both are high. Once `VALID` is asserted, the source must hold the data stable until the transfer completes.

| Cycle | TVALID | TREADY | Transfer occurs? |
| --- | --- | --- | --- |
| 1 | 0 | 1 | No |
| 2 | 1 | 0 | No (source must hold data) |
| 3 | 1 | 0 | No |
| 4 | 1 | 1 | Yes |
| 5 | 1 | 1 | Yes (back-to-back) |
| 6 | 0 | 1 | No |

**Example:** compact AXI4-Lite register block with control, duty, and status registers.

```systemverilog
module axil_regs #(parameter int AW = 4) (
    input  logic          aclk,
    input  logic          aresetn,
    // write address / data / response
    input  logic [AW-1:0] awaddr,
    input  logic          awvalid,
    output logic          awready,
    input  logic [31:0]   wdata,
    input  logic [3:0]    wstrb,
    input  logic          wvalid,
    output logic          wready,
    output logic [1:0]    bresp,
    output logic          bvalid,
    input  logic          bready,
    // read address / data
    input  logic [AW-1:0] araddr,
    input  logic          arvalid,
    output logic          arready,
    output logic [31:0]   rdata,
    output logic [1:0]    rresp,
    output logic          rvalid,
    input  logic          rready,
    // application registers
    output logic [31:0]   ctrl,
    output logic [31:0]   duty,
    input  logic [31:0]   status
);
    logic do_write;
    assign do_write = awvalid && wvalid && !bvalid;   // accept address and data together
    assign awready  = do_write;
    assign wready   = do_write;
    assign bresp    = 2'b00;                          // OKAY
    assign rresp    = 2'b00;

    always_ff @(posedge aclk) begin
        if (!aresetn) begin
            ctrl   <= '0;
            duty   <= '0;
            bvalid <= 1'b0;
        end else begin
            if (do_write) begin
                bvalid <= 1'b1;
                case (awaddr[AW-1:2])
                    0: for (int i = 0; i < 4; i++) if (wstrb[i]) ctrl[8*i +: 8] <= wdata[8*i +: 8];
                    1: for (int i = 0; i < 4; i++) if (wstrb[i]) duty[8*i +: 8] <= wdata[8*i +: 8];
                    default: ;
                endcase
            end else if (bvalid && bready) begin
                bvalid <= 1'b0;
            end
        end
    end

    assign arready = arvalid && !rvalid;

    always_ff @(posedge aclk) begin
        if (!aresetn) begin
            rvalid <= 1'b0;
            rdata  <= '0;
        end else if (arvalid && arready) begin
            rvalid <= 1'b1;
            case (araddr[AW-1:2])
                0: rdata <= ctrl;
                1: rdata <= duty;
                2: rdata <= status;
                default: rdata <= '0;
            endcase
        end else if (rvalid && rready) begin
            rvalid <= 1'b0;
        end
    end
endmodule
```

#### Common Field and Sensor Interfaces

| Interface | Typical FPGA Implementation |
| --- | --- |
| SPI, I2C, UART | Small HDL cores, often combined with FIFOs |
| RS-485 serial (Modbus RTU, encoder protocols such as SSI and BiSS-C) | UART or custom shift-register cores plus external transceiver |
| CAN / CAN FD | MAC IP core plus an external transceiver |
| Industrial Ethernet (EtherCAT, PROFINET, Ethernet POWERLINK) | Vendor or licensed MAC/protocol IP with an external PHY (RMII, RGMII, SGMII) |
| Time-Sensitive Networking (TSN) | Hardware timestamping and scheduling IP (IEEE 802.1AS, 802.1Qbv) |
| ADC/DAC | Parallel, SPI, LVDS, or JESD204 links with I/O delay calibration |
| Camera and vision | LVDS, MIPI CSI-2, or GigE Vision interfaces feeding AXI4-Stream pipelines |
| Isolation and level shifting | External components, since FPGA I/O banks are low-voltage |

---

### SoC FPGAs and Hardware/Software Co-Design

A **SoC FPGA** pairs a hard **Processing System (PS)** (Arm application and often real-time cores, memory controllers, peripherals) with **Programmable Logic (PL)**. High-bandwidth AXI connections and interrupt lines link them.

```mermaid
flowchart LR
    subgraph PS["Processing System"]
        CPU["Application cores running Linux or RTOS"]
        RPU["Real-time cores"]
        DDR["DDR memory controller"]
        PER["Ethernet, CAN, UART, SPI"]
    end
    subgraph PL["Programmable Logic"]
        CTRL["Motor control and deterministic I/O"]
        ACC["Custom accelerator"]
        DMA["AXI DMA"]
    end
    CPU -->|"AXI4-Lite registers"| CTRL
    CPU -->|"AXI4-Lite registers"| ACC
    DMA <-->|"AXI4 bursts"| DDR
    ACC -->|"AXI4-Stream"| DMA
    CTRL -.->|"interrupt"| CPU
    ACC -.->|"interrupt"| CPU
```

A **DMA (Direct Memory Access)** engine moves data between memory and streaming logic without CPU involvement.

**Division of labor:**

| Function | Usually Placed In |
| --- | --- |
| Hard-deadline control loops, PWM, capture, timestamping | PL |
| Fixed-rate data-path pre-processing (filtering, FFT, feature extraction) | PL |
| Supervisory logic, recipes, protocol stacks (OPC UA, MQTT, TLS), UI | PS |
| Bulk storage, networking, cloud connectivity | PS |

**Example:** user-space access to the AXI4-Lite register block on an embedded Linux target. The base address comes from the hardware design's address map and is design-specific. Production systems should prefer a kernel driver or the UIO framework over `/dev/mem`, since `/dev/mem` bypasses kernel protection and is often disabled.

```c
#include <stdint.h>
#include <stdio.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>

#define PL_BASE   0x43C00000u     /* example base, taken from the address editor */
#define REG_CTRL  0x00u
#define REG_DUTY  0x04u
#define REG_STAT  0x08u

int main(void)
{
    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { perror("open"); return 1; }

    volatile uint32_t *regs = mmap(NULL, 0x1000, PROT_READ | PROT_WRITE,
                                   MAP_SHARED, fd, PL_BASE);
    if (regs == MAP_FAILED) { perror("mmap"); close(fd); return 1; }

    regs[REG_DUTY / 4] = 2048;    /* duty compare value */
    regs[REG_CTRL / 4] = 1u;      /* enable */
    printf("status = 0x%08x\n", (unsigned)regs[REG_STAT / 4]);

    munmap((void *)regs, 0x1000);
    close(fd);
    return 0;
}
```

#### Soft Processors

A **soft core** is a CPU implemented in fabric logic. Examples include MicroBlaze, Nios V (RISC-V, succeeding Nios II), VexRiscv, PicoRV32, NEORV32, and Ibex. They suit small management tasks (configuration, diagnostics, slow protocols) on devices without hard processors. **LiteX** is an open-source SoC builder that assembles soft cores, memory controllers, and peripherals.

#### Partial Reconfiguration

Some devices allow part of the fabric to be reprogrammed while the rest keeps running (AMD calls this Dynamic Function eXchange). In CPS this supports swapping accelerators or protocol personalities at run time. It adds floorplanning, interface-isolation, and safety-analysis effort.

---

### Verification and Debug

#### Verification Approaches

| Approach | Description |
| --- | --- |
| Directed tests | Hand-written scenarios for known behaviors |
| Constrained-random | Random stimulus within legal constraints plus checkers, scoreboards, and coverage |
| Assertion-based | Properties (SystemVerilog Assertions, PSL) checked in simulation and formal tools |
| Formal verification | Mathematical proof of properties (for example, SymbiYosys in the open-source ecosystem) |
| Coverage | Code coverage and functional coverage to measure completeness |
| Hardware-in-the-loop | Design runs on the FPGA against a plant model or test rig |

Common simulators include Verilator (open-source, compiles RTL to C++ and supports a large SystemVerilog subset), Icarus Verilog, GHDL (VHDL), AMD XSim, and commercial tools (Questa/ModelSim, VCS, Xcelium).

#### Self-Checking Testbench

**Example**

```systemverilog
`timescale 1ns/1ps
module tb_counter;
    localparam int W = 4;
    logic clk = 0, rst_n = 0, en = 0;
    logic [W-1:0] count;

    counter #(.WIDTH(W)) dut (.*);

    always #5 clk = ~clk;                  // 100 MHz

    // Reference model (in real projects, prefer an independently written golden model)
    logic [W-1:0] expected;
    always_ff @(posedge clk) begin
        if (!rst_n)  expected <= '0;
        else if (en) expected <= expected + 1'b1;
    end

    // Sampling at posedge reads pre-edge values of both registers
    always @(posedge clk)
        if (rst_n && count !== expected)
            $error("Mismatch: got %0d expected %0d at %0t", count, expected, $time);

    initial begin
        repeat (3) @(negedge clk);         // drive stimulus away from the active edge
        rst_n = 1;
        en    = 1;
        repeat (40) @(negedge clk);
        en = 0;
        repeat (5) @(negedge clk);
        $display("Test complete");
        $finish;
    end
endmodule
```

**Output** (typical, simulator-dependent)

```text
Test complete
$finish called at 500 ns
```

Driving stimulus on the opposite clock edge avoids races between the testbench and the design under test.

#### Assertions

```systemverilog
// No shoot-through: high-side and low-side gate commands never overlap
assert property (@(posedge clk) disable iff (!rst_n) !(hs_o && ls_o));

// Drive is de-energized one clock after the (synchronized) e-stop is seen
assert property (@(posedge clk) disable iff (!rst_n) !estop_n |=> !drive_en);
```

#### Python-Based Verification with cocotb

**cocotb** drives an HDL simulator from Python coroutines. API names changed across major versions (for example, `units=` became `unit=` in cocotb 2.x), so check the installed version's documentation.

```python
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge

@cocotb.test()
async def counter_increments(dut):
    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())
    dut.rst_n.value = 0
    dut.en.value = 0
    for _ in range(3):
        await RisingEdge(dut.clk)
    dut.rst_n.value = 1
    dut.en.value = 1

    await FallingEdge(dut.clk)
    last = int(dut.count.value)
    for _ in range(20):
        await FallingEdge(dut.clk)
        now = int(dut.count.value)
        assert now == (last + 1) % (1 << len(dut.count)), f"bad step {last}->{now}"
        last = now
```

#### On-Chip Debug

| Tool | Purpose |
| --- | --- |
| Integrated Logic Analyzer (AMD ILA), SignalTap (Altera), Reveal (Lattice), Identify (Microchip) | Capture internal signals into on-chip memory and view waveforms |
| Virtual I/O | Read and write internal signals from a host without dedicated pins |
| JTAG-to-AXI bridges | Read and write memory-mapped registers from a host during bring-up |
| External logic analyzer and oscilloscope | Verify I/O timing, PWM, and protocol waveforms on the board |

Debug cores consume fabric, memory, and clock resources and can change timing, so plan headroom for them.

---

### High-Level Synthesis and Alternative HDLs

**High-Level Synthesis (HLS)** compiles C/C++ into RTL. The tool schedules operations across clock cycles and binds them to resources, guided by pragmas. Key controls include pipeline **initiation interval** (II, the number of cycles between starting successive iterations), loop unrolling, and array partitioning.

**Example:** streaming FIR filter written for AMD Vitis HLS (pragma semantics and resource sharing vary by tool version).

```cpp
#include "ap_fixed.h"
#include "hls_stream.h"

typedef ap_fixed<16, 1>  sample_t;    // Q1.15
typedef ap_fixed<16, 1>  coef_t;
typedef ap_fixed<40, 8>  acc_t;
constexpr int TAPS = 32;

void fir_filter(hls::stream<sample_t> &in, hls::stream<sample_t> &out)
{
#pragma HLS INTERFACE axis port=in
#pragma HLS INTERFACE axis port=out
#pragma HLS INTERFACE ap_ctrl_none port=return
#pragma HLS PIPELINE II=1

    static sample_t shift[TAPS];
#pragma HLS ARRAY_PARTITION variable=shift complete
    static const coef_t coeff[TAPS] = { /* replace with designed coefficients */ };
#pragma HLS ARRAY_PARTITION variable=coeff complete

    sample_t x = in.read();
    acc_t acc = 0;

    for (int i = TAPS - 1; i > 0; --i) {
#pragma HLS UNROLL
        shift[i] = shift[i - 1];
    }
    shift[0] = x;

    for (int i = 0; i < TAPS; ++i) {
#pragma HLS UNROLL
        acc += shift[i] * coeff[i];
    }
    out.write((sample_t)acc);
}
```

With II=1 and a fully unrolled 32-tap loop, the tool generally instantiates on the order of 32 multipliers. Relaxing to II=4 lets it share multipliers at a quarter of the throughput [Inference: the exact resource count depends on tool scheduling and device].

| HLS Advantage | HLS Limitation |
| --- | --- |
| Fast algorithm exploration, C/C++ testbenches | Generated RTL structure is harder to predict and tune |
| Good for dataflow and arithmetic-heavy kernels | Control-dominated or cycle-exact protocol logic is often clearer in RTL |
| Integrates with host software flows | Results depend on tool version and pragmas |

**Embedded-DSL HDLs** (Chisel, SpinalHDL, Amaranth, Clash) provide parameterized generators, strong type systems, and software-style unit testing, and they emit synthesizable Verilog or VHDL. They add a toolchain dependency and require that the generated RTL remain reviewable for safety-critical projects.

**Machine-learning inference** on FPGAs uses frameworks that convert quantized neural networks into HLS or RTL (for example, hls4ml, FINN, and vendor deep-learning processor IP). They suit low-latency edge inference where batch size is one.

---

### Open-Source Toolchains

Open-source flows exist for several families: **Yosys** (synthesis), **nextpnr** (place and route), and family-specific bitstream tools (Project IceStorm for iCE40, Project Trellis for ECP5, Project Apicula for some Gowin parts). **Verilator**, **GHDL**, and **cocotb** cover simulation and testing. Support varies by device and by language features.

**Example:** Lattice iCE40 flow (device and package options depend on the board).

```bash
yosys -q -p "read_verilog -sv top.sv; synth_ice40 -top top -json top.json"
nextpnr-ice40 --up5k --package sg48 --json top.json --pcf pins.pcf --asc top.asc --freq 12
icepack top.asc top.bin
iceprog top.bin            # or: openFPGALoader -b <board> top.bin
```

Open-source flows are attractive for continuous integration, reproducible builds, and education. Industrial projects using high-end vendor devices generally rely on the vendor toolchain for timing closure and IP.

---

### Industry 4.0 Application Patterns

| Use Case | FPGA Role | Design Notes |
| --- | --- | --- |
| Servo and BLDC drives (field-oriented control) | Current sampling, Clarke/Park transforms, PI loops, PWM at 10–100 kHz or more | Deadline shorter than the PWM period, fixed-point math, hardware dead-time |
| Position feedback | Quadrature decoding, absolute-encoder protocols | Synchronize inputs, detect illegal transitions, latch position on index |
| Real-time Ethernet | Protocol MAC/ESC cores, hardware timestamps | Cycle start from a hardware sync event gives low jitter |
| Time synchronization | IEEE 1588 PTP timestamping | Timestamp at the MAC or PHY boundary in hardware |
| Condition monitoring | High-rate ADC capture, FFT, feature extraction | Double-buffered DMA and on-device pre-processing reduce network load |
| Machine vision and inspection | Pixel pipelines, filtering, defect detection | Stream processing with AXI4-Stream, deterministic frame latency |
| Protocol bridging and gateways | Converts between fieldbuses and Ethernet variants | Multiple protocol cores coexist in fabric |
| Hardware-in-the-loop and digital twins | Real-time plant models (for example, power electronics) at sub-microsecond steps | Fixed-step solvers, deterministic latency |
| Edge AI | Quantized neural-network inference | Low latency, power-efficient, pairs with a PS for supervision |

For a 20 kHz current loop the period is 50 µs. A 100 MHz fabric clock provides 5000 cycles per period, so a pipelined control chain can complete within a small fraction of the period [Inference: the actual latency depends on pipeline depth, ADC conversion time, and design].

#### PWM with Dead-Time

In a half-bridge, turning on the high-side and low-side switches simultaneously causes **shoot-through**. **Dead-time** inserts a delay after one switch turns off before the complementary switch turns on. The value must exceed the power devices' switching times plus gate-driver delays (take it from their datasheets).

**Example**

```systemverilog
module pwm_deadtime #(
    parameter int W    = 12,
    parameter int DEAD = 20               // dead-time in clock cycles, use at least 1
)(
    input  logic         clk,
    input  logic         rst_n,
    input  logic         enable,
    input  logic [W-1:0] duty,
    input  logic [W-1:0] period,
    output logic         hs_o,
    output logic         ls_o
);
    logic [W-1:0] cnt;
    logic         pwm_raw;
    logic [$clog2(DEAD+1)-1:0] hs_cnt, ls_cnt;

    always_ff @(posedge clk) begin
        if (!rst_n || !enable) begin
            cnt     <= '0;
            pwm_raw <= 1'b0;
        end else begin
            cnt     <= (cnt >= period) ? '0 : cnt + 1'b1;
            pwm_raw <= (cnt < duty);
        end
    end

    // Turn-off is immediate, turn-on is delayed by DEAD cycles
    always_ff @(posedge clk) begin
        if (!rst_n || !enable) begin
            hs_cnt <= '0;  ls_cnt <= '0;
            hs_o   <= 1'b0; ls_o  <= 1'b0;
        end else begin
            if (!pwm_raw)            begin hs_cnt <= '0; hs_o <= 1'b0; end
            else if (hs_cnt == DEAD) begin hs_o <= 1'b1; end
            else                     hs_cnt <= hs_cnt + 1'b1;

            if (pwm_raw)             begin ls_cnt <= '0; ls_o <= 1'b0; end
            else if (ls_cnt == DEAD) begin ls_o <= 1'b1; end
            else                     ls_cnt <= ls_cnt + 1'b1;
        end
    end
endmodule
```

Disabling the block drives both outputs low. Gate drivers commonly add a hardware interlock as well, so shoot-through protection does not rest on FPGA logic alone.

#### Quadrature Decoder

A quadrature encoder produces two square waves (A and B) 90° out of phase. The decoder tracks the Gray-coded state sequence to count position and detect illegal jumps.

**Example**

```systemverilog
module quad_decoder (
    input  logic clk,
    input  logic rst_n,
    input  logic a_async,
    input  logic b_async,
    output logic signed [31:0] position,
    output logic err
);
    logic [1:0] a_s, b_s;
    logic [1:0] ab, ab_prev;

    always_ff @(posedge clk) begin
        a_s <= {a_s[0], a_async};
        b_s <= {b_s[0], b_async};
    end

    assign ab = {a_s[1], b_s[1]};

    always_ff @(posedge clk) begin
        ab_prev <= ab;
        if (!rst_n) begin
            position <= '0;
            err      <= 1'b0;
        end else begin
            err <= 1'b0;
            case ({ab_prev, ab})
                4'b0001, 4'b0111, 4'b1110, 4'b1000: position <= position + 1;
                4'b0010, 4'b1011, 4'b1101, 4'b0100: position <= position - 1;
                4'b0000, 4'b0101, 4'b1010, 4'b1111: begin end     // no movement
                default: err <= 1'b1;                              // illegal double transition
            endcase
        end
    end
endmodule
```

Counting direction depends on how A and B are wired. Swap the two lists if the sign is reversed.

---

### Reliability, Safety, and Security

#### Reliability

- **Single-Event Upsets (SEUs):** particle strikes can flip configuration or user memory bits. The rate depends on device technology and environment and is typically low at ground level, but it matters for high-availability equipment. SRAM-based configuration memory is more susceptible than flash.
- **Mitigation:** configuration scrubbing (periodic readback with error correction), ECC on block RAM, Triple Modular Redundancy (TMR, three copies of logic with a majority voter) for critical paths, and watchdog supervision.
- **Environment:** industrial temperature-grade parts, power sequencing, decoupling, and thermal design are needed for plant-floor conditions. Check datasheet junction-temperature limits.
- **Lifecycle:** CPS products often run 10 to 20 years. Plan for device longevity programs, tool-version archiving, and reproducible builds.

#### Functional Safety

Standards such as IEC 61508 and ISO 13849 consider programmable logic devices part of the safety function hardware. Using an FPGA in a safety function typically calls for a documented development lifecycle, coding standards, independent verification, qualified or assessed tools, and diagnostic coverage measures such as lockstep logic, plausibility checks, and independent monitoring [requirements depend on the standard edition and the target SIL or PL]. A common architecture uses the FPGA for the control function and a separate safety-rated component to monitor and enforce the safe state.

#### Security

| Threat | Mitigation |
| --- | --- |
| Bitstream cloning or tampering | Bitstream encryption and authentication (supported on many modern devices), secure boot chains on SoC devices |
| Debug-port abuse | Disable or lock JTAG and readback in production |
| Untrusted third-party IP | Source review, provenance tracking, simulation and formal checks |
| Runtime firmware or bitstream update attacks | Signed updates, rollback protection, separate golden image |
| Denial of service on network interfaces | Rate limiting in hardware, isolating the control path from the network path |
| Industrial network exposure | Segmentation and security practices following IEC 62443 |

---

### Power, Device Selection, and Project Practices

#### Power

$$P_{dyn}=\alpha\,C\,V^{2}f$$

where $\alpha$ is the switching activity factor, $C$ the switched capacitance, $V$ the supply voltage, and $f$ the clock frequency. Total power also includes static (leakage) power, which grows with temperature and device size. Practical levers: use clock enables to cut toggling, run non-critical logic at lower clocks, choose the smallest suitable device, and use hard blocks rather than fabric equivalents.

#### Device Selection Criteria

| Criterion | Questions to Ask |
| --- | --- |
| Logic, memory, DSP capacity | Does the design fit with 20–30% headroom for growth and debug cores? |
| I/O count and standards | Are enough pins available at the required voltage levels and speeds? |
| Hard processors | Is a SoC part needed, and which cores and real-time features? |
| Transceivers and hard IP | Are PCIe, Ethernet, JESD204, or DDR controllers needed? |
| Power and thermal budget | Does it meet enclosure limits and industrial temperature grade? |
| Configuration type | Is instant-on or SEU robustness required? |
| Toolchain and IP licensing | Are licenses, protocol IP, and long-term tool support available? |
| Lifecycle and supply | Is the part available for the expected product life? |
| Security features | Are bitstream protection and secure boot supported? |

#### Project Practices

- Keep HDL, constraints, and build scripts in version control. Script the entire build so it is reproducible.
- Run lint, simulation regression, and timing checks automatically in continuous integration.
- Treat timing constraints as source code and review them.
- Archive exact tool and IP versions with each release.
- Document clock domains, reset strategy, and the CDC list.

---

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Inferred latches | Unexpected hold behavior, timing warnings | Assign all outputs on all paths, use `always_comb` |
| Blocking/non-blocking misuse | Simulation differs from hardware | Non-blocking in clocked blocks, blocking in combinational blocks |
| Unsynchronized asynchronous inputs | Rare, unreproducible failures | Synchronizers, CDC analysis tools, correct constraints |
| Multi-bit bus crossing clock domains | Corrupted values | Gray code, handshake, asynchronous FIFO |
| Missing or wrong constraints | Timing "passes" but hardware fails, or over-constrained design | Review constraints, check unconstrained-path reports |
| Gated clocks from fabric logic | Skew, glitches, poor timing | Use clock enables or dedicated clock-gating primitives |
| Long combinational paths | Failing setup timing | Pipeline, restructure, use hard-block registers |
| High fan-out nets (resets, enables) | Routing delay, timing failures | Register duplication, reset-tree planning |
| Simulation-only constructs in RTL | Synthesis ignores or fails | Keep delays and file I/O in testbenches |
| Uninitialized registers | X propagation in simulation, inconsistent power-up behavior | Explicit reset, known power-up state |
| Wrong I/O standard or bank voltage | Non-functional or damaged interface | Verify against the schematic and datasheet before building |
| Debug cores altering timing | Bug disappears or appears after adding ILA | Budget resources, verify timing with debug cores included |
| Treating HDL like software | Excessive resource use, unexpected parallelism | Think in registers, datapaths, and clock cycles |
| Watching only average latency | Missed deadlines | Analyze worst-case latency including CDC and arbitration |

---

**Conclusion**

FPGAs let engineers build application-specific digital hardware that runs concurrently, responds within a fixed number of clock cycles, and can be updated after deployment. HDLs are the means of describing that hardware, and their use requires hardware thinking: clocked registers, dataflow, and explicit timing. Reliable designs follow synchronous-design rules, handle clock-domain crossings deliberately, pipeline and constrain for timing closure, and verify with self-checking tests, assertions, and on-chip debug. In Industry 4.0 systems, SoC FPGAs combine deterministic programmable logic with processor-based supervision, but safety, security, and lifecycle concerns must be designed in from the start.

**Related Topics**

- Static timing analysis, constraint writing, and multicycle/false-path analysis
- Clock-domain-crossing verification methodologies and formal CDC tools
- Asynchronous FIFO design and AXI interconnect design
- Advanced HLS optimization (dataflow, II tuning, memory partitioning)
- SystemVerilog verification (constrained-random, UVM) and formal verification with SystemVerilog Assertions
- Field-oriented motor control architectures in fixed-point hardware
- Industrial Ethernet and TSN hardware implementation (EtherCAT, PROFINET, IEEE 802.1AS/Qbv)
- Partial reconfiguration and dynamic function exchange
- FPGA-based neural-network inference (quantization, hls4ml, FINN, vendor DPUs)
- Functional safety for programmable logic (IEC 61508, ISO 13849) and FPGA security (secure boot, bitstream protection)
- RISC-V soft cores and SoC generators (LiteX)
- Hardware-in-the-loop simulation and real-time digital twins