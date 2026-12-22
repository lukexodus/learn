## Real Time Kernel and Task Configuration


### Overview

PC-based control platforms run PLC logic on general-purpose x86 or ARM hardware. A **real-time kernel** (or real-time extension) guarantees that the PLC runtime executes its cyclic logic at precise, repeatable intervals, even while the same machine hosts HMIs, databases, or network services. **Task configuration** is the engineering step that maps PLC programs to scheduled tasks. It defines each task's period, priority, CPU core, watchdog, and I/O update behavior.

This topic covers:

- Real-time theory: latency, jitter, utilization, and response-time analysis.
- Real-time architectures on PCs.
- Platform preparation for Windows and Linux hosts.
- Task configuration in **Beckhoff TwinCAT 3** and **CODESYS**.
- Task design methodology, inter-task data consistency, watchdogs, measurement, and troubleshooting.

**Key Points**

- Determinism comes from the combination of OS scheduler, hardware configuration, and task design. A single weak link breaks it.
- A task that runs correctly on the bench can fail in production if CPU load, interrupts, or power management differ.
- Behavior, defaults, and limits described below can vary by product version, hardware, and configuration. Always verify against the documentation of the installed version.

---

### Real-Time Fundamentals

#### Real-Time Classes

| Class | Definition | PLC Relevance |
| --- | --- | --- |
| Hard real-time | A missed deadline is a system failure | Motion control, safety-related functions, high-speed synchronization |
| Firm real-time | A late result is useless but not catastrophic | Process control loops, fieldbus data exchange |
| Soft real-time | A late result has degraded value | Visualization, logging, diagnostics |

#### Key Timing Terms

| Term | Definition |
| --- | --- |
| Period ($T$) | Nominal time between consecutive task activations |
| Execution time ($C$) | CPU time the task needs per activation |
| Deadline ($D$) | Latest allowed completion time after activation (commonly $D = T$ for cyclic PLC tasks) |
| Response time ($R$) | Time from activation to completion, including preemption by higher-priority tasks |
| Latency | Delay between the intended activation instant (timer tick or interrupt) and the moment the task actually starts |
| Jitter | Variation of the actual activation (or completion) instant around its ideal instant |
| Cycle overrun | An activation in which execution has not finished when the next period begins |

**Timing relationships**

The cycle time of a task driven by a base tick is an integer multiple of that tick:

$$T_{cycle} = N_{ticks} \times T_{base}$$

The jitter of the $k$-th activation, relative to the first activation time $t_0$, and the peak-to-peak jitter over a measurement window are:

$$J_k = t_k - (t_0 + kT)$$



$$J_{pp} = \max_k J_k - \min_k J_k$$

A common approximation for the worst-case reaction time from a physical input change to the corresponding output change in a synchronously scheduled system is:

$$t_{react,max} \approx t_{in} + 2T_{task} + t_{bus} + t_{out}$$

Here $t_{in}$ and $t_{out}$ are the input and output hardware delays. $t_{bus}$ is the fieldbus transfer delay. The factor of 2 reflects that a change may arrive just after the task sampled its inputs. The exact figure depends on I/O architecture and synchronization.

---

### Real-Time Strategies on PC Hardware

A general-purpose operating system (GPOS) such as stock Windows or Linux schedules for throughput and fairness. Drivers, interrupts, and power management can delay a task by milliseconds. PC-based control therefore uses one of several strategies.

| Approach | How determinism is achieved | Examples | Trade-offs |
| --- | --- | --- | --- |
| Real-time extension (co-kernel) | A separate real-time scheduler runs beside the GPOS, owns the timer interrupt on reserved cores, and runs PLC tasks outside the GPOS scheduler | TwinCAT 3 on Windows; CODESYS Control RTE on Windows (details version-dependent) | Vendor-specific drivers and hardware compatibility |
| Fully preemptible Linux | The PREEMPT_RT kernel configuration (in mainline Linux since 6.12) makes most kernel code preemptible. The PLC runtime uses real-time scheduling policies such as `SCHED_FIFO` | CODESYS Control for Linux SL; TwinCAT/BSD uses the TwinCAT real-time concept on a FreeBSD-based host | Requires careful CPU isolation and BIOS tuning |
| Dedicated RTOS | A purpose-built RTOS schedules the PLC runtime | VxWorks, QNX-based runtimes | Licensing, separate HMI platform |
| Hypervisor partitioning | The real-time runtime runs in an isolated partition with dedicated cores | Commercial real-time hypervisors | Configuration complexity |
| Plain GPOS (no real-time extension) | None; the runtime competes with all other processes | CODESYS Control Win SL (soft PLC) | Suitable for simulation, commissioning, and non-critical logic only |

```mermaid
flowchart TB
    subgraph HW["Multicore PC Hardware"]
        direction LR
        subgraph GP["Cores 0..k - General-Purpose OS"]
            OS["Windows / Linux / BSD"]
            UI["HMI, Engineering Tools, Network Services"]
        end
        subgraph RT["Cores k+1..n - Real-Time Domain"]
            K["Real-Time Kernel / Scheduler"]
            T1["Task A - 1 ms - High Priority"]
            T2["Task B - 10 ms - Medium Priority"]
            T3["Task C - Freewheeling - Low Priority"]
        end
    end
    NIC["Real-Time Ethernet Driver / Fieldbus Master"]
    IO["Distributed I/O Devices"]
    OS --- UI
    K --> T1
    K --> T2
    K --> T3
    RT --> NIC
    NIC --> IO
```

