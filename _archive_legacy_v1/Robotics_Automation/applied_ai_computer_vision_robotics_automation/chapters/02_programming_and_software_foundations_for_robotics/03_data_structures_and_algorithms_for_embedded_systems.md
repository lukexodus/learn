## Data Structures and Algorithms for Embedded Systems


### Embedded Constraints Shaping Algorithm and Structure Choice

Embedded systems (microcontrollers driving robot sensors/actuators, motor controllers, low-level firmware) operate under constraints rarely binding on general-purpose or server software: severely limited RAM (often kilobytes, not gigabytes), no virtual memory or OS-level memory protection, fixed or absent dynamic allocation, and hard timing deadlines.

**Key Points**

- **Memory footprint** is a first-class design constraint: data structure choice is driven as much by static memory usage (known at compile time) as by algorithmic complexity, since a microcontroller may have only a few KB to tens of KB of RAM total.
- **No virtual memory** means there is no OS-level safety net for out-of-bounds access or overflow — buffer overruns can silently corrupt adjacent memory (including other critical variables or the stack), rather than triggering a page fault as on a general-purpose OS.
- **Determinism** often matters as much as average-case efficiency (see real-time systems); an algorithm with excellent average-case performance but unbounded worst-case behavior (e.g., certain hash table implementations under adversarial collision patterns) may be unsuitable for a control-critical embedded path.
- Many embedded targets lack a Memory Management Unit (MMU) and sometimes even a Floating-Point Unit (FPU), meaning fixed-point arithmetic emulation may be required, and data structures relying on paging or address-space tricks are simply unavailable.

### Static vs. Dynamic Memory Allocation

**Key Points**

- **Static allocation** (fixed-size global/static arrays, stack-allocated structures) determines memory usage entirely at compile time, is the strongly preferred default in embedded firmware, and eliminates heap fragmentation risk entirely.
- **Heap allocation** (`malloc`/`new`) on embedded targets is often avoided altogether, or restricted to a one-time initialization phase, because: (a) many embedded allocators are not designed for the lifetime and fragmentation patterns of an always-on control system, (b) failure handling for allocation failure is often poorly supported or absent, and (c) allocation latency is non-deterministic.
- **Fixed-size memory pools** (a statically-sized array of pre-allocated fixed-size blocks, handed out and returned via a free-list) provide dynamic-like allocation/deallocation behavior with fully deterministic $O(1)$ timing and zero fragmentation risk, and are the standard embedded alternative to general heap allocation when variable-lifetime objects are genuinely needed.
- **Static analysis tools** for worst-case stack usage are commonly used in embedded development, since stack overflow (particularly from deep or unbounded recursion) can silently corrupt memory with no OS-level guard page protection on many microcontroller targets.

### Core Data Structures in Embedded Contexts

**Key Points**

- **Arrays and fixed-size buffers** are the default choice wherever the maximum size is known or boundable at compile/design time, due to their predictable memory layout, cache-friendliness, and absence of allocation overhead.
- **Circular (ring) buffers** are the standard structure for buffering streaming data between an interrupt service routine (ISR) and main-loop code (e.g., incoming UART/serial bytes, ADC samples) — fixed memory footprint, $O(1)$ push/pop, and naturally suited to producer-consumer patterns where the producer (ISR) and consumer (main loop) run at different, decoupled rates.
- **Linked lists** are used more sparingly in embedded contexts than in general-purpose programming, since node-based allocation typically implies dynamic allocation (or a memory pool of nodes) and pointer-chasing has worse cache locality than contiguous arrays — often replaced by array-based structures (e.g., an array-backed free-list) where possible.
- **Bitfields and bitmasks** are heavily used for compact representation of hardware register state, flags, and status bits, directly minimizing memory footprint and often mapping directly onto memory-mapped hardware registers.
- **Static (compile-time-sized) hash tables** are used more cautiously than in general-purpose software, since standard hash table designs assume amortized dynamic resizing; embedded implementations typically use a fixed-size table with a bounded collision-resolution strategy (e.g., fixed-depth open addressing) chosen to guarantee a known worst-case lookup cost.

