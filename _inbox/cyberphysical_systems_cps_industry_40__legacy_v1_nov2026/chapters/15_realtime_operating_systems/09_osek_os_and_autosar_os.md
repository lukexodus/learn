## OSEK OS and AUTOSAR OS


### Overview and Role in Cyber-Physical Systems

**OSEK/VDX OS** (ISO 17356-3) and **AUTOSAR OS** (part of the AUTOSAR Classic Platform) are statically configured, fixed-priority, preemptive real-time operating system specifications for resource-constrained microcontrollers. They were designed for automotive Electronic Control Units (ECUs). An ECU is a Cyber-Physical System (CPS) node that reads sensors, runs deterministic control laws, and drives actuators under hard timing constraints.

- **OSEK OS** is the original specification (1990s). It defines tasks, ISRs, resources, events, counters, alarms, and hooks.
- **AUTOSAR OS** is an extension of OSEK OS 2.2.3. It adds OS-Applications, memory protection, timing protection, service protection, schedule tables, multicore support, and time-base synchronization hooks.
- In Industry 4.0 terms, these OSes sit at the real-time control layer of a CPS. Gateways, edge computers, and cloud services above them handle diagnostics, over-the-air (OTA) updates, and digital-twin data exchange.

**Key Points**

- Everything is configured at build time: tasks, priorities, resources, alarms, stacks. There is no dynamic task creation, no heap use by the kernel, and no run-time object lookup by name.
- Scheduling is fixed-priority and preemptive, with optional non-preemptive and mixed modes. Resource sharing uses a priority-ceiling protocol, so the kernel is deadlock-free by construction.
- AUTOSAR OS adds the **freedom from interference** mechanisms (memory, timing, and service protection) needed to mix software of different safety integrity levels on one MCU.
- Behavior details, limits, and error-handling defaults can vary between OS vendors and AUTOSAR releases. Always verify against the specific vendor manual and release.

### Lineage and Standards

| Standard / Document | Scope |
| --- | --- |
| OSEK/VDX OS 2.2.3 (ISO 17356-3) | Kernel specification: tasks, ISRs, events, resources, alarms, hooks |
| OSEK/VDX OIL | OSEK Implementation Language: textual static configuration |
| OSEK/VDX COM, NM | Communication and network management |
| OSEKtime | Time-triggered OS variant (dispatcher table, no event-triggered tasks) |
| AUTOSAR Classic SWS OS | Requirements and API of AUTOSAR OS (versioned by AUTOSAR release) |
| AUTOSAR ECUC / ARXML | Configuration parameter definitions and XML exchange format |

History: OSEK was founded in 1993 by German automotive companies, and the French VDX initiative merged with it in 1994. AUTOSAR was founded in 2003, and its OS specification is backward compatible with OSEK OS at the API level. AUTOSAR releases are published periodically (for example R22-11, R23-11, R24-11), and exact feature lists depend on the release.

### Design Philosophy

