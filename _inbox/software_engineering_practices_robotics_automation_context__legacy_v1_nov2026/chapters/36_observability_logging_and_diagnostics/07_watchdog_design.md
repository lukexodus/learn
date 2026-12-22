## Watchdog Design


### Purpose and Scope

A **watchdog** is a supervisory mechanism that detects a loss of correct program execution and forces a corrective action. The typical action is a reset, a transition to a safe state, or an escalation to a higher-level supervisor. The watchdog is armed with a timeout. The supervised software must demonstrate, within that timeout, that it is making correct progress. If it does not, the watchdog fires.

In robotics and automation, watchdogs are the last line of defence against failures that software cannot report about itself: infinite loops, deadlocks, priority inversion, interrupt storms, corrupted program counters, stack overflows, and bus lockups. A hung motor-control loop that keeps its last torque command can injure people or damage equipment, so the watchdog must be designed so that expiry always leads to a defined safe output state.

This topic covers watchdog fundamentals, taxonomy, timing design, the "what proves progress" problem, supervision architectures, hardware and Linux interfaces, reset-path design, escalation, ROS 2 integration, testing, and common design mistakes. The related topic of heartbeat-based health monitoring is only referenced where needed.

**Key Points**

- A watchdog is only as good as the evidence that feeds it. Kicking it from a timer interrupt or an independent thread proves nothing about the control loop.
- A watchdog must be independent of the thing it supervises, in clock source, power domain where practical, and failure mode. A watchdog sharing fate with the supervised software cannot detect a total system hang.
- Expiry must lead to a defined safe state, and that state must be reachable even when the main CPU is dead (outputs default to safe, brakes engage when power is removed, and so on).
- Watchdog timeouts are derived from timing analysis (worst-case execution time, jitter, fault-reaction budget), not guessed.
- Software watchdogs and standard MCU watchdogs improve availability and fault containment but are not, on their own, certified safety functions. Safety-rated functions require architectures qualified under standards such as ISO 13849-1 or IEC 61508.

---

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Kick / Pet / Feed / Service** | The act of resetting the watchdog counter to prove progress. |
| **Bite / Expiry / Timeout** | The watchdog counter reaching zero (or the window being violated), triggering the action. |
| **Timeout period** $T_{wd}$ | Time between the last valid kick and expiry. |
| **Window** | Interval $[t_{min}, t_{max}]$ after the previous kick within which the next kick is valid. |
| **Pre-timeout (pretimeout)** | An early warning interrupt raised before the final expiry, allowing logging or a graceful reaction. |
| **Supervised entity** | The task, process, or subsystem whose progress is being checked. |
| **Alive supervision** | Checks that a checkpoint is reached at an expected frequency. |
| **Deadline (temporal) supervision** | Checks that the time between two checkpoints is within bounds. |
| **Logical (flow) supervision** | Checks that checkpoints are reached in a valid sequence. |
| **Safe state** | The output configuration that cannot cause harm (motors de-energized, brakes applied, valves closed). |
| **Fault reaction time** | Time from fault occurrence to the system reaching the safe state. |
| **Fail-safe default** | Outputs fall to the safe value when the controlling logic stops driving them. |
| **Nowayout** | A Linux watchdog driver option that prevents the watchdog from being disarmed once started. |
| **Reset cause** | A hardware register recording why the last reset occurred (power-on, watchdog, brown-out, and so on). |

---

### Failure Modes a Watchdog Addresses

| Failure mode | Watchdog relevance |
| --- | --- |
| Infinite loop / runaway code | Detected when the kick path is no longer reached. |
| Deadlock / priority inversion | Detected when the supervised task starves. |
| Interrupt storm | Main loop starves and misses checkpoints. |
| Corrupted program counter / wild jump (bit flips, EMI) | Kick sequence no longer executes in order. |
| Stack overflow or memory corruption | Often manifests as a hang or crash. |
| Peripheral bus lockup (I2C/SPI stuck) | Task blocks, checkpoints missed. |
| Deadline overrun (loop too slow) | Detected by deadline or windowed supervision. |
| Loop running too fast / skipped delays | Detected only by a **windowed** watchdog. |
| Full OS hang / kernel panic | Detected only by an **independent hardware** watchdog. |
| Brown-out leading to undefined state | Handled by a voltage supervisor, often combined with the watchdog IC. |

A watchdog does **not** detect incorrect but timely behavior (wrong output values, bad sensor data) unless plausibility checks are part of the kick condition. It also does not protect against failures of the watchdog itself, which is why self-test and independence matter.

---

### Watchdog Taxonomy

| Type | Description | Typical use |
| --- | --- | --- |
| **Internal hardware watchdog (basic)** | A countdown timer inside the MCU/SoC that resets the chip on expiry. Some MCU families offer an independent variant clocked from a separate low-speed oscillator. | Baseline protection on every MCU. |
| **Independent watchdog** | A watchdog with its own clock source, which keeps running if the main clock fails. Often impossible to disable once started. | Clock-failure coverage. |
| **Windowed watchdog** | Valid kicks only inside $[t_{min}, t_{max}]$; early and late kicks both reset. | Catches runaway loops that kick too often. |
| **External watchdog / supervisor IC** | A separate chip with its own oscillator and power monitoring, driving the reset line and sometimes a safe-output enable line. | Higher independence, safety outputs. |
| **Challenge-response (Q&A) watchdog** | The external device sends a question and expects a computed answer within a time window. | Prevents a stuck kick routine from satisfying the watchdog. |
| **Software (supervisor) watchdog** | A task or process that monitors others, such as the systemd per-service watchdog. | Process-level restart policies. |
| **Safety controller / monitoring MCU** | A second processor that cross-monitors the main controller. | High-integrity architectures. |
| **Command-timeout watchdog** | A drive or actuator that zeroes its output if no command arrives within a timeout. | Last line at the actuator, independent of the host. |
| **Hardware safety chain** | Dual-channel safety relays or Safe Torque Off inputs. | Certified stop functions. |

