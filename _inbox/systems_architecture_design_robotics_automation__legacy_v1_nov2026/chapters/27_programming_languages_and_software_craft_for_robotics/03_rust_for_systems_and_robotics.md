## Rust for Systems and Robotics


### Overview

Rust is a compiled, statically typed systems language with no garbage collector and no mandatory runtime. Its type system enforces memory safety and freedom from data races at compile time for code that does not use `unsafe`. This matters in robotics because memory corruption and data races in a controller can become physical hazards, and because the same code often has to run on a microcontroller, a real-time Linux computer, and a cloud service.

| Layer | Typical Rust usage | Why Rust fits |
| --- | --- | --- |
| Microcontroller firmware (motor drivers, IMUs, safety MCUs) | `#![no_std]`, `embedded-hal`, RTIC, Embassy | Type-checked peripheral access, no heap required, small footprint |
| Real-time controller on Linux | `std` threads with `SCHED_FIFO`, lock-free queues, pre-allocated state | No GC pauses, compile-time data-race freedom, explicit allocation |
| Drivers and protocol stacks (CAN, EtherCAT, serial, network) | Parsers, state machines, fieldbus masters | Bounds-checked parsing, exhaustive `match`, fuzzing support |
| Middleware and services | `tokio`, Zenoh, ROS 2 bindings, gRPC | Safe async I/O, strong ecosystem for networking |
| Perception and planning | `nalgebra`, `ndarray`, ONNX or ML runtimes, FFI to C++ libraries | Performance close to C++, though the library ecosystem is smaller |
| Tooling (log viewers, simulators, fleet tools) | `serde`, `clap`, visualization crates, WebAssembly | Productivity, single static binaries, cross-compilation |

**Key Points**

- Safe Rust has no use-after-free, no null dereference, no uninitialized reads, no out-of-bounds access (bounds are checked), and no data races. These guarantees depend on `unsafe` code, including the standard library's internals and any FFI, being correct.
- Rust does not guarantee real-time behavior. Determinism still depends on allocation discipline, scheduling configuration, memory locking, and bounded loops.
- A panic is a controlled failure rather than UB, but a panic in a control loop is still a missed deadline or an abort. Real-time paths should be written so that panics cannot occur.
- Rust does not prevent deadlocks, logic errors, resource leaks (`mem::forget` is safe), integer overflow in release builds by default, or priority inversion.
- Rust and C++ coexist well in robotics. Most large frameworks (ROS 2 core, MoveIt, OpenCV, PCL) remain C++. Adoption is typically incremental, starting with new components, drivers, parsers, and safety-sensitive modules.
- Behavior varies with toolchain version, target, linker, and kernel. Verify timing and performance claims on the target hardware.

---

### Language Foundations

#### Ownership, Moves, and Borrowing

Every value has exactly one owner. When the owner goes out of scope the value is dropped (its destructor runs). Assigning or passing a non-`Copy` value moves it. References borrow a value without taking ownership, and the borrow checker enforces one rule: at any time there are either any number of shared references (`&T`) or exactly one exclusive reference (`&mut T`), and no reference outlives its referent.

**Example**

```rust
fn consume(v: Vec<f64>) -> usize {
    v.len()
}

fn mean(data: &[f64]) -> Option<f64> {
    if data.is_empty() {
        None
    } else {
        Some(data.iter().sum::<f64>() / data.len() as f64)
    }
}

fn main() {
    let samples = vec![1.0, 2.0, 3.0];

    println!("{:?}", mean(&samples));   // shared borrow: samples still usable
    let n = consume(samples);           // ownership moves into `consume`
    println!("{n}");

    // println!("{:?}", samples);       // error[E0382]: borrow of moved value: `samples`
}
```

**Output**

```text
Some(2.0)
3
```

This is the same discipline that C++ RAII encourages, except that violations are compile errors rather than latent bugs.

#### Lifetimes

Lifetimes are compile-time annotations that relate how long references live. Most are inferred. They matter when a struct holds a reference or a function returns one.

```rust
/// A non-owning view over a sensor window.
struct Window<'a> {
    data: &'a [f64],
}

impl<'a> Window<'a> {
    fn max(&self) -> Option<f64> {
        self.data.iter().copied().reduce(f64::max)
    }
}
```

The compiler rejects any program in which a `Window` could outlive the buffer it points into.

#### Types That Carry Meaning

| Feature | Description | Robotics use |
| --- | --- | --- |
| `enum` with data (sum types) | Closed set of variants, each carrying its own fields | Robot modes, fault codes, message types |
| `Option<T>` | Value or absence, with no null pointers | Optional sensor readings, "no solution found" |
| `Result<T, E>` | Success or error, propagated with `?` | Driver calls, parsing, planning |
| Exhaustive `match` | The compiler requires every variant to be handled | New fault state forces review of every handler |
| Traits and generics | Static dispatch by monomorphization (zero-cost), dynamic dispatch via `dyn Trait` | Hardware abstraction, controllers over interchangeable drivers |
| Const generics | Compile-time sizes (`[f64; N]`, `SMatrix<f64, 6, 6>`) | Fixed-size buffers and matrices without heap |
| Newtypes | Single-field wrapper types with no runtime cost | Units, IDs, frame-tagged vectors |
| `#[must_use]` | Warning when a result is ignored | `Result` is already `#[must_use]`, and the attribute can be added to custom types |

#### The Unsafe Boundary

`unsafe` marks code whose safety the compiler cannot verify. It unlocks five operations: dereferencing raw pointers, calling `unsafe` functions (including FFI), accessing or modifying mutable statics, implementing `unsafe` traits (such as `Send` and `Sync`), and accessing union fields. Everything else keeps its checks.

Practices that make `unsafe` manageable:

- Keep each `unsafe` block small and wrap it in a safe API whose invariants are documented.
- Write a `// SAFETY:` comment justifying every block. The Clippy lint `clippy::undocumented_unsafe_blocks` enforces this.
- Since Rust 1.85 (edition 2024), `unsafe_op_in_unsafe_fn` warns by default, so the body of an `unsafe fn` also needs explicit `unsafe {}` blocks.
- Test `unsafe` code with Miri (an interpreter that detects UB in many cases) and `loom` (a permutation tester for concurrency).
- Audit dependencies with `cargo geiger` or `cargo vet` to see where `unsafe` is concentrated.

```mermaid
flowchart TD
    A["Application logic: safe Rust only"] --> B["Safe abstraction: documented invariants"]
    B --> C["Small unsafe core: raw pointers, FFI, registers"]
    C --> D["Hardware, OS, C libraries"]
    E["Compiler: ownership, borrowing, Send and Sync checks"] -. "verifies" .-> A
    E -. "verifies callers of" .-> B
    F["Miri, loom, review, fuzzing"] -. "audits" .-> C
```

#### What Rust Prevents and What It Does Not

| Prevented in safe Rust | Not prevented |
| --- | --- |
| Use-after-free, double free | Memory leaks (`Rc` cycles, `mem::forget`) |
| Buffer overflow and out-of-bounds reads or writes (checked, panics) | Panics from indexing, `unwrap`, division by zero, explicit `panic!` |
| Uninitialized memory reads | Integer overflow wrapping in release builds (unless `overflow-checks` is enabled) |
| Null pointer dereference | Deadlock and livelock |
| Data races on shared memory | Race conditions at the logical level (wrong ordering of valid operations) |
| Iterator invalidation | Priority inversion and scheduling jitter |
| Dangling references | Wrong units, wrong frames, wrong physics |
| Type confusion without `unsafe` | Hardware misconfiguration, timing violations, sensor faults |

---

### Error Handling and Panics

Recoverable errors use `Result`. Errors are ordinary values, so a driver's failure mode appears in its signature.

**Example:** panic-free parsing of a binary frame from a bus.

```rust
#[derive(Debug, PartialEq)]
pub enum ParseError {
    TooShort,
}

#[derive(Debug, PartialEq)]
pub struct Frame {
    pub id: u16,
    pub value: f32,
}

/// Wire format (little endian): id: u16, value: f32.
pub fn parse_frame(buf: &[u8]) -> Result<Frame, ParseError> {
    let (id_bytes, rest) = buf.split_first_chunk::<2>().ok_or(ParseError::TooShort)?;
    let (val_bytes, _rest) = rest.split_first_chunk::<4>().ok_or(ParseError::TooShort)?;
    Ok(Frame {
        id: u16::from_le_bytes(*id_bytes),
        value: f32::from_le_bytes(*val_bytes),
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn rejects_short_input() {
        assert_eq!(parse_frame(&[1, 0]), Err(ParseError::TooShort));
    }

    #[test]
    fn parses_valid_frame() {
        let mut buf = [0u8; 6];
        buf[..2].copy_from_slice(&7u16.to_le_bytes());
        buf[2..].copy_from_slice(&1.5f32.to_le_bytes());
        assert_eq!(parse_frame(&buf), Ok(Frame { id: 7, value: 1.5 }));
    }
}
```

