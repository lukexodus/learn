## Async Rust and Safe Concurrency


### Overview

Robots are concurrent systems by nature: sensors stream data at different rates, controllers run periodic loops, planners compute in the background, and network links carry commands and telemetry. Rust offers two complementary models for handling this concurrency safely:

- **Thread-based concurrency** (`std::thread`, channels, `Mutex`, atomics): preemptive OS threads, suited to CPU-bound work and blocking APIs.
- **Async/await concurrency** (`Future`, executors such as Tokio and Embassy): cooperative tasks multiplexed onto a small number of threads (or a single core on a microcontroller), suited to many I/O-bound activities.

Both models are protected by the same compile-time machinery: **ownership**, **borrowing**, and the **`Send`** and **`Sync`** marker traits. In safe Rust, a data race (two threads accessing the same memory concurrently with at least one write and no synchronization) is a compile error, not a runtime hazard.

**Key Points**

- Safe Rust prevents data races at compile time; it does **not** prevent deadlocks, livelocks, starvation, priority inversion, or logic-level race conditions.
- `Send` means a value can be transferred to another thread; `Sync` means a shared reference `&T` can be used from multiple threads.
- A `Future` does nothing until it is polled; `.await` yields control to the executor at each suspension point.
- Async tasks are cooperative: a task that computes without awaiting blocks other tasks on the same executor thread.
- Async does not by itself provide real-time guarantees; timing determinism must be designed and measured.
- Crate APIs (Tokio, async-std, Embassy) and compiler features (for example async traits and `async` closures) evolve between releases; verify against the documentation of your toolchain and dependency versions.

### Concurrency Fundamentals in Rust

#### Threads and Ownership Transfer

```rust
use std::thread;

fn main() {
    let calibration = vec![1.0_f64, 1.02, 0.98];

    // `move` transfers ownership of `calibration` into the new thread
    let handle = thread::spawn(move || {
        let avg: f64 = calibration.iter().sum::<f64>() / calibration.len() as f64;
        avg
    });

    let avg = handle.join().expect("worker panicked");
    println!("average = {avg:.3}");
    // println!("{calibration:?}"); // compile error: value moved into the thread
}
```

`thread::spawn` requires the closure to be `Send + 'static`. It cannot capture a borrowed local because the thread might outlive the borrow.

#### Scoped Threads

`std::thread::scope` allows threads to borrow locals because the scope joins them before returning:

```rust
fn main() {
    let mut joints = [0.0_f64; 6];
    let (left, right) = joints.split_at_mut(3);

    std::thread::scope(|s| {
        s.spawn(|| left.iter_mut().for_each(|j| *j += 1.0));
        s.spawn(|| right.iter_mut().for_each(|j| *j += 2.0));
    });

    println!("{joints:?}");
}
```

The two mutable slices are disjoint, so the borrow checker accepts simultaneous mutation.

#### The `Send` and `Sync` Marker Traits

| Type | `Send` | `Sync` | Note |
| --- | --- | --- | --- |
| `i32`, `f64`, `bool` | Yes | Yes | Primitives |
| `Vec<T>`, `String` | If `T: Send` | If `T: Sync` | Owned collections |
| `Rc<T>` | No | No | Non-atomic reference count |
| `Arc<T>` | If `T: Send + Sync` | If `T: Send + Sync` | Atomic reference count |
| `Cell<T>`, `RefCell<T>` | If `T: Send` | No | Unsynchronized interior mutability |
| `Mutex<T>` | If `T: Send` | If `T: Send` | Lock provides synchronization |
| `MutexGuard<'_, T>` | No | If `T: Sync` | Must be released on the acquiring thread |
| Raw pointers `*const T`, `*mut T` | No | No | Opt in with `unsafe impl` when justified |

`Send` and `Sync` are auto traits, derived structurally by the compiler. Implementing them manually with `unsafe impl` is a promise that the type upholds thread-safety invariants, and it is the most common place where an FFI wrapper around a hardware handle can go wrong.

#### Shared State: `Arc`, `Mutex`, `RwLock`

```rust
use std::sync::{Arc, Mutex, RwLock};
use std::thread;
use std::time::Duration;

#[derive(Default, Debug, Clone, Copy)]
struct Pose { x: f64, y: f64, theta: f64 }

fn main() {
    let pose = Arc::new(Mutex::new(Pose::default()));
    let limits = Arc::new(RwLock::new((0.0_f64, 2.0_f64))); // (min, max) speed

    let odom = {
        let pose = Arc::clone(&pose);
        thread::spawn(move || {
            for i in 0..5 {
                let mut p = pose.lock().unwrap();
                p.x += 0.1 * i as f64;
                drop(p); // release the lock before sleeping
                thread::sleep(Duration::from_millis(10));
            }
        })
    };

    let reader = {
        let pose = Arc::clone(&pose);
        let limits = Arc::clone(&limits);
        thread::spawn(move || {
            thread::sleep(Duration::from_millis(60));
            let snapshot = *pose.lock().unwrap();      // Pose is Copy: copy out, unlock
            let (lo, hi) = *limits.read().unwrap();
            println!("pose={snapshot:?} limits=({lo}, {hi})");
        })
    };

    odom.join().unwrap();
    reader.join().unwrap();
}
```

