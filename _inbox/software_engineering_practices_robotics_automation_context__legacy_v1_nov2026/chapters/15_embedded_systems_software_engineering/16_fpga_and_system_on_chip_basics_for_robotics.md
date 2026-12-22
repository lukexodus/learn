## FPGA and System on Chip Basics for Robotics


### Overview

Robotic platforms combine sensing, perception, control, and actuation under tight latency, power, and cost budgets. General-purpose CPUs handle flexible, sequential software well, while **Field-Programmable Gate Arrays (FPGAs)** and **Systems on Chip (SoCs)** provide deterministic timing, massive parallelism, and tight hardware integration. This reference covers the fundamentals of both technologies, how they are combined in **FPGA SoCs** (also called SoC FPGAs), and how they are used in robotics for motor control, sensor interfacing, vision pipelines, and hardware acceleration.

**Key Points**

- An **FPGA** is a reconfigurable integrated circuit whose logic and interconnect are defined by a configuration bitstream rather than by fixed silicon.
- A **SoC** integrates processors, memory controllers, peripherals, and interconnect on a single die. A **SoC FPGA** (for example AMD/Xilinx Zynq and Zynq UltraScale+, Intel Agilex/Cyclone V SoC, Microchip PolarFire SoC) adds programmable logic next to hard processor cores.
- FPGAs excel at deterministic, low-latency, highly parallel tasks: PWM generation, encoder decoding, field-oriented control, camera pipelines, and custom protocols.
- CPUs excel at flexible, high-level logic: planning, ROS 2 nodes, networking, and user interfaces.
- The dominant robotics pattern is a **hybrid split**: hard real-time and data-parallel work in programmable logic, high-level software on the processor system.

### FPGA Fundamentals

#### Internal Building Blocks

| Resource | Function | Robotics use |
| --- | --- | --- |
| **LUT (Look-Up Table)** | Small truth-table memory implementing any Boolean function of $k$ inputs (typically 4 to 6) | Combinational logic, state machines |
| **Flip-flop (register)** | Stores one bit, clocked | Pipelines, counters, state |
| **Slice / Logic element / ALM** | Vendor-specific grouping of LUTs, flip-flops, carry chains | Basic unit of area estimation |
| **Block RAM (BRAM)** | Dedicated on-chip memory blocks | Line buffers, FIFOs, lookup tables (sine tables for FOC) |
| **DSP slice** | Hard multiply-accumulate unit | PID loops, filters, matrix operations, convolutions |
| **Clock management (MMCM/PLL)** | Clock synthesis, phase shifting | Generating PWM and sensor clocks |
| **I/O blocks (IOB)** | Configurable pins with standards (LVCMOS, LVDS) and serializers | Camera LVDS/MIPI receivers, encoders, ADCs |
| **Routing fabric** | Programmable interconnect | Determines timing closure |
| **Hard IP** | Transceivers, PCIe, Ethernet MAC, memory controllers | High-speed links |

#### Why FPGAs Are Deterministic

A CPU running an OS shares resources among tasks, and interrupts, caches, and scheduling introduce timing jitter. In an FPGA, each logic function occupies its own physical resources and runs concurrently on every clock edge. If a design meets timing, its latency in clock cycles is fixed. A PWM generator or encoder counter therefore behaves identically regardless of what else the system is doing.

#### Volatility and Configuration

Most FPGAs (SRAM-based) lose configuration at power-down and load a bitstream at boot from external flash or, in SoC FPGAs, from the processor. Flash-based devices (for example Microchip PolarFire and IGLOO families) retain configuration and start instantly, which matters for safety-critical or radiation-tolerant designs. **Partial reconfiguration** allows part of the fabric to be replaced at runtime while the rest keeps running, although support and tooling vary by vendor and device family.

### SoC Fundamentals

A SoC combines these elements on one chip:

- **Processing cores**: application cores (for example Arm Cortex-A) running Linux, and real-time cores (Arm Cortex-R or Cortex-M) running an RTOS or bare-metal code.
- **Memory subsystem**: on-chip SRAM, caches, and external DRAM controllers.
- **Interconnect**: a bus fabric such as Arm **AMBA** (AXI, AHB, APB) connecting masters and slaves.
- **Peripherals**: UART, SPI, I2C, CAN, Ethernet, USB, GPIO, ADC, timers.
- **Accelerators**: GPU, NPU, DSP, video codecs, or programmable logic.