1. **Static allocation:** all kernel objects are generated from configuration. Memory footprint and timing are known at build time.
2. **Run-to-completion basic tasks:** basic tasks never block, so they can share one stack, which saves RAM on small MCUs.
3. **Priority-based scheduling:** priorities are assigned at configuration time, and tasks of equal priority run FIFO.
4. **Minimal API with predictable cost:** services are short and bounded, and they return status codes instead of throwing exceptions.
5. **Portability through the API, not the binary:** application source can move between conforming OS vendors with changes limited to configuration and the hardware abstraction.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>AUTOSAR OS Protection Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">AUTOSAR OS Protection Architecture (svg_diagram)</text>
<rect x="20" y="45" width="225" height="125" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="132" y="65" text-anchor="middle" font-weight="bold" fill="#1d3b5c">OS-Application A (non-trusted)</text>
<rect x="32" y="78" width="100" height="32" fill="#ffffff" stroke="#3b6ea5" />
<text x="82" y="99" text-anchor="middle" fill="#222222">Tasks</text>
<rect x="138" y="78" width="95" height="32" fill="#ffffff" stroke="#3b6ea5" />
<text x="185" y="99" text-anchor="middle" fill="#222222">ISR cat 2</text>
<rect x="32" y="120" width="201" height="38" fill="#ffffff" stroke="#3b6ea5" />
<text x="132" y="144" text-anchor="middle" fill="#222222">Private data + stacks (MPU)</text>
<rect x="267" y="45" width="225" height="125" fill="#e6f4ea" stroke="#2e7d32" />
<text x="380" y="65" text-anchor="middle" font-weight="bold" fill="#1b4d1f">OS-Application B (trusted)</text>
<rect x="279" y="78" width="100" height="32" fill="#ffffff" stroke="#2e7d32" />
<text x="329" y="99" text-anchor="middle" fill="#222222">Tasks</text>
<rect x="385" y="78" width="95" height="32" fill="#ffffff" stroke="#2e7d32" />
<text x="432" y="99" text-anchor="middle" fill="#222222">Trusted funcs</text>
<rect x="279" y="120" width="201" height="38" fill="#ffffff" stroke="#2e7d32" />
<text x="380" y="144" text-anchor="middle" fill="#222222">Private data + stacks</text>
<rect x="515" y="45" width="225" height="125" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="627" y="65" text-anchor="middle" font-weight="bold" fill="#1d3b5c">OS-Application C (non-trusted)</text>
<rect x="527" y="78" width="100" height="32" fill="#ffffff" stroke="#3b6ea5" />
<text x="577" y="99" text-anchor="middle" fill="#222222">Tasks</text>
<rect x="633" y="78" width="95" height="32" fill="#ffffff" stroke="#3b6ea5" />
<text x="680" y="99" text-anchor="middle" fill="#222222">ISR cat 2</text>
<rect x="527" y="120" width="201" height="38" fill="#ffffff" stroke="#3b6ea5" />
<text x="627" y="144" text-anchor="middle" fill="#222222">Private data + stacks (MPU)</text>
<line x1="132" y1="170" x2="132" y2="210" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="170" x2="380" y2="210" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="627" y1="170" x2="627" y2="210" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="390" y="196" fill="#444444">OS API / service calls (system calls)</text>
<rect x="20" y="212" width="720" height="118" fill="#fff4e0" stroke="#c27c0e" />
<text x="380" y="232" text-anchor="middle" font-weight="bold" fill="#5c3a00">AUTOSAR OS Kernel (privileged mode)</text>
<rect x="32" y="245" width="165" height="70" fill="#ffffff" stroke="#c27c0e" />
<text x="114" y="268" text-anchor="middle" fill="#222222">Scheduler</text>
<text x="114" y="285" text-anchor="middle" fill="#222222">fixed-priority,</text>
<text x="114" y="302" text-anchor="middle" fill="#222222">preemptive</text>
<rect x="207" y="245" width="165" height="70" fill="#ffffff" stroke="#c27c0e" />
<text x="289" y="268" text-anchor="middle" fill="#222222">Counters,</text>
<text x="289" y="285" text-anchor="middle" fill="#222222">Alarms,</text>
<text x="289" y="302" text-anchor="middle" fill="#222222">Schedule Tables</text>
<rect x="382" y="245" width="165" height="70" fill="#ffffff" stroke="#c27c0e" />
<text x="464" y="268" text-anchor="middle" fill="#222222">Resources (PCP),</text>
<text x="464" y="285" text-anchor="middle" fill="#222222">Events,</text>
<text x="464" y="302" text-anchor="middle" fill="#222222">Spinlocks</text>
<rect x="557" y="245" width="165" height="70" fill="#ffffff" stroke="#c27c0e" />
<text x="639" y="268" text-anchor="middle" fill="#222222">Protection:</text>
<text x="639" y="285" text-anchor="middle" fill="#222222">Memory, Timing,</text>
<text x="639" y="302" text-anchor="middle" fill="#222222">Service + Hook</text>
<line x1="380" y1="330" x2="380" y2="368" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="370" width="720" height="50" fill="#eeeeee" stroke="#666666" />
<text x="380" y="400" text-anchor="middle" fill="#222222">MCU hardware: MPU, hardware timers, interrupt controller, privilege levels, cores</text>
</svg>

### Task Model

**Task types**

- **Basic task (BT):** runs to completion. It ends with `TerminateTask()` or `ChainTask()`. It has no `WAITING` state and may share a stack with other basic tasks.
- **Extended task (ET):** may call `WaitEvent()` and block until an event is set. It needs its own stack, because its context must survive blocking.

**Task states**

```mermaid
stateDiagram-v2
    [*] --> SUSPENDED
    SUSPENDED --> READY : ActivateTask or ChainTask or alarm action
    READY --> RUNNING : scheduler dispatch
    RUNNING --> READY : preempted by higher priority task
    RUNNING --> WAITING : WaitEvent, extended tasks only
    WAITING --> READY : SetEvent
    RUNNING --> SUSPENDED : TerminateTask or ChainTask
```

**Conformance classes**

| Class | Task types | Activation requests per task | Tasks per priority | Events |
| --- | --- | --- | --- | --- |
| BCC1 | Basic only | 1 (queued activations not allowed) | 1 | No |
| BCC2 | Basic only | Multiple (queued) | Multiple (FIFO) | No |
| ECC1 | Basic + Extended | 1 | 1 | Yes |
| ECC2 | Basic + Extended | Basic: multiple. Extended: 1 | Multiple | Yes |

**Scheduling policies** (set per task with `SCHEDULE`):

- `FULL`: the task can be preempted by higher-priority tasks at any point.
- `NON`: the task is preempted only at explicit scheduling points: `Schedule()`, `TerminateTask()`, `ChainTask()`, `WaitEvent()`.
- Non-preemptive and preemptive tasks can be mixed in one system. A non-preemptive task is effectively raised to the highest task priority while it runs.