#### Layered Watchdog Architecture

```mermaid
flowchart TD
    A[Application tasks] -->|checkpoints| B[Software supervisor task]
    B -->|conditional kick| C[Internal MCU watchdog]
    B -->|conditional kick or Q and A answer| D[External watchdog IC]
    C -->|reset| E[MCU reset]
    D -->|reset line| E
    D -->|safe-output enable low| F[Gate driver / STO input]
    F --> G[Motor de-energized, brake applied]
    H[Actuator command timeout] --> G
    I[Host OS watchdog /dev/watchdog] --> J[Host SoC reset]
```

Each layer covers failures the layer above it cannot. The software supervisor checks fine-grained progress, the MCU watchdog catches a hung supervisor, the external IC catches a failed MCU clock or a latched-up MCU, and the actuator-level timeout covers the loss of the whole controller.

---

### Timing Design

#### The Timeout Budget

The watchdog timeout $T_{wd}$ must satisfy two opposing constraints:

- **Lower bound (no false resets)**: it must exceed the worst-case time between legitimate kicks, including jitter and scheduling delays.
- **Upper bound (safety)**: the total time to reach the safe state after a fault must fit within the process safety time.

$$T_{kick,max} + T_{margin} \le T_{wd}$$



$$T_{fault,react} = T_{fault,onset\to last\,kick} + T_{wd} + T_{reset\,path} + T_{safe\,output} \le T_{process\,safety}$$

In the worst case the fault begins immediately after a good kick, so the time from fault onset to expiry is nearly the full $T_{wd}$. The safe-output time includes the reset duration, the boot time (if the safe state depends on re-initialization), and the output stage response.

#### Estimating the Kick Interval

The kick interval is bounded by the supervised loop period $T_{loop}$, its worst-case execution time $WCET$, and scheduling jitter $J$:

$$T_{kick,max} \approx T_{loop} + J + \text{(blocking time)}$$

A common starting rule is $T_{wd} \ge 2\,T_{kick,max}$ to $3\,T_{kick,max}$, then verified against measured worst-case data rather than assumed. The multiple absorbs a lost kick or transient overrun. If the safety budget forbids that multiple, the design must instead reduce jitter (higher priority, dedicated core, real-time kernel) or use a tighter hardware-level mechanism.

**Example**: A 1 kHz current loop has $T_{loop} = 1\,\text{ms}$, measured worst-case jitter $J = 0.4\,\text{ms}$, and blocking of $0.1\,\text{ms}$. Then $T_{kick,max} \approx 1.5\,\text{ms}$. Choosing $T_{wd} = 5\,\text{ms}$ gives a margin of about $3.3\times$. If the process safety time is $20\,\text{ms}$ and the reset path plus output stage takes $8\,\text{ms}$, then $T_{fault,react} \approx 5 + 8 = 13\,\text{ms}$ (plus up to one loop period before the last kick), which fits.

#### Windowed Watchdog Parameters

For a loop of period $T$ with jitter $\pm J$, a window should satisfy

$$t_{min} < T - J, \qquad t_{max} > T + J$$

with additional margin for clock tolerance between the watchdog oscillator and the system clock. Watchdog oscillators (especially RC-based ones) can have wide tolerances (often several percent up to tens of percent depending on the part), so the datasheet worst-case tolerance must be used when computing the window:

$$t_{min,eff} = t_{min}(1 - \epsilon), \qquad t_{max,eff} = t_{max}(1 + \epsilon)$$

where $\epsilon$ is the oscillator tolerance. The window design must hold for both extremes, which is why very narrow windows with RC-clocked watchdogs are fragile.

#### Fault Coverage versus Availability

Tighter timeouts detect faults faster but raise the false-reset probability. Each spurious reset is an availability loss, and for a mobile robot it can mean a mid-mission stop. Tune against measured timing distributions under worst-case load (maximum sensor throughput, logging enabled, thermal throttling), not on an idle bench.

---

### What Proves Progress: Designing the Kick Condition

The central design question is **what evidence must exist before a kick is allowed**. A watchdog that is kicked unconditionally detects nothing.

#### Anti-Patterns

| Anti-pattern | Why it fails |
| --- | --- |
| Kick in a periodic timer ISR | The ISR keeps running while the main loop is hung. |
| Kick from a dedicated "watchdog thread" | The thread is healthy while worker threads are dead. |
| Kick in the idle task | Idle runs whenever the high-priority tasks are blocked or dead. |
| Kick in multiple unrelated places | A hung task is masked by another path that still kicks. |
| Kick at the start of the loop | A hang later in the loop is not detected for one iteration. |
| Kick inside a helper called from many places | Same masking effect. |

#### Recommended: Conditional Kick Based on Checkpoints

A single supervisor point kicks the watchdog only when every required task has reported a checkpoint since the last supervision cycle. This is *alive supervision*.

