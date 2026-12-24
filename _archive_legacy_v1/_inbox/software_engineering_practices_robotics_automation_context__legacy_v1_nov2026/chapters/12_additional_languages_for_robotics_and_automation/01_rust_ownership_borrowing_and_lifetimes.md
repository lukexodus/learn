## Rust Ownership, Borrowing, and Lifetimes


### Overview

Rust manages memory without a garbage collector and without requiring the programmer to call `free` manually. Instead, the compiler enforces a set of static rules, **ownership**, **borrowing**, and **lifetimes**, that determine when every value is created, accessed, and destroyed. These rules are checked at compile time (by the "borrow checker"), so violations are compile errors rather than runtime crashes.

For robotics and automation, this matters for concrete reasons:

- **Deterministic resource release.** Motor handles, serial ports, camera buffers, and GPIO pins are released exactly when their owner goes out of scope (RAII), with no GC pauses in a control loop.
- **No use-after-free or dangling references.** A reference to a sensor buffer cannot outlive the buffer.
- **No data races in safe code.** Shared mutable access across threads (sensor thread, control thread, telemetry thread) must be made explicit through types such as `Arc<Mutex<T>>` or channels.
- **No null pointers.** Absence is expressed with `Option<T>`, so a missing sensor reading must be handled.

**Key Points**

- Every value has exactly one owner at a time; when the owner goes out of scope, the value is dropped.
- Assigning or passing a non-`Copy` value **moves** ownership; the old binding becomes unusable.
- References (`&T`, `&mut T`) **borrow** a value without taking ownership.
- At any moment you may have either any number of shared references (`&T`) **or** exactly one mutable reference (`&mut T`), never both.
- Lifetimes are compiler-checked annotations describing how long references remain valid; they never change how long a value lives, only prove that references do not outlive it.
- Details such as diagnostics wording and some inference behavior vary between compiler editions and versions; verify against the documentation for your installed toolchain.

### Memory Model Background: Stack and Heap

```plaintext
Stack (fixed-size, automatic)          Heap (dynamic size, explicit allocation)
+---------------------------+          +---------------------------+
| i32, f64, bool, [f64; 3]  |          | String contents           |
| pointers/lengths/capacity |  ------> | Vec<T> elements           |
| of String, Vec, Box       |          | Box<T> contents           |
+---------------------------+          +---------------------------+
```

- Fixed-size values (`i32`, `f64`, `bool`, `char`, tuples and arrays of these) live on the stack and are cheap to copy.
- Growable values (`String`, `Vec<T>`, `Box<T>`) store a small handle on the stack (pointer, length, capacity) and their data on the heap. Copying the handle byte-for-byte would create two owners of the same heap data, so Rust **moves** instead.

### Ownership

#### The Three Rules

1. Each value in Rust has an **owner** (a variable binding).
2. There can be only **one owner** at a time.
3. When the owner goes out of scope, the value is **dropped** (its destructor runs and its memory is freed).

```rust
fn main() {
    {
        let reading = String::from("lidar:ok"); // reading owns the heap string
        println!("{reading}");
    } // reading goes out of scope here; drop is called automatically
}
```

#### Move Semantics

```rust
fn main() {
    let a = String::from("gripper");
    let b = a;              // ownership moves from a to b
    // println!("{a}");     // compile error: borrow of moved value: `a`
    println!("{b}");
}
```

Passing a value to a function also moves it:

```rust
fn consume(name: String) {
    println!("consumed {name}");
} // name dropped here

fn main() {
    let joint = String::from("shoulder");
    consume(joint);
    // println!("{joint}"); // compile error: value moved into `consume`
}
```

A function can hand ownership back through its return value:

```rust
fn tag(mut name: String) -> String {
    name.push_str("_v2");
    name
}

fn main() {
    let n = tag(String::from("wrist"));
    println!("{n}");
}
```

Returning ownership repeatedly is clumsy, which is exactly the motivation for borrowing.

#### `Copy` versus `Clone`

Types that implement the `Copy` trait are duplicated bitwise on assignment; the original stays valid. Primitive numeric types, `bool`, `char`, and tuples/arrays composed only of `Copy` types are `Copy`.

```rust
let x = 5;
let y = x;                  // copy
println!("{x} {y}");        // both valid
```

