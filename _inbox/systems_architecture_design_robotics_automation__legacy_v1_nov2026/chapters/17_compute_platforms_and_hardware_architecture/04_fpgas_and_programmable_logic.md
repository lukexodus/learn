## FPGAs and Programmable Logic


### Overview

A **field-programmable gate array (FPGA)** is an integrated circuit whose logic functions and interconnect are defined after manufacturing by loading a configuration bitstream. **Programmable logic** is the broader device class: simple programmable logic devices (SPLDs), complex programmable logic devices (CPLDs), FPGAs, SoC FPGAs, and embedded FPGA (eFPGA) IP blocks.

Unlike a processor, which executes instructions sequentially on fixed hardware, an FPGA builds custom hardware for each task. Independent functions run in parallel on physically separate resources, and latency is a fixed number of clock cycles. This is why FPGAs are common in robotics and automation for motor control, sensor interfacing, industrial networking, vision pipelines, and safety logic.

> Behavior, resource counts, and tool commands in this reference vary by device family, vendor, and tool version. Verify against the vendor documentation for the exact part.

**Key Points**

- Logic is stored as truth tables in **lookup tables (LUTs)**, paired with **flip-flops (FFs)**, and connected by a programmable **routing fabric**.
- Hard blocks complement the soft fabric: block RAM (BRAM), DSP slices, high-speed transceivers, memory controllers, and sometimes full processors.
- Execution is **spatial**: function count is limited by area, and latency is deterministic in clock cycles.
- Development follows a hardware flow: RTL or HLS entry, simulation, synthesis, place and route, static timing analysis, bitstream generation, and on-chip debug.
- Correctness depends on **timing closure** and **clock domain crossing (CDC)** discipline, not only on functional logic.
- SoC FPGAs pair a hard CPU (the processing system, PS) with programmable logic (PL), a common robotics pattern: the CPU runs Linux, ROS 2, and planning, and the fabric runs hard-real-time control and I/O.

### Programmable Logic Taxonomy

| Class | Architecture | Typical Scale | Configuration Storage | Typical Robotics Role |
| --- | --- | --- | --- | --- |
| SPLD (PAL/GAL) | Programmable AND plane feeding fixed OR plane | Tens of macrocells | Fuse or EEPROM | Legacy glue logic, address decoding |
| CPLD | Macrocell blocks with a central interconnect and predictable pin-to-pin delay | Tens to low thousands of macrocells | Non-volatile (flash/EEPROM), instant-on | Reset and power sequencing, level and protocol glue, interlocks |
| FPGA | LUT/FF fabric with segmented routing and hard blocks | Thousands to millions of logic cells | SRAM (volatile), flash, or antifuse | Motor control, vision, multi-axis I/O, custom protocols |
| SoC FPGA | FPGA fabric plus hard CPU cores on one die | Varies by family | Usually SRAM, booted by the CPU | Joint controllers, robot compute modules, edge perception |
| Adaptive SoC (for example AMD Versal) | Fabric plus CPUs, AI engines, and a hardware network-on-chip | Large | SRAM | Heavy perception and inference with real-time control |
| eFPGA | Fabric IP integrated into a custom ASIC | Configurable | Set by host chip | Field-upgradable accelerators in custom silicon |

### Fabric Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 444" width="720" height="444" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="720" height="444" fill="#ffffff" stroke="#999999" />
<text x="360" y="28" font-size="16" font-weight="bold" text-anchor="middle" fill="#000000">FPGA Fabric Overview (svg_diagram)</text>
<rect x="50" y="56" width="500" height="350" fill="#dbe9f7" stroke="#1f4e79" stroke-width="2" />
<text x="300" y="76" font-size="11" text-anchor="middle" fill="#000000">IO Ring: IOBs (SelectIO, LVDS, SERDES)</text>
<text x="300" y="396" font-size="10" text-anchor="middle" fill="#000000">Hard IP at edges/columns (family dependent): transceivers, PCIe, memory controllers</text>
<rect x="80" y="86" width="440" height="290" fill="#ffffff" stroke="#1f4e79" />
<g stroke="#666666" stroke-width="2">
<line x1="92" y1="177" x2="508" y2="177" />
<line x1="92" y1="261" x2="508" y2="261" />
<line x1="156" y1="94" x2="156" y2="344" />
<line x1="228" y1="94" x2="228" y2="344" />
<line x1="300" y1="94" x2="300" y2="344" />
<line x1="372" y1="94" x2="372" y2="344" />
<line x1="444" y1="94" x2="444" y2="344" />
</g>
<g fill="#fff2cc" stroke="#bf9000">
<rect x="92" y="100" width="56" height="70" />
<rect x="164" y="100" width="56" height="70" />
<rect x="308" y="100" width="56" height="70" />
<rect x="452" y="100" width="56" height="70" />
<rect x="92" y="184" width="56" height="70" />
<rect x="164" y="184" width="56" height="70" />
<rect x="308" y="184" width="56" height="70" />
<rect x="452" y="184" width="56" height="70" />
<rect x="92" y="268" width="56" height="70" />
<rect x="164" y="268" width="56" height="70" />
<rect x="308" y="268" width="56" height="70" />
<rect x="452" y="268" width="56" height="70" />
</g>
<g font-size="11" text-anchor="middle" fill="#000000">
<text x="120" y="140">CLB</text>
<text x="192" y="140">CLB</text>
<text x="336" y="140">CLB</text>
<text x="480" y="140">CLB</text>
<text x="120" y="224">CLB</text>
<text x="192" y="224">CLB</text>
<text x="336" y="224">CLB</text>
<text x="480" y="224">CLB</text>
<text x="120" y="308">CLB</text>
<text x="192" y="308">CLB</text>
<text x="336" y="308">CLB</text>
<text x="480" y="308">CLB</text>
</g>
<rect x="236" y="100" width="56" height="238" fill="#d5e8d4" stroke="#82b366" />
<text x="264" y="216" font-size="11" text-anchor="middle" fill="#000000">Block</text>
<text x="264" y="232" font-size="11" text-anchor="middle" fill="#000000">RAM</text>
<rect x="380" y="100" width="56" height="238" fill="#f8cecc" stroke="#b85450" />
<text x="408" y="216" font-size="11" text-anchor="middle" fill="#000000">DSP</text>
<text x="408" y="232" font-size="11" text-anchor="middle" fill="#000000">slice</text>
<g fill="#666666">
<rect x="152" y="173" width="8" height="8" />
<rect x="224" y="173" width="8" height="8" />
<rect x="296" y="173" width="8" height="8" />
<rect x="368" y="173" width="8" height="8" />
<rect x="440" y="173" width="8" height="8" />
<rect x="152" y="257" width="8" height="8" />
<rect x="224" y="257" width="8" height="8" />
<rect x="296" y="257" width="8" height="8" />
<rect x="368" y="257" width="8" height="8" />
<rect x="440" y="257" width="8" height="8" />
</g>
<rect x="92" y="346" width="416" height="22" fill="#e1d5e7" stroke="#9673a6" />
<text x="300" y="361" font-size="11" text-anchor="middle" fill="#000000">Clock Network (PLL/MMCM) | Configuration Logic</text>
<text x="575" y="74" font-size="12" font-weight="bold" fill="#000000">Legend</text>
<rect x="575" y="86" width="12" height="12" fill="#fff2cc" stroke="#bf9000" />
<text x="594" y="96" font-size="11" fill="#000000">CLB (LUT + FF)</text>
<rect x="575" y="112" width="12" height="12" fill="#d5e8d4" stroke="#82b366" />
<text x="594" y="122" font-size="11" fill="#000000">Block RAM</text>
<rect x="575" y="138" width="12" height="12" fill="#f8cecc" stroke="#b85450" />
<text x="594" y="148" font-size="11" fill="#000000">DSP slice</text>
<rect x="575" y="164" width="12" height="12" fill="#666666" stroke="#666666" />
<text x="594" y="174" font-size="11" fill="#000000">Switch matrix</text>
<rect x="575" y="190" width="12" height="12" fill="#dbe9f7" stroke="#1f4e79" />
<text x="594" y="200" font-size="11" fill="#000000">IOB ring</text>
<rect x="575" y="216" width="12" height="12" fill="#e1d5e7" stroke="#9673a6" />
<text x="594" y="226" font-size="11" fill="#000000">Clock + config</text>
<text x="300" y="430" font-size="11" font-style="italic" text-anchor="middle" fill="#000000">Conceptual island-style layout; real devices vary by family.</text>
</svg>

