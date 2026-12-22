## Scripting and Automation in SCADA


### Overview

Scripting in a SCADA (Supervisory Control and Data Acquisition) system means writing small programs that run inside the SCADA runtime (server, gateway, or client) to extend, customize, and automate behavior beyond what the configuration tools provide. A PLC (Programmable Logic Controller) executes deterministic control logic on a fixed scan cycle. SCADA scripts operate at the supervisory layer, where timing is non-deterministic but the system has access to databases, networks, user interfaces, and enterprise systems.

Typical goals of SCADA scripting and automation:

- Perform calculations that are impractical in the PLC, such as statistics, unit conversions, OEE (Overall Equipment Effectiveness), and shift roll-ups.
- Move data between the plant floor and databases, MES (Manufacturing Execution System), ERP (Enterprise Resource Planning), cloud, and historians.
- Automate repetitive supervisory tasks such as recipe download, report generation, alarm notification, and backup.
- Customize operator interaction, including navigation, validation, confirmation dialogs, and role-based behavior.
- Provide glue logic between heterogeneous devices and protocols.

**Terminology refresher**

- **Tag**: a named data point in the SCADA system, mapped to a PLC address, an OPC UA node, or an internally calculated value. Each carries a value, a quality code, and a timestamp.
- **OPC UA**: a vendor-neutral, platform-independent industrial communication standard that exposes data as browsable nodes.
- **HMI (Human-Machine Interface)**: the operator-facing screens of the SCADA client.
- **Gateway / Server scope**: scripts that run centrally on the SCADA server, independent of any operator session.
- **Client scope**: scripts that run in an operator's client or browser session.

### Division of Responsibility: PLC Logic vs SCADA Scripts

The most important design decision is deciding where logic lives. SCADA scripts depend on network links, server availability, OS scheduling, and garbage collection, so they must never be the sole implementation of anything safety-critical or time-critical.

| Concern | Belongs in PLC | Belongs in SCADA script |
| --- | --- | --- |
| Safety interlocks, E-stops, permissives | Yes | No |
| Closed-loop control (PID, motion) | Yes | No |
| Sequence/state control of machines | Yes | Only supervisory requests |
| Sub-second timing and edge capture | Yes | No |
| Recipe storage, versioning, approval | No | Yes |
| Recipe parameter transfer | Handshake and range validation | Orchestration |
| Database logging and reporting | No | Yes |
| Alarm notification (email, SMS, voice) | No | Yes |
| Cross-system integration (MES, ERP, REST) | No | Yes |
| Multi-site aggregation and KPIs | No | Yes |
| Operator UI behavior | No | Yes |

**Rule of thumb**: if a failure of the SCADA server, network, or script could injure a person, damage equipment, or ruin product, the logic belongs in the PLC. Scripts should request actions through well-defined handshake tags and let the PLC validate and execute them. Behavior varies by system design and regulatory environment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="100%" role="img" aria-label="Layered architecture showing where scripting and automation run in a SCADA system">
<rect width="760" height="460" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">SCADA Scripting and Automation Layers (svg_diagram)</text>
<rect x="40" y="48" width="680" height="62" rx="8" fill="#e8f0fe" stroke="#3b6bd6" stroke-width="2" />
<text x="380" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Enterprise Layer: MES, ERP, SQL Historian, Cloud</text>
<text x="380" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Targets of integration scripts (SQL, REST, MQTT)</text>
<rect x="40" y="130" width="680" height="62" rx="8" fill="#e6f4ea" stroke="#2e8b57" stroke-width="2" />
<text x="380" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Client Layer: HMI Clients and Web Sessions</text>
<text x="380" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Client-scope scripts: UI events, navigation, operator prompts, validation</text>
<rect x="40" y="212" width="680" height="86" rx="8" fill="#fff4e0" stroke="#d98a00" stroke-width="2" />
<text x="380" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SCADA Server / Gateway Layer</text>
<text x="380" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Scripting engine: tag-change, timer, startup/shutdown, alarm pipelines, message handlers</text>
<text x="380" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Shared script libraries, scheduler, report engine, store-and-forward</text>
<rect x="40" y="318" width="680" height="42" rx="8" fill="#f3e8fd" stroke="#8a4fd6" stroke-width="2" />
<text x="380" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Communication Drivers: OPC UA, Modbus TCP, EtherNet/IP, S7</text>
<rect x="40" y="380" width="680" height="62" rx="8" fill="#fde8e8" stroke="#c0392b" stroke-width="2" />
<text x="380" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">PLC Layer: Deterministic Scan Cycle</text>
<text x="380" y="426" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Interlocks, safety, sequence control, PID, handshake bits (logic that must not depend on SCADA)</text>
<line x1="380" y1="112" x2="380" y2="128" stroke="#444444" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="380" y1="194" x2="380" y2="210" stroke="#444444" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="380" y1="300" x2="380" y2="316" stroke="#444444" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="380" y1="362" x2="380" y2="378" stroke="#444444" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
</svg>