Types that own resources (`String`, `Vec<T>`, `Box<T>`, file handles) are not `Copy`. Use `.clone()` to make an explicit deep copy:

```rust
let a = String::from("config");
let b = a.clone();          // heap data duplicated
println!("{a} {b}");
```

Custom types can derive `Copy` only if all their fields are `Copy`:

```rust
#[derive(Debug, Clone, Copy, PartialEq)]
struct Vec3 {
    x: f64,
    y: f64,
    z: f64,
}

let p = Vec3 { x: 1.0, y: 2.0, z: 3.0 };
let q = p;                  // copy; p is still usable
```

Whether to make a type `Copy` is a design choice: a small math type such as `Vec3` benefits from it, while a `MotorController` that owns a hardware handle must not be `Copy`.

#### Drop and RAII

The `Drop` trait runs code when an owner goes out of scope. It is the basis for safe hardware handling.

```rust
struct MotorDriver {
    channel: u8,
}

impl MotorDriver {
    fn new(channel: u8) -> Self {
        println!("enable motor {channel}");
        MotorDriver { channel }
    }
    fn set_speed(&mut self, duty: f32) {
        println!("motor {} duty {:.2}", self.channel, duty);
    }
}

impl Drop for MotorDriver {
    fn drop(&mut self) {
        println!("disable motor {}", self.channel); // safe state on exit
    }
}

fn main() {
    let mut m = MotorDriver::new(1);
    m.set_speed(0.4);
    // m dropped at end of main -> motor disabled, even if we return early or unwind
}
```

**Output**

```plaintext
enable motor 1
motor 1 duty 0.40
disable motor 1
```

Drop order: local variables drop in reverse order of declaration; struct fields drop in declaration order. `Drop` also runs during panic unwinding (unless the panic strategy is `abort`, or the process is killed), so it should not be treated as the only safety mechanism for actuators; a hardware watchdog remains the appropriate backstop for safety-critical stops. Calling `std::mem::drop(x)` releases a value early, and `std::mem::forget(x)` skips the destructor (leaking the resource), which is legal but rarely desirable.

#### Partial Moves

Moving a field out of a struct moves only that field:

```rust
struct Pose {
    frame: String,
    x: f64,
}

let p = Pose { frame: String::from("odom"), x: 1.0 };
let frame = p.frame;        // partial move
println!("{}", p.x);        // OK: x is Copy and was not moved
// println!("{}", p.frame); // error: field moved
```

A type that implements `Drop` cannot be partially moved out of.

### Borrowing

A **reference** lets code use a value without owning it. Creating a reference is called *borrowing*.

#### Shared References (`&T`)

```rust
fn length(s: &String) -> usize {
    s.len()
}

fn main() {
    let topic = String::from("/scan");
    let n = length(&topic);     // borrow, not move
    println!("{topic} has {n} chars"); // topic still valid
}
```

Any number of shared references may exist simultaneously; through them the value is read-only (barring interior mutability).

#### Mutable References (`&mut T`)

```rust
fn add_waypoint(path: &mut Vec<(f64, f64)>, wp: (f64, f64)) {
    path.push(wp);
}

fn main() {
    let mut path = Vec::new();
    add_waypoint(&mut path, (0.0, 0.0));
    add_waypoint(&mut path, (1.0, 0.5));
    println!("{path:?}");
}
```

The binding must be declared `mut`, and only **one** mutable reference may exist at a time.

#### The Aliasing XOR Mutability Rule

```rust
let mut v = vec![1, 2, 3];

let r1 = &v;
let r2 = &v;                // OK: multiple shared borrows
println!("{r1:?} {r2:?}");

let m = &mut v;             // OK: shared borrows are no longer used
m.push(4);
```

Violating the rule is a compile error:

```rust
let mut v = vec![1, 2, 3];
let first = &v[0];          // shared borrow
v.push(4);                  // error: cannot borrow `v` as mutable because it is also borrowed as immutable
println!("{first}");
```

This example is instructive: `push` may reallocate the vector, which would leave `first` pointing at freed memory. In C++ this is a silent iterator/reference invalidation bug; Rust rejects it at compile time.

#### Non-Lexical Lifetimes (NLL)

A borrow lasts until its **last use**, not until the end of the enclosing block. This is why the earlier `m = &mut v` compiled: `r1` and `r2` were not used after that point.