#### Lookup Tables and Logic Elements

A **$k$-input LUT** is a $2^k$-bit memory addressed by its inputs. It can implement any of

$$N_{functions} = 2^{2^k}$$

Boolean functions of $k$ variables. A 4-input LUT has 16 configuration bits and can realize 65,536 functions. A 6-input LUT has 64 bits. Configuring a 2-input XOR means storing `INIT = 4'b0110` (address `00`→0, `01`→1, `10`→1, `11`→0).

A **logic element** typically pairs a LUT with a flip-flop and a dedicated carry path for fast arithmetic. Many LUTs can also act as small distributed RAM or shift registers (for example, AMD SLICEM LUTs).

#### Slices, CLBs, and ALMs

- **AMD 7-series:** a configurable logic block (CLB) contains two slices. Each slice has four 6-input LUTs, eight flip-flops, carry logic, and wide multiplexers. UltraScale and UltraScale+ CLBs contain eight LUTs and sixteen flip-flops.
- **Altera (previously part of Intel):** Adaptive Logic Modules (ALMs) are fracturable LUT structures with carry logic and multiple registers, grouped into Logic Array Blocks (LABs).
- **Lattice iCE40/ECP5:** 4-input LUT-based logic cells or slices, grouped into programmable logic blocks.

#### Routing Fabric

Most FPGAs use an **island-style** architecture: logic blocks sit in a grid, separated by routing channels of wire segments of different lengths. **Connection boxes** link block pins to channels, and **switch boxes** link channels to each other. Routing commonly dominates delay and area, so placement quality strongly affects maximum clock frequency ($f_{max}$).

#### Block RAM and Distributed RAM

- **Block RAM (BRAM):** dedicated memory columns with synchronous read, true dual-port or simple dual-port modes, and optional ECC. AMD 7-series BRAM is 36 Kb and can be split into two 18 Kb halves.
- **Distributed RAM:** built from LUTs. It is small and supports asynchronous read.

A memory with synchronous read infers BRAM, and asynchronous read generally forces LUT RAM:

```verilog
module sdp_ram #(parameter AW = 10, DW = 16) (
    input  wire          clk,
    input  wire          we,
    input  wire [AW-1:0] waddr,
    input  wire [AW-1:0] raddr,
    input  wire [DW-1:0] din,
    output reg  [DW-1:0] dout
);
    reg [DW-1:0] mem [0:(1<<AW)-1];
    // Optional init (for example a sine table): initial $readmemh("sine.hex", mem);
    always @(posedge clk) begin
        if (we) mem[waddr] <= din;
        dout <= mem[raddr];   // synchronous read -> BRAM inference
    end
endmodule
```

Read-during-write behavior (read-first, write-first, no-change) is device- and tool-dependent.

#### DSP Blocks

DSP slices provide hardened multiply-accumulate datapaths. The AMD DSP48E1 (7-series) has a 25×18 signed multiplier and a 48-bit accumulator. The DSP48E2 (UltraScale) uses 27×18. Cascade paths allow systolic FIR filters, and wider multiplies use several DSPs. Registering the multiplier inputs, product, and accumulator lets the DSP reach its maximum clock speed. Vivado also accepts `(* use_dsp = "yes" *)` hints.

#### Clocking

- **Global clock buffers** distribute low-skew clocks across the device. Regional and I/O clocks serve local domains.
- **PLLs/MMCMs** synthesize clocks: $f_{out} = f_{in} \cdot \frac{M}{D \cdot O}$, where $M$ is the feedback multiplier, $D$ the input divider, and $O$ the output divider. The internal VCO frequency $f_{in} \cdot M / D$ must stay within the device's specified range.
- Prefer **clock enables** over gated or derived logic clocks, because they keep the design in one timing domain.

#### I/O and Hard IP