### Scripting Platforms and Languages

Each SCADA product embeds its own scripting environment. The concepts (events, triggers, tag access, database access) transfer well between products even though syntax differs.

| Platform | Primary scripting language(s) | Notes |
| --- | --- | --- |
| Inductive Automation Ignition | Jython (Python 2.7 syntax in the 8.x series) | Gateway, client, and Perspective scopes; project library scripts; extensive `system.*` API |
| Siemens WinCC (Classic / V7) | VBScript, ANSI-C | Per-object events, global scripts, action scripts with triggers |
| Siemens WinCC Unified | JavaScript | Event-driven screen and system scripts |
| AVEVA Plant SCADA (formerly Citect) | Cicode | Procedural, C-like; runs as tasks with a cooperative scheduler |
| AVEVA System Platform / InTouch | QuickScript .NET, .NET extensions | Scripts attached to objects with execution types (on scan, data change, periodic, and others) |
| Rockwell FactoryTalk View | VBA (SE and ME variants differ), expressions, macros | Display-level code and derived tags |
| GE Proficy iFIX | VBA, Scheduler | Event and time-based Scheduler entries |
| Siemens WinCC OA | CTRL | C-like language with callbacks on data point changes |
| ScadaBR / Rapid SCADA | JavaScript / C#-based scripts | Open-source options; capabilities vary by version |

Language availability and API names change between product versions. Always verify against the vendor's documentation for the installed version.

### Script Execution Model

#### Trigger Types

| Trigger | Description | Typical Use |
| --- | --- | --- |
| Tag value change | Fires when a tag's value, quality, or timestamp changes | Event logging, derived calculations, handshakes |
| Timer (fixed delay / fixed rate) | Runs periodically | Roll-ups, polling external systems, health checks |
| Scheduled (cron-like) | Runs at specific wall-clock times | Daily reports, shift changeover, backups |
| Startup / shutdown | Runs when runtime or project starts or stops | Initialization, cache warm-up, state restore |
| UI event | Button click, window open/close, key press | Operator commands, validation, navigation |
| Alarm event | Alarm active, cleared, acknowledged | Notification, escalation, auto-logging |
| Message / inter-script | Another script or client sends a message | Decoupled client-to-server requests |
| External call | REST endpoint, web service, API | Integration with outside systems |

#### Execution Scope and Threading

- **Server/gateway scope** runs regardless of operator presence. It suits logging, integration, and any task that must continue 24/7.
- **Client/session scope** runs only while an operator is connected and should be reserved for UI behavior.
- Many platforms run event scripts on a shared thread pool. A long-running or blocking script (a slow database query, an unresponsive web call, a sleep) can delay other scripts. Use dedicated or asynchronous execution where the platform provides it.
- UI-thread scripts must complete quickly. A blocking call there freezes the operator's screen.
- Whether scripts for a single trigger run concurrently or serially varies by platform and configuration. Verify before assuming thread safety.

