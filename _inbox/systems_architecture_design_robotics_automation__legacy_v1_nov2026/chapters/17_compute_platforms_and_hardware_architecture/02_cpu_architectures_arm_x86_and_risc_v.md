## CPU Architectures: ARM, x86 and RISC V


### Overview and Motivation

A **CPU architecture** (more precisely, an **instruction set architecture**, ISA) is the contract between software and processor hardware. It defines the instructions, registers, data types, addressing modes, privilege levels, exception behavior, and memory ordering rules that a compiler, operating system, and hypervisor can rely on. Three ISA families cover nearly all robotics and automation compute:

- **ARM (Arm architecture):** a licensed RISC architecture with three profiles (A for application, R for real-time, M for microcontroller). It dominates embedded, mobile, and edge-AI platforms, and is growing in servers.
- **x86 / x86-64:** a CISC architecture from Intel and AMD with a very large software base. It dominates desktops, workstations, servers, and industrial PCs.
- **RISC-V:** an open, modular RISC ISA governed by RISC-V International. It is growing fast in microcontrollers, embedded controllers inside other chips, and custom accelerators, with application-class cores emerging.

For a Systems Architecture & Design (Robotics & Automation) practitioner, the ISA decision is coupled to timing determinism, compute throughput, power, software ecosystem, functional safety, licensing, and supply chain.

**Key Points**

- The ISA defines what software can do. The **microarchitecture** (pipeline depth, issue width, caches, predictors) defines how fast and how efficiently a particular chip does it. Two chips with the same ISA can differ by orders of magnitude in performance and power.
- Observed differences in performance per watt between ARM, x86, and RISC-V products are dominated by design target, process node, and integration rather than by the ISA alone [Inference].
- Robots commonly mix architectures: for example Cortex-M or RISC-V microcontrollers for motor and safety loops, an ARM SoC on the robot, and x86 workstations for simulation and training. This makes cross-compilation, multi-architecture containers, and portability discipline essential.

### Foundational Concepts (Refresher)

**ISA vs. microarchitecture.** The ISA is the programmer-visible specification. The microarchitecture is the hidden implementation (how instructions are fetched, decoded, scheduled, and executed). Binary compatibility is defined at the ISA level.

**RISC vs. CISC.** RISC ISAs use a *load/store* model (only load and store instructions access memory), uniform instruction formats, and many registers, which simplifies pipelining. CISC ISAs such as x86 allow memory operands in arithmetic instructions and use variable-length encodings. Modern x86 cores decode complex instructions into internal **micro-operations (µops)**, so the execution core looks RISC-like internally.

**Performance equation.**

$$T_{exec} = \frac{N_{instr} \times CPI}{f_{clk}} = \frac{N_{instr}}{IPC \times f_{clk}}$$

with instruction count $N_{instr}$ (set by ISA and compiler), cycles per instruction $CPI$ (set by microarchitecture and memory system), and clock frequency $f_{clk}$ (set by circuit design, process, and power budget). $IPC = 1/CPI$ is instructions per cycle.

**Branch penalty model.** Mispredicted branches flush the pipeline and add to CPI:

$$CPI = CPI_{base} + f_{br}\cdot m \cdot P_{mp}$$

where $f_{br}$ is the fraction of instructions that are branches, $m$ is the misprediction rate, and $P_{mp}$ is the penalty in cycles.

**Memory consistency model.** The rules that define which orderings of loads and stores by one core can be observed by other cores. A **strong** model (x86 Total Store Order, TSO) permits few reorderings. A **weak** model (ARM, RISC-V RVWMO) permits many, so software needs explicit barriers or acquire/release operations for correct synchronization.

**Privilege levels and virtual memory.** Hardware-enforced modes (user, kernel, hypervisor, firmware) separate untrusted and trusted code. A memory management unit (MMU) translates virtual to physical addresses through page tables, cached in a translation lookaside buffer (TLB), and enforces per-page permissions. A memory protection unit (MPU) provides region-based protection without address translation, which is common in microcontrollers.

**Application Binary Interface (ABI).** The convention for calling functions (which registers carry arguments, who saves which registers), data layout, and system calls. Code compiled for one ABI cannot be linked with code for another, even on the same ISA.

### Landscape Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="900" height="450" role="img" aria-label="ISA landscape and layering (svg_diagram)">
<title>ISA Landscape and Layering (svg_diagram)</title>
<rect x="0" y="0" width="900" height="450" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">ISA Landscape and Layering (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<rect x="40" y="50" width="820" height="46" rx="8" fill="#eeeeee" stroke="#777777" />
<text x="450" y="78" text-anchor="middle" font-weight="bold">Software: applications, ROS 2, OS, compilers (GCC, LLVM)</text>



```
<rect x="40" y="126" width="820" height="46" rx="8" fill="#1f3a5f" stroke="#0d1f36" />
<text x="450" y="154" text-anchor="middle" fill="#ffffff" font-weight="bold">ISA contract: instructions, registers, privilege, memory model, ABI</text>
```

</g>
<g stroke="#444444" stroke-width="1.8" fill="none" marker-end="url(#ar1)">
<path d="M450 96 V124" />
<path d="M170 172 V206" />
<path d="M450 172 V206" />
<path d="M730 172 V206" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<rect x="40" y="208" width="260" height="150" rx="8" fill="#dbe9f9" stroke="#3a6ea5" />
<text x="170" y="232" text-anchor="middle" font-weight="bold" font-size="14">ARM</text>
<text x="170" y="254" text-anchor="middle">Licensed by Arm Ltd</text>
<text x="170" y="274" text-anchor="middle">A / R / M profiles</text>
<text x="170" y="294" text-anchor="middle">AArch64: fixed 32-bit, 31 GPRs</text>
<text x="170" y="314" text-anchor="middle">Weak memory model</text>
<text x="170" y="334" text-anchor="middle">Cortex, Neoverse, custom cores</text>