**Rules worth memorizing**

- A task that ends without calling `TerminateTask()` or `ChainTask()` is a fault (`E_OS_MISSINGEND` in extended status).
- Activating a task that has reached its configured activation limit returns `E_OS_LIMIT`.
- `ChainTask(t)` terminates the caller and activates `t` atomically.
- Only the owning extended task may call `WaitEvent()` on its own events. Any task or ISR2 may call `SetEvent()`.

### Interrupt Handling

| Category | OS services allowed | OS involvement | Typical use |
| --- | --- | --- | --- |
| ISR cat 1 | No (except a few interrupt-control calls, vendor-dependent) | None. Plain interrupt handler | Very low latency, very hard deadlines |
| ISR cat 2 | Yes (`ActivateTask`, `SetEvent`, `GetResource`, ...) | OS prologue and epilogue. May trigger rescheduling on exit | Communication drivers, ADC, timers |

Interrupt control services:

- `DisableAllInterrupts` / `EnableAllInterrupts`: simple, not nestable.
- `SuspendAllInterrupts` / `ResumeAllInterrupts`: nestable, all interrupts.
- `SuspendOSInterrupts` / `ResumeOSInterrupts`: nestable, cat 2 interrupts only.

Long interrupt-disabled sections add blocking time to every task and ISR. In AUTOSAR with timing protection, they can be bounded by a lock budget.

### Resource Management

A **Priority Ceiling Protocol (PCP)** assigns each shared resource a ceiling priority, the highest priority of any task or ISR2 that uses it. A task that acquires the resource is immediately raised to that ceiling. This prevents priority inversion beyond a single critical section and rules out deadlock.

- `GetResource(r)` / `ReleaseResource(r)` must be strictly nested (LIFO).
- `RES_SCHEDULER` is a predefined resource whose ceiling equals the highest task priority. It is used to lock the scheduler.
- **Internal resources** group tasks so that they are mutually non-preemptive, with no explicit calls. The group's ceiling is applied automatically while a member runs.
- A task must not call `WaitEvent()` or terminate while holding a resource. Extended status reports `E_OS_RESOURCE`.
- Standard resources between tasks and ISR2 are supported. Cat 1 ISRs cannot use OS resources.

### Events

- Events are bit masks owned by one extended task, configured as `EVENT` objects.
- `SetEvent(task, mask)` ORs bits into the target's event word.
- `WaitEvent(mask)` blocks until any bit in the mask is set. It returns immediately if one is already set.
- `GetEvent(task, &mask)` reads the current bits. `ClearEvent(mask)` clears bits and is called by the owner only.
- The standard pattern is: `WaitEvent` → `GetEvent` → `ClearEvent` → handle each set bit.

### Counters, Alarms, and Application Modes

- A **counter** is a monotonic tick source with `MAXALLOWEDVALUE`, `TICKSPERBASE`, and `MINCYCLE`. It is driven by a hardware timer or incremented by software.
- An **alarm** is bound to one counter and fires an action when the counter reaches a value. Actions are `ActivateTask`, `SetEvent`, and a callback in OSEK. AUTOSAR adds `IncrementCounter`, and callback availability depends on the vendor and release.
- Alarm services:
  - `SetRelAlarm(alarm, increment, cycle)`
  - `SetAbsAlarm(alarm, start, cycle)`
  - `CancelAlarm`, `GetAlarm`, `GetAlarmBase`
- **Application modes** (for example normal, diagnostic, flash) select which tasks, alarms, and schedule tables autostart. `StartOS(mode)` selects the mode, and `GetActiveApplicationMode()` returns it.

### Startup and Hooks

```mermaid
flowchart TD
    A[Reset and startup code] --> B[Hardware init: clocks, MPU, interrupt controller]
    B --> C[main selects AppMode]
    C --> D[StartOS AppMode]
    D --> E[Kernel init: stacks, counters, ready queues]
    E --> F[StartupHook]
    F --> G[Autostart tasks, alarms, schedule tables for AppMode]
    G --> H[Scheduler dispatches highest priority READY task]
    H --> I{Any READY task}
    I -->|yes| H
    I -->|no| J[Idle loop]
    J --> H
```

| Hook | Purpose |
| --- | --- |
| `StartupHook` | Runs inside `StartOS` before the scheduler starts. Used to start timers and drivers |
| `ShutdownHook` | Runs on `ShutdownOS`. Used to save state and enter a safe state |
| `ErrorHook` | Called when an OS service returns an error. Used for logging and recovery |
| `PreTaskHook` / `PostTaskHook` | Called around task context switches. Useful for tracing and execution-time measurement |
| `ProtectionHook` (AUTOSAR) | Called on a protection violation. Returns a corrective action |

**Status codes (common)**

