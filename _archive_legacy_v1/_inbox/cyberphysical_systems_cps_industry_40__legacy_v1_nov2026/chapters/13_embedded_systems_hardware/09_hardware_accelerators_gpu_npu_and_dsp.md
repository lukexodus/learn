## Hardware Accelerators: GPU, NPU, and DSP


### Introduction

A **hardware accelerator** is a processing unit specialized for a class of computations. It delivers higher throughput, lower latency, or lower energy per operation than a general-purpose CPU. Embedded and Cyber-Physical Systems (CPS) use three accelerator families:

- **Digital Signal Processor (DSP):** a processor optimized for streaming, multiply-accumulate (MAC) dominated signal processing (filters, transforms, control transforms), usually with deterministic, compiler-visible timing.
- **Graphics Processing Unit (GPU):** a throughput processor with many lightweight cores that run the same program across thousands of threads (the Single-Instruction, Multiple-Thread, or SIMT, model). It suits image processing, dense linear algebra, simulation, and neural networks.
- **Neural Processing Unit (NPU):** an accelerator for neural-network tensor operations (convolutions, matrix multiplications, activations), built around arrays of low-precision MAC units and large on-chip buffers. Marketing and vendor names include TPU, VPU, DLA, and "AI engine".

In Industry 4.0 equipment these units appear together on one System-on-Chip (SoC). A DSP conditions vibration or motor-current signals, an NPU classifies anomalies or defects, a GPU handles vision pipelines and robotics perception, and CPU cores run the operating system, fieldbus stacks, and supervisory logic.

> Peak-throughput figures, instruction sets, operator coverage, API names, and tool flags vary by vendor, silicon revision, and software release. Verify details against the device reference manual and the toolchain documentation for the exact version in use.

**Key Points**

- Accelerators trade flexibility for efficiency: DSP (flexible, deterministic) → GPU (programmable, massively parallel) → NPU (most efficient, narrowest operator set).
- Offloading pays off only when compute time saved exceeds setup, data-transfer, and synchronization overhead. Data movement, not arithmetic, usually dominates energy and latency.
- The **roofline model** predicts whether a kernel is limited by compute or by memory bandwidth.
- NPUs depend on **quantization** (typically 8-bit integers). Calibration data and operator support decide both accuracy and whether a model runs on the NPU at all.
- Real-time CPS need worst-case (tail) latency and thermal behavior, not just average throughput or peak TOPS.
- Accelerators with DMA access must be confined by an IOMMU. ML components need plausibility monitoring because they are rarely certifiable to the same level as deterministic logic.

---

### Why Offload: Motivation and Limits

#### Amdahl's Law With Offload Overhead

If a fraction $p$ of the workload is accelerated by a factor $s$, the overall speedup is:

$$S=\frac{1}{(1-p)+\frac{p}{s}}$$

For example, with $p=0.8$ and $s=10$, $S=1/(0.2+0.08)\approx3.57$. The serial 20% caps the gain. Offloading a kernel also costs time for setup, data transfer, and synchronization:

$$t_{offload}=t_{setup}+t_{in}+t_{acc}+t_{out}$$

Offloading is worthwhile only if $t_{offload}<t_{cpu}$.

**Example:** a CPU takes 12 ms to transform a block. The accelerator computes it in 1.5 ms, transfers 4 KB each way at 1 GB/s (about 4.1 µs per direction), and needs 50 µs of driver setup.

$$t_{offload}=50+4.1+1500+4.1\approx1558\ \mu s,\qquad \frac{12000}{1558}\approx7.7\times$$

For a 100 µs CPU job, the same 50 µs setup plus transfers would erase most of the benefit.

#### Energy and Efficiency

Energy per inference or per block is $E=P_{avg}\,t$. Accelerator efficiency is quoted in **TOPS/W** (tera-operations per second per watt). Since 1 TOPS/W equals $10^{12}$ operations per joule, it is also 1 pJ per operation. A workload of $6\times10^{8}$ operations at an effective 1 TOPS/W costs about 0.6 mJ.

Data movement dominates. A widely cited 45 nm estimate puts a 32-bit off-chip DRAM read at hundreds of picojoules, versus roughly a picojoule for a 32-bit floating-point add (values are process-dependent). Accelerator architectures therefore maximize data reuse in on-chip memory and minimize bit width.

---

### Accelerator Landscape

| Attribute | CPU (MCU/MPU) | DSP | GPU | NPU | FPGA |
| --- | --- | --- | --- | --- | --- |
| Execution model | Sequential, branchy, interrupt-driven | VLIW/SIMD MAC pipelines, zero-overhead loops | SIMT, thousands of threads | Dataflow through MAC arrays | Spatial circuits |
| Best workloads | Control, protocols, OS | Filters, FFT, control transforms, audio, radar | Vision, dense math, simulation, flexible ML | CNN/Transformer inference | Hard real-time I/O, custom datapaths |
| Numeric formats | All | Fixed-point (Q15/Q31), float | FP32, FP16, BF16, INT8, FP8 | INT8 (INT4/FP16 on some) | Any |
| Timing determinism | Good bare-metal | Excellent | Moderate (driver, scheduler, thermal) | Good per inference, limited by host | Excellent |
| Programming effort | Lowest | Moderate (intrinsics, vendor tools) | Moderate (CUDA/OpenCL/Vulkan) | Low for supported models, high for unsupported | Highest |
| Flexibility | Highest | High | High | Lowest (operator sets) | High |
| Typical energy efficiency | Lowest | Good for signal processing | Moderate | Highest for supported networks | Good |