Explicit `from_le_bytes` avoids both endianness bugs and the unaligned-access hazards of overlaying a struct on a buffer.

#### Panic Policy

| Mechanism | Effect | Guidance |
| --- | --- | --- |
| `panic = "unwind"` (default on `std` targets) | Unwinds the stack, running destructors | Unwinding tables increase binary size and add a non-deterministic slow path |
| `panic = "abort"` | Terminates immediately | Common for firmware and controllers. Destructors do not run, so safety actions must not depend on `Drop` |
| `catch_unwind` | Catches an unwind (not under `panic = "abort"`) | Use at FFI boundaries and thread tops, not as general control flow |
| Panic across `extern "C"` | Aborts the process (since Rust 1.81) | Never let panics escape into C or C++ callers |
| `#![no_std]` firmware | A `#[panic_handler]` is required | Typical handlers halt, reset, or force outputs to a safe state |

Lints that remove panic sources from real-time code:

```rust
#![deny(
    clippy::unwrap_used,
    clippy::expect_used,
    clippy::panic,
    clippy::indexing_slicing,
    clippy::arithmetic_side_effects
)]
```

`indexing_slicing` flags `v[i]`, so use `v.get(i)` and handle `None`. `arithmetic_side_effects` is strict and noisy, so it is usually enabled only for safety-critical crates.

#### Integer Arithmetic

In debug builds an overflowing `+` panics. In release builds the default is two's-complement wraparound, unless `overflow-checks = true` is set. For counters and fixed-point math, choose the behavior explicitly:

| Method | Behavior |
| --- | --- |
| `a.wrapping_add(b)` | Wraps modulo $2^n$ (intended for tick counters and ring indices) |
| `a.saturating_add(b)` | Clamps at the type's limits (appropriate for actuator commands) |
| `a.checked_add(b)` | Returns `None` on overflow |
| `a.overflowing_add(b)` | Returns the wrapped value plus an overflow flag |

---

### Memory Layout, Allocation, and `no_std`

#### The Three Library Layers

(svg_diagram) The standard library is split into layers, so the same code can target a bare-metal microcontroller or a Linux computer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="100%" role="img" aria-label="Rust library layers (svg_diagram)">
<text x="10" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Rust Library Layers and Targets (svg_diagram)</text>
<rect x="40" y="40" width="320" height="70" fill="#4C9BE8" fill-opacity="0.75" stroke="currentColor" />
<text x="52" y="62" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">std</text>
<text x="52" y="82" font-family="sans-serif" font-size="12" fill="currentColor">threads, files, sockets, time, Mutex, HashMap</text>
<text x="52" y="100" font-family="sans-serif" font-size="11" fill="currentColor">needs an operating system</text>
<rect x="40" y="110" width="320" height="70" fill="#6CC070" fill-opacity="0.75" stroke="currentColor" />
<text x="52" y="132" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">alloc</text>
<text x="52" y="152" font-family="sans-serif" font-size="12" fill="currentColor">Vec, Box, String, Rc, Arc, BTreeMap</text>
<text x="52" y="170" font-family="sans-serif" font-size="11" fill="currentColor">needs a global allocator, no OS required</text>
<rect x="40" y="180" width="320" height="70" fill="#E8B84C" fill-opacity="0.75" stroke="currentColor" />
<text x="52" y="202" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">core</text>
<text x="52" y="222" font-family="sans-serif" font-size="12" fill="currentColor">Option, Result, slices, iterators, atomics, f64 math basics</text>
<text x="52" y="240" font-family="sans-serif" font-size="11" fill="currentColor">no heap, no OS: always available</text>
<text x="400" y="75" font-family="sans-serif" font-size="12" fill="currentColor">Linux controller, services,</text>
<text x="400" y="91" font-family="sans-serif" font-size="12" fill="currentColor">tooling (std)</text>
<text x="400" y="145" font-family="sans-serif" font-size="12" fill="currentColor">MCU with an allocator,</text>
<text x="400" y="161" font-family="sans-serif" font-size="12" fill="currentColor">or kernel-style code</text>
<text x="400" y="215" font-family="sans-serif" font-size="12" fill="currentColor">bare-metal firmware,</text>
<text x="400" y="231" font-family="sans-serif" font-size="12" fill="currentColor">safety MCU, ISR-level code</text>
<text x="40" y="285" font-family="sans-serif" font-size="11" fill="currentColor">Each layer builds on the one below. Write algorithms against core so they run on every target.</text>
<text x="40" y="303" font-family="sans-serif" font-size="10" fill="currentColor">Schematic only: exact contents of each layer vary by Rust version and target.</text>
</svg>

A common structure is a `#![no_std]` library crate holding control algorithms, parsers, and state machines, unit-tested on the host, with thin `std` or firmware binaries around it:

```rust
// lib.rs of a control-algorithms crate
#![cfg_attr(not(test), no_std)]

pub mod pid;
pub mod frame;
```

For `f64` math functions (`sin`, `sqrt`, and so on) in `no_std`, use the `libm` crate, because `core` provides only a subset of float methods.

#### Allocation Is Explicit

Heap allocation in Rust is visible in types (`Box`, `Vec`, `String`, `Arc`, `HashMap`). The same two-phase lifecycle used for C++ real-time code applies: allocate and pre-fault during initialization, then run a steady-state loop that allocates nothing. (Memory locking with `mlockall` pins pages in RAM so they cannot be swapped out, and pre-faulting touches every page so no first-touch page fault occurs later.)

| Item | Real-time safe in the steady-state loop? | Alternative |
| --- | --- | --- |
| `[T; N]`, structs on the stack | Yes |  |
| `Vec::push` within reserved capacity | Yes (no reallocation) | Reserve with `Vec::with_capacity` at init |
| `Vec::push` beyond capacity, `String` growth, `format!` | No | `heapless::Vec`, `heapless::String`, `arrayvec` |
| `Box::new`, `Arc::new`, `Rc::new` | No | Pre-allocated pools, indices into arrays |
| `HashMap` | No (allocates and rehashes) | `heapless::FnvIndexMap`, sorted arrays |
| `println!`, `eprintln!` | No (locks, I/O) | Hand records to a non-real-time thread |
| `std::sync::mpsc` and `tokio::sync` channels | No | Fixed-capacity SPSC queues |
| `std::thread::spawn` | Initialization only |  |
| `Mutex` shared with non-real-time threads | Avoid | Lock-free handoff |
| Recursion, loops bounded by input data | Avoid | Explicit iteration limits |

**Example:** detecting accidental allocation in a test with a counting global allocator.

```rust
use std::alloc::{GlobalAlloc, Layout, System};
use std::sync::atomic::{AtomicUsize, Ordering};

struct CountingAlloc;

static ALLOCATIONS: AtomicUsize = AtomicUsize::new(0);

unsafe impl GlobalAlloc for CountingAlloc {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
        ALLOCATIONS.fetch_add(1, Ordering::Relaxed);
        // SAFETY: forwarding the caller's valid layout to the system allocator.
        unsafe { System.alloc(layout) }
    }

    unsafe fn dealloc(&self, ptr: *mut u8, layout: Layout) {
        // SAFETY: `ptr` and `layout` come from a matching `alloc` call.
        unsafe { System.dealloc(ptr, layout) }
    }
    // alloc_zeroed and realloc use default implementations that call `alloc`.
}

#[global_allocator]
static GLOBAL: CountingAlloc = CountingAlloc;

fn control_step(state: &mut [f64; 16]) {
    for x in state.iter_mut() {
        *x *= 0.999;
    }
}

fn main() {
    let mut state = [1.0f64; 16];
    let before = ALLOCATIONS.load(Ordering::Relaxed);
    for _ in 0..10_000 {
        control_step(&mut state);
    }
    let after = ALLOCATIONS.load(Ordering::Relaxed);
    assert_eq!(before, after, "control loop allocated memory");
    println!("allocations in loop: {}", after - before);
}
```

**Output**

```text
allocations in loop: 0
```

Run this check in a single-threaded test, because other threads' allocations would also be counted. The `assert_no_alloc` crate packages the same idea with a scoped guard [Unverified: check its current API].

#### Layout Control

Rust's default struct layout is unspecified and the compiler may reorder fields. For anything crossing a hardware, network, or FFI boundary:

| Attribute | Meaning |
| --- | --- |
| `#[repr(C)]` | C-compatible field order and padding |
| `#[repr(transparent)]` | Same layout as the single non-zero-sized field (safe for newtypes crossing FFI) |
| `#[repr(u8)]` / `#[repr(i32)]` on enums | Fixed discriminant size |
| `#[repr(packed)]` | No padding. References to packed fields can be unaligned and are rejected or warned about, so copy fields out |
| `#[repr(align(64))]` | Minimum alignment, used to avoid false sharing |

