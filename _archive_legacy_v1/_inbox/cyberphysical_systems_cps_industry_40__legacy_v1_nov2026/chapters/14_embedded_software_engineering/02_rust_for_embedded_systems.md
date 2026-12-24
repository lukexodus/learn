## Rust for Embedded Systems


### Overview

Rust is a systems programming language that compiles to native machine code without a garbage collector or mandatory runtime. It enforces **memory safety** and **data-race freedom** for safe code at compile time, using ownership, borrowing, and lifetimes, while retaining low-level control (direct register access, inline assembly, precise data layout, and no hidden allocation). These properties make it attractive for firmware on microcontrollers (MCUs) and small processors in Cyber-Physical Systems (CPS) and Industry 4.0 devices, where memory corruption, race conditions, and undefined behavior can cause safety incidents or security vulnerabilities.

Embedded Rust typically uses `#![no_std]`, which drops the operating-system-dependent standard library and relies on `core` (always available) and optionally `alloc` (when a heap allocator is provided). The ecosystem is layered: generated register-access crates, hardware abstraction layers, portable driver crates built on the `embedded-hal` traits, and scheduling frameworks such as RTIC and Embassy.

**Key Points**

- Safe Rust eliminates whole classes of defects at compile time (use-after-free, double free, buffer overruns via bounds checking, data races, null dereferences). `unsafe` code is still required at the hardware boundary, and it must be small, documented, and wrapped in safe abstractions.
- Ownership of peripherals and the **type-state pattern** turn hardware misuse (such as reading from a pin configured as output) into compile errors.
- Rust has no inherent runtime cost for most abstractions (generics, iterators, traits resolved statically), but binary size and timing still need measurement.
- The embedded ecosystem (HAL crates, async executors, tooling) evolves quickly. Crate names, version numbers, and APIs below are illustrative and version-dependent. Confirm against current documentation and each crate's changelog.
- Rust does not remove logic errors, timing problems, hardware faults, or the need for testing and safety analysis. Functional safety certification requires qualified toolchains and processes.

---

### Part 1: Why and When to Use Rust in Embedded Systems

#### 1.1 Safety Guarantees

| Hazard in C/C++ | Rust Mechanism | Notes |
| --- | --- | --- |
| Use-after-free, dangling pointers | Ownership and lifetimes | Enforced at compile time in safe code |
| Buffer overflow, out-of-bounds read/write | Slice and array bounds checks | Runtime check that panics on failure, often optimized away when provably safe |
| Data races between threads or interrupts | `Send`/`Sync` traits, borrow rules, `Mutex`-style wrappers | Safe code cannot share mutable state without synchronization |
| Null pointer dereference | No null references, `Option<T>` | Absence is explicit |
| Uninitialized variables | Definite initialization checking | Reading before assignment does not compile |
| Ignored errors | `Result<T, E>` with `#[must_use]` | The compiler warns on ignored results |
| Integer overflow surprises | Debug builds panic on overflow. Release builds wrap by default unless overflow checks are enabled | Explicit `checked_`, `wrapping_`, `saturating_`, and `overflowing_` methods |
| Invalid enum or state handling | Exhaustive `match` | Missing cases are compile errors |
| Hardware misuse (wrong pin mode) | Type-state APIs | Mode is part of the type |

What Rust does **not** prevent: logic bugs, deadlocks, priority inversion, resource exhaustion, incorrect `unsafe` code, hardware errata, timing violations, or panics caused by unhandled conditions (which in firmware must be handled by a deliberate panic policy).

#### 1.2 Comparison with C and C++

| Aspect | C | C++ | Rust |
| --- | --- | --- | --- |
| Memory safety (safe subset) | Manual | Partial (RAII, smart pointers) | Compiler-enforced |
| Runtime and footprint | Minimal | Minimal if restricted | Minimal with `no_std` |
| Abstractions | Structs, macros | Classes, templates, `constexpr` | Traits, generics, enums with data, macros |
| Toolchain and dependency management | Varied (Make, CMake, vendor IDEs) | Varied | Integrated (`cargo`, `rustup`) |
| Vendor support | Universal | Broad | Growing, not universal |
| Safety-certified toolchains | Widely available | Available | Available from specific vendors, fewer options |
| Existing code base and libraries | Enormous | Enormous | Smaller, growing, and can call C through FFI |
| Compile times | Fast | Moderate | Longer, especially for full builds |
| Learning curve | Moderate | High | High at first (ownership and lifetimes) |

**Good fit:** new firmware with security exposure (connected devices), protocol parsers, components where concurrency bugs are costly, teams that value strong tooling, and long-lived codebases where refactoring safety matters.

**Consider carefully:** parts without a mature Rust support package, projects locked to a vendor RTOS or proprietary toolchain, regulated products where no qualified Rust toolchain is accepted by the certifying body, and teams with a large existing C codebase (an incremental approach is usually better than a rewrite).

---

### Part 2: Language Features Essential to Embedded Rust