```rust
let mut readings = vec![0.1, 0.2];
let last = readings.last().copied(); // borrow ends here (copied value)
readings.push(0.3);                  // OK
println!("{last:?}");
```

#### Borrow Rules in a Diagram

```mermaid
flowchart TD
    A[Value with owner] --> B{Borrow requested}
    B -->|&T| C[Shared borrow: read only]
    B -->|&mut T| D[Exclusive borrow: read and write]
    C --> E{Other borrows active?}
    D --> F{Other borrows active?}
    E -->|only shared| G[Allowed]
    E -->|a &mut exists| H[Compile error]
    F -->|none| I[Allowed]
    F -->|any shared or mutable| J[Compile error]
```

#### Reborrowing and Auto-Dereferencing

Passing a `&mut T` to a function that takes `&mut T` performs an implicit *reborrow*, so the original reference remains usable afterwards:

```rust
fn bump(x: &mut i32) { *x += 1; }

fn main() {
    let mut n = 0;
    let r = &mut n;
    bump(r);        // implicit reborrow
    bump(r);        // r still usable
    println!("{n}");
}
```

The `.` operator automatically dereferences, so `r.len()` works on `&Vec<T>` without writing `(*r).len()`.

#### Slices: Borrowed Views

Slices borrow a contiguous part of a collection without copying:

```rust
fn max_range(scan: &[f32]) -> Option<f32> {
    scan.iter().copied().reduce(f32::max)
}

fn main() {
    let scan = vec![0.5, 2.1, 1.7, 3.3];
    println!("{:?}", max_range(&scan));          // whole Vec as slice
    println!("{:?}", max_range(&scan[1..3]));    // sub-range
}
```

Prefer `&[T]` over `&Vec<T>` and `&str` over `&String` in function parameters; they accept more argument types.

#### Borrowing and Splitting Mutable Data

You cannot mutably borrow the same collection twice, but the standard library provides safe splitting:

```rust
let mut joints = [0.0_f64; 6];
let (left, right) = joints.split_at_mut(3);
left[0] = 1.0;
right[0] = 2.0;             // two disjoint &mut slices
```

Distinct fields of a struct can also be borrowed mutably at the same time when accessed directly (not through methods that take `&mut self`).

### Lifetimes

A **lifetime** is the region of code during which a reference is valid. Most lifetimes are inferred; annotations are needed when the compiler cannot determine how the lifetimes of inputs and outputs relate.

#### The Dangling Reference Problem

```rust
fn dangling() -> &String {              // error: missing lifetime specifier
    let s = String::from("temp");
    &s                                  // would point to freed memory
}
```

Fixes: return the owned value (`String`) instead of a reference.

```rust
fn not_dangling() -> String {
    String::from("temp")
}
```

#### Lifetime Annotations

Annotations use an apostrophe and a name (conventionally `'a`, `'b`) and describe relationships between references; they do not extend any lifetime.

```rust
fn longer<'a>(a: &'a str, b: &'a str) -> &'a str {
    if a.len() >= b.len() { a } else { b }
}
```

Read this as: "the returned reference is valid for no longer than the shorter of the lifetimes of `a` and `b`."

```rust
fn main() {
    let s1 = String::from("long_frame_name");
    let result;
    {
        let s2 = String::from("map");
        result = longer(&s1, &s2);
        println!("{result}");   // OK: s2 is still alive here
    }
    // println!("{result}");    // error: `s2` does not live long enough
}
```

#### Lifetime Elision Rules

To reduce annotation noise, the compiler applies three elision rules for function signatures:

1. Each elided input lifetime becomes a distinct lifetime parameter.
2. If there is exactly one input lifetime (elided or explicit), it is assigned to all elided output lifetimes.
3. If there are multiple input lifetimes but one of them is `&self` or `&mut self`, the lifetime of `self` is assigned to all elided output lifetimes.

```rust
fn first_word(s: &str) -> &str { /* ... */ s }
// is equivalent to
fn first_word_explicit<'a>(s: &'a str) -> &'a str { s }
```

If the rules do not yield a unique answer (for example two reference parameters and no `self`), you must annotate.

#### Lifetimes in Structs

A struct holding a reference must declare the lifetime, guaranteeing the struct cannot outlive the data it borrows.