```
<rect x="320" y="208" width="260" height="150" rx="8" fill="#fdf0d5" stroke="#c48a1a" />
<text x="450" y="232" text-anchor="middle" font-weight="bold" font-size="14">x86-64</text>
<text x="450" y="254" text-anchor="middle">Intel and AMD</text>
<text x="450" y="274" text-anchor="middle">Variable length 1–15 bytes</text>
<text x="450" y="294" text-anchor="middle">16 GPRs, decoded to micro-ops</text>
<text x="450" y="314" text-anchor="middle">Strong TSO memory model</text>
<text x="450" y="334" text-anchor="middle">Core, Xeon, Ryzen, Atom</text>

<rect x="600" y="208" width="260" height="150" rx="8" fill="#e3f4e1" stroke="#4c9a45" />
<text x="730" y="232" text-anchor="middle" font-weight="bold" font-size="14">RISC-V</text>
<text x="730" y="254" text-anchor="middle">Open standard, royalty-free ISA</text>
<text x="730" y="274" text-anchor="middle">Modular: base + extensions</text>
<text x="730" y="294" text-anchor="middle">32-bit + optional 16-bit C</text>
<text x="730" y="314" text-anchor="middle">Weak RVWMO memory model</text>
<text x="730" y="334" text-anchor="middle">Rocket, CVA6, SiFive, XuanTie</text>
```

</g>
<g stroke="#444444" stroke-width="1.8" fill="none" marker-end="url(#ar1)">
<path d="M170 358 V386" />
<path d="M450 358 V386" />
<path d="M730 358 V386" />
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<rect x="40" y="388" width="820" height="46" rx="8" fill="#f2f2f2" stroke="#777777" />
<text x="450" y="416" text-anchor="middle" font-weight="bold">Microarchitecture and silicon: pipelines, caches, predictors (differ widely within one ISA)</text>
</g>
</svg>

### Microarchitecture Concepts Shared by All Three ISAs

The same microarchitectural ideas appear in high-performance cores of every ISA.

- **Front end:** instruction fetch, branch prediction (direction predictors, branch target buffers, return-address stacks), and decode. Decoding fixed-width instructions (AArch64, RISC-V without the C extension) is simpler to widen than decoding variable-length x86. x86 designs add a **µop cache** to bypass repeated decoding.
- **Back end:** register renaming, a reorder buffer (ROB), schedulers, execution ports, and a load/store unit. Out-of-order execution hides latency at the cost of area, power, and timing variability.
- **In-order cores:** simpler, smaller, more predictable timing, used as "little" cores (for example Cortex-A5x, many RISC-V embedded cores) and in microcontrollers.
- **Simultaneous multithreading (SMT):** two or more hardware threads share one core's execution resources. It raises throughput, but introduces timing interference and side-channel risk, so real-time systems often disable it.
- **Heterogeneous clusters:** combining high-performance and high-efficiency cores (Arm big.LITTLE and DynamIQ, Intel performance and efficiency cores, AMD compact cores). Schedulers must place real-time threads deliberately.
- **Speculative execution:** predictors let cores execute ahead of unresolved branches. This produced the class of **transient-execution side channels** (Spectre and Meltdown families) that affect cores from all three architectures to varying degrees, and that require hardware and software mitigations, some of which cost performance.

**Key Points**

- ISA choice affects decode complexity, code density, and the number of instructions for a task, but a wide out-of-order core reaches high IPC on any ISA given enough design investment.
- For hard real-time use, the relevant question is how *predictable* the core and memory system are, not how fast they are on average.

### ARM Architecture

#### History, Licensing, and Profiles

Arm Ltd licenses in two main ways. An **IP (core) license** grants the right to use designs such as Cortex or Neoverse cores. An **architecture license** grants the right to implement the ISA with a custom microarchitecture, which vendors such as Apple and Qualcomm use. Silicon vendors then add their own peripherals, interconnect, and accelerators to form SoCs. Arm collects license fees and per-chip royalties.

| Profile | Targets | Key traits | Examples |
| --- | --- | --- | --- |
| **A** (Application) | Linux, Android, hypervisors, rich OS | MMU, caches, out-of-order or in-order, SIMD, virtualization | Cortex-A55, A76, A78, X-series, Neoverse |
| **R** (Real-time) | Safety-critical, deterministic control | Fast interrupt response, tightly coupled memory, MPU, lockstep options, ECC | Cortex-R5, R52, R82 |
| **M** (Microcontroller) | Low-power control | Thumb-2 only, NVIC, small footprint, optional TrustZone-M | Cortex-M0+, M4, M7, M33, M55 |

#### Architecture Versions

- **Armv7** had A32 (Arm) and T32 (Thumb/Thumb-2) instruction sets, with 32-bit registers.
- **Armv8-A** (2011 announcement) introduced **AArch64** (the 64-bit execution state with the **A64** instruction set) while retaining **AArch32** for compatibility. Many recent application cores drop AArch32 support at the user level [Unverified: check the specific core].
- **Armv9-A** (2021) builds on Armv8-A and adds SVE2 as a baseline, plus security features such as the Realm Management Extension (RME), which underpins Arm's Confidential Compute Architecture.
- **Armv8-R / Armv9-R** extend the real-time profile with virtualization support at EL2 and, in AArch64 variants, 64-bit addressing.
- **Armv8-M / Armv8.1-M** extend the microcontroller profile with TrustZone-M and the Helium vector extension (M-profile Vector Extension).

#### AArch64 Programmer's Model

- **31 general-purpose registers** X0 to X30 (W0 to W30 are the lower 32 bits), plus a zero register (XZR/WZR) and a separate stack pointer. X30 is the link register. The program counter is not a general register.
- **32 SIMD/floating-point registers** V0 to V31, each 128 bits wide.
- **Fixed 32-bit instruction width** in A64, which simplifies decode. Condition flags (N, Z, C, V) are set by flag-setting instructions, and conditional branch and conditional select instructions consume them. A64 dropped the broad per-instruction predication of A32.
- **Addressing modes** include base plus offset, pre-index, post-index, and register offset, which make pointer-walking loops compact.
- **Exception levels:** EL0 (user), EL1 (OS kernel), EL2 (hypervisor), EL3 (secure monitor firmware). TrustZone divides execution into a Secure and a Non-secure world, and RME adds a Realm world for confidential virtual machines.
- **Weakly ordered memory model.** Loads and stores may be reordered unless barriers (`dmb`, `dsb`, `isb`) or acquire/release instructions (`ldar`, `stlr`) are used. Atomic read-modify-write operations use either load-exclusive/store-exclusive pairs or single-instruction **Large System Extension (LSE)** atomics (`ldadd`, `cas`, `swp`), available from Armv8.1.