**Microcontroller (MCU) vs. SoC vs. FPGA vs. SoC FPGA**

| Feature | MCU | Application SoC | FPGA | SoC FPGA |
| --- | --- | --- | --- | --- |
| Typical OS | Bare metal / RTOS | Linux / Android | None (hardware) | Linux + RTOS + hardware |
| Timing determinism | Good | Poor to moderate | Excellent | Excellent in fabric |
| Parallelism | Low | Moderate (cores, GPU) | Very high, custom | Very high, custom |
| Development effort | Low | Low to moderate | High | Highest |
| Power (relative) | Lowest | Moderate | Moderate | Moderate |
| Flexibility after tape-out | Firmware only | Software only | Full hardware redefinition | Both |
| Typical robotics role | Motor and sensor nodes | Perception, planning | Custom I/O, accelerators | Integrated controller |

### SoC FPGA Architecture

In a SoC FPGA, the **Processing System (PS)** contains the hard processor cores, memory controller, and peripherals, while the **Programmable Logic (PL)** contains the FPGA fabric. They are joined by AXI ports.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img">
<title>SoC FPGA Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold">SoC FPGA Architecture (svg_diagram)</text>
<rect x="20" y="45" width="330" height="290" rx="8" fill="#eef6ff" stroke="#2b6cb0" stroke-width="2" />
<text x="185" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Processing System (PS)</text>
<rect x="40" y="80" width="140" height="40" fill="#ffffff" stroke="#2b6cb0" />
<text x="110" y="105" text-anchor="middle" font-family="sans-serif" font-size="12">Application cores (Linux)</text>
<rect x="195" y="80" width="140" height="40" fill="#ffffff" stroke="#2b6cb0" />
<text x="265" y="105" text-anchor="middle" font-family="sans-serif" font-size="12">Real-time cores (RTOS)</text>
<rect x="40" y="135" width="295" height="35" fill="#ffffff" stroke="#2b6cb0" />
<text x="187" y="157" text-anchor="middle" font-family="sans-serif" font-size="12">Caches and interconnect (AMBA/AXI)</text>
<rect x="40" y="185" width="140" height="40" fill="#ffffff" stroke="#2b6cb0" />
<text x="110" y="210" text-anchor="middle" font-family="sans-serif" font-size="12">DDR controller</text>
<rect x="195" y="185" width="140" height="40" fill="#ffffff" stroke="#2b6cb0" />
<text x="265" y="210" text-anchor="middle" font-family="sans-serif" font-size="12">UART / SPI / CAN / ETH</text>
<rect x="40" y="240" width="295" height="35" fill="#ffffff" stroke="#2b6cb0" />
<text x="187" y="262" text-anchor="middle" font-family="sans-serif" font-size="12">AXI master and slave ports to PL</text>
<rect x="430" y="45" width="330" height="290" rx="8" fill="#f0fff4" stroke="#2f855a" stroke-width="2" />
<text x="595" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Programmable Logic (PL)</text>
<rect x="450" y="80" width="140" height="40" fill="#ffffff" stroke="#2f855a" />
<text x="520" y="105" text-anchor="middle" font-family="sans-serif" font-size="12">PWM / FOC / Encoder IP</text>
<rect x="605" y="80" width="140" height="40" fill="#ffffff" stroke="#2f855a" />
<text x="675" y="105" text-anchor="middle" font-family="sans-serif" font-size="12">Vision pipeline IP</text>
<rect x="450" y="135" width="295" height="35" fill="#ffffff" stroke="#2f855a" />
<text x="597" y="157" text-anchor="middle" font-family="sans-serif" font-size="12">AXI interconnect (AXI4-Lite / AXI4 / AXI-Stream)</text>
<rect x="450" y="185" width="140" height="40" fill="#ffffff" stroke="#2f855a" />
<text x="520" y="210" text-anchor="middle" font-family="sans-serif" font-size="12">BRAM / DSP slices</text>
<rect x="605" y="185" width="140" height="40" fill="#ffffff" stroke="#2f855a" />
<text x="675" y="210" text-anchor="middle" font-family="sans-serif" font-size="12">Custom accelerator</text>
<rect x="450" y="240" width="295" height="35" fill="#ffffff" stroke="#2f855a" />
<text x="597" y="262" text-anchor="middle" font-family="sans-serif" font-size="12">I/O: motor drivers, encoders, cameras, ADCs</text>
<line x1="350" y1="257" x2="430" y2="257" stroke="#333" stroke-width="2" />
<text x="390" y="247" text-anchor="middle" font-family="sans-serif" font-size="10">AXI</text>
<text x="390" y="360" text-anchor="middle" font-family="sans-serif" font-size="11">The PS runs software; the PL implements deterministic hardware; AXI links them</text>
</svg>