An **FPGA** (Field-Programmable Gate Array) is a chip whose logic is configured after manufacturing. It appears here for comparison, because many designs combine it with the accelerators above.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-labelledby="soc-title">
<title id="soc-title">Heterogeneous Embedded SoC (svg_diagram)</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Heterogeneous Embedded SoC (svg_diagram)</text>
<rect x="20" y="40" width="600" height="300" rx="8" fill="#f3f4f6" stroke="#333333" stroke-width="2" />
<text x="320" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">System-on-Chip</text>
<rect x="45" y="70" width="125" height="64" fill="#dbeafe" stroke="#333333" stroke-width="1.5" />
<text x="107" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">CPU cluster</text>
<text x="107" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OS, protocols,</text>
<text x="107" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">supervision</text>
<rect x="185" y="70" width="125" height="64" fill="#bbf7d0" stroke="#333333" stroke-width="1.5" />
<text x="247" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">GPU</text>
<text x="247" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SIMT, vision,</text>
<text x="247" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">tensor cores</text>
<rect x="325" y="70" width="125" height="64" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="387" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">NPU</text>
<text x="387" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">INT8 MAC arrays,</text>
<text x="387" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">NN inference</text>
<rect x="465" y="70" width="125" height="64" fill="#fde68a" stroke="#333333" stroke-width="1.5" />
<text x="527" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">DSP</text>
<text x="527" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">FIR, FFT, audio,</text>
<text x="527" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">radar, control</text>
<line x1="107" y1="134" x2="107" y2="158" stroke="#333333" stroke-width="1.5" />
<line x1="247" y1="134" x2="247" y2="158" stroke="#333333" stroke-width="1.5" />
<line x1="387" y1="134" x2="387" y2="158" stroke="#333333" stroke-width="1.5" />
<line x1="527" y1="134" x2="527" y2="158" stroke="#333333" stroke-width="1.5" />
<rect x="45" y="158" width="545" height="32" fill="#e9d5ff" stroke="#333333" stroke-width="1.5" />
<text x="317" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Interconnect (AXI / NoC) with IOMMU and cache coherency</text>
<line x1="107" y1="190" x2="107" y2="220" stroke="#333333" stroke-width="1.5" />
<line x1="247" y1="190" x2="247" y2="220" stroke="#333333" stroke-width="1.5" />
<line x1="387" y1="190" x2="387" y2="220" stroke="#333333" stroke-width="1.5" />
<line x1="527" y1="190" x2="527" y2="220" stroke="#333333" stroke-width="1.5" />
<rect x="45" y="220" width="125" height="58" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="107" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">On-chip SRAM</text>
<text x="107" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">caches, scratchpads</text>
<rect x="185" y="220" width="125" height="58" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="247" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">DMA engines</text>
<text x="247" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CPU-free transfers</text>
<rect x="325" y="220" width="125" height="58" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="387" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Memory controller</text>
<text x="387" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">shared bandwidth</text>
<rect x="465" y="220" width="125" height="58" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="527" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Peripherals</text>
<text x="527" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ADC, CAN, Ethernet, SPI</text>
<rect x="45" y="294" width="545" height="34" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="317" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Real-time / safety island (lockstep cores) supervises the accelerators</text>
<line x1="387" y1="278" x2="387" y2="352" stroke="#333333" stroke-width="1.5" />
<rect x="287" y="352" width="200" height="34" fill="#fef3c7" stroke="#333333" stroke-width="1.5" />
<text x="387" y="374" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">External LPDDR / DDR DRAM</text>
</svg>

---

### Performance Modeling: The Roofline

The **roofline model** bounds the attainable performance of a kernel on a given processor by two limits: peak compute $P_{peak}$ (operations per second) and memory bandwidth $B$ (bytes per second). The kernel's **arithmetic intensity** $I$ is the number of operations it performs per byte moved from memory (ops/byte).

$$P_{att}=\min\left(P_{peak},\;I\cdot B\right),\qquad I_{ridge}=\frac{P_{peak}}{B}$$

Kernels with $I<I_{ridge}$ are **memory-bound**: a faster MAC array does not help, and only data reuse or more bandwidth does. Kernels with $I>I_{ridge}$ are **compute-bound**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-labelledby="roof-title">
<title id="roof-title">Roofline Model (svg_diagram)</title>
<rect width="640" height="380" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Roofline Model (svg_diagram)</text>
<line x1="80" y1="300" x2="600" y2="300" stroke="#333333" stroke-width="2" />
<line x1="80" y1="50" x2="80" y2="300" stroke="#333333" stroke-width="2" />
<polyline points="80,270 330,100 600,100" fill="none" stroke="#1d4ed8" stroke-width="3" />
<line x1="330" y1="100" x2="330" y2="300" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" />
<circle cx="330" cy="100" r="4" fill="#333333" />
<circle cx="150" cy="222" r="6" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="162" y="246" font-family="Arial, sans-serif" font-size="12" fill="#111111">Depthwise conv (memory-bound)</text>
<circle cx="420" cy="110" r="6" fill="#bbf7d0" stroke="#333333" stroke-width="1.5" />
<text x="420" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Standard 3x3 conv (compute-bound)</text>
<text x="470" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Peak compute P_peak (flat roof)</text>
<text x="205" y="196" font-family="Arial, sans-serif" font-size="12" fill="#111111">Slope = memory bandwidth B</text>
<text x="330" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ridge point</text>
<text x="330" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">I_ridge = P_peak / B</text>
<text x="340" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Arithmetic intensity I (ops per byte, log scale)</text>
<text x="28" y="175" transform="rotate(-90 28 175)" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Attainable performance (ops/s, log scale)</text>
</svg>

**Example** (illustrative, hypothetical NPU with $P_{peak}=4$ TOPS and $B=8$ GB/s of effective memory bandwidth, so $I_{ridge}=500$ ops/byte):

For a convolution, the MAC count is:

$$MACs=H_{out}\,W_{out}\,C_{out}\,K_h\,K_w\,C_{in}$$

| Layer (INT8, stride 1, same padding) | MACs | Ops (2 per MAC) | Bytes moved (in + weights + out) | Intensity (ops/byte) | Regime |
| --- | --- | --- | --- | --- | --- |
| 3×3 standard conv, 56×56×64 → 56×56×64 | 115,605,504 | 231,211,008 | 438,272 | ≈ 527 | Compute-bound (just above ridge) |
| 3×3 depthwise conv, 56×56×64 | 1,806,336 | 3,612,672 | 401,984 | ≈ 9 | Memory-bound |

- The standard convolution needs about $231.2\times10^{6}/(2\times10^{12})\approx115.6\ \mu s$ at 2 TOPS sustained (50% utilization of 4 TOPS).
- The depthwise layer is limited by bandwidth: about $402\ \text{KB}/8\ \text{GB/s}\approx50\ \mu s$, even though it needs only a small fraction of the arithmetic. This is why networks heavy in depthwise layers often reach a low fraction of peak TOPS.

**Key Points**

- Peak TOPS is reached only by layers with high intensity and good tiling. Quote sustained, end-to-end figures measured on the target model.
- Fusing operators (for example convolution + bias + activation) raises intensity by avoiding intermediate writes to memory.

---

### Digital Signal Processors

#### Architectural Features

DSPs specialize in the inner loops of signal processing, where the same multiply-accumulate is repeated on streaming data.