#### Notable Extensions

| Extension | Purpose |
| --- | --- |
| **NEON (Advanced SIMD)** | Fixed 128-bit SIMD for signal processing, vision kernels |
| **SVE / SVE2** | Scalable vectors, 128 to 2048 bits in 128-bit steps, vector-length agnostic code with per-lane predicates |
| **SME** | Scalable Matrix Extension for matrix and ML workloads |
| **Pointer Authentication (PAC)** | Cryptographic signatures on pointers to resist return-oriented programming |
| **Branch Target Identification (BTI)** | Restricts indirect-branch targets to marked landing pads |
| **Memory Tagging Extension (MTE)** | Hardware-assisted detection of memory-safety bugs |
| **Dot-product, BF16, FP16 instructions** | Quantized and reduced-precision neural-network inference |

Which extensions are present depends on the core and silicon vendor, so check the device documentation.

#### ARM in Robotics and Automation

- **Microcontrollers:** STM32, NXP, TI, Renesas, and Nordic parts built on Cortex-M cores run motor drives, sensor hubs, and battery management.
- **Real-time and safety:** Cortex-R cores (often in lockstep) appear in automotive and industrial safety controllers.
- **Application SoCs:** single-board computers (for example Raspberry Pi 5 with Cortex-A76 cores), NXP i.MX, TI Sitara and Jacinto, Renesas R-Car, and NVIDIA Jetson modules (Jetson Orin uses Cortex-A78AE cores). Newer Jetson generations use newer Arm cores [Unverified: confirm current module specifications before design decisions].
- **Platform standardization:** server-class Arm systems follow standards such as SBSA (Server Base System Architecture) and boot via UEFI and ACPI. Embedded systems typically describe hardware with a **device tree**.

### x86 Architecture

#### History and Structure

x86 began with the 16-bit 8086 (1978), extended to 32 bits (IA-32, 80386) and then to 64 bits. **x86-64 (AMD64)** was introduced by AMD in 2003 and adopted by Intel. Backward compatibility is a defining trait: modern processors still boot in 16-bit real mode before firmware transitions the system to 64-bit long mode. Intel, AMD, and a small number of other vendors hold the licenses to produce x86 processors, which concentrates the supply chain in few suppliers.

#### x86-64 Programmer's Model

- **16 general-purpose 64-bit registers** (RAX, RBX, RCX, RDX, RSI, RDI, RBP, RSP, R8 to R15) with legacy sub-register names (EAX, AX, AL, and so on), plus RIP and RFLAGS.
- **Vector registers:** 16 XMM registers (128-bit) with SSE, widened to YMM (256-bit) with AVX, and ZMM (512-bit, with 32 registers) with AVX-512.
- **Variable-length instructions of 1 to 15 bytes.** Most arithmetic instructions accept a memory operand, so a load and an add can be one instruction. Two-operand destructive forms were common in legacy encodings, and the VEX/EVEX encodings of AVX add three-operand forms.
- **Privilege rings 0 to 3**, where operating systems use ring 0 (kernel) and ring 3 (user). Hardware virtualization (Intel VT-x, AMD-V) adds a root and non-root distinction. System Management Mode (SMM) is a highly privileged firmware execution mode that preempts the OS.
- **Memory model x86-TSO.** Loads are not reordered with other loads, stores are not reordered with other stores, but a load may complete before an earlier store to a different address because of the store buffer. Explicit `mfence` or `lock`-prefixed instructions restore full ordering when needed.
- **Segmentation** is mostly vestigial in 64-bit mode, and paging (4-level, optionally 5-level) provides virtual memory.

#### SIMD and Matrix Extensions

| Extension | Width | Notes |
| --- | --- | --- |
| SSE, SSE2 to SSE4.2 | 128-bit | Baseline for x86-64 (SSE2 is mandatory in x86-64) |
| AVX, AVX2, FMA | 256-bit | Widespread in desktop and server parts |
| AVX-512 | 512-bit | Masking, more registers. Availability varies across product generations |
| AMX | Tile-based | Matrix operations for AI inference in some server processors |
| AVX10, APX | Announced extensions | AVX10 aims to unify vector features. APX adds 16 more general registers and three-operand forms [Unverified: confirm current hardware availability] |

Because feature availability varies by product, software commonly uses runtime detection (the `cpuid` instruction) or compiles to **microarchitecture levels** (x86-64-v1 through v4, as exposed by GCC and LLVM `-march` options).

#### x86 Platform Characteristics Relevant to Robotics

- **Platform standardization:** PCIe enumeration, ACPI, UEFI, and mature drivers make x86 systems easy to bring up with general-purpose Linux, Windows, and ROS 2 distributions.
- **High single-thread performance and large memory** suit simulation, planning, SLAM back ends, and model training.
- **Determinism challenges:** firmware SMIs, deep power states (C-states), frequency scaling, and SMT add latency jitter. Mitigations include CPU isolation, disabling deep C-states, fixing frequencies, pinning real-time threads, and using vendor real-time features such as cache partitioning (Intel Resource Director Technology) and time-coordinated computing modes [Unverified: feature availability varies by processor and firmware].
- **Industrial PCs** use Intel Core and Atom-class or AMD Ryzen Embedded processors in fanless, wide-temperature designs with long-lifecycle supply commitments.
- **Power:** typical embedded x86 parts span a few watts to tens of watts, with desktop and server parts far higher.

### RISC-V Architecture

#### Origin and Governance