#### AXI Protocol Family

**AXI (Advanced eXtensible Interface)** is the standard on-chip interconnect from Arm AMBA.

| Variant | Purpose | Typical use |
| --- | --- | --- |
| **AXI4-Lite** | Simple memory-mapped, single-beat register access | Control/status registers for IP cores |
| **AXI4 (full)** | Memory-mapped with burst transfers | DMA to DDR, high-bandwidth data |
| **AXI4-Stream** | Unidirectional streaming without addresses | Video pixels, ADC samples, filter chains |

AXI uses five independent channels (read address, read data, write address, write data, write response), each using a **VALID/READY handshake**: a transfer occurs on a clock edge where both VALID and READY are high.

#### PS-PL Communication Methods

- **Memory-mapped registers (AXI4-Lite)**: software writes configuration such as PWM period and reads status such as encoder count. Latency is on the order of hundreds of nanoseconds to microseconds [Inference], depending on device and interconnect load.
- **DMA (AXI DMA, scatter-gather)**: moves bulk data between DDR and AXI-Stream in PL without CPU involvement, used for camera frames and LiDAR data.
- **Shared memory**: PL and PS access the same DDR region, requiring attention to cache coherency (coherent ports such as ACP or cache maintenance operations).
- **Interrupts**: PL signals events (end of frame, fault) to the PS through dedicated interrupt lines.

### Hardware Description Languages and Design Flow

#### HDL Options

| Approach | Description | Trade-off |
| --- | --- | --- |
| **VHDL / Verilog / SystemVerilog** | Register-transfer level (RTL) description | Maximum control, steepest learning curve |
| **High-Level Synthesis (HLS)** | C/C++ compiled to hardware (for example Vitis HLS, Intel HLS Compiler) | Faster development, less predictable resource use |
| **Block-design / IP integrator** | Graphical connection of prebuilt IP cores | Fast integration, limited custom logic |
| **Python-based HDLs** (Amaranth, MyHDL, Migen/LiteX) | Hardware described in Python | Modern tooling, smaller ecosystem |
| **Chisel / SpinalHDL** | Scala-embedded generators | Powerful parameterization, requires Scala knowledge |

#### Typical Toolchain

```mermaid
flowchart TD
    A[Requirements and partitioning] --> B[RTL / HLS design]
    B --> C[Simulation and verification]
    C --> D[Synthesis]
    D --> E[Implementation: place and route]
    E --> F[Timing closure check]
    F -->|fails| B
    F -->|passes| G[Bitstream generation]
    G --> H[Export hardware description]
    H --> I[Software: Linux / RTOS / bare metal]
    I --> J[Hardware-in-the-loop test on robot]
```

**Stages explained**

1. **Synthesis**: translates RTL into a netlist of LUTs, flip-flops, and hard blocks.
2. **Place and route**: assigns netlist elements to physical locations and routes signals.
3. **Static timing analysis (STA)**: verifies every path meets setup and hold constraints at the target clock. Designs failing timing must be revised or the clock reduced.
4. **Bitstream generation**: produces the configuration file loaded into the device.

Common vendor tools include AMD Vivado and Vitis, Intel Quartus Prime, Microchip Libero SoC, and open-source flows such as Yosys with nextpnr for supported devices [Unverified: device and feature coverage varies by release].

### Digital Design Concepts Essential for Robotics

