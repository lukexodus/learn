## Rust for Embedded and Systems Programming


### Overview

Rust is a compiled systems language that provides memory safety and data-race freedom in safe code without a garbage collector or a mandatory runtime. That combination makes it suitable for two related domains that matter in robotics and automation:

- **Embedded programming**: firmware for microcontrollers (motor drivers, IMU readers, flight controllers, sensor nodes), typically with kilobytes of RAM, no operating system, and direct hardware register access.
- **Systems programming**: operating-system-level or near-hardware software on larger machines (device drivers, real-time daemons, communication middleware, fieldbus gateways, command-line tooling).

**Key Points**

- Rust compiles to native code through LLVM, with performance in the same class as C and C++ for comparable code [performance depends on code, compiler version, and optimization settings].
- Ownership and borrowing eliminate use-after-free, double free, and data races in safe code at compile time.
- `no_std` mode removes the standard library dependency so code can run on bare metal, with the `core` library (and optionally `alloc`) still available.
- The `unsafe` keyword is available for hardware access and FFI, but is confined to small, auditable regions.
- Memory safety is not real-time safety: timing determinism must be designed and measured separately.
- Crate versions, HAL APIs, and tool names change frequently; verify against current documentation for your target chip and toolchain.

### Why Rust for Robotics Firmware

| Concern | Typical C/C++ risk | Rust approach |
| --- | --- | --- |
| Buffer overruns | Silent memory corruption | Bounds-checked indexing (panic instead of corruption); iterators avoid indexing |
| Shared state between ISR and main loop | Data races, torn reads | Compile-time `Send`/`Sync` checks; critical-section wrappers |
| Peripheral misuse (using a UART before configuring it) | Runtime faults | Type-state APIs make invalid states unrepresentable |
| Null pointer dereference | Crash or undefined behavior | `Option<T>`, no null references |
| Integer overflow | Silent wraparound | Panics in debug builds; explicit `wrapping_*`, `checked_*`, `saturating_*` operations |
| Resource cleanup | Forgotten `close`/disable calls | RAII via `Drop` |
| Dependency management | Manual vendoring, ad hoc build scripts | Cargo with lockfiles and reproducible builds |

Trade-offs: a steeper learning curve (borrow checker), longer compile times, a smaller vendor SDK ecosystem than C, and less mature certification tooling in some safety-critical domains, although qualified toolchains and standards efforts are progressing [availability varies by vendor and standard].

### Language Features Used Heavily in Embedded Code

#### Zero-Cost Abstractions

Iterators, closures, generics, and traits are monomorphized at compile time; abstractions typically compile down to the same machine code as hand-written loops [with optimizations enabled].

```rust
fn mean(samples: &[u16]) -> Option<u16> {
    if samples.is_empty() {
        return None;
    }
    let sum: u32 = samples.iter().map(|&s| s as u32).sum();
    Some((sum / samples.len() as u32) as u16)
}
```

#### Enums, Pattern Matching, and `Result`

State machines and error handling are expressed with sum types, and the compiler checks that every case is handled.

```rust
#[derive(Clone, Copy, PartialEq, Eq)]
enum MotorState {
    Idle,
    Accelerating { target_rpm: u16 },
    Running,
    Fault(FaultCode),
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum FaultCode {
    OverCurrent,
    Stall,
    SensorLost,
}

fn next(state: MotorState, rpm: u16, current_ma: u16) -> MotorState {
    match state {
        _ if current_ma > 8_000 => MotorState::Fault(FaultCode::OverCurrent),
        MotorState::Idle => MotorState::Idle,
        MotorState::Accelerating { target_rpm } if rpm >= target_rpm => MotorState::Running,
        MotorState::Accelerating { .. } => state,
        MotorState::Running => MotorState::Running,
        MotorState::Fault(_) => state, // latched until explicitly reset
    }
}
```

#### Const Evaluation and Static Data

`const` and `static` place lookup tables in flash without runtime initialization:

```rust
const SINE_TABLE: [i16; 8] = [0, 5793, 8192, 5793, 0, -5793, -8192, -5793];
```

### The `no_std` World

A Rust program has three layers of library support:

```mermaid
flowchart TD
    A[core: always available, no heap, no OS] --> B[alloc: Vec, Box, String, needs a global allocator]
    B --> C[std: threads, files, networking, needs an OS]
    D[Bare-metal firmware] --> A
    D -.optional.-> B
    E[Linux/RTOS userspace program] --> C
```

- `core` provides primitive types, `Option`, `Result`, iterators, slices, formatting traits, atomics, and `core::mem`/`core::ptr`.
- `alloc` adds heap collections once you supply a `#[global_allocator]` (for example a small embedded heap crate).
- `std` requires an operating system; many RTOS and Linux targets support it.