#### 2.1 `no_std`, `core`, and `alloc`

| Layer | Available | Requires |
| --- | --- | --- |
| `core` | Primitive types, `Option`, `Result`, iterators, `fmt`, atomics, slices, `ptr`, `mem` | Nothing (always available) |
| `alloc` | `Box`, `Vec`, `String`, `Rc`, `Arc`, `BTreeMap` | A `#[global_allocator]` and explicit opt-in |
| `std` | Threads, files, sockets, `HashMap`, OS services | An operating system (for example, embedded Linux) |

Most MCU firmware uses `core` only, with fixed-capacity collections from crates such as `heapless`. Embedded Linux targets (for example, gateways) use full `std`.

#### 2.2 Ownership and Borrowing in Firmware Terms

- Each value has one owner. When the owner goes out of scope, the value is dropped (destructors run deterministically, like C++ RAII).
- References are either any number of shared (`&T`) or exactly one exclusive (`&mut T`). This rule is what prevents data races at compile time.
- Hardware peripherals are modeled as singletons: a single `Peripherals::take()` call returns each peripheral struct once, and ownership is then moved into the driver that uses it.

#### 2.3 Error Handling and Panics

Rust uses `Result<T, E>` and the `?` operator instead of exceptions. `unwrap()` and `expect()` panic on failure and should be avoided in production paths except where failure is a true invariant violation.

A **panic handler** is mandatory in `no_std` binaries. It defines what the system does when a panic occurs. Options:

| Approach | Behavior | Use |
| --- | --- | --- |
| `panic-halt` | Loops forever | Simple examples |
| `panic-probe` (with `defmt`) | Prints the panic message to the debug probe, then halts | Development |
| `panic-reset` | Resets the MCU | Simple field recovery |
| Custom handler | Drive outputs to a safe state, record a fault, then reset | Production and safety-related firmware |

```rust
use core::panic::PanicInfo;

#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    cortex_m::interrupt::disable();
    // 1. Force actuators/outputs to their safe state (hardware-specific)
    // 2. Store a minimal fault record in retained memory
    cortex_m::peripheral::SCB::sys_reset()
}
```

Set `panic = "abort"` in the build profile, since unwinding is not used in typical firmware.

#### 2.4 Integer Arithmetic Semantics

```rust
let a: u8 = 250;
let b: u8 = 10;

let wrapped   = a.wrapping_add(b);     // 4
let saturated = a.saturating_add(b);   // 255
let checked   = a.checked_add(b);      // None
let (v, overflowed) = a.overflowing_add(b); // (4, true)
```

Choose the operation that matches the intended semantics: saturating for actuator commands and filters, wrapping for free-running timers and sequence counters, checked for protocol lengths and indices.

#### 2.5 Generics, Traits, and Zero-Cost Abstraction

Generic code is monomorphized (specialized per concrete type) at compile time, so a driver written once against the `embedded-hal` traits compiles to direct, inlined calls for each specific chip. Dynamic dispatch (`dyn Trait`) is available but costs an indirect call and is used deliberately.

---

### Part 3: The Embedded Rust Ecosystem

#### 3.1 Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 450" width="640" height="450" role="img" aria-label="Embedded Rust layered crate architecture">
<title>Embedded Rust Layered Architecture (svg_diagram)</title>
<rect x="0" y="0" width="640" height="450" fill="#ffffff" />
<text x="320" y="26" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Embedded Rust Layered Architecture (svg_diagram)</text>
<rect x="120" y="50" width="400" height="44" fill="#e6f4ea" stroke="#1e7a3c" stroke-width="1.5" />
<text x="320" y="77" font-family="sans-serif" font-size="13" text-anchor="middle">Application (logic, tasks, state machines)</text>
<rect x="120" y="104" width="400" height="44" fill="#eef3fb" stroke="#1a4a8a" stroke-width="1.5" />
<text x="320" y="131" font-family="sans-serif" font-size="13" text-anchor="middle">Portable driver crates (sensors, displays, radios)</text>
<rect x="120" y="158" width="400" height="44" fill="#eef3fb" stroke="#1a4a8a" stroke-width="1.5" />
<text x="320" y="185" font-family="sans-serif" font-size="13" text-anchor="middle">embedded-hal / embedded-io traits</text>
<rect x="120" y="212" width="400" height="44" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="320" y="239" font-family="sans-serif" font-size="13" text-anchor="middle">HAL crate (chip family: GPIO, UART, SPI, I2C, timers)</text>
<rect x="120" y="266" width="400" height="44" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="320" y="293" font-family="sans-serif" font-size="13" text-anchor="middle">PAC (svd2rust-generated register access)</text>
<rect x="120" y="320" width="400" height="44" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="320" y="347" font-family="sans-serif" font-size="13" text-anchor="middle">Core support: cortex-m / riscv, runtime (startup, vectors)</text>
<rect x="120" y="374" width="400" height="44" fill="#fde8e8" stroke="#a11d1d" stroke-width="1.5" />
<text x="320" y="401" font-family="sans-serif" font-size="13" text-anchor="middle">Microcontroller hardware</text>
<line x1="530" y1="108" x2="530" y2="198" stroke="#1a4a8a" stroke-width="2" />
<text x="538" y="148" font-family="sans-serif" font-size="11" fill="#1a4a8a">Portable</text>
<text x="538" y="162" font-family="sans-serif" font-size="11" fill="#1a4a8a">across chips</text>
<line x1="530" y1="216" x2="530" y2="364" stroke="#b36b00" stroke-width="2" />
<text x="538" y="284" font-family="sans-serif" font-size="11" fill="#b36b00">Chip or</text>
<text x="538" y="298" font-family="sans-serif" font-size="11" fill="#b36b00">core specific</text>
<text x="320" y="440" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#555">Illustrative. Real projects may skip or merge layers.</text>
</svg>