RISC-V began at UC Berkeley around 2010. The specification is maintained by **RISC-V International**, a non-profit, and the ISA itself is open and royalty-free. Companies still license or sell *implementations* (cores), or build open-source ones. This separates the ISA (free) from the implementation (free or commercial).

#### Modular ISA Structure

RISC-V defines a small mandatory base and optional standard extensions. A core is described by an ISA string such as `rv64imafdc_zicsr_zifencei`.

| Component | Meaning |
| --- | --- |
| **RV32I, RV64I** | Base integer ISA with 32 registers (x0 to x31), 32-bit or 64-bit. RV128I is defined in draft form |
| **RV32E, RV64E** | Reduced base with 16 registers for very small cores |
| **M** | Integer multiply and divide |
| **A** | Atomic instructions (load-reserved/store-conditional, atomic memory operations) |
| **F, D, Q** | Single-, double-, quad-precision floating point |
| **C** | Compressed 16-bit instructions, for code density |
| **V** | Vector extension (vector-length agnostic) |
| **B (Zba, Zbb, Zbc, Zbs)** | Bit manipulation |
| **H** | Hypervisor extension |
| **Zicsr, Zifencei** | Control/status register access, instruction-fetch fence |
| **G** | Shorthand for IMAFD plus Zicsr and Zifencei |

Standard naming uses the letters for older extensions and `Z`-prefixed names for newer, finer-grained ones.

#### Programmer's Model

- **32 integer registers.** Register x0 is hard-wired to zero, which eliminates many special instructions (for example a move is an add with x0, and a no-operation is an add of x0 to x0). The ABI names are `ra` (return address), `sp`, `a0` to `a7` (arguments), `t0` to `t6` (temporaries), and `s0` to `s11` (saved).
- **No condition flags.** Comparisons are folded into branches (`beq`, `bne`, `blt`, `bge`), and set-less-than instructions produce a 0 or 1 in a register. This removes flag dependencies, but means some multi-word arithmetic (carry propagation) takes more instructions.
- **Instruction encoding:** 32-bit base instructions in a small number of regular formats, with optional 16-bit compressed instructions. The encoding scheme reserves space for longer instructions.
- **Load/store architecture** with simple addressing (base plus 12-bit offset). Address generation for larger offsets takes extra instructions, and fused or macro-op techniques in high-performance cores reduce the cost.
- **Little-endian** as the base definition.
- **Memory model RVWMO** (RISC-V Weak Memory Ordering), with an optional **Ztso** extension for total store order, which eases porting of x86-style code. Atomics carry acquire and release bits (`.aq`, `.rl`), and the `fence` instruction orders memory accesses.
- **Misaligned accesses** may be handled in hardware, trapped and emulated by firmware, or forbidden, depending on the implementation. This is a notable portability difference from x86.

#### Privilege, Memory, and Interrupts

- **Privilege modes:** Machine (M, highest, mandatory), Supervisor (S), and User (U). The H extension adds virtualized supervisor modes.
- **Physical Memory Protection (PMP)** provides region-based access control enforced for S and U modes (and optionally M mode), similar in spirit to an MPU. Enhanced PMP variants strengthen isolation.
- **Virtual memory:** page-based schemes **Sv32, Sv39, Sv48, Sv57** with increasing address width.
- **Interrupt controllers:** the original **CLINT** and **PLIC** are being superseded by the **ACLINT** timer and software-interrupt specification and the **Advanced Interrupt Architecture (AIA)**. Low-latency, vectored, prioritized interrupt handling for microcontrollers is covered by the **CLIC** specification, and its adoption varies by implementation [Unverified: check which interrupt architecture a specific core implements].

#### Profiles and Platforms

Because extension choice is open-ended, fragmentation is a risk. **Profiles** (for example RVA20, RVA22, RVA23 for application processors) pin a mandatory set of extensions so that software can target a known baseline. RVA23 makes the vector extension mandatory and was ratified in the second half of 2024, to my knowledge [Unverified: confirm the current profile status on the RISC-V International site]. **Platform specifications** (such as the OS-A platform and server SoC specifications) standardize boot, interrupts, and device discovery so that a generic operating system image can run across compliant hardware.

#### Custom Extensions

The ISA reserves opcode spaces for vendor-defined **custom instructions**, which lets a designer add domain-specific operations (for example a motor-control primitive, a CRC, a DSP multiply-accumulate). This is a major attraction for specialized controllers and accelerators, but custom instructions need compiler, assembler, and simulator support, and they reduce binary portability.

#### Implementations and Ecosystem

| Category | Examples (illustrative) |
| --- | --- |
| Open-source cores | Rocket and BOOM (Berkeley, via the Chipyard framework), CVA6 and CV32E40P (OpenHW/CORE-V), Ibex (lowRISC), PicoRV32, VexRiscv, Hazard3 |
| Commercial cores | SiFive, Andes, Codasip, T-Head XuanTie, Tenstorrent, and others |
| Microcontrollers | Espressif ESP32-C series, Raspberry Pi RP2350 (Hazard3 RISC-V cores alongside Cortex-M33 cores), WCH and GigaDevice parts |
| Single-board computers | StarFive VisionFive 2, Milk-V boards, SiFive development boards |
| Soft cores | RISC-V cores instantiated in FPGA fabric, including vendor-supplied soft-core IP |

The software ecosystem includes upstream GCC and LLVM support, mainline Linux, QEMU, and several distributions with `riscv64` ports (Debian added riscv64 as an official release architecture in recent releases [Unverified: confirm current status]). Maturity for application-class systems is improving rapidly but still trails ARM and x86 in vendor drivers, optimized libraries, and commercial tooling.

[Inference] RISC-V cores are also widely used as embedded control processors inside larger SoCs, accelerators, and storage controllers, where the goal is a cheap, customizable control core, not a general-purpose application processor. Specific product claims should be checked against vendor documentation.

#### Functional Safety and Verification