```mermaid
flowchart TD
    A["Trigger: tag change, timer, UI event, alarm, message"] --> B{"Execution scope"}
    B -->|"Server or gateway"| C["Server thread pool"]
    B -->|"Client or session"| D["Client thread"]
    C --> E["Validate tag quality and preconditions"]
    D --> E
    E -->|"Invalid"| F["Log warning and exit"]
    E -->|"Valid"| G["Execute logic: calculate, read and write tags, query database"]
    G --> H{"Success?"}
    H -->|"Yes"| I["Write result or acknowledge, then log audit entry"]
    H -->|"No"| J["Catch exception, log error, raise alarm or retry"]
```

### Core Scripting Capabilities

#### Tag Access

Scripts read and write tags by path or name. A read returns a value, a quality, and a timestamp. A robust script always checks quality before using a value, because a bad-quality value (communication loss, out of range, stale) is still a number.

#### Alarm Interaction

Scripts can query active alarms, acknowledge, shelve, or annotate them, and drive notification pipelines. Alarm philosophy (such as ISA-18.2 / IEC 62682 lifecycle practices) should govern what automation is permitted. Auto-acknowledging alarms from script is generally poor practice.

#### Database Access

Scripts execute SQL (select, insert, update, stored procedures) against relational databases. **Use parameterized queries** instead of string concatenation to prevent SQL injection and quoting errors.

#### Network and Protocol Integration

HTTP/REST clients, MQTT publishers, SMTP, SFTP, OPC UA clients, and web services are commonly available. Many platforms also support loading external libraries (.NET assemblies, Java JARs, COM objects) for additional functionality.

#### File and System Operations

Scripts can read and write CSV/JSON/XML, generate PDFs, and launch OS processes. These capabilities raise the security stakes and should be restricted by role and system policy.

#### User Interface and Security

Scripts can open windows, show confirmation dialogs, read the current user and roles, and enforce role-based behavior. Authorization checks performed only in client scripts can be bypassed, so enforce critical authorization on the server side as well.

#### Date, Time, and Calculation

Time handling is a frequent source of defects: time zones, daylight saving transitions, and clock drift between SCADA servers and PLCs. Store timestamps in UTC and convert only for display.

### Practical Examples

#### Example 1: Tag Change Script with Rising-Edge Detection (Ignition, Jython)

This script logs a batch record to a database when a `BatchComplete` bit transitions from false to true. A rising edge at time $t$ is defined as:

$$\text{edge}_t = (x_t = 1) \land (x_{t-1} = 0)$$

```python
logger = system.util.getLogger("Scripts.BatchLogger")

def valueChanged(tag, tagPath, previousValue, currentValue, initialChange, missedEvents):
    # Ignore the initial subscription evaluation and bad-quality values
    if initialChange or not currentValue.quality.isGood():
        return

    # Rising edge only
    if currentValue.value and not previousValue.value:
        try:
            base = str(tagPath).rsplit("/", 1)[0]
            paths = [base + "/BatchID", base + "/TotalKg", base + "/RecipeName"]
            vals = system.tag.readBlocking(paths)

            if not all(v.quality.isGood() for v in vals):
                logger.warn("Bad quality in batch data for %s; record skipped" % base)
                return

            system.db.runPrepUpdate(
                "INSERT INTO batch_log (batch_id, recipe, total_kg, completed_at) VALUES (?, ?, ?, ?)",
                [vals[0].value, vals[2].value, vals[1].value, system.date.now()],
                "ProductionDB")
            logger.info("Batch %s logged" % vals[0].value)
        except Exception as e:
            logger.error("Batch log failed: %s" % str(e))
```

**Output** (illustrative log lines; exact format varies by platform):



```
INFO  Scripts.BatchLogger - Batch B-20417 logged
WARN  Scripts.BatchLogger - Bad quality in batch data for [default]Mixer1/Batch; record skipped
```

#### Example 2: Gateway Timer Script for Production Roll-Up (Ignition, Jython)

