## Embedded Rust and Modern Firmware Practices


### Overview

**Embedded Rust** is the use of the Rust programming language to build firmware for microcontrollers (MCUs) and small SoCs. In practice that means `no_std` programs that run without an operating system, access hardware registers directly, and often have only kilobytes of RAM. **Modern firmware practices** are the engineering habits around that code: layered architecture, static allocation, type-driven hardware modeling, automated testing, observability, signed updates, supply-chain control, and continuous integration against real hardware.

In robotics and automation, firmware sits between sensors, actuators, and higher-level software. Typical work includes motor commutation, encoder decoding, bus communication (CAN, UART, SPI, I2C), safety interlocks, and watchdog supervision. Defects in this layer often cause physical damage, so a language and toolchain that remove whole defect classes at compile time are valuable.

**Key Points**

- Safe Rust eliminates memory-safety defects (out-of-bounds access, use-after-free, data races) in the code it covers. It does not eliminate logic errors, timing errors, deadlocks, or hardware misconfiguration.
- The ecosystem is layered: a Peripheral Access Crate (PAC), a Hardware Abstraction Layer (HAL), and the portable `embedded-hal` traits. Drivers written against those traits run on any chip.
- Ownership and type-state encode hardware rules, such as "this pin is configured as an output" or "this bridge is enabled", so violations fail to compile.
- Concurrency has several idioms: interrupts with critical sections, RTIC (priority-based, compile-time scheduling), Embassy (cooperative async), or an RTOS.
- Memory should be statically allocated, with stack overflow protection and an explicit panic policy that drives outputs to a safe state.
- Host-side tests, on-target tests, emulation, and hardware-in-the-loop (HIL) testing form a pipeline. Rust's trait system makes the host layer unusually cheap.
- Crate versions, macro syntax, and tool flags in the examples below change between releases, so pin versions and check the current documentation of each crate.

---

### Why Rust for Firmware

#### Comparison With C

| Aspect | C (typical embedded practice) | Rust |
| --- | --- | --- |
| Memory safety | Manual discipline, static analysis, MISRA rules | Enforced by the compiler in safe code; `unsafe` is explicit and auditable |
| Data races | Possible between ISRs and main code; found by review or luck | Rejected by the type system in safe code (`Send`/`Sync`, ownership) |
| Hardware access | Raw pointers and macros; any code can write any register | Peripherals are owned values; access requires holding the value |
| Invalid configuration | Runtime checks or documentation | Can be made unrepresentable with type-state |
| Abstraction cost | Macros, function pointers | Generics monomorphized at compile time (zero-cost in the sense of no runtime dispatch) |
| Dependency management | Vendor SDK drops, manual vendoring | Cargo with lockfiles, features, and versioned crates |
| Vendor SDK maturity | Broad and deep | Narrower; strong for STM32, nRF, RP2040/RP2350, ESP32 and others, thinner for niche parts |
| Qualified toolchains | Many (IAR, Green Hills, GCC variants) | Fewer, with some qualified options (see the Safety-Critical Rust section) |
| Code size and speed | Baseline | Generally comparable for equivalent code. [Inference] Differences depend on bounds checks, inlining, and optimization settings, so measure on the target. |

#### What Rust Does and Does Not Guarantee

| Guaranteed in safe Rust | Not guaranteed |
| --- | --- |
| No out-of-bounds slice or array access (checked, panics on violation) | Absence of panics (a bounds check failure panics) |
| No use-after-free or double free | Absence of logic errors or incorrect control algorithms |
| No data races on shared memory | Absence of deadlocks, priority inversion, or timing violations |
| No reads of uninitialized memory (safe code) | Correct register semantics, clock setup, or pin multiplexing |
| Exhaustive handling of `enum` variants in `match` | Stack overflow prevention (needs layout and tooling support) |
| Defined integer overflow behavior (panic in debug, wrap in release by default) | DMA or cache-coherency correctness (outside the type system) |
| Explicit marking of all unsafe operations | Soundness of the `unsafe` code inside HALs, PACs, or your own modules |

---

### Language Foundations for Bare-Metal

#### The `no_std` Layers

Rust's standard library is split into three layers. Bare-metal firmware uses `core` always, `alloc` optionally, and `std` essentially never.

| Layer | Requires | Provides |
| --- | --- | --- |
| `core` | Nothing | Primitive types, `Option`, `Result`, iterators, atomics, `fmt`, `mem`, `ptr`, `cell` |
| `alloc` | A global allocator | `Vec`, `Box`, `String`, `Rc`, `Arc` |
| `std` | An operating system | Threads, files, sockets, `HashMap` with random seeding |

A firmware crate declares `#![no_std]` and, when it has no OS-provided entry point, `#![no_main]`. It must also supply a **panic handler**, the function the runtime calls when a panic occurs.

#### Peripheral Ownership

A microcontroller has one instance of each peripheral. Rust models this as a **singleton**: the PAC exposes a `Peripherals::take()` function that returns `Some(...)` once and `None` thereafter. Each peripheral becomes a value that is moved into the driver that uses it, so two modules cannot accidentally configure the same timer.

#### Type-State Pattern

The **type-state pattern** encodes an object's configuration state as a type parameter. Methods exist only on the states where they are valid, and state transitions consume the old value and return a new one. Invalid sequences become compile errors instead of runtime faults.

**Example**

A motor bridge that can be driven only after it has been enabled, written against `embedded-hal` 1.0 traits so it is portable across chips:

```rust
#![no_std]

use core::marker::PhantomData;
use embedded_hal::digital::OutputPin;
use embedded_hal::pwm::SetDutyCycle;

pub struct Disabled;
pub struct Enabled;

#[derive(Debug)]
pub enum BridgeError<PE, EE> {
    Pwm(PE),
    Enable(EE),
}

pub struct Bridge<STATE, PWM, EN> {
    pwm: PWM,
    enable: EN,
    _state: PhantomData<STATE>,
}

impl<PWM, EN> Bridge<Disabled, PWM, EN>
where
    PWM: SetDutyCycle,
    EN: OutputPin,
{
    /// Creates the bridge in the safe (disabled, 0 % duty) state.
    pub fn new(mut pwm: PWM, mut enable: EN) -> Result<Self, BridgeError<PWM::Error, EN::Error>> {
        pwm.set_duty_cycle_fully_off().map_err(BridgeError::Pwm)?;
        enable.set_low().map_err(BridgeError::Enable)?;
        Ok(Self { pwm, enable, _state: PhantomData })
    }

    pub fn enable(mut self) -> Result<Bridge<Enabled, PWM, EN>, BridgeError<PWM::Error, EN::Error>> {
        self.enable.set_high().map_err(BridgeError::Enable)?;
        Ok(Bridge { pwm: self.pwm, enable: self.enable, _state: PhantomData })
    }
}

impl<PWM, EN> Bridge<Enabled, PWM, EN>
where
    PWM: SetDutyCycle,
    EN: OutputPin,
{
    pub fn set_duty_percent(&mut self, pct: u8) -> Result<(), BridgeError<PWM::Error, EN::Error>> {
        // Clamp: the trait requires percent <= 100.
        self.pwm.set_duty_cycle_percent(pct.min(100)).map_err(BridgeError::Pwm)
    }

    pub fn disable(mut self) -> Result<Bridge<Disabled, PWM, EN>, BridgeError<PWM::Error, EN::Error>> {
        self.pwm.set_duty_cycle_fully_off().map_err(BridgeError::Pwm)?;
        self.enable.set_low().map_err(BridgeError::Enable)?;
        Ok(Bridge { pwm: self.pwm, enable: self.enable, _state: PhantomData })
    }
}
```