- **IOBs** provide programmable standards (LVCMOS33/25/18, LVDS, SSTL, HSTL), drive strength, slew, termination, input/output delay elements, and serializer/deserializer (SERDES) blocks. All I/O in a bank share a supply voltage (VCCO), which constrains mixed-voltage designs.
- **Hard IP** includes multi-gigabit transceivers, PCIe blocks, Ethernet MACs, DDR controllers, HBM interfaces, and on-chip ADCs (for example the 12-bit, 1 MSPS XADC in AMD 7-series).

#### Configuration Memory Technologies

| Technology | Volatility | Reprogrammable | Notes | Example Families |
| --- | --- | --- | --- | --- |
| SRAM | Volatile | Unlimited | Needs external boot memory or CPU; configuration cells can be upset by radiation unless mitigated | AMD, Altera, Lattice ECP5, Efinix |
| Flash | Non-volatile | Limited endurance | Instant-on; configuration cells are generally less susceptible to upsets than SRAM (varies by device) | Microchip PolarFire/IGLOO2, Lattice MachXO, Altera MAX 10 |
| Antifuse | Non-volatile | One-time | Used in high-reliability and radiation-tolerant designs | Legacy Microchip/Actel families |

### Device Families and Vendors

Vendor names and families change over time, so verify current lineups.

| Vendor | Representative Families | Notable Traits |
| --- | --- | --- |
| AMD (Xilinx) | Spartan-7, Artix, Kintex, Virtex, Zynq-7000, Zynq UltraScale+ MPSoC/RFSoC, Versal | Mature SoC FPGAs, Vivado/Vitis ecosystem, broad IP |
| Altera (previously Intel PSG) | MAX 10, Cyclone V/10, Arria, Stratix, Agilex | Quartus Prime, ALM fabric, HPS-based SoCs |
| Lattice | iCE40, ECP5, CrossLink-NX, Certus-NX, MachXO, Avant | Low power, small packages, open-source toolchain support (iCE40/ECP5) |
| Microchip | PolarFire, PolarFire SoC (RISC-V), IGLOO2, SmartFusion2 | Flash-based, low static power, strong security features |
| Efinix | Trion, Titanium | Quantum fabric, compact devices |
| Gowin | LittleBee, Arora | Low-cost devices |
| Achronix | Speedster7t, eFPGA IP | High-bandwidth fabric; eFPGA licensing |
| QuickLogic | EOS S3 (MCU + eFPGA), eFPGA IP | Ultra-low-power sensor hubs |

### Design Flow

```mermaid
flowchart TD
    A["Requirements and Partitioning"] --> B["RTL Design / IP Integration"]
    B --> C["Functional Simulation"]
    C -->|"fails"| B
    C -->|"passes"| D["Synthesis"]
    D --> E["Implementation: Optimize, Place, Route"]
    E --> F["Static Timing Analysis"]
    F -->|"timing violated"| B
    F -->|"timing met"| G["Bitstream Generation"]
    G --> H["Program Device: JTAG / QSPI Flash"]
    H --> I["On-Chip Debug and Hardware-in-the-Loop Test"]
    I -->|"defects found"| B
```

1. **Requirements and partitioning:** decide which functions go in the fabric, which in software, and what clock domains, interfaces, and latency budgets are needed.
2. **RTL design:** write HDL or HLS code, or integrate vendor IP.
3. **Functional simulation:** verify behavior against a testbench before synthesis.
4. **Synthesis:** map RTL to device primitives (LUTs, FFs, carry chains, BRAM, DSP).
5. **Implementation:** optimize the netlist, place cells, and route wires.
6. **Static timing analysis (STA):** check every register-to-register path against the constraints. Results are only meaningful if the constraints are correct and complete.
7. **Bitstream generation and programming:** program over JTAG for development or load from QSPI flash (or a CPU) in production.
8. **Debug and test:** use embedded logic analyzers and hardware-in-the-loop (HIL) setups.

**Example**: AMD Vivado non-project batch flow

```tcl
read_verilog [glob ./rtl/*.v]
read_xdc ./constraints/top.xdc
synth_design -top top -part xc7a35tcpg236-1
opt_design
place_design
phys_opt_design
route_design
report_timing_summary -file timing_summary.rpt
report_utilization    -file utilization.rpt
report_power          -file power.rpt
write_bitstream -force top.bit
```

**Example**: open-source flow for Lattice iCE40 UP5K (Yosys, nextpnr, IceStorm)

```bash
yosys -p "synth_ice40 -top top -json top.json" top.v
nextpnr-ice40 --up5k --package sg48 --json top.json --pcf top.pcf --asc top.asc
icepack top.asc top.bin
iceprog top.bin
```

The ECP5 flow is analogous (`synth_ecp5`, `nextpnr-ecp5`, `ecppack`, `openFPGALoader`).

### Hardware Description Languages and Abstractions

| Abstraction | Examples | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Verilog / SystemVerilog | Synthesizable RTL subset | Ubiquitous tooling, fine control | Easy to write unsynthesizable or racy code |
| VHDL | Strongly typed RTL | Strict typing catches errors early | Verbose |
| High-level synthesis (HLS) | Vitis HLS (C/C++), oneAPI-based flows | Fast algorithm exploration, pragma-driven pipelining | Less predictable resource and timing results |
| HDL-embedded DSLs | Chisel, SpinalHDL, Amaranth, Migen/LiteX, Clash | Metaprogramming, reusable generators | Smaller communities, extra toolchain steps |
| Block-based integration | Vivado IP Integrator, Quartus Platform Designer, Libero SmartDesign | Fast system assembly, AXI auto-connect | Generated code can be opaque |
| Model-based design | MATLAB/Simulink HDL Coder, Vitis Model Composer | Control engineers stay in their model | Generated RTL may need tuning |

### Synthesizable Design Fundamentals

**Key Points**