```c
#include <stdint.h>
#include <stdatomic.h>

#define CP_SENSORS    (1u << 0)
#define CP_ESTIMATOR  (1u << 1)
#define CP_CONTROL    (1u << 2)
#define CP_COMMS      (1u << 3)
#define CP_ALL        (CP_SENSORS | CP_ESTIMATOR | CP_CONTROL | CP_COMMS)

static atomic_uint checkpoints;

/* Each task calls this once per completed cycle, at the END of its work. */
static inline void wd_checkpoint(unsigned cp)
{
    atomic_fetch_or_explicit(&checkpoints, cp, memory_order_relaxed);
}

/* Runs at a fixed rate (for example 10 ms) from the supervisor task. */
void wd_supervisor_tick(void)
{
    unsigned seen = atomic_exchange_explicit(&checkpoints, 0, memory_order_acq_rel);

    if (seen == CP_ALL && system_sanity_ok()) {
        hw_wdg_kick();
    }
    /* else: withhold the kick. Optionally record which checkpoints were
       missing (to a retained-RAM / backup register) before the reset. */
}
```

The supervisor tick must itself be a realistic indicator of scheduler health. If it runs as the highest-priority task, it may continue even though lower-priority tasks are starved, which is acceptable only because the checkpoint check catches that starvation.

#### Deadline and Logical Supervision

Alive supervision only counts events. Two stronger checks are common in automotive-style watchdog managers:

- **Deadline supervision**: the time between checkpoint A (start of the cycle) and checkpoint B (end of the cycle) must be within $[D_{min}, D_{max}]$.
- **Logical supervision**: checkpoints must occur in an allowed order (for example Read → Estimate → Control → Write). The monitor holds a graph of allowed transitions.

```c
typedef enum { S_IDLE, S_READ, S_ESTIMATE, S_CONTROL, S_WRITE } stage_t;

static stage_t last_stage = S_IDLE;
static bool flow_fault;

static const bool allowed[5][5] = {
    /* from \ to   IDLE READ ESTM CTRL WRIT */
    /* IDLE  */   { 0,   1,   0,   0,   0 },
    /* READ  */   { 0,   0,   1,   0,   0 },
    /* ESTM  */   { 0,   0,   0,   1,   0 },
    /* CTRL  */   { 0,   0,   0,   0,   1 },
    /* WRIT  */   { 1,   0,   0,   0,   0 },
};

void flow_checkpoint(stage_t s)
{
    if (!allowed[last_stage][s]) {
        flow_fault = true;     /* supervisor withholds the kick */
    }
    last_stage = s;
}
```

Logical supervision detects skipped or re-ordered stages, which a simple alive counter cannot.

#### Include Sanity Conditions

The kick condition can also require:

- Control-loop outputs within physical limits (no NaN, within saturation bounds).
- Stack high-water mark above a minimum.
- Sensor data freshness within limits.
- Safety input signals in expected states.

Conditions that are too broad turn the watchdog into a general fault trigger and raise the false-reset rate, so each added condition should correspond to a failure the system must react to by resetting.

---

### Windowed and Challenge-Response Techniques

#### Windowed Kick

A windowed watchdog rejects kicks that arrive too early. This catches the situation where a runaway loop containing a kick call executes the kick many times faster than designed.

```c
/* Kick must land in [t_min, t_max] after the previous kick. */
void control_loop_period_end(void)
{
    /* Called after the loop has waited for its next absolute deadline. */
    hw_wdg_kick();   /* arrives at roughly T since the previous kick */
}
```

The loop must be paced by an absolute-time wait (a hardware timer or `clock_nanosleep` with `TIMER_ABSTIME`), not a relative sleep that accumulates drift, otherwise the kick timing slides out of the window.

#### Challenge-Response (Q&A) Watchdog

An external watchdog issues a random question (for example a 4-bit token). The software must compute a defined function of it, often with several partial answers in a specific order within defined time slices. A stuck loop that merely toggles a pin cannot produce the correct answer sequence.



```
External WD  --(question Q via SPI)-->  MCU
MCU computes answer A = f(Q) by a defined algorithm (sometimes in
stages, each stage within a time window)
MCU          --(answer A via SPI)--->  External WD
External WD compares A with its own computation:
    correct and in time  -> continue
    wrong or late        -> assert reset / safe-output disable
```

The function and bit-level protocol are device-specific, so follow the datasheet of the chosen supervisor. The key design property is that the answer depends on information the software must actively compute, which defeats accidental "always kicking" faults.

---

### Hardware Watchdog Design (Microcontrollers)

#### Typical Features and Cautions

| Feature | Design guidance |
| --- | --- |
| **Independent clock** | Prefer a watchdog on its own low-speed oscillator so a main clock failure still triggers it. |
| **Lock-on after start** | Choose configurations where the watchdog cannot be stopped by software once enabled (option bytes or fuses on many MCU families). |
| **Debug freeze** | Many MCUs freeze the watchdog while halted in the debugger. Ensure the production configuration does not keep it frozen. |
| **Sleep and low-power modes** | Check whether the watchdog keeps running in stop or standby modes, and design the kick or sleep policy accordingly. |
| **Reset-cause register** | Read and store the reset cause at boot, before it is cleared. |
| **Retained memory** | Use backup registers or retained RAM to save a "last known checkpoint" across the reset for post-mortem diagnosis. |
| **Output default state** | Configure GPIO and PWM pins so that after a reset they default to the safe state until software explicitly enables them. |

#### Boot-Time Handling

```c
void early_boot(void)
{
    reset_cause_t cause = read_reset_cause();   /* device specific */
    clear_reset_flags();

    if (cause == RESET_WATCHDOG) {
        persist_event(EVT_WDG_RESET, backup_regs.last_checkpoint_mask);
        wdg_reset_count++;                       /* in retained memory */
    }

    /* Outputs remain in safe state until self-checks pass. */
    run_self_tests();

    if (wdg_reset_count >= MAX_CONSECUTIVE_WDG_RESETS) {
        enter_latched_safe_mode();               /* stop restart loop, await operator */
        return;
    }

    enable_outputs_after_handshake();
}
```