| Layer | Role | Examples (verify current names and versions) |
| --- | --- | --- |
| **Core/runtime crates** | Startup code, vector table, exception handling, core peripherals | `cortex-m`, `cortex-m-rt`, `riscv`, `riscv-rt` |
| **PAC (Peripheral Access Crate)** | Type-safe register access generated from the vendor's SVD file by `svd2rust` | `stm32f4`, `nrf52840-pac`, `rp2040-pac` |
| **HAL (Hardware Abstraction Layer)** | Safe, higher-level drivers for on-chip peripherals, implementing `embedded-hal` traits | `stm32f4xx-hal`, `nrf-hal`, `rp2040-hal`, `esp-hal` |
| **BSP (Board Support Package)** | Board-specific pin and clock setup | Per-board crates |
| **`embedded-hal` and friends** | Standard traits for digital pins, SPI, I2C, delays, serial I/O, CAN, storage, and async variants | `embedded-hal`, `embedded-hal-async`, `embedded-io`, `embedded-can`, `embedded-storage` |
| **Driver crates** | Platform-agnostic drivers for external chips, generic over traits | Sensor, display, and radio drivers on crates.io |
| **Frameworks** | Scheduling, async runtime, networking, USB, bootloader | RTIC, Embassy (`embassy-executor`, `embassy-time`, `embassy-net`, `embassy-usb`) |
| **Collections and utilities** | Fixed-capacity data structures, allocators, logging | `heapless`, `embedded-alloc`, `defmt` |
| **Tooling** | Flashing, debugging, size analysis | `probe-rs`, `cargo-embed`, `cargo-binutils`, `cargo-bloat`, `flip-link` |

The `embedded-hal` 1.0 traits are the stability point that lets a driver written once work on any chip with a compatible HAL. Earlier 0.2.x versions differ, so check which version each crate targets.

#### 3.2 Supported Targets

| Rust Target Triple | Typical Cores |
| --- | --- |
| `thumbv6m-none-eabi` | Cortex-M0, M0+, M1 |
| `thumbv7m-none-eabi` | Cortex-M3 |
| `thumbv7em-none-eabi` / `thumbv7em-none-eabihf` | Cortex-M4 and M7 (without / with hardware FPU) |
| `thumbv8m.base-none-eabi` | Cortex-M23 |
| `thumbv8m.main-none-eabi` / `thumbv8m.main-none-eabihf` | Cortex-M33, M35P, M55 (without / with FPU) |
| `riscv32imc-unknown-none-elf`, `riscv32imac-unknown-none-elf` | Common 32-bit RISC-V microcontrollers |
| `aarch64-unknown-none` | 64-bit Arm bare metal |
| Xtensa (ESP32 family) | Supported through a separate Espressif toolchain fork or its upstreaming progress [version-dependent] |

Install a target with `rustup target add thumbv7em-none-eabihf`.

---

### Part 4: Project Setup

#### 4.1 Toolchain and Workflow

```mermaid
flowchart LR
    A["Rust source and Cargo.toml"] --> B["cargo build --release --target thumbv7em-none-eabihf"]
    M["memory.x: flash and RAM regions"] --> C["Linker via cortex-m-rt link.x"]
    B --> C
    C --> D["ELF binary with debug symbols"]
    D --> E["cargo size / cargo bloat: footprint analysis"]
    D --> F["probe-rs: flash and run"]
    F --> G["Target MCU over SWD or JTAG"]
    G --> H["RTT and defmt logs to host"]
    F --> I["GDB or IDE debugging"]
    A --> J["Host unit tests: cargo test"]
```

#### 4.2 `Cargo.toml` (illustrative versions)

```toml
[package]
name = "sensor-node"
version = "0.1.0"
edition = "2021"

[dependencies]
cortex-m    = { version = "0.7", features = ["critical-section-single-core"] }
cortex-m-rt = "0.7"
embedded-hal = "1.0"
heapless    = "0.8"
defmt       = "0.3"
defmt-rtt   = "0.4"
panic-probe = { version = "0.3", features = ["print-defmt"] }
# chip-specific PAC or HAL crate goes here

[profile.release]
opt-level     = "s"        # or 3 / "z": measure size and speed
lto           = "fat"
codegen-units = 1
debug         = true       # debug info stays in the ELF, not in flash
panic         = "abort"

[profile.dev]
opt-level = 1              # an unoptimized build is often too large or slow for real hardware
panic     = "abort"
```