#### Synchronous Design and Clock Domains

Reliable FPGA design uses a **synchronous** style: registers update on a common clock edge. Signals crossing between unrelated clock domains (for example a camera pixel clock into a 100 MHz control clock) risk **metastability**, so they need synchronizers or asynchronous FIFOs.

**Example: Two-Flop Synchronizer (VHDL)**

```vhdl
library ieee;
use ieee.std_logic_1164.all;

entity sync_2ff is
  port (
    clk      : in  std_logic;
    async_in : in  std_logic;
    sync_out : out std_logic
  );
end entity;

architecture rtl of sync_2ff is
  signal meta, stable : std_logic := '0';
  attribute ASYNC_REG : string;
  attribute ASYNC_REG of meta   : signal is "TRUE";
  attribute ASYNC_REG of stable : signal is "TRUE";
begin
  process (clk)
  begin
    if rising_edge(clk) then
      meta   <= async_in;
      stable <= meta;
    end if;
  end process;
  sync_out <= stable;
end architecture;
```

The `ASYNC_REG` attribute is AMD/Xilinx specific and tells the tools to place the two registers close together. Other vendors use different attributes.

#### Fixed-Point Arithmetic

FPGAs implement integer arithmetic efficiently in DSP slices, while floating point consumes far more logic unless dedicated floating-point hard blocks exist. Control algorithms are therefore usually implemented in **fixed-point** with the Q-format notation $Qm.n$: $m$ integer bits and $n$ fractional bits.

$$x_{\text{real}} = \frac{x_{\text{int}}}{2^{n}}$$

Multiplying two Q1.15 numbers gives a Q2.30 result, so designs must track bit growth and then truncate or round back to the working format, with saturation to prevent overflow wrap-around.

#### Pipelining

Splitting a long combinational path into stages separated by registers raises the maximum clock frequency at the cost of extra latency in cycles. Throughput becomes one result per clock after the pipeline fills.

$$f_{\max} \approx \frac{1}{t_{\text{clk-to-q}} + t_{\text{logic}} + t_{\text{routing}} + t_{\text{setup}}}$$

#### Finite State Machines

Control sequencing (for example an SPI transaction or a motor fault handler) is typically written as an FSM.

```vhdl
type state_t is (IDLE, LOAD, SHIFT, DONE);
signal state : state_t := IDLE;

process (clk)
begin
  if rising_edge(clk) then
    if rst = '1' then
      state <= IDLE;
    else
      case state is
        when IDLE  => if start = '1' then state <= LOAD; end if;
        when LOAD  => state <= SHIFT;
        when SHIFT => if bit_cnt = 0 then state <= DONE; end if;
        when DONE  => state <= IDLE;
      end case;
    end if;
  end if;
end process;
```

### Robotics Application 1: Motor Control

Motor drivers require precisely timed PWM and fast current loops. A brushless DC (BLDC) or PMSM motor commonly uses **Field-Oriented Control (FOC)**, which runs current control at 10 to 50 kHz or more.

**FOC signal chain**

1. Sample phase currents with an ADC synchronized to the PWM.
2. **Clarke transform**: three-phase $(i_a, i_b, i_c)$ to stationary two-axis $(i_\alpha, i_\beta)$.
3. **Park transform**: rotate into the rotor frame $(i_d, i_q)$ using the electrical angle $\theta$.
4. **PI controllers** regulate $i_d$ (usually to zero) and $i_q$ (torque).
5. **Inverse Park** and **space-vector modulation** produce PWM duty cycles.

$$i_\alpha = i_a,\quad i_\beta = \frac{i_a + 2 i_b}{\sqrt{3}}$$



$$\begin{bmatrix} i_d \\ i_q \end{bmatrix} = \begin{bmatrix} \cos\theta & \sin\theta \\ -\sin\theta & \cos\theta \end{bmatrix} \begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix}$$

FPGA advantages here include cycle-exact ADC-to-PWM synchronization, **many motor channels in parallel** (a hexapod or humanoid with 20 or more joints can have one FOC engine per joint with no additional CPU load), and hardware dead-time insertion and fault shutdown.

**Example: PWM Generator with Dead Time (Verilog)**