Guidelines:

- The data protected by a `Mutex` lives inside it, so it cannot be accessed without locking; this is enforced by the type system.
- Locks are released when the guard is dropped (RAII); copy out what you need and release early.
- **Lock poisoning:** if a thread panics while holding a `std::sync::Mutex`, later `lock()` calls return `Err`. Decide deliberately whether to recover (`into_inner`) or treat it as a fatal fault. The `parking_lot` crate's mutexes do not poison [behavior differs by crate and version].
- Acquire multiple locks in a consistent global order to avoid deadlock.

#### Atomics

For flags and counters, atomics avoid locking:

```rust
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::sync::Arc;

let estop = Arc::new(AtomicBool::new(false));
let frames = Arc::new(AtomicU64::new(0));

// producer
frames.fetch_add(1, Ordering::Relaxed);

// safety flag: publish with Release, observe with Acquire
estop.store(true, Ordering::Release);
if estop.load(Ordering::Acquire) { /* stop actuators */ }
```

`Relaxed` suffices for independent counters. Use `Release`/`Acquire` when the flag publishes other data, and `SeqCst` when a single total order is required and simplicity outweighs cost. Memory ordering is subtle; when in doubt, use a `Mutex`.

#### Message Passing with Channels

```rust
use std::sync::mpsc;
use std::thread;

enum Command { SetSpeed(f32), Stop, Shutdown }

fn main() {
    let (tx, rx) = mpsc::channel::<Command>();

    let actuator = thread::spawn(move || {
        for cmd in rx {                    // loop ends when all senders are dropped
            match cmd {
                Command::SetSpeed(v) => println!("speed {v}"),
                Command::Stop => println!("stop"),
                Command::Shutdown => break,
            }
        }
    });

    tx.send(Command::SetSpeed(0.3)).unwrap();
    tx.send(Command::Stop).unwrap();
    tx.send(Command::Shutdown).unwrap();
    actuator.join().unwrap();
}
```

Sending a value moves ownership to the receiver, so the sender can no longer touch it. Channels make ownership handoff the default synchronization mechanism ("share memory by communicating"). `std::sync::mpsc` is multi-producer, single-consumer; crates such as `crossbeam-channel` and `flume` add multi-consumer and select support.

### Async Rust: Core Model

#### Futures and `async`/`await`

An `async fn` returns a value implementing `Future`. The compiler transforms the body into a state machine that stores its local variables across `.await` points. Nothing runs until the future is polled by an executor.

```rust
use std::future::Future;
use std::pin::Pin;
use std::task::{Context, Poll};

pub trait FutureSketch {
    type Output;
    fn poll(self: Pin<&mut Self>, cx: &mut Context<'_>) -> Poll<Self::Output>;
}
// Poll::Ready(value) when finished; Poll::Pending after registering a waker
```

```mermaid
sequenceDiagram
    participant E as Executor
    participant T as Task (Future)
    participant R as Reactor / Timer / Interrupt
    E->>T: poll()
    T->>R: register waker, wait for I/O or timer
    T-->>E: Poll::Pending
    Note over E: Executor runs other tasks or sleeps
    R->>E: event ready, wake(task)
    E->>T: poll()
    T-->>E: Poll::Ready(value)
```

- **Waker**: a handle given to the future through `Context`; the event source calls it to tell the executor that the task is ready to be polled again.
- **Pin**: guarantees that a future's memory location does not change after its first poll, which matters because the state machine may contain references into itself.
- **Cancellation**: dropping a future cancels it at its current `.await` point; destructors run, but code after that point never executes.

#### Executors and Runtimes

Rust's standard library defines `Future` but provides no executor; you choose a runtime.

| Runtime | Environment | Characteristics |
| --- | --- | --- |
| Tokio | `std`, Linux/macOS/Windows | Multi-threaded work-stealing scheduler, timers, TCP/UDP, process, signals, sync primitives; the most widely used |
| async-std / smol | `std` | Lighter alternatives, API-compatible styles |
| Embassy | `no_std` microcontrollers | Static task allocation, no heap required, interrupt-driven wakeups, power-aware sleep |
| RTIC v2 | `no_std` Cortex-M and others | Async tasks scheduled by hardware interrupt priorities |
| `futures` crate | any | Utility combinators (`join!`, `select!`, streams) |

Library code should avoid depending on a specific runtime when possible, using `core::future::Future` and `futures` traits, so it can run under Tokio on a Linux gateway and under Embassy on a microcontroller.

### Tokio Essentials

```toml
# Cargo.toml (versions illustrative; check current releases)
[dependencies]
tokio = { version = "1", features = ["rt-multi-thread", "macros", "time", "sync", "signal", "net"] }
tokio-util = "0.7"
futures = "0.3"
tracing = "0.1"
```

#### Tasks