#### 4.3 `.cargo/config.toml`

```toml
[build]
target = "thumbv7em-none-eabihf"

[target.thumbv7em-none-eabihf]
runner = "probe-rs run --chip STM32F411RETx"      # chip name is device-specific
rustflags = [
  "-C", "link-arg=-Tlink.x",                      # from cortex-m-rt
  "-C", "link-arg=-Tdefmt.x",                     # from defmt
]

[env]
DEFMT_LOG = "info"
```

#### 4.4 `memory.x`

```text
MEMORY
{
  FLASH : ORIGIN = 0x08000000, LENGTH = 512K
  RAM   : ORIGIN = 0x20000000, LENGTH = 128K
}
```

Addresses and sizes are device-specific. The `cortex-m-rt` crate's linker script uses these regions to place the vector table, code, `.data`, `.bss`, and the stack.

#### 4.5 Useful Commands

```bash
rustup target add thumbv7em-none-eabihf
cargo build --release
cargo size --release -- -A          # section sizes (cargo-binutils)
cargo bloat --release --crates      # which crates consume flash
cargo run --release                 # flash and run through the configured runner
```

---

### Part 5: Code Examples

#### 5.1 Minimal Program Skeleton and a Portable Blink

The blink function is generic over the `embedded-hal` traits, so it works with any chip whose HAL implements them. Board-specific setup (clocks, pin creation, delay source) is the only chip-specific part.

```rust
#![no_std]
#![no_main]

use cortex_m_rt::entry;
use embedded_hal::delay::DelayNs;
use embedded_hal::digital::OutputPin;
use panic_halt as _;

fn blink<P: OutputPin, D: DelayNs>(led: &mut P, delay: &mut D) -> ! {
    loop {
        let _ = led.set_high();
        delay.delay_ms(500);
        let _ = led.set_low();
        delay.delay_ms(500);
    }
}

#[entry]
fn main() -> ! {
    // Board-specific setup, for example with a HAL crate:
    //   take the peripherals once, configure the clock tree,
    //   create an output pin and a delay provider.
    // blink(&mut led, &mut delay)
    loop {}
}
```

`#[entry]` marks the program entry point and requires the function to never return (`-> !`). `panic_halt as _` links a panic handler without using any item from the crate.

#### 5.2 Type-State Pattern: Hardware Misuse Becomes a Compile Error

The pin's mode is encoded in its type. A method that only makes sense for outputs is simply not available on an input pin.

```rust
use core::marker::PhantomData;

pub struct Input;
pub struct Output;

pub struct Pin<MODE> {
    number: u8,
    _mode: PhantomData<MODE>,      // zero-sized: no runtime cost
}

impl Pin<Input> {
    pub fn new(number: u8) -> Self {
        Pin { number, _mode: PhantomData }
    }

    pub fn is_high(&self) -> bool {
        // read the input data register for self.number (hardware-specific)
        false
    }

    pub fn into_output(self) -> Pin<Output> {
        // write the mode register (hardware-specific)
        Pin { number: self.number, _mode: PhantomData }   // consumes the input pin
    }
}

impl Pin<Output> {
    pub fn set_high(&mut self) { /* write set register */ }
    pub fn set_low(&mut self)  { /* write reset register */ }

    pub fn into_input(self) -> Pin<Input> {
        Pin { number: self.number, _mode: PhantomData }
    }
}

fn demo() {
    let input = Pin::<Input>::new(5);
    // input.set_high();                 // compile error: no such method for Pin<Input>
    let mut out = input.into_output();   // `input` is moved and can no longer be used
    out.set_high();
}
```

Because `into_output` takes `self` by value, the old handle cannot be reused, so two parts of the program cannot configure the same pin inconsistently.

#### 5.3 Isolating `unsafe` Register Access

When no PAC is available, raw register access needs `unsafe`. Keep it in a tiny module and expose a safe interface. Use `read_volatile` and `write_volatile` so the compiler does not remove or reorder hardware accesses.

```rust
use core::ptr::{read_volatile, write_volatile};

const GPIOA_ODR:  *mut u32 = 0x4800_0014 as *mut u32;   // example address, device-specific
const GPIOA_BSRR: *mut u32 = 0x4800_0018 as *mut u32;

/// Sets a pin on port A using the atomic set/reset register.
pub fn gpioa_set(pin: u8) {
    assert!(pin < 16);
    // SAFETY: GPIOA_BSRR is a valid, always-mapped, write-only peripheral register
    // on this device, and a single 32-bit write is atomic for other bus masters.
    unsafe { write_volatile(GPIOA_BSRR, 1u32 << pin) }
}

pub fn gpioa_output_state() -> u32 {
    // SAFETY: GPIOA_ODR is a valid, always-mapped, readable peripheral register.
    unsafe { read_volatile(GPIOA_ODR) }
}
```