**Key Points**

- Dedicating (isolating) CPU cores to the real-time domain is the most effective single measure for reducing jitter.
- Real-time Ethernet drivers bypass the GPOS network stack, so fieldbus frames are not delayed by general networking traffic.

---

### Anatomy of a Cyclic Task Execution

A cyclic PLC task repeats a fixed sequence. The **process image** is a memory area that holds a consistent copy of input and output values for the duration of one task execution. The sequence is:

1. The scheduler activates the task at its period boundary.
2. Input values are copied into the process image.
3. The program organization units (POUs) assigned to the task execute in their configured order.
4. Output values are copied from the process image to the I/O system.
5. The task sleeps until the next activation. If the next activation is already due, a cycle overrun is registered.

```mermaid
flowchart TD
    A([Timer tick / period start]) --> B[Read inputs from process image]
    B --> C[Execute POUs in configured order]
    C --> D[Write outputs to process image]
    D --> E{Finished before next tick?}
    E -- Yes --> F[Sleep until next period]
    E -- No --> G[Cycle overrun: set flag, increment counter]
    G --> H{Watchdog limit exceeded?}
    H -- Yes --> I[Fault: stop application / enter safe state]
    H -- No --> A
    F --> A
```

---

### Preemptive Fixed-Priority Scheduling

Both TwinCAT and CODESYS use **preemptive, fixed-priority scheduling**. A ready task with a higher priority immediately preempts a running task with a lower priority. In both products a numerically lower priority number means higher priority, although the numeric ranges differ.

The following timeline shows three periodic tasks:

- Fast: $T = 2$ ms, $C = 0.5$ ms.
- Medium: $T = 5$ ms, $C = 1.5$ ms.
- Slow: $T = 10$ ms, $C = 4$ ms.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Preemptive Fixed-Priority Task Timeline (svg_diagram)</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" stroke="#999999" />
<text x="390" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#111111">Preemptive Fixed-Priority Task Timeline (svg_diagram)</text>
<rect x="110" y="40" width="600" height="46" fill="#f3f3f3" />
<rect x="110" y="100" width="600" height="46" fill="#f3f3f3" />
<rect x="110" y="160" width="600" height="46" fill="#f3f3f3" />
<text x="8" y="62" font-size="12" font-weight="bold" fill="#111111">Fast task</text>
<text x="8" y="77" font-size="11" fill="#333333">T=2, C=0.5</text>
<text x="8" y="122" font-size="12" font-weight="bold" fill="#111111">Medium task</text>
<text x="8" y="137" font-size="11" fill="#333333">T=5, C=1.5</text>
<text x="8" y="182" font-size="12" font-weight="bold" fill="#111111">Slow task</text>
<text x="8" y="197" font-size="11" fill="#333333">T=10, C=4</text>
<rect x="110" y="54" width="30" height="26" fill="#4caf50" stroke="#1b5e20" />
<rect x="230" y="54" width="30" height="26" fill="#4caf50" stroke="#1b5e20" />
<rect x="350" y="54" width="30" height="26" fill="#4caf50" stroke="#1b5e20" />
<rect x="470" y="54" width="30" height="26" fill="#4caf50" stroke="#1b5e20" />
<rect x="590" y="54" width="30" height="26" fill="#4caf50" stroke="#1b5e20" />
<rect x="140" y="114" width="90" height="26" fill="#2196f3" stroke="#0d47a1" />
<rect x="410" y="114" width="60" height="26" fill="#2196f3" stroke="#0d47a1" />
<rect x="500" y="114" width="30" height="26" fill="#2196f3" stroke="#0d47a1" />
<rect x="260" y="174" width="90" height="26" fill="#ff9800" stroke="#e65100" />
<rect x="380" y="174" width="30" height="26" fill="#ff9800" stroke="#e65100" />
<rect x="530" y="174" width="60" height="26" fill="#ff9800" stroke="#e65100" />
<rect x="620" y="174" width="60" height="26" fill="#ff9800" stroke="#e65100" />
<path d="M110,52 l-4,-9 h8 z" fill="#c62828" />
<path d="M230,52 l-4,-9 h8 z" fill="#c62828" />
<path d="M350,52 l-4,-9 h8 z" fill="#c62828" />
<path d="M470,52 l-4,-9 h8 z" fill="#c62828" />
<path d="M590,52 l-4,-9 h8 z" fill="#c62828" />
<path d="M110,112 l-4,-9 h8 z" fill="#c62828" />
<path d="M410,112 l-4,-9 h8 z" fill="#c62828" />
<path d="M110,172 l-4,-9 h8 z" fill="#c62828" />
<line x1="110" y1="225" x2="710" y2="225" stroke="#111111" stroke-width="1.5" />
<line x1="110" y1="225" x2="110" y2="231" stroke="#111111" />
<line x1="170" y1="225" x2="170" y2="231" stroke="#111111" />
<line x1="230" y1="225" x2="230" y2="231" stroke="#111111" />
<line x1="290" y1="225" x2="290" y2="231" stroke="#111111" />
<line x1="350" y1="225" x2="350" y2="231" stroke="#111111" />
<line x1="410" y1="225" x2="410" y2="231" stroke="#111111" />
<line x1="470" y1="225" x2="470" y2="231" stroke="#111111" />
<line x1="530" y1="225" x2="530" y2="231" stroke="#111111" />
<line x1="590" y1="225" x2="590" y2="231" stroke="#111111" />
<line x1="650" y1="225" x2="650" y2="231" stroke="#111111" />
<line x1="710" y1="225" x2="710" y2="231" stroke="#111111" />
<text x="110" y="246" font-size="11" text-anchor="middle" fill="#111111">0</text>
<text x="170" y="246" font-size="11" text-anchor="middle" fill="#111111">1</text>
<text x="230" y="246" font-size="11" text-anchor="middle" fill="#111111">2</text>
<text x="290" y="246" font-size="11" text-anchor="middle" fill="#111111">3</text>
<text x="350" y="246" font-size="11" text-anchor="middle" fill="#111111">4</text>
<text x="410" y="246" font-size="11" text-anchor="middle" fill="#111111">5</text>
<text x="470" y="246" font-size="11" text-anchor="middle" fill="#111111">6</text>
<text x="530" y="246" font-size="11" text-anchor="middle" fill="#111111">7</text>
<text x="590" y="246" font-size="11" text-anchor="middle" fill="#111111">8</text>
<text x="650" y="246" font-size="11" text-anchor="middle" fill="#111111">9</text>
<text x="710" y="246" font-size="11" text-anchor="middle" fill="#111111">10</text>
<text x="410" y="266" font-size="12" text-anchor="middle" fill="#111111">Time (ms)</text>
<path d="M130,292 l-4,-9 h8 z" fill="#c62828" />
<text x="140" y="291" font-size="11" fill="#111111">= job release</text>
<rect x="250" y="282" width="12" height="12" fill="#4caf50" stroke="#1b5e20" />
<text x="268" y="291" font-size="11" fill="#111111">Fast (highest priority)</text>
<rect x="410" y="282" width="12" height="12" fill="#2196f3" stroke="#0d47a1" />
<text x="428" y="291" font-size="11" fill="#111111">Medium</text>
<rect x="500" y="282" width="12" height="12" fill="#ff9800" stroke="#e65100" />
<text x="518" y="291" font-size="11" fill="#111111">Slow (lowest priority)</text>
<text x="390" y="318" font-size="11" text-anchor="middle" fill="#333333">The Medium job released at 5 ms is preempted at 6 ms by Fast and resumes at 6.5 ms; the Slow job completes at 9.5 ms.</text>
</svg>