```verilog
module pwm_deadtime #(
    parameter W = 16
)(
    input  wire         clk,
    input  wire         rst,
    input  wire [W-1:0] period,      // counter top value
    input  wire [W-1:0] duty,        // compare value
    input  wire [7:0]   dead_time,   // clock cycles
    input  wire         enable,
    output reg          high_side,
    output reg          low_side
);
    reg [W-1:0] cnt;

    always @(posedge clk) begin
        if (rst || !enable) begin
            cnt       <= 0;
            high_side <= 1'b0;
            low_side  <= 1'b0;
        end else begin
            cnt <= (cnt >= period) ? {W{1'b0}} : cnt + 1'b1;

            // High side on while counter < duty - dead_time
            high_side <= (cnt + dead_time) < duty;
            // Low side on after counter > duty + dead_time
            low_side  <= (cnt > duty + dead_time);
        end
    end
endmodule
```

Both outputs are never asserted simultaneously, preventing shoot-through in the half-bridge. A real design should also add a hardware fault input that forces both outputs low within one clock, and should be validated against the gate driver's requirements.

**Example: Quadrature Encoder Decoder (Verilog)**

```verilog
module quad_decoder (
    input  wire        clk,
    input  wire        rst,
    input  wire        a_raw,
    input  wire        b_raw,
    output reg signed [31:0] position
);
    // Synchronize inputs
    reg [1:0] a_s, b_s;
    always @(posedge clk) begin
        a_s <= {a_s[0], a_raw};
        b_s <= {b_s[0], b_raw};
    end

    reg [1:0] prev;
    wire [1:0] curr = {a_s[1], b_s[1]};

    always @(posedge clk) begin
        if (rst) begin
            position <= 0;
            prev     <= curr;
        end else begin
            prev <= curr;
            case ({prev, curr})
                4'b0001, 4'b0111, 4'b1110, 4'b1000: position <= position + 1;
                4'b0010, 4'b1011, 4'b1101, 4'b0100: position <= position - 1;
                default: ; // no change or invalid transition
            endcase
        end
    end
endmodule
```

Hardware decoding counts every edge at the full clock rate (4x resolution), which avoids the missed counts that occur when a CPU interrupt handler cannot keep up at high shaft speeds.

### Robotics Application 2: Sensor Interfacing and Fusion

- **Custom or high-rate buses**: SPI at tens of MHz for IMUs, LVDS for camera sensors, MIPI CSI-2 (with a receiver IP), SSI/BiSS-C for absolute encoders, EtherCAT or CAN FD controllers.
- **Precise timestamping**: the fabric can latch a free-running counter on each sensor's data-ready or trigger edge, giving nanosecond-scale timestamps free from OS jitter.
- **Hardware triggering and synchronization**: a single PL module can trigger cameras, IMU sampling, and LiDAR from a common clock, which improves sensor fusion quality.

**Example: Timestamp Capture (Verilog)**

```verilog
module ts_capture (
    input  wire        clk,
    input  wire        rst,
    input  wire        sensor_drdy,     // data-ready from IMU (already synchronized)
    output reg  [63:0] timestamp,
    output reg         ts_valid
);
    reg [63:0] free_run;
    reg        drdy_d;

    always @(posedge clk) begin
        if (rst) begin
            free_run <= 0;
            drdy_d   <= 0;
            ts_valid <= 0;
        end else begin
            free_run <= free_run + 1'b1;
            drdy_d   <= sensor_drdy;
            ts_valid <= 1'b0;
            if (sensor_drdy && !drdy_d) begin  // rising edge
                timestamp <= free_run;
                ts_valid  <= 1'b1;
            end
        end
    end
endmodule
```

### Robotics Application 3: Vision and Perception Acceleration

Image processing maps naturally to **streaming pipelines**: pixels flow through a chain of stages using line buffers built from BRAM, with one output pixel per clock.

Typical accelerated operations:

- Debayering, white balance, gamma, lens distortion correction (rectification)
- 2D convolution, Gaussian blur, Sobel edges
- Feature detection (FAST, Harris) and stereo block matching for depth
- Optical flow and visual odometry front-ends
- Neural network inference (for example AMD DPU, or frameworks such as FINN and hls4ml for quantized networks)