Calling `set_duty_percent` on a `Bridge<Disabled, _, _>` does not compile.

**Output**



```
error[E0599]: no method named `set_duty_percent` found for struct `Bridge<Disabled, _, _>` in the current scope
```

The exact wording of the diagnostic varies by compiler version. Type-state costs no runtime memory, because `PhantomData` is zero-sized. A drawback is that a failed transition consumes the value, so a design may need to return the peripherals inside the error type if the caller must retain control for recovery.

#### Disciplined Use of `unsafe`

`unsafe` is needed for register access, linker-defined symbols, and FFI, but it should be confined to small, audited modules:

- Document every `unsafe` block with a `// SAFETY:` comment stating the invariant being relied on.
- Enable lints such as `clippy::undocumented_unsafe_blocks` and `unsafe_op_in_unsafe_fn`.
- Use `#![forbid(unsafe_code)]` in application and domain crates, leaving `unsafe` to HAL, PAC, and a few audited wrappers.
- Avoid `static mut`. Recent compiler editions deny references to `static mut` by default. Use `critical_section::Mutex`, atomics, or `static_cell::StaticCell` instead.
- Use `core::ptr::read_volatile` and `write_volatile` (or PAC wrappers) for memory-mapped registers so the compiler does not elide or reorder accesses.

#### Numeric Behavior

- In debug builds integer overflow panics. In release builds it wraps unless `overflow-checks = true` is set in the profile. Safety-relevant firmware commonly enables it, or uses `checked_*`, `saturating_*`, and `wrapping_*` operations explicitly so intent is visible.
- Arithmetic on `f32` uses the hardware FPU only on targets that have one (for example `thumbv7em-none-eabihf` for Cortex-M4F/M7). On cores without an FPU, floating-point is emulated in software and is slow.
- `core` has no transcendental math (`sin`, `sqrt` variants on `f32`) on all targets. Crates such as `libm` or `micromath` fill the gap.

---

### The Embedded Rust Ecosystem

Firmware crates stack in layers. Each layer depends on the one beneath it, and application logic should depend only on portable traits.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 440" width="700" height="440" role="img" aria-labelledby="eco-title">
<title id="eco-title">Embedded Rust Crate Layering (svg_diagram)</title>
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Embedded Rust Crate Layering (svg_diagram)</text>
<rect x="40" y="44" width="500" height="44" fill="#fff3bf" stroke="#555" stroke-width="1.5" />
<text x="290" y="71" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Application: control loops, state machines, protocols</text>
<rect x="40" y="98" width="500" height="44" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<text x="290" y="125" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Portable drivers: IMU, motor bridge, EEPROM, display</text>
<rect x="40" y="152" width="500" height="44" fill="#d0ebff" stroke="#555" stroke-width="1.5" />
<text x="290" y="179" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">embedded-hal 1.0 / async / nb, embedded-io, embedded-can traits</text>
<rect x="40" y="206" width="500" height="44" fill="#e5dbff" stroke="#555" stroke-width="1.5" />
<text x="290" y="233" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">HAL crates: vendor or family HALs, embassy-stm32 / nrf / rp, esp-hal</text>
<rect x="40" y="260" width="500" height="44" fill="#ffe8cc" stroke="#555" stroke-width="1.5" />
<text x="290" y="287" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">PAC: register API generated by svd2rust from the vendor SVD file</text>
<rect x="40" y="314" width="500" height="44" fill="#f1f3f5" stroke="#555" stroke-width="1.5" />
<text x="290" y="341" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">cortex-m, cortex-m-rt, riscv-rt: startup, vector table, intrinsics</text>
<rect x="40" y="368" width="500" height="44" fill="#dee2e6" stroke="#555" stroke-width="1.5" />
<text x="290" y="395" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Hardware: CPU core and peripherals</text>
<line x1="552" y1="48" x2="552" y2="192" stroke="#2b8a3e" stroke-width="2" />
<text x="562" y="112" font-family="sans-serif" font-size="11" fill="#2b8a3e">portable</text>
<text x="562" y="126" font-family="sans-serif" font-size="11" fill="#2b8a3e">across chips</text>
<line x1="552" y1="210" x2="552" y2="408" stroke="#c92a2a" stroke-width="2" />
<text x="562" y="300" font-family="sans-serif" font-size="11" fill="#c92a2a">chip- or</text>
<text x="562" y="314" font-family="sans-serif" font-size="11" fill="#c92a2a">family-specific</text>
</svg>

#### Core Building Blocks

| Component | Role |
| --- | --- |
| PAC (Peripheral Access Crate) | Generated from a CMSIS-SVD file. Provides typed, register-level access with `read`, `write`, and `modify` closures. |
| HAL (Hardware Abstraction Layer) | Safe, higher-level peripheral drivers (GPIO, timers, serial, SPI, I2C, ADC, CAN) built on a PAC. |
| `embedded-hal` 1.0 | Trait definitions: `digital::{InputPin, OutputPin}`, `pwm::SetDutyCycle`, `i2c::I2c`, `spi::{SpiBus, SpiDevice}`, `delay::DelayNs`. Companion crates add `-async`, `-nb`, `embedded-io`, and `embedded-can`. |
| `embedded-hal-bus` | Sharing a single SPI or I2C bus among several drivers safely. |
| `cortex-m` / `cortex-m-rt` | Core register access, intrinsics, startup code, `#[entry]`, `#[exception]`, linker script support. |
| `critical-section` | A portable critical-section abstraction (disable interrupts or take a spinlock), used by many libraries. |
| `heapless` | Fixed-capacity `Vec`, `String`, queues, and maps with no allocator. |
| `static_cell` | Safe initialization of `'static` values at runtime. |
| `defmt`, `defmt-rtt` | Efficient deferred-format logging over Real-Time Transfer (RTT). |
| `probe-rs` | Flashing, debugging, and RTT logging through SWD/JTAG probes. |
| `postcard`, `serde` (no_std) | Compact binary serialization. |
| `fixed`, `libm`, `micromath` | Fixed-point and math support. |