**Example**

A ring buffer for UART receive data (fixed capacity, no dynamic allocation):

```c
#define RX_BUF_SIZE 64  // must be power of two for cheap masking
typedef struct {
    uint8_t data[RX_BUF_SIZE];
    volatile uint8_t head;
    volatile uint8_t tail;
} ring_buffer_t;

void rb_push(ring_buffer_t *rb, uint8_t byte) {
    uint8_t next = (rb->head + 1) & (RX_BUF_SIZE - 1);
    if (next != rb->tail) {          // drop byte if buffer full
        rb->data[rb->head] = byte;
        rb->head = next;
    }
}
```

### Algorithmic Complexity Under Embedded Constraints

**Key Points**

- Big-O analysis remains the right conceptual tool, but **constant factors and worst-case bounds matter disproportionately more** on embedded targets than on general-purpose hardware, since a microcontroller may run at MHz-scale clock speeds with no branch prediction or out-of-order execution to hide inefficiency.
- Algorithms with good average-case but poor worst-case complexity (e.g., naive quicksort's $O(n^2)$ worst case) are often avoided in favor of algorithms with guaranteed worst-case bounds (e.g., heapsort, or insertion sort for genuinely small, bounded-size datasets where its low constant factor wins) when timing determinism matters.
- **Sorting and searching** on embedded targets frequently operate on small, fixed-size datasets (e.g., sorting a handful of sensor readings for a median filter), where simple $O(n^2)$ algorithms like insertion sort can outperform asymptotically superior but higher-overhead algorithms in practice due to lower constant factors and better cache/branch behavior at small $n$.
- **Lookup tables (LUTs)**, precomputed at compile time via `constexpr` (C++) or preprocessor-generated tables (C), trade memory for computation — replacing expensive runtime operations (trigonometric functions, complex nonlinear sensor calibration curves) with a simple indexed memory read, a very common embedded optimization given how comparatively expensive floating-point trigonometric functions are on FPU-less targets.

### Fixed-Point Arithmetic

**Key Points**

- On microcontrollers lacking a hardware Floating-Point Unit (FPU), floating-point operations are emulated in software, incurring significant performance cost relative to native integer operations; **fixed-point representation** (scaling real values by a fixed power of two and operating on the result as an integer, e.g., Q15/Q31 formats) avoids this cost entirely.
- Fixed-point arithmetic requires careful, explicit tracking of the scaling factor through every operation (multiplication of two Q15 values produces a Q30 result requiring an explicit shift back to Q15) — a common source of subtle bugs (overflow or precision loss) if scaling is mismanaged.
- Many digital signal processing (DSP) libraries for embedded/motor-control applications (e.g., CMSIS-DSP for ARM Cortex-M) provide both fixed-point and floating-point variants of common operations (filtering, FFT, matrix math), allowing developers to select based on the specific target's FPU availability and precision requirements.

### Interrupt-Safe Data Structures

**Key Points**

- Data shared between an interrupt service routine (ISR) and main-loop (or task-level) code must be accessed with correct synchronization; a common minimal approach is disabling interrupts briefly around the critical section (`__disable_irq()`/`__enable_irq()` or equivalent), kept as short as possible to avoid delaying other time-critical interrupts.
- **`volatile`** must be applied to any variable shared between an ISR and main-loop code to prevent the compiler from incorrectly caching the value in a register and missing updates made by the interrupt — a frequent, hard-to-diagnose embedded bug when omitted.
- Lock-free single-producer/single-consumer ring buffers (as shown above) are a standard pattern precisely because they avoid needing to disable interrupts at all for the common case, since a single writer (ISR) and single reader (main loop) can safely operate on separate head/tail indices without a mutex, given correctly ordered `volatile` reads/writes.
- On multi-core embedded targets, cache coherency and memory-barrier considerations (beyond what `volatile` alone guarantees) become relevant, generally requiring proper atomic operations or explicit memory barriers rather than `volatile` alone.

### State Machines for Embedded Control Logic

**Key Points**

- **Finite State Machines (FSMs)** are a dominant control-flow pattern in embedded robotics firmware (e.g., a motor controller's state: idle → homing → running → fault), implemented via a `switch` statement on an enum state variable, a function-pointer dispatch table, or a formal state-machine framework, chosen based on complexity and maintainability needs.
- FSMs provide predictable, easily-testable, and easily-traceable control logic — a valuable property in safety-relevant embedded code where all reachable states and transitions should be enumerable and reviewable.
- **Hierarchical state machines** (nesting sub-states within a parent state) manage growing complexity in more sophisticated embedded controllers (e.g., a "running" state with nested "normal operation" / "reduced-speed / "fault-recovery" sub-states) without the transition-table blowup of a flat FSM.

### Diagram: Ring Buffer Producer-Consumer Pattern (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 240">
<text x="250" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Ring Buffer Producer-Consumer (svg_diagram)</text>
<circle cx="250" cy="140" r="80" fill="none" stroke="#999" stroke-width="1.5" />
<circle cx="250" cy="60" r="5" fill="#2166ac" />
<text x="250" y="45" text-anchor="middle" font-size="11" fill="#2166ac">head (ISR writes)</text>
<circle cx="180" cy="200" r="5" fill="#b2182b" />
<text x="140" y="222" text-anchor="middle" font-size="11" fill="#b2182b">tail (main loop reads)</text>
<path d="M 250 60 A 80 80 0 0 1 180 200" fill="none" stroke="#2b8a3e" stroke-width="4" />
<text x="330" y="140" font-size="11" fill="#2b8a3e">unread data</text>
<path d="M 180 200 A 80 80 0 0 1 250 60" fill="none" stroke="#ccc" stroke-width="4" stroke-dasharray="3,3" />
<text x="140" y="100" font-size="11" fill="#999">free space</text>
</svg>

### Diagram: Embedded Data Structure Selection

```mermaid
flowchart TD
    A["Data need identified"] --> B{"Size known at compile time?"}
    B -->|Yes| C["Static array / fixed struct"]
    B -->|No, but bounded max| D["Fixed-capacity ring buffer or pool"]
    A --> E{"Shared with an ISR?"}
    E -->|Yes| F["volatile + minimal critical section or lock-free SPSC pattern"]
    A --> G{"Sequential control logic?"}
    G -->|Yes| H["Finite state machine (flat or hierarchical)"]
    A --> I{"Repeated expensive computation (e.g. trig)?"}
    I -->|Yes| J["Precomputed lookup table (constexpr / compile-time)"]
```

### Computational Considerations

- Stack depth from recursion is a frequent embedded failure mode with no OS-provided guard page in many bare-metal targets; recursive algorithms (recursive tree traversal, naive recursive Fibonacci-style patterns) are commonly rewritten iteratively or bounded explicitly in embedded code.
- Alignment and padding of `struct` fields affect both memory footprint and, on some architectures, whether unaligned access is even supported in hardware or requires a trap/emulation; explicit packing (`__attribute__((packed))` or equivalent) is used deliberately, understanding it can introduce its own performance cost on architectures requiring aligned access.
- [Unverified] The precise performance crossover point between simple $O(n^2)$ algorithms and asymptotically better alternatives on a given microcontroller depends on that MCU's clock speed, cache/pipeline behavior, and typical problem size, and is generally established through target-specific benchmarking rather than assumed from desktop-class intuition.

**Related Topics**

- Real-time operating systems (FreeRTOS, Zephyr) for embedded scheduling
- Fixed-point DSP libraries (CMSIS-DSP) for sensor filtering
- Interrupt latency and priority configuration on microcontrollers
- Hierarchical state machines for robot controller logic
- Memory pool allocators and fragmentation avoidance
- Watchdog timers and fault-recovery design patterns
- Hardware register memory-mapping and bitfield manipulation
- Static analysis and worst-case execution time (WCET) tools for embedded C/C++