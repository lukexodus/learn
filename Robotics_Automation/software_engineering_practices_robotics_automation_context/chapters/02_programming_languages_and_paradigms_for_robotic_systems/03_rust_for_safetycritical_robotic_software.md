## Rust for Safety-Critical Robotic Software

### Overview

Rust has emerged as a systems programming language positioned to address a long-standing tension in robotics software engineering: C and C++ deliver the performance and low-level hardware control safety-critical robotics requires, but their manual memory management is a persistent source of memory-safety defects (buffer overflows, use-after-free, data races) that are disproportionately costly to discover late in safety-critical development. Rust's compile-time ownership and borrowing model aims to eliminate entire classes of these defects without sacrificing zero-cost abstraction or requiring a garbage collector. This section covers Rust's relevant language guarantees, its current embedded and robotics ecosystem, and the practical considerations for adopting it in safety-critical contexts.

### The Core Safety Guarantee: Ownership and Borrowing

**Key Points**

- Rust's compiler enforces, at compile time, that each value has exactly one owner at a time, and that references to a value cannot outlive that value—eliminating use-after-free and dangling-pointer defects without runtime garbage collection.
- The borrow checker enforces that data is either accessed by multiple immutable (read-only) references or by exactly one mutable reference at any given time, which statically eliminates a broad class of data races in concurrent code.
- These guarantees are enforced entirely at compile time in "safe" Rust, meaning there is no runtime performance cost for the memory-safety checking itself—compiled safe Rust code has performance characteristics comparable to equivalent C/C++.

**Example**

```rust
fn main() {
    let sensor_reading = String::from("42.3");
    let reading_ref = &sensor_reading;   // immutable borrow
    println!("{}", reading_ref);         // valid: reading_ref used while sensor_reading is alive
}
// sensor_reading dropped here; any reference outliving this point
// would be a compile-time error, not a runtime crash
```

```rust
// Compile-time prevented: data race via simultaneous mutable access
fn update(buffer: &mut Vec<f64>) { buffer.push(1.0); }

fn example(mut data: Vec<f64>) {
    let r1 = &mut data;
    // let r2 = &mut data;  // COMPILE ERROR: cannot borrow `data` as mutable more than once
    update(r1);
}
```

This class of error—two mutable references to the same memory used concurrently—is a common source of intermittent, hard-to-reproduce bugs in C/C++ concurrent robotics code (e.g., a shared sensor buffer accessed by both an interrupt handler and a control loop); Rust's borrow checker rejects such code before it compiles.

### `no_std` and Embedded Rust

For firmware-level, bare-metal robotics code without an underlying operating system, Rust supports a `no_std` compilation mode that excludes the standard library's OS-dependent components (heap allocation, threads, file I/O) while retaining the `core` library's language-level features (ownership, pattern matching, traits) and, optionally, the `alloc` crate for controlled dynamic allocation where a custom allocator is provided.

**Key Points**

- `no_std` mode is the standard approach for microcontroller firmware in Rust, analogous to bare-metal C without a hosted runtime.
- The `embedded-hal` crate ecosystem provides standardized traits for hardware abstraction (GPIO, SPI, I2C, timers), allowing driver code to be written generically against a hardware abstraction interface rather than a specific microcontroller.
- Frameworks such as RTIC (Real-Time Interrupt-driven Concurrency) provide a concurrency model specifically for embedded Rust, using the compiler's ownership model to statically guarantee data-race-free access to shared peripherals across interrupt handlers—directly extending Rust's core safety guarantee into the interrupt-driven concurrency patterns characteristic of embedded firmware.

**Example**

```rust
#![no_std]
#![no_main]

use panic_halt as _;   // deterministic panic behavior: halt, no unwinding
use cortex_m_rt::entry;

#[entry]
fn main() -> ! {
    // bare-metal initialization; no heap, no OS
    loop {
        // control loop body
    }
}
```