```rust
use std::time::Duration;
use tokio::time::sleep;

async fn read_lidar() -> f32 {
    sleep(Duration::from_millis(50)).await; // simulated I/O
    1.25
}

#[tokio::main]
async fn main() {
    let handle = tokio::spawn(async {
        read_lidar().await
    });
    let distance = handle.await.expect("task panicked");
    println!("nearest: {distance} m");
}
```

`tokio::spawn` requires the future to be `Send + 'static` on the multi-threaded runtime, mirroring `thread::spawn`. A `JoinHandle` returns `Err(JoinError)` if the task panicked or was cancelled.

#### Concurrency Combinators

```rust
use tokio::time::{sleep, timeout, Duration};

async fn get_imu() -> u32 { sleep(Duration::from_millis(10)).await; 1 }
async fn get_gps() -> u32 { sleep(Duration::from_millis(30)).await; 2 }

#[tokio::main]
async fn main() {
    // Run concurrently, wait for both
    let (imu, gps) = tokio::join!(get_imu(), get_gps());
    println!("{imu} {gps}");

    // Wait for whichever finishes first; the losing future is dropped (cancelled)
    tokio::select! {
        v = get_imu() => println!("imu first: {v}"),
        v = get_gps() => println!("gps first: {v}"),
    }

    // Deadline for a single operation
    match timeout(Duration::from_millis(20), get_gps()).await {
        Ok(v) => println!("gps {v}"),
        Err(_) => eprintln!("gps timed out"),
    }
}
```

`join!` runs its futures concurrently within one task (no parallelism across threads); use `tokio::spawn` for parallel execution on multiple worker threads.

#### Async Channels and Synchronization

| Primitive | Pattern | Typical robotics use |
| --- | --- | --- |
| `mpsc` | Many producers, one consumer, bounded queue with backpressure | Command queue to an actuator task |
| `oneshot` | Single value, single use | Reply to a request (service-call style) |
| `broadcast` | Many consumers each receive every message | Fan out telemetry or a shutdown notice |
| `watch` | Latest value only, many readers | Current pose, configuration, latest sensor state |
| `Notify` | Wake one or all waiters | Event signaling |
| `Semaphore` | Bounded concurrency | Limit concurrent bus transactions |
| `tokio::sync::Mutex` | Async-aware mutex | Hold a lock across an `.await` |

```rust
use tokio::sync::{mpsc, oneshot, watch};

#[derive(Debug)]
enum ArmCmd {
    MoveTo { angle_deg: f32, reply: oneshot::Sender<Result<(), String>> },
    Stop,
}

async fn arm_task(mut rx: mpsc::Receiver<ArmCmd>, pose_tx: watch::Sender<f32>) {
    let mut angle = 0.0_f32;
    while let Some(cmd) = rx.recv().await {
        match cmd {
            ArmCmd::MoveTo { angle_deg, reply } => {
                if !(-90.0..=90.0).contains(&angle_deg) {
                    let _ = reply.send(Err("out of range".into()));
                    continue;
                }
                angle = angle_deg;
                let _ = pose_tx.send(angle);       // publish latest value
                let _ = reply.send(Ok(()));
            }
            ArmCmd::Stop => break,
        }
    }
}

#[tokio::main]
async fn main() {
    let (tx, rx) = mpsc::channel(8);               // bounded: backpressure
    let (pose_tx, pose_rx) = watch::channel(0.0_f32);
    let worker = tokio::spawn(arm_task(rx, pose_tx));

    let (reply_tx, reply_rx) = oneshot::channel();
    tx.send(ArmCmd::MoveTo { angle_deg: 45.0, reply: reply_tx }).await.unwrap();
    println!("reply: {:?}", reply_rx.await.unwrap());
    println!("latest pose: {}", *pose_rx.borrow());

    tx.send(ArmCmd::Stop).await.unwrap();
    worker.await.unwrap();
}
```

This is the **actor pattern**: one task owns the hardware handle exclusively and other tasks talk to it through messages. Exclusive ownership removes the need for locks around the device and keeps hardware access serialized by construction.

### The Central Async Hazards

#### 1. Blocking the Executor

```rust
// BAD: blocks a worker thread; other tasks on that thread starve
async fn bad() {
    std::thread::sleep(std::time::Duration::from_secs(1));
    let _ = std::fs::read_to_string("/etc/hostname");
}

// GOOD: async-aware sleep; blocking work isolated
async fn good() {
    tokio::time::sleep(std::time::Duration::from_secs(1)).await;
    let result = tokio::task::spawn_blocking(|| {
        // CPU-heavy or blocking-API work (SLAM step, serial driver, file IO)
        42
    })
    .await
    .unwrap();
    println!("{result}");
}
```

Any code path between two `.await` points that takes a long time delays all other tasks on that worker thread. Use `spawn_blocking` (a separate pool) or a dedicated OS thread for CPU-bound or blocking work, and consider a separate runtime or thread pinned to a core for time-critical loops.

#### 2. Holding a `std::sync::MutexGuard` Across `.await`

```rust
use std::sync::Mutex;

async fn bad(shared: &Mutex<Vec<f32>>) {
    let mut guard = shared.lock().unwrap();
    guard.push(1.0);
    tokio::time::sleep(std::time::Duration::from_millis(10)).await; // guard held here
    guard.push(2.0);
}
```