Use explicit byte conversion (`to_le_bytes`, `from_le_bytes`) for wire formats. The `zerocopy` and `bytemuck` crates provide checked zero-copy casts for plain-data types without hand-written `unsafe`.

---

### Type-Driven Design for Robot Software

#### Units and Frames in the Type System

Mixing units or coordinate frames is a classic robotics bug. Newtypes with zero-sized marker types make such mistakes compile errors at no runtime cost.

**Example:** frame-tagged vectors and transforms.

```rust
use core::marker::PhantomData;
use core::ops::Add;

#[derive(Clone, Copy, Debug)]
pub struct Base;
#[derive(Clone, Copy, Debug)]
pub struct Tool;

#[derive(Clone, Copy, Debug)]
pub struct Vec3<F> {
    pub x: f64,
    pub y: f64,
    pub z: f64,
    _frame: PhantomData<F>,
}

impl<F> Vec3<F> {
    pub const fn new(x: f64, y: f64, z: f64) -> Self {
        Self { x, y, z, _frame: PhantomData }
    }
}

// Addition is only defined between vectors in the same frame.
impl<F> Add for Vec3<F> {
    type Output = Vec3<F>;
    fn add(self, o: Self) -> Self::Output {
        Vec3::new(self.x + o.x, self.y + o.y, self.z + o.z)
    }
}

/// Rigid transform that maps coordinates from frame `From` to frame `To`.
#[derive(Clone, Copy, Debug)]
pub struct Transform<From, To> {
    rot: [[f64; 3]; 3],
    trans: [f64; 3],
    _frames: PhantomData<(From, To)>,
}

impl<From, To> Transform<From, To> {
    pub const fn new(rot: [[f64; 3]; 3], trans: [f64; 3]) -> Self {
        Self { rot, trans, _frames: PhantomData }
    }

    pub fn apply(&self, v: Vec3<From>) -> Vec3<To> {
        let r = &self.rot;
        Vec3::new(
            r[0][0] * v.x + r[0][1] * v.y + r[0][2] * v.z + self.trans[0],
            r[1][0] * v.x + r[1][1] * v.y + r[1][2] * v.z + self.trans[1],
            r[2][0] * v.x + r[2][1] * v.y + r[2][2] * v.z + self.trans[2],
        )
    }
}

fn main() {
    let tool_to_base: Transform<Tool, Base> = Transform::new(
        [[1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [0.0, 0.0, 1.0]],
        [0.0, 0.0, 0.5],
    );
    let tip_in_tool: Vec3<Tool> = Vec3::new(0.0, 0.0, 0.1);
    let tip_in_base: Vec3<Base> = tool_to_base.apply(tip_in_tool);
    println!("{:.2} {:.2} {:.2}", tip_in_base.x, tip_in_base.y, tip_in_base.z);

    // let wrong = tip_in_tool + tip_in_base;   // error: mismatched types Vec3<Tool> vs Vec3<Base>
}
```

**Output**

```text
0.00 0.00 0.60
```

For physical units, the `uom` crate provides dimensional analysis over quantities such as length, velocity, and torque [Unverified: confirm current version and `no_std` support]. The same idea works for angle types (radians versus degrees) and time (`core::time::Duration` is already a distinct type).

#### Typestate Pattern

Typestate encodes an object's state in its type, so illegal operations do not compile. Transitions consume `self` and return the new state.

**Example:** a drive that cannot be commanded unless it is enabled.

```rust
use core::marker::PhantomData;

pub struct Disabled;
pub struct Enabled;

pub struct Drive<S> {
    torque_limit_nm: f32,
    last_torque_nm: f32,
    _state: PhantomData<S>,
}

impl Drive<Disabled> {
    pub fn new(torque_limit_nm: f32) -> Self {
        Self { torque_limit_nm, last_torque_nm: 0.0, _state: PhantomData }
    }

    /// Consumes the disabled drive and returns an enabled one.
    pub fn enable(self) -> Drive<Enabled> {
        // ... write the enable bit to the hardware ...
        Drive { torque_limit_nm: self.torque_limit_nm, last_torque_nm: 0.0, _state: PhantomData }
    }
}

impl Drive<Enabled> {
    pub fn set_torque(&mut self, t: f32) {
        let t = if t.is_finite() { t } else { 0.0 };   // reject NaN and infinity
        self.last_torque_nm = t.clamp(-self.torque_limit_nm, self.torque_limit_nm);
        // ... write the command to the hardware ...
    }

    pub fn disable(self) -> Drive<Disabled> {
        // ... clear the enable bit ...
        Drive { torque_limit_nm: self.torque_limit_nm, last_torque_nm: 0.0, _state: PhantomData }
    }
}

// Drive::<Disabled>::new(5.0).set_torque(1.0);   // error: no method `set_torque` for Drive<Disabled>
```

The same approach models GPIO pin modes in embedded HAL crates, bus peripheral configuration, and protocol handshakes.

#### Runtime State Machines with Enums

When the state depends on runtime events, an `enum` with an exhaustive `match` makes every transition visible.

**Example**

```rust
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Mode {
    Idle,
    Homing { progress: f32 },
    Running,
    Fault { code: u16 },
}

#[derive(Clone, Copy, Debug)]
pub enum Event {
    Start,
    HomeDone,
    Fault(u16),
    Reset,
}

pub fn on_event(mode: Mode, event: Event) -> Mode {
    match (mode, event) {
        (_, Event::Fault(code)) => Mode::Fault { code },        // a fault is reachable from every state
        (Mode::Idle, Event::Start) => Mode::Homing { progress: 0.0 },
        (Mode::Homing { .. }, Event::HomeDone) => Mode::Running,
        (Mode::Fault { .. }, Event::Reset) => Mode::Idle,
        (m, _) => m,                                            // ignore events that do not apply
    }
}
```

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Homing: Start
    Homing --> Running: HomeDone
    Idle --> Fault: Fault
    Homing --> Fault: Fault
    Running --> Fault: Fault
    Fault --> Idle: Reset
```

The catch-all arm `(m, _) => m` is convenient but weakens the exhaustiveness check, because adding a new `Event` variant no longer forces a review of each state. For safety-critical machines, list the ignored combinations explicitly.

#### RAII Guards and Their Limits

`Drop` runs when a value goes out of scope, which suits "disable on exit" behavior.

```rust
pub trait Drive {
    fn enable(&mut self);
    fn disable(&mut self);
    fn set_torque(&mut self, t: f32);
}

pub struct EnabledGuard<'a, D: Drive> {
    drive: &'a mut D,
}

impl<'a, D: Drive> EnabledGuard<'a, D> {
    pub fn new(drive: &'a mut D) -> Self {
        drive.enable();
        Self { drive }
    }

    pub fn set_torque(&mut self, t: f32) {
        self.drive.set_torque(t);
    }
}

impl<D: Drive> Drop for EnabledGuard<'_, D> {
    fn drop(&mut self) {
        self.drive.disable();   // runs on early return and `?`
    }
}
```

**Important limit:** `Drop` does not run after `panic = "abort"`, after `mem::forget`, after a process kill, or after a hang. A guard is a convenience for orderly shutdown. The actual safe-state guarantee must come from an independent mechanism such as a hardware watchdog, drive-side timeout, or safety controller.

---

### Concurrency

#### Send, Sync, and Compile-Time Race Freedom

Two marker traits describe thread safety:

- `Send`: a value of this type may be moved to another thread.
- `Sync`: `&T` may be shared between threads (equivalent to `T: Sync` meaning shared references are `Send`).

The compiler derives them automatically from a type's fields. `Rc<T>` is neither, since its reference count is not atomic, so sending it to a thread is a compile error:

```rust
use std::rc::Rc;
use std::thread;

fn main() {
    let shared = Rc::new(5);
    let handle = thread::spawn(move || {
        // error[E0277]: `Rc<i32>` cannot be sent between threads safely
        println!("{shared}");
    });
    handle.join().unwrap();
}
```

Shared mutable state requires a type that provides synchronization: `Mutex<T>`, `RwLock<T>`, or `Atomic*`. A `Mutex<T>` owns its data, so the data can only be reached through the lock guard. There is no way to forget to lock.

```rust
use std::sync::{Arc, Mutex};
use std::thread;