- `E_OK`, `E_OS_ACCESS`, `E_OS_CALLEVEL`, `E_OS_ID`, `E_OS_LIMIT`, `E_OS_NOFUNC`, `E_OS_RESOURCE`, `E_OS_STATE`, `E_OS_VALUE`.
- **Standard status** performs minimal checks for production. **Extended status** adds argument and context checks for development. Switching between them can change both timing and behavior.

### AUTOSAR OS Extensions

#### Scalability Classes

| Class | Contents |
| --- | --- |
| SC1 | OSEK-compatible kernel plus counters, alarms, and schedule tables. No protection |
| SC2 | SC1 plus **timing protection** |
| SC3 | SC1 plus **memory protection** and **service protection**. Requires an MPU |
| SC4 | SC1 plus timing, memory, and service protection |

#### OS-Applications and Trust

An **OS-Application** is a container of OS objects (tasks, ISRs, alarms, counters, schedule tables, resources) that share a protection domain and a restart or terminate fate.

- **Trusted** OS-Applications may run with elevated rights. They are typically BSW or safety-critical code and can export **trusted functions** that non-trusted code calls through `CallTrustedFunction`.
- **Non-trusted** OS-Applications run in user mode with restricted memory access and restricted OS object access.
- Services: `GetApplicationID`, `GetApplicationState`, `TerminateApplication(RESTART | NO_RESTART)`, `AllowAccess`, `CheckObjectAccess`, `CheckObjectOwnership`, `CheckTaskMemoryAccess`, `CheckISRMemoryAccess`.
- Application states are `APPLICATION_ACCESSIBLE`, `APPLICATION_RESTARTING`, and `APPLICATION_TERMINATED`.

#### Memory Protection

A **Memory Protection Unit (MPU)** is hardware that enforces read/write/execute permissions on address ranges per privilege level or context. AUTOSAR OS reprograms the MPU at each context switch, so each non-trusted task and ISR can access only:

- its own stack and private data,
- its OS-Application's data,
- explicitly shared regions,
- read-only code and constants as configured.

A violation raises `E_OS_PROTECTION_MEMORY` or `E_OS_PROTECTION_EXCEPTION` and invokes `ProtectionHook`.

#### Timing Protection

Timing protection prevents a faulty task or ISR from monopolizing the CPU. It is configured per task and ISR and is implemented with a hardware timer:

- **Execution budget:** the maximum execution time per activation. Exceeding it raises `E_OS_PROTECTION_TIME`.
- **Time frame (inter-arrival time):** the minimum interval between activations or releases. Violation raises `E_OS_PROTECTION_ARRIVAL`.
- **Lock budgets:** maximum time holding a resource, all interrupts disabled, or OS interrupts disabled. Violation raises `E_OS_PROTECTION_LOCKED`.

#### Service Protection

The OS checks service calls for invalid objects, calls from a wrong context, and calls leaving resources or interrupts locked at task end. Typical errors are `E_OS_SERVICEID`, `E_OS_DISABLEDINT`, and `E_OS_RESOURCE`.

#### Protection Fault Handling

```mermaid
flowchart TD
    V[Violation detected: memory, timing, or exception] --> P[ProtectionHook called with error code]
    P --> R{Return value}
    R -->|PRO_IGNORE| I[Continue, valid only for arrival-rate violations]
    R -->|PRO_TERMINATETASKISR| T[Terminate offending task or ISR]
    R -->|PRO_TERMINATEAPPL| A[Terminate OS-Application]
    R -->|PRO_TERMINATEAPPL_RESTART| S[Terminate and restart via restart task]
    R -->|PRO_SHUTDOWN| X[ShutdownOS]
```

#### Schedule Tables

A **schedule table** is a statically defined sequence of **expiry points**. Each point has an offset from the table start and a list of actions (`ActivateTask`, `SetEvent`). It is driven by a counter and replaces a hand-built cyclic executive.

- Single-shot or repeating. The table duration $D$ is in counter ticks.
- Services: `StartScheduleTableRel`, `StartScheduleTableAbs`, `StopScheduleTable`, `NextScheduleTable`, `GetScheduleTableStatus`, `SyncScheduleTable`, `SetScheduleTableAsync`.
- Synchronization strategies are `NONE`, `IMPLICIT` (the counter is the global time), and `EXPLICIT` (the table is adjusted by `SyncScheduleTable` using adjustable expiry points with max lengthen / max shorten). This ties the OS to the **Synchronized Time-Base Manager (StbM)** for distributed CPS timing.
- For a periodic task set, a natural choice of duration is the hyperperiod:

$$D = \operatorname{lcm}(T_1, T_2, \dots, T_n)$$

with offsets $0 \le o_k < D$ for each expiry point $k$.

#### Multicore

