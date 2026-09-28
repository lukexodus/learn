## Memory-Constrained Embedded Software Design


### Overview

Memory-constrained embedded software design addresses the discipline of building correct, reliable software for targets where RAM, flash/ROM, and sometimes even register count are measured in kilobytes rather than gigabytes. This differs qualitatively from general-purpose software engineering: allocation strategy, data structure choice, and even compiler behavior must be reasoned about explicitly rather than left to a virtual-memory-backed runtime, and many failure modes (stack overflow corrupting adjacent memory, heap fragmentation) that a general-purpose OS would catch or paper over become directly software's responsibility.

### The Memory Landscape of a Typical MCU

```mermaid
flowchart TD
    A[MCU Memory Map] --> B["Flash / ROM: program code, .rodata, sometimes .data init values"]
    A --> C["SRAM: .data, .bss, heap, stack"]
    A --> D["Peripheral registers: memory-mapped I/O"]
    C --> C1[".data — initialized globals/statics, copied from flash at startup"]
    C --> C2[".bss — zero-initialized globals/statics"]
    C --> C3["Heap — grows upward, dynamic allocation"]
    C --> C4["Stack — grows downward, function call frames + locals"]
```

**Key Points**

- Flash is typically an order of magnitude or more larger than SRAM on a given MCU, but flash writes are slow and limited in erase-cycle endurance, so it is used for code and constants, not working data
- SRAM is the scarce, fast-access resource that must simultaneously host all global/static state, the heap (if used), and every task's stack — a fixed, finite total budget shared across every subsystem in the firmware
- Heap and stack conventionally grow toward each other from opposite ends of the SRAM region; a stack overflow occurs when a task's stack pointer grows past its allocated boundary into adjacent memory (the heap, another task's stack, or global data), which is a common and often hard-to-diagnose bug class precisely because most MCUs lack the virtual-memory-backed guard pages a general-purpose OS uses to catch this safely

### Static vs. Dynamic Allocation

**Key Points**

- **Static allocation** (global/file-scope variables, or objects declared with fixed size at compile time) has zero runtime allocation cost and a size that is exactly and deterministically known at compile/link time — the standard preference for hard-real-time or safety-critical embedded code
- **Dynamic allocation** (`malloc`/`free`, C++ `new`/`delete`) offers flexibility but introduces two problems specific to constrained targets: unbounded, non-deterministic worst-case allocation time (due to fragmentation and allocator search cost), and the risk of running out of a very small heap entirely, often silently if return values aren't checked
- **Heap fragmentation** is a particular hazard on long-running embedded systems with mixed allocation sizes: over time, free memory can become divided into blocks too small individually to satisfy a later large allocation request, even though the total free memory is nominally sufficient — this failure mode gets worse the longer a system runs, making it a particularly dangerous class of bug to leave unaddressed in firmware intended for continuous operation
- Many embedded coding standards (e.g., MISRA C guidelines commonly applied in safety-critical embedded contexts) restrict or prohibit dynamic allocation after system initialization for exactly these reasons [Inference] — the general shape of this restriction (allocate once at startup, never again during steady-state operation) is a widely followed pattern in the domain even where the specific standard's wording varies

### Fixed-Size Memory Pools as a Middle Ground

Rather than choosing purely static or purely dynamic allocation, many embedded systems (and RTOSes, as introduced under real-time operating system concepts) use fixed-size memory pool allocators: a pre-reserved block of memory divided into fixed-size chunks, from which allocation and deallocation are $O(1)$ and deterministic.

```c
// Simplified fixed-size pool allocator sketch
#define POOL_BLOCK_SIZE   64
#define POOL_BLOCK_COUNT  32

static uint8_t pool_memory[POOL_BLOCK_SIZE * POOL_BLOCK_COUNT];
static uint8_t pool_free_bitmap[POOL_BLOCK_COUNT];

void *pool_alloc(void) {
    for (int i = 0; i < POOL_BLOCK_COUNT; i++) {
        if (!pool_free_bitmap[i]) {
            pool_free_bitmap[i] = 1;
            return &pool_memory[i * POOL_BLOCK_SIZE];
        }
    }
    return NULL;  // pool exhausted — caller must handle explicitly
}

void pool_free(void *block) {
    size_t index = ((uint8_t *)block - pool_memory) / POOL_BLOCK_SIZE;
    pool_free_bitmap[index] = 0;
}
```

**Key Points**

- Because every block is the same fixed size, there is no fragmentation in the sense a general heap suffers — a freed block is always immediately usable for the next allocation request of that same pool
- The tradeoff is that pool sizing decisions (block size, block count) must be made in advance based on worst-case concurrent usage, mirroring the same static-memory-pool sizing tradeoff seen in micro-ROS's `rmw_microxrcedds` configuration, where entity counts are fixed via CMake flags before build rather than negotiated at runtime
- Multiple pools of different fixed block sizes are commonly used together (a small-block pool for short messages, a larger-block pool for buffers) to avoid the internal fragmentation that a single large fixed block size would cause for small allocations