| Feature | Purpose |
| --- | --- |
| Single-cycle MAC (often dual or quad) | One or more multiply-accumulates per clock, the core of filters and transforms |
| Harvard or modified-Harvard memory | Separate instruction and data paths, and often dual data fetch, so a MAC can load two operands per cycle |
| Zero-overhead loop hardware | Loop counters and branch handling cost no extra cycles |
| Circular (modulo) addressing | Delay lines for FIR filters without explicit wrap-around code |
| Bit-reversed addressing | Reorders data for in-place FFTs |
| Saturating arithmetic and guard bits | Wide accumulators avoid overflow, and saturation clips instead of wrapping |
| SIMD (Single Instruction, Multiple Data) | One instruction operates on packed 8/16-bit lanes |
| VLIW (Very Long Instruction Word) | The compiler packs several independent operations per instruction, giving static, predictable timing |
| Fixed-point and floating-point units | Fixed-point is cheaper and lower power. Floating-point simplifies algorithm design. |

**Fixed-point refresher:** a signed **Qm.n** number stores an integer $I$ representing $I/2^{n}$. In Q15 (16-bit, 15 fractional bits) the range is $[-1,\,1-2^{-15}]$. Multiplying two Q15 values yields Q30 (Q2.30 in a 32-bit word), so results are shifted back to Q15 with rounding and saturation.

#### Real-World Implementations

| Class | Examples (non-exhaustive) | Notes |
| --- | --- | --- |
| Dedicated DSP cores and SoC DSPs | Texas Instruments C6000/C7000 families, Qualcomm Hexagon, Cadence Tensilica HiFi and Vision cores, CEVA cores | VLIW and vector extensions, used in audio, vision, radar, and modems |
| DSP extensions on MCUs | Arm Cortex-M4/M7 DSP extension (SIMD, single-cycle MAC, saturating ops), Cortex-M55/M85 with Helium (M-Profile Vector Extension, 128-bit vectors) | DSP functions run on the main core |
| Control-oriented accelerators | Texas Instruments C2000 (floating-point unit, trigonometric unit, Control Law Accelerator); STMicroelectronics CORDIC and FMAC (filter math accelerator) peripherals on some STM32 families | Offload motor-control math and filters from the CPU |

The **CORDIC** (COordinate Rotation DIgital Computer) algorithm computes trigonometric, hyperbolic, and square-root functions with shifts and adds, which suits the sine/cosine evaluations in motor-control transforms.

#### FIR Filter Arithmetic

A Finite Impulse Response (FIR) filter with $N$ coefficients $h[k]$ computes:

$$y[n]=\sum_{k=0}^{N-1}h[k]\,x[n-k]$$

This needs $N$ MACs per output sample. A core executing $m$ MACs per cycle at clock $f_{clk}$ sustains a maximum sample rate of:

$$f_{s,max}=\frac{m\,f_{clk}}{N}$$

For $N=64$, $f_{clk}=200$ MHz, and $m=1$, $f_{s,max}=3.125$ MS/s. A dual-MAC datapath doubles this to 6.25 MS/s, ignoring loop and memory overhead.

**Example:** portable Q15 FIR filter using a circular delay line and a wide accumulator.

```c
#include <stdint.h>

#define TAPS 32u                      /* must be a power of two */
#define MASK (TAPS - 1u)

typedef struct {
    int16_t  h[TAPS];                 /* Q15 coefficients; h[0] multiplies the newest sample */
    int16_t  x[TAPS];                 /* circular delay line */
    uint32_t head;
} fir_q15_t;

static inline int16_t sat_q15(int64_t v)
{
    if (v >  32767) return  32767;
    if (v < -32768) return -32768;
    return (int16_t)v;
}

int16_t fir_q15_step(fir_q15_t *f, int16_t in)
{
    f->head = (f->head - 1u) & MASK;              /* newest sample at the lowest index */
    f->x[f->head] = in;

    int64_t acc = 0;                               /* wide accumulator acts as guard bits */
    for (uint32_t k = 0; k < TAPS; ++k)
        acc += (int32_t)f->h[k] * f->x[(f->head + k) & MASK];

    acc += (1 \<\< 14);                              /* round to nearest */
    return sat_q15(acc \>\> 15);                     /* Q30 -> Q15 (arithmetic shift assumed) */
}
```

#### Using Dual-MAC SIMD on an Arm Cortex-M DSP Extension

The `SMLAD` instruction performs two 16×16 multiplies and adds both products to an accumulator in one instruction. CMSIS core headers expose it as the intrinsic `__SMLAD`.

**Example**

```c
#include <stdint.h>
#include <string.h>
#include "cmsis_compiler.h"    /* via the device header; provides __SMLAD on cores with the DSP extension */

/* n must be even. Returns the Q30 dot product; the int32 accumulator can overflow for long vectors. */
int32_t dot_q15_simd(const int16_t *a, const int16_t *b, uint32_t n)
{
    int32_t acc = 0;
    for (uint32_t i = 0; i < n; i += 2u) {
        uint32_t pa, pb;
        memcpy(&pa, &a[i], 4u);        /* compilers lower this to a single 32-bit load */
        memcpy(&pb, &b[i], 4u);
        acc = (int32_t)__SMLAD(pa, pb, (uint32_t)acc);
    }
    return acc;
}
```

#### Library-Based Filtering and Spectrum Analysis (CMSIS-DSP)

CMSIS-DSP is Arm's optimized signal-processing library for Cortex-M. API details, constraints (such as tap-count restrictions for some optimized kernels), and initialization signatures vary by library version.

**Example:** block FIR in Q15. CMSIS stores coefficients in reverse time order.

```c
#include "arm_math.h"

#define NUM_TAPS 32u
#define BLOCK    64u

/* Coefficients stored as {b[NUM_TAPS-1], ..., b[1], b[0]} per the CMSIS convention. */
static q15_t coeffs[NUM_TAPS] = { /* designed taps, reversed */ 0 };
static q15_t state[NUM_TAPS + BLOCK - 1u];
static arm_fir_instance_q15 fir;

void filter_init(void)
{
    arm_fir_init_q15(&fir, NUM_TAPS, coeffs, state, BLOCK);
}

void filter_block(const q15_t *in, q15_t *out)
{
    arm_fir_q15(&fir, in, out, BLOCK);      /* processes BLOCK samples */
}
```

**Example:** magnitude spectrum of a vibration window using a real FFT. The frequency resolution is $\Delta f=f_s/N$, so $f_s=10$ kHz and $N=1024$ give about 9.77 Hz per bin.