- Each core runs its own OS kernel instance with partitioned scheduling. Tasks and ISRs are statically assigned to cores, and there is no migration.
- Core control: `StartCore`, `StartNonAutosarCore`, `ShutdownAllCores`, `GetCoreID`.
- Cross-core `ActivateTask` and `SetEvent` are supported.
- **Spinlocks:** `GetSpinlock`, `ReleaseSpinlock`, `TryToGetSpinlock`, with lock methods such as `LOCK_NOTHING`, `LOCK_CAT2_INTERRUPTS`, `LOCK_ALL_INTERRUPTS`, `LOCK_WITH_SCHEDULER`.
- **Inter-OS-Application Communicator (IOC):** a configured, typed communication channel between OS-Applications, including across cores or protection domains.

### Static Configuration: OIL and ECUC/ARXML

| Aspect | OSEK (OIL) | AUTOSAR (ECUC / ARXML) |
| --- | --- | --- |
| Format | Textual `.oil` file | XML (ARXML) parameter containers |
| Tooling | Vendor OIL compiler | Vendor configurator plus AUTOSAR toolchain |
| Typical objects | `OS`, `TASK`, `ISR`, `ALARM`, `COUNTER`, `RESOURCE`, `EVENT`, `APPMODE` | `OsOS`, `OsTask`, `OsIsr`, `OsAlarm`, `OsCounter`, `OsScheduleTable`, `OsResource`, `OsEvent`, `OsApplication`, `OsSpinlock`, `OsIoc` |
| System-level input | Manual | System Description, ECU Extract, generated RTE and BSW schedule |

Key AUTOSAR parameters:

- `OsOS`: `OsStatus` (STANDARD / EXTENDED), `OsScalabilityClass` (SC1–SC4), `OsNumberOfCores`, hook enables.
- `OsTask`: `OsTaskPriority`, `OsTaskActivation`, `OsTaskSchedule`, `OsTaskAutostart`, `OsTaskEventRef`, `OsTaskResourceRef`, `OsTaskStackSize` (vendor-dependent), plus timing-protection sub-containers.

### API Summary

| Group | OSEK OS services | AUTOSAR additions |
| --- | --- | --- |
| Task | `ActivateTask`, `TerminateTask`, `ChainTask`, `Schedule`, `GetTaskID`, `GetTaskState` | `ActivateTaskAsyn`, `GetNumberOfActivatedCores`, cross-core activation |
| ISR | `Enable/DisableAllInterrupts`, `Suspend/ResumeAllInterrupts`, `Suspend/ResumeOSInterrupts` | `GetISRID`, `DisableInterruptSource`, `EnableInterruptSource`, `ClearPendingInterrupt` |
| Resources | `GetResource`, `ReleaseResource` | Spinlock services |
| Events | `SetEvent`, `GetEvent`, `ClearEvent`, `WaitEvent` | Cross-core `SetEvent` |
| Alarms | `GetAlarmBase`, `GetAlarm`, `SetRelAlarm`, `SetAbsAlarm`, `CancelAlarm` | `IncrementCounter`, `GetCounterValue`, `GetElapsedValue` |
| Schedule | None | `StartScheduleTable*`, `StopScheduleTable`, `NextScheduleTable`, `SyncScheduleTable` |
| Application | `GetActiveApplicationMode`, `StartOS`, `ShutdownOS` | `TerminateApplication`, `AllowAccess`, `CallTrustedFunction`, `CheckObjectAccess`, `ControlIdle` |

### Worked Example 1: OSEK OS (OIL + C)

Scenario: a 10 ms control task reads a sensor snapshot written by an ADC ISR. A communication task handles CAN receive events, and a 100 ms background task does diagnostics.

**Example** (OIL configuration; attribute names for stack size and ISR priority are vendor-specific and omitted)



```
OIL_VERSION = "2.5" : "demo_ecu";

CPU demo_ecu {
  OS os_cfg {
    STATUS = EXTENDED;
    STARTUPHOOK = TRUE;
    ERRORHOOK = TRUE;
    SHUTDOWNHOOK = FALSE;
    PRETASKHOOK = FALSE;
    POSTTASKHOOK = FALSE;
    USEGETSERVICEID = FALSE;
    USEPARAMETERACCESS = FALSE;
    USERESSCHEDULER = TRUE;
  };

  APPMODE OSDEFAULTAPPMODE {};

  RESOURCE resSensorBuf { RESOURCEPROPERTY = STANDARD; };

  EVENT evRxFrame { MASK = AUTO; };
  EVENT evTxDone  { MASK = AUTO; };

  COUNTER SysCounter {
    MINCYCLE = 1;
    MAXALLOWEDVALUE = 65535;
    TICKSPERBASE = 1;
  };

  TASK Task_Ctrl10ms {
    PRIORITY = 3;
    SCHEDULE = FULL;
    ACTIVATION = 1;
    AUTOSTART = FALSE;
    RESOURCE = resSensorBuf;
  };

  TASK Task_Comm {
    PRIORITY = 2;
    SCHEDULE = FULL;
    ACTIVATION = 1;
    AUTOSTART = TRUE { APPMODE = OSDEFAULTAPPMODE; };
    EVENT = evRxFrame;
    EVENT = evTxDone;
  };

  TASK Task_Diag100ms {
    PRIORITY = 1;
    SCHEDULE = FULL;
    ACTIVATION = 1;
    AUTOSTART = FALSE;
  };

  ISR Adc_ISR {
    CATEGORY = 2;
    RESOURCE = resSensorBuf;
  };

  ISR CanRx_ISR {
    CATEGORY = 2;
  };

  ALARM Alm10ms {
    COUNTER = SysCounter;
    ACTION = ACTIVATETASK { TASK = Task_Ctrl10ms; };
    AUTOSTART = TRUE { APPMODE = OSDEFAULTAPPMODE; ALARMTIME = 10; CYCLETIME = 10; };
  };

  ALARM Alm100ms {
    COUNTER = SysCounter;
    ACTION = ACTIVATETASK { TASK = Task_Diag100ms; };
    AUTOSTART = TRUE { APPMODE = OSDEFAULTAPPMODE; ALARMTIME = 100; CYCLETIME = 100; };
  };
};
```