- Use **synchronous design**: a single active clock edge and registered state.
- Use non-blocking assignments (`<=`) for sequential logic and blocking assignments (`=`) for combinational logic.
- Assign every output in every branch of combinational blocks to avoid unintended latches. Prefer `always_comb` in SystemVerilog.
- Minimize resets. Synchronous or selectively reset logic often maps better to FPGA fabric than resetting every register asynchronously. On FPGAs, registers can also take defined power-up values from the bitstream.
- Follow vendor coding templates so BRAM, DSP, and shift registers infer correctly.
- One-hot state encoding is often efficient on FPGAs. Tools may re-encode FSMs automatically (for example Vivado's `fsm_encoding` attribute).

**Example**: two-flop synchronizer and reset synchronizer

```verilog
module sync_2ff #(parameter W = 1) (
    input  wire         clk,
    input  wire [W-1:0] d_async,
    output wire [W-1:0] q_sync
);
    (* ASYNC_REG = "TRUE" *) reg [W-1:0] ff1, ff2;  // attribute is AMD-specific
    always @(posedge clk) begin
        ff1 <= d_async;
        ff2 <= ff1;
    end
    assign q_sync = ff2;
endmodule
// Use only for single-bit level signals or quasi-static buses.
// Multi-bit data needs a Gray-coded or handshake-based CDC structure.

module reset_sync (
    input  wire clk,
    input  wire arst_n,   // asynchronous reset input (active low)
    output wire srst_n    // asserts asynchronously, deasserts synchronously
);
    (* ASYNC_REG = "TRUE" *) reg [1:0] r;
    always @(posedge clk or negedge arst_n)
        if (!arst_n) r <= 2'b00;
        else         r <= {r[0], 1'b1};
    assign srst_n = r[1];
endmodule
```

**Example**: finite state machine for a drive enable sequence

```mermaid
stateDiagram-v2
    [*] --> RESET
    RESET --> CALIBRATE: clocks_locked
    CALIBRATE --> READY: offsets_done
    READY --> RUN: enable_cmd
    RUN --> READY: disable_cmd
    RUN --> FAULT: fault_in
    READY --> FAULT: fault_in
    CALIBRATE --> FAULT: fault_in
    FAULT --> RESET: fault_clear
```

```systemverilog
module drive_fsm (
    input  logic clk,
    input  logic rst_n,
    input  logic clocks_locked,
    input  logic offsets_done,
    input  logic enable_cmd,
    input  logic fault_in,
    input  logic fault_clear,
    output logic pwm_enable
);
    typedef enum logic [2:0] {S_RESET, S_CALIBRATE, S_READY, S_RUN, S_FAULT} state_t;
    state_t state, next;

    always_ff @(posedge clk or negedge rst_n)
        if (!rst_n) state <= S_RESET;
        else        state <= next;

    always_comb begin
        next = state;
        case (state)
            S_RESET:     if (clocks_locked)            next = S_CALIBRATE;
            S_CALIBRATE: if (fault_in)                 next = S_FAULT;
                         else if (offsets_done)        next = S_READY;
            S_READY:     if (fault_in)                 next = S_FAULT;
                         else if (enable_cmd)          next = S_RUN;
            S_RUN:       if (fault_in)                 next = S_FAULT;
                         else if (!enable_cmd)         next = S_READY;
            S_FAULT:     if (fault_clear && !fault_in) next = S_RESET;
            default:                                   next = S_FAULT;  // illegal state recovery
        endcase
    end

    assign pwm_enable = (state == S_RUN);
endmodule
```

### Timing and Clock Domain Crossing

#### Static Timing

For a register-to-register path, define $T_{skew}$ as capture clock arrival minus launch clock arrival. Then

$$slack_{setup} = T_{clk} + T_{skew} - \left(T_{cq} + T_{logic} + T_{route} + T_{su}\right)$$



$$slack_{hold} = T_{cq} + T_{logic,min} + T_{route,min} - T_{hold} - T_{skew}$$

A path meets timing when both slacks are non-negative. The maximum clock frequency is $f_{max} = 1 / T_{clk,min}$.

**Example**: with $T_{cq} = 0.4$ ns, $T_{logic} = 2.1$ ns, $T_{route} = 1.6$ ns, $T_{su} = 0.1$ ns, and zero skew, $T_{clk,min} = 4.2$ ns and $f_{max} \approx 238$ MHz. These numbers are illustrative only. Pipelining shortens the critical path and raises $f_{max}$ at the cost of added cycle latency.

Loop latency in time is

$$T_{loop} = \frac{N_{cycles}}{f_{clk}}$$

For example, 600 cycles at 200 MHz is 3 µs.

#### Metastability and CDC

When a signal changes near a capturing flip-flop's sampling window, the flip-flop can enter a metastable state. The mean time between failures (MTBF) is commonly modeled as

$$MTBF = \frac{e^{t_r / \tau}}{T_0 \cdot f_{clk} \cdot f_{data}}$$

where $t_r$ is the resolution time, $\tau$ the flip-flop's resolution time constant, $T_0$ a technology window parameter, $f_{clk}$ the sampling clock frequency, and $f_{data}$ the data toggle rate. Each additional synchronizer stage adds roughly one clock period to $t_r$, which is why two or three stages are standard.

| Situation | Technique |
| --- | --- |
| Single-bit level signal | Two-flop synchronizer |
| Single-cycle pulse | Toggle (pulse) synchronizer or handshake |
| Multi-bit, slowly changing value | Request/acknowledge handshake or capture-on-valid |
| Streaming multi-bit data | Asynchronous FIFO with Gray-coded pointers, $g = b \oplus (b \gg 1)$ |
| Asynchronous reset | Reset synchronizer (assert asynchronously, deassert synchronously) |

Vendor CDC macro libraries (for example AMD `xpm_cdc_single`, `xpm_cdc_gray`, `xpm_cdc_handshake`, `xpm_fifo_async`) implement these structures with correct attributes and constraints.

**Example**: AMD XDC constraint fragment

```tcl
# Primary clock: 100 MHz oscillator
create_clock -period 10.000 -name clk_100m [get_ports clk_100m]
set_property PACKAGE_PIN <board_pin> [get_ports clk_100m]
set_property IOSTANDARD LVCMOS33 [get_ports clk_100m]

# Encoder inputs are asynchronous to clk_100m and are synchronized internally
set_property PACKAGE_PIN <board_pin> [get_ports enc_a]
set_property PACKAGE_PIN <board_pin> [get_ports enc_b]
set_property IOSTANDARD LVCMOS33 [get_ports {enc_a enc_b}]
set_false_path -from [get_ports {enc_a enc_b}]
```

Unconstrained or incorrectly constrained paths can pass STA silently, so review the constraint and CDC reports on every build.

### Fixed-Point Arithmetic and DSP Mapping

FPGAs handle integer and fixed-point math efficiently. Floating point is possible but uses considerably more resources, so control designs commonly use fixed point.

**Qm.n notation:** $m$ integer bits (excluding sign) and $n$ fractional bits, word width $W = 1 + m + n$. The stored integer $X$ represents $x = X \cdot 2^{-n}$. The resolution is $2^{-n}$ and the range is $[-2^{m},\ 2^{m} - 2^{-n}]$.

- A 16-bit Q0.15 value spans $[-1,\ 1 - 2^{-15}]$.
- Multiplying Q0.15 by Q0.15 gives a product with 30 fractional bits, which is shifted right by 15 to return to Q0.15. Multiplying −1 by −1 overflows, so saturate or exclude that case.
- Uniform rounding adds quantization noise of variance $\Delta^2 / 12$ with $\Delta = 2^{-n}$.

**FIR filter:** $y[n] = \sum_{k=0}^{N-1} h[k]\,x[n-k]$ maps naturally to a DSP cascade in transposed or systolic form. Symmetric coefficients can be folded to halve the multiplier count.

**CORDIC** computes sine, cosine, and vector rotation using only shifts and adds:

$$x_{i+1} = x_i - d_i\,y_i\,2^{-i}$$



$$y_{i+1} = y_i + d_i\,x_i\,2^{-i}$$



$$z_{i+1} = z_i - d_i \arctan(2^{-i})$$

with $d_i = \pm 1$. The accumulated gain $K_n = \prod_{i=0}^{n-1}\sqrt{1 + 2^{-2i}}$ approaches about 1.6468 and is compensated with a constant. A quarter-wave sine table in BRAM, with optional interpolation, is a common alternative.

### Robotics and Automation Applications

| Application | FPGA Contribution |
| --- | --- |
| Motor control | Multi-channel PWM with dead-time, ADC-synchronized current sampling, field-oriented control (FOC) current loops, multi-axis scaling |
| Feedback interfaces | Quadrature, SSI, BiSS-C, EnDat, resolver-to-digital, sin/cos interpolation, Hall decoding |
| Industrial networking | EtherCAT slave controller IP, CAN/CAN FD, time-sensitive networking (TSN), custom serial protocols |
| Vision and perception | MIPI CSI-2 or LVDS capture, image signal processing, stereo matching, feature extraction, CNN inference engines |
| Timing and sensor fusion | Hardware timestamping, multi-camera and IMU trigger synchronization, LiDAR packet processing |
| Safety logic | Safe torque off (STO), watchdogs, dual-channel cross-checking, overcurrent trips |
| Glue and bridging | Level translation control, protocol bridging, large GPIO expansion |

[Inference] Current loops on FPGA-based drives commonly run from tens of kHz into the hundreds of kHz, limited by the ADC, power stage, and device. Verify the achievable rate for your hardware.

#### Example: Quadrature Encoder Decoder

```verilog
module quad_decoder #(parameter W = 32) (
    input  wire                clk,
    input  wire                rst_n,
    input  wire                a_raw,
    input  wire                b_raw,
    output reg  signed [W-1:0] count
);
    // Two-stage synchronizers for asynchronous encoder inputs
    (* ASYNC_REG = "TRUE" *) reg [1:0] a_ff, b_ff;
    always @(posedge clk) begin
        a_ff <= {a_ff[0], a_raw};
        b_ff <= {b_ff[0], b_raw};
    end
    wire a = a_ff[1];
    wire b = b_ff[1];

    reg  [1:0] prev;
    wire [3:0] trans = {prev, a, b};

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            prev  <= 2'b00;
            count <= {W{1'b0}};
        end else begin
            prev <= {a, b};
            case (trans)
                // Gray sequence 00 -> 01 -> 11 -> 10 -> 00 counts up
                4'b0001, 4'b0111, 4'b1110, 4'b1000: count <= count + 1'b1;
                // Reverse sequence counts down
                4'b0010, 4'b1011, 4'b1101, 4'b0100: count <= count - 1'b1;
                default:                            count <= count;  // no change or invalid jump
            endcase
        end
    end
endmodule
```

The direction convention depends on wiring. Each quadrature state must persist for more than a few clock cycles to be sampled reliably. Invalid two-bit jumps are ignored here, and a production design would raise an error flag to detect noise or missed edges.

Velocity from counts over a fixed time window $\Delta t$ is

$$\omega = \frac{2\pi}{N_{cpr}} \cdot \frac{\Delta N}{\Delta t}$$

where $N_{cpr}$ is counts per revolution after 4× decoding. At low speed, period-measurement or M/T methods give better resolution.

#### Example: Center-Aligned PWM with Dead-Time

```verilog
module pwm_halfbridge #(parameter CNT_W = 16) (
    input  wire             clk,
    input  wire             rst_n,
    input  wire             enable,
    input  wire [CNT_W-1:0] period,      // peak count: f_pwm = f_clk / (2*period)
    input  wire [CNT_W-1:0] duty,        // compare value, duty fraction ~ duty/period
    input  wire [CNT_W-1:0] dead_time,   // dead-time cycles minus 1 (see text)
    output reg              high_side,
    output reg              low_side
);
    initial begin high_side = 1'b0; low_side = 1'b0; end  // defined power-up state

    // Up/down triangular counter
    reg [CNT_W-1:0] cnt;
    reg             dir;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin cnt <= 0; dir <= 1'b1; end
        else if (dir) begin
            if (cnt >= period) begin dir <= 1'b0; cnt <= cnt - 1'b1; end
            else                cnt <= cnt + 1'b1;
        end else begin
            if (cnt == 0) begin dir <= 1'b1; cnt <= cnt + 1'b1; end
            else                cnt <= cnt - 1'b1;
        end
    end

    wire raw = (cnt < duty);
    reg             raw_q;
    reg [CNT_W-1:0] dt_cnt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            raw_q <= 1'b0; dt_cnt <= 0; high_side <= 1'b0; low_side <= 1'b0;
        end else if (!enable) begin
            raw_q <= 1'b0; dt_cnt <= 0; high_side <= 1'b0; low_side <= 1'b0;
        end else begin
            raw_q <= raw;
            if (raw != raw_q) begin               // edge: turn both off, start dead-time
                high_side <= 1'b0; low_side <= 1'b0; dt_cnt <= dead_time;
            end else if (dt_cnt != 0) begin       // dead-time in progress
                dt_cnt <= dt_cnt - 1'b1;
                high_side <= 1'b0; low_side <= 1'b0;
            end else begin                        // complementary drive
                high_side <= raw_q;
                low_side  <= ~raw_q;
            end
        end
    end

`ifdef FORMAL
    always @(*) assert (!(high_side && low_side));  // never shoot through
`endif
endmodule
```

- **PWM frequency:** $f_{pwm} = f_{clk} / (2 \cdot period)$. At 100 MHz with `period = 2500`, $f_{pwm} = 20$ kHz.
- **Resolution:** $N_{bits} = \log_2\!\left(\frac{f_{clk}}{2 f_{pwm}}\right)$, which is about 11.3 bits in the example.
- **Dead-time:** the outputs stay low for about `dead_time + 1` clock cycles, so set `dead_time` to $(t_{dead} \cdot f_{clk}) - 1$. For 100 ns at 100 MHz that is 9.
- This logic-level interlock does not replace the gate driver's own shoot-through protection. Hardware protection should remain independent of the FPGA configuration state.

#### Example: Field-Oriented Control Datapath

```mermaid
flowchart LR
    ENC["Encoder Interface (Quadrature / BiSS-C)"] --> POS["Position and Velocity Estimator"]
    ADC["Current ADC (SPI / Sigma-Delta)"] --> XFM["Clarke and Park Transforms"]
    POS --> XFM
    XFM --> PI["PI Current Loops (d, q)"]
    PI --> INV["Inverse Park and SVPWM"]
    INV --> PWM["PWM and Dead-Time"]
    PWM --> GD["Gate Driver and Inverter"]
    GD --> MOT["BLDC / PMSM Motor"]
    MOT --> ENC
    CPU["Processor (Trajectory, Outer Loops, ROS 2)"] -- "AXI4-Lite registers" --> PI
    POS -- "status" --> CPU
    SAFE["Safety Monitor (Overcurrent, Watchdog, STO)"] --> PWM
```

For balanced three-phase currents ($i_a + i_b + i_c = 0$), the amplitude-invariant Clarke transform is

$$\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix} = \begin{bmatrix} 1 & 0 \\ \frac{1}{\sqrt{3}} & \frac{2}{\sqrt{3}} \end{bmatrix} \begin{bmatrix} i_a \\ i_b \end{bmatrix}$$