```c
#include <string.h>
#include <math.h>
#include "arm_math.h"

#define N 1024u

static arm_rfft_fast_instance_f32 rfft;
static float32_t buf[N];               /* input copy (the function may modify its input) */
static float32_t spec[N];              /* packed complex output */
static float32_t mag[N / 2u + 1u];

void spectrum_init(void) { arm_rfft_fast_init_f32(&rfft, N); }

void spectrum(const float32_t *samples)
{
    memcpy(buf, samples, sizeof buf);
    arm_rfft_fast_f32(&rfft, buf, spec, 0);

    mag[0]      = fabsf(spec[0]);      /* DC term is packed in spec[0] */
    mag[N / 2u] = fabsf(spec[1]);      /* Nyquist term is packed in spec[1] */
    arm_cmplx_mag_f32(&spec[2], &mag[1], N / 2u - 1u);
}
```

#### Programming Guidelines for DSP Workloads

| Guideline | Reason |
| --- | --- |
| Process data in blocks, not sample-by-sample | Amortizes call overhead and enables SIMD and software pipelining |
| Place hot buffers in tightly coupled or on-chip memory | Avoids wait states and cache misses that add jitter |
| Use DMA (Direct Memory Access, a peripheral engine that moves data without CPU involvement) with double buffering | Overlaps ADC acquisition with processing |
| Choose Q-formats with headroom | Prevents overflow in accumulators |
| Prefer vendor-optimized libraries and intrinsics | Compilers rarely discover every MAC or SIMD opportunity |
| Measure cycles on target | Memory wait states and pipeline effects make estimates unreliable |

---

### Graphics Processing Units

#### SIMT Execution Model

A GPU executes a **kernel** (a function) across a grid of threads. On NVIDIA hardware, threads are grouped into **warps** of 32 that execute in lockstep. Warps form **thread blocks** that run on a **Streaming Multiprocessor (SM)** and share fast on-chip memory. Other vendors use different names and group sizes.

| Concept | CUDA | OpenCL | Vulkan / GLSL compute |
| --- | --- | --- | --- |
| One parallel work item | Thread | Work-item | Invocation |
| Cooperating group with shared memory | Block | Work-group | Workgroup |
| Lockstep group | Warp (32) | Sub-group | Subgroup |
| Fast on-chip scratchpad | Shared memory | Local memory | Shared memory |

| Memory Level | Scope | Speed and Notes |
| --- | --- | --- |
| Registers | Per thread | Fastest, limited supply (too many per thread reduces concurrency) |
| Shared memory / L1 | Per block / SM | Low latency, programmer-managed in the case of shared memory |
| L2 cache | Whole GPU | Shared by all SMs |
| Global memory (DRAM) | Whole GPU | High latency, bandwidth limited. On embedded SoCs it is shared with the CPU. |

#### Performance Principles

- **Coalescing:** when consecutive threads access consecutive addresses, the hardware merges them into few memory transactions. Strided or random access wastes bandwidth.
- **Occupancy:** having many resident warps hides memory latency. Register and shared-memory use limit occupancy.
- **Divergence:** if threads in one warp take different branches, both paths execute serially with some threads masked off.
- **Tensor cores / matrix engines:** dedicated units compute small matrix products $D=AB+C$ at reduced precision (FP16, BF16, INT8, FP8 on recent generations), accelerating neural-network layers far beyond the general-purpose cores.
- **Launch overhead:** each kernel launch costs microseconds. Small kernels are better fused or submitted as a graph (for example, CUDA Graphs).

#### Embedded GPU Families

| Family | Typical Platforms | Programming Interfaces |
| --- | --- | --- |
| NVIDIA Jetson (integrated GPU, CPU and GPU share physical memory) | Edge AI modules, robotics, vision gateways | CUDA, TensorRT, cuDNN, VPI, DeepStream |
| Arm Mali, Qualcomm Adreno, Imagination PowerVR, Vivante | Application-class SoCs, HMIs, vision | OpenCL, Vulkan compute, OpenGL ES, vendor NN delegates |
| AMD and Intel integrated GPUs | Industrial PCs and edge servers | OpenCL, SYCL/oneAPI, Vulkan, ROCm, OpenVINO |

The Khronos **OpenVX** standard defines a graph-based API for vision pipelines. **SYCL** is a C++ single-source model for heterogeneous devices.

#### Example: Windowed RMS on a GPU

A block-per-window kernel reduces each analysis window of a vibration signal to its root-mean-square (RMS) value, a common condition-monitoring feature. The block size must be a power of two for this reduction.

**Example**

```cuda
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <cuda_runtime.h>

#define CHECK(call) do { cudaError_t e_ = (call); if (e_ != cudaSuccess) {          \
    fprintf(stderr, "%s:%d %s\n", __FILE__, __LINE__, cudaGetErrorString(e_));      \
    exit(1); } } while (0)

__global__ void window_rms(const float *__restrict__ x, float *__restrict__ out,
                           int win, int hop)
{
    extern __shared__ float s[];
    const float *p = x + (size_t)blockIdx.x * hop;

    float acc = 0.f;
    for (int i = threadIdx.x; i < win; i += blockDim.x) {   /* coalesced strided loop */
        float v = p[i];
        acc += v * v;
    }
    s[threadIdx.x] = acc;
    __syncthreads();

    for (int stride = blockDim.x / 2; stride > 0; stride >>= 1) {
        if (threadIdx.x < stride) s[threadIdx.x] += s[threadIdx.x + stride];
        __syncthreads();
    }
    if (threadIdx.x == 0) out[blockIdx.x] = sqrtf(s[0] / win);
}

int main()
{
    const int win = 4096, hop = 2048, n_windows = 256, threads = 256;
    const size_t n = (size_t)(n_windows - 1) * hop + win;

    float *x, *rms;
    CHECK(cudaMallocManaged(&x,   n * sizeof(float)));       /* one allocation visible to CPU and GPU */
    CHECK(cudaMallocManaged(&rms, n_windows * sizeof(float)));
    for (size_t i = 0; i < n; ++i) x[i] = sinf(0.01f * (float)i);   /* stand-in for sensor data */

    cudaStream_t st;
    CHECK(cudaStreamCreate(&st));
    window_rms\<\<<n_windows, threads, threads * sizeof(float), st\>\>>(x, rms, win, hop);
    CHECK(cudaGetLastError());
    CHECK(cudaStreamSynchronize(st));

    printf("rms[0] = %.3f\n", rms[0]);
    CHECK(cudaStreamDestroy(st));
    CHECK(cudaFree(x));
    CHECK(cudaFree(rms));
    return 0;
}
```