fn main() {
    let gain = Arc::new(Mutex::new(1.0_f64));

    let handles: Vec<_> = (0..4)
        .map(|i| {
            let gain = Arc::clone(&gain);
            thread::spawn(move || {
                let mut g = gain.lock().unwrap();   // poisoned only if another holder panicked
                *g += i as f64;
            })
        })
        .collect();

    for h in handles {
        h.join().unwrap();
    }
    println!("{}", *gain.lock().unwrap());
}
```

**Output**

```text
7
```

#### Mutexes Are Not Real-Time Primitives

A mutex acquisition can block, and `std::sync::Mutex` provides no priority-inheritance guarantee. Priority inversion occurs when a high-priority thread waits on a lock held by a low-priority thread that a medium-priority thread keeps preempting. Rust's guarantees do not remove this problem. Options for a real-time thread:

- Use wait-free handoff (below), so the real-time side never takes a lock shared with non-real-time code.
- Wrap a POSIX mutex configured with `PTHREAD_PRIO_INHERIT` through `libc`, with tiny, allocation-free critical sections.
- Give each mutable object a single owner thread.

Also note that `Mutex::lock().unwrap()` panics if the mutex is poisoned. Real-time code should handle the `Err` case explicitly or avoid mutexes entirely.

#### Atomics and the Memory Model

Rust's atomics follow the C++20 memory model, so reasoning about orderings transfers directly between the two languages. `Ordering::Relaxed` gives atomicity only. `Release` on a store paired with `Acquire` on a load that reads that value creates a synchronizes-with edge, so everything written before the release is visible after the acquire. `AcqRel` combines both for read-modify-write operations, and `SeqCst` adds a single global order. Rust has no `consume` ordering.

| Pattern | Ordering |
| --- | --- |
| Publish data, then set a flag | `store(Release)` on the flag, `load(Acquire)` on the consumer side |
| Pure statistics or heartbeat counters | `Relaxed` |
| Each thread writes one variable and then reads the other's (store buffering) | `SeqCst` |
| When unsure | `SeqCst`, and weaken only with a written justification |

On x86-64, acquire and release are free for plain loads and stores, so ordering bugs often remain invisible until the code runs on Arm. Test weak orderings on the target architecture and use `loom` for exhaustive interleaving checks of small algorithms.

#### Single-Producer Single-Consumer Ring Buffer

A wait-free SPSC queue hands commands or telemetry across the real-time boundary without locks. Each index has exactly one writer. The type system can enforce that: `split` returns one `Producer` and one `Consumer`, neither of which is `Clone`.

**Example**

```rust
use core::cell::UnsafeCell;
use core::mem::MaybeUninit;
use core::sync::atomic::{AtomicUsize, Ordering};

#[repr(align(64))]
struct CachePadded<T>(T);   // keeps head and tail on separate cache lines (avoids false sharing)

pub struct Spsc<T, const N: usize> {
    head: CachePadded<AtomicUsize>,   // written only by the producer
    tail: CachePadded<AtomicUsize>,   // written only by the consumer
    buf: [UnsafeCell<MaybeUninit<T>>; N],
}

// SAFETY: slots are accessed by at most one thread at a time. The producer touches only
// slots between tail and head+1 before publishing, and the consumer only slots between
// tail and head, with Release/Acquire on the indices transferring ownership.
unsafe impl<T: Send, const N: usize> Sync for Spsc<T, N> {}

impl<T, const N: usize> Spsc<T, N> {
    pub const fn new() -> Self {
        const { assert!(N >= 2 && N.is_power_of_two()) };
        Self {
            head: CachePadded(AtomicUsize::new(0)),
            tail: CachePadded(AtomicUsize::new(0)),
            buf: [const { UnsafeCell::new(MaybeUninit::uninit()) }; N],
        }
    }

    /// Borrowing `&mut self` guarantees that only one producer and one consumer exist.
    pub fn split(&mut self) -> (Producer<'_, T, N>, Consumer<'_, T, N>) {
        (Producer { q: self }, Consumer { q: self })
    }
}

impl<T, const N: usize> Drop for Spsc<T, N> {
    fn drop(&mut self) {
        let mut t = *self.tail.0.get_mut();
        let h = *self.head.0.get_mut();
        while t != h {
            // SAFETY: slots in [tail, head) hold initialized values; we have exclusive access.
            unsafe { self.buf[t & (N - 1)].get_mut().assume_init_drop() };
            t = t.wrapping_add(1);
        }
    }
}

pub struct Producer<'a, T, const N: usize> {
    q: &'a Spsc<T, N>,
}

pub struct Consumer<'a, T, const N: usize> {
    q: &'a Spsc<T, N>,
}

impl<T, const N: usize> Producer<'_, T, N> {
    /// Returns `Err(v)` if the queue is full. Never blocks, never allocates.
    pub fn push(&mut self, v: T) -> Result<(), T> {
        let q = self.q;
        let h = q.head.0.load(Ordering::Relaxed);        // only this thread writes head
        let t = q.tail.0.load(Ordering::Acquire);        // observe consumer progress
        if h.wrapping_sub(t) == N {
            return Err(v);                               // full
        }
        // SAFETY: slot h is outside [tail, head), so the consumer will not read it
        // until we publish with the Release store below.
        unsafe { (*q.buf[h & (N - 1)].get()).write(v) };
        q.head.0.store(h.wrapping_add(1), Ordering::Release);
        Ok(())
    }
}

impl<T, const N: usize> Consumer<'_, T, N> {
    pub fn pop(&mut self) -> Option<T> {
        let q = self.q;
        let t = q.tail.0.load(Ordering::Relaxed);        // only this thread writes tail
        let h = q.head.0.load(Ordering::Acquire);        // observe published elements
        if h == t {
            return None;                                 // empty
        }
        // SAFETY: slot t was initialized by the producer before its Release store of head.
        let v = unsafe { (*q.buf[t & (N - 1)].get()).assume_init_read() };
        q.tail.0.store(t.wrapping_add(1), Ordering::Release);   // hand the slot back
        Some(v)
    }
}

fn main() {
    let mut q: Spsc<u32, 8> = Spsc::new();
    let (mut tx, mut rx) = q.split();

    std::thread::scope(|s| {
        s.spawn(move || {
            for i in 0..1000u32 {
                while tx.push(i).is_err() {
                    std::hint::spin_loop();              // demonstration only
                }
            }
        });
        s.spawn(move || {
            let mut expect = 0u32;
            while expect < 1000 {
                if let Some(v) = rx.pop() {
                    assert_eq!(v, expect);               // FIFO order preserved
                    expect += 1;
                }
            }
        });
    });
    println!("transferred 1000 items in order");
}
```

**Output**

```text
transferred 1000 items in order
```

Notes on the design:

- `Producer` and `Consumer` are `Send` (because `Spsc` is `Sync` when `T: Send`) but not `Clone`, so a second producer cannot be created. This turns the "single producer" rule into a compile-time property.
- The `Relaxed` load of the thread's own index is correct because only that thread writes it. The `Acquire` load of the other index pairs with the other side's `Release` store.
- Indices grow monotonically with wrapping arithmetic. Because `N` is a power of two, masking with `N - 1` stays correct across wraparound.
- Production code usually uses a vetted crate such as `rtrb`, `ringbuf`, or `heapless::spsc` [Unverified: confirm current APIs and real-time properties before adopting]. Verify any hand-written version with Miri and `loom`.

**Other handoff patterns**

| Need | Approach |
| --- | --- |
| Ordered stream (commands, telemetry, log records) | SPSC ring |
| Only the latest value matters (sensor sample, setpoint) | Triple buffer (for example the `triple_buffer` crate [Unverified: verify wait-freedom claims for the version used]) |
| Rare configuration changes | Build an immutable value, then swap a pointer on a non-real-time thread and reclaim the old value there |
| Many producers | One SPSC ring per producer, drained by a single consumer |

`tokio::sync::watch` and `std::sync::mpsc` are convenient but allocate or lock internally, so they belong on the non-real-time side.

---

### Real-Time Linux with Rust

A controller on a PREEMPT_RT Linux system needs locked memory, a real-time scheduling policy, CPU affinity, and a drift-free periodic loop. Rust's standard library exposes none of these, so code calls POSIX through the `libc` crate (or the safer `nix` wrapper, or `thread-priority`).

**Example**

```rust
use std::io;
use std::mem;
use std::ptr;

fn lock_all_memory() -> io::Result<()> {
    // SAFETY: mlockall takes only flag arguments and has no memory-safety preconditions.
    if unsafe { libc::mlockall(libc::MCL_CURRENT | libc::MCL_FUTURE) } != 0 {
        return Err(io::Error::last_os_error());
    }
    Ok(())
}

fn set_fifo_priority(priority: i32) -> io::Result<()> {
    // SAFETY: sched_param is a plain C struct, so a zeroed value is valid.
    let mut param: libc::sched_param = unsafe { mem::zeroed() };
    param.sched_priority = priority;
    // pid 0 means the calling thread on Linux.
    // SAFETY: `param` is a valid, initialized sched_param that lives across the call.
    if unsafe { libc::sched_setscheduler(0, libc::SCHED_FIFO, &param) } != 0 {
        return Err(io::Error::last_os_error());
    }
    Ok(())
}