```rust
struct ScanView<'a> {
    ranges: &'a [f32],
    frame: &'a str,
}

impl<'a> ScanView<'a> {
    fn nearest(&self) -> Option<f32> {
        self.ranges.iter().copied().reduce(f32::min)
    }
    fn frame(&self) -> &str {          // elided: tied to &self
        self.frame
    }
}

fn main() {
    let buffer = vec![2.0_f32, 0.8, 1.4];
    let frame = String::from("laser");
    let view = ScanView { ranges: &buffer, frame: &frame };
    println!("{:?} in {}", view.nearest(), view.frame());
}
```

This is a **zero-copy** pattern: a parser or filter can view a received sensor buffer in place. The compiler guarantees `buffer` outlives `view`.

#### Multiple Lifetimes and Bounds

Different references can have independent lifetimes when the output depends on only one of them:

```rust
fn pick_first<'a, 'b>(a: &'a str, _b: &'b str) -> &'a str {
    a
}
```

Lifetime bounds express outlives relationships:

```rust
struct Holder<'a, 'b: 'a> {       // 'b outlives 'a
    short: &'a str,
    long: &'b str,
}
```

`T: 'a` means "every reference inside `T` lives at least as long as `'a`".

#### The `'static` Lifetime

`'static` means "valid for the entire program duration". String literals have type `&'static str` because they are stored in the binary.

```rust
const DEFAULT_FRAME: &str = "base_link";     // &'static str
```

`T: 'static` as a trait bound means the type contains no non-static borrowed references; it may still be an owned, dynamically allocated value. Errors suggesting `'static` are often a signal to restructure ownership (for example, move data into a thread) rather than to leak memory to satisfy the compiler.

#### Anonymous Lifetime `'_`

The placeholder `'_` asks the compiler to infer a lifetime where writing a named one would be noise:

```rust
impl ScanView<'_> {
    fn count(&self) -> usize { self.ranges.len() }
}
```

#### Lifetimes with Iterators and Closures

Functions returning iterators over borrowed data need the lifetime tied to the input:

```rust
fn valid_ranges<'a>(scan: &'a [f32], max: f32) -> impl Iterator<Item = f32> + 'a {
    scan.iter().copied().filter(move |r| r.is_finite() && *r < max)
}
```

Closures capture variables by reference, by mutable reference, or by move depending on use. The `move` keyword forces capture by value, which is required when sending closures to another thread.

### Interior Mutability and Smart Pointers

Sometimes shared ownership or mutation-through-shared-reference is genuinely needed; Rust provides library types that move the borrow rules to runtime or use atomics.

| Type | Ownership model | Thread-safe | Borrow checking |
| --- | --- | --- | --- |
| `Box<T>` | Single owner, heap allocation | If `T` is | Compile time |
| `Rc<T>` | Shared ownership (reference counted) | No | Compile time (immutable) |
| `Arc<T>` | Shared ownership (atomic counting) | Yes | Compile time (immutable) |
| `Cell<T>` | Interior mutability for `Copy` values | No | None needed (get/set copies) |
| `RefCell<T>` | Interior mutability | No | **Runtime** (panics on violation) |
| `Mutex<T>` | Interior mutability with locking | Yes | Runtime (blocks) |
| `RwLock<T>` | Many readers or one writer | Yes | Runtime (blocks) |

```rust
use std::rc::Rc;
use std::cell::RefCell;

let shared = Rc::new(RefCell::new(vec![1, 2, 3]));
let a = Rc::clone(&shared);
a.borrow_mut().push(4);
println!("{:?} strong={}", shared.borrow(), Rc::strong_count(&shared));
```

`RefCell` defers the check to runtime: calling `borrow_mut()` while another borrow is active panics. Use it sparingly; prefer restructuring ownership first. Reference-counted cycles (`Rc` pointing to `Rc`) leak memory; break cycles with `Weak<T>`.

### Ownership Across Threads

Threads require that data either moves into the thread or is shared through thread-safe wrappers. The compiler enforces this through the `Send` and `Sync` marker traits.