---

### Platform Preparation

Real-time kernels cannot compensate for hardware or firmware that introduces unbounded delays. Prepare the platform before configuring tasks.

#### BIOS/UEFI Settings

Option names differ between vendors.

| Setting | Recommended direction | Reason |
| --- | --- | --- |
| CPU power states (C-states, C1E) | Disable or limit to C1 | Wake-up from deep idle adds latency |
| Dynamic frequency scaling (SpeedStep/EIST, P-states) | Disable | Frequency transitions change execution time |
| Turbo boost | Disable (typical for deterministic timing) | Variable clock speed changes execution time |
| Simultaneous multithreading (Hyper-Threading) | Often disabled for real-time cores | Sibling threads share execution resources |
| Legacy USB emulation and unused devices | Disable | Reduces System Management Interrupt (SMI) sources |
| Virtualization features | Enable only when a hypervisor is actually used | Some real-time kernels have restrictions with virtualization |

A **System Management Interrupt (SMI)** is a firmware-level interrupt that suspends the OS and cannot be seen or controlled from software. SMIs are a frequent cause of unexplained latency spikes.

#### Windows Host (TwinCAT, CODESYS Control RTE)

- Select the High Performance power plan and disable USB selective suspend and CPU core parking.
- Disable Fast Startup and schedule updates outside production hours.
- Keep the number of third-party drivers, background agents, and antivirus real-time scanning on the real-time system to a minimum.
- Check the vendor's documentation for compatibility with Windows virtualization-based security features (such as Memory Integrity) and Hyper-V. Compatibility is version-dependent.

#### Linux Host (CODESYS Control for Linux SL, PREEMPT_RT)

Verify that the running kernel is a real-time kernel:

```bash
uname -v | grep -i "PREEMPT_RT"
```

Typical kernel command-line parameters (GRUB) isolate cores 2 and 3 for real-time use:

```bash
# /etc/default/grub (example for a 4-core CPU; adapt to hardware)
GRUB_CMDLINE_LINUX="isolcpus=2-3 nohz_full=2-3 rcu_nocbs=2-3 irqaffinity=0-1 processor.max_cstate=1 intel_idle.max_cstate=0"
```