On the multi-threaded runtime, the compiler rejects spawning this future because `MutexGuard` is not `Send`. Even when it compiles (single-threaded runtime), holding a blocking lock across a suspension point can deadlock other tasks. Remedies:

- Limit the guard's scope so it is dropped before the `.await`.
- Use `tokio::sync::Mutex` when the lock must span an `.await`.
- Restructure into an actor that owns the data.

```rust
async fn good(shared: &std::sync::Mutex<Vec<f32>>) {
    {
        let mut guard = shared.lock().unwrap();
        guard.push(1.0);
    } // guard dropped before awaiting
    tokio::time::sleep(std::time::Duration::from_millis(10)).await;
    shared.lock().unwrap().push(2.0);
}
```

#### 3. Cancellation Safety

When `select!` completes one branch, the other futures are dropped mid-flight. If a dropped future had already consumed part of an input (for example, read half a message into an internal buffer), that data can be lost.

```rust
// Cancellation-unsafe shape: reads part of a frame, then may be dropped by select!
async fn read_frame_unsafe(port: &mut Port) -> Frame {
    let header = port.read_exact(4).await;      // if cancelled after this line, header is lost
    let body = port.read_exact(header.len()).await;
    Frame { header, body }
}
```

Mitigations:

- Keep partial state in a struct that outlives the future (a reusable frame decoder with its own buffer).
- Use APIs documented as cancellation safe (for example `mpsc::Receiver::recv`), and check the documentation of each method used inside `select!`.
- Create the long-lived future once and poll it by mutable reference (`&mut fut`) across loop iterations instead of recreating it.

#### 4. Unbounded Queues and Backpressure

An unbounded channel between a fast sensor and a slow consumer grows without limit until memory is exhausted. Prefer **bounded** channels and decide on a policy when full: block the producer, drop the oldest, drop the newest, or keep only the latest (`watch`). For sensor streams, "latest value wins" is usually the correct semantic.

#### 5. Deadlocks and Priority Inversion

Safe Rust does not detect lock-order cycles. Rules of thumb: keep lock scopes tiny, never call unknown code while holding a lock, acquire locks in a fixed order, and prefer message passing. Under an RTOS or PREEMPT_RT kernel, a low-priority thread holding a lock needed by a high-priority thread causes priority inversion; use priority-inheritance mutexes (via platform APIs) or eliminate the shared lock.

#### 6. Forgotten Tasks and Shutdown

Detached tasks keep running unless they are told to stop. Use structured shutdown:

```rust
use tokio::signal;
use tokio::sync::broadcast;
use tokio::task::JoinSet;
use tokio::time::{interval, Duration};

async fn sensor_loop(name: &'static str, mut shutdown: broadcast::Receiver<()>) {
    let mut tick = interval(Duration::from_millis(100));
    loop {
        tokio::select! {
            _ = tick.tick() => println!("{name}: sample"),
            _ = shutdown.recv() => {
                println!("{name}: shutting down, disabling hardware");
                break;
            }
        }
    }
}

#[tokio::main]
async fn main() {
    let (stop_tx, _) = broadcast::channel::<()>(1);
    let mut tasks = JoinSet::new();
    tasks.spawn(sensor_loop("imu", stop_tx.subscribe()));
    tasks.spawn(sensor_loop("lidar", stop_tx.subscribe()));

    signal::ctrl_c().await.expect("signal handler");
    let _ = stop_tx.send(());                       // ask everyone to stop
    while let Some(res) = tasks.join_next().await { // wait for clean exit
        if let Err(e) = res { eprintln!("task failed: {e}"); }
    }
}
```

`tokio_util::sync::CancellationToken` is a popular alternative to the broadcast channel for cooperative cancellation, and `JoinSet` tracks a group of tasks and aborts them on drop.

### Periodic Loops and Timing

```rust
use tokio::time::{interval, Duration, MissedTickBehavior};

async fn control_loop() {
    let mut tick = interval(Duration::from_millis(10));       // 100 Hz target
    tick.set_missed_tick_behavior(MissedTickBehavior::Skip);  // do not burst to catch up

    let mut last = tokio::time::Instant::now();
    loop {
        tick.tick().await;
        let now = tokio::time::Instant::now();
        let dt = (now - last).as_secs_f32();                  // use measured dt, not the nominal period
        last = now;
        // read sensors, compute control output using dt, write actuators
        let _ = dt;
    }
}
```

`interval` corrects for drift by scheduling against absolute deadlines, but the achieved jitter depends on OS scheduling, runtime load, and timer resolution. Jitter must be measured on the target system (histograms of `dt`, worst-case latency). A general-purpose Tokio runtime running on a non-real-time kernel is appropriate for soft real-time supervision; hard-deadline loops belong on a dedicated real-time thread or microcontroller.

### Pinning a Real-Time Loop to a Dedicated Thread

A common architecture keeps the time-critical control loop on a dedicated OS thread and connects it to the async world through lock-free or bounded channels:

```rust
use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::Arc;
use std::thread;
use std::time::{Duration, Instant};

fn spawn_control_thread(
    running: Arc<AtomicBool>,
    cmd_rx: std::sync::mpsc::Receiver<f32>,
    state_tx: tokio::sync::watch::Sender<f32>,
) -> thread::JoinHandle<()> {
    thread::Builder::new()
        .name("control".into())
        .spawn(move || {
            // Platform-specific: set SCHED_FIFO priority, pin CPU, mlockall (see nix/libc crates)
            let period = Duration::from_millis(5);
            let mut next = Instant::now() + period;
            let mut setpoint = 0.0_f32;
            let mut output = 0.0_f32;
            while running.load(Ordering::Acquire) {
                while let Ok(sp) = cmd_rx.try_recv() { setpoint = sp; }   // non-blocking
                output += 0.1 * (setpoint - output);                       // placeholder control law
                let _ = state_tx.send(output);                             // publish (does not block)
                // sleep until the absolute deadline to avoid cumulative drift
                let now = Instant::now();
                if next > now { thread::sleep(next - now); }
                next += period;
            }
        })
        .expect("spawn control thread")
}
```

Inside the loop, avoid allocation, blocking locks with unbounded hold times, and logging that can block. `watch::Sender::send` is non-blocking and suits publishing state to async consumers.

### Streams

A `Stream` is the async analogue of an `Iterator`: it yields items over time. The `tokio-stream` and `futures` crates provide adapters.

```rust
use futures::StreamExt;
use tokio_stream::wrappers::IntervalStream;
use tokio::time::{interval, Duration};

#[tokio::main]
async fn main() {
    let ticks = IntervalStream::new(interval(Duration::from_millis(100)));
    let mut samples = ticks.enumerate().map(|(i, _)| i as f32 * 0.5).take(5);

    while let Some(v) = samples.next().await {
        println!("sample {v}");
    }
}
```

Streams suit telemetry pipelines: read frames, decode, filter, and forward with backpressure through adapters such as `map`, `filter`, `buffer_unordered`, and `throttle`.

### Error Handling in Concurrent Code

- Task panics are contained per task in Tokio and surface as `JoinError`; decide whether a panic in a sensor task should stop the whole robot (usually yes for safety-relevant tasks) and implement a supervisor that reacts.
- Use `Result` and `?` inside tasks, and aggregate outcomes at a `JoinSet` or with `try_join!`.
- Use the `thiserror` crate for library errors and `anyhow` for applications; include context such as device name and operation.

```rust
use tokio::try_join;

async fn init_imu() -> Result<(), String> { Ok(()) }
async fn init_lidar() -> Result<(), String> { Err("lidar not responding".into()) }

#[tokio::main]
async fn main() {
    match try_join!(init_imu(), init_lidar()) {
        Ok(_) => println!("all sensors ready"),
        Err(e) => {
            eprintln!("startup failed: {e}");   // fail closed: do not enable actuators
            std::process::exit(1);
        }
    }
}
```

### Async Traits and Dynamic Dispatch

Traits can declare `async fn` in recent Rust versions (stabilized in Rust 1.75), which is convenient for hardware abstraction:

```rust
trait RangeSensor {
    async fn read_mm(&mut self) -> Result<u16, SensorError>;
}

#[derive(Debug)]
enum SensorError { Timeout, Bus }
```

Limitations: such traits are not object-safe for `dyn Trait` use, and returned futures may not be `Send`, which matters for `tokio::spawn`. Common workarounds are the `async-trait` crate (boxes the future), returning `Pin<Box<dyn Future + Send>>` manually, or using generics instead of trait objects. The exact ergonomics and stabilization state of related features (for example return-position `impl Trait` in traits, `async` closures) vary by compiler version [verify against release notes].

### Async on Microcontrollers with Embassy

Embassy runs `async` tasks on bare metal without a heap or an OS. Interrupts wake tasks, and the executor puts the core to sleep when all tasks are pending.

```rust
#![no_std]
#![no_main]

use embassy_executor::Spawner;
use embassy_sync::blocking_mutex::raw::CriticalSectionRawMutex;
use embassy_sync::channel::Channel;
use embassy_time::{Duration, Ticker, Timer};
use {defmt_rtt as _, panic_probe as _};

static SETPOINTS: Channel<CriticalSectionRawMutex, i32, 4> = Channel::new();

#[embassy_executor::task]
async fn control() {
    let mut ticker = Ticker::every(Duration::from_millis(5));   // periodic, drift-free
    let mut setpoint = 0_i32;
    loop {
        if let Ok(v) = SETPOINTS.try_receive() { setpoint = v; }
        // read ADC, compute PID, write PWM (HAL-specific)
        let _ = setpoint;
        ticker.next().await;
    }
}

#[embassy_executor::task]
async fn comms() {
    loop {
        // await a UART frame, decode it, forward the setpoint
        SETPOINTS.send(1000).await;      // waits if the channel is full
        Timer::after(Duration::from_millis(100)).await;
    }
}

#[embassy_executor::main]
async fn main(spawner: Spawner) {
    spawner.spawn(control()).unwrap();
    spawner.spawn(comms()).unwrap();
}
```