Every `unsafe` block should carry a `// SAFETY:` comment stating the invariant that makes it sound. PACs generated by `svd2rust` provide the same guarantees in closure-based APIs such as `reg.modify(|r, w| ...)`, which perform a volatile read-modify-write.

#### 5.4 Interrupts and Shared State

Sharing mutable data with an interrupt handler in safe Rust requires synchronization. `cortex_m::interrupt::Mutex` ties access to a **critical section token**, which can only be obtained while interrupts are disabled.

```rust
use core::cell::Cell;
use cortex_m::interrupt::{self, Mutex};
use cortex_m_rt::exception;

static TICKS: Mutex<Cell<u32>> = Mutex::new(Cell::new(0));

#[exception]
fn SysTick() {
    interrupt::free(|cs| {
        let ticks = TICKS.borrow(cs);
        ticks.set(ticks.get().wrapping_add(1));
    });
}

pub fn ticks() -> u32 {
    interrupt::free(|cs| TICKS.borrow(cs).get())
}
```

The compiler will not let you touch `TICKS` without a `CriticalSection` token, so an unprotected access is a compile error. Keep critical sections short, since they add to worst-case interrupt latency.

For simple flags, atomics avoid disabling interrupts:

```rust
use core::sync::atomic::{AtomicBool, Ordering};

static DATA_READY: AtomicBool = AtomicBool::new(false);

// in an interrupt handler:
//     DATA_READY.store(true, Ordering::Release);

// in the main loop:
//     if DATA_READY.load(Ordering::Acquire) {
//         DATA_READY.store(false, Ordering::Relaxed);
//         // process data
//     }
```

Availability of atomic operations depends on the core. For example, Cortex-M0/M0+ and some RISC-V targets lack atomic read-modify-write instructions, so operations like `swap` or `fetch_add` may be unavailable or need a crate such as `portable-atomic` that provides a fallback [verify for your target]. Also avoid `static mut`: newer compilers warn against or deny references to it.

#### 5.5 Fixed-Capacity Collections (`heapless`)

```rust
use core::fmt::Write;
use heapless::{String, Vec};

fn build_message(temp_c: i32) -> String<32> {
    let mut s: String<32> = String::new();
    // write! returns Err if the buffer would overflow; handle it, do not ignore it silently
    let _ = write!(s, "T={} C", temp_c);
    s
}

fn collect_samples() {
    let mut buf: Vec<u16, 16> = Vec::new();        // capacity fixed at compile time, stored inline
    for i in 0..20u16 {
        if buf.push(i).is_err() {
            break;                                 // full: decide explicitly (drop, overwrite, flag)
        }
    }
}
```

`heapless` also offers queues (including single-producer single-consumer queues split into producer and consumer halves for ISR-to-main communication), pools, maps, and sorted structures, all with compile-time capacity and no heap.

#### 5.6 Error Handling with `Result`

```rust
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SensorError {
    Bus,
    Timeout,
    CrcMismatch,
    OutOfRange,
}

fn read_raw() -> Result<u16, SensorError> { /* I2C transaction */ Ok(0) }
fn check_crc(_raw: u16) -> Result<(), SensorError> { Ok(()) }

fn read_temperature_c() -> Result<i16, SensorError> {
    let raw = read_raw()?;                 // `?` propagates the error to the caller
    check_crc(raw)?;
    let t = (raw as i32 * 175 / 65535) - 45;
    if !(-40..=125).contains(&t) {
        return Err(SensorError::OutOfRange);
    }
    Ok(t as i16)
}
```

Callers must handle each variant with `match` (exhaustively) or explicitly propagate, which makes error paths visible in code review.

#### 5.7 Hard Fault Inspection

```rust
use cortex_m_rt::{exception, ExceptionFrame};

#[exception]
unsafe fn HardFault(ef: &ExceptionFrame) -> ! {
    // The stacked frame gives the faulting instruction address and link register:
    //   ef.pc(), ef.lr()
    // Record them to retained memory or log them, then reset or halt.
    loop {}
}
```

The exact handler signature depends on the `cortex-m-rt` version [verify in its documentation].

#### 5.8 Logging with `defmt`

`defmt` ("deferred formatting") sends compact, encoded log messages over a debug channel (commonly RTT) and formats them on the host, which keeps flash usage and runtime cost low.

```rust
use defmt::{error, info, warn};
use {defmt_rtt as _, panic_probe as _};

fn report(temp_c: i16, limit: i16) {
    info!("temperature = {=i16} C", temp_c);
    if temp_c > limit {
        warn!("over temperature: {=i16} > {=i16}", temp_c, limit);
    }
    error!("example error code {=u8}", 3u8);
}
```