Counting consecutive watchdog resets and latching a safe mode prevents a permanent fault from producing an endless reset loop, which may repeatedly energize actuators for short bursts.

#### Reset Path and Safe-State Design

The watchdog reset is useful only if the reset leaves the hardware in a safe state:

- **Pull-down/pull-up resistors** on gate-driver enables and brake outputs, so that tri-stated pins during reset still resolve to the safe level.
- **Fail-safe brakes** (spring-applied, power-released) engage when power or the enable signal is removed.
- **Separate enable line** from the supervisor IC directly to the power stage, so a latched-up MCU cannot hold it asserted.
- **Boot time** counts toward the fault reaction time. If the robot cannot be considered safe until firmware has re-initialized, the reaction time includes the full boot duration.
- **Reset duration** must be long enough for peripherals and external devices (drives, sensors) to reset consistently. Partial resets (MCU reset but peripheral not reset) can leave a drive running with a stale configuration.

---

### Linux Watchdog Design

#### The `/dev/watchdog` Interface

Linux exposes hardware watchdogs through the watchdog subsystem. Opening `/dev/watchdog` starts the timer, and the process must write to the device (or use the `WDIOC_KEEPALIVE` ioctl) before the timeout. Closing the device without a magic close character (`V`) may leave the timer running, and with `nowayout` the watchdog cannot be stopped at all. Exact semantics depend on the driver and kernel configuration, so verify on the target.

**Example**: minimal supervisor daemon with a conditional kick

```c
#include <fcntl.h>
#include <linux/watchdog.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/ioctl.h>
#include <time.h>
#include <unistd.h>

extern int robot_progress_ok(void);   /* returns 1 only if all checks pass */

int main(void)
{
    int fd = open("/dev/watchdog", O_WRONLY);
    if (fd < 0) { perror("open"); return 1; }

    int timeout = 10;                          /* seconds; driver may round or clamp */
    if (ioctl(fd, WDIOC_SETTIMEOUT, &timeout) == 0)
        printf("watchdog timeout set to %d s\n", timeout);

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (;;) {
        if (robot_progress_ok())
            ioctl(fd, WDIOC_KEEPALIVE, 0);     /* kick only on proven progress */

        next.tv_sec += 2;                      /* kick at about T/5 for margin */
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
    }
}
```

If the daemon dies or `robot_progress_ok()` stays false, the kernel driver stops receiving keepalives and the hardware resets the board. Note that if the daemon is *killed*, the kernel keeps the watchdog armed only if the device was not cleanly closed with the magic character or if `nowayout` is set, which is the desired behavior for a supervisor.

#### systemd as Watchdog Chain

systemd supports two layers, both documented in its manual pages:

1. **Runtime watchdog (PID 1 feeds the hardware watchdog)**: if systemd itself hangs, the board resets.
2. **Per-service watchdog**: a service declares `WatchdogSec=`, and must send `WATCHDOG=1` through `sd_notify`. If it does not, systemd handles it according to the unit's restart policy.

```ini
# /etc/systemd/system.conf.d/watchdog.conf
[Manager]
RuntimeWatchdogSec=15s
RebootWatchdogSec=2min
WatchdogDevice=/dev/watchdog0
```

```ini
# /etc/systemd/system/motion-controller.service
[Unit]
Description=Motion controller
StartLimitIntervalSec=120
StartLimitBurst=4
OnFailure=robot-safe-stop.service

[Service]
Type=notify
NotifyAccess=main
ExecStart=/opt/robot/bin/motion_controller
WatchdogSec=500ms
Restart=on-failure
RestartSec=500ms
# Optional: escalate to a reboot if restarts keep failing
# StartLimitAction=reboot-force

[Install]
WantedBy=multi-user.target
```

The service must notify at a rate comfortably faster than `WatchdogSec` (systemd documentation suggests roughly half the interval). Directive availability and defaults vary across systemd versions, so verify with `man systemd.service` and `man systemd-system.conf` on the target.

**Example**: C++ service with progress-based notification

```cpp
#include <systemd/sd-daemon.h>   // link with -lsystemd
#include <chrono>
#include <cstdint>
#include <thread>

bool control_cycle_ok();         // runs one cycle; true only if on time and sane

int main() {
    uint64_t usec = 0;
    bool wd_enabled = sd_watchdog_enabled(0, &usec) > 0;
    auto kick_every = std::chrono::microseconds(usec / 2);

    sd_notify(0, "READY=1");
    auto last_kick = std::chrono::steady_clock::now();

    for (;;) {
        bool ok = control_cycle_ok();
        auto now = std::chrono::steady_clock::now();
        if (wd_enabled && ok && now - last_kick >= kick_every) {
            sd_notify(0, "WATCHDOG=1");
            last_kick = now;
        }
        std::this_thread::sleep_for(std::chrono::milliseconds(1));
    }
}
```

#### Watchdog Daemon and Kernel Detection Features

Beyond `/dev/watchdog`, the Linux kernel and tools offer additional detection hooks, whose availability is configuration-dependent:

- **Soft lockup / hard lockup detectors** that log or panic when a CPU stops scheduling or stops servicing interrupts for a configured time.
- **Hung-task detector** for tasks stuck in uninterruptible sleep.
- **Panic policy** (`kernel.panic`, `kernel.panic_on_oops`) so that a kernel fault triggers a reboot after a defined delay, rather than hanging forever.
- **Pretimeout governors** (`panic`, `noop`) that act before the final hardware reset, giving a chance to capture a crash dump.