Embassy specifics:

- Tasks are statically allocated (the `#[embassy_executor::task]` macro reserves storage), so memory use is known at link time.
- Multiple executors can run at different interrupt priorities, letting a higher-priority executor preempt a lower one; this is how time-critical control coexists with slower communication tasks.
- The embassy-sync primitives (`Channel`, `Signal`, `Mutex`, `Watch`, `PubSubChannel`) are parameterized by a raw-mutex type that selects the synchronization strategy (critical section, thread-mode only, or no-op for single-executor use).
- A task that never awaits monopolizes its executor; split long computations or run them on a separate executor.
- Verify HAL support for async peripherals (`embedded-hal-async`, `embassy-stm32`, `embassy-rp`, and others) for your chip.

### Choosing a Concurrency Model

```mermaid
flowchart TD
    A[What is the workload?] --> B{Mostly waiting on I/O: sockets, timers, buses?}
    B -->|yes| C{Running on a microcontroller without an OS?}
    C -->|yes| D[Embassy async or RTIC]
    C -->|no| E[Tokio async tasks]
    B -->|no, CPU-bound| F{Hard periodic deadline?}
    F -->|yes| G[Dedicated OS thread with RT priority and CPU pinning, or an MCU]
    F -->|no| H[Thread pool: rayon or spawn_blocking]
    E --> I[Connect blocking or RT work via bounded channels and watch]
    G --> I
    H --> I
```

| Model | Strengths | Weaknesses | Robotics fit |
| --- | --- | --- | --- |
| OS threads + channels/locks | Simple mental model, true parallelism, works with blocking APIs | Per-thread stack memory, context-switch cost, manual lifecycle | Control loops, drivers, CPU-heavy perception |
| Async (Tokio) | Thousands of lightweight tasks, ergonomic timeouts and cancellation | Cooperative (blocking hazards), colored functions, subtle cancellation | Telemetry servers, fleet communication, sensor aggregation |
| Async (Embassy) | No heap or OS, low power, static memory | Cooperative scheduling within an executor | Sensor nodes, motor controller firmware |
| RTIC | Static priority scheduling, analyzable timing | Less dynamic, macro-driven structure | Firmware with hard deadlines |
| Data parallelism (`rayon`) | Effortless parallel iterators | Not for I/O, unbounded latency for individual items | Point-cloud processing, batch planning |

### Data Parallelism with Rayon

```rust
use rayon::prelude::*;

fn scale_points(points: &mut [[f32; 3]], factor: f32) {
    points.par_iter_mut().for_each(|p| {
        p[0] *= factor;
        p[1] *= factor;
        p[2] *= factor;
    });
}

fn nearest(scan: &[f32]) -> Option<f32> {
    scan.par_iter().copied().filter(|r| r.is_finite()).reduce_with(f32::min)
}
```

`par_iter_mut` hands out disjoint mutable chunks, so the borrow checker guarantees the absence of data races. Rayon suits throughput-oriented batch computation; it does not provide bounded latency for a single control cycle, so keep it out of hard real-time loops.

### Worked Example: Robot Supervisor Service

The example combines an actor-owned device, a latest-value sensor channel, a command queue with replies, a watchdog, and coordinated shutdown.