**Output** (illustrative)

```text
rms[0] = 0.706
```

On integrated GPUs that share DRAM with the CPU, managed or pinned (zero-copy) allocations avoid explicit copies. Cache-coherency behavior and performance of these allocation modes differ by device and driver version, so measure on the target.

#### Real-Time Considerations for GPUs

| Issue | Mitigation |
| --- | --- |
| Kernel execution is often non-preemptive at kernel granularity, and preemption granularity varies by architecture and driver [Inference] | Keep kernels short, split long work, and use stream priorities (for example, `cudaStreamCreateWithPriority`) |
| Shared DRAM bandwidth with CPU and other accelerators | Budget bandwidth and measure under full system load |
| Driver and launch overhead adds jitter | Use graphs or persistent kernels, and measure tail latency (99th and 99.9th percentile) |
| Power modes and thermal throttling change clock rates | Fix clocks for deterministic benchmarking and validate sustained behavior at worst-case ambient temperature (on NVIDIA Jetson, power-mode and clock tools such as `nvpmodel` and `jetson_clocks` exist) |
| Mixed-criticality workloads | Keep hard-real-time control off the GPU, and use the GPU for perception or analytics monitored by deterministic logic |

---

### Neural Processing Units

#### Architecture

Neural-network inference is dominated by convolutions and matrix multiplications, which reduce to very large numbers of MACs with high data reuse. NPUs implement these as **MAC arrays** fed by on-chip SRAM, a **weight and activation buffer hierarchy**, and a small controller that walks a compiled command stream. The **systolic array** is a common layout: a grid of processing elements (PEs) in which data pulses rhythmically between neighbors, so each value fetched from memory is reused many times.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-labelledby="sys-title">
<title id="sys-title">Weight-Stationary Systolic Array (svg_diagram)</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Weight-Stationary Systolic Array (svg_diagram)</text>
<line x1="225" y1="58" x2="225" y2="82" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="325" y1="58" x2="325" y2="82" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="425" y1="58" x2="425" y2="82" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="240" y="70" font-family="Arial, sans-serif" font-size="11" fill="#111111">0</text>
<text x="340" y="70" font-family="Arial, sans-serif" font-size="11" fill="#111111">0</text>
<text x="440" y="70" font-family="Arial, sans-serif" font-size="11" fill="#111111">0</text>
<text x="112" y="113" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">a0</text>
<line x1="120" y1="109" x2="188" y2="109" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="112" y="193" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">a1</text>
<line x1="120" y1="189" x2="188" y2="189" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="112" y="273" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">a2</text>
<line x1="120" y1="269" x2="188" y2="269" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<rect x="190" y="84" width="70" height="50" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="225" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MAC</text>
<text x="225" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">w00</text>
<rect x="290" y="84" width="70" height="50" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="325" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MAC</text>
<text x="325" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">w01</text>
<rect x="390" y="84" width="70" height="50" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="425" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MAC</text>
<text x="425" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">w02</text>
<rect x="190" y="164" width="70" height="50" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="225" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MAC</text>
<text x="225" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">w10</text>
<rect x="290" y="164" width="70" height="50" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="325" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MAC</text>
<text x="325" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">w11</text>
<rect x="390" y="164" width="70" height="50" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="425" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MAC</text>
<text x="425" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">w12</text>
<rect x="190" y="244" width="70" height="50" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="225" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MAC</text>
<text x="225" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">w20</text>
<rect x="290" y="244" width="70" height="50" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="325" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MAC</text>
<text x="325" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">w21</text>
<rect x="390" y="244" width="70" height="50" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="425" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MAC</text>
<text x="425" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">w22</text>
<line x1="260" y1="109" x2="288" y2="109" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="360" y1="109" x2="388" y2="109" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="260" y1="189" x2="288" y2="189" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="360" y1="189" x2="388" y2="189" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="260" y1="269" x2="288" y2="269" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="360" y1="269" x2="388" y2="269" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="225" y1="134" x2="225" y2="162" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="325" y1="134" x2="325" y2="162" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="425" y1="134" x2="425" y2="162" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="225" y1="214" x2="225" y2="242" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="325" y1="214" x2="325" y2="242" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="425" y1="214" x2="425" y2="242" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="225" y1="294" x2="225" y2="322" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="325" y1="294" x2="325" y2="322" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="425" y1="294" x2="425" y2="322" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="225" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">y0</text>
<text x="325" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">y1</text>
<text x="425" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">y2</text>
<text x="320" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Each PE: psum_out = psum_in + w x a. Weights stay resident, activations move right,</text>
<text x="320" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">partial sums move down, so each fetched value is reused across a whole row or column.</text>
</svg>

An $R\times C$ array delivers $R\cdot C$ MACs per cycle, so peak throughput at clock $f$ is:

$$P_{peak}=2\,R\,C\,f\ \text{ops/s}$$

A 64×64 array at 500 MHz gives $2\times4096\times0.5\times10^{9}\approx4.1$ TOPS. The first-generation cloud TPU used a 256×256 array at 700 MHz, which gives about 92 TOPS. Layers smaller than the array leave PEs idle, so real utilization depends on tiling.

#### Dataflow Strategies

| Dataflow | What Stays Resident | Benefit |
| --- | --- | --- |
| Weight-stationary | Weights in PEs | Minimizes weight re-fetch, good for large batch or large spatial maps |
| Output-stationary | Partial sums in PEs | Minimizes partial-sum traffic |
| Input-stationary | Input activations | Helps when activations are reused across many filters |
| Row-stationary | Rows of filters and inputs | Balances reuse of all three data types (used in research accelerators such as Eyeriss) |

The compiler chooses tiling and scheduling so the working set fits in on-chip SRAM. Small SRAM forces repeated DRAM traffic and pushes layers toward memory-bound behavior.

#### Quantization

**Quantization** maps floating-point values to low-bit integers. The common affine scheme is:

$$r=S\,(q-Z),\qquad q=\text{clamp}\left(\text{round}\left(\frac{r}{S}\right)+Z,\;q_{min},\,q_{max}\right)$$

Here $r$ is the real value, $q$ the integer, $S$ the scale, and $Z$ the zero point. **Symmetric** quantization sets $Z=0$ with $S=\max|r|/127$ for INT8. If the largest weight magnitude is 0.5, then $S=0.5/127\approx0.003937$.