A minimal bare-metal skeleton for an ARM Cortex-M target:

```rust
#![no_std]
#![no_main]

use cortex_m_rt::entry;
use panic_halt as _; // panic handler: halt on panic

#[entry]
fn main() -> ! {
    // initialize peripherals here
    loop {
        // main control loop
    }
}
```

- `#![no_std]` opts out of the standard library.
- `#![no_main]` replaces the usual `main` startup with the runtime crate's entry point.
- A `#[panic_handler]` is mandatory. Common choices are halting, resetting the chip, logging over a debug probe, or driving outputs to a safe state; for actuators the panic behavior should be chosen deliberately.

### Toolchain and Project Setup

```bash
# Install Rust via rustup, then add a target for your microcontroller
rustup target add thumbv7em-none-eabihf     # Cortex-M4F/M7F with FPU
rustup target add thumbv6m-none-eabi        # Cortex-M0/M0+
rustup target add riscv32imac-unknown-none-elf  # some RISC-V chips

# Useful tools
cargo install cargo-binutils flip-link probe-rs-tools
rustup component add llvm-tools
```

| Target triple | Typical hardware |
| --- | --- |
| `thumbv6m-none-eabi` | Cortex-M0/M0+ (RP2040, STM32F0) |
| `thumbv7m-none-eabi` | Cortex-M3 |
| `thumbv7em-none-eabi` / `-eabihf` | Cortex-M4/M7 without / with hardware floating point |
| `thumbv8m.main-none-eabihf` | Cortex-M33 |
| `riscv32imc-unknown-none-elf` | ESP32-C3 class and other RISC-V parts |
| `xtensa-esp32-none-elf` | ESP32 (requires the Espressif fork toolchain) |

Project configuration:

```toml
# .cargo/config.toml
[build]
target = "thumbv7em-none-eabihf"

[target.thumbv7em-none-eabihf]
runner = "probe-rs run --chip STM32F411RETx"
rustflags = ["-C", "link-arg=-Tlink.x"]
```

```toml
# Cargo.toml (excerpt)
[dependencies]
cortex-m = "0.7"
cortex-m-rt = "0.7"
embedded-hal = "1"
panic-halt = "0.2"
defmt = "0.3"
defmt-rtt = "0.4"
panic-probe = { version = "0.3", features = ["print-defmt"] }

[profile.release]
opt-level = "s"        # optimize for size; "3" for speed
lto = true
codegen-units = 1
debug = true           # debug info does not go to flash
panic = "abort"        # smaller binaries; no unwinding
```

Versions above are illustrative; check crates.io for current releases and compatibility between HAL and runtime crates.

```bash
cargo build --release
cargo run --release          # flashes and runs through the configured runner
cargo size --release -- -A   # section sizes (flash and RAM usage)
```

Linker script (`memory.x`) describes the chip's memory map:

```plaintext
MEMORY
{
  FLASH : ORIGIN = 0x08000000, LENGTH = 512K
  RAM   : ORIGIN = 0x20000000, LENGTH = 128K
}
```

### The Embedded Rust Software Stack

```plaintext
+-------------------------------------------------------------+
| Application: control logic, state machines, protocols       |
+-------------------------------------------------------------+
| Drivers: platform-agnostic crates (IMU, display, radio)     |
|          written against embedded-hal traits                |
+-------------------------------------------------------------+
| HAL (Hardware Abstraction Layer): stm32f4xx-hal, rp2040-hal |
|          implements embedded-hal traits for a chip family   |
+-------------------------------------------------------------+
| PAC (Peripheral Access Crate): generated from SVD files     |
|          register-level, type-safe access                   |
+-------------------------------------------------------------+
| Runtime and core: cortex-m, cortex-m-rt, riscv-rt           |
+-------------------------------------------------------------+
| Hardware registers and peripherals                          |
+-------------------------------------------------------------+
```

- **PAC**: auto-generated by `svd2rust` from a vendor SVD (register description) file. Each register field is a typed accessor.
- **HAL**: idiomatic, safer drivers for GPIO, timers, UART, SPI, I2C, ADC, and others.
- **`embedded-hal` traits**: a common interface (`OutputPin`, `SpiBus`, `I2c`, `DelayNs`) that lets a driver crate work on any chip whose HAL implements the traits.
- **Board support crates (BSPs)**: pin and peripheral setup for specific development boards.

#### Accessing Peripherals

The PAC hands out each peripheral exactly once through `take()`, which enforces singleton ownership:

```rust
let dp = stm32f4xx_hal::pac::Peripherals::take().unwrap(); // second call would return None
let cp = cortex_m::Peripherals::take().unwrap();
```