```rust
use std::sync::{Arc, Mutex, mpsc};
use std::thread;
use std::time::Duration;

fn main() {
    // Shared latest reading protected by a mutex
    let latest = Arc::new(Mutex::new(0.0_f64));

    // Sensor thread: owns a clone of the Arc
    let writer = Arc::clone(&latest);
    let sensor = thread::spawn(move || {
        for i in 0..5 {
            *writer.lock().unwrap() = i as f64 * 0.1;
            thread::sleep(Duration::from_millis(10));
        }
    });

    // Channel: ownership of each message moves to the receiver
    let (tx, rx) = mpsc::channel::<String>();
    let logger = thread::spawn(move || {
        for msg in rx {
            println!("log: {msg}");
        }
    });
    tx.send("started".to_string()).unwrap();
    drop(tx);                          // close the channel so the logger loop ends

    sensor.join().unwrap();
    logger.join().unwrap();
    println!("final reading: {:.1}", *latest.lock().unwrap());
}
```

Key rules that follow from ownership:

- `thread::spawn` requires a `'static` closure, so borrowed locals cannot be captured; use `move` and give the thread owned data (or use `std::thread::scope`, below).
- `Rc<T>` is not `Send`; use `Arc<T>` across threads.
- `MutexGuard` is released when it goes out of scope, so unlocks cannot be forgotten. Avoid holding a lock across slow operations in a control loop, and be aware that lock poisoning occurs if a thread panics while holding a lock.

#### Scoped Threads

`std::thread::scope` lets threads borrow local data because the scope guarantees they finish before the borrow ends:

```rust
let mut samples = vec![1.0, 2.0, 3.0, 4.0];
let (a, b) = samples.split_at_mut(2);

std::thread::scope(|s| {
    s.spawn(|| a.iter_mut().for_each(|x| *x *= 2.0));
    s.spawn(|| b.iter_mut().for_each(|x| *x *= 3.0));
});
println!("{samples:?}");
```

### Worked Example: Safe Sensor Pipeline

The example combines ownership transfer, borrowing, and lifetimes in a small zero-copy pipeline for range data.

```rust
use std::fmt;

/// Owns raw sensor data.
struct RawFrame {
    id: u32,
    ranges: Vec<f32>,
}

/// Borrows from a RawFrame; cannot outlive it.
struct FilteredView<'a> {
    id: u32,
    valid: Vec<&'a f32>, // references into the frame's buffer
}

#[derive(Debug)]
enum SafetyState {
    Clear,
    Blocked { distance: f32 },
    NoData,
}

impl fmt::Display for SafetyState {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            SafetyState::Clear => write!(f, "clear"),
            SafetyState::Blocked { distance } => write!(f, "blocked at {distance:.2} m"),
            SafetyState::NoData => write!(f, "no data"),
        }
    }
}

impl RawFrame {
    fn filter(&self, min: f32, max: f32) -> FilteredView<'_> {
        FilteredView {
            id: self.id,
            valid: self.ranges.iter().filter(|r| r.is_finite() && **r > min && **r < max).collect(),
        }
    }
}

impl<'a> FilteredView<'a> {
    fn assess(&self, stop_distance: f32) -> SafetyState {
        match self.valid.iter().copied().copied().reduce(f32::min) {
            None => SafetyState::NoData,
            Some(d) if d < stop_distance => SafetyState::Blocked { distance: d },
            Some(_) => SafetyState::Clear,
        }
    }
}

fn main() {
    let frame = RawFrame { id: 7, ranges: vec![f32::INFINITY, 2.4, 0.45, 3.0] };

    let view = frame.filter(0.05, 10.0);      // borrows frame immutably
    let state = view.assess(0.5);
    println!("frame {} -> {}", view.id, state);

    // frame.ranges.push(1.0);                // error while `view` is still used below
    println!("{} valid samples", view.valid.len());

    drop(view);                                // last use of the borrow ended
    let mut frame = frame;                     // rebinding as mutable to modify
    frame.ranges.push(1.0);                    // OK: no active borrows
    println!("frame now has {} samples", frame.ranges.len());
}
```

**Output**

```plaintext
frame 7 -> blocked at 0.45 m
3 valid samples
frame now has 5 samples
```

The commented-out line shows the borrow checker preventing a mutation that could invalidate `view.valid` (which holds references into `frame.ranges`).

### Common Compiler Errors and Remedies