| Parameter | Effect |
| --- | --- |
| `isolcpus=2-3` | Removes cores 2 and 3 from general scheduler balancing |
| `nohz_full=2-3` | Suppresses the periodic scheduler tick on those cores when one task runs |
| `rcu_nocbs=2-3` | Moves RCU callback processing off the isolated cores |
| `irqaffinity=0-1` | Routes default hardware interrupts to the housekeeping cores |
| `processor.max_cstate`, `intel_idle.max_cstate` | Limit CPU idle-state depth |

Route a specific interrupt to housekeeping cores 0 and 1 (bitmask `3`), then pin and prioritize a process:

```bash
echo 3 | sudo tee /proc/irq/<IRQ_NUMBER>/smp_affinity
sudo taskset -cp 2,3 <PID>
sudo chrt -f -p 80 <PID>
```

The `kernel.sched_rt_runtime_us` setting reserves a fraction of each period for non-real-time tasks (the default is commonly 95% real-time). Setting it to `-1` removes this throttle. It also removes a safety net against a runaway real-time task that could lock the machine.

Measure latency under load with `cyclictest`:

```bash
sudo cyclictest -m -p 95 -i 1000 -a 2,3 -t 2 -D 1h -h 400 -q
```

**Output**

An illustrative summary line (values will differ by hardware):

```text
T: 0 ( 1234) P:95 I:1000 C:3600000 Min:  2 Act:  4 Avg:  4 Max:  28
T: 1 ( 1235) P:95 I:1000 C:3600000 Min:  2 Act:  3 Avg:  4 Max:  31
```

The `Max` column (in µs) is the worst observed scheduling latency. Run the test for hours under realistic stress load. Short runs often miss rare spikes.

---

### TwinCAT 3 Real-Time Kernel

#### Architecture

TwinCAT 3 consists of the **XAE** (eXtended Automation Engineering, the engineering environment hosted in Visual Studio or the TwinCAT XAE Shell) and the **XAR** (eXtended Automation Runtime, the runtime on the target). The XAR includes a real-time kernel that schedules **TcCOM modules**, such as PLC runtimes, motion (NC) tasks, and I/O drivers. On Windows, the XAR real-time kernel takes control of the timer interrupt for the cores assigned to it. TwinCAT/BSD applies the same real-time concept on a FreeBSD-based host.

Real-time Ethernet drivers installed through the TwinCAT tooling replace the Windows driver on supported network adapters. EtherCAT frames are therefore transmitted directly by the real-time kernel.

#### Real-Time Settings

Configure these under **SYSTEM → Real-Time** in the XAE project tree.

| Setting | Purpose | Notes |
| --- | --- | --- |
| Base time | Fundamental tick of the real-time scheduler; all task cycle times are integer multiples | Commonly 1 ms default. Shorter values (down to tens of µs) are generally feasible only on capable hardware, typically on isolated cores |
| Shared vs. isolated cores | Shared cores are also used by the GPOS; isolated cores are exclusively assigned to real-time | Changing the core assignment typically requires restarting the target |
| CPU limit (max real-time CPU load) | Caps real-time CPU load so the GPOS keeps running on shared cores | Commonly 80% by default on shared cores; verify per version |
| Latency warning | Threshold above which the kernel logs a latency warning | A typical default is on the order of 80 µs; verify per version |
| Router memory | Memory reserved for the ADS router, which handles communication between real-time and non-real-time contexts | Too small a value can cause communication errors |

**Key Points**

- Use **isolated cores** for production machines with demanding cycle times. Use shared cores where the GPOS must run HMI or other applications on the same core.
- Choose the base time as the greatest common divisor of the cycle times you need. A 1 ms base time and tasks of 1, 2, 5, and 10 ms fit well.
- Distinguish ADS (the Beckhoff message protocol, whose router runs on the non-real-time side) from the cyclic real-time task path. Heavy ADS traffic should not be allowed to disturb real-time performance.

#### Task Types

Add tasks under **SYSTEM → Tasks**:

- **Task with Image** is a cyclic task that owns a process image. I/O variables are mapped to this image, and the I/O is updated in each cycle.
- **Task without Image** is a cyclic task without an I/O process image, used for computation or modules that do not need cyclic I/O mapping.

#### Task Parameters

| Parameter | Description |
| --- | --- |
| Cycle ticks | Number of base-time ticks per cycle; $T_{cycle} = N_{ticks} \times T_{base}$ (for example, 10 ticks at 1 ms base is 10 ms) |
| Priority | Lower number means higher priority. A new PLC task commonly defaults to a mid-range value (often 20) |
| Automatic priority management | When enabled, TwinCAT assigns priorities according to cycle time (faster tasks get higher priority) |
| Start tick / cycle offset | Shifts the activation within the base cycle to stagger tasks that share a period |
| Preferred CPU/core (affinity) | Assigns the task to a specific real-time core |
| Auto start | Starts the task when the runtime enters Run mode |
| Cycle time exceed handling | Monitors overruns; an exceed counter and RT violation indicator are available in the system |

#### Assigning a PLC Project to a Task

In the PLC project, the **PLC instance** (under the PLC project in the XAE tree) lists the tasks it uses. Each PLC project task (for example, `PlcTask`) is linked to a TwinCAT real-time task, and the programs to run are assigned to it by name. Variables in the PLC process image are then linked to I/O channels in the **I/O** section.

**Example**