**Example** (C application code; header and hook names follow the standard, vendor headers may differ)

```c
#include "os.h"

typedef struct { uint16 ch0; uint16 ch1; } SensorFrame;
static SensorFrame g_sensor;          /* shared between Adc_ISR and Task_Ctrl10ms */

ISR(Adc_ISR)                           /* category 2 */
{
    SensorFrame f = Adc_ReadFrame();
    GetResource(resSensorBuf);
    g_sensor = f;                      /* multi-field update, protected by PCP */
    ReleaseResource(resSensorBuf);
}

TASK(Task_Ctrl10ms)                    /* basic task */
{
    SensorFrame snap;
    GetResource(resSensorBuf);
    snap = g_sensor;                   /* consistent copy */
    ReleaseResource(resSensorBuf);

    Controller_Step(&snap);
    TerminateTask();
}

ISR(CanRx_ISR)
{
    Can_ReadToBuffer();
    (void)SetEvent(Task_Comm, evRxFrame);
}

TASK(Task_Comm)                        /* extended task */
{
    EventMaskType ev;
    for (;;) {
        (void)WaitEvent(evRxFrame | evTxDone);
        (void)GetEvent(Task_Comm, &ev);
        (void)ClearEvent(ev);
        if (ev & evRxFrame) { Comm_ProcessRx(); }
        if (ev & evTxDone)  { Comm_ProcessTx(); }
    }
}

TASK(Task_Diag100ms)
{
    Diag_Step();
    TerminateTask();
}

void StartupHook(void) { Timer_Start1ms(); }   /* timer ISR advances SysCounter */

void ErrorHook(StatusType e)
{
    if (e == E_OS_LIMIT) { Diag_LogOverrun(); }
}

int main(void)
{
    Mcu_Init();
    StartOS(OSDEFAULTAPPMODE);         /* does not return */
    return 0;
}
```

**Key Points**

- The ceiling of `resSensorBuf` equals the higher of the priorities of `Adc_ISR` and `Task_Ctrl10ms`, so no deadlock or unbounded inversion can occur.
- `Task_Comm` is the only task that can wait on `evRxFrame`. The ISR only signals.
- Both periodic tasks end with `TerminateTask()`.

### Worked Example 2: AUTOSAR OS (Schedule Table, Trusted Function, ProtectionHook)

**Example** (C-side logic; the scalability class SC4, OS-Applications, and timing parameters are defined in ARXML)

```c
#include "Os.h"

/* Start a repeating schedule table 5 ticks after now */
void StartupHook(void)
{
    (void)StartScheduleTableRel(SchedTbl_Powertrain, 5u);
}

/* Non-trusted application code calling a trusted service */
Std_ReturnType App_ReadCalibration(uint16 id, uint32 *out)
{
    CalibParams p = { id, out };
    return (Std_ReturnType)CallTrustedFunction(TRUSTED_FUNC_CALIB_READ, &p);
}

/* Protection violation handling policy */
ProtectionReturnType ProtectionHook(StatusType fatalError)
{
    switch (fatalError) {
        case E_OS_PROTECTION_ARRIVAL:
            return PRO_TERMINATETASKISR;      /* design decision: drop the faulty activation source */
        case E_OS_PROTECTION_TIME:
            return PRO_TERMINATETASKISR;
        case E_OS_PROTECTION_MEMORY:
        case E_OS_PROTECTION_EXCEPTION:
            return PRO_TERMINATEAPPL_RESTART; /* needs a configured restart task */
        default:
            return PRO_SHUTDOWN;
    }
}
```

**Schedule table design**