Several vendors offer RISC-V cores with functional-safety documentation aimed at ISO 26262 and IEC 61508 use [Unverified: verify the certification scope and integrity level for any specific product]. The ISA has a formal specification (the Sail model) and open compliance test suites, which helps verification. Custom extensions, however, fall outside the standard compliance suites and must be verified separately.

### Side-by-Side Comparison

| Attribute | ARM (AArch64) | x86-64 | RISC-V (RV64) |
| --- | --- | --- | --- |
| Governance | Arm Ltd (proprietary, licensed) | Intel, AMD (proprietary, cross-licensed) | RISC-V International (open standard) |
| ISA cost | License and royalty | Not licensable to most new entrants | No ISA fee (core IP may cost) |
| Style | RISC, load/store | CISC, µop-based internally | RISC, load/store |
| Instruction length | 4 bytes (A64). 2 or 4 bytes (T32, M-profile) | 1 to 15 bytes | 4 bytes, 2 bytes with C extension |
| Integer registers | 31 plus zero register | 16 (32 with APX) | 32 (x0 fixed zero) |
| Condition flags | Yes (NZCV) | Yes (RFLAGS) | No |
| Memory operands in ALU ops | No | Yes | No |
| Memory model | Weak | Strong (TSO) | Weak (RVWMO), optional TSO |
| Vector/SIMD | NEON (128-bit), SVE/SVE2 (scalable), SME | SSE, AVX, AVX-512, AMX | V extension (scalable) |
| Privilege | EL0 to EL3, TrustZone, RME | Rings 0 to 3, VMX/SVM, SMM | U, S, M, optional H |
| Real-time profile | Cortex-R and Cortex-M | No dedicated profile (tuning required) | Embedded cores with low-latency interrupts (CLIC) |
| Custom instructions | Limited (architecture licensees, and some Cortex-M custom instruction support) | Not available | Designed for it |
| Software ecosystem | Very mature, embedded and mobile, growing server | Most mature for PC, server, simulation | Growing, strongest in embedded and Linux basics |
| Typical robotics role | MCU, safety, and edge-AI SoC | Workstation, industrial PC, simulation | MCU, embedded control, emerging application cores |

### Calling Conventions

Integer and pointer argument registers differ, so assembly and foreign-function code must respect the ABI.

| Architecture and ABI | Integer argument registers | Return register | Stack pointer |
| --- | --- | --- | --- |
| AArch64 (AAPCS64) | X0 to X7 | X0 | SP |
| x86-64 System V (Linux, macOS) | RDI, RSI, RDX, RCX, R8, R9 | RAX | RSP |
| x86-64 Microsoft | RCX, RDX, R8, R9 | RAX | RSP |
| RISC-V (LP64D) | a0 to a7 | a0 | sp (x2) |

### Worked Examples

#### Example 1: The Same Function Compiled for Three ISAs

C source:

```c
long sum(const long *a, long n) {
    long s = 0;
    for (long i = 0; i < n; i++) s += a[i];
    return s;
}
```

**AArch64** (`x0` = `a`, `x1` = `n`):



```
sum:
    mov   x2, #0            // s = 0
    cbz   x1, .done         // n == 0 ?
.loop:
    ldr   x3, [x0], #8      // x3 = *a; a += 8 (post-index)
    add   x2, x2, x3
    subs  x1, x1, #1        // sets flags
    b.ne  .loop
.done:
    mov   x0, x2
    ret
```

**x86-64** (System V, Intel syntax, `rdi` = `a`, `rsi` = `n`):



```
sum:
    xor   eax, eax          ; s = 0
    test  rsi, rsi
    jle   .done             ; n <= 0
.loop:
    add   rax, [rdi]        ; load and add in one instruction
    add   rdi, 8
    dec   rsi
    jnz   .loop
.done:
    ret
```

**RISC-V RV64** (`a0` = `a`, `a1` = `n`):



```
sum:
    li    t0, 0             # s = 0
    blez  a1, .done
.loop:
    ld    t1, 0(a0)
    add   t0, t0, t1
    addi  a0, a0, 8
    addi  a1, a1, -1
    bnez  a1, .loop         # compare-and-branch, no flags
.done:
    mv    a0, t0
    ret
```

**Output** (static observations)

| Observation | ARM | x86-64 | RISC-V |
| --- | --- | --- | --- |
| Instructions in loop body | 4 | 4 | 5 |
| Load fused with add | No | Yes (memory operand) | No |
| Pointer increment | Folded into load (post-index) | Separate add | Separate addi |
| Loop condition | Flags from `subs` | Flags from `dec` | Register compare in branch |

x86 cores typically fuse `dec` with `jnz` (macro-fusion), and RISC-V high-performance cores can fuse adjacent instruction pairs, so static instruction counts do not directly predict cycles. Optimizing compilers also unroll and vectorize this loop differently on each target, so this example illustrates encoding style and is not a benchmark.

#### Example 2: Comparing Cores by Throughput and Efficiency

Two hypothetical cores run the same workload (instruction counts assumed comparable for this illustration).

| Core | $f_{clk}$ | IPC | Throughput ($f_{clk}\times IPC$) | Power | Efficiency |
| --- | --- | --- | --- | --- | --- |
| X (wide out-of-order) | 3.0 GHz | 3.0 | 9.0 GIPS | 15 W | $9.0/15 = 0.60$ GIPS/W |
| Y (narrow, efficiency-oriented) | 2.0 GHz | 2.5 | 5.0 GIPS | 4 W | $5.0/4 = 1.25$ GIPS/W |

Core X is 1.8 times faster, and core Y is about 2.1 times more energy-efficient. The better choice depends on whether the workload is latency-critical (favoring X) or throughput per joule on a battery (favoring Y). The numbers are illustrative and do not describe any specific product.

**Branch misprediction effect:** with $CPI_{base}=0.5$, $f_{br}=0.2$, $m=0.05$, and $P_{mp}=15$ cycles:

$$CPI = 0.5 + 0.2 \times 0.05 \times 15 = 0.5 + 0.15 = 0.65 \quad\Rightarrow\quad IPC \approx 1.54$$