```rust
use std::time::Duration;
use tokio::sync::{mpsc, oneshot, watch};
use tokio::task::JoinSet;
use tokio::time::{interval, timeout, Instant};
use tokio_util::sync::CancellationToken;

#[derive(Debug, Clone, Copy)]
struct Range { meters: f32, at: Instant }

enum DriveCmd {
    Velocity { mps: f32, reply: oneshot::Sender<Result<(), &'static str>> },
    Halt,
}

/// Actor: exclusive owner of the drive hardware.
async fn drive_actor(mut rx: mpsc::Receiver<DriveCmd>, token: CancellationToken) {
    let mut velocity = 0.0_f32;
    loop {
        tokio::select! {
            _ = token.cancelled() => break,
            cmd = rx.recv() => match cmd {
                Some(DriveCmd::Velocity { mps, reply }) => {
                    if mps.abs() > 1.0 {
                        let _ = reply.send(Err("velocity limit"));
                    } else {
                        velocity = mps;
                        println!("drive: velocity {velocity:.2}");
                        let _ = reply.send(Ok(()));
                    }
                }
                Some(DriveCmd::Halt) | None => break,
            }
        }
    }
    println!("drive: outputs disabled");           // safe state on every exit path
}

/// Sensor producer: publishes only the latest reading.
async fn range_task(tx: watch::Sender<Range>, token: CancellationToken) {
    let mut tick = interval(Duration::from_millis(50));
    let mut d = 2.0_f32;
    loop {
        tokio::select! {
            _ = token.cancelled() => break,
            _ = tick.tick() => {
                d = (d - 0.15).max(0.2);           // simulated approaching obstacle
                let _ = tx.send(Range { meters: d, at: Instant::now() });
            }
        }
    }
}

/// Supervisor: applies a safety policy, including staleness detection.
async fn supervisor(
    mut range_rx: watch::Receiver<Range>,
    drive_tx: mpsc::Sender<DriveCmd>,
    token: CancellationToken,
) {
    let mut tick = interval(Duration::from_millis(100));
    loop {
        tokio::select! {
            _ = token.cancelled() => break,
            _ = tick.tick() => {
                let r = *range_rx.borrow_and_update();
                let stale = r.at.elapsed() > Duration::from_millis(300);
                let target = if stale || r.meters < 0.5 { 0.0 } else { 0.4 };
                let (reply_tx, reply_rx) = oneshot::channel();
                if drive_tx.send(DriveCmd::Velocity { mps: target, reply: reply_tx }).await.is_err() {
                    break;
                }
                match timeout(Duration::from_millis(50), reply_rx).await {
                    Ok(Ok(Ok(()))) => {}
                    _ => {
                        eprintln!("supervisor: drive did not acknowledge, halting");
                        let _ = drive_tx.send(DriveCmd::Halt).await;
                        break;
                    }
                }
            }
        }
    }
}

#[tokio::main]
async fn main() {
    let token = CancellationToken::new();
    let (drive_tx, drive_rx) = mpsc::channel(8);
    let (range_tx, range_rx) = watch::channel(Range { meters: 2.0, at: Instant::now() });

    let mut tasks = JoinSet::new();
    tasks.spawn(drive_actor(drive_rx, token.clone()));
    tasks.spawn(range_task(range_tx, token.clone()));
    tasks.spawn(supervisor(range_rx, drive_tx, token.clone()));

    tokio::time::sleep(Duration::from_secs(1)).await; // run briefly for the demo
    token.cancel();                                    // coordinated shutdown
    while tasks.join_next().await.is_some() {}
}
```

Design notes:

- The drive hardware has exactly one owner (the actor), so no lock guards it.
- The sensor uses `watch` so slow consumers always see the newest reading instead of a growing backlog.
- Staleness (`at.elapsed()`) converts "no data" into a stop command, a fail-safe default.
- The acknowledgment timeout detects a wedged actor.
- Every exit path disables outputs. This is a teaching sketch; a real system additionally needs a hardware watchdog and an independent emergency stop, because a hung or crashed process cannot execute software safety logic.

### Testing Concurrent and Async Code

#### Deterministic Async Tests with Paused Time

```rust
use tokio::time::{advance, sleep, Duration, Instant};

#[tokio::test(start_paused = true)]
async fn timeout_fires_without_real_waiting() {
    let start = Instant::now();
    let task = tokio::spawn(async {
        sleep(Duration::from_secs(5)).await;
        "done"
    });
    advance(Duration::from_secs(5)).await;     // virtual time
    assert_eq!(task.await.unwrap(), "done");
    assert!(start.elapsed() >= Duration::from_secs(5));
}
```

Paused time (the `test-util` feature of Tokio) makes timer-dependent logic fast and deterministic.

#### Model Checking with `loom`

`loom` explores possible thread interleavings of small concurrent programs to find ordering bugs in lock-free or atomic code:

```rust
#[cfg(loom)]
use loom::sync::{atomic::{AtomicUsize, Ordering}, Arc};
#[cfg(loom)]
use loom::thread;

#[cfg(loom)]
#[test]
fn counter_is_consistent() {
    loom::model(|| {
        let c = Arc::new(AtomicUsize::new(0));
        let c2 = c.clone();
        let t = thread::spawn(move || { c2.fetch_add(1, Ordering::SeqCst); });
        c.fetch_add(1, Ordering::SeqCst);
        t.join().unwrap();
        assert_eq!(c.load(Ordering::SeqCst), 2);
    });
}
```

Run with `RUSTFLAGS="--cfg loom" cargo test --release`. Loom is practical for small units; state-space explosion limits the size of models.

#### Other Tools

| Tool | Purpose |
| --- | --- |
| `cargo clippy` | Lints for common concurrency mistakes (for example holding guards across awaits: `await_holding_lock`) |
| ThreadSanitizer (`-Zsanitizer=thread`, nightly) | Detects data races in `unsafe` or FFI code at runtime |
| Miri | Detects undefined behavior in `unsafe` code, including some data races, on the host |
| `tokio-console` + `tracing` | Live view of task poll times, wakeups, and stuck tasks |
| `tracing` spans | Correlate events across tasks |
| `cargo-fuzz`, `proptest` | Stress protocol parsers and state machines |
| Stress tests with injected delays | Expose timing-dependent logic races that no compiler can catch |
| Hardware-in-the-loop | Verify timing under real interrupt and bus load |

### Observability

```rust
use tracing::{info, instrument, warn};

#[instrument(skip(port))]
async fn read_sensor(name: &str, port: &mut Port) -> Result<f32, SensorError> {
    let v = port.read().await.map_err(|_| SensorError::Bus)?;
    if v.is_nan() {
        warn!(sensor = name, "NaN reading discarded");
        return Err(SensorError::Bus);
    }
    info!(sensor = name, value = v, "reading");
    Ok(v)
}
```