- A 20 ms table with expiry points at offsets 0, 5, 10, and 15 ms. At offset 0 it activates `Task_5ms` and `Task_20ms`, at 5 and 15 ms only `Task_5ms`, and at 10 ms both `Task_5ms` and `Task_10ms`.
- All periodic activations derive from one counter, which gives deterministic phase relationships and low jitter compared with independent alarms.
- With `IMPLICIT` synchronization and a table duration equal to the global-time cycle, the table can follow a synchronized time base.

**Timing protection parameters per task** (typical values are derived from measurement or static analysis, not from the OS):

- execution budget $\ge C_i$ plus margin,
- time frame $\le T_i^{\min}$,
- resource and interrupt lock budgets $\ge$ longest legitimate critical section.

### Real-Time Analysis

**Response-time analysis (RTA)** computes the worst-case time from release to completion of a task under fixed-priority preemptive scheduling. It iterates a fixed-point equation until it converges or exceeds the deadline.

For task $i$ with computation time $C_i$, period or minimum inter-arrival time $T_i$, release jitter $J_i$, and the set of higher-priority tasks $hp(i)$:

$$R_i^{(n+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(n)} + J_j}{T_j} \right\rceil C_j + \sum_{k \in ISR} \left\lceil \frac{R_i^{(n)}}{T_k} \right\rceil C_k$$

with $R_i^{(0)} = C_i + B_i$. The task is schedulable if $R_i \le D_i$. OS overhead (context switch, ISR prologue and epilogue) is added into $C_j$ and $C_k$.

**Blocking under PCP:** a task can be blocked by at most one critical section of a lower-priority task.

$$B_i = \max\{\, cs_{l,r} \;:\; l \in lp(i),\; \mathrm{ceil}(r) \ge P_i \,\}$$

Interrupt-disabled sections and non-preemptive tasks add to $B_i$.

**Utilization sanity check (rate-monotonic, sufficient only):**

$$U = \sum_i \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

**Example**

| Task | $C$ (ms) | $T=D$ (ms) | Priority | $B$ (ms) |
| --- | --- | --- | --- | --- |
| $\tau_1$ | 1 | 5 | High | 0.5 |
| $\tau_2$ | 2 | 10 | Medium | 0.5 |
| $\tau_3$ | 3 | 20 | Low | 0 |

Here $U = 0.2 + 0.2 + 0.15 = 0.55$.

- $R_1 = 1 + 0.5 = 1.5$
- $R_2$: start at $2.5$, then $2 + 0.5 + \lceil 2.5/5 \rceil \cdot 1 = 3.5$, which is stable.
- $R_3$: start at $3$, then $3 + 1 + 2 = 6$, then $3 + 2 + 2 = 7$, which is stable.

**Output**

- $R_1 = 1.5$ ms $\le 5$ ms
- $R_2 = 3.5$ ms $\le 10$ ms
- $R_3 = 7$ ms $\le 20$ ms
- All deadlines are met.

### Stack and Memory Considerations

- Basic tasks within one preemption chain can overlay stack usage, so total RAM is far lower than one stack per task. Extended tasks and tasks that block need dedicated stacks.
- Worst-case stack, with $s_k$ the stack depth of element $k$ in a preemption chain (tasks that can preempt one another in increasing priority order):

$$S_{wc} = s_{os} + s_{isr} + \max_{\text{chains}} \sum_{k \in chain} s_k$$

- AUTOSAR SC3 and SC4 add per-context MPU regions, which affects alignment and padding of stacks and data sections.
- Kernel RAM and ROM footprints are small (on the order of a few kilobytes for simple configurations) [Unverified; depends on vendor, feature set, and MCU].

### Integration with the AUTOSAR Classic Stack

- The **RTE** (Run-Time Environment) generator maps **runnable entities** (Software Component functions) onto OS tasks and generates the activation, event, and data-consistency code. Runnables mapped to the same task run sequentially, and mapping decisions drive blocking and response times.
- The **BSW Scheduler (SchM)** executes Basic Software `MainFunction` calls in OS tasks of configured periods.
- The **ECU State Manager (EcuM)** controls startup and shutdown and calls `StartOS` and `ShutdownOS`.
- Communication stacks (CAN, LIN, Ethernet), diagnostics (UDS), memory services (NvM), and watchdog management all run as OS tasks or ISRs under this scheduling model.
- The StbM and schedule table synchronization mechanisms let a set of ECUs follow a common time base, which is important for coordinated actuation.

### Safety and Security

- **Freedom from interference** (ISO 26262 concept): a lower-integrity software element must not corrupt a higher-integrity one. SC3 and SC4 provide spatial isolation (memory protection) and temporal isolation (timing protection) on a shared MCU.
- Commercial AUTOSAR OS implementations are commonly offered with ISO 26262 certification up to ASIL D [Unverified; scope depends on vendor, version, and MCU, so check the safety manual]. In industrial CPS, IEC 61508 plays the equivalent role.
- Security is not the OS's primary job. Typical security measures (secure boot, Hardware Security Module, SecOC message authentication, ISO/SAE 21434 processes) are implemented in surrounding layers, while the OS contributes isolation and controlled privilege.