The `Peripherals` struct is a set of owned, non-copyable values. Passing one to a driver moves it, so two drivers cannot both control the same peripheral.

### Worked Example: Blinking an LED and Reading a Button

The example uses the `embedded-hal` traits generically, so the logic is independent of the chip.

```rust
#![no_std]
#![no_main]

use cortex_m_rt::entry;
use embedded_hal::delay::DelayNs;
use embedded_hal::digital::{InputPin, OutputPin};
use panic_halt as _;

/// Blink faster while the button is held. Works with any HAL implementing embedded-hal.
fn run<L, B, D>(mut led: L, mut button: B, mut delay: D) -> !
where
    L: OutputPin,
    B: InputPin,
    D: DelayNs,
{
    loop {
        let fast = button.is_low().unwrap_or(false); // active-low button; treat errors as "not pressed"
        let half_period_ms = if fast { 100 } else { 500 };
        let _ = led.set_high();
        delay.delay_ms(half_period_ms);
        let _ = led.set_low();
        delay.delay_ms(half_period_ms);
    }
}

#[entry]
fn main() -> ! {
    // Chip-specific initialization (pseudocode: exact calls depend on your HAL)
    // let (led, button, delay) = board::init();
    // run(led, button, delay)
    loop {}
}
```

Swapping the board changes only the initialization code; `run` stays unchanged, and it can be unit-tested on a host machine with mock pins.

### Type-State Programming

Ownership lets the compiler enforce hardware protocols. A pin or peripheral is represented by a type whose parameters encode its current mode; transitions consume the old value and produce the new one.

```rust
use core::marker::PhantomData;

pub struct Input;
pub struct Output;

pub struct Pin<MODE> {
    number: u8,
    _mode: PhantomData<MODE>,
}

impl Pin<Input> {
    pub fn into_output(self) -> Pin<Output> {
        // write mode register here
        Pin { number: self.number, _mode: PhantomData }
    }
    pub fn is_high(&self) -> bool {
        // read input register
        false
    }
}

impl Pin<Output> {
    pub fn set_high(&mut self) { /* write output register */ }
    pub fn set_low(&mut self) { /* write output register */ }
}

// pin.set_high() on a Pin<Input> is a compile error
```

`PhantomData<MODE>` occupies zero bytes, so these guarantees have no runtime cost.

### Concurrency: Interrupts, Critical Sections, and Shared State

The main loop and interrupt handlers run concurrently. In safe Rust, a mutable `static` cannot be touched freely; shared data must be wrapped so access is provably safe.

```rust
use core::cell::RefCell;
use cortex_m::interrupt::{self, Mutex};

static LATEST_ADC: Mutex<RefCell<u16>> = Mutex::new(RefCell::new(0));

// In the interrupt handler:
fn on_adc_done(value: u16) {
    interrupt::free(|cs| {
        *LATEST_ADC.borrow(cs).borrow_mut() = value;
    });
}

// In the main loop:
fn read_adc() -> u16 {
    interrupt::free(|cs| *LATEST_ADC.borrow(cs).borrow())
}
```

`interrupt::free` disables interrupts for the duration of the closure, so keep critical sections short; long sections raise interrupt latency and can break timing.

Alternatives:

| Mechanism | Use case |
| --- | --- |
| Atomics (`AtomicU32`, `AtomicBool`) | Flags and counters shared with ISRs (no lock needed) |
| Critical-section crates (`critical-section`) | Portable locking across chips and multicore |
| Lock-free queues (`heapless::spsc::Queue`) | Single-producer/single-consumer data from ISR to main |
| RTIC resources | Compile-time-checked shared resources with priority-based scheduling |
| Embassy channels/signals | Message passing between async tasks |

Atomic ordering is subtle: `Ordering::Relaxed` is enough for independent counters; use `Acquire`/`Release` when publishing data guarded by a flag. Not every core supports every atomic width or read-modify-write operation (for example Cortex-M0 lacks native compare-and-swap); check the target's capabilities.

### Fixed-Capacity Collections and Memory Strategy

Without a heap, use collections whose capacity is fixed at compile time:

```rust
use heapless::{Vec, String, spsc::Queue};

let mut waypoints: Vec<(i32, i32), 16> = Vec::new();        // at most 16 elements
waypoints.push((100, 250)).ok();                            // returns Err(item) when full

let mut msg: String<64> = String::new();
use core::fmt::Write;
write!(msg, "rpm={}", 1200).ok();

static mut Q: Queue<u16, 8> = Queue::new();                 // wrap safely via split() in real code
```

Memory guidelines for control firmware:

- Prefer static or stack allocation; bound every buffer.
- If a heap is needed, allocate during initialization and avoid allocating in the control loop, since allocator time and fragmentation are hard to bound.
- Use `cargo size`, linker map files, and tools such as `flip-link` (stack overflow protection by moving the stack below static data) to track and protect RAM.
- Prefer `f32` on cores with a single-precision FPU; `f64` may be emulated in software and be much slower. Consider fixed-point crates (`fixed`) on cores without an FPU.

### Async Embedded Rust with Embassy

Embassy provides an `async`/`await` executor for microcontrollers that compiles tasks to state machines without a heap or an RTOS.

```rust
#![no_std]
#![no_main]

use embassy_executor::Spawner;
use embassy_time::{Duration, Timer};
use {defmt_rtt as _, panic_probe as _};

#[embassy_executor::task]
async fn blink(mut led: /* Output pin type from your HAL */ impl embedded_hal::digital::OutputPin + 'static) {
    loop {
        let _ = led.set_high();
        Timer::after(Duration::from_millis(250)).await;
        let _ = led.set_low();
        Timer::after(Duration::from_millis(250)).await;
    }
}

#[embassy_executor::main]
async fn main(spawner: Spawner) {
    // let p = embassy_stm32::init(Default::default());
    // let led = Output::new(p.PA5, Level::Low, Speed::Low);
    // spawner.spawn(blink(led)).unwrap();
}
```

While a task awaits, the executor runs other tasks or puts the core to sleep, which reduces power consumption. Tasks are cooperative: a task that computes for a long time without awaiting delays every other task in the same executor priority, so long computations need to be split or placed on a separate interrupt-priority executor.

### Real-Time Scheduling with RTIC

RTIC (Real-Time Interrupt-driven Concurrency) maps tasks to hardware interrupt priorities and statically verifies resource sharing, giving deadlock-free, stack-sharing scheduling based on the Stack Resource Policy.

```rust
#[rtic::app(device = stm32f4xx_hal::pac, dispatchers = [EXTI0])]
mod app {
    #[shared]
    struct Shared { setpoint: i32 }

    #[local]
    struct Local { counter: u32 }

    #[init]
    fn init(_cx: init::Context) -> (Shared, Local) {
        control_loop::spawn().ok();
        (Shared { setpoint: 0 }, Local { counter: 0 })
    }

    #[task(shared = [setpoint], local = [counter], priority = 2)]
    async fn control_loop(mut cx: control_loop::Context) {
        loop {
            cx.shared.setpoint.lock(|sp| *sp += 1);   // locking follows priority ceilings
            *cx.local.counter += 1;
            // await a periodic delay from the chosen monotonic timer here
        }
    }
}
```

The macro syntax and features differ across RTIC major versions; consult the book for your version.

| Approach | Model | Best for |
| --- | --- | --- |
| Superloop + interrupts | Manual | Very small firmware |
| RTIC | Priority-preemptive, static analysis | Hard timing deadlines, statically verifiable schedules |
| Embassy | Cooperative async, optional multiple executors | Many I/O-bound tasks, power efficiency |
| RTOS (Zephyr, FreeRTOS, RTEMS, Hubris) with Rust bindings or native Rust | Threads | Larger systems, existing RTOS ecosystems |

### Communication Peripherals

Bus drivers use `embedded-hal` traits; drivers are generic over the bus so the same crate works across chips.

```rust
use embedded_hal::i2c::I2c;

const IMU_ADDR: u8 = 0x68;
const WHO_AM_I: u8 = 0x75;
const ACCEL_XOUT_H: u8 = 0x3B;

pub struct Imu<I2C> {
    i2c: I2C,
}

impl<I2C: I2c> Imu<I2C> {
    pub fn new(i2c: I2C) -> Self {
        Self { i2c }
    }

    pub fn who_am_i(&mut self) -> Result<u8, I2C::Error> {
        let mut buf = [0u8; 1];
        self.i2c.write_read(IMU_ADDR, &[WHO_AM_I], &mut buf)?;
        Ok(buf[0])
    }

    /// Returns raw accelerometer counts (x, y, z).
    pub fn accel_raw(&mut self) -> Result<(i16, i16, i16), I2C::Error> {
        let mut b = [0u8; 6];
        self.i2c.write_read(IMU_ADDR, &[ACCEL_XOUT_H], &mut b)?;
        Ok((
            i16::from_be_bytes([b[0], b[1]]),
            i16::from_be_bytes([b[2], b[3]]),
            i16::from_be_bytes([b[4], b[5]]),
        ))
    }
}
```