The `embedded-hal` traits reached 1.0 in early 2024, and older 0.2-era code uses different method names and error handling. When mixing crates, check that all of them target the same `embedded-hal` major version, or use the compatibility shim crates.

---

### Toolchain and Project Setup

#### Compilation Targets

| Target triple | Typical cores |
| --- | --- |
| `thumbv6m-none-eabi` | Cortex-M0, M0+, M1 (no atomic compare-and-swap) |
| `thumbv7m-none-eabi` | Cortex-M3 |
| `thumbv7em-none-eabi` / `thumbv7em-none-eabihf` | Cortex-M4 / M7 without / with hardware FPU |
| `thumbv8m.main-none-eabi` / `eabihf` | Cortex-M33, M55, and similar |
| `riscv32imc-unknown-none-elf`, `riscv32imac-unknown-none-elf` | Many RISC-V MCUs |

Xtensa-based parts (some ESP32 variants) have required a separate Rust toolchain fork, while RISC-V ESP32 variants use mainline targets. Check the vendor's current guidance.

Install a target with `rustup target add thumbv7em-none-eabihf`.

#### Project Files

**Example**

`Cargo.toml` (versions are illustrative; pin current releases):

```toml
[package]
name = "joint-controller"
version = "0.1.0"
edition = "2021"
rust-version = "1.82"

[dependencies]
cortex-m      = { version = "0.7", features = ["critical-section-single-core"] }
cortex-m-rt   = "0.7"
embedded-hal  = "1.0"
heapless      = "0.8"
defmt         = "1.0"
defmt-rtt     = "1.0"
panic-probe   = { version = "1.0", features = ["print-defmt"] }

[profile.dev]
opt-level = 1          # fully unoptimized code is often too slow or large for real-time targets
debug = 2

[profile.release]
opt-level = "s"        # or "z" for minimum size, 3 for speed
lto = "fat"
codegen-units = 1
debug = 2              # debug info is not flashed; it only enlarges the ELF
panic = "abort"
overflow-checks = true # keep overflow detection in release for safety-relevant code
```

`.cargo/config.toml`:

```toml
[build]
target = "thumbv7em-none-eabihf"

[target.thumbv7em-none-eabihf]
runner = "probe-rs run --chip STM32F411RETx"
linker = "flip-link"                       # stack-overflow protection (see Memory section)
rustflags = [
  "-C", "link-arg=-Tlink.x",               # cortex-m-rt linker script
  "-C", "link-arg=-Tdefmt.x",              # defmt symbol section
]

[env]
DEFMT_LOG = "info"
```

`memory.x` (values must match the specific device):



```
MEMORY
{
  FLASH : ORIGIN = 0x08000000, LENGTH = 512K
  RAM   : ORIGIN = 0x20000000, LENGTH = 128K
}
```

Minimal program:

```rust
#![no_std]
#![no_main]

use cortex_m_rt::entry;
use defmt_rtt as _;   // selects RTT as the defmt transport
use panic_probe as _; // panic handler: prints via defmt, then halts under the probe

#[entry]
fn main() -> ! {
    let _core = cortex_m::Peripherals::take().unwrap(); // singleton: second call returns None
    defmt::info!("boot, firmware v{}", env!("CARGO_PKG_VERSION"));

    loop {
        cortex_m::asm::wfi(); // sleep until the next interrupt
    }
}
```

**Output**

Running `cargo run --release` with a debug probe attached (illustrative):



```
INFO  boot, firmware v0.1.0
```

---

### Memory Management and Stack Safety

#### Static Allocation First

Most control firmware avoids a heap. Reasons: heap exhaustion is a runtime failure, allocation time is variable, and fragmentation is hard to bound. The usual alternatives are:

- `heapless::Vec<T, N>`, `heapless::String<N>`, and `heapless::spsc::Queue<T, N>` with capacity fixed by const generics.
- `static_cell::StaticCell<T>` for values that must be created at runtime but live forever.
- A heap (for example `embedded-alloc`) only for non-critical subsystems, with the allocation failure policy decided deliberately.

#### Stack Overflow Protection