Branch misprediction costs about 23% of the ideal throughput here. Reducing $m$ (better predictors) or $P_{mp}$ (shorter pipelines) are the microarchitectural levers, and branch-free code or predictable loops are the software levers.

#### Example 3: Memory Ordering Across Architectures

Message passing between two threads, written with plain variables:

```c
// Thread A (producer)           // Thread B (consumer)
data = 42;                       while (flag == 0) { }
flag = 1;                        use(data);
```

This is a data race in C and C++, so the program has undefined behavior. On a weakly ordered core (ARM, RISC-V), hardware may also make `flag = 1` visible before `data = 42`, so the consumer can read stale data. On x86 the hardware keeps store order, but the compiler is still free to reorder. The portable fix uses C11 atomics with release/acquire ordering:

```c
#include <stdatomic.h>

int data;
atomic_int flag;

void producer(void) {
    data = 42;
    atomic_store_explicit(&flag, 1, memory_order_release);
}

int consumer(void) {
    while (atomic_load_explicit(&flag, memory_order_acquire) == 0) { }
    return data;   // guaranteed to observe 42
}
```

Typical compiler mappings of the release store and acquire load:

| Operation | x86-64 | AArch64 | RISC-V |
| --- | --- | --- | --- |
| Release store | plain `mov` | `stlr` | `fence rw,w` then `sw` |
| Acquire load | plain `mov` | `ldar` | `lw` then `fence r,rw` |
| Sequentially consistent store | `xchg` or `mov` plus `mfence` | `stlr` (with `ldar` for loads) | fences around the store |

**Key Points**

- Code that "works" on x86 can fail intermittently on ARM or RISC-V when it relies on hardware ordering instead of language-level atomics. This is a leading cause of bugs when porting robot software from an x86 development machine to an ARM or RISC-V target.
- Tools such as ThreadSanitizer and stress testing on the target hardware help expose such races.

#### Example 4: Vector-Length-Agnostic Code (RISC-V Vector)

A SAXPY kernel, $y_i \leftarrow a\,x_i + y_i$, written so the same binary runs on hardware with different vector register widths:



```
# a0 = n, a1 = x, a2 = y, fa0 = a (single precision)
saxpy:
    vsetvli   t0, a0, e32, m8, ta, ma   # t0 = elements processed this pass
    vle32.v   v0, (a1)                  # load x chunk
    sub       a0, a0, t0                # remaining -= processed
    slli      t0, t0, 2                 # bytes processed = elements * 4
    add       a1, a1, t0
    vle32.v   v8, (a2)                  # load y chunk
    vfmacc.vf v8, fa0, v0               # y = a * x + y
    vse32.v   v8, (a2)
    add       a2, a2, t0
    bnez      a0, saxpy
    ret
```

The maximum elements per pass is:

$$VLMAX = \frac{VLEN \times LMUL}{SEW}$$

where $VLEN$ is the vector register width in bits, $LMUL$ is the register grouping factor, and $SEW$ is the element width in bits. With $LMUL=8$ and $SEW=32$:

| Hardware $VLEN$ | $VLMAX$ | Passes for $n=1000$ ($\lceil 1000/VLMAX\rceil$) |
| --- | --- | --- |
| 128 bits | 32 | 32 |
| 256 bits | 64 | 16 |

The binary needs no recompilation as hardware vector width grows, and the final partial pass is handled by `vsetvli` returning a smaller element count, so there is no scalar tail loop. ARM SVE/SVE2 achieves the same goal with per-lane predicates (for example `whilelt` loop control), while x86 fixed-width SIMD (SSE, AVX2, AVX-512) needs a separate code path per width, usually selected at runtime.

#### Example 5: Detecting Architecture and Features on Linux

```python
import platform, re

def cpu_features():
    arch = platform.machine()            # 'x86_64', 'aarch64', 'riscv64'
    text = open('/proc/cpuinfo').read()
    if arch == 'x86_64':
        m = re.search(r'^flags\s*:\s*(.*)$', text, re.M)
    elif arch == 'aarch64':
        m = re.search(r'^Features\s*:\s*(.*)$', text, re.M)
    else:                                 # riscv64: single 'isa' string
        m = re.search(r'^isa\s*:\s*(.*)$', text, re.M)
    return arch, (m.group(1).split() if m else [])

arch, feats = cpu_features()
print(arch, 'avx2' in feats, 'sve' in feats)
```

**Output** (illustrative, depends on the machine)



```
x86_64 True False       # typical modern x86 workstation
aarch64 False False     # an Armv8.2-A core without SVE
```

On RISC-V the `isa` field is a single string such as `rv64imafdc_...`, so feature checks use substring tests on that string instead of token membership. The `lscpu` command reports similar information in a uniform format.

### Toolchains, Containers, and Portability

**Cross-compilation** builds for a target architecture on a different host. Typical GNU triples are `x86_64-linux-gnu`, `aarch64-linux-gnu`, and `riscv64-linux-gnu`.

```bash
# Target-specific tuning flags
aarch64-linux-gnu-gcc  -O2 -mcpu=cortex-a76           -o app_arm   app.c
x86_64-linux-gnu-gcc   -O2 -march=x86-64-v3           -o app_x86   app.c
riscv64-linux-gnu-gcc  -O2 -march=rv64gc -mabi=lp64d  -o app_rv    app.c

# Multi-architecture container image
docker buildx build --platform linux/amd64,linux/arm64,linux/riscv64 -t robot/app .

# Run a foreign-architecture binary under user-mode emulation
qemu-aarch64 -L /usr/aarch64-linux-gnu ./app_arm
```

**Portability practices:**