The register addresses shown are illustrative of a typical IMU; use your device's datasheet. Because `Imu` is generic over `I2c`, a test can supply `embedded-hal-mock`'s mock I2C to verify byte sequences without hardware.

Protocol-heavy robotics work often uses:

- **CAN / CAN FD** (`embedded-can`, `bxcan`, `mcp2515` drivers) for motor controllers and vehicle networks.
- **UART / RS-485** with framing crates (`postcard`, `cobs`) for serial protocols.
- **SPI** for high-rate sensors and displays.
- **Ethernet/UDP** with `smoltcp` (a no-`std` TCP/IP stack), or `embassy-net`.
- **micro-ROS** and **Zenoh-pico** (C-based today, with Rust bindings/wrappers evolving) for ROS 2 integration from microcontrollers [ecosystem status varies].

### Serialization Without an Allocator

`serde` supports `no_std`, and `postcard` produces compact binary encodings suitable for links between a microcontroller and a host.

```rust
use serde::{Deserialize, Serialize};

#[derive(Serialize, Deserialize, Debug, PartialEq)]
struct Telemetry {
    seq: u32,
    rpm: u16,
    current_ma: u16,
}

fn encode(t: &Telemetry, buf: &mut [u8]) -> Result<usize, postcard::Error> {
    let used = postcard::to_slice(t, buf)?;
    Ok(used.len())
}
```

The same struct definition can be shared with the host-side program through a common crate, which removes an entire class of protocol-mismatch bugs.

### Control Algorithms in `no_std`

A fixed-point-friendly PID controller with anti-windup, using only `core`:

```rust
#[derive(Clone, Copy)]
pub struct Pid {
    pub kp: f32,
    pub ki: f32,
    pub kd: f32,
    pub out_min: f32,
    pub out_max: f32,
    integral: f32,
    prev_measurement: f32,
    primed: bool,
}

impl Pid {
    pub const fn new(kp: f32, ki: f32, kd: f32, out_min: f32, out_max: f32) -> Self {
        Self { kp, ki, kd, out_min, out_max, integral: 0.0, prev_measurement: 0.0, primed: false }
    }

    pub fn update(&mut self, setpoint: f32, measurement: f32, dt: f32) -> f32 {
        let error = setpoint - measurement;
        // Derivative on measurement avoids "derivative kick" when the setpoint changes
        let d = if self.primed { -(measurement - self.prev_measurement) / dt } else { 0.0 };
        self.prev_measurement = measurement;
        self.primed = true;

        let candidate = self.integral + error * dt;
        let unsat = self.kp * error + self.ki * candidate + self.kd * d;
        let out = unsat.clamp(self.out_min, self.out_max);

        // Conditional integration: only accumulate when not saturated (or when it helps unwind)
        if (out == unsat) || (error * unsat < 0.0) {
            self.integral = candidate;
        }
        out
    }
}
```

The control law is:

$$u_k = K_p e_k + K_i \sum_{j \le k} e_j \Delta t - K_d \frac{y_k - y_{k-1}}{\Delta t}$$

where $e_k = r_k - y_k$ and the derivative acts on the measurement $y$. Because `const fn new` runs at compile time, a `static` controller needs no runtime initialization. The discrete algorithm is a sketch; tuning, filtering, and sample-time jitter handling are application-specific.

### Testing and Debugging

#### Host-Based Testing

Keep logic in a portable library crate, gated so it builds for both host and target:

```rust
#![cfg_attr(not(test), no_std)]

pub fn saturate(x: i32, lo: i32, hi: i32) -> i32 {
    x.clamp(lo, hi)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn saturates_both_ends() {
        assert_eq!(saturate(500, -100, 100), 100);
        assert_eq!(saturate(-500, -100, 100), -100);
        assert_eq!(saturate(5, -100, 100), 5);
    }
}
```

```bash
cargo test                       # runs on the host
cargo test --target x86_64-unknown-linux-gnu   # explicit when .cargo/config sets a default embedded target
```

Miri (`cargo +nightly miri test`) can detect certain undefined behavior in `unsafe` code that runs on the host. Property-based testing (`proptest`) and fuzzing (`cargo-fuzz`) work well for protocol parsers.

#### On-Target Testing and Debugging

| Tool | Purpose |
| --- | --- |
| `probe-rs` | Flash, run, and debug over SWD/JTAG probes (also provides `cargo embed`/`cargo flash` workflows) |
| `defmt` + `defmt-rtt` | Compact, deferred formatting logs sent over RTT; format strings stay on the host, so logging is cheap in flash and CPU |
| `defmt-test` | Unit test harness running on the target |
| `gdb` / `probe-rs` DAP with VS Code | Breakpoints, register and memory inspection |
| `cargo-embed` | Flash + RTT + GDB server in one tool |
| `cargo-bloat`, `cargo-size` | Find code-size contributors |
| Logic analyzer / oscilloscope | Verify actual timing and bus behavior (software measurements alone do not show electrical reality) |
| Hardware-in-the-loop (HIL) rigs | Automated CI against real boards |