and the Park transform into the rotor frame is

$$\begin{bmatrix} i_d \\ i_q \end{bmatrix} = \begin{bmatrix} \cos\theta & \sin\theta \\ -\sin\theta & \cos\theta \end{bmatrix} \begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix}$$

where $\theta$ is the electrical rotor angle. The sine and cosine come from a BRAM table or CORDIC, and the two PI loops regulate $i_d$ and $i_q$ in fixed point.

#### Example: HLS Current Controller

```cpp
#include <ap_fixed.h>

// 24 bits total, 8 integer bits, round to nearest, saturate on overflow
typedef ap_fixed<24, 8, AP_RND, AP_SAT> fx_t;

void pi_ctrl(fx_t setpoint, fx_t measurement, fx_t kp, fx_t ki,
             fx_t limit, fx_t &out)
{
#pragma HLS INTERFACE ap_ctrl_none port=return
#pragma HLS INTERFACE ap_none port=setpoint
#pragma HLS INTERFACE ap_none port=measurement
#pragma HLS INTERFACE ap_none port=kp
#pragma HLS INTERFACE ap_none port=ki
#pragma HLS INTERFACE ap_none port=limit
#pragma HLS INTERFACE ap_none port=out
#pragma HLS PIPELINE II=1

    static fx_t integ = 0;

    fx_t err    = setpoint - measurement;
    fx_t unsat  = kp * err + integ;
    fx_t u      = unsat;

    if (u > limit)       u = limit;
    else if (u < -limit) u = -limit;

    // Conditional integration (simple anti-windup): integrate only when unsaturated
    if (u == unsat) integ += ki * err;

    out = u;
}
```