Integer layers accumulate products in 32 bits and then **requantize** to 8 bits by multiplying with $M=S_aS_w/S_{out}$. Hardware implements this as a fixed-point multiplier plus shift.

| Method | Description | Trade-off |
| --- | --- | --- |
| Post-Training Quantization (PTQ) | Calibrate scales using a representative dataset after training | Fast, may lose accuracy on sensitive models |
| Quantization-Aware Training (QAT) | Simulate quantization during training | Better accuracy, needs training pipeline access |
| Per-channel weight scales | Separate $S$ per output channel | Higher accuracy, widely supported |
| Mixed precision | Keep sensitive layers in higher precision | Better accuracy, but may fall back to GPU or CPU |

| Format | Bits | Typical Use |
| --- | --- | --- |
| FP32 | 32 (8 exponent, 23 mantissa) | Training, reference implementations |
| FP16 | 16 (5 exponent, 10 mantissa) | GPU inference |
| BF16 | 16 (8 exponent, 7 mantissa) | Training and inference needing FP32 range |
| FP8 (E4M3/E5M2) | 8 | Newer GPUs and accelerators |
| INT8 | 8 | Standard NPU inference |
| INT4 and below | 4 or fewer | Aggressive compression, accuracy risk |
| Q15 / Q31 | 16 / 32 fixed-point | DSP signal processing |

Other optimizations include **pruning** (removing weights), **structured sparsity** (some GPU tensor cores accelerate a 2:4 pattern, meaning two zeros in every four weights), knowledge distillation, and operator fusion.

#### Representative NPU and AI Accelerator Families

| Family | Class | Notes |
| --- | --- | --- |
| Arm Ethos-U55 / U65 | MCU-class NPU (microNPU) | Configurable MAC counts, programmed through a compiled command stream. Paired with Cortex-M cores (often with Helium). |
| Google Edge TPU (Coral) | Edge accelerator | INT8 models compiled for the Edge TPU, about 4 TOPS by published specification |
| Hailo-8 and similar dataflow accelerators | Edge vision accelerators | Discrete or module form, dataflow architecture, tens of TOPS |
| NVIDIA DLA | SoC deep-learning accelerator | Present on some Jetson modules, runs FP16 or INT8 networks alongside the GPU |
| Qualcomm Hexagon (scalar, vector, tensor units), Apple Neural Engine, MediaTek APU, Rockchip RKNN NPU, Intel NPU | Mobile and application SoCs | Accessed through vendor SDKs and runtime delegates |
| Intel Movidius VPU, other vision processing units | Vision-oriented accelerators | Combine fixed-function vision blocks and neural engines |

Quoted TOPS figures are peak values for a specific precision (and sometimes assume sparsity). Comparing products requires the same model, precision, batch size, and power mode.

#### Deployment Flow

```mermaid
flowchart TD
    A["Train model in float (PyTorch, TensorFlow)"] --> B["Export to interchange format (ONNX, TFLite, SavedModel)"]
    B --> C["Quantize with calibration data (PTQ or QAT)"]
    C --> D["Vendor compiler: operator mapping, fusion, tiling, memory planning"]
    D --> E{"All operators supported on NPU"}
    E -- Yes --> F["Single NPU command stream"]
    E -- No --> G["Partition graph: unsupported ops fall back to CPU or GPU"]
    G --> F
    F --> H["Runtime on target: load, bind buffers, invoke"]
    H --> I["Validate accuracy against float reference and measure latency and power"]
    I -->|"accuracy or latency not met"| C
```

**Example:** post-training INT8 quantization with TensorFlow Lite and a representative dataset. `calib_samples` is a list of float32 arrays matching the model input, and converter options vary by TensorFlow version.

```python
import numpy as np
import tensorflow as tf

def representative_data():
    for sample in calib_samples:                 # e.g., 200-500 real sensor windows
        yield [sample.astype(np.float32)]

conv = tf.lite.TFLiteConverter.from_saved_model("saved_model")
conv.optimizations = [tf.lite.Optimize.DEFAULT]
conv.representative_dataset = representative_data
conv.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
conv.inference_input_type = tf.int8
conv.inference_output_type = tf.int8

with open("model_int8.tflite", "wb") as f:
    f.write(conv.convert())
```

**Example:** running the quantized model and converting between real and integer values. Accelerator delegates are loaded through `experimental_delegates`, and the library name is vendor-specific.

```python
import numpy as np
import tensorflow as tf

interp = tf.lite.Interpreter(
    model_path="model_int8.tflite",
    # experimental_delegates=[tf.lite.experimental.load_delegate("<vendor_delegate>.so")],
)
interp.allocate_tensors()
inp = interp.get_input_details()[0]
out = interp.get_output_details()[0]

def infer(x_float):
    s_in, z_in = inp["quantization"]
    x_q = np.clip(np.round(x_float / s_in) + z_in, -128, 127).astype(np.int8)
    interp.set_tensor(inp["index"], x_q)
    interp.invoke()
    s_out, z_out = out["quantization"]
    return (interp.get_tensor(out["index"]).astype(np.float32) - z_out) * s_out
```

**Example:** ONNX Runtime selects the first available execution provider from an ordered list, and unsupported operators fall back to later providers.

```python
import onnxruntime as ort

sess = ort.InferenceSession(
    "model.onnx",
    providers=["TensorrtExecutionProvider", "CUDAExecutionProvider", "CPUExecutionProvider"],
)
print(sess.get_providers())          # shows what was actually enabled
```

**Example:** command-line compilation flows (flags vary by tool version).

```bash
# NVIDIA TensorRT: build an FP16 engine for the GPU, or target a DLA with GPU fallback
trtexec --onnx=model.onnx --fp16 --saveEngine=model_fp16.plan
trtexec --onnx=model.onnx --fp16 --useDLACore=0 --allowGPUFallback --saveEngine=model_dla.plan

# Arm Vela: compile an INT8 TFLite model for an Ethos-U55 microNPU
vela model_int8.tflite --accelerator-config ethos-u55-128 --optimise Performance
```

On Arm microNPU deployments, the compiled model contains a custom operator that TensorFlow Lite Micro passes to the NPU driver. The tensor arena (working memory) is placed in SRAM, and the compiler's memory-mode options control what lives in SRAM versus external flash or DRAM.

#### Operator Coverage and Fallback