```rust
use defmt::{info, warn};

fn on_fault(code: u8) {
    warn!("fault code {=u8}", code);
    info!("entering safe state");
}
```

### Systems Programming Beyond Microcontrollers

On Linux-class hardware (single-board computers, industrial PCs), Rust's `std` is available and is used for:

- **Robot daemons and gateways** that bridge fieldbuses (EtherCAT, Modbus, CAN via SocketCAN) to network services.
- **CLI tools and configuration utilities** (`clap`, `serde`, `tracing`).
- **Async networking** (`tokio`, `async-std`, `smol`) for telemetry and command servers.
- **Device access** via `serialport`, `i2cdev`, `spidev`, `gpio-cdev`, `socketcan`, and `linux-embedded-hal` (which implements `embedded-hal` traits on Linux, letting the same sensor driver crates run on a Raspberry Pi).
- **Robotics frameworks**: ROS 2 client libraries in Rust (`rclrs`, `r2r`), and Rust-native frameworks such as Zenoh-based systems and Dora-rs [maturity varies; evaluate before adopting].
- **Real-time Linux**: with a PREEMPT_RT kernel, the `libc`/`nix` crates provide access to `sched_setscheduler`, `mlockall`, CPU affinity, and `clock_nanosleep`.

```rust
use nix::sys::mman::{mlockall, MlockAllFlags};
use nix::sched::{sched_setaffinity, CpuSet};
use nix::unistd::Pid;

fn prepare_realtime_thread() -> nix::Result<()> {
    mlockall(MlockAllFlags::MCL_CURRENT | MlockAllFlags::MCL_FUTURE)?; // avoid page faults
    let mut cpus = CpuSet::new();
    cpus.set(2)?;                                                     // pin to core 2
    sched_setaffinity(Pid::from_raw(0), &cpus)?;
    // set SCHED_FIFO priority via libc::sched_setscheduler (requires privileges)
    Ok(())
}
```

A real-time loop then pre-allocates all buffers, avoids locking non-real-time-safe primitives, and uses absolute-time sleeps (`clock_nanosleep` with `TIMER_ABSTIME`) to prevent drift. Achievable jitter depends on kernel configuration, hardware, and system load and must be measured (for example with `cyclictest`).

### FFI: Interfacing With C Libraries and Vendors' SDKs

Most vendor HALs and drivers are C libraries. Rust interoperates through the C ABI.

```rust
// Calling C from Rust
extern "C" {
    fn vendor_spi_transfer(tx: *const u8, rx: *mut u8, len: usize) -> i32;
}

pub fn spi_transfer(tx: &[u8], rx: &mut [u8]) -> Result<(), i32> {
    assert_eq!(tx.len(), rx.len());
    // SAFETY: both slices are valid for `len` bytes and do not overlap because
    // `rx` is uniquely borrowed; the vendor function does not retain the pointers.
    let rc = unsafe { vendor_spi_transfer(tx.as_ptr(), rx.as_mut_ptr(), tx.len()) };
    if rc == 0 { Ok(()) } else { Err(rc) }
}
```

```rust
// Exposing Rust to C
#[no_mangle]
pub extern "C" fn controller_step(setpoint: f32, measurement: f32) -> f32 {
    setpoint - measurement
}
```

Tools: `bindgen` generates Rust declarations from C headers; `cbindgen` generates C headers from Rust; `cc` and `cmake` crates compile C sources from `build.rs`. The pattern is to wrap `unsafe` calls in a small module that exposes a safe API, documents its invariants with `// SAFETY:` comments, and is covered by tests.

### `unsafe` Rust and Volatile Register Access

Direct register access requires volatile operations so the compiler does not reorder or remove them.

```rust
use core::ptr::{read_volatile, write_volatile};

const GPIOA_ODR: *mut u32 = 0x4002_0014 as *mut u32; // illustrative address

pub fn set_pin_5(high: bool) {
    // SAFETY: GPIOA_ODR is a valid, aligned memory-mapped register on this target,
    // and no other code performs a conflicting read-modify-write outside a critical section.
    unsafe {
        let v = read_volatile(GPIOA_ODR);
        let new = if high { v | (1 << 5) } else { v & !(1 << 5) };
        write_volatile(GPIOA_ODR, new);
    }
}
```