Log verbosity is configured at build time with the `DEFMT_LOG` environment variable.

#### 5.9 Async Firmware with Embassy (illustrative)

Embassy provides an async/await executor for MCUs. Async functions compile into state machines with statically sized futures, so no heap is needed, tasks cooperate at `.await` points, and the core sleeps between events.

```rust
#![no_std]
#![no_main]

use embassy_executor::Spawner;
use embassy_stm32::gpio::{Level, Output, Speed};
use embassy_time::{Duration, Timer};
use {defmt_rtt as _, panic_probe as _};

#[embassy_executor::task]
async fn blinker(mut led: Output<'static>) {
    loop {
        led.set_high();
        Timer::after(Duration::from_millis(500)).await;
        led.set_low();
        Timer::after(Duration::from_millis(500)).await;
    }
}

#[embassy_executor::main]
async fn main(spawner: Spawner) {
    let p = embassy_stm32::init(Default::default());
    let led = Output::new(p.PB7, Level::Low, Speed::Low);   // pin name is board-specific
    spawner.spawn(blinker(led)).unwrap();
    // other tasks (sensor sampling, networking) can be spawned here
}
```

Embassy's APIs (for example, the spawn signature and GPIO types) change between releases, so treat this as a structural example and check the current documentation. Embassy also offers channels, signals, mutexes (`embassy-sync`), a network stack (`embassy-net`), USB, and a bootloader.

#### 5.10 RTIC: Hardware-Scheduled Concurrency (sketch)

RTIC (Real-Time Interrupt-driven Concurrency) maps tasks to hardware interrupts and uses the interrupt controller's priorities as the scheduler. Shared resources are declared with priorities, and the framework derives a **Stack Resource Policy (SRP)** ceiling at compile time, which gives deadlock-free resource sharing and bounded blocking.

```rust
#[rtic::app(device = some_chip::pac, dispatchers = [SOME_SPARE_IRQ])]
mod app {
    #[shared]
    struct Shared { counter: u32 }

    #[local]
    struct Local {}

    #[init]
    fn init(_cx: init::Context) -> (Shared, Local) {
        (Shared { counter: 0 }, Local {})
    }

    #[task(binds = EXTI0, shared = [counter], priority = 2)]
    fn on_button(mut cx: on_button::Context) {
        cx.shared.counter.lock(|c| *c = c.wrapping_add(1));
    }
}
```

The macro attributes and context types differ between RTIC major versions [verify against the version you use].

For fixed-priority scheduling analysis (applicable to RTIC or any preemptive fixed-priority system), the worst-case response time of task $i$ is the smallest solution of

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $C_i$ is the worst-case execution time, $B_i$ the blocking time from lower-priority tasks holding shared resources (bounded by the longest relevant critical section under SRP), $T_j$ the period of each higher-priority task $j$, and $hp(i)$ the set of higher-priority tasks. Compare $R_i$ with the task's deadline to check schedulability.

#### 5.11 Host-Testable Logic

Keep hardware-independent logic in a crate or module that compiles on the host, then run ordinary `cargo test`.

```rust
#![cfg_attr(not(test), no_std)]

/// Q15 fixed-point multiply with rounding and saturation.
pub fn q15_mul(a: i16, b: i16) -> i16 {
    let p = (i32::from(a) * i32::from(b) + (1 \<\< 14)) \>\> 15;
    p.clamp(i32::from(i16::MIN), i32::from(i16::MAX)) as i16
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn half_times_half_is_quarter() {
        assert_eq!(q15_mul(16384, 16384), 8192);
    }

    #[test]
    fn minus_one_squared_saturates() {
        assert_eq!(q15_mul(i16::MIN, i16::MIN), i16::MAX);
    }
}
```

Other testing approaches: `embedded-hal-mock` to simulate peripherals on the host, `defmt-test` to run tests on the target through a probe, and hardware-in-the-loop benches for timing-dependent behavior.

#### 5.12 Optional Heap Allocation

If dynamic allocation is unavoidable, add an allocator crate (for example, `embedded-alloc`), declare a `#[global_allocator]`, initialize it with a statically reserved memory region at startup, and use `extern crate alloc;`. Apply the same discipline as in C: allocate during initialization, avoid freeing in steady state, and define what happens on allocation failure. Fallible allocation APIs let you handle failure instead of aborting.

---

### Part 6: Concurrency and Scheduling Models

| Model | Mechanism | Strengths | Considerations |
| --- | --- | --- | --- |
| **Bare-metal main loop + interrupts** | `interrupt::free`, atomics, `Mutex` | Simple, small | Shared state requires discipline, compiler enforces access rules |
| **RTIC** | Interrupt priorities as scheduler, SRP | Compile-time deadlock freedom, low overhead, analyzable with response-time analysis | Static task set, structured around interrupts |
| **Embassy (async/await)** | Cooperative executor, wakers driven by interrupts | Readable sequential code, no heap, low power (sleeps when idle) | Tasks must not block. Long computations need yield points. Multiple executors for priority levels |
| **RTOS bindings or Rust-native kernels** | Wrappers around FreeRTOS or similar, or Rust OS projects (for example, Tock, Hubris) | Familiar preemptive threads, or isolation features | Maturity and certification status vary [verify per project] |
| **Embedded Linux with `std`** | Threads, async runtimes (for example, Tokio) | Full ecosystem, networking, filesystems | Not hard real-time without PREEMPT_RT tuning |