```python
def rollupHour():
    logger = system.util.getLogger("Gateway.Rollup")
    try:
        paths = ["[default]Line1/Counts/Good", "[default]Line1/Counts/Reject"]
        good, reject = system.tag.readBlocking(paths)

        if not (good.quality.isGood() and reject.quality.isGood()):
            logger.warn("Skipping roll-up: bad quality on count tags")
            return

        total = good.value + reject.value
        yield_pct = 100.0 * good.value / total if total > 0 else 0.0

        system.db.runPrepUpdate(
            "INSERT INTO hourly_rollup (line, good, reject, yield_pct, ts) VALUES (?, ?, ?, ?, ?)",
            ["Line1", good.value, reject.value, yield_pct, system.date.now()],
            "ProductionDB")
        logger.info("Roll-up stored: yield=%.2f%%" % yield_pct)
    except Exception as e:
        logger.error("Roll-up failed: %s" % str(e))
```

The yield calculation is:

$$Y = \frac{N_{good}}{N_{good} + N_{reject}} \times 100\%$$

A timer script does not guarantee alignment to the top of the hour. For wall-clock-aligned records, use a scheduled script or compute the window boundaries inside the script. Counter resets and rollover should also be handled with deltas, not absolute values.

#### Example 3: Recipe Download with Verification (Ignition, Jython)

```python
def downloadRecipe(recipeId, unitPath):
    logger = system.util.getLogger("Scripts.Recipe")

    rows = system.db.runPrepQuery(
        "SELECT param_name, param_value FROM recipe_param WHERE recipe_id = ?",
        [recipeId], "ProductionDB")
    if len(rows) == 0:
        return (False, "Recipe not found")

    paths = [unitPath + "/Recipe/" + r["param_name"] for r in rows]
    values = [r["param_value"] for r in rows]

    # 1. Write parameters to PLC staging registers
    results = system.tag.writeBlocking(paths, values)
    if not all(r.isGood() for r in results):
        return (False, "Write failed for one or more parameters")

    # 2. Read back and verify
    readback = system.tag.readBlocking(paths)
    for p, expected, rb in zip(paths, values, readback):
        if not rb.quality.isGood() or abs(float(rb.value) - float(expected)) > 1e-6:
            logger.error("Verify mismatch on %s" % p)
            return (False, "Verification failed on " + p)

    # 3. Request the PLC to latch the staged values
    system.tag.writeBlocking([unitPath + "/Recipe/DownloadRequest"], [True])
    return (True, "Download requested; awaiting PLC acknowledgment")
```

The PLC owns range checking and latching. The script only stages, verifies, and requests. Acknowledgment is handled separately (see the handshake pattern below). Numeric comparison of floating-point values should use tolerances, and the verification approach depends on the data types of the PLC registers.

#### Example 4: VBScript Button Action (Siemens WinCC Classic)

```vb
Sub OnClick(ByVal Item)
    Dim tagStart, tagMode
    Set tagMode = HMIRuntime.Tags("Pump1_Mode")
    tagMode.Read

    If tagMode.Value = 1 Then      ' 1 = Remote mode in this example
        Set tagStart = HMIRuntime.Tags("Pump1_StartCmd")
        tagStart.Write 1
        HMIRuntime.Trace "Pump1 start requested by operator" & vbCrLf
    Else
        MsgBox "Pump is not in Remote mode", vbExclamation
    End If
End Sub
```

The script only issues a start request. The PLC still enforces permissives and interlocks before it starts the pump.

#### Example 5: Cicode Shift Roll-Over (AVEVA Plant SCADA)



```
FUNCTION ShiftRollover()
    REAL rTotal;
    REAL rStart;

    rTotal = TagRead("LINE1_COUNT_TOTAL");
    rStart = TagRead("LINE1_COUNT_SHIFT_START");

    TagWrite("LINE1_COUNT_SHIFT_PREV", rTotal - rStart);
    TagWrite("LINE1_COUNT_SHIFT_START", rTotal);

    ErrLog("Shift roll-over completed");
END
```

#### Example 6: QuickScript .NET Latching Logic (AVEVA System Platform)



```
' Execution type: Data Change on Me.Level
IF Me.Level > Me.HiHiLimit AND NOT Me.HiHiLatched THEN
    Me.HiHiLatched = TRUE;
    LogMessage("Tank level HiHi latched at " + Text(Me.Level, "#.0"));
ENDIF;

IF Me.Level < Me.ResetLimit THEN
    Me.HiHiLatched = FALSE;
ENDIF;
```