```bash
# Reboot 5 seconds after a kernel panic
sysctl -w kernel.panic=5
sysctl -w kernel.panic_on_oops=1
# Inspect watchdog devices and driver capabilities
cat /sys/class/watchdog/watchdog0/{identity,timeout,pretimeout,status} 2>/dev/null
```

#### Linux Design Cautions

| Issue | Guidance |
| --- | --- |
| **Supervisor starvation** | Run the supervisor with real-time priority and memory locked (`mlockall`), otherwise a CPU-heavy workload or page fault delays the kick and causes spurious resets. |
| **Kicking from the wrong process** | Only the supervisor owns `/dev/watchdog`. Other processes report progress to it. |
| **Containers** | Passing `/dev/watchdog` into a container gives that container control of the reset. Prefer host-level ownership. |
| **Suspend and sleep** | Watchdog behavior during suspend is driver-specific. Validate, or disable suspend on robots. |
| **Boot loops** | Add a boot counter and a recovery mode (alternate image or safe mode) after repeated watchdog reboots. |
| **Hardware tolerance** | Watchdog timeout granularity and maximum timeout depend on the hardware, so the driver may round values. |

---

### Supervisor Architecture Patterns

#### Pattern 1: Single-Level Hardware Watchdog

A single task kicks the MCU watchdog. This is simple but offers no per-task visibility. It is suitable for small, single-loop controllers.

#### Pattern 2: Software Supervisor with Checkpoints

A supervisor task aggregates checkpoints from all critical tasks and kicks the hardware watchdog conditionally (shown earlier). This is the default pattern for multi-task firmware and RTOS systems.

#### Pattern 3: Hierarchical Supervision

Supervisors form a tree, each level monitoring the level below with its own timeout. Leaf supervisors catch fast, local faults. Higher levels handle slower, system-level faults.

```mermaid
flowchart TD
    HW[External hardware supervisor] --> MCU[Main MCU supervisor task]
    MCU --> T1[Current loop 1 kHz]
    MCU --> T2[Velocity loop 500 Hz]
    MCU --> T3[CAN comms task]
    HOST[Host SoC OS watchdog] --> SVC[systemd service watchdogs]
    SVC --> N1[Navigation process]
    SVC --> N2[Perception process]
    MCU -. heartbeat .-> HOST
    HOST -. command stream .-> MCU
```

#### Pattern 4: Mutual Supervision (Two-Way Watchdog)

A host and a microcontroller each watch the other. The MCU drops to a safe state if host commands stop (command timeout). The host restarts or alerts if MCU heartbeats stop. This catches both directions of failure.

#### Pattern 5: Dual-Channel / Monitored Redundant Controllers

Two independent controllers (possibly with different software or hardware) execute the safety-relevant function and cross-compare. Either can trigger the safe state. This is the architecture used when diagnostic coverage requirements exceed what a single-channel watchdog can offer, and it is the domain of certified safety hardware.

#### Pattern 6: Actuator-Level Command Timeout

Every actuator or drive enforces its own command timeout independent of the host. If the setpoint stream stops, the drive ramps down or brakes. This remains effective even if both the host and the controller are dead.

**Example**: a differential-drive base with a command timeout

```c
#define CMD_TIMEOUT_MS 200

void drive_task_1khz(void)
{
    uint32_t age_ms = now_ms() - last_cmd_rx_ms;

    if (age_ms > CMD_TIMEOUT_MS) {
        target_velocity = 0.0f;             /* decelerate to standstill */
        if (age_ms > 2 * CMD_TIMEOUT_MS)
            engage_brake();                 /* second stage */
        raise_fault(FAULT_CMD_TIMEOUT);
    }
    run_velocity_loop(target_velocity);
}
```

---

### Escalation and Recovery Design

A watchdog action should be graduated. A fast reset is not always the best first response, and repeated resets without escalation can hide a permanent fault.

#### Escalation Ladder

| Level | Trigger | Action |
| --- | --- | --- |
| 0 | Pretimeout interrupt | Log the cause, capture the stack and checkpoint mask, notify |
| 1 | Task-level checkpoint missed | Restart the task or process, keep the rest running (if isolation permits) |
| 2 | Supervisor-level expiry | MCU or SoC reset, outputs to safe state |
| 3 | Repeated resets within a window | Latch safe mode, require operator acknowledgement |
| 4 | Persistent failure after recovery attempts | Alert the fleet system, request a maintenance action |

#### Restart Policy Parameters

- **Restart budget**: maximum restarts per interval (for example `StartLimitBurst` per `StartLimitIntervalSec` in systemd).
- **Backoff**: delay grows between successive restarts to avoid a thrash loop.
- **Reset counters in retained storage**: so the count survives the reset itself.
- **Cool-down and re-validation**: after recovery, run a self-check and a safe re-enable handshake before restoring motion.

#### Recovery State Machine

```mermaid
stateDiagram-v2
    [*] --> Boot
    Boot --> SelfCheck : read reset cause
    SelfCheck --> Run : checks pass and reset count low
    SelfCheck --> LatchedSafe : checks fail or too many resets
    Run --> Reset : watchdog expiry
    Reset --> Boot
    Run --> DegradedRun : non-critical checkpoint missed
    DegradedRun --> Run : recovered after N good cycles
    DegradedRun --> Reset : critical checkpoint missed
    LatchedSafe --> SelfCheck : operator acknowledgement
```