- NPUs support a fixed list of operators, data types, and tensor shapes. Unsupported layers (custom activations, some attention variants, dynamic shapes) run on the CPU or GPU.
- Each fallback boundary forces data to be copied or re-laid-out, and can erase the speedup. Design or modify networks using operators the target NPU supports.
- Static shapes and batch size 1 are the norm for embedded inference. Latency per sample, not throughput, is usually the objective.

---

### Heterogeneous System Integration

#### Data Movement and Memory Coherency

Accelerators on a shared-memory SoC read and write the same DRAM as the CPU, but caches may not be kept coherent automatically. If the CPU's data cache holds a stale or dirty copy, an accelerator using DMA can read old data or the CPU can read old results. On non-coherent systems, software must **clean** (write back) caches before handing a buffer to an accelerator, and **invalidate** them before the CPU reads the accelerator's output.

**Example:** cache maintenance on an Arm Cortex-M7 with a data cache. Buffers and sizes are aligned to the 32-byte cache line, and `accel_start` and `accel_wait` are hypothetical driver calls.

```c
#include <stdint.h>
#include "stm32f7xx.h"      /* any device header that provides CMSIS cache functions */

#define CACHE_LINE 32u
__attribute__((aligned(CACHE_LINE))) static int8_t in_buf[1024];
__attribute__((aligned(CACHE_LINE))) static int8_t out_buf[256];

void run_inference(void)
{
    fill_input(in_buf);
    SCB_CleanDCache_by_Addr((uint32_t *)in_buf, (int32_t)sizeof in_buf);        /* push CPU writes to RAM */

    accel_start(in_buf, out_buf);
    accel_wait();

    SCB_InvalidateDCache_by_Addr((uint32_t *)out_buf, (int32_t)sizeof out_buf); /* drop stale cached lines */
    consume_output(out_buf);
}
```

Coherent interconnects and cache-coherent accelerators remove this work in hardware on some SoCs. Alternatively, place shared buffers in a non-cacheable memory region using the Memory Protection Unit (MPU).

An **IOMMU** (I/O Memory Management Unit, called SMMU on Arm) translates and restricts the addresses a DMA-capable accelerator may access. It prevents a faulty or compromised accelerator (or a corrupted command stream) from overwriting arbitrary memory.

#### Pipelining Across Accelerators

Stages run concurrently on different units and different data. With stage times $t_i$:

$$\text{latency}\approx\sum_i t_i,\qquad \text{throughput}=\frac{1}{\max_i t_i}$$

**Example:** 4 ms capture and preprocessing, 8 ms NPU inference, and 2 ms post-processing give a throughput of $1/8\text{ ms}=125$ frames per second with about 14 ms end-to-end latency (plus queuing). Speeding up the slowest stage is the only way to raise throughput. Double buffering keeps every stage busy.

```mermaid
flowchart LR
    S["Accelerometer and current sensors"] --> ADC["ADC with DMA double buffer"]
    ADC --> DSP["DSP: windowing, FIR, FFT, feature extraction"]
    DSP --> NPU["NPU: autoencoder or classifier inference"]
    NPU --> CPU["CPU: decision logic, thresholds, OPC UA or MQTT publish"]
    CPU --> ACT["Alarm, derating, or maintenance request"]
    CPU -. "plausibility and watchdog" .-> NPU
```

#### Choosing an Accelerator

```mermaid
flowchart TD
    A["New workload"] --> B{"Mostly filters, transforms, or control math"}
    B -- Yes --> C["DSP or MCU DSP extension, optionally CORDIC or FMAC"]
    B -- No --> D{"Neural-network inference with supported operators"}
    D -- Yes --> E{"Tight power or cost budget"}
    E -- Yes --> F["NPU or microNPU with INT8 model"]
    E -- No --> G["NPU or GPU, choose by operator coverage and software stack"]
    D -- No --> H{"Massively data-parallel custom kernels or mixed vision pipeline"}
    H -- Yes --> I["GPU"]
    H -- No --> J{"Hard real-time I/O or custom datapath"}
    J -- Yes --> K["FPGA or dedicated logic"]
    J -- No --> L["Stay on CPU"]
```

---

### Real-Time Behavior, Benchmarking, and Thermals

#### Latency Budget

The control-relevant latency of an accelerated inference path is:

$$t_{path}=t_{acq}+t_{pre}+t_{xfer}+t_{infer}+t_{post}+t_{act}$$

Each term needs a **worst-case** bound validated by measurement. For a closed control loop, add the sensor-to-actuator delay to the control design, because delay reduces phase margin.

#### Measuring Latency Distributions

Report percentiles and the maximum over many runs after a warm-up period. The first invocation often includes lazy initialization, engine building, or cache fills.

**Example**

```python
import time
import numpy as np

for _ in range(50):                      # warm-up
    interp.invoke()

lat_ms = []
for _ in range(2000):
    t0 = time.perf_counter_ns()
    interp.invoke()
    lat_ms.append((time.perf_counter_ns() - t0) / 1e6)

lat = np.array(lat_ms)
print("p50 %.2f  p95 %.2f  p99 %.2f  p99.9 %.2f  max %.2f (ms)"
      % (*np.percentile(lat, [50, 95, 99, 99.9]), lat.max()))
```

Measure with the full system loaded (camera, network, other accelerators), not in isolation.

#### Benchmarks and Profilers

| Tool or Suite | Purpose |
| --- | --- |
| MLPerf Tiny and MLPerf Inference (edge) | Standardized comparison of ML inference latency and energy across devices |
| Vendor profilers (for example, Nsight Systems, runtime trace tools, NPU cycle reports from compilers) | Per-layer time, utilization, and memory traffic |
| On-target cycle counters and trace (for example, the DWT cycle counter on Cortex-M3/M4/M7) | Cycle-accurate measurement of DSP kernels |
| Power monitors and on-board sensors (for example, `tegrastats` on Jetson) | Clocks, utilization, and power |

#### Thermal and Power Behavior

- Dynamic power follows $P_{dyn}=\alpha C V^{2} f$ (switching activity $\alpha$, capacitance $C$, voltage $V$, frequency $f$), so accelerators use dynamic voltage and frequency scaling (DVFS) and throttle when hot.
- A burst benchmark can overstate performance. Test sustained operation at the highest expected enclosure temperature.
- Power-gate idle accelerators in battery or energy-harvesting devices, and account for wake-up latency.

---

### Industry 4.0 Application Patterns