fn pin_to_cpu(cpu: usize) -> io::Result<()> {
    // SAFETY: cpu_set_t is a plain bitmask struct, and zeroed is the empty set.
    let mut set: libc::cpu_set_t = unsafe { mem::zeroed() };
    libc::CPU_SET(cpu, &mut set);
    // SAFETY: `set` is valid for the size passed.
    if unsafe { libc::sched_setaffinity(0, mem::size_of::<libc::cpu_set_t>(), &set) } != 0 {
        return Err(io::Error::last_os_error());
    }
    Ok(())
}

fn now_monotonic() -> libc::timespec {
    // SAFETY: timespec is plain data, and clock_gettime fills it.
    let mut ts: libc::timespec = unsafe { mem::zeroed() };
    unsafe { libc::clock_gettime(libc::CLOCK_MONOTONIC, &mut ts) };
    ts
}

fn add_ns(ts: &mut libc::timespec, ns: i64) {
    let total = ts.tv_nsec as i64 + ns;
    ts.tv_sec += (total / 1_000_000_000) as libc::time_t;
    ts.tv_nsec = (total % 1_000_000_000) as _;
}

/// Sleeps until an absolute CLOCK_MONOTONIC time, retrying if interrupted by a signal.
fn sleep_until(ts: &libc::timespec) {
    loop {
        // SAFETY: `ts` is valid, and a null remainder pointer is permitted with TIMER_ABSTIME.
        // clock_nanosleep returns the error number directly (it does not set errno).
        let rc = unsafe {
            libc::clock_nanosleep(libc::CLOCK_MONOTONIC, libc::TIMER_ABSTIME, ts, ptr::null_mut())
        };
        if rc != libc::EINTR {
            break;
        }
    }
}

fn control_step(state: &mut [f64; 16]) {
    for x in state.iter_mut() {
        *x *= 0.999;
    }
}

fn main() -> io::Result<()> {
    // Initialization phase: configure the process, then allocate everything.
    lock_all_memory()?;
    set_fifo_priority(80)?;
    pin_to_cpu(2)?;

    let mut state = [1.0f64; 16];           // pre-allocated state, no heap
    let period_ns: i64 = 1_000_000;         // 1 kHz
    let mut next = now_monotonic();

    // Steady-state phase: no allocation, no I/O, bounded work per cycle.
    for _cycle in 0..10_000 {
        control_step(&mut state);
        add_ns(&mut next, period_ns);
        sleep_until(&next);                 // absolute time prevents drift
    }
    Ok(())
}
```

**Output**

On a correctly privileged system the program exits silently. Without `CAP_SYS_NICE` or a sufficient `RLIMIT_MEMLOCK`, `main` returns an error, which Rust prints in `Debug` form. Illustrative:

```text
Error: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
```

Additional guidance:

- **Pre-fault the stack and heap.** `MCL_FUTURE` locks pages as they are mapped, but the first touch of each page can still cause a minor page fault. Write to every page of working buffers, and touch a large stack array once before the loop. For threads, `std::thread::Builder::stack_size` sets the stack size, and the thread should pre-fault its own stack before entering the loop.
- **Inheritance.** A thread spawned from a `SCHED_FIFO` thread inherits that policy by default, so set scheduling explicitly for every thread rather than relying on defaults.
- **Overruns.** Compare the wake-up time with `next` each cycle, count missed periods, and trigger a safe-state transition above a threshold.
- **Startup cost.** The standard library's first use of some facilities (formatting, thread-local setup) may fault pages in. Exercise every code path once before locking down.
- **Privileges.** Grant `CAP_SYS_NICE` and `CAP_IPC_LOCK` through the service manager instead of running as root.

The measurement and tuning workflow is the same as for any real-time Linux process: run `cyclictest` and application-level latency histograms under load, and track the maximum rather than the average.

---

### Numerics and Control

#### Floating Point

- `f32` and `f64` follow IEEE 754. Machine epsilon is $2^{-23} \approx 1.19 \times 10^{-7}$ for `f32` and $2^{-52} \approx 2.22 \times 10^{-16}$ for `f64`. Accumulate integrators and odometry in `f64`.
- Stable Rust has no fast-math mode. The compiler does not reassociate float operations, which makes results more reproducible than with `-ffast-math`, but also means vectorized reductions need hand-written lane accumulation or an explicit SIMD approach.
- `f64::clamp` panics if either bound is NaN or if `min > max`. Validate limits at initialization. A NaN input to `clamp` returns NaN, so check inputs with `is_finite` at trust boundaries.
- Use `f64::total_cmp` when sorting floats, and `f64::rem_euclid` or `libm::remainder` for angle wrapping.
- SIMD: `core::arch` intrinsics are stable and architecture-specific. The portable `std::simd` API was unstable at the time of writing [Unverified: check current status]. Libraries such as `nalgebra` and `faer` use SIMD internally where supported.
- Flush-to-zero control for denormals has no stable portable API. It requires architecture-specific intrinsics or inline assembly, and it is per-thread state.

#### Discrete PID Controller

For sample period $T_s$ and error $e_k = r_k - y_k$, a positional PID with derivative on measurement is:

$$u_k = K_p\, e_k + K_i\, T_s \sum_{j=0}^{k} e_j - K_d\, \frac{y_k - y_{k-1}}{T_s}$$

Derivative on measurement avoids a spike when the setpoint steps. Conditional integration provides anti-windup: the integrator is frozen when the output is saturated and the error would push it further into saturation.

**Example**

```rust
#[derive(Clone, Copy, Debug)]
pub struct PidGains {
    pub kp: f64,
    pub ki: f64,
    pub kd: f64,
    pub out_min: f64,
    pub out_max: f64,
    pub d_alpha: f64, // derivative filter: 1.0 = unfiltered, smaller = stronger smoothing
}

#[derive(Debug)]
pub struct Pid {
    g: PidGains,
    integ: f64,
    d_filt: f64,
    prev_meas: f64,
    last_out: f64,
}

impl Pid {
    pub fn new(g: PidGains) -> Self {
        // Configuration-time validation: panicking here (init phase) is acceptable.
        assert!(g.out_min <= g.out_max, "invalid output limits");
        Self { g, integ: 0.0, d_filt: 0.0, prev_meas: 0.0, last_out: 0.0 }
    }

    pub fn reset(&mut self, measurement: f64) {
        self.integ = 0.0;
        self.d_filt = 0.0;
        self.prev_meas = measurement; // avoids a derivative kick on the first sample
        self.last_out = 0.0;
    }