---

### ROS 2 and Application-Level Watchdogs

ROS 2 does not ship a single standard "watchdog node", so watchdog behavior is composed from several mechanisms:

| Mechanism | Role |
| --- | --- |
| **DDS Liveliness and Deadline QoS** | Detect a publisher that stops asserting liveliness or violates a publishing deadline. |
| **Lifecycle nodes** | Explicit state machine for configure, activate, deactivate, and error handling. |
| **Nav2 lifecycle manager and bonds** | Heartbeat-style bond between the manager and each managed node, with reaction on break. |
| **`launch` respawn** | Restart a process that exits (does not detect a hang, only an exit). |
| **systemd service watchdog** | Detects hung processes at the OS level, covering the gap left by `launch` respawn. |
| **Custom supervisor node** | Aggregates heartbeats and topic-age checks, then triggers a stop or restart. |

Note that process respawn handles only a crash. To also handle a **hang**, combine it with a watchdog that requires progress evidence.

**Example**: a ROS 2 node that kicks systemd only when its control timer is making progress

```python
import os
import socket
import time

import rclpy
from rclpy.node import Node


def sd_notify(msg: str) -> None:
    addr = os.environ.get("NOTIFY_SOCKET")
    if not addr:
        return
    if addr.startswith("@"):
        addr = "\0" + addr[1:]
    with socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM) as s:
        s.connect(addr)
        s.sendall(msg.encode())


class Controller(Node):
    def __init__(self):
        super().__init__("controller")
        self._last_cycle = time.monotonic()
        self._cycle_ok = True
        self.create_timer(0.01, self._control_cycle)           # 100 Hz control
        self.create_timer(0.1, self._watchdog_tick)            # supervision at 10 Hz
        sd_notify("READY=1")

    def _control_cycle(self):
        now = time.monotonic()
        period = now - self._last_cycle
        self._last_cycle = now
        self._cycle_ok = period < 0.03            # allow up to 3x nominal period
        # ... compute and publish commands ...

    def _watchdog_tick(self):
        stale = (time.monotonic() - self._last_cycle) > 0.05
        if self._cycle_ok and not stale:
            sd_notify("WATCHDOG=1")
        # otherwise withhold the notification and let systemd act


def main():
    rclpy.init()
    rclpy.spin(Controller())


if __name__ == "__main__":
    main()
```

Because both timers run in the same executor in this example, a blocked executor stops both and the notification stops, which is the desired outcome. If the watchdog timer were on a separate thread, it would continue to run while the control path is hung, so the `stale` check on `_last_cycle` is what keeps the evidence honest.

For stronger guarantees, the supervised control loop in a safety-relevant application belongs on a real-time thread or a dedicated microcontroller, with the host-side watchdog treated as availability protection rather than a safety mechanism.

---

### Supervising the Supervisor

| Concern | Technique |
| --- | --- |
| Supervisor hangs | Hardware watchdog fed only by the supervisor. |
| Hardware watchdog itself fails | Periodic self-test: deliberately withhold a kick at startup (in a controlled state) and verify a reset occurs, or use an external IC with a documented self-test mode. |
| Common-cause failure (shared clock or supply) | Independent oscillator, separate voltage monitor. |
| Software bug in kick path | Keep the kick path small, reviewed, and unit-tested. Avoid calling it from complex code paths. |
| Watchdog disabled by mistake | Hardware option bytes locked, startup assertion that the watchdog is running, CI check of the configuration. |
| Debug configuration shipped to production | Release checklist that verifies watchdog freeze-in-debug is off and test hooks are removed. |

**Example**: startup assertion that the watchdog is armed (device-specific pattern)

```c
void assert_watchdog_enabled(void)
{
    if (!hw_wdg_is_running()) {      /* reads a status bit, device specific */
        enter_latched_safe_mode();   /* refuse to enable outputs */
    }
}
```

---

### Diagnostics and Post-Mortem Data

A watchdog reset is a valuable diagnostic event, but only if evidence survives the reset.

**Data to capture before or across the reset**

- Reset cause and the number of consecutive watchdog resets.
- The checkpoint bit mask at expiry, showing which tasks had not reported.
- The last known stage in the control flow.
- A timestamp or tick count and uptime before the reset.
- Optionally, the program counter or a stack snapshot captured by a pretimeout interrupt.
- Key sensor and command values from a ring buffer in retained memory.

**Example**: persistent record structure

```c
typedef struct __attribute__((packed)) {
    uint32_t magic;               /* 0xWD09C0DE style validity marker */
    uint32_t boot_count;
    uint32_t wdg_reset_count;
    uint32_t last_checkpoint_mask;
    uint32_t missing_mask;
    uint32_t uptime_ms;
    uint32_t last_stage;
    uint32_t crc32;
} wdg_record_t;

/* Placed in retained RAM or backup registers via a linker section. */
__attribute__((section(".retained"))) static wdg_record_t wdg_rec;
```

**Surfacing the data**

- Publish the stored record as a diagnostics message on the first boot after a watchdog reset.
- Include the reset cause and counts in the fleet health report.
- On Linux, use `pstore` (persistent store) or a kdump-style mechanism where supported, and log pretimeout events to the journal.

---

### Testing and Validation

An untested watchdog is an assumption. Validate at every layer.