Enable `tokio-console` (`console-subscriber` crate with `RUSTFLAGS="--cfg tokio_unstable"`) to see tasks that never yield, long poll durations, and lost wakeups [feature flags and setup differ across versions].

### Best Practices

**Key Points**

- **Prefer ownership transfer and message passing** to shared mutable state; use the actor pattern for hardware handles.
- **Keep `unsafe` out of concurrent code** where possible; when a manual `unsafe impl Send/Sync` is needed, document the invariants.
- **Never block an async worker thread.** Use `spawn_blocking`, dedicated threads, or a separate runtime for blocking or CPU-heavy work.
- **Do not hold blocking guards across `.await`;** scope locks tightly.
- **Bound every queue** and decide the overflow policy; use `watch` for "latest value" data such as sensor state.
- **Design for cancellation:** know which futures are cancellation safe before placing them in `select!`, and keep partial state outside the future.
- **Implement structured shutdown** (`CancellationToken`, `JoinSet`) and ensure every exit path drives actuators to a safe state.
- **Use timeouts on every external interaction** (bus transfers, service calls, network requests).
- **Detect stale data** with timestamps and treat it as a fault, not as a valid reading.
- **Measure jitter and worst-case latency on target hardware;** do not infer it from source code.
- **Isolate real-time work** from the general-purpose runtime and connect the two through bounded, non-blocking interfaces.
- **Add hardware safety layers;** memory safety and data-race freedom do not replace watchdogs, emergency stops, or certified safety controllers.
- **Pin dependency versions** (Tokio, Embassy, HAL crates) and read release notes when upgrading; scheduler and API behavior can change.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| `std::thread::sleep` or blocking I/O inside `async fn` | Executor thread stalls; other tasks starve | `tokio::time::sleep`, async I/O, `spawn_blocking` |
| `std::sync::MutexGuard` held across `.await` | Compile error on multi-thread runtime, or deadlock | Narrow the scope, use `tokio::sync::Mutex`, or an actor |
| Unbounded `mpsc::unbounded_channel` fed by a fast sensor | Memory growth until failure | Bounded channel, `watch`, or drop policy |
| Recreating a partially-progressed future each `select!` iteration | Lost data or repeated work | Persist the future or decoder state; use cancellation-safe APIs |
| Forgetting to `.await` a future | Work silently never runs (the compiler warns with `unused_must_use`) | Treat that warning as an error (`#![deny(unused_must_use)]`) |
| Detached `tokio::spawn` with ignored `JoinHandle` | Panics and errors go unnoticed | Collect in `JoinSet`, log `JoinError`s, supervise |
| Lock-order inversion between two mutexes | Deadlock | Global lock ordering, fewer locks, message passing |
| Using `Ordering::Relaxed` for a flag that publishes data | Reader observes flag but stale data | `Release` on store, `Acquire` on load |
| `Rc`/`RefCell` in code that later moves across threads | Compile error (`not Send`) | `Arc`/`Mutex` or redesign ownership |
| Long computation between awaits on Embassy or Tokio | Missed deadlines for other tasks | Split work, separate executor or thread |
| Assuming async means real-time | Unbounded latency under load | Dedicated RT thread or MCU; measure |
| Panic in a critical task not noticed | Robot keeps running without that subsystem | Supervisor detects task exit and halts |
| Heap allocation in a hot control path | Latency spikes | Pre-allocate; fixed-capacity structures |
| Mixing multiple runtimes accidentally | Panics like "no reactor running" | Use one runtime per process, or explicit handles |

### Conclusion

Rust's concurrency story rests on a small set of compile-time rules (ownership, borrowing, `Send`, and `Sync`) that eliminate data races from safe code, whether the concurrency comes from OS threads, an async runtime such as Tokio, or an embedded executor such as Embassy. For robotics, the effective patterns are to give each hardware resource a single owner (an actor), to communicate through bounded channels and latest-value cells, to separate real-time loops from general-purpose async work, and to treat timeouts, staleness, cancellation, and shutdown as first-class design concerns. The compiler cannot prevent deadlocks, timing violations, or unsafe physical behavior, so these designs must be complemented by measurement, testing under stress, watchdogs, and independent hardware safety mechanisms. Runtime APIs and language features around async continue to evolve, so validate choices against the documentation for your compiler and crate versions.

**Related Topics**

- Tokio internals: work-stealing scheduler, timer wheel, and I/O driver
- `Pin`, `Unpin`, and writing manual `Future` implementations
- Lock-free data structures and memory ordering (`crossbeam`, `heapless::spsc`)
- RTIC v2 async tasks and priority-ceiling analysis
- Embassy multi-executor designs and low-power operation
- Real-time Linux (PREEMPT_RT), `SCHED_FIFO`, and CPU isolation for Rust control loops
- ROS 2 in Rust (`rclrs`, `r2r`) and Zenoh-based messaging
- Structured concurrency patterns and supervision trees
- Verification: `loom`, Kani, Miri, and ThreadSanitizer
- Distributed robot communication with `tonic` (gRPC) and `quinn` (QUIC)