| Use Case | Accelerator Roles | Design Notes |
| --- | --- | --- |
| Predictive maintenance (vibration, current, acoustic) | DSP: filtering and FFT. NPU: anomaly detection or classification. CPU: decision and telemetry. | Window features on the DSP keep the NPU model small. Publish results upstream, not raw streams. |
| Machine-vision inspection | GPU or NPU: detection and segmentation. GPU: resizing, color conversion, and post-processing. | Fixed frame latency and deterministic triggering matter more than peak fps. |
| Autonomous mobile robots and cobots | GPU: SLAM, depth, and perception. Real-time cores: motion control. | Keep safety functions on certified, deterministic hardware. |
| Motor and drive control | DSP or control accelerator: Clarke/Park transforms, PI loops, filters. | Hard deadline per PWM period. |
| Keyword spotting and voice interfaces on factory HMIs | Low-power DSP or microNPU | Always-on sensing at milliwatt scale. |
| Radar, ultrasonic, and lidar processing | DSP: FFT chains. GPU or NPU: detection. | Streaming, fixed-rate processing. |
| Digital twin and hardware-in-the-loop simulation | GPU: parallel simulation. FPGA: hard real-time plant models. | Match fixed-step deterministic timing. |
| Sensor fusion at the edge | DSP and CPU: filtering. NPU: learned fusion. | Timestamp sensors in hardware. |

---

### Reliability, Safety, and Security

#### Reliability

- Soft errors (bit flips in SRAM or registers caused by radiation or marginal supply) can corrupt weights, activations, or intermediate results without a crash (**silent data corruption**). Mitigations include ECC memory, parity on buffers, periodic weight checksums, and redundant execution of critical inferences.
- Plan for device lifetimes of 10 to 20 years in industrial equipment. Archive toolchain versions, model files, calibration data, and benchmark results so builds are reproducible.

#### Functional Safety

- Standards such as IEC 61508 and ISO 13849 assume deterministic, analyzable behavior. Learned models are hard to verify exhaustively, and guidance for applying these standards to machine-learning components is still evolving [Inference].
- A common architecture uses the ML accelerator as an **advisory or performance channel** and a separate deterministic, safety-rated monitor (limits, plausibility checks, rule-based logic) to enforce safe states.
- Use output sanity checks: confidence thresholds, range checks, temporal consistency, and a fallback behavior when the accelerator times out or returns invalid data.

#### Security

| Threat | Mitigation |
| --- | --- |
| Model theft or tampering | Encrypt and sign model files, use secure boot and hardware key storage |
| Malicious or buggy DMA from accelerators | IOMMU/SMMU with least-privilege mappings |
| Adversarial inputs (crafted sensor or image patterns) | Input validation, redundancy across sensors, robustness testing |
| Compromised firmware or NPU command stream | Signed updates, rollback protection, verified driver stacks |
| Shared-resource side channels | Isolate critical workloads, restrict multi-tenant access |
| Network exposure of inference services | Segmentation and authentication in line with IEC 62443 practices |

---

### Accelerator Selection Criteria

| Criterion | Questions to Ask |
| --- | --- |
| Workload fit | Is it signal processing, dense tensor math, or custom parallel code? Are all model operators supported? |
| Latency and determinism | What is the worst-case latency budget, and what is the measured p99.9 latency on target? |
| Throughput | How many frames, windows, or samples per second at required precision? |
| Energy | What is the power envelope, and what is the measured sustained (not peak) efficiency? |
| Memory | Is on-chip SRAM sufficient, or will DRAM bandwidth become the bottleneck? |
| Precision | Does INT8 meet accuracy targets, and is QAT available? |
| Software stack | Are compilers, runtimes, and profilers mature, supported, and license-compatible? |
| Integration | Is there hardware coherency, IOMMU support, and enough interconnect bandwidth? |
| Safety and security | What monitoring, isolation, and secure-boot features exist? |
| Lifecycle | Is the part guaranteed for the product's lifetime, and is the toolchain maintained? |

---

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Judging by peak TOPS | Real throughput far below datasheet | Benchmark the actual model end to end, and check layer utilization |
| Ignoring data movement | Accelerator idle, bandwidth saturated | Fuse operators, keep tensors in SRAM, use DMA and double buffering |
| Offloading tiny kernels | Slower than the CPU | Compute the break-even with setup and transfer costs |
| Unsupported operators fall back silently | Unexpected CPU load and latency | Inspect the compiled graph partitioning, and modify the model |
| Poor calibration data | Accuracy drop after quantization | Use representative data including rare and fault conditions, consider QAT |
| Missing cache maintenance | Stale or corrupted buffers | Clean before handoff, invalidate before reading, or use non-cacheable regions |
| Benchmarking cold or in isolation | Optimistic latency | Warm up, load the whole system, report tail latency |
| Thermal throttling | Performance drops after minutes | Test sustained operation at the worst-case temperature |
| Fixed-point overflow on DSP | Wrap-around artifacts | Add headroom, use guard bits and saturation |
| Warp divergence or uncoalesced access on GPU | Low utilization | Restructure data layout and branches |
| Running safety-critical logic on an uncertified accelerator | Unverifiable behavior | Keep a deterministic safety channel and monitor ML outputs |
| Unconfined accelerator DMA | Memory corruption risk | Enable IOMMU protection and validate command streams |
| Framework or driver version drift | Changed accuracy or latency after update | Pin versions, and re-run regression benchmarks for each release |

---

**Conclusion**

DSPs, GPUs, and NPUs let embedded CPS meet compute demands that a CPU alone cannot deliver within real-time and power limits. DSPs give predictable, efficient signal processing. GPUs provide flexible massive parallelism for vision and custom kernels. NPUs deliver the best efficiency for quantized neural networks within their operator sets. Good designs use the roofline model and offload break-even analysis to decide what to accelerate, pipeline stages across units, and quantize and compile models with representative calibration data. They also measure sustained tail latency under thermal and system load, and keep deterministic monitoring around learned components.

**Related Topics**

- Roofline analysis and performance modeling for heterogeneous SoCs
- Quantization-aware training, pruning, and model compression for edge deployment
- Compiler stacks for accelerators (TVM, MLIR-based flows, vendor compilers)
- TinyML on microcontrollers with Helium and microNPUs
- Fixed-point DSP algorithm design and CMSIS-DSP optimization
- CUDA and OpenCL optimization (memory hierarchy, streams, graphs)
- Cache coherency, IOMMU/SMMU, and DMA architectures
- Real-time scheduling and mixed-criticality partitioning (hypervisors, safety islands)
- Safety assurance for machine-learning components in industrial systems
- FPGA-based and hybrid accelerators for deterministic I/O and custom datapaths
- Energy measurement and power management for edge AI