In practice, prefer the PAC/HAL, which wraps this pattern with generated, type-checked accessors. `unsafe` does not disable the borrow checker; it only permits a small set of extra operations, and the programmer takes on the obligation to uphold Rust's invariants.

### Reliability and Safety Practices

**Key Points**

- **Choose a panic strategy deliberately.** `panic = "abort"` is common on firmware. Implement a panic handler that puts actuators into a safe state, logs a fault code, and resets or halts as the system safety analysis requires.
- **Use a hardware watchdog** and feed it only from code that proves the control loop is healthy. Rust's guarantees do not detect a logic deadlock or a stuck sensor.
- **Prefer `checked_*`/`saturating_*` arithmetic** on values that reach actuators, and validate ranges at trust boundaries (bus input, configuration).
- **Model states as enums**, not booleans and magic numbers, and match exhaustively.
- **Bound everything**: buffer sizes, queue depths, loop iterations, and lock hold times.
- **Isolate `unsafe`** in small modules with documented invariants; run `cargo clippy` and consider `#![forbid(unsafe_code)]` for application crates that should have none.
- **Pin toolchain and dependency versions** (`rust-toolchain.toml`, `Cargo.lock`) and vet dependencies (`cargo-audit`, `cargo-deny`, `cargo-vet`).
- **Measure timing on hardware** (cycle counters such as the Cortex-M DWT, scope traces) rather than assuming behavior from source code.
- **For certified domains** (IEC 61508, ISO 26262, DO-178C, IEC 62304), check the availability of qualified compilers and applicable coding guidelines from your vendor or standards body; this landscape is evolving [verify current status].

```toml
# rust-toolchain.toml
[toolchain]
channel = "1.80.0"          # illustrative; pin the version you have validated
targets = ["thumbv7em-none-eabihf"]
components = ["clippy", "rustfmt", "llvm-tools"]
```

```rust
#![forbid(unsafe_code)]   // for application-level crates that should contain no unsafe
```

### Optimization and Footprint

| Technique | Effect | Caveat |
| --- | --- | --- |
| `opt-level = "s"` / `"z"` | Smaller binary | May be slower than `"3"` |
| `lto = true`, `codegen-units = 1` | Better inlining, smaller output | Longer builds |
| `panic = "abort"` | Removes unwinding machinery | No `catch_unwind` |
| Avoid `core::fmt` in hot/size-critical paths | Formatting machinery is large | Use `defmt` for logs |
| Avoid `f64` on FPU-less or single-precision cores | Avoids software floating-point | Reduced precision |
| Prefer iterators with bounds known at compile time | Elides bounds checks | Verify in disassembly if critical |
| `#[inline]` / `#[inline(never)]` | Tune code size and speed | Measure; compilers usually decide well |
| `cargo bloat --release --crates` | Shows which crates take flash | Requires debug info |
| `build-std` (nightly) | Recompile `core` with your flags | Nightly-only feature |

```bash
cargo size --release -- -A
cargo bloat --release -n 15
cargo objdump --release -- -d | less   # inspect generated assembly
```

### Development Workflow

```mermaid
flowchart LR
    A[Write portable logic crate, no_std] --> B[Unit and property tests on host]
    B --> C[Add HAL bindings for target board]
    C --> D[Build with cargo build --release]
    D --> E[Flash and debug with probe-rs]
    E --> F[Log with defmt over RTT]
    F --> G{Timing and behavior OK?}
    G -->|no| A
    G -->|yes| H[Hardware-in-the-loop CI]
    H --> I[Static checks: clippy, audit, deny]
    I --> J[Release image with pinned toolchain]
```

Recommended repository layout for a robot with firmware plus host software:

```plaintext
robot/
├── Cargo.toml                 # workspace
├── rust-toolchain.toml
├── crates/
│   ├── protocol/              # shared no_std message types (serde + postcard)
│   ├── control/               # no_std control algorithms (host-testable)
│   ├── drivers/               # embedded-hal based sensor/actuator drivers
│   ├── firmware-motor/        # binary crate for the motor board (thumbv7em)
│   └── host-tool/             # std binary: calibration and telemetry viewer
└── .cargo/config.toml
```

### Ecosystem Map