---

### Part 7: Working with `unsafe` and Existing C Code

#### 7.1 Principles for `unsafe`

- `unsafe` does not turn off the borrow checker. It unlocks five operations: dereferencing raw pointers, calling unsafe functions, accessing mutable statics, implementing unsafe traits, and accessing union fields.
- Keep each `unsafe` block minimal and justify it with a `// SAFETY:` comment.
- Wrap unsafe operations in a safe API whose types make invalid use impossible.
- Application crates can declare `#![forbid(unsafe_code)]` so that only reviewed, dedicated crates contain unsafe code.
- Tools: `clippy` lints, Miri (detects undefined behavior in host-runnable code), and dependency audits (`cargo geiger` reports unsafe usage in a dependency tree).

#### 7.2 Calling C from Rust and Rust from C

```rust
// Calling a C function from a vendor library (declared in a C header, linked into the image)
extern "C" {
    fn vendor_dma_start(channel: u8, src: *const u8, dst: *mut u8, len: u32) -> i32;
}

pub fn dma_copy(channel: u8, src: &[u8], dst: &mut [u8]) -> Result<(), i32> {
    if src.len() != dst.len() { return Err(-1); }
    // SAFETY: the pointers come from valid slices of equal length `len`, and the
    // vendor function is documented to read `len` bytes from src and write `len` to dst.
    let rc = unsafe {
        vendor_dma_start(channel, src.as_ptr(), dst.as_mut_ptr(), src.len() as u32)
    };
    if rc == 0 { Ok(()) } else { Err(rc) }
}

// Exposing a Rust function to existing C code
#[no_mangle]
pub extern "C" fn rust_checksum(data: *const u8, len: usize) -> u32 {
    if data.is_null() { return 0; }
    // SAFETY: caller guarantees `data` points to `len` readable bytes.
    let bytes = unsafe { core::slice::from_raw_parts(data, len) };
    bytes.iter().fold(0u32, |acc, &b| acc.wrapping_add(u32::from(b)))
}
```

Use `#[repr(C)]` for structures shared across the boundary so the layout matches C. Tools such as `bindgen` (C headers to Rust declarations) and `cbindgen` (Rust to C headers) automate declarations. Build integration with CMake-based or vendor build systems is possible through tooling such as Corrosion or custom build scripts.

#### 7.3 Incremental Adoption Strategy

1. Start with new, self-contained components (protocol parsers, data validation, command handlers) where memory-safety bugs are most costly.
2. Define a narrow C ABI between Rust and existing C modules.
3. Keep hardware access behind one HAL boundary, either a Rust HAL or FFI to the vendor C HAL.
4. Test logic on the host, then integrate.
5. Measure flash, RAM, and timing against the existing C build before committing more code.

---

### Part 8: Debugging, Footprint, and Reliability Tooling

| Tool | Purpose |
| --- | --- |
| **probe-rs** (`probe-rs run`, `cargo embed`) | Flash, run, RTT log streaming, and debug over SWD or JTAG |
| **GDB / IDE debuggers** | Breakpoints, memory and register inspection |
| **RTT + defmt** | Low-overhead logging with host-side formatting |
| **cargo-binutils** (`cargo size`, `cargo objdump`, `cargo nm`) | Section sizes and symbol inspection |
| **cargo-bloat** | Find which functions or crates dominate code size |
| **flip-link** | Linker wrapper that places the stack below `.bss` and `.data`, so a stack overflow triggers a hard fault instead of silently corrupting statics |
| **cargo-call-stack** (nightly) | Worst-case stack usage estimates [experimental] |
| **clippy, rustfmt** | Lints and formatting |
| **Miri** | Undefined behavior detection for host-runnable code |
| **cargo-audit / cargo-deny / cargo-vet** | Known vulnerabilities, licensing, and dependency trust policy |
| **cargo-cyclonedx or similar** | Software bill of materials (SBOM) generation |

**Footprint tips:** use `opt-level = "s"` or `"z"`, enable LTO, set `codegen-units = 1`, avoid `core::fmt` for large format strings (use `defmt` or manual formatting), prefer `defmt` over `Debug` derives in production, and inspect with `cargo bloat`. Generic monomorphization can increase code size when many instantiations exist, so check with measurements.

**Stack safety:** the compiler cannot prove stack depth. Use `flip-link`, MPU guard regions, and stack watermarking in addition to static analysis.

---

### Part 9: Safety, Security, and Industry 4.0 Considerations

