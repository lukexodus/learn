## Watchdog Timers


### Overview

A **watchdog timer (WDT)** is a supervision mechanism that detects when a controller or a part of its software has stopped behaving as expected. In its simplest form it is a countdown timer that must be periodically reset ("kicked", "serviced", or "triggered") by the monitored function. If the reset does not arrive before the timer expires, the watchdog concludes that something has gone wrong and forces a predefined reaction: raising a fault, calling an error-handling routine, stopping the CPU, restarting the system, or driving outputs to a safe state.

In a PLC, watchdog mechanisms exist at several levels:

- **Scan (cycle) time watchdog:** supervises the duration of the scan cycle or of an individual task.
- **Hardware (CPU) watchdog:** an independent circuit that supervises the CPU firmware and operating system itself.
- **Communication and I/O watchdogs:** supervise the data exchange with remote I/O, drives, and other controllers.
- **Safety watchdogs:** supervise safety program execution and safety communication in certified safety controllers.

This reference covers the principles of watchdog operation, each watchdog type, configuration and sizing, platform-specific behavior, programming patterns, fault handling, diagnostics, and design guidelines. Exact parameter names, defaults, ranges, and fault reactions vary by manufacturer, CPU family, and firmware, so always confirm them in the vendor documentation.

**Key Points**

- A watchdog turns a silent failure (a program that hangs, loops, or stalls) into a detected and handled fault.
- The scan time watchdog limit must be larger than the realistic maximum scan time, with margin, but small enough to detect a runaway program quickly.
- A software watchdog supervised only by the same CPU that it protects cannot catch every failure. An independent hardware watchdog provides a higher level of supervision.
- Raising or disabling a watchdog to suppress a fault hides the cause rather than fixing it.
- Communication watchdogs protect against loss of the data link, so outputs do not remain energized on stale commands.
- Watchdogs are diagnostic and protective measures. They do not replace certified safety functions, which require safety-rated hardware and software designed to the applicable functional safety standards.

### Operating Principle

#### Basic Mechanism

A watchdog is a down-counter (or an up-counter compared with a limit) that is loaded with a **timeout value** $T_{wd}$ and runs continuously. A **service event** reloads the counter. If the counter reaches zero (or the limit) before the next service event, the watchdog **expires** and triggers its reaction.

The supervision condition for a periodic function with maximum interval $T_{max}$ between service events is:

$$T_{max} < T_{wd}$$

For reliable operation without nuisance trips, a design margin is applied:

$$T_{wd} \ge k \cdot T_{max}, \quad k > 1$$