| Error (typical wording) | Cause | Remedy |
| --- | --- | --- |
| `borrow of moved value` (E0382) | Used a value after moving it | Borrow (`&x`) instead of moving, `.clone()`, or restructure to return ownership |
| `cannot borrow as mutable because it is also borrowed as immutable` (E0502) | Overlapping `&` and `&mut` | Shorten the shared borrow, copy out needed data, or reorder statements |
| `cannot borrow as mutable more than once` (E0499) | Two live `&mut` to the same value | Use `split_at_mut`, separate structs/fields, or restructure |
| `missing lifetime specifier` (E0106) | Elision cannot determine output lifetime | Add explicit lifetime annotations, or return an owned type |
| `borrowed value does not live long enough` (E0597) | Reference outlives its referent | Extend the owner's scope, or return owned data |
| `cannot move out of borrowed content` / `cannot move out of index` (E0507, E0508) | Trying to take ownership through a reference | `.clone()`, `.to_owned()`, `std::mem::take`, `Option::take`, or pattern with `ref` |
| `closure may outlive the current function` (E0373) | Closure borrows a local but is sent elsewhere | Use `move` or scoped threads |
| `cannot be sent between threads safely` (E0277) | Non-`Send` type (for example `Rc`) crossing threads | Use `Arc`/`Mutex` or channels |

Errors are the intended feedback mechanism; the message output of `rustc` and `cargo check` usually points to the exact borrow and offers suggestions.

### Idioms for Working With the Borrow Checker

**Key Points**

- **Prefer borrowing in function parameters** (`&T`, `&mut T`, `&[T]`, `&str`) unless the function must consume or store the value.
- **Return owned values** when the result must outlive the inputs; return references only when tied to an input.
- **Use `Option::take` and `std::mem::replace`/`take`** to move a value out of a `&mut` location while leaving a valid placeholder.
- **Separate data from behavior** so distinct fields can be borrowed independently; avoid one giant `&mut self` God-object that blocks concurrent field access.
- **Use indices or IDs instead of stored references** for graph-like structures (kinematic trees, scene graphs); store `Vec<Node>` and refer to nodes by index to avoid self-referential lifetimes.
- **Clone deliberately.** A `.clone()` that removes complexity outside a hot path is a reasonable trade-off; measure before optimizing.
- **Use channels to transfer ownership** between producer and consumer tasks instead of sharing state.
- **Keep lock scopes small** and avoid nested locks to reduce the risk of deadlock.

```rust
use std::mem;

struct Planner {
    pending: Option<Vec<(f64, f64)>>,
}

impl Planner {
    fn take_plan(&mut self) -> Option<Vec<(f64, f64)>> {
        self.pending.take()                   // moves the value out, leaves None
    }
    fn swap_buffer(&mut self, new: Vec<(f64, f64)>) -> Vec<(f64, f64)> {
        mem::replace(self.pending.get_or_insert_with(Vec::new), new)
    }
}
```

Index-based structure example:

```rust
struct Link {
    name: String,
    parent: Option<usize>,   // index into the arena rather than a reference
    length: f64,
}

struct Chain {
    links: Vec<Link>,
}

impl Chain {
    fn total_length_to_root(&self, mut idx: usize) -> f64 {
        let mut total = 0.0;
        loop {
            total += self.links[idx].length;
            match self.links[idx].parent {
                Some(p) => idx = p,
                None => return total,
            }
        }
    }
}
```

### Interoperability and `unsafe`

Some robotics code must cross the safe boundary: talking to C drivers (FFI), memory-mapped registers, or DMA buffers. The `unsafe` keyword unlocks a small set of extra operations (dereferencing raw pointers, calling `unsafe` functions, accessing mutable statics, implementing `unsafe` traits) but does **not** turn off the borrow checker for ordinary references.

- The usual pattern is to confine `unsafe` to a small module and expose a **safe wrapper** whose API makes misuse impossible through ownership and lifetimes.
- Example: a wrapper owning a raw driver handle implements `Drop` to call the C `close` function, is neither `Copy` nor `Clone`, and lends out buffers with lifetimes bound to `&self` or `&mut self`.
- Correctness of `unsafe` blocks is the programmer's responsibility; document the invariants they rely on (`// SAFETY:` comments) and test them (tools such as Miri can detect certain undefined behavior in tests).

### Embedded and Real-Time Considerations