The use of separate set and reset thresholds provides hysteresis and prevents chatter. Execution types, function names, and syntax vary by product version.

#### Example 7: External Python Script Using OPC UA

Automation does not always run inside the SCADA product. An external script can connect through OPC UA. This example uses the open-source `asyncua` library.

```python
import asyncio
from asyncua import Client

async def main():
    url = "opc.tcp://scada-gw.plant.local:4840"
    async with Client(url) as client:
        node = client.get_node("ns=2;s=Line1.Counter")
        value = await node.read_value()
        print("Counter:", value)

asyncio.run(main())
```

Endpoint addresses, security policies, authentication, and node identifiers depend on the server configuration. In production, use signed and encrypted OPC UA sessions with certificates, and avoid anonymous access.

### Automation Patterns

#### Request/Acknowledge Handshake

Because SCADA and PLC scans are asynchronous, commands that must be reliably received use a handshake with explicit request, acknowledge, and fault bits.

```mermaid
sequenceDiagram
    participant Op as Operator
    participant S as SCADA Script
    participant DB as Recipe Database
    participant P as PLC
    Op->>S: Select recipe and press Download
    S->>DB: Query recipe parameters
    DB-->>S: Parameter set
    S->>P: Write parameters to staging registers
    S->>P: Read back and verify
    S->>P: Set DownloadRequest = 1
    P->>P: Validate ranges and latch parameters
    P-->>S: DownloadAck = 1 or DownloadFault = 1
    S->>P: Set DownloadRequest = 0
    P-->>S: DownloadAck = 0
    S->>S: Write audit record
    S-->>Op: Show result
```

Handshake design guidelines:

- The PLC clears or reacts to the request only after validation.
- The script applies a timeout and raises a fault if no acknowledgment arrives.
- The script clears the request bit after acknowledgment and waits for the PLC to clear the acknowledge bit.
- Counters or sequence numbers can distinguish repeated requests from stale ones.

#### Common Automation Patterns

| Pattern | Purpose | Key Considerations |
| --- | --- | --- |
| Edge detection | Act on transitions instead of levels | Keep previous-state memory; ignore initial evaluation |
| Debounce / deadband | Suppress chatter and noise | Time-based or value-based thresholds |
| Hysteresis | Separate set and reset thresholds | Prevents rapid toggling |
| Derived (calculated) tags | Compute values from other tags | Prefer expression engines for simple math |
| Supervisory state machine | Multi-step operator or batch workflows | Persist state; recover on restart |
| Scheduled reporting | Daily, shift, or monthly outputs | Handle time zones and missed runs |
| Store-and-forward | Buffer data during outages | Ensure no duplicates on replay |
| Alarm escalation | Notify, wait, re-notify, escalate | Respect acknowledgment; avoid alarm floods |
| Watchdog / heartbeat | Detect loss of communication | Write a toggling bit; PLC detects stalls |
| Message-based decoupling | Client requests, server executes | Validate on the server |

#### Watchdog Heartbeat

A SCADA timer script toggles a heartbeat tag. The PLC monitors it and, if the value does not change within a timeout, drives equipment to a safe state on its own. This lets the PLC detect a dead SCADA, and the safe-state logic stays in the PLC.

### Integration Automation

Scripts frequently bridge the plant floor and business systems, following the ISA-95 model of levels from field devices (Level 0-1), through supervisory control (Level 2), to manufacturing operations (Level 3) and business planning (Level 4).

| Integration | Common Mechanism | Notes |
| --- | --- | --- |
| Relational database | SQL via JDBC/ODBC | Parameterized queries; connection pooling; retry logic |
| MES / ERP | REST, SOAP, message queue, staging tables | Idempotent writes; correlation IDs |
| Cloud / IIoT | MQTT (including Sparkplug B), HTTPS | TLS; payload size and rate limits |
| Email / SMS | SMTP, gateway services | Rate-limit notifications |
| File exchange | CSV, XML, SFTP | Atomic file writes; naming conventions |
| Other SCADA/historians | OPC UA, vendor APIs | Namespace mapping and quality translation |