| Test | Method | Pass criterion |
| --- | --- | --- |
| **Kick-withhold test** | Disable the kick call (build flag or debugger) | Reset occurs within $T_{wd}$ plus tolerance, outputs go safe |
| **Hang injection** | Insert `while(1);` in each critical task in turn | Correct checkpoint reported missing, reset or escalation occurs |
| **Runaway-fast injection** | Remove the loop delay so the kick call runs rapidly | Windowed watchdog resets (if windowed) |
| **Skipped-stage injection** | Skip one pipeline stage | Logical supervision detects it |
| **Deadline injection** | Add an artificial delay beyond $D_{max}$ | Deadline supervision flags it |
| **Reset-path test** | Cause expiry while actuators are driven | Outputs are in the safe state during and after reset |
| **Reset-loop test** | Persistent fault injection | Counter latches safe mode, no endless loop |
| **Load test** | Maximum CPU, I/O, logging, thermal stress | No false resets across extended runs |
| **Clock-fault test** | Disturb the main clock (where the hardware allows) | The independent watchdog still fires |
| **Timing measurement** | Scope or logic analyzer on kick pin | Kick period and jitter within the designed window |

**Example**: Linux hang and starvation injection

```bash
# Freeze the supervised process (alive but not progressing)
kill -STOP $(pidof motion_controller)

# Starve the supervisor of CPU (for validating priority choices)
stress-ng --cpu 0 --timeout 60s

# Confirm the service watchdog reaction
journalctl -u motion-controller -f

# Verify the hardware watchdog actually resets the board
# (run in a safe lab setup; this halts the kernel scheduler)
echo c | sudo tee /proc/sysrq-trigger     # crash trigger, tests kernel panic path
```

**Measurement of kick jitter** (for choosing timeouts)

```python
import statistics

def analyze(kick_times_s):
    deltas = [b - a for a, b in zip(kick_times_s, kick_times_s[1:])]
    print(f"mean {statistics.mean(deltas)*1e3:.3f} ms, "
          f"max {max(deltas)*1e3:.3f} ms, "
          f"stdev {statistics.pstdev(deltas)*1e3:.3f} ms")
    return max(deltas)
```

Use the measured maximum (collected under realistic worst-case load over long runs) as the basis for $T_{kick,max}$, not the mean.

---

### Common Design Mistakes and Remedies

| Mistake | Consequence | Remedy |
| --- | --- | --- |
| Kicking from a timer ISR | Hung main loop goes undetected | Condition the kick on checkpoints from the real tasks |
| Disabling the watchdog "temporarily" for debugging and shipping that way | No protection in the field | Locked option bytes and a release-gate check |
| Timeout copied from an example | Random false resets or unsafe delays | Derive from measured jitter and the safety-time budget |
| Single watchdog for everything | Cannot localize or tier the response | Layered and hierarchical supervision |
| No safe default on reset | Actuators energized during or after reset | Pull resistors, enable lines, fail-safe brakes |
| Reset loops with no limit | Repeated actuator bursts, masked faults | Retained reset counter and latched safe mode |
| Watchdog shares clock or supply with the MCU | A common-cause fault disables both | Independent oscillator and monitored supply |
| Long operations inside the kick path (flash writes, logging) | Kick delayed, spurious resets | Keep the supervisor small and non-blocking |
| Using a software watchdog as the only safeguard against a kernel hang | Both die together | Add a hardware watchdog |
| Ignoring watchdog oscillator tolerance in window design | Windows too narrow, spurious resets across temperature | Use datasheet worst-case tolerance |
| No post-mortem data | The root cause is unknown after the reset | Retained records and pretimeout capture |
| Treating a non-certified watchdog as a safety function | Insufficient integrity for the hazard | Use certified safety controllers or relays for safety functions |

---

### Watchdog Design Checklist

1. Identify the failure modes to be covered, and the safe state for each actuator.
2. Determine the process safety time and compute the fault reaction budget.
3. Measure loop WCET and jitter under worst-case load.
4. Select the watchdog layers (internal, independent, external, OS, command timeout).
5. Define the kick condition: checkpoints, deadlines, flow, and sanity checks.
6. Choose timeouts (and windows, including oscillator tolerance) from the measurements.
7. Ensure outputs default to safe through reset, boot, and brown-out.
8. Define the escalation ladder, restart budget, and latching policy.
9. Store reset cause, counters, and checkpoint masks in retained memory.
10. Lock the configuration, and add startup assertions that the watchdog is running.
11. Test with fault injection, load, and reset-path scenarios, and record results.
12. Document the design, assumptions, and residual risks, and review them when software or hardware changes.

---