**Example: 3x3 Convolution with HLS (C++)**

```cpp
#include <ap_int.h>
#include <hls_stream.h>

typedef ap_uint<8>  pix_t;
typedef ap_int<16>  coef_t;
typedef ap_int<32>  acc_t;

void conv3x3(hls::stream<pix_t> &in, hls::stream<pix_t> &out,
             const coef_t k[3][3], int rows, int cols)
{
#pragma HLS INTERFACE axis port=in
#pragma HLS INTERFACE axis port=out
#pragma HLS INTERFACE s_axilite port=k
#pragma HLS INTERFACE s_axilite port=rows
#pragma HLS INTERFACE s_axilite port=cols
#pragma HLS INTERFACE s_axilite port=return

    static pix_t line_buf[2][1920];
#pragma HLS ARRAY_PARTITION variable=line_buf complete dim=1
    pix_t window[3][3];
#pragma HLS ARRAY_PARTITION variable=window complete dim=0

    for (int r = 0; r < rows; r++) {
        for (int c = 0; c < cols; c++) {
#pragma HLS PIPELINE II=1
            pix_t px = in.read();

            // Shift window left
            for (int i = 0; i < 3; i++) {
                window[i][0] = window[i][1];
                window[i][1] = window[i][2];
            }
            window[0][2] = line_buf[0][c];
            window[1][2] = line_buf[1][c];
            window[2][2] = px;

            // Update line buffers
            line_buf[0][c] = line_buf[1][c];
            line_buf[1][c] = px;

            // Multiply-accumulate
            acc_t acc = 0;
            for (int i = 0; i < 3; i++)
                for (int j = 0; j < 3; j++)
                    acc += window[i][j] * k[i][j];

            // Clamp to 8 bits
            if (acc < 0)   acc = 0;
            if (acc > 255) acc = 255;
            if (r >= 2 && c >= 2) out.write((pix_t) acc);
        }
    }
}
```

Border handling is simplified in this sketch: it drops the first two rows and columns rather than padding. `#pragma HLS PIPELINE II=1` requests one new pixel per clock, though whether the tool achieves an initiation interval of 1 depends on the tool version and the design.

**Latency comparison [Inference]**: a streaming FPGA pipeline processes pixels as they arrive, so glass-to-result latency can be a few lines of the image rather than a full frame plus transfer and processing time, which is typical of a CPU or GPU pipeline that waits for a complete frame. Actual numbers depend heavily on the design.

### Software Side of a SoC FPGA

#### Software Deployment Options

| Option | Description | Suitable for |
| --- | --- | --- |
| **Bare metal** | Single application, no OS | Minimal boot time, simple control |
| **RTOS** (FreeRTOS, Zephyr) | Deterministic tasks on a real-time core | Supervisory control, safety monitor |
| **Embedded Linux** (PetaLinux, Yocto, Buildroot) | Full OS with drivers and networking | ROS 2, perception, user interfaces |
| **AMP (Asymmetric Multiprocessing)** | Linux on application cores, RTOS on real-time cores, communicating via OpenAMP/RPMsg | Mixed-criticality robots |

#### Accessing PL Registers from Linux

Options range from quick prototyping to production quality:

- **`/dev/mem` with `mmap`**: quick but unsafe and often disabled in production kernels.
- **UIO (Userspace I/O)**: exposes a device's registers and interrupt to user space through `/dev/uioX`.
- **Kernel driver** with a device-tree entry: the recommended path for production, integrating with Linux subsystems such as IIO, PWM, or V4L2.

**Example: Register Access via UIO (C)**

```c
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <sys/mman.h>
#include <unistd.h>

#define REG_PERIOD  0x00
#define REG_DUTY    0x04
#define REG_ENABLE  0x08

int main(void)
{
    int fd = open("/dev/uio0", O_RDWR | O_SYNC);
    if (fd < 0) { perror("open"); return 1; }

    volatile uint32_t *regs = mmap(NULL, 0x1000, PROT_READ | PROT_WRITE,
                                   MAP_SHARED, fd, 0);
    if (regs == MAP_FAILED) { perror("mmap"); close(fd); return 1; }

    regs[REG_PERIOD / 4] = 5000;   // e.g. 20 kHz at a 100 MHz clock
    regs[REG_DUTY   / 4] = 2500;   // 50 percent
    regs[REG_ENABLE / 4] = 1;

    munmap((void *) regs, 0x1000);
    close(fd);
    return 0;
}
```