Design integration scripts to be **idempotent**: re-running after a failure should not create duplicate records or double-trigger downstream processes.

### Performance and Resource Management

Script load on the server can be modeled. For $n$ periodic scripts, where script $i$ has execution time $C_i$ and period $T_i$, the utilization of a single execution thread is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

If $U$ approaches 1 on a shared thread, scripts queue and become late. Keep $U$ comfortably low and move slow work to dedicated threads or asynchronous calls. Exact scheduler behavior varies by platform.

Another consideration is the polling rate of tag reads. With $N$ tags read every $T$ seconds, the read rate is:

$$R = \frac{N}{T}$$

Prefer subscription-based tag change triggers or bulk reads over polling many individual tags in a tight loop.

Performance guidelines:

- Read and write tags in **bulk** (a list of paths in one call) rather than one at a time.
- Avoid blocking calls on the UI thread. Use asynchronous execution for slow database or web calls.
- Never use unbounded loops or long `sleep` calls in event handlers.
- Cache reference data (such as lookup tables) instead of querying on every event.
- Limit the frequency of tag change scripts on fast-changing analog values by using deadbands or timer-based sampling.
- Monitor script execution times and queue depths using the platform's diagnostics.
- Avoid writing high-frequency data to relational databases row by row. Batch inserts or use the historian.

### Reliability and Error Handling

