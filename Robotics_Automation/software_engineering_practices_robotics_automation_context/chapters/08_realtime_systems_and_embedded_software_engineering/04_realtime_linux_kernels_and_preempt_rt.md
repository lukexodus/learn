## Real-Time Linux Kernels and PREEMPT_RT


### Overview

`PREEMPT_RT` is the body of kernel work — originally an out-of-tree patch set, now merged into mainline — that converts standard Linux into a system capable of bounded, predictable worst-case scheduling latency, closing much of the gap between general-purpose Linux and a dedicated RTOS. It was formerly maintained as a set of out-of-tree patches, and on September 20, 2024 was fully merged and enabled in mainline Linux on the supported architectures x86, x86_64, RISC-V, and ARM64, making kernel v6.12 the first release to include baked-in real-time capability. The patch set has been in development since 2005, introducing mechanisms such as threaded interrupts and priority-inherited mutexes required for deterministic kernel behavior.

### Historical Context

**Key Points**

- For roughly two decades, `PREEMPT_RT` existed as an external patch applied to stable kernel releases, with parts incrementally merged over time while the majority remained out-of-tree
- The final blockers before mainline merge centered on non-blocking/atomic console support (`printk` behavior in atomic context), which cleared in time for the Linux 6.12 development cycle
- The Open Source Automation Development Lab (OSADL), whose members include the patch set's original creators at Linutronix, sponsored a working group that helped fund and sustain development through this period — a reminder that "is `PREEMPT_RT` mainlined yet" was a genuinely open, multi-year question as recently as 2022–2024, so any pre-2024 material describing it as strictly out-of-tree should be read as historically accurate for its time rather than currently accurate

```mermaid
flowchart LR
    A["2005: development begins (Molnár, Gleixner)"] --> B["2015–2023: incremental partial merges"]
    B --> C["2024: final blocker (atomic console) cleared"]
    C --> D["Linux 6.12: first mainline kernel with PREEMPT_RT (Sept 2024)"]
```

### What PREEMPT_RT Changes in the Kernel

```mermaid
flowchart TD
    A[Standard Linux Kernel] --> A1[Spinlocks: non-preemptible, disable preemption]
    A --> A2[Most interrupt handlers: run in hard IRQ context]
    A --> A3[Large non-preemptible critical sections]

    B[PREEMPT_RT Kernel] --> B1[Most spinlocks converted to preemptible, priority-inheriting mutexes]
    B --> B2[Interrupt handlers threaded: run as preemptible kernel threads]
    B --> B3[Critical sections shortened / made preemptible where possible]
```

**Key Points**

- **Threaded interrupts**: most interrupt handlers execute in the context of a dedicated kernel thread rather than directly in hardware interrupt context, making them schedulable and preemptible by higher-priority real-time tasks — this is one of the specific mechanisms the patch series introduced for deterministic kernel behavior
- **Priority-inherited mutexes**: the large majority of kernel spinlocks (which in stock Linux disable preemption and sometimes interrupts while held) are converted into mutexes that support priority inheritance, directly applying the priority inheritance protocol concept to kernel-internal locking rather than only to userspace synchronization primitives
- **Reduced non-preemptible sections**: sections of kernel code that must run without interruption are narrowed wherever possible, shrinking the maximum duration during which a high-priority real-time task can be blocked by lower-priority kernel activity

### Enabling and Configuring PREEMPT_RT

**Key Points**

- On a mainline kernel v6.12 or later, on a supported architecture (x86, x86_64, ARM64, RISC-V), `PREEMPT_RT` is a kernel build-time configuration option rather than a separate patch to apply — this is the practical consequence of the 2024 mainline merge for anyone building a custom kernel today
- Kernel configuration exposes a preemption model choice, with the fully real-time option being the one that enables the mechanisms above; verifying the running kernel's preemption model and confirming `PREEMPT_RT`-specific behavior (e.g., via `/sys/kernel/realtime` or equivalent) is standard practice after a custom build
- For architectures or use cases still requiring the traditional out-of-tree patch approach, or for older LTS kernel lines, dedicated `-rt` patched kernel trees continue to be maintained per mainline version, each with its own maintainer and support timeline distinct from the mainline-merged capability

### Complementary System-Level Configuration

`PREEMPT_RT` bounds kernel-induced latency, but achieving a system's actual real-time target typically requires additional configuration beyond the kernel preemption model itself.

**Key Points**