The PWM period value follows from $N = f_{\text{clk}} / f_{\text{pwm}}$, so $100\,\text{MHz} / 20\,\text{kHz} = 5000$ counts.

#### Device Tree Entry (Illustrative)

```dts
pwm_ctrl@a0000000 {
    compatible = "generic-uio";
    reg = <0x0 0xa0000000 0x0 0x1000>;
    interrupt-parent = <&gic>;
    interrupts = <0 89 4>;
};
```

Address, interrupt number, and compatible string depend on the specific device and the block design, and the kernel's `uio_pdrv_genirq` driver typically also requires a matching `uio_pdrv_genirq.of_id` boot argument or a custom compatible string [Unverified: exact requirements vary by kernel version].

#### Integration with ROS 2

A typical pattern is a ROS 2 node running on the Linux cores that talks to PL hardware through a driver, then publishes standard messages.

- **`ros2_control` hardware interface**: implement a `SystemInterface` whose `read()` and `write()` methods access PL registers (encoder positions, PWM commands). Controllers such as `diff_drive_controller` then work unchanged.
- **DMA-fed nodes**: a camera or LiDAR pipeline in PL writes frames into DDR, and a node publishes `sensor_msgs/Image` or `PointCloud2`.
- **Real-time separation**: keep the fast inner loops (current and velocity) in PL and use ROS 2 for setpoints and monitoring, since Linux scheduling jitter is not appropriate for kilohertz loops.

### Design Trade-Offs and Selection Criteria

| Criterion | Choose MCU | Choose Application SoC (CPU/GPU) | Choose FPGA / SoC FPGA |
| --- | --- | --- | --- |
| Control loop rate | Up to about 20 kHz, few axes | Not suitable for hard real-time | Above 20 kHz or many parallel axes |
| Custom interfaces | Standard peripherals suffice | Standard peripherals suffice | Nonstandard or many simultaneous interfaces |
| Perception load | Minimal | Moderate to heavy, flexible algorithms | Fixed, latency-critical pipelines |
| Team skills | Firmware engineers | Software engineers | Digital design engineers needed |
| Unit cost | Lowest | Low to moderate | Moderate to high |
| Time to market | Short | Short | Longer |
| Power sensitivity | Very low | Moderate | Moderate; efficient for fixed workloads |

**Guideline**: start with the simplest platform that meets requirements. Move to an FPGA when timing determinism, parallel I/O count, or throughput cannot be met by MCUs and SoCs, and prefer an SoC FPGA when the design also needs a full software stack.

### Verification and Testing

- **Simulation**: write testbenches (VHDL/Verilog/SystemVerilog, or Python with **cocotb**) and run them in simulators such as Vivado Simulator, ModelSim/Questa, or open-source Verilator and GHDL.
- **Unit-test each module** against a software reference model, especially fixed-point math, where bit-exact comparison against a Python or C golden model is common.
- **Formal verification** (for example SymbiYosys) can prove properties such as "both PWM outputs are never high simultaneously."
- **On-chip debugging**: integrated logic analyzers (ILA in Vivado, SignalTap in Quartus) capture internal signals on real hardware.
- **Hardware-in-the-loop (HIL)**: test motor control against a plant model before connecting real power stages.
- **Continuous integration**: run simulation regressions and synthesis with timing checks on every commit.

**Example: cocotb Testbench for the Encoder Decoder**

```python
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, Timer

async def step_quadrature(dut, sequence):
    for a, b in sequence:
        dut.a_raw.value = a
        dut.b_raw.value = b
        await Timer(200, units="ns")

@cocotb.test()
async def counts_forward(dut):
    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())
    dut.rst.value = 1
    dut.a_raw.value = 0
    dut.b_raw.value = 0
    for _ in range(5):
        await RisingEdge(dut.clk)
    dut.rst.value = 0

    forward = [(0, 0), (0, 1), (1, 1), (1, 0)] * 4   # 16 edges
    await step_quadrature(dut, forward)
    for _ in range(5):
        await RisingEdge(dut.clk)

    assert dut.position.value.signed_integer > 0
```