- **Check quality** of every tag value before use. Treat bad or uncertain quality as "no data".
- **Wrap logic in try/except** (or the platform's equivalent) and log the exception with context: tag path, user, parameters.
- **Distinguish transient from permanent failures.** Retry transient failures (network, database timeout) with a bounded count and backoff. Do not retry validation errors.
- **Fail safe.** If a script cannot complete a command, report it to the operator and, where appropriate, raise an alarm instead of silently ignoring the failure.
- **Persist state** that must survive restarts (in a database or persistent tag) instead of in memory-only variables.
- **Handle startup and shutdown.** Initialize variables explicitly. Do not assume the first value received is a transition.
- **Design for redundancy.** In redundant server pairs, scripts may run on one or both nodes depending on configuration. Make sure duplicate execution does not create duplicate outputs. Behavior is product-specific.

### Security, Safety, and Compliance

| Area | Practice |
| --- | --- |
| Least privilege | Run scripts with minimal permissions; restrict who can edit scripts |
| Authentication and authorization | Enforce roles on the server for any write-to-process action |
| Input validation | Range-check operator inputs and external data before writing to the PLC |
| Secrets management | Do not hard-code passwords or API keys in scripts; use the platform's credential store |
| Network segmentation | Follow IEC 62443 zone and conduit concepts between IT and OT |
| Audit trail | Log who changed what, when, and why; regulated industries may require electronic records and signatures (for example, FDA 21 CFR Part 11) |
| Script change control | Use review, approval, and versioning before deploying to production |
| Library and OS access | Restrict file, process, and network functions that scripts may call |
| Alarm integrity | Do not suppress, shelve, or acknowledge safety-related alarms automatically |

Scripts that write setpoints or commands to equipment extend the cyber-physical attack surface. A compromised or malformed script can affect the process, so PLC-side range checks, rate limits, and permissives are essential.

### Development Lifecycle

1. **Requirements**: define the trigger, inputs, outputs, failure behavior, and who owns the logic (PLC or SCADA).
2. **Design**: choose scope (server or client), trigger type, and data flow. Put reusable logic in shared project libraries instead of copying code between screens.
3. **Implementation**: follow naming conventions, add logging, and keep each script short and single-purpose.
4. **Testing**: use a simulator or test PLC and a non-production database. Test bad-quality inputs, communication loss, restarts, duplicated triggers, and boundary values.
5. **Version control**: export project resources to text and store them in Git or an equivalent system where the platform supports it.
6. **Deployment**: use a staged promotion (development, test, production) with a rollback plan.
7. **Monitoring**: review script logs and performance counters regularly.
8. **Documentation**: describe each script's purpose, triggers, dependencies, and safe behavior on failure.

**Example**: a recommended project structure for shared logic (names are illustrative):



```
project/
  scripts/
    lib/
      tagutil.py        # quality checks, bulk read helpers
      dbutil.py         # parameterized query wrappers
      recipe.py         # recipe download and verify
    events/
      batch_complete.py # thin handler that calls lib functions
  tests/
    test_recipe.py
```

Keep event handlers thin: they validate the trigger and delegate to library functions that are easier to test and reuse.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Ignoring tag quality | Logging or acting on stale or invalid data | Check quality on every read |
| Acting on initial value evaluation | Spurious events at startup | Test for the initial-change flag or equivalent |
| Blocking the UI thread | Frozen operator screen | Use asynchronous calls |
| String-concatenated SQL | Injection and quoting bugs | Use parameterized queries |
| Safety logic in scripts | Hazard when server or network fails | Implement in PLC; SCADA only requests |
| Unbounded retries | Resource exhaustion, message floods | Bounded retries with backoff |
| Time zone and DST mistakes | Misaligned reports and duplicated hours | Store UTC; convert for display |
| Copy-pasted code | Inconsistent fixes | Shared library functions |
| Counter rollover ignored | Negative or huge deltas | Delta logic with rollover handling |
| Silent exception swallowing | Undiagnosable failures | Log every exception with context |
| Both nodes of a redundant pair executing | Duplicate records or commands | Role-aware execution design |
| Hard-coded paths and credentials | Fragile and insecure deployments | Parameters and credential stores |

### Troubleshooting

1. **Script does not fire**: confirm the trigger is enabled, the tag actually changes (value, not just timestamp), the scope is correct, and the project is running.
2. **Script fires too often**: add a deadband, change the trigger to a timer, or add a state check to ignore repeated values.
3. **Script fires but data is wrong**: log inputs and quality at entry. Check data types, units, and scaling between the PLC and SCADA.
4. **Intermittent failures**: look at network and database timeouts, thread pool saturation, and concurrent executions.
5. **Works in testing but not in production**: compare permissions, database connection names, time zones, and tag provider names.
6. **Operator UI is slow**: find blocking calls in client event scripts and move them to asynchronous or server-side execution.
7. **Handshake hangs**: check which side last changed each bit, timeouts, and whether stale acknowledge bits remain set.
8. **Memory growth or slowdowns over days**: review caches, open connections, and unclosed resources. [Inference] Long-running scripts that accumulate state are a frequent cause.

### Key Points

- SCADA scripts extend the supervisory layer. They do not replace deterministic PLC control or safety logic.
- Choose the trigger (tag change, timer, scheduled, UI, alarm, message) and scope (server or client) deliberately. Server scope is the default for anything that must run unattended.
- Always check quality, handle exceptions, and log with context.
- Use handshakes, timeouts, and verification for commands that cross the SCADA-PLC boundary.
- Keep scripts short, reusable, version-controlled, tested, and governed by change control.
- Use parameterized SQL, role-based authorization on the server, and secure protocols for all integration.
- Monitor script performance and keep thread utilization low to avoid delayed or dropped events.

### Conclusion

Scripting and automation turn a SCADA system from a monitoring tool into an integrated supervisory platform that handles calculation, data movement, operator workflows, reporting, and enterprise integration. The language and API differ across products (Jython, VBScript, Cicode, QuickScript, JavaScript, VBA, CTRL), but the engineering principles are the same: place logic in the right layer, validate inputs and quality, design for failure, and treat scripts as controlled software artifacts. Applying these practices produces automation that is maintainable, secure, and safe to operate alongside deterministic PLC control.

### Related Topics

**Related Topics**

- SCADA tag architecture, scan classes, and subscriptions
- Alarm management and ISA-18.2 lifecycle
- Historian design, data compression, and store-and-forward
- Recipe and batch management (ISA-88)
- OPC UA information modeling and security
- MQTT and Sparkplug B for IIoT integration
- ISA-95 integration between SCADA, MES, and ERP
- IEC 62443 cybersecurity for industrial control systems
- Redundancy and failover in SCADA servers
- Testing, simulation, and DevOps practices for industrial software