    /// Allocation-free and panic-free for valid gains.
    pub fn update(&mut self, setpoint: f64, meas: f64, dt: f64) -> f64 {
        if !(dt > 0.0) || !dt.is_finite() || !setpoint.is_finite() || !meas.is_finite() {
            return self.last_out; // hold the previous output on bad input
        }

        let e = setpoint - meas;
        let d_raw = -(meas - self.prev_meas) / dt;
        self.d_filt += self.g.d_alpha * (d_raw - self.d_filt);

        let integ_candidate = self.integ + self.g.ki * e * dt;
        let u_unsat = self.g.kp * e + integ_candidate + self.g.kd * self.d_filt;
        let u = u_unsat.clamp(self.g.out_min, self.g.out_max);

        let pushing_high = u_unsat > self.g.out_max && e > 0.0;
        let pushing_low = u_unsat < self.g.out_min && e < 0.0;
        if !pushing_high && !pushing_low {
            self.integ = integ_candidate; // freeze the integrator while saturated
        }

        self.prev_meas = meas;
        self.last_out = u;
        u
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn gains() -> PidGains {
        PidGains { kp: 1.0, ki: 10.0, kd: 0.0, out_min: -1.0, out_max: 1.0, d_alpha: 1.0 }
    }

    #[test]
    fn saturated_error_does_not_wind_up() {
        let mut pid = Pid::new(gains());
        pid.reset(0.0);
        for _ in 0..1000 {
            assert_eq!(pid.update(100.0, 0.0, 0.001), 1.0); // saturated high
        }
        // Setpoint returns to the measurement. With a frozen integrator the output
        // drops to zero at once instead of staying pinned by accumulated windup.
        assert_eq!(pid.update(0.0, 0.0, 0.001), 0.0);
    }

    #[test]
    fn rejects_bad_time_step() {
        let mut pid = Pid::new(gains());
        pid.reset(0.0);
        assert_eq!(pid.update(1.0, 0.0, 0.0), 0.0);
        assert_eq!(pid.update(1.0, 0.0, f64::NAN), 0.0);
    }
}
```

The type holds only value fields, uses only `core` functionality, and does not allocate, so it works in a `no_std` firmware crate and in a Linux real-time loop alike.

#### Fixed-Point Arithmetic

Microcontrollers without a floating-point unit often use fixed-point values. In Q$m$.$f$ format a real number $x$ is stored as an integer $r$ with $x = r / 2^{f}$. Q15 in an `i16` covers $[-1, 1 - 2^{-15}]$ with resolution $2^{-15} \approx 3.05 \times 10^{-5}$. The product of two Q15 numbers is Q30, which must be rescaled and saturated:

```rust
/// Q15 multiply with rounding and saturation. The only overflow case is (-1.0) * (-1.0).
pub fn q15_mul(a: i16, b: i16) -> i16 {
    let p = (a as i32) * (b as i32);       // Q30, fits in i32
    let r = (p + (1 \<\< 14)) \>\> 15;         // round to nearest, back to Q15
    r.clamp(i16::MIN as i32, i16::MAX as i32) as i16
}
```

For example, `q15_mul(i16::MIN, i16::MIN)` computes $(-1) \times (-1) = 1$, which is not representable, so the result saturates to `i16::MAX`. The `fixed` crate provides typed fixed-point numbers [Unverified: confirm `no_std` support in the version used].

#### Linear Algebra

`nalgebra` is the most widely used Rust linear algebra crate for robotics. Fixed-size types (`Vector3<f64>`, `SMatrix<f64, 6, 6>`) are stack allocated, while dynamic types (`DMatrix`) allocate. `ndarray` provides n-dimensional arrays, and `faer` targets high-performance dense linear algebra [Unverified: compare current benchmarks before choosing].

**Example:** forward kinematics, Jacobian, and damped least-squares for a planar two-link arm.

```rust
use nalgebra::{Matrix2, Vector2};

fn fk(q: &Vector2<f64>, l1: f64, l2: f64) -> Vector2<f64> {
    Vector2::new(
        l1 * q[0].cos() + l2 * (q[0] + q[1]).cos(),
        l1 * q[0].sin() + l2 * (q[0] + q[1]).sin(),
    )
}

fn jacobian(q: &Vector2<f64>, l1: f64, l2: f64) -> Matrix2<f64> {
    let (s1, c1) = q[0].sin_cos();
    let (s12, c12) = (q[0] + q[1]).sin_cos();
    Matrix2::new(
        -l1 * s1 - l2 * s12, -l2 * s12,
         l1 * c1 + l2 * c12,  l2 * c12,
    )
}

/// Damped least squares: dq = J^T (J J^T + lambda^2 I)^{-1} v
fn dls_step(j: &Matrix2<f64>, v: &Vector2<f64>, lambda: f64) -> Option<Vector2<f64>> {
    let a = j * j.transpose() + Matrix2::identity() * (lambda * lambda);
    a.cholesky().map(|c| j.transpose() * c.solve(v))   // None if not positive definite
}

fn main() {
    let q = Vector2::new(0.0, std::f64::consts::FRAC_PI_2);
    let j = jacobian(&q, 1.0, 1.0);
    println!("tip = {:.3}, {:.3}", fk(&q, 1.0, 1.0)[0], fk(&q, 1.0, 1.0)[1]);
    println!("det(J) = {:.3}", j.determinant());
    match dls_step(&j, &Vector2::new(0.0, 0.1), 0.05) {
        Some(dq) => println!("dq = {:.4}, {:.4}", dq[0], dq[1]),
        None => println!("solve failed"),
    }
}
```

The dependency line is `nalgebra = "0.33"` or whichever version is current. The damping term keeps the system well-conditioned near singularities, where $\det(J) \to 0$ and a plain inverse diverges. Returning `Option` instead of panicking when the factorization fails is the idiomatic way to surface a numerical failure.

**Output**

Illustrative. Exact digits of `dq` depend on the arithmetic, and values near zero may appear as rounding noise:

```text
tip = 1.000, 1.000
det(J) = 1.000
dq = (small values determined by lambda)
```

---

### Hardware Abstraction and Embedded Rust

#### The Embedded Stack

| Layer | Crates (typical) | Role |
| --- | --- | --- |
| Peripheral Access Crate (PAC) | Generated by `svd2rust` from vendor SVD files | Type-safe register access, one type per register and field |
| Hardware Abstraction Layer (HAL) | `stm32f4xx-hal`, `nrf-hal`, `rp2040-hal`, `esp-hal`, Embassy HALs [Unverified: availability varies by chip family] | Safe drivers for GPIO, timers, PWM, SPI, I2C, CAN, ADC |
| Portable traits | `embedded-hal` (1.0), `embedded-hal-async`, `embedded-io` | Driver crates are written once against traits, and work on any HAL |
| Runtime | `cortex-m-rt` (startup, vector table), `riscv-rt` | Reset handler, `.data`/`.bss` initialization, linker script integration |
| Scheduling framework | RTIC, Embassy | Interrupt-driven or async task models |
| Debugging | `probe-rs`, `defmt`, `defmt-rtt`, `panic-probe` | Flashing, efficient logging, panic reporting |
| Data structures | `heapless` | Fixed-capacity `Vec`, `String`, queues, maps without a heap |

**Minimal bare-metal skeleton** (Cortex-M, illustrative):

```rust
#![no_std]
#![no_main]

use cortex_m_rt::entry;
use panic_halt as _;          // on panic: halt (a production firmware would reset or force a safe state)

#[entry]
fn main() -> ! {
    // Initialize clocks, peripherals, and static buffers here.
    loop {
        cortex_m::asm::wfi(); // wait for interrupt
    }
}
```

```toml
# .cargo/config.toml (illustrative; chip name and target depend on the board)
[build]
target = "thumbv7em-none-eabihf"

[target.thumbv7em-none-eabihf]
runner = "probe-rs run --chip <YOUR_CHIP>"
rustflags = ["-C", "link-arg=-Tlink.x"]
```

A `memory.x` file describes the device's flash and RAM regions for the linker.

#### Portable Drivers with `embedded-hal`

A driver written against `embedded-hal` traits compiles for any target that has a HAL implementing them, and can be tested on the host with mock implementations.

**Example**

```rust
#![no_std]

use embedded_hal::pwm::SetDutyCycle;

pub struct Motor<P: SetDutyCycle> {
    pwm: P,
}

impl<P: SetDutyCycle> Motor<P> {
    pub fn new(pwm: P) -> Self {
        Self { pwm }
    }