The fixed-point type specifies saturation explicitly, because the default overflow mode wraps. Interface pragma semantics and block-level control options vary by tool version.

### SoC FPGA Integration

```mermaid
flowchart LR
    subgraph PS["Processing System (Hard CPU)"]
        CPU["Arm Cores + Linux / RTOS"]
        DDR["DDR Controller"]
    end
    subgraph PL["Programmable Logic (Fabric)"]
        REG["AXI4-Lite Register Slave"]
        CTRL["Motor Control IP"]
        DMA["AXI DMA"]
        CAM["Camera / Sensor Pipeline"]
    end
    CPU -- "AXI4-Lite (M_AXI)" --> REG
    REG --> CTRL
    CAM -- "AXI4-Stream" --> DMA
    DMA -- "AXI4 (S_AXI_HP)" --> DDR
    CTRL -. "IRQ" .-> CPU
    DMA -. "IRQ" .-> CPU
```

**Partitioning rule of thumb:** put hard-real-time, high-rate, or highly parallel work (current loops, PWM, sensor timestamping, image pipelines) in the fabric, and put planning, communication stacks, and ROS 2 nodes on the CPU.

#### AXI Protocol Family

The **Advanced eXtensible Interface (AXI)** is the standard on-chip bus for AMD SoC FPGAs and is widely used in IP elsewhere.

- **AXI4-Lite:** simple memory-mapped control and status registers, no bursts.
- **AXI4 (full):** memory-mapped with bursts, for DMA and memory access.
- **AXI4-Stream:** unidirectional streaming (`TDATA`, `TVALID`, `TREADY`, `TLAST`, `TKEEP`, `TUSER`), for video and sample data.
- Memory-mapped AXI has five channels: write address (AW), write data (W), write response (B), read address (AR), and read data (R).
- A transfer occurs on a clock edge when both `VALID` and `READY` are high. A source must not wait for `READY` before asserting `VALID`, and must hold its data stable once `VALID` is raised, until accepted.