- Avoid architecture-specific intrinsics in shared code, or isolate them behind an interface with a portable fallback. Runtime dispatch (selecting an AVX2, NEON, or RVV implementation at startup) keeps one binary usable across machines.
- Do not assume `char` signedness (it is unsigned by default on ARM and RISC-V Linux ABIs, and signed on x86), structure padding, or alignment behavior.
- Use fixed-width integer types (`int32_t`) and explicit byte-order conversions for wire formats.
- Keep continuous integration runners for every target architecture, because emulation cannot reproduce real timing, cache behavior, or memory-ordering bugs.
- **Binary translation** (QEMU, Rosetta 2 on Apple platforms, FEX-Emu and similar tools) lets x86 binaries run on ARM, at a performance cost and with imperfect handling of some instructions and memory-ordering assumptions. It is suitable for development, not for timing-critical deployment.

#### Numerical Reproducibility

All three ISAs implement IEEE 754 arithmetic, but results can still differ across architectures because of:

- **Fused multiply-add (FMA) contraction.** An FMA rounds once, while a separate multiply and add round twice. Compilers may contract `a*b + c` into FMA depending on flags (for example `-ffp-contract`) and target support.
- **Vectorization order.** Reassociating sums for SIMD changes rounding. Floating-point addition is not associative.
- **Denormal handling** (flush-to-zero modes) and NaN payload conventions may differ by default.
- **Library implementations** of transcendental functions (`sin`, `exp`) may differ by platform.

For control and estimation code that must be bit-reproducible across platforms, fix compiler flags, disable contraction where required, and validate on all targets.

### Privilege, Virtualization, and Memory Translation Comparison

| Concept | x86-64 | Armv8-A / Armv9-A | RISC-V |
| --- | --- | --- | --- |
| User code | Ring 3 | EL0 | U-mode |
| OS kernel | Ring 0 | EL1 | S-mode |
| Hypervisor | VMX/SVM root mode | EL2 | HS-mode (H extension) |
| Firmware or secure monitor | SMM, vendor firmware | EL3 | M-mode |
| Trusted execution | SGX, TDX, SEV-SNP | TrustZone, RME (Realms) | PMP and enhanced PMP. Confidential-computing extensions are still evolving [Unverified] |
| Interrupt controller | Local APIC, I/O APIC, MSI | GIC (v2/v3/v4) and generic timer | PLIC, ACLINT, AIA, CLIC |
| Virtual memory | 4-level paging (5-level optional), 4 KB base pages | 4, 16, or 64 KB granules, typically 48-bit VA | Sv39, Sv48, Sv57 |
| Memory protection without MMU | Not typical | MPU (Cortex-M, Cortex-R) | PMP |

### Real-Time and Embedded Considerations

| Consideration | Cortex-M | Cortex-R | Cortex-A, x86, RISC-V application cores |
| --- | --- | --- | --- |
| Interrupt entry | Hardware stacking, typically on the order of 12 to 16 cycles with zero-wait-state memory (core-dependent) | Low-latency, fast interrupt mode, tightly coupled memory | Longer and more variable (caches, TLB, OS) |
| Memory determinism | SRAM and tightly coupled memory, optional caches | Tightly coupled memory, MPU, ECC | Caches, MMU, shared DRAM: variable |
| OS | Bare-metal or RTOS | RTOS, hypervisor | Linux (PREEMPT_RT), RTOS, hypervisor |
| Safety features | MPU, optional lockstep variants | Lockstep, ECC, safety documentation | Safety islands, lockstep in automotive-grade parts |

Notes:

- PREEMPT_RT support and quality in mainline Linux differ by architecture and kernel version [Unverified: confirm for the kernel and architecture in use], so measure latency on the target with tools such as `cyclictest` under worst-case load.
- For x86, consider disabling SMT and deep C-states, isolating cores, and verifying that firmware does not generate long SMIs.
- Caches and shared memory bandwidth cause timing interference between cores on every architecture. Cache partitioning and memory bandwidth regulation are available on some ARM, x86, and RISC-V platforms [Unverified: check the specific SoC].

**Example: Choosing Where Each Function Runs**

| Function | Requirement (illustrative) | Natural fit |
| --- | --- | --- |
| Joint current loop | 20 kHz, microsecond jitter | Cortex-M with motor-control timers, RISC-V MCU, or FPGA fabric |
| Safety monitoring | Independent, certifiable | Cortex-R or safety-certified MCU |
| Whole-body control | 100 to 1000 Hz, firm real-time | Cortex-A or x86 core with RT tuning, or dedicated RTOS core |
| Perception and SLAM | Tens of Hz, heavy compute | ARM SoC with GPU/NPU, or x86 with discrete GPU |
| Simulation and training | Throughput, large memory | x86 workstation or server, ARM server |
| Custom protocol offload | Niche, fixed function | RISC-V control core with custom instructions, or FPGA |

### Security Features

| Feature | x86-64 | ARM | RISC-V |
| --- | --- | --- | --- |
| Control-flow integrity | CET (shadow stack, indirect branch tracking) | PAC, BTI | Shadow stack and landing-pad extensions (Zicfiss, Zicfilp) [Unverified: ratification and hardware availability] |
| Memory safety assistance | Not built in at the ISA level in mainstream parts (software sanitizers) | MTE | Not standard [Unverified: extensions under development] |
| Trusted execution | SGX, TDX, SEV | TrustZone, RME | PMP-based isolation, evolving confidential computing |
| Secure boot and root of trust | Vendor-specific (firmware, TPM) | Vendor-specific, TrustZone-based | Vendor-specific, implementation dependent |

Transient-execution vulnerabilities (Spectre-class) apply to any speculative out-of-order core, so patching, microcode or firmware updates, and mitigation flags must be managed for all architectures in deployed robots.

### Licensing, Ecosystem, and Supply Chain

| Factor | ARM | x86 | RISC-V |
| --- | --- | --- | --- |
| Who can build chips | Licensees of Arm IP or architecture | Essentially Intel, AMD, and a small number of other licensed vendors | Anyone (ISA is open) |
| Cost structure | License fee plus royalties | Buy chips or boards | No ISA royalty. Core IP may be licensed or open-source |
| Vendor diversity | Very large | Low (few suppliers) | Growing, many small and mid-size vendors |
| Long-term supply (industrial) | Strong from many silicon vendors | Strong, through embedded and industrial lines | Varies widely by vendor and product |
| Software risk | Low | Low | Higher for application-class systems (drivers, optimized libraries, tooling) |
| Export and geopolitical exposure | Possible, depends on vendor and jurisdiction | Possible | Open ISA, but implementations and tooling remain subject to their own supply chains [Inference] |