| Area | Crates and projects (non-exhaustive) |
| --- | --- |
| Core runtime | `cortex-m`, `cortex-m-rt`, `riscv`, `riscv-rt` |
| Hardware abstraction | `embedded-hal`, `embedded-hal-async`, `embedded-io`, `embedded-can` |
| HALs / PACs | `stm32*-hal`, `embassy-stm32`, `rp2040-hal`, `embassy-rp`, `nrf-hal`, `embassy-nrf`, `esp-hal`, `atsamd-hal` |
| Schedulers | `rtic`, `embassy-executor`, Hubris, Tock, Zephyr Rust support |
| Data structures | `heapless`, `arrayvec`, `tinyvec`, `fixed`, `micromath`, `nalgebra` (no_std features), `libm` |
| Serialization | `serde`, `postcard`, `bincode`, `cobs`, `zerocopy`, `bytemuck` |
| Networking | `smoltcp`, `embassy-net`, `minimq` (MQTT), `coap-lite` |
| Logging/debug | `defmt`, `defmt-rtt`, `probe-rs`, `rtt-target`, `panic-probe` |
| Testing | `embedded-hal-mock`, `defmt-test`, `proptest`, `mockall` (host) |
| Linux systems | `tokio`, `nix`, `libc`, `socketcan`, `serialport`, `linux-embedded-hal`, `tracing` |

Availability, maintenance status, and APIs of these projects change over time; check each crate's repository before depending on it.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Debug builds on the target | Very slow, large binaries; timing differs from release | Use `--release` (with `debug = true` if needed) for timing-sensitive tests |
| Arithmetic overflow differing between debug (panic) and release (wrap) | Behavior changes between builds | Use explicit `wrapping_`, `checked_`, or `saturating_` operations |
| Long critical sections | Missed interrupts, jitter | Keep them minimal; use atomics or lock-free queues |
| Blocking inside an async task | Stalls all tasks on that executor | Await or offload; use a higher-priority executor for time-critical work |
| Heap allocation in the control loop | Non-deterministic latency, fragmentation | Pre-allocate; use `heapless` |
| Holding a `RefCell` borrow across an interrupt boundary | Runtime panic | Use critical-section `Mutex` semantics consistently |
| Mismatched HAL/`embedded-hal` major versions | Trait bounds not satisfied | Align versions across the dependency tree |
| Missing or wrong `memory.x` | Link errors or runtime faults | Verify addresses and sizes against the datasheet |
| Unhandled `Result` from peripheral calls (`let _ = ...`) | Silent bus failures | Propagate or record errors; escalate to a safe state |
| Assuming memory safety equals functional safety | Logic faults reach actuators | Add watchdogs, plausibility checks, redundancy, and independent safety hardware |
| `static mut` misuse | Undefined behavior on concurrent access | Use `Mutex`, atomics, or `StaticCell`/`ConstStaticCell` patterns |
| Unpinned toolchain | Build results change between machines | Use `rust-toolchain.toml` and `Cargo.lock` |

### Migration Strategy From C/C++ Firmware

1. **Start at the edges**: write new, self-contained components (protocol parsers, filters, CRC/framing, state machines) in Rust and call them from C through a stable `extern "C"` interface.
2. **Keep the vendor HAL** initially; wrap it with safe Rust abstractions via `bindgen`.
3. **Share tests**: run the same input vectors against both implementations to verify equivalence.
4. **Adopt Rust-native HALs and a scheduler** (Embassy or RTIC) when a whole board is ready for a rewrite.
5. **Track binary size and timing** at each step to confirm that the change meets flash, RAM, and deadline budgets.
6. **Train the team on ownership** using small, well-reviewed modules; expect friction until the borrow checker's model becomes intuitive.

### Conclusion

Rust brings compile-time guarantees to the layers of robot software where mistakes are most expensive: interrupt handlers, drivers, communication stacks, and control loops. The `no_std` ecosystem, `embedded-hal` traits, type-state APIs, and schedulers such as RTIC and Embassy allow firmware that is portable across chips, testable on a host, and structured so that invalid hardware usage fails at compile time instead of on the robot. On larger Linux-class systems, the same language provides fast, memory-safe daemons and tools with strong async and FFI support. The language does not by itself provide real-time determinism or functional safety; those still depend on architecture, measurement, watchdogs, and appropriate certification processes. Toolchain versions, crate APIs, and chip support evolve quickly, so validate choices against current documentation and pin what you ship.

**Related Topics**

- Rust ownership, borrowing, and lifetimes as the foundation for hardware-safe APIs
- `embedded-hal` 1.0 traits and writing portable sensor drivers
- Embassy in depth: executors, drivers, and low-power design
- RTIC scheduling theory: Stack Resource Policy and priority ceilings
- Bootloaders, OTA updates, and secure boot in Rust (`embassy-boot`, `mcuboot`)
- Rust on Linux robotics stacks: `rclrs`, Zenoh, and real-time (PREEMPT_RT) tuning
- CAN, CANopen, and EtherCAT in Rust
- Formal verification and static analysis for Rust (Kani, Prusti, Creusot, MIRAI)
- Safety-critical Rust: coding guidelines, qualified toolchains, and certification
- WebAssembly and Rust for sandboxed robot plugins