By default, `cortex-m-rt` places the stack at the top of RAM, growing down toward the `.bss` and `.data` sections. An overflow then silently corrupts statics. The `flip-link` linker wrapper reverses the layout so the stack sits at the bottom of RAM. An overflow runs off the end of RAM and triggers a hardware fault that the program can handle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" width="720" height="440" role="img" aria-labelledby="stk-title">
<title id="stk-title">Stack Overflow Behavior (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Stack Overflow Behavior (svg_diagram)</text>
<text x="160" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">Default layout</text>
<text x="560" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">flip-link layout</text>
<rect x="60" y="80" width="200" height="60" fill="#ffe8cc" stroke="#555" stroke-width="1.5" />
<text x="160" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Stack (grows down)</text>
<rect x="60" y="140" width="200" height="80" fill="#f1f3f5" stroke="#555" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="160" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Unused RAM</text>
<rect x="60" y="220" width="200" height="50" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<text x="160" y="250" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">.bss</text>
<rect x="60" y="270" width="200" height="50" fill="#d0ebff" stroke="#555" stroke-width="1.5" />
<text x="160" y="300" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">.data</text>
<text x="54" y="88" text-anchor="end" font-family="sans-serif" font-size="11" fill="#444">high addr</text>
<text x="54" y="318" text-anchor="end" font-family="sans-serif" font-size="11" fill="#444">low addr</text>
<line x1="240" y1="100" x2="240" y2="255" stroke="#c92a2a" stroke-width="2" marker-end="url(#arr)" />
<text x="272" y="236" font-family="sans-serif" font-size="11" fill="#c92a2a">silent</text>
<text x="272" y="250" font-family="sans-serif" font-size="11" fill="#c92a2a">corruption</text>
<rect x="460" y="80" width="200" height="80" fill="#f1f3f5" stroke="#555" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="560" y="125" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Unused RAM</text>
<rect x="460" y="160" width="200" height="50" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<text x="560" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">.bss</text>
<rect x="460" y="210" width="200" height="50" fill="#d0ebff" stroke="#555" stroke-width="1.5" />
<text x="560" y="240" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">.data</text>
<rect x="460" y="260" width="200" height="60" fill="#ffe8cc" stroke="#555" stroke-width="1.5" />
<text x="560" y="295" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Stack (grows down)</text>
<line x1="640" y1="280" x2="640" y2="338" stroke="#c92a2a" stroke-width="2" marker-end="url(#arr)" />
<rect x="460" y="340" width="200" height="44" fill="#f8d7da" stroke="#555" stroke-width="1.5" />
<text x="560" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Below RAM: unmapped</text>
<text x="560" y="376" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">overflow raises a fault</text>
<text x="360" y="420" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">flip-link places the stack below .data and .bss so an overflow faults instead of corrupting statics</text>
</svg>

An MPU guard region at the stack limit is an alternative on cores that have one.

#### Estimating Worst-Case Stack

On Cortex-M, an exception pushes a hardware frame: 8 words (32 bytes) in the basic case, or 26 words (104 bytes) when the FPU context is stacked. The worst-case stack depth is approximately the deepest main-context call chain plus, for each distinct interrupt priority level that can nest, one exception frame and that handler's deepest call chain:

$$S_{\max} \approx S_{\text{main}} + \sum_{p=1}^{P} \left( F_{\text{exc}} + S_p \right)$$

Handlers at the same priority cannot preempt each other, so they do not add terms. Measured stack use (painting the stack with a pattern and checking the high-water mark) gives *observed* usage, not a proven bound. Static call-graph tools, including nightly `-Z emit-stack-sizes` based tooling, give estimates that are weakened by indirect calls and recursion.

#### DMA and Cache Hazards

Direct Memory Access (DMA) hardware reads and writes memory independently of the CPU. HALs usually require buffers to be `'static` or ownership to be transferred into a `Transfer` object, which prevents the CPU from touching a buffer mid-transfer. The type system does not model data-cache coherency on cores such as the Cortex-M7, so cache maintenance or non-cacheable memory regions remain the programmer's responsibility.

---

### Concurrency Models

#### Sharing Data Between Interrupts and Main Code

Safe Rust refuses to share mutable state between an interrupt handler and the main loop without a synchronization primitive.

**Example**

```rust
use core::cell::RefCell;
use core::sync::atomic::{AtomicU32, Ordering};
use critical_section::Mutex;

// Compound or non-atomic data: protect with a critical section.
static CMD: Mutex<RefCell<Option<[u8; 8]>>> = Mutex::new(RefCell::new(None));

// Single word: an atomic is sufficient and cheaper.
static ENCODER_COUNT: AtomicU32 = AtomicU32::new(0);

fn on_can_frame(frame: [u8; 8]) {            // called from an interrupt handler
    critical_section::with(|cs| {
        *CMD.borrow(cs).borrow_mut() = Some(frame);
    });
}

fn on_encoder_tick() {                       // interrupt handler
    ENCODER_COUNT.store(ENCODER_COUNT.load(Ordering::Relaxed).wrapping_add(1), Ordering::Relaxed);
}

fn take_command() -> Option<[u8; 8]> {       // main loop
    critical_section::with(|cs| CMD.borrow(cs).borrow_mut().take())
}
```

Cores without atomic read-modify-write instructions (Cortex-M0/M0+) do not provide `fetch_add` and similar operations in `core::sync::atomic`. The `portable-atomic` crate supplies fallbacks. Critical sections add interrupt latency equal to their duration, so keep them to a few instructions.

#### RTIC

**RTIC** (Real-Time Interrupt-driven Concurrency) is a framework that maps tasks onto hardware interrupt priorities and uses the Stack Resource Policy (SRP) for shared resources. Under SRP on a single core, tasks cannot deadlock on shared resources, a task is blocked at most once per release by lower-priority critical sections, and all tasks share a single stack. Resources are declared as `#[shared]` (accessed with `lock`, which raises the interrupt mask to the resource's ceiling priority) or `#[local]` (owned by exactly one task).

**Example**

A velocity loop and a CAN receive handler sharing a target speed, with a lock-free queue from an ADC handler (the PAC path and interrupt names are STM32F4-style placeholders):

```rust
#![no_std]
#![no_main]

use defmt_rtt as _;
use panic_probe as _;

#[rtic::app(device = stm32f4xx_hal::pac, peripherals = true)]
mod app {
    use heapless::spsc::{Consumer, Producer, Queue};

    #[shared]
    struct Shared {
        target_rpm: i32,
    }

    #[local]
    struct Local {
        tx: Producer<'static, i32, 16>,
        rx: Consumer<'static, i32, 16>,
    }

    #[init(local = [q: Queue<i32, 16> = Queue::new()])]
    fn init(cx: init::Context) -> (Shared, Local) {
        let (tx, rx) = cx.local.q.split();      // 'static producer/consumer pair
        // configure clocks, timers, ADC, CAN here
        (Shared { target_rpm: 0 }, Local { tx, rx })
    }

    // 1 kHz velocity loop: highest priority
    #[task(binds = TIM2, priority = 3, local = [rx], shared = [target_rpm])]
    fn velocity_loop(mut cx: velocity_loop::Context) {
        let target = cx.shared.target_rpm.lock(|t| *t);
        while let Some(_sample) = cx.local.rx.dequeue() {
            // update speed estimate
        }
        defmt::trace!("target = {}", target);
    }

    // CAN command receive: lower priority, writes the shared target
    #[task(binds = CAN1_RX0, priority = 2, shared = [target_rpm])]
    fn can_rx(mut cx: can_rx::Context) {
        let new_target = 1500; // decode frame here
        cx.shared.target_rpm.lock(|t| *t = new_target);
    }

    // ADC end-of-conversion: produces samples
    #[task(binds = ADC, priority = 3, local = [tx])]
    fn adc_isr(cx: adc_isr::Context) {
        let _ = cx.local.tx.enqueue(42);        // drop sample if the queue is full
    }
}
```

The resource `target_rpm` has ceiling priority 3. When `can_rx` (priority 2) locks it, the interrupt mask rises so that `velocity_loop` cannot preempt during the critical section. The blocking time $B$ is therefore the length of that closure. Response-time analysis for task $i$ then becomes:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $C_i$ is the worst-case execution time, $T_j$ the period of higher-priority task $j$, $hp(i)$ the set of higher-priority tasks, and $B_i$ the longest critical section of any lower-priority task that shares a resource with ceiling at least the priority of $i$. The recurrence is solved by iteration until it converges or exceeds the deadline.

#### Embassy

**Embassy** is a framework built on Rust's `async`/`await`. The compiler turns each `async fn` into a state machine, so tasks need no individual stacks and are statically allocated. A cooperative executor polls tasks, and when none is ready it executes `WFI` to sleep, which makes the model power-efficient. Embassy also provides HALs (`embassy-stm32`, `embassy-nrf`, `embassy-rp`), timers (`embassy-time`), synchronization primitives (`embassy-sync`), USB, and networking.

**Example**

```rust
#![no_std]
#![no_main]

use defmt::unwrap;
use embassy_executor::Spawner;
use embassy_sync::blocking_mutex::raw::CriticalSectionRawMutex;
use embassy_sync::channel::Channel;
use embassy_time::{Duration, Ticker, Timer};
use {defmt_rtt as _, panic_probe as _};

#[derive(Clone, Copy, defmt::Format)]
enum MotorCmd {
    SetRpm(i32),
    Stop,
}

static CMD_CH: Channel<CriticalSectionRawMutex, MotorCmd, 4> = Channel::new();

#[embassy_executor::task]
async fn control_task() {
    let mut ticker = Ticker::every(Duration::from_millis(5));
    let mut target = 0;
    loop {
        while let Ok(cmd) = CMD_CH.try_receive() {
            match cmd {
                MotorCmd::SetRpm(r) => target = r,
                MotorCmd::Stop => target = 0,
            }
        }
        // read sensors, run controller toward `target`, write PWM
        ticker.next().await; // fixed-period wake-up without drift accumulation
    }
}

#[embassy_executor::task]
async fn comms_task() {
    loop {
        // await a frame from the bus, validate it, then forward the command
        CMD_CH.send(MotorCmd::SetRpm(1500)).await;
        Timer::after_millis(100).await;
    }
}

#[embassy_executor::main]
async fn main(spawner: Spawner) {
    let _p = embassy_stm32::init(Default::default());
    // The task-spawning call signature differs between embassy-executor versions;
    // check the release you pin.
    unwrap!(spawner.spawn(control_task()));
    unwrap!(spawner.spawn(comms_task()));
}
```

Design cautions for Embassy:

- A thread-mode executor is cooperative. A task that computes for a long time without `.await` delays every other task on that executor.
- For hard real-time work, run time-critical code in an interrupt handler or in an interrupt-mode executor at a higher interrupt priority, and keep slow I/O tasks in the thread-mode executor.
- Trigger high-rate control from a hardware timer (for example timer-synchronized ADC with DMA) instead of software timers.

#### Choosing a Model

| Model | Scheduling | Memory | Notable properties | Typical fit |
| --- | --- | --- | --- | --- |
| Super-loop plus interrupts with `critical-section` | Cooperative main loop, preemptive ISRs | Static | Simple. Data races prevented in safe code, but priority and latency analysis is manual. | Small devices |
| RTIC | Static priorities on the interrupt controller, SRP | One shared stack, static | Deadlock-free resource sharing for RTIC-managed resources on one core; analyzable blocking | Hard real-time control loops |
| Embassy | Cooperative async tasks per executor, optional interrupt executors | Static task storage | Rich HAL and protocol stacks; low-power idle; starvation possible if tasks do not yield | I/O-heavy, connected, battery-powered |
| RTOS (FreeRTOS, Zephyr, Hubris, Tock) | Preemptive tasks or threads | Per-task stacks | Existing ecosystems; Hubris and Tock add isolation using the MPU. Rust support in C RTOSes varies by project and is evolving. | Mixed-language systems, process isolation |

---

### Error Handling, Panics, and Safe States

#### Result-Based Error Handling

Prefer `Result<T, E>` with enum errors over panics in anything on a control path. Implement `defmt::Format` (or `core::fmt::Debug`) on the error type so it can be logged cheaply. Library errors should be specific enough for the caller to choose between retry, degrade, and shut down.

Useful lints for control code (enable with `#![deny(...)]` or in `clippy.toml` and `Cargo.toml` lint tables):

- `clippy::unwrap_used`, `clippy::expect_used`, `clippy::panic`
- `clippy::indexing_slicing` (prefer `.get()`)
- `clippy::arithmetic_side_effects`
- `clippy::undocumented_unsafe_blocks`

The `no-panic` crate attribute can turn a reachable panic path in a function into a link-time error. [Inference] It relies on the optimizer removing panic paths, so it is most reliable in release builds and may produce false positives.

#### Panic Handler as a Safety Mechanism

A panic handler must never depend on state that may be corrupt, and it should drive hardware to a safe state before halting. For actuators this usually means turning off the gate driver or enable line using direct register writes, with no allocation and no calls that can themselves panic. The handler should also record a reason in retained RAM (a linker section not zeroed at startup) and then wait for the independent watchdog to reset the device.

**Example**

```rust
use core::panic::PanicInfo;
use core::sync::atomic::{compiler_fence, Ordering};

#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    cortex_m::interrupt::disable();

    // SAFETY: single, aligned, volatile write to a memory-mapped register on this device.
    // STM32F4-style example: reset GPIOA pin 8 (gate-driver enable) through the BSRR register.
    unsafe {
        core::ptr::write_volatile(0x4002_0018 as *mut u32, 1 << (8 + 16));
    }

    loop {
        compiler_fence(Ordering::SeqCst);
        cortex_m::asm::nop(); // the independent watchdog resets the device
    }
}
```

Addresses and bit positions are device-specific. A firmware panic handler is a last line of defense, not the first. Gate drivers and contactors should also default to the safe state in hardware (pull-down resistors, safe torque off inputs) so that a hung or unpowered MCU cannot leave an actuator energized.

With `cortex-m-rt`, a custom hard-fault handler is declared with `#[exception] unsafe fn HardFault(ef: &ExceptionFrame) -> !`. It can log the stacked program counter and link register, which is useful for post-mortem analysis of faults caught by a stack guard or MPU.

---

### Debugging and Observability

#### defmt and RTT

**defmt** ("deferred formatting") is a logging framework in which format strings are interned in the ELF file and only compact identifiers and arguments travel over the wire. This cuts both flash usage and transfer time compared with `printf`-style logging. **Real-Time Transfer (RTT)** moves the bytes through a RAM ring buffer that the debug probe reads over SWD or JTAG, without a UART or halting the core. The host decodes the stream using the ELF file.

```rust
defmt::info!("velocity loop started, period = {} ms", 1u32);
defmt::warn!("CAN heartbeat late: {} ms", late_ms);
defmt::error!("encoder fault: {:?}", err); // err: defmt::Format
```

Control verbosity at build time with `DEFMT_LOG=warn` (or per-module filters). Logging inside a high-rate interrupt handler still costs cycles, so use `trace!`-level logs there and compile them out in release builds.

**Output**

Illustrative host output through `probe-rs run`:



```
INFO  velocity loop started, period = 1 ms
WARN  CAN heartbeat late: 120 ms
ERROR encoder fault: Timeout
```

#### Tooling

| Tool | Purpose |
| --- | --- |
| `probe-rs` | Flash, run, debug, RTT, and GDB server for many probes and chips |
| `cargo-binutils` (`cargo size`, `cargo objdump`) | Inspect section sizes and disassembly |
| `cargo-bloat` | Find which functions and crates dominate flash usage |
| GDB or an IDE debug adapter via `probe-rs` | Breakpoints, memory, and register inspection |
| ITM/SWO and ETM trace (hardware dependent) | Non-intrusive instrumentation and instruction trace |

Production firmware should also carry its own observability: a reset-cause register read at boot, a retained-RAM crash record, firmware version and build identifier exposed over the field bus, and counters for faults and retries.

---

### Testing Strategy

Rust's trait-based design allows most logic to be tested on a development machine, and a layered pipeline covers the rest.

| Layer | What it tests | Tools |
| --- | --- | --- |
| Host unit tests | Pure logic, drivers against fake HALs, parsers, state machines | `cargo test`, custom fakes, `embedded-hal-mock`, `proptest` |
| Static and dynamic analysis on host | Lints, undefined behavior in `unsafe` helper code | Clippy, Miri (on host-testable code), Kani (bounded model checking) |
| Fuzzing | Parsers and protocol decoders | `cargo-fuzz` (libFuzzer) |
| Emulation | Startup code, peripheral register interaction | Renode, QEMU |
| On-target tests | Real peripherals and timing | `defmt-test`, `embedded-test` with `probe-rs` |
| HIL | Full firmware with real I/O and fault insertion | Test executive (pytest, Robot Framework), probe, DAQ, relays |

**Example**

A platform-independent PID controller with host tests. The crate is `no_std` in firmware and uses `std` only under `cfg(test)`:

```rust
#![cfg_attr(not(test), no_std)]

#[derive(Clone, Copy)]
pub struct Pid {
    kp: f32,
    ki: f32,
    kd: f32,
    out_min: f32,
    out_max: f32,
    integral: f32,
    prev_meas: f32,
    primed: bool,
}

impl Pid {
    pub const fn new(kp: f32, ki: f32, kd: f32, out_min: f32, out_max: f32) -> Self {
        Self { kp, ki, kd, out_min, out_max, integral: 0.0, prev_meas: 0.0, primed: false }
    }

    /// Returns `None` on invalid input so the caller can enter a fault state.
    pub fn update(&mut self, setpoint: f32, measurement: f32, dt: f32) -> Option<f32> {
        if !measurement.is_finite() || !setpoint.is_finite() || !(dt > 0.0) {
            return None;
        }
        let err = setpoint - measurement;

        // Derivative on measurement avoids a kick when the setpoint changes.
        let d = if self.primed { -(measurement - self.prev_meas) / dt } else { 0.0 };
        self.prev_meas = measurement;
        self.primed = true;

        // Integrator clamping as anti-windup.
        self.integral = (self.integral + self.ki * err * dt).clamp(self.out_min, self.out_max);

        let out = self.kp * err + self.integral + self.kd * d;
        Some(out.clamp(self.out_min, self.out_max))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn output_is_clamped() {
        let mut pid = Pid::new(2.0, 1.0, 0.0, -10.0, 10.0);
        assert_eq!(pid.update(1000.0, 0.0, 0.01), Some(10.0));
    }

    #[test]
    fn integrator_does_not_wind_up() {
        let mut pid = Pid::new(2.0, 1.0, 0.0, -10.0, 10.0);
        for _ in 0..1000 {
            pid.update(1000.0, 0.0, 0.01); // long saturation
        }
        // Error reverses: output must leave saturation immediately.
        let out = pid.update(0.0, 5.0, 0.01).unwrap();
        assert!(out < 0.0);
    }

    #[test]
    fn rejects_invalid_input() {
        let mut pid = Pid::new(1.0, 0.0, 0.0, -1.0, 1.0);
        assert_eq!(pid.update(1.0, f32::NAN, 0.01), None);
        assert_eq!(pid.update(1.0, 0.0, 0.0), None);
    }
}
```

The discrete control law implemented is:

$$u[k] = K_p\, e[k] + K_i\, T_s \sum_{m=0}^{k} e[m] - K_d\, \frac{y[k] - y[k-1]}{T_s}$$

where $e[k]$ is the error, $y[k]$ the measurement, and $T_s$ the sample period.

**Output**



```
running 3 tests
test tests::integrator_does_not_wind_up ... ok
test tests::output_is_clamped ... ok
test tests::rejects_invalid_input ... ok

test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
```

#### Faking Hardware With Traits

Because drivers are generic over `embedded-hal` traits, a test double is a small struct. This also gives cheap fault injection: a fake that returns errors on demand.

```rust
use core::convert::Infallible;
use embedded_hal::pwm::{ErrorType, SetDutyCycle};

struct FakePwm { duty: u16, max: u16 }

impl ErrorType for FakePwm { type Error = Infallible; }

impl SetDutyCycle for FakePwm {
    fn max_duty_cycle(&self) -> u16 { self.max }
    fn set_duty_cycle(&mut self, duty: u16) -> Result<(), Self::Error> {
        self.duty = duty;
        Ok(())
    }
}
```

A fake `I2c` or `OutputPin` whose error return is scripted per call lets a test verify retry limits, fault latching, and safe-state transitions without any hardware.

#### On-Target Testing

`defmt-test` and `embedded-test` run `#[test]` functions on the device, report results over RTT, and integrate with `probe-rs`. They suit tests that depend on real peripheral behavior, such as timer accuracy or ADC offsets. Because on-target tests share flash and RAM with the test harness, large test suites may not fit smaller devices.

---

### Numerics and Control Code

Control code on cores without an FPU, or in fast interrupt handlers, often uses **fixed-point** arithmetic. In a Q$m$.$n$ format a real value is stored as an integer $\text{raw}$ with $n$ fractional bits:

$$x = \frac{\text{raw}}{2^{n}}, \qquad \text{resolution} = 2^{-n}$$

Multiplying two Q15 values needs a wider intermediate and a shift: $(a \cdot b) \gg 15$ computed in 32 bits. The `fixed` crate provides types such as `I16F16` with checked, saturating, and wrapping operations. When using `f32`, check that the target has a single-precision FPU and that the build uses the hard-float target. Cortex-M4F FPUs are single-precision, so `f64` is emulated in software.

Interrupt load can be budgeted directly. A control interrupt at $f_{\text{ISR}} = 20\ \text{kHz}$ with worst-case execution time $t_{\text{exec}} = 12\ \mu\text{s}$ consumes:

$$U = f_{\text{ISR}} \cdot t_{\text{exec}} = 20{,}000 \times 12 \times 10^{-6} = 0.24$$

so 24% of the CPU, before adding interrupt entry and exit overhead and other tasks. Measure cycles with a hardware cycle counter or trace, then add margin.

---

### Messaging and Serialization

Robot firmware frequently exchanges commands and telemetry with a host over UART, USB, CAN-FD, or Ethernet. `serde` with `postcard` gives a compact binary encoding without an allocator, and **COBS** (Consistent Overhead Byte Stuffing) framing makes 0x00 a reliable frame delimiter so a receiver can resynchronize after corruption. COBS delimits frames but does not detect corruption, so add a CRC (for example the `crc` crate) for integrity.

**Example**

```rust
use serde::{Deserialize, Serialize};

#[derive(Serialize, Deserialize, Debug, PartialEq)]
pub enum Command {
    SetVelocity { rpm: i32 },
    Stop,
    Ping(u32),
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn command_roundtrip_with_cobs() {
        let mut buf = [0u8; 32];
        let encoded = postcard::to_slice_cobs(&Command::SetVelocity { rpm: 1500 }, &mut buf).unwrap();

        let mut rx = [0u8; 32];
        let n = encoded.len();
        rx[..n].copy_from_slice(encoded);              // decoding happens in place
        let decoded: Command = postcard::from_bytes_cobs(&mut rx[..n]).unwrap();

        assert_eq!(decoded, Command::SetVelocity { rpm: 1500 });
    }
}
```

Enable `serde` with `default-features = false` and the `derive` feature in a `no_std` build. Postcard's wire format depends on type definitions, so shared message crates between firmware and host tools help keep both sides in sync, and a version field in the protocol guards against skew.

Robotics middleware such as micro-ROS is based on C libraries. A Rust firmware can interoperate through FFI to those libraries, or by speaking a simpler protocol to a bridge process. Check the current state of Rust bindings for any middleware you adopt.

---

### Interoperating With C and Existing Codebases

Most real projects start with C: vendor SDKs, RTOS kernels, certified libraries, and legacy modules. Rust can be adopted incrementally.

| Direction | Mechanism |
| --- | --- |
| Rust calls C | `extern "C"` declarations or `bindgen`-generated bindings; compile the C with the `cc` crate in `build.rs` |
| C calls Rust | `#[no_mangle] pub extern "C" fn` plus a header generated by `cbindgen`; build as a `staticlib` |
| Data layout | `#[repr(C)]` structs; avoid passing Rust-only types (`&str`, `Vec`, enums with fields) across the boundary |

**Example**

Wrapping a vendor ADC call so the `unsafe` is confined to one function:

```rust
mod ffi {
    // `unsafe extern` blocks require a recent compiler (Rust 1.82 or later).
    unsafe extern "C" {
        pub fn vendor_adc_read(channel: u8, out: *mut u16) -> i32;
    }
}

#[derive(Debug)]
pub enum AdcError {
    Vendor(i32),
}

pub fn adc_read(channel: u8) -> Result<u16, AdcError> {
    let mut value: u16 = 0;
    // SAFETY: `value` is a valid, writable u16 for the duration of the call, and the
    // vendor function writes at most one u16 through the pointer.
    let rc = unsafe { ffi::vendor_adc_read(channel, &mut value) };
    if rc == 0 { Ok(value) } else { Err(AdcError::Vendor(rc)) }
}
```

`build.rs` (needs a suitable cross C compiler installed):

```rust
fn main() {
    cc::Build::new().file("vendor/adc.c").compile("vendor_adc");
    println!("cargo:rerun-if-changed=vendor/adc.c");
}
```

A common migration path is to start with new, self-contained modules in Rust (parsers, protocol stacks, state machines), expose them to the existing C code through a narrow C ABI, and expand from there. Boundaries should pass ownership clearly, validate pointers and lengths on the Rust side, and never let a panic unwind across the boundary. With `panic = "abort"` this is not a concern, otherwise use `catch_unwind` equivalents where supported.

---

### Size and Performance Optimization

| Technique | Effect |
| --- | --- |
| `opt-level = "s"` or `"z"` | Smaller code; `3` for speed in hot paths |
| `lto = "fat"`, `codegen-units = 1` | Cross-crate inlining and dead-code removal; slower builds |
| `panic = "abort"` | Removes unwinding machinery |
| Avoid `core::fmt` in release paths | Formatting machinery (especially floats) adds kilobytes; prefer `defmt` |
| `cargo bloat`, `cargo size` | Locate the largest functions and sections |
| Iterators and slices | Often compile to tight loops with bounds checks eliminated when the compiler can prove safety |
| `#[inline]` and `#[inline(never)]` | Tune inlining deliberately in size-constrained or timing-critical code |
| Place hot code in RAM or tightly coupled memory (`#[link_section]`) | Avoid flash wait states; device-specific |
| Pre-computed tables with `const fn` | Compute lookup tables at compile time with no runtime cost |

Optimization claims are workload and device dependent, so benchmark on target hardware with a cycle counter or logic analyzer instead of trusting source-level intuition.

---

### Security, Updates, and Supply Chain

#### Secure Update Architecture

Field-updatable firmware should use a small, rarely changed bootloader that verifies a signed application image before running it. Typical designs use two image slots (A/B) or a swap scheme with a rollback or "confirm" mechanism, so an interrupted or faulty update returns the device to the previous image. Rust and C bootloaders exist for this purpose, for example MCUboot (C) and Embassy's `embassy-boot`. Key points:

- Verify signatures with audited cryptographic libraries (the RustCrypto family has `no_std` support), and compare secrets with constant-time operations such as the `subtle` crate.
- Clear key material after use with `zeroize`.
- Protect against downgrade by including a monotonic version in the signed manifest.
- Treat flash writes as interruptible, and design for atomicity of the confirmation step.

#### Dependency and Build Hygiene

| Practice | Tool or mechanism |
| --- | --- |
| Reproducible dependency graph | Commit `Cargo.lock`; build with `--locked` |
| Vulnerability scanning | `cargo-audit` |
| License, duplicate, and source policy | `cargo-deny` |
| Review attestations for third-party crates | `cargo-vet` |
| Offline or air-gapped builds | `cargo vendor` |
| Software Bill of Materials | SBOM generators such as `cargo-cyclonedx` |
| Unsafe usage inventory | `cargo-geiger` |
| Public API stability | `cargo-semver-checks` for internal library crates |
| Deterministic outputs | Pinned toolchain via `rust-toolchain.toml`, path remapping (`--remap-path-prefix`), fixed timestamps |

---

### Safety-Critical Rust

Functional-safety standards (IEC 61508, ISO 26262, ISO 13849, IEC 62304, DO-178C) ask for evidence about the process, the tools, and the code. Points specific to Rust:

- **Qualified toolchains**: Ferrocene is a downstream distribution of the Rust compiler qualified by its vendor for use in certain safety standards (including ISO 26262 and IEC 61508 at the time of writing). Check the current qualification scope, supported targets, and version mapping before relying on it.
- **Coding guidelines**: There is no direct equivalent of MISRA C that is universally adopted for Rust. Teams typically combine Clippy lint sets, `#![forbid(unsafe_code)]` in non-hardware crates, panic-freedom rules, and organization-specific guidelines. Industry working groups on safety-critical Rust are developing shared guidance, and the landscape is changing.
- **Verification evidence**: Structural coverage tooling for Rust (for example LLVM-based source coverage via `cargo-llvm-cov`) works on host tests. Coverage on target and MC/DC support depends on toolchain and tool qualification, so confirm requirements with your assessor.
- **Unsafe and dependencies**: Third-party crates are part of the safety case. Prefer few, well-reviewed dependencies, record versions, and consider vendoring and reviewing the code you ship.
- **Independence from software alone**: Rust reduces software defects but does not replace hardware safety mechanisms, redundant channels, an independent watchdog, and fault-injection evidence.

---

### Continuous Integration for Firmware

```mermaid
flowchart LR
    C["Commit / Pull Request"] --> F["cargo fmt --check + clippy -D warnings"]
    F --> U["Host unit tests + coverage"]
    U --> A["cargo-deny + cargo-audit"]
    A --> B["Cross-build release image (--locked)"]
    B --> S["Size budget check (cargo size / bloat)"]
    S --> E["Emulator tests (Renode / QEMU)"]
    E --> H["HIL regression via probe-rs on bench"]
    H --> R["Sign image, generate SBOM, publish artifacts"]
    R --> N["Nightly: fuzzing, Miri, long soak tests"]
```

**Practical guidance**

- Keep the fast stages (format, lint, host tests) on every commit, and run long fuzzing, soak tests, and large fault-injection campaigns on a schedule.
- Pin the toolchain with `rust-toolchain.toml` and a minimum supported Rust version (`rust-version`) so CI and developers build identically.
- Fail the build when flash or RAM usage exceeds a stored budget, so growth is noticed early.
- Share HIL benches through a job queue that reflashes a known image and resets the device to a known state before each run.
- Store the ELF with debug info for every released image, because `defmt` logs from the field can only be decoded with the exact matching ELF.

---

### Robotics Reference Architecture

A joint motor controller illustrates how the pieces combine. A high-rate current loop runs from a timer-triggered ADC interrupt, a velocity loop runs at 1 kHz, and communication and telemetry run at lower priority. A hardware watchdog and an independent safety path guard the system.

```mermaid
flowchart LR
    ADC["ADC + DMA: phase current sense"] --> FOC["Current-loop ISR (priority 3, 20 kHz)"]
    ENC["Encoder / Hall timer"] --> FOC
    FOC --> PWM["PWM bridge (type-state: Enabled)"]
    FOC -->|"measured state (ceiling-protected)"| SH["Shared state"]
    SH --> VEL["Velocity-loop task (priority 2, 1 kHz)"]
    VEL -->|"current setpoint"| SH
    CANRX["CAN RX ISR (priority 1)"] -->|"commands, validated"| SH
    SH --> TEL["Telemetry task (async, lowest priority)"]
    TEL --> BUS["CAN-FD / UART to supervisor"]
    VEL --> WD["Watchdog supervisor: kicks only if all tasks check in"]
    ESTOP["E-stop input (hardware path to gate driver)"] --> PWM
```

**Design rules illustrated**

| Concern | Approach |
| --- | --- |
| Hardware safety | E-stop and driver-fault lines disable the bridge in hardware, independent of firmware |
| Misuse prevention | Type-state bridge makes "drive while disabled" a compile error |
| Shared state | RTIC resource ceilings or a critical-section mutex, with short critical sections |
| Input validation | Commands pass range, CRC, and alive-counter checks before reaching the controller |
| Timeouts | Loss of supervisor heartbeat triggers controlled deceleration or safe state per specification |
| Fault handling | `Result` types propagate sensor and bus errors to a supervisor state machine that latches faults |
| Watchdog | Independent watchdog serviced only when every monitored task has checked in |
| Observability | `defmt` logging, retained-RAM crash record, reset-cause readout, firmware version in telemetry |
| Test coverage | Host tests for controller math and state machines, fakes for drivers, emulation for startup, HIL for timing and fault insertion |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming "safe Rust" means "safe system" | Logic, timing, and hardware faults ship unnoticed | Keep safety analysis, hardware interlocks, and fault-injection testing |
| Panicking on recoverable errors in control paths | Unexpected resets or stuck outputs | Use `Result`; deny `unwrap`/`expect` lints; define a deliberate panic handler |
| Using `static mut` for shared state | Undefined behavior and compiler warnings or errors on new editions | Use `critical_section::Mutex`, atomics, `StaticCell`, or RTIC resources |
| Blocking in an Embassy task | Starves other tasks on that executor | Yield with `.await`, move heavy work to interrupt context or a higher-priority executor |
| Holding critical sections too long | Interrupt latency and jitter increase | Copy data out, keep sections to a few instructions |
| Debug-profile timing surprises | Code too slow to meet deadlines at `opt-level = 0` | Use `opt-level = 1` or higher for dev builds on real-time targets |
| Stack overflow into statics | Silent corruption | `flip-link` or an MPU guard; measure high-water marks |
| Mixing incompatible `embedded-hal` versions | Trait mismatches and confusing compile errors | Align crate versions or use compatibility shims |
| DMA and cache assumptions | Stale or torn data on cached cores | Use non-cacheable regions or explicit cache maintenance |
| Unpinned toolchain or dependencies | Non-reproducible builds, sudden breakage | `rust-toolchain.toml`, `Cargo.lock`, `--locked`, vendoring |
| Logging inside fast ISRs | Missed deadlines | Compile out high-rate logs; sample counters instead |
| Treating emulation as proof of hardware behavior | Peripheral and timing quirks missed | Confirm critical behavior on real hardware (HIL) |

Behavior of specific HALs, frameworks, probes, and silicon varies with version and device, so validate each procedure above against your own target and tool versions.

---

### Conclusion

Embedded Rust brings compile-time guarantees to firmware: peripheral ownership, type-state hardware models, and data-race freedom in safe code. Combined with modern practices (portable trait-based drivers, static allocation, a defined panic and safe-state policy, layered testing from host to hardware-in-the-loop, observability through `defmt`, and disciplined supply-chain and update handling) it reduces whole classes of defects before code reaches a robot. It does not remove the need for timing analysis, hardware safety mechanisms, and fault-injection evidence, and the strongest designs use Rust's guarantees as one layer within a broader safety architecture.

**Related Topics**

- Hardware Abstraction Layer design for testability
- RTIC resource ceilings and schedulability analysis
- Async embedded programming and executor design
- Bootloaders, A/B updates, and secure boot
- Fault injection and hardware-in-the-loop testing
- Functional safety standards (IEC 61508, ISO 26262, ISO 13849) and qualified Rust toolchains
- Fixed-point arithmetic and numerical methods for control
- CAN, CAN-FD, and CANopen in Rust
- Formal verification of embedded Rust (Kani, Prusti, Creusot)
- Rust-based embedded operating systems (Tock, Hubris)