Safety-critical embedded Rust projects, such as the publicly documented HARP firmware stack for human-assistive robotics, commonly combine `no_std`, `panic = "abort"` (disabling stack unwinding on panic, favoring immediate, deterministic halt behavior over unwinding's non-deterministic timing), and single-codegen-unit release builds to maximize both determinism and the compiler's ability to statically verify the resulting binary.

### Rust in the ROS 2 Ecosystem

`rclrs` is the official ROS 2 client library for Rust, developed as part of the ros2-rust project (initiated in 2017) and, as of recent ROS 2 Rolling releases, incorporated into the mainline ROS 2 distribution alongside the established `rclcpp` (C++) and `rclpy` (Python) client libraries. Rust for robotics offers advantages including speed comparable to C, along with reliability benefits from the compiler's ability to detect data races, concurrency issues, and unsafe code. [FOSDEM](https://archive.fosdem.org/2026/events/attachments/J8ZLKG-introducing_rclrs_the_official_ros_2_client_library_for_rust/slides/266838/fosdem_20_yvdpxuz.pdf)

**Key Points**

- `rclrs` allows Rust nodes to participate in the same publish-subscribe communication graph as existing C++ and Python ROS 2 nodes, enabling incremental adoption—individual nodes can be rewritten in Rust without requiring a full-system migration.
- Code generation tooling (`rosidl_generator_rs`) generates Rust message type bindings from the same interface definition files used by C++ and Python clients, preserving a single source of truth for message schemas across languages.
- Beyond `rclrs`, a broader ecosystem of Rust-native robotics frameworks has emerged, including full alternative middleware/runtime frameworks designed around Rust's concurrency and safety model rather than wrapping existing C++ middleware.

```mermaid
flowchart LR
    subgraph ROS2["ROS 2 Communication Graph"]
        direction LR
        CPP["C++ Node (rclcpp)"]
        PY["Python Node (rclpy)"]
        RS["Rust Node (rclrs)"]
    end
    CPP <--> DDS[(DDS Middleware)]
    PY <--> DDS
    RS <--> DDS
```

### Certification Status and Safety-Critical Caveats

**Key Points**

- Rust's memory-safety guarantees address a significant class of defects but do not by themselves constitute formal safety certification (e.g., IEC 61508, ISO 13482 for personal care robots); certification requires a broader qualification of the toolchain, verification process, and system-level safety case.
- A documented limitation of the broader ROS 2 stack—independent of the client library language—is that ROS 2 as a whole is not currently able to achieve ISO/IEC safety certification, due to reasons including the underlying DDS layer being uncertified, numerous dependencies that are not certifiable, and dynamic memory allocation occurring at runtime. This means a Rust ROS 2 node inherits this ecosystem-level certification gap regardless of the memory-safety benefits Rust provides at the node level. [GitHub](https://github.com/alliander-opensource/alliander-robotics/issues/553)
- A common architectural response, applicable regardless of implementation language, is to isolate safety-critical functions onto a separate, independently certified subsystem that acts as a supervisory gatekeeper over a non-certified higher-level stack (such as ROS 2 running planning and perception), rather than attempting to certify the entire ROS 2 graph.
- `unsafe` blocks remain part of the language, used for operations the compiler cannot statically verify as safe (raw pointer dereferencing, FFI calls into C libraries, certain low-level hardware access). Safety-critical Rust codebases typically minimize and rigorously audit `unsafe` usage, since Rust's safety guarantees apply only to code outside these explicitly marked regions.
- Formal verification tooling for Rust—such as model checkers and contract-verification frameworks—is an active area of development, with some safety-critical embedded Rust projects incorporating such tools as optional build features to strengthen assurance beyond what the type system alone guarantees. [Unverified] The maturity and certification-recognition status of specific formal verification tools for Rust should be checked against current documentation, as this tooling ecosystem is evolving rapidly.

```mermaid
flowchart TD
    A["Rust Memory Safety<br/>(compile-time guarantee)"] --> B["Necessary but Insufficient<br/>for Formal Certification"]
    B --> C["System-Level Safety Case<br/>(IEC 61508 / ISO 13482, etc.)"]
    C --> D["Certified Safety Subsystem<br/>(isolated, minimal, auditable)"]
    D --> E["Gatekeeper over Non-Certified<br/>Higher-Level Stack (e.g. ROS 2 Nav/Planning)"]
```

### Rust vs. C/C++ for Safety-Critical Robotics: Tradeoffs

| Dimension | Rust | C/C++ |
| --- | --- | --- |
| Memory safety | Compile-time guaranteed (outside `unsafe`) | Manual discipline required; static analysis assists but does not guarantee |
| Data race prevention | Compile-time guaranteed via borrow checker | Requires manual synchronization discipline |
| Certification precedent | Emerging, less established | Extensive (MISRA C, DO-178C, AUTOSAR C++14) |
| Ecosystem maturity for robotics | Growing rapidly (`rclrs`, `embedded-hal`, RTIC) but younger | Mature, dominant, extensive existing codebases |
| `no_std`/bare-metal support | Well-supported, actively developed | Long-established, extensive tooling |
| Interoperability with existing C/C++ codebases | Requires FFI (`unsafe`), added integration effort | Native |
| Talent/hiring pool familiarity | Smaller but growing | Large, well-established |

[Inference] The relative maturity gap between Rust's and C/C++'s certification tooling and precedent is narrowing over time as adoption grows, but the pace and eventual extent of this convergence is not established fact and should be evaluated against current standards-body guidance at the time of a given project's technology selection.

### Practical Adoption Patterns

Given the certification and ecosystem maturity considerations above, common adoption patterns for Rust in safety-critical robotics tend toward incremental rather than wholesale replacement of existing C/C++ systems:

1. **New, isolated components**: Adopting Rust for new firmware modules or ROS 2 nodes developed from scratch, where no existing C/C++ codebase must be preserved.
2. **Memory-safety-critical boundaries**: Prioritizing Rust for components handling untrusted or complex input parsing (e.g., sensor protocol decoding, network-facing interfaces) where memory-safety defects have historically been concentrated.
3. **FFI-bridged coexistence**: Using Rust's foreign function interface to interoperate with existing, validated C/C++ libraries, allowing incremental migration without discarding proven code.
4. **Isolated certified safety subsystems**: Applying Rust specifically to a narrowly scoped, independently verifiable safety supervisor (per the gatekeeper pattern above), where the smaller scope makes rigorous manual or formal verification more tractable regardless of overall ecosystem certification status.

### Common Pitfalls

- Assuming Rust's memory-safety guarantees are equivalent to formal safety certification, when certification requires a broader system-level safety case that Rust's type system alone does not provide.
- Underestimating the scope and risk concentration of `unsafe` code blocks, treating them as a minor implementation detail rather than a code region requiring the same rigorous manual review previously applied to all C/C++ code.
- Attempting a full-system rewrite from a mature, validated C/C++ codebase to Rust without an incremental strategy, incurring substantial risk and cost disproportionate to the safety benefit for already-well-tested code.
- Overlooking that ROS 2's broader certification limitations (DDS layer, dependency chain, runtime allocation) persist regardless of client library language choice, and that adopting `rclrs` does not by itself resolve ROS 2-level certification gaps.
- Neglecting to evaluate ecosystem maturity (available drivers, community support, formal verification tooling) for a specific target platform before committing, given Rust's embedded ecosystem, while rapidly growing, remains younger than C/C++'s in many hardware niches.

**Related Topics**

- Ownership, Borrowing, and Lifetimes in Rust
- `no_std` Embedded Rust Development and RTIC Concurrency Framework
- rclrs and the ROS 2 Rust Client Library Ecosystem
- Formal Verification Tooling for Rust (Model Checking, Contract Verification)
- Functional Safety Standards and Certification Gaps in ROS 2
- Foreign Function Interface (FFI) Patterns for Rust-C/C++ Interoperability
- Safety Subsystem Isolation and Gatekeeper Architectural Patterns