An illustrative three-task layout for a packaging machine on a quad-core controller. Core 0 remains with Windows, and cores 1–3 are isolated for real-time.

| Task | Base time | Cycle ticks | Cycle | Priority | Core | Content |
| --- | --- | --- | --- | --- | --- | --- |
| PlcFast | 1 ms | 1 | 1 ms | 5 | 1 | Cam and axis coordination, fast I/O |
| PlcMain | 1 ms | 10 | 10 ms | 10 | 2 | Sequence control, interlocks |
| PlcSlow | 1 ms | 100 | 100 ms | 20 | 3 | Recipes, diagnostics, aggregation |

Configuration steps:

1. In **SYSTEM → Real-Time**, set the base time to 1 ms and assign cores 1–3 as isolated.
2. Restart the target so the core assignment takes effect, then confirm the isolated cores in the Real-Time page.
3. Add three **Tasks with Image** and set cycle ticks, priorities, and core affinity as in the table.
4. In the PLC project's task settings, assign `PRG_Fast`, `PRG_Main`, and `PRG_Slow` to the corresponding tasks.
5. Link the PLC task images to the I/O configuration.
6. Activate the configuration, restart in Run mode, and check cycle time and latency indicators.

#### Task Diagnostics in the PLC

The PLC runtime exposes task timing through the system info array `_TaskInfo`. It is available through the system info variable list (`TwinCAT_SystemInfoVarList`, with a reference to the `Tc2_System` library) and is indexed by the current task index. Field names and availability can vary by version, so verify them in the installed documentation.

**Example**

```pascal
PROGRAM PRG_TaskDiag
VAR
    nIdx            : BYTE;
    nCycleTimeUs    : UDINT;     // configured cycle time in microseconds
    nLastExecUs     : UDINT;     // last measured execution time in microseconds
    bExceeded       : BOOL;
    bRtViolation    : BOOL;
    fbExceedTrig    : R_TRIG;
    nExceedCount    : UDINT;
    nMaxExecUs      : UDINT;
END_VAR

nIdx := GETCURTASKINDEX();

// _TaskInfo time values are in units of 100 ns
nCycleTimeUs := _TaskInfo[nIdx].CycleTime / 10;
nLastExecUs  := _TaskInfo[nIdx].LastExecTime / 10;
bExceeded    := _TaskInfo[nIdx].CycleTimeExceeded;
bRtViolation := _TaskInfo[nIdx].RTViolation;

fbExceedTrig(CLK := bExceeded);
IF fbExceedTrig.Q THEN
    nExceedCount := nExceedCount + 1;
END_IF

IF nLastExecUs > nMaxExecUs THEN
    nMaxExecUs := nLastExecUs;
END_IF
```

The watched values `nMaxExecUs` and `nExceedCount` form a simple execution-time budget monitor. A healthy design keeps `nMaxExecUs` well below the configured cycle time (see the budget guidance later in this reference).

#### I/O Update and Distributed Clocks

TwinCAT updates the process image at defined points in the task cycle. **EtherCAT** is a real-time Ethernet fieldbus whose master (the TwinCAT real-time kernel) sends one frame that all slaves process on the fly. **Distributed Clocks (DC)** are a synchronization mechanism in which EtherCAT slaves share a common system time, so outputs can be applied simultaneously across devices. TwinCAT can synchronize task start with the DC time. A task cycle time that is a multiple of the DC cycle time, with a suitable shift time, keeps jitter of the physical output instant low. Exact settings depend on the EtherCAT master and slave capabilities.

---

### CODESYS Real-Time Runtime

#### Runtime Variants

CODESYS is a hardware-independent IEC 61131-3 development system. The **runtime** that executes the application is supplied for many targets. Real-time behavior therefore depends on the runtime variant and the operating system beneath it.

| Runtime variant | Host OS | Real-time mechanism |
| --- | --- | --- |
| CODESYS Control Win SL | Windows | None; soft real-time only, suitable for simulation and non-critical use |
| CODESYS Control RTE | Windows with a real-time extension | Kernel-level real-time extension (core reservation and exact behavior are version-dependent) |
| CODESYS Control for Linux SL | Linux | Real-time scheduling policies; deterministic with PREEMPT_RT and a tuned platform |
| CODESYS Control for Raspberry Pi | Linux-based | Same mechanism; achievable determinism is limited by hardware |
| Device-vendor runtimes | RTOS or vendor Linux | Defined by the device manufacturer |

#### Task Configuration Object

In a CODESYS project, the **Task Configuration** object sits under the **Application** node. It lists tasks, and each task has a list of POU calls that executes in the listed order.

**Task types**

| Type | Activation | Typical use |
| --- | --- | --- |
| Cyclic | Periodically at a configured interval | Control logic, I/O processing, motion |
| Freewheeling | Restarts immediately after finishing, using remaining CPU time | Low-priority background work |
| Event | Starts when a configured BOOL variable shows a rising edge | Reactions to internal events |
| External event | Starts when a system or hardware event is triggered | Interrupt-driven handling (available events depend on the runtime) |

Some versions also offer additional task types. Check the available options in the task properties.

**Task parameters**