### Safety, Reliability, and Security

- **Functional safety**: standards such as IEC 61508 and ISO 13849 apply to industrial robots, and some FPGA vendors offer safety-qualified tool flows and IP. Compliance depends on the whole system and process, not the device alone.
- **Single-event upsets (SEUs)**: SRAM configuration memory can be flipped by radiation, which matters for aerospace and space robotics. Mitigations include configuration scrubbing, triple modular redundancy (TMR), and flash-based devices.
- **Hardware watchdogs and safe states**: implement independent watchdog logic in the PL that disables power stages if the processor stops updating a heartbeat register.
- **Secure boot and bitstream protection**: SoC FPGAs support authenticated and encrypted bitstreams and boot images. Enable them for deployed products to limit tampering and IP theft.
- **Clock-domain and reset discipline**: unsynchronized resets and clock crossings are common sources of intermittent field failures, so review them explicitly.

Behavior of timing, resource usage, and tool results varies by device family, tool version, and design constraints, so validate on the target hardware.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating HDL like software (sequential thinking) | Unintended parallel behavior, latches | Think in terms of registers and clock cycles |
| Ignoring timing constraints | Design "works" on the bench and fails across temperature or voltage | Write complete constraints, review STA reports |
| Unsynchronized clock domain crossings | Rare, hard-to-reproduce faults | Synchronizers, async FIFOs, CDC analysis tools |
| Cache incoherency between PS and PL | Stale or corrupted DMA data | Use coherent ports or explicit cache flush/invalidate |
| Overusing floating point in fabric | Excessive resource use and lower clock rate | Fixed-point design or dedicated floating-point IP |
| Blocking Linux on register polling | Poor real-time behavior | Use interrupts and DMA |
| Skipping simulation | Long debug cycles on hardware | Testbench every module before integration |
| Underestimating build times | Slow iteration (implementation can take minutes to hours) | Modular design, incremental compilation, simulate first |

### Practical Getting-Started Path

1. Choose a low-cost SoC FPGA development board (for example a Zynq-7000 or Cyclone V SoC board) or a small FPGA board with open-source tooling.
2. Implement and simulate a PWM generator and an encoder decoder in RTL.
3. Wrap them with an AXI4-Lite register interface and integrate into a block design.
4. Boot Linux, control the peripheral from user space, and then write a proper kernel driver.
5. Create a `ros2_control` hardware interface and drive a motor with a ROS 2 controller.
6. Add an AXI-Stream video pipeline with DMA and publish frames to ROS 2.
7. Add safety features: watchdog, fault inputs, and defined safe states.

**Conclusion**

FPGAs provide deterministic, massively parallel hardware suited to the low-latency, high-throughput demands of robotics, while SoCs supply the processors, memory, and peripherals needed for higher-level software. SoC FPGAs combine both, letting engineers place motor control, sensor interfacing, and vision pipelines in programmable logic and keep planning, networking, and ROS 2 on the processor system. Success depends on disciplined synchronous design, careful partitioning between hardware and software, thorough simulation, and explicit attention to timing, safety, and integration details.

**Related Topics**

- AXI4, AXI4-Lite, and AXI-Stream protocol details
- Clock domain crossing techniques and CDC verification
- High-Level Synthesis optimization (pipelining, dataflow, array partitioning)
- Field-Oriented Control implementation and space-vector modulation
- Linux device drivers, device tree, and PetaLinux/Yocto for SoC FPGAs
- OpenAMP and heterogeneous multiprocessing on SoCs
- FPGA-based neural network inference (DPU, FINN, hls4ml)
- ros2_control hardware interfaces and real-time controllers
- Partial reconfiguration and dynamic function exchange
- RISC-V soft cores on FPGAs (for example VexRiscv, MicroBlaze)
- Functional safety and fault-tolerance techniques (TMR, ECC, scrubbing)
- Time-Sensitive Networking (TSN) and EtherCAT for robot communication