- **CPU isolation (`isolcpus`, `nohz_full`)**: removing specific CPU cores from the general scheduler's load-balancing and periodic timer tick, dedicating them exclusively to real-time tasks and eliminating a major source of jitter from unrelated background work migrating onto the real-time core
- **IRQ affinity**: pinning interrupt handling for specific devices to non-isolated cores, keeping isolated real-time cores free of interrupt-induced preemption from unrelated hardware
- **Disabling dynamic frequency/power scaling**: fixing CPU frequency and disabling deep C-states, since frequency/power state transitions introduce variable-latency wake-up paths that undermine an otherwise well-bounded scheduling latency
- **Memory locking (`mlockall`)**: preventing a real-time process's memory from being paged out, avoiding page-fault-induced latency spikes on the real-time code path
- Firmware-level System Management Interrupts (SMI) remain a source of latency invisible to and unmitigated by `PREEMPT_RT`, since they execute below the OS entirely — validating a target platform's SMI behavior (often via BIOS/firmware configuration to disable unnecessary SMI sources) is a standard part of real-time Linux platform bring-up, distinct from kernel configuration

### Validating a PREEMPT_RT System: cyclictest

```bash
sudo cyclictest -m -Sp99 -i1000 -h400 -l 3600000
```

**Key Points**

- `cyclictest`, introduced generally under latency/jitter measurement, is the standard empirical validation tool specifically for `PREEMPT_RT` systems — a kernel built with `PREEMPT_RT` enabled is a necessary but not sufficient condition for a given target's real-time behavior; only measurement under representative load confirms the achieved worst-case latency
- Reported maximum latency (not average) against the target platform's specific deadline requirement is the pass/fail criterion, following the same worst-case-first analysis principle used throughout real-time systems validation generally

### PREEMPT_RT vs. Dedicated RTOS: What the Merge Does and Doesn't Change

**Key Points**

- Mainline `PREEMPT_RT` support substantially narrows the latency gap between general-purpose Linux and a dedicated RTOS, but it does not make Linux a certified hard-real-time OS in the sense of VxWorks or QNX — those RTOSes carry formal certification artifacts (e.g., for DO-178C, IEC 62304 contexts) that a mainline Linux kernel, `PREEMPT_RT` or not, does not provide out of the box
- The mainline merge does mean that "is `PREEMPT_RT` available" is no longer a meaningful open question for supported architectures — the practical remaining questions are platform-specific latency validation (SMI behavior, IRQ/affinity tuning) and whether a given application's criticality level requires formal certification that Linux alone does not supply
- This reframes the standard hybrid architecture pattern seen elsewhere in real-time robotics (a `PREEMPT_RT`-patched host running ROS2 supervisory/planning logic, paired with a genuine RTOS or bare-metal MCU for the innermost hard-real-time loop): the host side of that pairing is now built on stock mainline kernel capability rather than requiring a separately maintained out-of-tree patch

### Practical Adoption Considerations

**Example**

| Consideration | Pre-2024 (out-of-tree patch era) | Post-6.12 (mainline) |
| --- | --- | --- |
| Obtaining PREEMPT_RT | Apply separate `-rt` patch matched to kernel version | Build-time config option on mainline kernel |
| Architecture support | Patch-dependent, x86 most mature | x86, x86_64, ARM64, RISC-V natively supported |
| Distribution support | Vendor-specific real-time builds (e.g., a 2023-released real-time Ubuntu variant) | Expected to broaden as distributions adopt newer mainline kernels |
| Long-term maintenance | Tied to `-rt` patch maintainer availability per version | Maintained as part of standard mainline kernel maintenance, with `-rt`-specific trees continuing for extended feature work |

[Inference] Broader distribution-level default availability (rather than requiring an explicit real-time-labeled kernel variant) is likely to follow as mainstream distributions adopt kernel versions at or beyond 6.12, though the specific timeline and per-distribution packaging choices are outside what should be treated as settled fact here.

---

**Related Topics**

- `cyclictest` methodology and long-duration latency validation under representative load
- CPU isolation and IRQ affinity tuning (`isolcpus`, `nohz_full`, `irqbalance` configuration)
- Priority inheritance and priority ceiling protocols as applied to kernel-internal locking
- `ros2_control` and other ROS2 real-time control loops as a PREEMPT_RT application context
- Formal real-time certification standards (DO-178C, IEC 62304) and their relationship to general-purpose OS kernels