| Parameter | Description |
| --- | --- |
| Priority | 0 to 31; 0 is the highest priority |
| Interval | Period for cyclic tasks, for example `T#4ms`. The default for a new project task is typically 20 ms |
| Watchdog: enable | Activates execution-time monitoring |
| Watchdog: time | Maximum permitted time for the task |
| Watchdog: sensitivity | Number of consecutive time violations tolerated before the watchdog triggers |
| CPU core (multicore runtimes) | Assigns the task to a core; requires a multicore-capable runtime and license |

The mapping of CODESYS priorities 0–31 to the host OS scheduling priorities is defined by the runtime and its configuration. [Inference] On Linux runtimes this typically maps into the `SCHED_FIFO` priority range, but the exact mapping can differ by runtime version and configuration file settings.

#### Bus Cycle Task and I/O Update

I/O in CODESYS is handled by drivers (for example, the EtherCAT master) that exchange data with the application.

- The **bus cycle task** setting of a fieldbus master or device defines which task triggers the I/O exchange.
- The **Always update variables** option controls whether I/O variables are refreshed even if they are not used in any task. Choices commonly include Disabled, Enabled 1 (update in the bus cycle task if the variable is not used in any task), and Enabled 2 (always update in the bus cycle task).
- A fieldbus cycle that does not match the task interval produces aliasing effects. Align the bus cycle with the interval of the task that owns the I/O.

#### Runtime Configuration

The runtime reads system-level settings from a configuration file (commonly `CODESYSControl.cfg`). Examples include processor load monitoring in the scheduling component, such as `ProcessorLoad.Enable`, `ProcessorLoad.Maximum`, and `ProcessorLoad.Interval`. These settings let the runtime react when total CPU load exceeds a configured limit. Names and defaults vary by version, so verify them for the installed runtime.

**Example**

An illustrative task layout for a Linux-based CODESYS controller with the RT cores isolated:

| Task | Type | Interval | Priority | Core | POU calls |
| --- | --- | --- | --- | --- | --- |
| MotionTask | Cyclic | 1 ms | 1 | 2 | `PRG_Motion` |
| MainTask | Cyclic | 10 ms | 5 | 2 | `PRG_Control` |
| DiagTask | Cyclic | 100 ms | 20 | 3 | `PRG_Diagnostics` |
| BackgroundTask | Freewheeling | n/a | 31 | 3 | `PRG_Reporting` |

Configuration steps:

1. Open **Application → Task Configuration** and add the tasks with the type, interval, and priority values above.
2. Add the POU calls to each task in the order they must execute.
3. Set the bus cycle task of the fieldbus master to `MotionTask` (or the task that matches the bus cycle).
4. Enable the watchdog on the cyclic tasks. For `MotionTask`, a watchdog time of 2 ms with sensitivity 1 flags any single run that takes longer than twice the period.
5. Download the application and open the **Task Configuration monitor** (online).

**Output**

The online view of the task configuration typically shows, per task: cycle count, current cycle time, average, minimum and maximum cycle times, and jitter minimum and maximum. For example:

```text
Task            Cycle Count   Cur(µs)  Avg(µs)  Min(µs)  Max(µs)  Jitter Min/Max(µs)
MotionTask         1250340       998     1000      995     1006       -5 / +6
MainTask            125034      9996    10000     9990    10012      -10 / +12
DiagTask             12503     99980   100000    99940   100090      -60 / +90
BackgroundTask        4821        --       --       --       --       --
```

These values are illustrative. If jitter grows with the load of other tasks or processes, revisit core assignment and system tuning.

---

### Task Design Methodology

#### Assigning Priorities (Rate-Monotonic Rule)

For periodic tasks with deadline equal to period, the **rate-monotonic** assignment gives the highest priority to the task with the shortest period. This assignment is optimal among fixed-priority schemes when tasks are independent and preemption cost is negligible. Real systems deviate from these assumptions, so treat the result as a starting point to verify by measurement.

#### CPU Utilization Test

Utilization is the sum of each task's execution-time-to-period ratio:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

A sufficient (not necessary) schedulability bound for $n$ rate-monotonic tasks is:

$$U \le n\left(2^{1/n}-1\right)$$

For $n = 3$ the bound is about 0.78. For large $n$ it approaches about 0.69. A task set above the bound can still be schedulable and requires an exact test.

#### Response-Time Analysis

The worst-case response time of task $i$ is found by iterating the recurrence below until it converges, where $hp(i)$ is the set of tasks with higher priority than task $i$:

$$R_i^{(m+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(m)}}{T_j} \right\rceil C_j$$

The iteration starts with $R_i^{(0)} = C_i$. The task is schedulable if the converged $R_i \le D_i$.

**Example**

| Task | $T$ | $C$ | Priority |
| --- | --- | --- | --- |
| Motion | 1 ms | 0.2 ms | Highest |
| Process | 10 ms | 2 ms | Middle |
| Background | 100 ms | 15 ms | Lowest |

Utilization: $U = 0.2 + 0.2 + 0.15 = 0.55$, below the bound of about 0.78 for three tasks.

Response times:

- Motion: $R = 0.2$ ms.
- Process: starting at $R = 2$, the sequence is $2.4 \to 2.6 \to 2.6$. Converged $R = 2.6$ ms $\le 10$ ms.
- Background: starting at $R = 15$, the sequence is $22 \to 25.4 \to 26.2 \to 26.4 \to 26.4$. Converged $R = 26.4$ ms $\le 100$ ms.

All three tasks meet their deadlines in this idealized model. The model excludes operating-system overhead, interrupt handling, I/O update time, and blocking on shared resources. Add a safety margin for these effects.

#### Execution-Time Budget Guidelines

| Guideline | Rationale |
| --- | --- |
| Keep the maximum measured execution time of a cyclic task at or below about 50% of its period for demanding tasks | Leaves headroom for load peaks, preemption, and online changes |
| Keep total real-time CPU load of an isolated core below the configured CPU limit with margin | Avoids starving lower-priority work |
| Use a small number of distinct periods that are multiples of each other (1, 2, 5, 10, 100 ms) | Simplifies analysis and avoids beat patterns |
| Assign slower, heavier computation to lower-priority tasks | Prevents it from delaying critical loops |

Typical cycle-time ranges (depending on hardware and application):

| Application | Typical task cycle |
| --- | --- |
| Discrete sequence logic | 5–20 ms |
| Servo and motion coordination | 0.5–4 ms |
| Fast control loops and CNC interpolation | 0.1–1 ms |
| Diagnostics, reporting | 100 ms and slower |

#### What to Keep Out of Real-Time Tasks

- Blocking operations, such as file access, database calls, and TCP/UDP sockets with timeouts. Move these to a low-priority or freewheeling task and exchange data through buffers.
- Dynamic memory allocation and unbounded loops. Loop bounds should be constants or have a guaranteed upper limit.
- Large copy operations and heavy string handling.
- Logging at high rates from the fast task.

Online changes (modifying a running application) can briefly disturb task timing on some runtimes. Treat them as a possible source of one-off jitter during commissioning.

---

### Inter-Task Data Consistency

Because a higher-priority task can preempt a lower-priority task at almost any point, a multi-word structure written by one task and read by another may be seen half-updated (a **torn read**). Four techniques apply:

1. Use a critical section or semaphore from the platform library (for example, `FB_IecCriticalSection` in the TwinCAT `Tc2_System` library, or the semaphore functions of the system libraries in CODESYS). The risk is that blocking a high-priority task on a lock held by a low-priority task causes **priority inversion**.
2. Use a platform-supported data exchange mechanism, such as a task-to-task communication feature or a message queue, if the platform offers one.
3. Use a sequence counter (seqlock) pattern, as in the example below, for one writer and one or more readers.
4. Exchange only single, naturally atomic values (for example, one DINT) and use handshake flags for larger data.

**Example**

A single-writer seqlock in portable IEC 61131-3 structured text. The sequence number is even when data is stable and odd while a write is in progress.

```pascal
TYPE ST_Snapshot :
STRUCT
    rPosition   : LREAL;
    rVelocity   : LREAL;
    nCycleCount : UDINT;
END_STRUCT
END_TYPE
```

```pascal
VAR_GLOBAL
    gnSeq   : UDINT;          // sequence counter
    gstSnap : ST_Snapshot;    // shared data
END_VAR
```

Writer, in the fast task:

```pascal
gnSeq   := gnSeq + 1;     // becomes odd: write in progress
gstSnap := stLocal;       // copy complete structure
gnSeq   := gnSeq + 1;     // becomes even: data stable
```

Reader, in the slower task:

```pascal
nTries := 0;
REPEAT
    nSeq1  := gnSeq;
    stCopy := gstSnap;
    nSeq2  := gnSeq;
    nTries := nTries + 1;
UNTIL ((nSeq1 = nSeq2) AND ((nSeq1 MOD 2) = 0)) OR (nTries >= 3)
END_REPEAT

bValid := (nSeq1 = nSeq2) AND ((nSeq1 MOD 2) = 0);
```

The retry count is bounded, so the reader's execution time stays deterministic. If `bValid` is FALSE, the reader keeps its previous value. The pattern assumes exactly one writer. [Inference] On weakly ordered CPU architectures or with aggressive compiler optimization across cores, additional memory barriers may be needed. Consult the platform documentation for guarantees on memory ordering between tasks on different cores.

---

### Watchdogs and Fault Handling

| Mechanism | What it detects | Typical reaction |
| --- | --- | --- |
| Task execution watchdog (CODESYS: time and sensitivity) | A task takes longer than allowed | The runtime raises an exception and typically stops the application, with outputs set according to the stop behavior |
| Cycle exceed monitoring (TwinCAT) | Execution not finished before the next activation | Exceed counter and indicator are set; configurable handling |
| Latency warning (TwinCAT) | Scheduling latency above the configured threshold | Diagnostic message |
| Processor load monitoring (CODESYS runtime) | Total CPU load above a configured limit | Runtime reaction defined by configuration |
| Fieldbus watchdog (I/O devices) | Loss of cyclic process data | Devices drive outputs to a safe or default state |

**Key Points**

- Set the application's behavior on a watchdog or exception deliberately, including the output state on stop, rather than relying on defaults.
- Fieldbus device watchdogs are independent of the controller's task watchdogs. Configure both.
- A task watchdog is not a safety function. Safety-related functions require certified safety hardware and software.