#### Register Map Example

| Offset | Name | Access | Description |
| --- | --- | --- | --- |
| 0x00 | CTRL | RW | bit 0 enable, bit 1 fault clear |
| 0x04 | STATUS | RO | bit 0 fault, bit 1 ready |
| 0x08 | DUTY_A | RW | PWM compare value |
| 0x0C | ENC_COUNT | RO | Signed encoder counter |
| 0x10 | IQ_REF | RW | Current reference (fixed-point) |
| 0x14 | VERSION | RO | Hardware build identifier |

A version register lets software check that it matches the loaded bitstream.

#### Linux Access via UIO

Example device tree node for a Linux Userspace I/O (UIO) binding. The addresses and interrupt specifiers are placeholders:

```dts
motor_ctrl@43c00000 {
    compatible = "generic-uio";
    reg = <0x43c00000 0x1000>;
    interrupt-parent = <&intc>;
    interrupts = <0 29 4>;
};
```

The generic UIO driver typically also needs the kernel parameter `uio_pdrv_genirq.of_id=generic-uio`. User-space access:

```c
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <sys/mman.h>
#include <unistd.h>

#define MAP_SIZE 0x1000u

int main(void) {
    int fd = open("/dev/uio0", O_RDWR | O_SYNC);
    if (fd < 0) { perror("open"); return 1; }

    volatile uint32_t *regs = mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE,
                                   MAP_SHARED, fd, 0);
    if (regs == MAP_FAILED) { perror("mmap"); return 1; }

    regs[0x00 / 4] = 0x1;                                   // CTRL.enable
    printf("encoder count = %d\n", (int32_t)regs[0x0C / 4]); // ENC_COUNT

    munmap((void *)regs, MAP_SIZE);
    close(fd);
    return 0;
}
```

Production systems usually use a proper kernel driver or a vendor-supported framework rather than raw register access.

#### Soft Processors

Devices without hard CPUs can instantiate **soft processors** in the fabric for housekeeping, protocol stacks, and configuration: MicroBlaze (AMD), Nios II and Nios V (Altera, the latter RISC-V), and open RISC-V cores such as VexRiscv, PicoRV32, Ibex, and NEORV32. Soft cores run far slower than hard CPUs, but they live in the same timing domain as the logic they manage.

#### ROS 2 Integration

A typical pattern has a ROS 2 node on the CPU read and write the AXI register block or a DMA buffer, publishing sensor data and subscribing to command topics, while hardware handles timing-critical loops. The ROS 2 Hardware Acceleration Working Group documents approaches for offloading computation to FPGAs.

### Partial Reconfiguration

**Partial reconfiguration (PR)** loads a new bitstream into part of the fabric while the rest keeps running. AMD calls this **Dynamic Function eXchange (DFX)**, and Altera offers an equivalent capability.

- The **static region** stays active. **Reconfigurable partitions** hold interchangeable **reconfigurable modules** (for example different perception accelerators).
- Partitions are floorplanned as fixed regions, with **decoupling** logic on their interfaces to isolate outputs during reconfiguration.
- Partial bitstreams are loaded through the vendor's configuration port (ICAP, PCAP, or SelectMAP).
- Reconfiguration time scales with bitstream size: $t_{reconf} \approx S_{bitstream} / B_{config}$. For illustration, 1 MB at an effective 100 MB/s is about 10 ms.

In robotics, PR can swap vision accelerators by task or fit more functions on a smaller device, at the cost of floorplanning complexity and added verification.

### Verification and Debug

**Simulation tools:** Vivado xsim, Questa/ModelSim, VCS, Xcelium (commercial); Verilator, Icarus Verilog, and GHDL (open source), with GTKWave for waveforms.

**Example**: self-checking-style testbench for the quadrature decoder

```systemverilog
`timescale 1ns/1ps
module tb_quad_decoder;
    logic clk = 0, rst_n = 0, a = 0, b = 0;
    logic signed [31:0] count;

    quad_decoder dut (.clk(clk), .rst_n(rst_n), .a_raw(a), .b_raw(b), .count(count));

    always #5 clk = ~clk;   // 100 MHz

    task automatic step(input logic na, input logic nb);
        a = na; b = nb;
        repeat (8) @(posedge clk);
    endtask

    initial begin
        repeat (4) @(posedge clk);
        rst_n = 1;
        // Forward: 00 -> 01 -> 11 -> 10 -> 00 (four counts)
        step(0,1); step(1,1); step(1,0); step(0,0);
        $display("after fwd cycle: count = %0d", count);
        // Reverse: 00 -> 10 -> 11 -> 01 -> 00
        step(1,0); step(1,1); step(0,1); step(0,0);
        $display("after rev cycle: count = %0d", count);
        $finish;
    end
endmodule
```

**Output** (expected, illustrative)

```text
after fwd cycle: count = 4
after rev cycle: count = 0
```

**Example**: Python testbench with cocotb

```python
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


@cocotb.test()
async def forward_cycle_counts_four(dut):
    # Newer cocotb releases rename "units" to "unit"; check your installed version
    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())
    dut.rst_n.value = 0
    dut.a_raw.value = 0
    dut.b_raw.value = 0
    await ClockCycles(dut.clk, 4)
    dut.rst_n.value = 1

    for a, b in [(0, 1), (1, 1), (1, 0), (0, 0)]:
        dut.a_raw.value = a
        dut.b_raw.value = b
        await ClockCycles(dut.clk, 8)

    assert int(dut.count.value) == 4
```

**Formal verification** with SymbiYosys can prove safety invariants such as "both PWM outputs are never high at once" (the `assert` inside `ifdef FORMAL` above):

```text
[options]
mode prove
depth 40

[engines]
smtbmc

[script]
read -formal pwm_halfbridge.v
prep -top pwm_halfbridge