### Selection Workflow

```mermaid
flowchart TD
    A["Partition functions by timing criticality and compute demand"] --> B{"Hard real-time or safety function?"}
    B -->|"Yes"| C{"Need certified safety path and mature tooling?"}
    C -->|"Yes"| D["Safety MCU or Cortex-R class, certified RTOS"]
    C -->|"Custom instructions or open IP valuable"| E["RISC-V core with safety documentation, verify tool qualification"]
    B -->|"No, or soft real-time"| F{"Heavy perception, ML, or simulation?"}
    F -->|"Edge, battery or thermal limited"| G["ARM application SoC with GPU or NPU"]
    F -->|"Large memory, desktop ecosystem, training"| H["x86-64 workstation, server, or industrial PC"]
    F -->|"Light control and networking"| I["Cortex-M, RISC-V MCU, or small ARM SoC"]
    D --> J{"Toolchain, drivers, OS, and ROS 2 support confirmed?"}
    E --> J
    G --> J
    H --> J
    I --> J
    J -->|"No"| K["Re-evaluate platform or budget integration effort"]
    K --> A
    J -->|"Yes"| L["Measure timing, power, and thermals on target hardware"]
    L --> M{"Meets targets?"}
    M -->|"No"| N["Tune, offload, re-partition, or change platform"]
    N --> A
    M -->|"Yes"| O["Multi-architecture CI, lifecycle and second-source plan"]
```

### Common Pitfalls

- **Comparing ISAs by marketing claims.** "ARM is more efficient than x86" or "RISC-V is faster" conflates ISA with implementation. Compare concrete chips on your workload, at the same process node and power envelope where possible.
- **Relying on x86 memory ordering.** Code with data races often appears correct on x86 and fails on ARM or RISC-V. Use language-level atomics and test on the target.
- **Assuming misaligned accesses are free.** They are fast on x86, handled variably on ARM, and may trap or be emulated on RISC-V, with a large performance penalty.
- **Assuming a feature exists because the architecture defines it.** SVE, AVX-512, RISC-V vector, and virtualization extensions are optional or vary by product. Detect features at runtime or compile to a stated baseline.
- **Ignoring ABI and calling-convention differences** when writing assembly, using foreign function interfaces, or linking prebuilt libraries.
- **Non-reproducible floating point** across platforms from FMA contraction, vector reassociation, and library differences.
- **Underestimating the software effort** on less mature platforms, including drivers, BSP maintenance, kernel versions, and vendor-specific accelerator toolchains.
- **Testing only in emulation.** QEMU does not reproduce cache behavior, real interrupt latency, or weak-memory reordering faithfully.
- **Fragmentation in custom RISC-V extensions.** Custom instructions bind software to a specific core. Keep a portable fallback path and track the compiler support.
- **Assuming peak specifications hold under sustained load.** Thermal throttling and shared memory bandwidth reduce sustained throughput on all architectures.
- **Neglecting side-channel mitigations and firmware updates** on deployed robots, especially on multi-tenant or networked systems.

### Emerging Trends

- **Convergence on scalable vectors and matrix units:** ARM SVE/SVE2 and SME, RISC-V V, and x86 AMX and AVX10 all address machine-learning and signal-processing workloads.
- **Heterogeneous and chiplet designs** mixing performance and efficiency cores, accelerators, and real-time cores in one package.
- **RISC-V moving up:** profiles such as RVA23 aim to give application-class software a stable baseline, and more vendors are shipping Linux-capable cores. The pace of adoption in robotics differs by region and market segment [Inference].
- **Confidential computing** features in all three families, for protecting models, data, and firmware.
- **Memory-safety hardware** (ARM MTE, CHERI-style capability research on ARM and RISC-V) to reduce the class of memory-corruption faults [Unverified: commercial availability varies].
- **Software-defined and centralized compute** architectures consolidate functions on fewer, larger processors with hypervisor-enforced isolation, which raises the importance of virtualization and mixed-criticality features in whichever ISA is chosen.

Product roadmaps and ratification status change quickly, so confirm details in current vendor and standards documentation before making design decisions.

**Conclusion**

ARM, x86, and RISC-V are three points in the ISA design space that differ in governance, encoding, programmer's model, memory ordering, and ecosystem, but that share the same underlying microarchitectural ideas. ARM offers the broadest range from microcontrollers to application SoCs with mature tooling and a real-time profile. x86 offers the strongest general-purpose software ecosystem and high single-thread performance, with more work required for determinism. RISC-V offers an open, extensible ISA that is attractive for custom controllers and accelerators, with application-class maturity still developing. Practical architecture decisions follow from partitioning functions by timing criticality and compute demand, then choosing concrete chips by measured timing, sustained power and thermals, software support, safety evidence, and supply-chain resilience. Portable code discipline (language-level atomics, fixed-width types, feature detection, multi-architecture continuous integration) keeps the software usable as the hardware choice evolves.

**Related Topics**

- Microarchitecture: pipelines, out-of-order execution, branch prediction, and cache hierarchies
- SIMD, vector, and matrix extensions: NEON, SVE/SVE2, AVX, AMX, and RISC-V V programming
- Memory consistency models, atomics, and lock-free programming across architectures
- Real-time Linux (PREEMPT_RT), RTOS scheduling, and latency measurement on each architecture
- Virtualization and mixed-criticality partitioning with hypervisors
- TrustZone, secure boot, confidential computing, and hardware roots of trust
- Custom instruction design and domain-specific accelerators on RISC-V
- Cross-compilation, multi-architecture containers, and continuous integration for heterogeneous fleets
- Floating-point determinism, fixed-point arithmetic, and numerical reproducibility in control software
- Functional safety for processors: lockstep, ECC, diagnostic coverage, and tool qualification