---

### Verification and Measurement

A task configuration is validated by measurement under worst-case conditions, not by inspection.

| Step | Action |
| --- | --- |
| 1 | Record the idle baseline: cycle time, jitter, and latency with only the control application running |
| 2 | Add load: HMI, database, network traffic, large file copies, graphics activity |
| 3 | Run long enough to capture rare events (many hours; overnight where possible) |
| 4 | Track maximum execution time per task, cycle exceed counters, and maximum latency |
| 5 | Test worst-case logic paths, such as maximum recipe size, error handling, and all axes active |
| 6 | Repeat after any change to BIOS, drivers, OS updates, or core assignments |

Tools:

- **TwinCAT**: the Real-Time page displays CPU load and latency. Task statistics in the PLC and system, plus oscilloscope-style tracing in the engineering environment, support analysis.
- **CODESYS**: the Task Configuration monitor provides cycle time, jitter, and call counts. On Linux, use `cyclictest` and system tracing tools to check the host.

---

### Troubleshooting

| Symptom | Probable cause | Remedy |
| --- | --- | --- |
| Sporadic cycle overruns with no matching load increase | SMI, power-state transitions, or an unrelated driver | Disable power-saving features in BIOS and OS; remove unneeded devices and drivers; isolate cores |
| Overruns only while the HMI or other applications are busy | Real-time tasks on a shared core, or the CPU limit is too high | Move real-time to isolated cores; lower the CPU limit; reduce GPOS load |
| Execution time of a task grows over hours | Unbounded data growth, memory fragmentation, or logging | Bound data structures; check for dynamic allocation and growing arrays |
| Jitter in fieldbus outputs despite stable task timing | Task not synchronized with the bus cycle or DC | Align task cycle and bus cycle; use the DC synchronization options |
| Latency spikes after a Windows update | Changed drivers, background services, or security features | Re-validate; check compatibility notes; pin updates to maintenance windows |
| Low-priority task never runs | Higher-priority tasks consume all CPU on that core | Check utilization; move tasks across cores; reduce the load of high-priority tasks |
| Application stops with a watchdog exception | A single execution exceeded the watchdog time | Inspect the code path that ran long; raise the watchdog time only if justified by analysis |
| Data corruption between tasks | Torn reads across task boundaries | Apply a consistency pattern (critical section, seqlock, or handshake) |

---

### TwinCAT and CODESYS Compared

| Aspect | TwinCAT 3 | CODESYS |
| --- | --- | --- |
| Real-time mechanism | Vendor real-time kernel (Windows host, or FreeBSD-based TwinCAT/BSD) | Depends on runtime: Windows real-time extension, PREEMPT_RT Linux, or device RTOS |
| Time base | Configurable base time; cycle = ticks × base | Interval per task, set directly (for example, `T#4ms`) |
| Priority convention | Lower number is higher priority | 0 is the highest, up to 31 |
| Task types | Tasks with or without image | Cyclic, freewheeling, event, external event |
| I/O update | Process image tied to a task with image | Bus cycle task of the fieldbus master or device |
| Core assignment | Per-task CPU affinity, with isolated or shared cores | Per-task core on multicore-capable runtimes |
| Timing diagnostics | `_TaskInfo`, exceed counters, real-time latency tools | Task monitor, task watchdog, runtime load monitoring |
| Hardware-dependence | Supported hardware and Ethernet drivers matter | Depends on the runtime and host platform |

---

### Best Practices Summary

**Key Points**

- Start from requirements: determine the shortest cycle time that is truly needed. Faster is not better if it exhausts CPU headroom.
- Separate work into few tasks by timing class and give shorter periods higher priority.
- Isolate real-time cores and tune BIOS, OS, and drivers before judging the PLC configuration.
- Keep real-time tasks free of blocking, dynamic, and unbounded operations.
- Protect shared data between tasks, and avoid long-held locks in high-priority code.
- Configure watchdogs and fault reactions deliberately, and treat them as diagnostics, not as safety.
- Validate with long-duration measurements under worst-case load, and repeat after any platform change.
- Document the timing budget (period, measured maximum execution time, margin) for every task.

**Conclusion**

Reliable PC-based control results from three layers working together: a real-time kernel or tuned real-time OS, a tuned hardware platform, and a task configuration whose timing budget has been analyzed and measured. TwinCAT and CODESYS expose similar concepts (periodic tasks, fixed priorities, watchdogs, core affinity, and I/O synchronization) with different parameters and tooling. A task design grounded in rate-monotonic priorities, response-time analysis, and measured margins transfers across both.

**Related Topics**

- EtherCAT Distributed Clocks and task synchronization
- TwinCAT NC and motion task configuration
- CODESYS SoftMotion task design
- PREEMPT_RT kernel tuning and `cyclictest` analysis
- CPU isolation and interrupt affinity on Linux
- Priority inversion, priority inheritance, and lock-free data exchange
- Multicore PLC programming and data partitioning
- Real-time Ethernet drivers and fieldbus master configuration
- Virtualization and containerized PLC runtimes
- Online change and its effect on running tasks
- Diagnostics, tracing, and long-term performance logging
- Functional safety on PC-based platforms