- In `no_std` environments there is no default heap; ownership and lifetimes work the same, but you often use statically allocated buffers and fixed-capacity collections (crates such as `heapless`).
- Passing `&'static mut` references to interrupt handlers or tasks is a common embedded pattern, typically mediated by frameworks (RTIC, Embassy) that encode ownership rules for shared peripherals.
- Type-state patterns use ownership to make invalid hardware states unrepresentable: methods consume `self` and return a value of a different type, so a peripheral cannot be used before configuration.

```rust
struct Uart<State> { _state: std::marker::PhantomData<State> }
struct Disabled;
struct Enabled;

impl Uart<Disabled> {
    fn new() -> Self { Uart { _state: std::marker::PhantomData } }
    fn enable(self, baud: u32) -> Uart<Enabled> {    // consumes the Disabled UART
        println!("enable @ {baud}");
        Uart { _state: std::marker::PhantomData }
    }
}

impl Uart<Enabled> {
    fn write(&mut self, byte: u8) { println!("tx {byte:#04x}"); }
    fn disable(self) -> Uart<Disabled> { Uart { _state: std::marker::PhantomData } }
}

fn main() {
    let uart = Uart::new();
    // uart.write(1);                // compile error: no `write` on Uart<Disabled>
    let mut uart = uart.enable(115_200);
    uart.write(0x41);
}
```

Memory safety in Rust does not by itself provide real-time guarantees: heap allocation, lock contention, and unbounded loops can still violate timing requirements, so real-time paths need their own design and measurement.

### Comparison With Other Languages

| Aspect | Rust | C/C++ | Python | Java/Go |
| --- | --- | --- | --- | --- |
| Memory reclamation | Ownership + `Drop` (deterministic) | Manual / RAII (C++) | Reference counting + GC | Tracing GC |
| Dangling reference | Compile error | Undefined behavior | Not possible in normal code | Not possible |
| Data races (safe code) | Prevented at compile time | Possible | Limited by GIL for bytecode; races on logic still possible | Possible |
| Null | `Option<T>` | Null pointers | `None` at runtime | Null / nil |
| Runtime overhead of memory safety | Minimal (checks at compile time) | None | Interpreter + GC | GC pauses |

### Learning Path Exercises

1. Write a function `mean(samples: &[f64]) -> Option<f64>` and call it with a `Vec`, an array, and a sub-slice.
2. Trigger and then fix each of E0382, E0499, E0502, and E0597 to learn to read the compiler's suggestions.
3. Implement a `Drop` for a simulated actuator that logs "safe state" and verify it runs on early return and on panic (with `catch_unwind` in a test).
4. Build a `struct Parser<'a>` that borrows a `&'a str` command line and returns token slices without allocation.
5. Share a counter between two threads first with `Arc<Mutex<_>>`, then redesign with channels.
6. Model a robot arm's kinematic chain with indices instead of references.

### Conclusion

Ownership, borrowing, and lifetimes form a single system: ownership determines who is responsible for a value's cleanup; borrowing lets other code access it temporarily under strict aliasing rules; and lifetimes are the compiler's proof that no borrow outlives what it points to. Together they eliminate whole classes of bugs (use-after-free, double free, iterator invalidation, data races in safe code) that are particularly costly in robots and automation systems, where memory corruption can translate into unsafe physical behavior. The learning cost is front-loaded into compiler errors; the payoff is code whose resource handling and concurrency structure are checked before it ever runs on hardware. Compiler diagnostics and a few inference details evolve across Rust editions and releases, so consult the documentation for your installed toolchain.

**Related Topics**

- Traits, generics, and trait objects (`dyn Trait`) for hardware abstraction layers
- Error handling with `Result`, `?`, and crates such as `thiserror` and `anyhow`
- Concurrency with `async`/`await` (Tokio, Embassy) and pinning (`Pin`)
- Embedded Rust: `embedded-hal`, RTIC, and `no_std` development
- `unsafe` Rust, FFI (`bindgen`, `cbindgen`), and Miri
- ROS 2 with Rust (`rclrs`, `r2r`) and Python bindings via PyO3
- Smart pointers and interior mutability patterns in depth
- Zero-copy parsing and serialization (`serde`, `zerocopy`, `bytemuck`)
- Type-state and builder patterns for safe device configuration
- Testing and verification in Rust (`cargo test`, property testing, Kani, Miri)