[files]
pwm_halfbridge.v
```

**On-chip debug:** integrated logic analyzers (AMD ILA, Altera Signal Tap, Lattice Reveal) and virtual I/O capture or drive internal signals over JTAG. They consume BRAM and can affect timing, so budget for them.

**Hardware-in-the-loop (HIL):** connect the controller to a real-time plant model (commercial HIL systems, or a model running in a second FPGA) to exercise fault and edge cases that are unsafe to test on a real robot.

### Performance, Power, and Thermal

$$P_{total} = P_{static} + P_{dynamic}, \qquad P_{dynamic} \approx \alpha\,C\,V^2 f$$

where $\alpha$ is the switching activity factor, $C$ the switched capacitance, $V$ the supply voltage, and $f$ the clock frequency. Reduce dynamic power with lower clock rates, clock enables, and fewer toggling signals. Junction temperature follows

$$T_j = T_a + \theta_{JA}\,P$$

where $T_a$ is ambient temperature and $\theta_{JA}$ the junction-to-ambient thermal resistance. Use vendor power estimators (and `report_power` after routing) with realistic activity and toggle rates.

| Attribute | MCU | Embedded CPU (MPU) | GPU | FPGA | ASIC |
| --- | --- | --- | --- | --- | --- |
| Execution model | Sequential instructions | Sequential, multi-core | Massively parallel SIMT | Spatial dataflow | Fixed spatial |
| Latency determinism | Good (bare-metal) | Weak under general-purpose OS | Moderate | Excellent | Excellent |
| Parallelism | Low | Moderate | Very high (regular workloads) | High, custom | High, custom |
| Development effort | Low | Low to moderate | Moderate | High | Very high |
| Volume economics | Low unit cost | Low unit cost | Moderate | Moderate unit cost, low NRE | High NRE, low unit cost at scale |
| Reconfigurability | Software only | Software only | Software only | Hardware and software | None |

This table is a qualitative generalization, and real results depend on the specific device and workload.

### Reliability and Functional Safety

- **Configuration upsets:** SRAM-based devices can suffer single-event upsets (SEUs) in configuration memory. Mitigations include configuration scrubbing (for example AMD's Soft Error Mitigation IP), ECC on BRAM, triple modular redundancy (TMR) for critical logic, and watchdog-driven safe states.
- **I/O state during configuration:** pins are typically tri-stated (sometimes with weak pull-ups) until configuration completes. Use external pull-downs or hold circuits so gate drivers, brakes, and relays stay in a safe state during power-up and reconfiguration.
- **Power sequencing:** follow the vendor's rail-sequencing and ramp requirements for core, auxiliary, and I/O supplies.
- **Fault response:** define what the system does if configuration fails, a clock is lost, or a PLL unlocks. Gating outputs on a clock-locked signal is common.
- **Standards:** relevant frameworks for robotics and drives include IEC 61508 (functional safety), ISO 13849-1 (machinery safety controls), and IEC 61800-5-2 (safe drive functions). Some vendors publish safety documentation or certified flows for specific families, so verify for your device.

### Security and Bitstream Protection

- SRAM-based FPGAs load a bitstream at each power-up, so an external flash image can be copied unless protected. Many families support bitstream encryption (for example AES-based) and authentication, with device-dependent key storage and algorithms.
- Secure boot chains in SoC FPGAs can authenticate the first-stage bootloader, bitstream, and OS images.
- Disable or protect debug ports (JTAG) in production where the threat model requires it.
- Use **golden-image fallback** and **A/B images** (for example AMD multiboot/fallback, Altera remote system update) so a failed field update does not brick a robot.
- Track IP provenance and licensing for third-party cores.

### Selection Criteria and Design Checklist

**Device selection factors**

- Logic, BRAM, and DSP capacity with headroom (ideally well below full utilization).
- I/O count, voltage standards, and differential or SERDES needs for sensors and cameras.
- Hard CPU requirement (SoC FPGA) versus fabric-only, plus soft-core options.
- Power, thermal budget, package and PCB complexity (BGA layer count, DDR routing).
- Tool cost, available free tool editions, and vendor IP ecosystem.
- Long-term availability, lifecycle status, and system-on-module (SoM) availability.
- Safety and security features needed for the target application.

**Checklist**

1. Define clock domains and document every CDC crossing.
2. Write complete timing constraints and review unconstrained-path reports.
3. Verify power-up and fault behavior of all outputs, including during configuration.
4. Add a version register and readable status or fault flags.
5. Simulate corner cases (reset mid-operation, invalid inputs, FIFO full and empty).
6. Close timing with margin, and check utilization and congestion.
7. Define the field update and recovery procedure.

### Common Pitfalls

- Unsynchronized asynchronous inputs, or multi-bit buses crossing domains without proper CDC structures.
- Unconstrained I/O or clocks that let STA pass without really checking timing.
- Gated or derived clocks instead of clock enables.
- Unintended latches from incomplete combinational assignments.
- Simulation and synthesis mismatches (blocking vs non-blocking misuse, uninitialized X values).
- Resetting every register asynchronously, which wastes routing and hurts timing.
- [Inference] Very high utilization, commonly cited as above roughly 80 percent depending on the device, often causes routing congestion and difficult timing closure.
- Floating or weakly controlled outputs during configuration.
- AXI handshake deadlocks from waiting on `READY` before asserting `VALID`, or from changing data while `VALID` is high.
- Debug cores added late that perturb timing or use scarce BRAM.

**Conclusion**

FPGAs and programmable logic give robotics and automation systems deterministic, parallel, reconfigurable hardware: custom I/O timing, tightly bounded control latency, and high-throughput sensor pipelines that processors struggle to guarantee. Using them well means understanding the fabric (LUTs, routing, BRAM, DSP), following synchronous design and CDC discipline, closing timing against correct constraints, and partitioning work sensibly between fabric and CPU. Safe configuration-time behavior, verification, and secure update procedures matter as much as the datapath.

**Related Topics**

- Hardware description language coding styles (Verilog, SystemVerilog, VHDL)
- High-level synthesis optimization (pipelining, unrolling, dataflow)
- AXI interconnect design and DMA architectures
- Clock domain crossing verification and static timing constraint writing
- Field-oriented control and space-vector modulation implementation
- EtherCAT, TSN, and real-time fieldbus IP integration
- Vision pipelines and neural-network accelerators on adaptive SoCs
- Partial reconfiguration (DFX) floorplanning
- Soft-error mitigation, TMR, and functional safety certification flows
- Open-source FPGA toolchains (Yosys, nextpnr, LiteX) and RISC-V soft cores
- ROS 2 hardware acceleration and FPGA-CPU co-design