### Stack Sizing and Overflow Protection

**Key Points**

- Each RTOS task's stack must be sized to accommodate its worst-case call depth and local variable usage, including any nested interrupt handling that executes on that task's stack (on architectures where ISRs don't use a dedicated stack) — undersizing is a common and often intermittent bug, since overflow may only manifest under a specific, rarely-hit deep call path
- Static analysis tools that compute worst-case stack usage per function and sum along call graphs are the more rigorous alternative to empirical "make it big enough and see" sizing, particularly valuable because stack overflow's corruption of adjacent memory can manifest as an apparently unrelated bug far from the actual overflow site
- Many RTOSes provide a stack high-water-mark or stack-painting/guard mechanism (filling unused stack with a known pattern at initialization and checking for corruption of that pattern at runtime) as a runtime safety net, though this detects overflow after some corruption has already occurred rather than preventing it outright

### Data Structure and Code Size Considerations

**Key Points**

- Struct field ordering affects total struct size due to compiler-inserted padding for alignment — reordering fields from largest-to-smallest alignment requirement can reduce a struct's memory footprint without changing its logical content, a common micro-optimization in RAM-constrained firmware
- Choosing the smallest sufficient integer type (`uint8_t` vs. `uint32_t`) for a given value's actual range matters more in embedded contexts than in general-purpose software, both for RAM footprint in arrays/structs and, on some architectures, for narrower bus/register operations
- **Code size (flash footprint)** is a related but distinct constraint from RAM: template-heavy C++ generic code, aggressive function inlining, and large standard library feature usage can bloat flash usage even when RAM usage stays modest — many embedded C++ projects deliberately restrict standard library usage (exceptions, RTTI, iostreams) specifically to control flash footprint and, in the case of exceptions, avoid the additional runtime unwinding overhead they imply
- **Const correctness and placing constant data in flash rather than RAM** (e.g., `const` lookup tables, string literals) is essential in constrained designs — a large lookup table declared without `const` typically gets copied into precious SRAM at startup even though its contents never change, an easy and costly mistake to make unintentionally

### Compiler and Linker Considerations

**Key Points**

- Linker scripts explicitly define the memory map (which sections go to flash vs. SRAM, and at what addresses), giving embedded developers direct visibility into and control over the layout that a general-purpose OS's virtual memory system would otherwise abstract away entirely
- Compiler optimization level tradeoffs are more consequential on constrained targets: higher optimization (`-O2`/`-Os`) can significantly reduce both code size and execution time, but `-Os` (optimize for size) specifically is commonly preferred over `-O2`/`-O3` (optimize for speed) when flash footprint is the binding constraint, since the two goals can conflict (loop unrolling and aggressive inlining reduce execution time but increase code size)
- Link-time garbage collection of unused sections/functions (commonly enabled via linker flags such as `--gc-sections` alongside per-function/per-data compilation flags like `-ffunction-sections -fdata-sections`) prevents unused library code from being pulled into the final binary, which matters more the closer a project runs to its flash budget's edge

### Measuring and Monitoring Memory Usage

**Example**

| Technique | What It Reveals | When to Use |
| --- | --- | --- |
| `size` / linker map file inspection | Static breakdown of flash/RAM usage by section (`.text`, `.data`, `.bss`) | Every build, as a standard CI check against a defined budget |
| Stack high-water-mark query (RTOS API) | Actual peak stack usage per task, observed at runtime | Post-deployment validation, or during stress testing with worst-case call paths exercised |
| Heap usage tracking (if dynamic allocation is used at all) | Current and peak heap usage, fragmentation indicators | Systems that cannot avoid some dynamic allocation, to catch slow fragmentation-driven degradation before it causes a field failure |
| Static stack analysis tools | Worst-case stack depth per call path, computed without running the code | Design-time verification, particularly for interrupt-nested worst-case paths that may be difficult to trigger empirically |

### Failure Mode Summary

**Key Points**

- A stack overflow silently corrupting adjacent memory, and a slowly fragmenting heap eventually failing an allocation after extended uptime, are the two most characteristic and insidious memory-related failure classes in this domain — both are difficult to reproduce on demand and often surface only in the field after passing initial testing
- The general engineering response to both is the same philosophy applied throughout real-time embedded design: prefer static, worst-case-bounded resource allocation decided at build time over unbounded, best-effort allocation resolved at runtime, accepting reduced flexibility in exchange for verifiable, deterministic behavior

---

**Related Topics**

- MISRA C / MISRA C++ coding standard guidelines for safety-critical embedded software
- Static stack usage analysis tooling and worst-case call graph depth computation
- Linker script authoring and memory map customization for custom MCU targets
- Fixed-size memory pool sizing methodology, paralleling micro-ROS's `rmw_microxrcedds` static memory configuration
- Flash wear-leveling and endurance considerations for embedded data logging or configuration storage