| Concern | Rust-Relevant Practice |
| --- | --- |
| **Functional safety** | Use a qualified toolchain where the standard requires it. Ferrocene is a Rust toolchain distribution that has been qualified against several functional safety standards (for example, for automotive and industrial use) [verify its current certified scope and versions]. Also follow the process requirements of IEC 61508, ISO 26262, or the applicable standard: requirements traceability, reviews, structural coverage, and verification of the library subset you use |
| **Coding guidelines** | There is no universally adopted Rust equivalent of MISRA C. Teams define subsets and guidelines (for example, no `unwrap` in production, denied lints, limited `unsafe`). Industry groups are working on safety-critical Rust guidance [verify current status] |
| **Panic policy** | Define deterministic behavior for panics (safe state, fault log, reset). Consider lints that deny `unwrap`, `expect`, indexing that can panic, and arithmetic overflow in critical modules |
| **Security** | Memory safety removes major vulnerability classes in parsers and network stacks, but logic flaws, cryptographic misuse, and side channels remain. Use constant-time cryptographic crates from maintained projects and hardware security features (secure boot, TPM, secure elements) |
| **Supply chain** | Pin dependencies with `Cargo.lock`, audit with `cargo-audit` and `cargo-deny`, review critical crates (or use `cargo-vet`), vendor sources for reproducible long-term builds, and produce SBOMs |
| **Networking and protocols** | `no_std` TCP/IP through `smoltcp` or `embassy-net`, MQTT clients designed for constrained devices, CAN via `embedded-can`-based drivers, and Modbus, CANopen, or OPC UA support of varying maturity. Check each crate's completeness and maintenance status |
| **Updates** | Signed firmware images and rollback-capable bootloaders (Rust-native and C-based options exist), power-loss-safe flash writes |
| **Long lifecycle** | Pin the compiler version (`rust-toolchain.toml`), archive toolchains and dependencies, and document the build so the product can be rebuilt a decade later |
| **Interoperability with existing fleets** | FFI to keep proven C components while new logic moves to Rust |

---

### Common Pitfalls

1. **Treating Rust as automatically safe.** `unsafe` blocks, logic errors, timing problems, and hardware faults remain the developer's responsibility.
2. **Unhandled panics in production.** The default handlers halt or spin. Define a deliberate panic policy and test it.
3. **Indexing and `unwrap()` on paths that can fail**, which creates panics on bad input.
4. **Blocking inside async tasks**, which stalls the cooperative executor.
5. **Mixing the wrong `embedded-hal` versions** (0.2.x vs 1.0) between HAL and driver crates, which causes trait mismatch errors.
6. **Holding critical sections too long**, which increases interrupt latency and jitter.
7. **Assuming atomics exist on every core**, then hitting missing read-modify-write support on small cores.
8. **Using `static mut`** (or creating references to it), which is unsound in many patterns. Prefer `Mutex`, atomics, or framework-managed resources.
9. **Ignoring stack overflow risk.** The borrow checker does not bound stack depth. Use `flip-link`, guard regions, and measurement.
10. **Unbounded dependency trees** increasing binary size, compile time, and audit burden. Review what each crate pulls in.
11. **Large format strings and `Debug` derives** inflating flash usage.
12. **Relying on crates of unknown maintenance status** in long-lifecycle products without a fallback plan.
13. **Skipping host tests** because the target is embedded. Logic can and should run under `cargo test`.

---

**Conclusion**

Rust brings compile-time memory safety and data-race freedom to embedded development without a garbage collector or mandatory runtime. Ownership of peripherals, the type-state pattern, `Result`-based error handling, and framework-enforced resource sharing turn many firmware defects into compile errors, and the layered ecosystem (PACs, HALs, the `embedded-hal` traits, portable drivers, RTIC, and Embassy) enables reusable, testable code across chips. The practical costs are a steep learning curve, uneven vendor and library coverage, longer builds, and the need for qualified toolchains in regulated domains. Successful adoption pairs Rust's guarantees with established engineering practice: a deliberate panic and fault policy, minimal and reviewed `unsafe`, stack and footprint measurement, host-based and hardware-in-the-loop testing, supply-chain controls, and incremental integration with existing C code. Crate names, versions, and APIs in this reference are illustrative and change frequently, so confirm them against current documentation before committing to a design.

**Related Topics**

- Ownership, borrowing, and lifetimes in depth
- `svd2rust`, PAC generation, and writing a HAL crate
- Implementing `embedded-hal` drivers for external sensors and displays
- Embassy internals: executors, wakers, and async drivers
- RTIC resource model and Stack Resource Policy analysis
- Rust-native embedded operating systems and isolation (Tock, Hubris)
- Zephyr and Rust integration
- Bootloaders and secure firmware update in Rust
- Functional safety with Rust: qualified toolchains and coding guidelines
- Fuzzing and property-based testing of protocol parsers
- FFI design between Rust and C/C++ firmware
- Supply chain security for embedded software (SBOM, `cargo-vet`)