### Implementations and Tooling

| Type | Examples (non-exhaustive) |
| --- | --- |
| Open source OSEK | Trampoline, ERIKA Enterprise |
| Commercial AUTOSAR OS | Vector MICROSAR OS, ETAS RTA-OS, Elektrobit EB tresos AutoCore OS |
| Typical MCU families | Infineon AURIX, NXP S32, Renesas RH850, TI Hercules |
| Analysis and tracing | Trace tools, static timing analysis tools, MPU configuration checkers, vendor profilers |

Typical toolchain flow: system description → ECU extract → OS, RTE, and BSW configuration → code generation → compile and link → timing validation on target.

### Comparison with Other RTOS Approaches

| Aspect | OSEK OS | AUTOSAR OS | FreeRTOS (typical) | POSIX / AUTOSAR Adaptive |
| --- | --- | --- | --- | --- |
| Object creation | Static | Static | Dynamic or static | Dynamic |
| Protection | None | MPU, timing, service (SC2–SC4) | Optional MPU port | MMU-based processes |
| Task blocking | Events (extended tasks) | Events | Queues, semaphores, notifications | Full POSIX primitives |
| Time-triggered tables | OSEKtime (separate) | Schedule tables | Not native | Not native |
| Multicore | Not specified | Specified (partitioned) | Vendor-specific | SMP |
| Typical target | 8/16/32-bit MCU | 32-bit MCU, safety-relevant | General MCU | Application-class SoC |

### Common Pitfalls and Best Practices

1. **Forgetting `TerminateTask()`** or returning from a task body: configure extended status in development to catch this.
2. **Unbounded interrupt disabling:** use nestable suspend calls and keep sections short.
3. **Mixing priorities and resources carelessly:** an ISR2 that uses a resource raises that resource's ceiling above every task. Review ceilings after configuration changes.
4. **Activation overruns:** a periodic task still running when its alarm fires returns `E_OS_LIMIT` for single-activation tasks. Treat it as a design error that needs an `ErrorHook` response.
5. **Using cat 1 ISRs for OS-related actions:** cat 1 ISRs must not call OS services.
6. **Counter wrap-around:** choose `MAXALLOWEDVALUE` and use absolute alarms consistently.
7. **Measuring only average execution time:** budgets and RTA require worst-case execution time (WCET) bounds.
8. **Testing protection only with nominal software:** inject faults to verify that `ProtectionHook` actions behave as intended.
9. **Ignoring cross-core effects:** cross-core activation latency and spinlock hold times add to response-time bounds in multicore configurations.

### Industry 4.0 Perspective

- Automotive ECUs running OSEK or AUTOSAR OS are CPS nodes in a connected production and lifecycle chain: end-of-line flashing and calibration, OTA updates, fleet diagnostics, and digital-twin data feeds.
- Classic Platform ECUs provide deterministic, safety-relevant control. AUTOSAR Adaptive and POSIX-based high-performance computers handle service-oriented, data-heavy functions. Gateways and service-oriented communication connect the two worlds.
- Model-based timing analysis (using the same OIL or ARXML configuration, task WCETs, and event chains) lets engineers validate end-to-end latency before hardware exists, which supports virtual commissioning.
- Similar static-configuration RTOS principles appear in industrial controllers, off-highway machinery, and e-mobility systems [Unverified breadth of adoption outside automotive].

**Conclusion**

OSEK OS defines a compact, deterministic, statically configured kernel built on fixed-priority preemptive scheduling, priority-ceiling resource sharing, and events. AUTOSAR OS keeps that core and adds the features modern CPS demand: protection domains, schedule tables, time synchronization, and multicore. Designing with them means choosing the right conformance and scalability class, configuring priorities and resources so that response-time analysis closes, and using protection mechanisms to keep faults contained.

**Related Topics**

- Fixed-priority scheduling theory: rate-monotonic analysis, deadline-monotonic analysis, and response-time analysis with jitter
- Priority Ceiling Protocol vs. Priority Inheritance vs. Stack Resource Policy
- OSEKtime and time-triggered architectures
- AUTOSAR RTE generation and runnable-to-task mapping
- AUTOSAR timing extensions and end-to-end event-chain latency analysis
- AUTOSAR Synchronized Time-Base Manager (StbM) and distributed time synchronization
- Multicore scheduling, spinlocks, and inter-core communication (IOC)
- MPU configuration and freedom from interference (ISO 26262)
- AUTOSAR Adaptive Platform and POSIX PSE51 RTOS profiles
- Hypervisors and mixed-criticality consolidation for software-defined vehicles
- Worst-Case Execution Time (WCET) analysis and measurement
- Other RTOS for CPS: FreeRTOS, Zephyr, RTEMS, and VxWorks