    /// `cmd` is a normalized command in [0.0, 1.0]. Non-finite input commands zero.
    pub fn set_command(&mut self, cmd: f32) -> Result<(), P::Error> {
        let cmd = if cmd.is_finite() { cmd.clamp(0.0, 1.0) } else { 0.0 };
        let max = self.pwm.max_duty_cycle();
        let duty = (cmd * f32::from(max)) as u16;   // `as` saturates, so no overflow
        self.pwm.set_duty_cycle(duty)
    }
}
```

The generic error type `P::Error` keeps the driver independent of any HAL's error enum, and the driver contains no `unsafe` code.

#### Scheduling Models: RTIC and Embassy

| Framework | Model | Notes |
| --- | --- | --- |
| RTIC | Tasks are interrupt handlers prioritized by the hardware interrupt controller. Shared resources are protected by the Stack Resource Policy (priority ceiling) | Deadlock-free by construction for its resource model, single shared stack, low overhead, analyzable timing. Macro syntax has changed across major versions, so check the documentation for the version used |
| Embassy | `async`/`await` tasks run by a cooperative executor, with hardware timers and interrupt-driven wakeups | Async futures compile to state machines without heap allocation. Cooperative scheduling means a task that does not `.await` can starve the others |

Both rely on a single compile-time-known set of tasks, which suits firmware where all memory must be statically accounted for.

#### Embedded Practices

| Practice | Detail |
| --- | --- |
| Release profile | `opt-level = "s"` or `"z"`, `lto = true`, `codegen-units = 1`, `panic = "abort"` |
| Heap-free by default | `heapless` containers, statically allocated buffers (`static mut` is discouraged and denied by default in edition 2024 for references, so use `StaticCell` or interior mutability types) |
| Interrupt handlers | Short and non-blocking. Set a flag or push to an SPSC queue and defer work to a task |
| Shared state with interrupts | Critical sections (`critical-section` crate), atomics, or framework-provided resources. Avoid `static mut` |
| Stack usage | Measure high-water marks, and use flip-link or stack overflow guards where available [Unverified: toolchain support varies] |
| Testing | Host-side unit tests for `no_std` logic, `embedded-hal-mock` for drivers, hardware-in-the-loop for timing |
| Update path | Dual-bank images, signed firmware, bootloader rollback, and a watchdog that resets on a failed boot |

---

### Async Rust and Services

`async fn` compiles to a state machine that does nothing until polled by an executor. This is efficient for I/O-heavy components such as network clients, message-bus bridges, and diagnostics, and for firmware (Embassy). It is not a real-time scheduler.

**Example:** a periodic health check on a non-real-time service.

```rust
use std::time::Duration;
use tokio::time::{interval, MissedTickBehavior};

#[tokio::main(flavor = "current_thread")]
async fn main() {
    let mut tick = interval(Duration::from_millis(100));
    tick.set_missed_tick_behavior(MissedTickBehavior::Skip);

    for n in 0..5 {
        tick.tick().await;   // the first tick completes immediately
        println!("health check {n}");
    }
}
```

The dependency declaration is `tokio = { version = "1", features = ["rt", "macros", "time"] }`.

**Output**

```text
health check 0
health check 1
health check 2
health check 3
health check 4
```

Guidance:

- Run hard real-time loops on dedicated OS threads with real-time scheduling, and keep `tokio` for non-real-time services. Pass data between them through lock-free queues.
- A blocking call or long computation inside an async task stalls every other task on that executor thread. Use `spawn_blocking` or dedicated threads for such work.
- Futures held across `.await` must be `Send` on multi-threaded executors, so holding a non-`Send` guard (such as a `MutexGuard`) across an `.await` fails to compile.
- Cancellation in async Rust is by dropping the future, so any cleanup that must happen has to be in a `Drop` implementation or an explicit shutdown path.

---

### Robotics Ecosystem

| Area | Notable projects | Status notes |
| --- | --- | --- |
| ROS 2 client libraries | `r2r`, `rclrs` (ros2_rust), `ros2-client` (pure Rust, over a Rust DDS implementation) | Maturity, message type coverage, and distribution support vary by project. Check each against the ROS 2 distribution in use [Unverified] |
| Messaging | Zenoh (implemented in Rust, with ROS 2 bridge and middleware integration), `iceoryx2` (zero-copy shared memory IPC) | Zenoh is widely used as a ROS 2 network layer [Unverified: confirm current RMW status for the target distribution] |
| Robotics runtimes and dataflow | Copper (`copper-rs`), `dora-rs` | Deterministic runtimes aimed at robotics pipelines [Unverified: maturity differs, evaluate for production use] |
| Math and kinematics | `nalgebra`, `ndarray`, `faer`, `k`, `rapier` (physics) | Solid for kinematics and simulation primitives. Whole-body dynamics libraries are far more mature in C++ (Pinocchio, Drake) |
| Fieldbus and hardware | `ethercrab` (EtherCAT master), `socketcan`, `serialport`, `i2cdev`, `spidev`, `gpiocdev`, `linux-embedded-hal` | Good coverage for Linux hardware access [Unverified: verify real-time characteristics before relying on them in a hard real-time path] |
| Perception and ML | `ort` (ONNX Runtime bindings), `candle`, `burn`, OpenCV bindings, `image` | Often bindings to C++ engines |
| Visualization | Rerun, Bevy (game engine, used for simulation and tools) | Strong for tooling |
| Serialization | `serde` with `bincode`, `postcard`, `serde_json`, `prost` (protobuf), `capnp` | `postcard` is designed for embedded use |

Realistic positioning: Rust is strongest for new drivers, communication layers, safety-critical modules, firmware, and tooling, and weakest where an existing C++ library has no equivalent (motion planning suites, full dynamics solvers, mature perception stacks). Wrapping those libraries through FFI is the usual compromise.

---

### Interoperability with C and C++

#### Exposing Rust Through a C ABI

C++ and ROS 2 components call Rust through an `extern "C"` interface with opaque handles, explicit ownership, and error codes.

**Example** (edition 2024 syntax; in earlier editions write `#[no_mangle]`):

```rust
use std::panic::{catch_unwind, AssertUnwindSafe};

// `Pid`, `PidGains` are the types from the PID controller example in this document.
pub struct Controller {
    pid: Pid,
}

#[unsafe(no_mangle)]
pub extern "C" fn controller_new(kp: f64, ki: f64, kd: f64, out_min: f64, out_max: f64) -> *mut Controller {
    let r = catch_unwind(|| {
        let gains = PidGains { kp, ki, kd, out_min, out_max, d_alpha: 1.0 };
        Box::into_raw(Box::new(Controller { pid: Pid::new(gains) }))
    });
    r.unwrap_or(std::ptr::null_mut())          // null on panic or invalid configuration
}

/// # Safety
/// `handle` must be a pointer returned by `controller_new` and not yet freed.
/// `out` must be valid for writing one `f64`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn controller_step(
    handle: *mut Controller,
    setpoint: f64,
    measurement: f64,
    dt: f64,
    out: *mut f64,
) -> i32 {
    if handle.is_null() || out.is_null() {
        return -1;
    }
    let r = catch_unwind(AssertUnwindSafe(|| {
        // SAFETY: caller guarantees `handle` is valid and uniquely accessed for this call.
        let c = unsafe { &mut *handle };
        c.pid.update(setpoint, measurement, dt)
    }));
    match r {
        Ok(u) => {
            // SAFETY: caller guarantees `out` is valid for writes.
            unsafe { *out = u };
            0
        }
        Err(_) => -2,
    }
}

/// # Safety
/// `handle` must come from `controller_new` and must not be used afterwards.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn controller_free(handle: *mut Controller) {
    if !handle.is_null() {
        // SAFETY: the pointer came from Box::into_raw in `controller_new`.
        drop(unsafe { Box::from_raw(handle) });
    }
}
```

```toml
# Cargo.toml
[lib]
crate-type = ["staticlib", "cdylib"]
```

`cbindgen` generates the matching C header from the Rust source, and CMake integrates the build through tools such as Corrosion [Unverified: check current usage notes]. Rules at the boundary:

- No panic may cross into C. Since Rust 1.81 an unwinding panic escaping an `extern "C"` function aborts the process, so catch panics and convert them to error codes (or compile with `panic = "abort"` and design for it).
- Use only FFI-safe types: `#[repr(C)]` structs, primitive integers and floats, raw pointers. `String`, `Vec`, `Option<Box<T>>` (outside the null-pointer-optimization case), and trait objects are not FFI-safe.
- State ownership explicitly: who allocates, who frees, and which allocator is used.

#### Calling C and C++ From Rust

| Tool | Use |
| --- | --- |
| `bindgen` | Generates Rust declarations from C headers (C++ support is partial) |
| `cxx` | Safe, checked bridge for a defined subset of C++ types (strings, vectors, smart pointers, opaque classes) |
| `autocxx` | Builds on `cxx` and `bindgen` to reduce boilerplate |
| `cc` crate | Compiles C and C++ sources from `build.rs` |
| PyO3 and `maturin` | Python bindings and packaging for Rust code |

In edition 2024, extern blocks are written `unsafe extern "C" { ... }`, and individual items can be marked `safe` or `unsafe` to document which calls need caller obligations.

#### Mixed-Language Architecture

```mermaid
flowchart LR
    subgraph RT["Rust real-time process: SCHED_FIFO, locked memory, isolated core"]
        C["Control loop on std thread"]
        H["Hardware interface: CAN or EtherCAT"]
    end
    subgraph SVC["Rust async services: tokio, non-real-time"]
        S["Diagnostics, fleet agent, configuration"]
        B["Message bridge: Zenoh or ROS 2"]
    end
    subgraph CPP["C++ libraries via FFI: cxx or bindgen"]
        P["Motion planner, perception"]
    end
    P -- "trajectory via SPSC ring" --> C
    B -- "latest setpoint via lock-free mailbox" --> C
    C -- "telemetry via SPSC ring" --> S
    C --> H
    H <--> D["Drives and sensors"]
    W["Watchdog: separate thread, process, or hardware"] -. "monitors heartbeat" .-> C
```

---

### Toolchain, Build, and Verification

#### Cargo and Reproducible Builds

```toml
# rust-toolchain.toml: pin the compiler version validated for the fleet
[toolchain]
channel = "1.90.0"
components = ["clippy", "rustfmt", "llvm-tools"]
targets = ["aarch64-unknown-linux-gnu", "thumbv7em-none-eabihf"]
```

```toml
# Cargo.toml: release profile for a controller
[profile.release]
opt-level = 3
lto = "fat"
codegen-units = 1
panic = "abort"
overflow-checks = true        # keep arithmetic checks in safety-relevant code
debug = "line-tables-only"    # symbols for crash analysis without full debug info
```

Practices:

- Commit `Cargo.lock` for applications and use `cargo build --locked` in CI.
- Rust releases every six weeks, and editions (2015, 2018, 2021, 2024) are opt-in per crate. Pin the toolchain and re-run the test and latency suites when upgrading.
- Cross-compile with `rustup target add <triple>` plus a linker (`cross` and `cargo-zigbuild` simplify this). Embedded targets use `thumbv*` or `riscv*` triples.
- Control compile times with `cargo check` during development, incremental builds, `sccache`, and a fast linker (`mold` or `lld`).

#### Quality and Safety Tooling

| Tool | Purpose |
| --- | --- |
| `cargo clippy` | Lints for correctness, performance, and style. Configure with `-D warnings` in CI |
| `cargo fmt` | Consistent formatting |
| Miri (`cargo +nightly miri test`) | Detects many forms of UB in `unsafe` code (slow, no real hardware or most FFI) |
| `loom` | Exhaustively explores thread interleavings of small concurrent algorithms |
| `cargo fuzz` (libFuzzer), `afl.rs` | Fuzzing of parsers and protocol handlers |
| `proptest`, `quickcheck` | Property-based tests (for example "encode then decode returns the input") |
| `cargo nextest`, `cargo llvm-cov` | Test execution and coverage |
| `criterion` | Statistical microbenchmarks |
| `cargo audit`, `cargo deny`, `cargo vet` | Vulnerability advisories, license and source policy, supply-chain review |
| Sanitizers (`-Zsanitizer=address,thread`) | Nightly-only checks, useful for `unsafe` and FFI code |
| Kani, Prusti, Creusot, Verus | Formal verification and model checking of selected properties [Unverified: capabilities and effort vary widely, so evaluate on a pilot module] |

#### Functional Safety and Certification

- There is no MISRA standard for Rust. Teams adopt project-specific subsets enforced with Clippy, `#![forbid(unsafe_code)]` in crates that do not need it, and review rules for `unsafe`.
- Qualified toolchains exist: Ferrocene is a downstream distribution of the Rust compiler that has been qualified for standards such as ISO 26262 and IEC 61508 [Unverified: confirm the current qualification scope, version, and target list with the vendor]. A formal language specification (the Ferrocene Language Specification) has been contributed to the Rust project.
- Certification evidence still requires requirements traceability, testing, coverage, and an independent safety architecture. A memory-safe language reduces one class of defects and does not replace the safety case.
- Treat `unsafe` code, FFI boundaries, and third-party dependencies as the primary review targets.

---

### Rust and C++ for Robotics

| Aspect | Rust | C++ |
| --- | --- | --- |
| Memory safety | Enforced by the compiler in safe code | Programmer discipline, sanitizers, static analysis |
| Data races | Compile-time prevented (safe code) | Detected by tools such as ThreadSanitizer at runtime |
| Real-time suitability | Excellent when allocation and panics are controlled | Excellent when allocation and exceptions are controlled |
| Ecosystem for robotics | Growing, with gaps in planning and dynamics libraries | Dominant (ROS 2, MoveIt, PCL, OpenCV, Drake, Pinocchio) |
| Embedded support | Strong, with a unified toolchain (`probe-rs`, Embassy, RTIC) | Strong and universal, with vendor toolchains |
| Compile time | Often slow for large projects | Often slow for large projects |
| Learning curve | Steep initially (ownership, lifetimes), gentler once internalized | Broad language with many pitfalls |
| Certification path | Emerging (qualified toolchains, no MISRA Rust) | Mature (MISRA C and C++, many qualified toolchains) |
| Interoperability | FFI and bridges needed to use C++ libraries | Native |
| Build and dependency management | Cargo (integrated, reproducible) | CMake, Conan, vcpkg, colcon (varied) |
| Metaprogramming | Traits, generics, macros (declarative and procedural) | Templates, concepts, `constexpr` |
| Binary stability | No stable Rust ABI | Fragile C++ ABI |

**Adoption guidance**

- Start with components where memory-safety bugs are most costly or most likely: protocol parsers, network-facing services, drivers, fleet agents, firmware for new boards.
- Keep stable C++ cores (planners, ROS 2 packages) and wrap them. Rewrite only where the benefit exceeds the cost.
- Define narrow, C-ABI-stable interfaces at language boundaries and test them from both sides.
- Budget for training, because the compile-time errors that frustrate newcomers are the same guarantees that deliver the safety benefit.

---

### Performance Engineering

- **Zero-cost abstractions:** iterators, closures, and generics typically compile to the same machine code as hand-written loops. Monomorphization can increase code size, which matters on small microcontrollers.
- **Bounds checks:** each indexed access is checked. In hot loops, prefer iterators (`iter().zip()`, `chunks_exact`) so the compiler can remove checks, or hoist a single length check before the loop. Measure before reaching for `get_unchecked`, which requires `unsafe`.
- **Cache behavior:** the rules from other systems languages apply. Prefer contiguous storage, structure-of-arrays when a loop touches only some fields, and `#[repr(align(64))]` to separate independently written hot data.
- **Link-time optimization and codegen units:** `lto = "fat"` and `codegen-units = 1` improve optimization at the cost of build time.
- **Inlining:** `#[inline]` hints cross-crate inlining for small functions, but the compiler usually decides well without it.
- **Profiling:** `perf`, flamegraphs (`cargo flamegraph`), `criterion` for microbenchmarks, and tracing crates (`tracing`, `tracy-client`) for latency analysis. Measure worst-case latency under load rather than only averages.
- **Dynamic dispatch:** `dyn Trait` costs an indirect call and blocks inlining. Use generics in hot paths and trait objects at coarse boundaries.

---

### Common Pitfalls

| Pitfall | Consequence | Better practice |
| --- | --- | --- |
| `unwrap()`, `expect()`, or `v[i]` in the control loop | A panic becomes a missed deadline or an abort | Handle `Option` and `Result`, use `get`, enforce Clippy lints |
| Allocating (`Vec::push` growth, `format!`, `Box::new`) in the steady-state loop | Latency spikes and page faults | Pre-allocate, use `heapless` containers, test with a counting allocator |
| Assuming `Drop` always runs | Unsafe outputs remain energized after a panic, `mem::forget`, or a kill | Independent watchdog and drive-side timeouts |
| Using `std::sync::Mutex` between real-time and non-real-time threads | Priority inversion, unbounded blocking | Lock-free queues or a priority-inheritance mutex |
| `tokio` for a hard real-time loop | Cooperative scheduling and a general-purpose thread pool | Dedicated `SCHED_FIFO` thread, with async only for services |
| Integer overflow wrapping silently in release | Corrupted counters or sign flips | `overflow-checks = true`, or explicit `wrapping_*` and `saturating_*` |
| NaN propagation through filters into actuator commands | Erratic motion | `is_finite` checks at trust boundaries, and output clamping |
| Overlaying `repr(packed)` structs or pointer-casting bus data | Unaligned access and endianness bugs | `from_le_bytes` or `zerocopy` |
| Unsound `unsafe impl Send` or `Sync` | Data races that the compiler can no longer catch | Minimal, documented, Miri- and `loom`-tested abstractions |
| Letting panics unwind through FFI | Process abort | `catch_unwind` and error codes at every `extern "C"` boundary |
| `static mut` globals | UB-prone aliasing (references to `static mut` are denied by default in edition 2024) | Atomics, `Mutex`, `critical-section`, `StaticCell` |
| Treating "it compiles" as "it is correct" | Logic, timing, and physics bugs survive | Tests, simulation, hardware-in-the-loop, latency measurement |
| Relying on a passing run on x86 for weak-ordering code | Latent bugs on Arm | Test on the target architecture and use `loom` |
| Unpinned toolchain or dependency versions across a fleet | Behavior and timing change between builds | `rust-toolchain.toml`, `Cargo.lock`, `--locked`, SBOM |
| Rewriting a mature C++ library in Rust without need | Cost without benefit | Wrap through FFI, and rewrite selectively |

---

**Conclusion**

Rust gives robotics and systems engineers a combination that is hard to find elsewhere: compile-time memory safety and data-race freedom, no garbage collector, direct hardware access, and one toolchain that spans microcontrollers, real-time Linux, and cloud services. It does not make a controller real-time on its own. Determinism still comes from allocation-free steady-state loops, correct scheduling and memory-locking configuration, bounded work, lock-free handoff across the real-time boundary, and an independent safety layer. The effective approach is to use the type system to encode units, frames, and states, confine `unsafe` to small audited modules, keep panics out of the control path, interoperate with C++ through narrow C-ABI boundaries, and verify with Clippy, Miri, `loom`, fuzzing, and latency measurement on the target hardware.

**Related Topics**

- Real-time Linux (PREEMPT_RT), `SCHED_FIFO`, memory locking, page faults, and cache effects
- The C++ and Rust memory models, atomics, and lock-free algorithm design
- Embedded Rust: PACs, HALs, RTIC, Embassy, and bare-metal startup
- `no_std` library design and host-side testing of firmware logic
- ROS 2 integration: `rclrs`, `r2r`, Zenoh, and `ros2_control` interoperability
- FFI design with `cbindgen`, `bindgen`, `cxx`, and PyO3
- Functional safety, qualified toolchains, and coding guidelines for safety-critical Rust
- Formal verification and model checking tools (Kani, Miri, `loom`, Verus)
- Fieldbus and protocol implementations in Rust (EtherCAT, CAN, OPC UA)
- Zero-copy IPC and shared-memory messaging (`iceoryx2`)
- Linear algebra, kinematics, and physics libraries in Rust (`nalgebra`, `faer`, `rapier`)
- Supply-chain security for Rust dependencies (`cargo vet`, `cargo deny`, SBOMs)