### Reference Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="100%" role="img" aria-label="Layered watchdog architecture (svg_diagram)" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Layered Watchdog Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="440" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Layered Watchdog Architecture (svg_diagram)</text>
<rect x="20" y="40" width="470" height="385" rx="10" fill="#f8fafc" stroke="#64748b" />
<text x="34" y="60" font-weight="bold" fill="#0f172a">Controller MCU</text>
<rect x="40" y="75" width="130" height="45" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="105" y="102" text-anchor="middle" fill="#0f172a">Current loop task</text>
<rect x="180" y="75" width="130" height="45" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="245" y="102" text-anchor="middle" fill="#0f172a">Velocity loop task</text>
<rect x="320" y="75" width="150" height="45" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="395" y="102" text-anchor="middle" fill="#0f172a">Comms task</text>
<line x1="105" y1="120" x2="105" y2="155" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<line x1="245" y1="120" x2="245" y2="155" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<line x1="395" y1="120" x2="395" y2="155" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<text x="250" y="140" text-anchor="middle" fill="#0f172a" font-size="11">checkpoints</text>
<rect x="40" y="155" width="430" height="55" rx="6" fill="#dcfce7" stroke="#475569" />
<text x="255" y="178" text-anchor="middle" fill="#0f172a">Supervisor task</text>
<text x="255" y="196" text-anchor="middle" fill="#0f172a">alive + deadline + flow checks</text>
<line x1="150" y1="210" x2="150" y2="250" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<line x1="360" y1="210" x2="360" y2="250" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<text x="162" y="235" fill="#0f172a" font-size="11">kick</text>
<text x="372" y="235" fill="#0f172a" font-size="11">kick / answer</text>
<rect x="60" y="250" width="180" height="55" rx="6" fill="#fef3c7" stroke="#475569" />
<text x="150" y="274" text-anchor="middle" fill="#0f172a">Internal independent</text>
<text x="150" y="292" text-anchor="middle" fill="#0f172a">watchdog (own clock)</text>
<rect x="270" y="250" width="190" height="55" rx="6" fill="#fef3c7" stroke="#475569" />
<text x="365" y="274" text-anchor="middle" fill="#0f172a">External supervisor IC</text>
<text x="365" y="292" text-anchor="middle" fill="#0f172a">(Q and A, own oscillator)</text>
<line x1="150" y1="305" x2="150" y2="345" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<text x="162" y="330" fill="#0f172a" font-size="11">MCU reset</text>
<line x1="365" y1="305" x2="365" y2="345" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<text x="377" y="330" fill="#0f172a" font-size="11">safe-output enable low</text>
<rect x="60" y="345" width="180" height="55" rx="6" fill="#fee2e2" stroke="#475569" />
<text x="150" y="369" text-anchor="middle" fill="#0f172a">Outputs default to</text>
<text x="150" y="387" text-anchor="middle" fill="#0f172a">safe level in reset</text>
<rect x="270" y="345" width="190" height="55" rx="6" fill="#fee2e2" stroke="#475569" />
<text x="365" y="369" text-anchor="middle" fill="#0f172a">Gate driver / STO</text>
<text x="365" y="387" text-anchor="middle" fill="#0f172a">brake applied</text>
<rect x="530" y="40" width="230" height="385" rx="10" fill="#f8fafc" stroke="#64748b" />
<text x="544" y="60" font-weight="bold" fill="#0f172a">Host SoC (Linux)</text>
<rect x="550" y="80" width="190" height="55" rx="6" fill="#ede9fe" stroke="#475569" />
<text x="645" y="104" text-anchor="middle" fill="#0f172a">Application services</text>
<text x="645" y="122" text-anchor="middle" fill="#0f172a">(WATCHDOG=1 notify)</text>
<line x1="645" y1="135" x2="645" y2="175" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<rect x="550" y="175" width="190" height="55" rx="6" fill="#dcfce7" stroke="#475569" />
<text x="645" y="199" text-anchor="middle" fill="#0f172a">systemd (PID 1)</text>
<text x="645" y="217" text-anchor="middle" fill="#0f172a">service + runtime watchdog</text>
<line x1="645" y1="230" x2="645" y2="270" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<rect x="550" y="270" width="190" height="55" rx="6" fill="#fef3c7" stroke="#475569" />
<text x="645" y="294" text-anchor="middle" fill="#0f172a">/dev/watchdog</text>
<text x="645" y="312" text-anchor="middle" fill="#0f172a">hardware timer</text>
<line x1="645" y1="325" x2="645" y2="365" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<rect x="550" y="365" width="190" height="45" rx="6" fill="#fee2e2" stroke="#475569" />
<text x="645" y="392" text-anchor="middle" fill="#0f172a">SoC reset on expiry</text>
<line x1="470" y1="150" x2="550" y2="150" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<line x1="550" y1="170" x2="470" y2="170" stroke="#334155" stroke-width="1.5" marker-end="url(#wdarr)" />
<text x="510" y="143" text-anchor="middle" fill="#0f172a" font-size="10">heartbeat</text>
<text x="510" y="186" text-anchor="middle" fill="#0f172a" font-size="10">commands</text>
</svg>

**Reading the architecture**

- Tasks report checkpoints to the supervisor, which kicks the internal and external watchdogs only when the required evidence is present.
- The internal watchdog covers a hung supervisor, and the external supervisor covers a failed MCU clock or a latched-up MCU, driving the safe-output line directly.
- The host runs its own chain (service watchdog, runtime watchdog, hardware timer), and the MCU and host monitor each other through heartbeat and command-timeout paths.

---

**Conclusion**

Good watchdog design starts from the hazard rather than the timer: define the safe state, calculate the fault reaction budget, and decide what evidence of progress is credible. Layered, independent watchdogs fed by conditional kicks catch hangs, runaway loops, and clock failures at different levels, while retained diagnostics, escalation policies, and tested reset paths turn each expiry into a controlled and explainable event. A watchdog that has been validated by fault injection under realistic load is a reliable availability mechanism, and where the hazard demands it, the same principles are implemented in certified safety hardware.

**Related Topics**

- Health monitoring and heartbeat patterns
- Functional safety standards and safety-rated monitoring (ISO 13849-1, IEC 61508, IEC 61800-5-2)
- AUTOSAR-style Watchdog Manager (alive, deadline, logical supervision)
- Real-time scheduling, priority inversion, and WCET analysis
- Fail-safe output design, brakes, and Safe Torque Off
- Brown-out detection and power-supply supervision
- Crash dump and post-mortem tooling (`pstore`, kdump, core dumps on embedded targets)
- Redundant and dual-channel controller architectures
- Fault injection and chaos testing for embedded and robotic systems
- Boot-loop protection, A/B firmware images, and recovery modes
- `ros2_control` hardware interface fault handling