A common design convention is $k \ge 2$ for scan time watchdogs [Inference: this is a rule of thumb, not a universal standard, and the appropriate margin depends on the application and on the platform's diagnostics].

#### State Behavior

```mermaid
stateDiagram-v2
    [*] --> Running
    Running --> Running: Service event received before timeout (counter reloaded)
    Running --> Expired: Counter reaches limit without service event
    Expired --> FaultReaction: Trigger configured reaction
    FaultReaction --> SafeState: Outputs to safe state, CPU stop, or fault routine
    SafeState --> Running: Fault cleared and restart (manual or automatic, platform dependent)
```

#### Timing Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Watchdog Counter Behavior (svg_diagram)</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Watchdog Counter Behavior (svg_diagram)</text>
<line x1="60" y1="270" x2="740" y2="270" stroke="#333333" stroke-width="1.8" marker-end="url(#wdarrow)" />
<line x1="60" y1="270" x2="60" y2="50" stroke="#333333" stroke-width="1.8" marker-end="url(#wdarrow)" />
<text x="740" y="292" text-anchor="end" font-size="11" fill="#333333">Time</text>
<text x="48" y="48" text-anchor="end" font-size="11" fill="#333333">Remaining</text>
<text x="48" y="62" text-anchor="end" font-size="11" fill="#333333">time</text>
<line x1="60" y1="80" x2="740" y2="80" stroke="#888888" stroke-width="1" stroke-dasharray="5 4" />
<text x="68" y="74" font-size="11" fill="#444444">Timeout T_wd (counter reload value)</text>
<polyline points="60,80 200,270" fill="none" stroke="#1a56db" stroke-width="2.2" />
<line x1="200" y1="270" x2="200" y2="80" stroke="#1a56db" stroke-width="1.2" stroke-dasharray="3 3" />
<polyline points="200,80 340,270" fill="none" stroke="#1a56db" stroke-width="2.2" />
<polyline points="340,270 340,80" fill="none" stroke="#1a56db" stroke-width="1.2" stroke-dasharray="3 3" />
<polyline points="340,80 480,270" fill="none" stroke="#1a56db" stroke-width="2.2" />
<polyline points="480,80 620,270" fill="none" stroke="#c0392b" stroke-width="2.2" />
<circle cx="620" cy="270" r="7" fill="#c0392b" />
<text x="200" y="305" text-anchor="middle" font-size="11" fill="#111111">Service</text>
<text x="340" y="305" text-anchor="middle" font-size="11" fill="#111111">Service</text>
<text x="480" y="305" text-anchor="middle" font-size="11" fill="#111111">Missed service</text>
<text x="620" y="305" text-anchor="middle" font-size="11" fill="#c0392b" font-weight="bold">Expiry: fault reaction</text>
<text x="400" y="160" font-size="11" fill="#444444">Service events reload the counter</text>
<text x="400" y="176" font-size="11" fill="#444444">before it reaches zero.</text>
</svg>

### Watchdog Categories in PLCs

| Category | What It Supervises | Typical Reaction on Expiry |
| --- | --- | --- |
| Scan time (cycle) watchdog | Duration of the cyclic program scan | Call a time-fault handler, or stop the CPU and set outputs to the fault state |
| Task watchdog | Execution time of an individual periodic, event, or continuous task | Task fault, optional fault routine, possible CPU fault |
| Hardware (CPU) watchdog | CPU firmware, operating system, and hardware health | Hardware reset or CPU halt; outputs to defined state |
| Backplane / local I/O watchdog | Communication across the rack or backplane | Module fault, outputs to fault state |
| Fieldbus / remote I/O watchdog | Cyclic data exchange with distributed I/O and drives | Remote outputs to safe state or hold; connection fault |
| Network / application heartbeat | Liveness of a peer controller, HMI, or SCADA server | Application-defined: alarm, mode change, or shutdown |
| Motion / drive watchdog | Command updates to a drive or axis | Drive stop, torque off, or fault |
| Safety watchdog | Safety task execution and safety communication | Safe state (for example, safe torque off); requires safety-rated design |

### Scan Time Watchdog

#### Purpose

The scan time watchdog detects programs that take too long to execute: infinite loops, runaway jumps, unexpectedly heavy computation, or a CPU that is overloaded by communications. A free-running scan that never finishes would otherwise leave outputs frozen at their last values while the process continues.

#### Operation

1. At the start of each scan (or task execution), the CPU loads the watchdog counter with the configured limit.
2. The program, I/O update, and service phases run.
3. At the end of the scan, the watchdog is reset.
4. If the scan does not complete before the limit, the CPU treats this as a **scan time violation**.

The scan time relationship is:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{svc}$$

and the watchdog condition is:

$$T_{scan,max} < T_{wd}$$

where $T_{in}$ is the input update time, $T_{prog}$ the program execution time, $T_{out}$ the output update time, and $T_{svc}$ the service time (communications and housekeeping).

Note that on multi-task controllers, the elapsed time of a low-priority task includes the time during which higher-priority tasks interrupt it. The watchdog for that task may count elapsed time, not pure execution time, depending on the platform.

#### Configuration Parameters

| Parameter | Description | Notes |
| --- | --- | --- |
| Watchdog time (limit) | Maximum allowed scan or task time | Typically configurable from milliseconds to seconds, varying by platform |
| Reaction | What happens on expiry | Stop, fault routine, or log only (platform dependent) |
| Fault routine / error handler | User code executed on a time fault | Platform dependent availability |
| Tolerated violations | Number of consecutive or total overruns permitted before a fault | Available on some platforms for periodic tasks |
| Task priority and period | Affects how much time a task can use | Interacts with the watchdog of lower-priority tasks |

#### Sizing the Watchdog Limit

**Step 1:** Measure the maximum scan time $T_{scan,max}$ under realistic worst-case load (all machine modes, peak communications).

**Step 2:** Choose the watchdog limit with margin.

$$T_{wd} = k \cdot T_{scan,max}$$

**Step 3:** Check the upper bound against the process requirement. The watchdog limit adds to the time a runaway scan can persist before detection, so it must not exceed the tolerable fault-detection time $T_{detect}$:

$$T_{wd} \le T_{detect}$$

**Example**

A machine has a measured maximum scan time of 22.5 ms. Choosing $k = 2$:

$$T_{wd} = 2 \times 22.5\,\text{ms} = 45\,\text{ms}$$

A limit of 50 ms would be a practical standard value. If the process can tolerate a frozen controller for at most 100 ms, then $50 \le 100$ holds and the choice is acceptable.

**Utilization of the watchdog:**

$$U_{wd} = \frac{T_{scan,max}}{T_{wd}} = \frac{22.5}{50} = 0.45$$

A value of about 0.5 or lower is a common design target [Inference: convention, not a universal standard].

### Hardware (CPU) Watchdog

#### Purpose

A software scan watchdog is itself executed by the CPU firmware. If the CPU or operating system freezes, a software watchdog may freeze with it. A **hardware watchdog** is a separate circuit (or an independent timer peripheral) that must be serviced by firmware within a fixed time. If the firmware stalls, the circuit forces a reset or places the CPU in a defined state, independent of what the main software is doing.

#### Typical Characteristics

- Implemented in silicon or in a separate supervisory device, often with its own clock source.
- Timeout usually fixed or configurable only by the manufacturer, and not accessible to the user program [Inference: common but varies by product].
- Triggers a CPU reset, halt, or fault LED (for example, a "hardware fault" or "system fault" indicator).
- Often combined with voltage supervision (brown-out detection) and memory integrity checks.
- Frequently supports **windowed** operation (see below) in higher-integrity designs.

#### Windowed Watchdog

A **windowed watchdog** requires the service event to arrive within a defined time window, neither too early nor too late. This detects both a stalled program (late service) and a runaway program that services the watchdog too often (early service), for example, because a loop continuously kicks it.

$$T_{open} \le T_{service} \le T_{close}$$

```mermaid
flowchart LR
    A["Counter starts at reload value"] --> B{"Service event arrives"}
    B -- "Before window opens (too early)" --> C["Fault: premature service"]
    B -- "Inside window" --> D["Counter reloaded, normal operation"]
    B -- "After window closes (too late)" --> E["Fault: timeout"]
```

#### Question-and-Answer (Challenge-Response) Watchdog

Some safety-oriented designs use an external monitor that sends a question (a random or sequence-based challenge) to the CPU, which must return the correct answer within the allowed time. This verifies not only that the CPU is alive but also that its logic and arithmetic function correctly. [Inference: this scheme is typical of safety-integrity-level designs and is not present in all PLCs.]

### Communication and I/O Watchdogs

#### Purpose

Distributed I/O, drives, and peer controllers exchange data cyclically. If the connection is lost (cable break, switch failure, node crash), the receiving device would otherwise keep using the last received data. Outputs could remain energized on a stale command. A **communication watchdog** (also called a **connection timeout** or **fail-safe timer**) detects the absence of valid data within a set time and triggers a defined reaction.

#### Timeout Calculation

The watchdog time must tolerate a number of lost or delayed cyclic messages. For a connection with update period $T_{upd}$ and a tolerated number of consecutive missed updates $n$:

$$T_{wd,comm} = n \cdot T_{upd}$$

Some protocols define the multiplier explicitly. For example, industrial Ethernet protocols commonly express the connection timeout as a multiple of the update interval [Inference: the exact parameter names and ranges are protocol- and vendor-specific].

**Example**

A remote I/O module is updated every 8 ms and the design tolerates 3 consecutive missed packets:

$$T_{wd,comm} = 3 \times 8\,\text{ms} = 24\,\text{ms}$$

The trade-off is that a small $n$ gives fast fault detection but risks nuisance trips on brief network disturbances, while a large $n$ tolerates glitches but extends the time that outputs remain in an uncontrolled state.

#### Reactions

Remote output devices commonly support a **fault mode** (also called a failsafe or substitute behavior) per channel or per module:

| Fault Mode | Behavior |
| --- | --- |
| Turn OFF / de-energize | Output goes to zero or OFF |
| Hold last state | Output keeps the last received value |
| Substitute value | Output goes to a predefined value |

The appropriate choice depends on the process. De-energize is the most common selection for actuators where loss of control should stop motion, while hold-last-state may be appropriate where abrupt changes are harmful (for example, a valve in a continuous process). Defaults and the available options vary by product.

#### Examples by Technology

- **Industrial Ethernet I/O (for example, EtherNet/IP, PROFINET, EtherCAT, Modbus TCP):** each defines a connection or process-data watchdog with a configurable timeout on the device and/or the controller. Names differ, such as Requested Packet Interval multiplier on EtherNet/IP, watchdog factor on PROFINET, and SM watchdog on EtherCAT. Confirm parameters in the relevant specification and device manual.
- **Serial protocols (for example, Modbus RTU, PROFIBUS):** response timeouts and bus watchdogs detect silent nodes.
- **Drives:** a communication loss timer in the drive stops the motor or goes to a configured fault state if the controller stops sending commands.

### Heartbeat and Application-Level Watchdogs

A **heartbeat** is a counter or toggle bit that one device increments or toggles at regular intervals so a peer can detect that it is alive. An application-level watchdog supervises a function that the built-in watchdogs do not cover, for example, a SCADA server, an HMI, or a peer controller.

#### Heartbeat Monitoring Pattern

**Example**

```iecst
(* Heartbeat supervision: the peer increments Peer_Heartbeat once per second *)
VAR
    Peer_Heartbeat      : UINT;          (* written by the remote system *)
    Last_Heartbeat      : UINT;
    Heartbeat_Timer     : TON;
    Comm_Fault          : BOOL;
END_VAR

(* Restart the timer whenever the heartbeat value changes *)
IF Peer_Heartbeat <> Last_Heartbeat THEN
    Last_Heartbeat := Peer_Heartbeat;
    Heartbeat_Timer(IN := FALSE);        (* reset *)
END_IF;

(* Timer runs continuously; expiry means no heartbeat change within the timeout *)
Heartbeat_Timer(IN := TRUE, PT := T#5s);
Comm_Fault := Heartbeat_Timer.Q;
```

In this pattern, the timer is reset on each heartbeat change and expires if no change is observed for 5 seconds. In a real project, the reset and run commands should be structured so the timer is deterministic on the target platform, for example by using a retriggerable timer function block or an explicit elapsed-time comparison.

#### Heartbeat Sending Pattern

```iecst
(* Send a heartbeat to a peer once per second *)
VAR
    Tick_Timer      : TON;
    My_Heartbeat    : UINT;
END_VAR

Tick_Timer(IN := NOT Tick_Timer.Q, PT := T#1s);
IF Tick_Timer.Q THEN
    My_Heartbeat := My_Heartbeat + 1;     (* wraps at 65535, which is acceptable for change detection *)
END_IF;
```

#### Best Practices for Heartbeats

- Supervise a **changing** value, not a static "alive" flag, so a frozen value is detected.
- Choose the timeout as a multiple of the sending period to tolerate occasional delays.
- Define the reaction explicitly (alarm, switch to a local or degraded mode, controlled stop).
- Make the sender's heartbeat come from the logic that actually does the work, not from an independent timer that keeps running while the real function has failed.

### Software Watchdog Patterns in the User Program

A user-level watchdog supervises a specific sequence, such as a step in a state machine or a long operation.

#### Step Timeout Supervision

**Example**

```iecst
(* State machine step with a timeout: if the conveyor does not reach the sensor within 10 s, fault *)
CASE Step OF
    10: (* Start conveyor and wait for part *)
        Conveyor_Run := TRUE;
        Step_Timer(IN := TRUE, PT := T#10s);
        IF Part_Sensor THEN
            Step_Timer(IN := FALSE);
            Step := 20;
        ELSIF Step_Timer.Q THEN
            Conveyor_Run := FALSE;
            Fault_Code   := 101;     (* Step 10 timeout *)
            Step         := 900;     (* Fault state *)
        END_IF;

    900: (* Fault state *)
        Conveyor_Run := FALSE;
        IF Reset_PB THEN
            Fault_Code := 0;
            Step_Timer(IN := FALSE);
            Step := 0;
        END_IF;
END_CASE;
```

#### Program Liveness Counter

A counter incremented once per scan can be compared by another task or an external supervisor. If the counter stops changing, the main program is not executing. This detects a stopped task even when the CPU as a whole is still running.

```iecst
(* Executed once per cycle in the main task *)
Scan_Counter := Scan_Counter + 1;

(* Executed in a separate supervising task or by an external system *)
IF Scan_Counter = Scan_Counter_Prev THEN
    No_Progress_Timer(IN := TRUE, PT := T#2s);
ELSE
    No_Progress_Timer(IN := FALSE);
    Scan_Counter_Prev := Scan_Counter;
END_IF;
Main_Task_Stalled := No_Progress_Timer.Q;
```

#### Servicing a Watchdog from the Program

Some platforms provide an instruction that **resets or retriggers the scan watchdog** from within the user program. It is used when a legitimately long operation (such as a long loop or a lengthy initialization routine) must exceed the normal scan time.

- Examples of such instructions include a watchdog reset instruction in many PLC families (names vary, such as "RE_TRIGR", "WDT", "WDT reset", or "Reset watchdog" in different ecosystems).
- Use of this instruction should be an exception and should be documented. Placing it indiscriminately inside loops defeats the watchdog's purpose, because a runaway loop that retriggers the watchdog is never detected.
- Prefer to restructure long operations into steps spread across multiple scans, rather than retriggering the watchdog.

### Platform-Specific Behavior

The following summaries are general. Parameter names, defaults, and reactions vary by model, firmware version, and configuration, so verify them in the manufacturer's documentation.

| Platform | Scan / Task Watchdog | Typical Reaction and Handling |
| --- | --- | --- |
| Siemens S7-1200/1500 | Maximum cycle time monitoring configured in the CPU properties (cycle monitoring time) | On violation, the CPU calls the time error organization block if loaded; if the limit is exceeded again or the block is absent, the CPU goes to STOP. A configurable minimum cycle time and a communication load percentage also exist |
| Siemens S7-300/400 | Scan cycle monitoring time in CPU parameters | Time error OB (for example, OB80) is called on first violation; CPU stops on repeated violation or if the OB is missing |
| Rockwell Logix 5000 | Per-task watchdog configured in task properties | On expiry, a major fault is generated (a task watchdog fault); a fault routine can handle it, otherwise the controller faults |
| Rockwell SLC 500 / MicroLogix | Watchdog value in the status file (a word in the S2 status file) | Exceeding the value causes a major fault (processor fault); a watchdog-reset instruction (such as `REF` or similar on certain families) can be used in user code [verify exact instruction for the processor] |
| Mitsubishi MELSEC | Watchdog timer setting in the PLC parameters; also a `WDT` instruction on some series | Exceeding the limit causes a watchdog timer error and CPU stop |
| Omron CJ/CP/NJ | Maximum cycle time setting with a "cycle time too long" fault; NJ/NX also supports task period exceeded detection | Exceeding the limit causes a fatal error and CPU stop (non-fatal for some task period exceeded conditions) |
| CODESYS-based runtimes | Per-task watchdog with time and sensitivity (number of tolerated exceedances) in the task configuration | Exceedance triggers a watchdog exception in the runtime, which stops or reacts according to the runtime configuration; behavior is vendor-adapted |

#### Siemens-Style Time Error Handling

In Siemens-style architectures, a scan time overrun first raises a **time error** event. If a handler organization block is present, it can run diagnostic code (for example, record the fault, set a flag, or reset an output) and let the CPU continue. If the cycle time is exceeded again, or if no handler exists, the CPU enters STOP. The handler is a place for diagnostics and controlled shutdown, not a place to hide the fault.

#### Logix-Style Task Watchdog

In Logix-style controllers, each task has its own watchdog value in the task properties. For a periodic task, the watchdog is separate from the task period: the period sets how often the task is scheduled, while the watchdog sets the longest time a single execution may take (including preemption by higher-priority tasks). If a task execution exceeds its watchdog, a major fault is generated that can be handled in the controller fault handler or program fault routine. A task overlap (the task triggering again before the previous run finishes) is a separate condition from a watchdog expiry, and it is typically reported through a task status indicator. The relationship between period, execution time, and watchdog should be configured so that:

$$T_{exec,max} < T_{period} \quad\text{and}\quad T_{exec,max} < T_{wd}$$

where $T_{exec,max}$ is the maximum elapsed execution time including interruptions by higher-priority tasks.

### Fault Reactions and Safe States

When a watchdog expires, the PLC's response determines the safety and recovery behavior of the machine. The possible reactions are:

| Reaction | Description | Considerations |
| --- | --- | --- |
| CPU STOP / fault | The CPU halts program execution and goes to a fault or stop state | Outputs follow their configured stop behavior; manual restart is usually required |
| Fault routine / error OB | User code runs to log the event and perform a controlled shutdown | Code must be short and must itself avoid long loops |
| CPU reset and restart | A hardware watchdog resets the CPU, followed by a cold or warm start | Startup logic must ensure a safe initial state |
| Outputs to safe state | All outputs go to OFF, hold, or substitute values per module configuration | Must be configured per module and checked during commissioning |
| Alarm only | The event is logged and annotated without stopping the CPU | Only suitable for non-critical conditions |

#### Output Behavior on Fault

Output modules typically provide configurable behavior when the CPU stops or the communication fails:

- **Outputs OFF** (de-energize): the most conservative option for most actuators.
- **Hold last state:** keeps the last commanded values, which may be dangerous if the process continues to run uncontrolled.
- **Substitute values:** predefined safe values per channel.

The choice should come from a risk assessment of each actuator, and it should be verified by actually inducing a watchdog fault during commissioning.

```mermaid
flowchart TD
    A["Watchdog expires"] --> B{"Reaction configured"}
    B -- "Fault routine / error OB present" --> C["Run diagnostic and controlled shutdown code"]
    B -- "No handler" --> D["CPU goes to STOP or fault state"]
    C --> E{"Condition cleared and permitted to continue?"}
    E -- "Yes" --> F["Resume cyclic execution"]
    E -- "No" --> D
    D --> G["Outputs follow configured fault behavior: OFF, hold, or substitute"]
    G --> H["Operator diagnoses cause and restarts"]
```

### Worked Example: Watchdog Budgeting

**Scenario.** A packaging machine uses a CPU with a configurable scan watchdog. Measurements under worst-case load show:

| Item | Value |
| --- | --- |
| $T_{in}$ | 1.5 ms |
| $T_{prog}$ (maximum) | 14 ms |
| $T_{out}$ | 1.0 ms |
| $T_{svc}$ (maximum, with HMI active) | 6 ms |

**Step 1: Maximum scan time**

$$T_{scan,max} = 1.5 + 14 + 1.0 + 6 = 22.5\,\text{ms}$$

**Step 2: Choose the watchdog limit**

With $k = 2$ the limit is 45 ms. The next standard setting is 50 ms:

$$T_{wd} = 50\,\text{ms}, \qquad U_{wd} = \frac{22.5}{50} = 0.45$$

**Step 3: Check the maximum time a stalled controller can leave outputs frozen**

A runaway scan is detected after at most $T_{wd}$ from the start of that scan. Adding the time for the fault reaction $T_{react}$ (stop and output fault state):

$$T_{detect,total} \approx T_{wd} + T_{react}$$

If $T_{react} = 5\,\text{ms}$:

$$T_{detect,total} \approx 50 + 5 = 55\,\text{ms}$$

If the machine's risk analysis tolerates up to 100 ms of uncontrolled operation, the setting is acceptable. If the tolerance were 40 ms, the watchdog would have to be reduced, which would require reducing the maximum scan time first (for example, by moving communications work out of the main task), since a limit below the realistic scan time would cause nuisance faults.

**Output**

| Quantity | Value | Result |
| --- | --- | --- |
| $T_{scan,max}$ | 22.5 ms | Measured |
| $T_{wd}$ | 50 ms | Selected |
| $U_{wd}$ | 0.45 | Within the 0.5 design target |
| $T_{detect,total}$ | 55 ms | Below the 100 ms tolerance |

### Python Simulation of a Watchdog

The following script simulates a periodic watchdog with a scan loop. One scan contains an unexpected long execution that exceeds the limit.

```python
# Simple watchdog simulation: each scan reports its duration (ms).
# The watchdog expires if a single scan exceeds the timeout.

WATCHDOG_MS = 50.0

scan_durations_ms = [18.2, 18.4, 18.1, 21.7, 18.3, 63.5, 18.2]

for n, duration in enumerate(scan_durations_ms, start=1):
    if duration > WATCHDOG_MS:
        print(f"Scan {n}: {duration:.1f} ms -> WATCHDOG EXPIRED, fault reaction triggered")
        break
    utilization = duration / WATCHDOG_MS * 100
    print(f"Scan {n}: {duration:.1f} ms -> OK (watchdog utilization {utilization:.1f}%)")
else:
    print("No watchdog expiry")
```

**Output**

```plaintext
Scan 1: 18.2 ms -> OK (watchdog utilization 36.4%)
Scan 2: 18.4 ms -> OK (watchdog utilization 36.8%)
Scan 3: 18.1 ms -> OK (watchdog utilization 36.2%)
Scan 4: 21.7 ms -> OK (watchdog utilization 43.4%)
Scan 5: 18.3 ms -> OK (watchdog utilization 36.6%)
Scan 6: 63.5 ms -> WATCHDOG EXPIRED, fault reaction triggered
```

In a real CPU, the expiry occurs at the moment the counter reaches the limit (at 50 ms into scan 6), not after the scan finishes. The simulation compares the final duration only to keep the example simple.

### Common Causes of Watchdog Faults

| Cause | Mechanism | Remedy |
| --- | --- | --- |
| Infinite or unbounded loop | `WHILE` or jump loop condition never becomes false | Bound all loops, add iteration counters and exit conditions |
| Long loops over large arrays | Execution exceeds limit in rare cases | Spread processing across multiple scans |
| Heavy computation or string handling | Floating-point, string, or file operations in the cyclic task | Move to a low-priority task or process in chunks |
| Communications flood | Many HMI, SCADA, or network requests increase service time | Reduce polling, limit communications time slice, review network traffic |
| Network storms or faulty devices | Excessive interrupts or traffic consume CPU time | Fix the network, segment, use managed switches |
| High-priority task too long | Starves lower-priority tasks so their elapsed time exceeds the watchdog | Shorten the high-priority task, adjust priorities and periods |
| Online edits or heavy debugging | Temporary scan time increase | Reduce during commissioning, allow margin during development |
| Hardware issues | Faulty CPU, backplane, or module | Check diagnostic buffer, replace hardware, review power supply |
| Watchdog set too low | Realistic maximum scan time was never measured | Measure under worst-case load and resize with margin |
| Rare program path | A seldom-executed branch is very long | Test all operating modes and measure each path |

### Diagnostics and Logging

- **Diagnostic buffer / fault log:** most CPUs record the fault type, time, and the program location or task when a watchdog fault occurs. Read this first.
- **Fault codes and fault status tags:** controllers expose major-fault type and code values (for example, a task watchdog fault code) that a program or HMI can display.
- **Status LEDs:** CPU fault, system fault, or watchdog LEDs indicate hardware-level faults.
- **Scan time statistics:** compare the recorded maximum scan time with the configured limit to see how close operation is to a trip.
- **Trending:** log maximum scan time and communication statistics over weeks. A slow upward drift predicts a future watchdog fault.
- **Fault handler data:** in fault routines or error OBs, capture the available event information (the interrupted task, the elapsed time, and a time stamp) before taking corrective action.

**Example (logging scan time warnings below the watchdog)**

```iecst
VAR_INPUT
    Scan_Max_Measured : TIME;     (* from the CPU or a monitor block *)
END_VAR
VAR_OUTPUT
    WD_Warning        : BOOL;
END_VAR
VAR CONSTANT
    WD_Limit          : TIME := T#50ms;
    WD_Warn_Level     : TIME := T#35ms;    (* warn at 70 percent of the limit *)
END_VAR

WD_Warning := Scan_Max_Measured > WD_Warn_Level;
```

A warning threshold below the hardware limit gives maintenance a chance to act before a stop occurs. The 70 percent level here is an example, and the appropriate level is application-specific.

### Troubleshooting Watchdog Problems

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| CPU stops with a scan time or watchdog fault at random intervals | Rare long scan, communication spikes | Log maximum scan time, correlate with HMI and network events, raise the limit only after identifying the cause |
| Fault occurs after a program download or online edit | Added code or increased load, or temporary download load | Re-measure scan time, check program for new loops |
| Fault only in a specific machine mode | Long code path in that mode | Measure scan time in every mode |
| Task watchdog fault but the scan time looks normal | A higher-priority task preempts the faulting task | Check task priorities and periods, measure elapsed (not just execution) time |
| Repeated nuisance faults on a distributed I/O node | Communication watchdog too tight or network jitter | Review timeout multiplier, check cabling and switches, measure packet jitter |
| Outputs stay energized after the communication cable is removed | Hold-last-state mode or no communication watchdog configured | Configure the connection timeout and output fault mode |
| System resets unexpectedly with no program fault | Hardware watchdog or power supply issue | Check power quality, firmware version, and hardware diagnostics |
| Controller never faults despite a stuck program | Watchdog retriggered inside the loop, or the watchdog disabled | Review use of watchdog-reset instructions, restore the supervision |
| Fault after restart each time | Startup logic exceeds the watchdog (for example, large initialization) | Split initialization over multiple scans or use a startup block with a separate time budget |

### Design Guidelines and Best Practices

1. **Measure before configuring.** Set the watchdog from the measured worst-case scan time, not from a guess.
2. **Keep a margin, but not an excessive one.** A limit that is much larger than needed lengthens the time a runaway program goes undetected.
3. **Never disable a watchdog to remove a fault.** Find and correct the cause.
4. **Use hardware watchdogs for CPU-level supervision** and do not rely on software supervision of itself.
5. **Configure communication watchdogs on every distributed connection** that controls outputs, and set a deliberate output fault mode.
6. **Choose fault modes per actuator** based on a risk assessment, and test them during commissioning by inducing actual faults.
7. **Prefer restructuring over retriggering.** Break long operations into steps spread across scans rather than resetting the watchdog inside loops.
8. **Bound every loop.** Provide a maximum iteration count and an exit condition.
9. **Keep fault routines short and deterministic,** and avoid code in a fault handler that itself can overrun.
10. **Supervise changing values for heartbeats,** not static flags.
11. **Set warning thresholds below the trip limit** and trend scan time statistics.
12. **Document the configuration:** watchdog limits, task periods, priorities, communication timeouts, and output fault modes belong in the project records.
13. **Re-verify after changes** to the program, hardware, network, or firmware, since timing margins can shift.
14. **Use certified safety systems for safety functions.** Standard watchdogs are not a substitute for safety controllers, safety-rated I/O, and hardwired safety circuits designed to the applicable functional safety standards (for example, those governing machinery safety and functional safety of programmable electronic systems).

### Common Pitfalls

1. **Setting the watchdog by trial and error** until the fault disappears, which leaves no margin.
2. **Confusing task period with task watchdog.** The period is the scheduling interval, while the watchdog is the longest allowed execution time.
3. **Ignoring preemption.** A low-priority task's elapsed time includes the time consumed by higher-priority tasks.
4. **Assuming the hardware watchdog protects the process.** It protects the controller's own operation, and it does not detect a wrong but running program.
5. **Leaving remote outputs on hold-last-state** when loss of control should de-energize them.
6. **Testing only with an empty network.** Real communication load increases service time and can trigger faults only in production.
7. **Forgetting the startup phase,** where initialization may run longer than a normal scan.
8. **Relying on a single heartbeat flag that never changes,** which cannot reveal a frozen sender.
9. **Treating the watchdog as a safety function.** Its reaction time, diagnostic coverage, and integrity are not those of a certified safety system unless the product is specifically safety-rated and configured as such.

**Conclusion**

Watchdog timers convert silent failures into detected, handled faults. The scan time watchdog protects against runaway or overloaded programs, the hardware watchdog supervises the CPU itself, communication watchdogs protect against stale data and lost links, and heartbeat patterns extend supervision to the application level. Effective use depends on sizing each timeout from measured worst-case timing, choosing deliberate and tested fault reactions and output fault modes, and avoiding practices that defeat supervision, such as raising the limit blindly or retriggering inside loops. Because parameter names, defaults, and reactions vary across manufacturers, CPU families, and firmware versions, each project should verify its watchdog configuration against the documentation for its exact hardware and confirm it by inducing faults during commissioning.

**Related Topics**

- Scan time measurement and optimization
- Constant (fixed) cycle time and task overrun handling
- Periodic, event, and interrupt task configuration and priorities
- Input and output image tables and output fault modes
- Fault routines, error organization blocks, and major/minor fault handling
- Fieldbus connection timeouts and Requested Packet Interval multipliers
- Safe states, fail-safe design, and output hold/substitute behavior
- Hardware watchdog, brown-out detection, and power supervision
- Functional safety controllers, safety I/O, and safe communication watchdogs
- Heartbeat design between controllers, HMI, and SCADA
- Diagnostic buffers, fault logging, and predictive maintenance trending
- Cold start, warm start, and startup initialization behavior