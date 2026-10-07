## Preventive and Predictive Maintenance for PLC Systems


### Overview

A Programmable Logic Controller (PLC) system is more than a CPU. It includes the power supplies, I/O modules, backup batteries, network hardware, control cabinet, field wiring, field devices, and the software assets (programs, firmware, configurations, and credentials) that make the controller work. Each of these ages, drifts, or fails in its own way. A maintenance program manages this deliberately instead of waiting for a line-down event.

This reference covers the three maintenance philosophies, the reliability mathematics behind them, a practical PLC preventive maintenance (PM) program, condition-based and predictive maintenance (PdM) techniques including PLC-side monitoring code, and how to run the program with metrics, spares, and standards. Failure rates, battery life, fan life, and recommended intervals vary by manufacturer, model, and environment, so treat the numbers here as illustrative and confirm them in the vendor's installation and maintenance manuals.

**Safety note:** Maintenance on control panels involves shock, arc-flash, stored-energy, and unexpected-motion hazards. De-energize and apply lock out/tag out (LOTO) wherever practical, verify absence of voltage with a rated meter, use electrostatic discharge (ESD) precautions when handling modules, and follow the facility's electrical safety program (for example NFPA 70E). Do not change PLC operating modes, force I/O, or download programs on a running process without authorization and a documented procedure.

### Maintenance Strategies

| Strategy | Trigger | Strength | Weakness | PLC example |
| --- | --- | --- | --- | --- |
| **Reactive (run-to-failure)** | Failure has occurred | No planning cost; acceptable for cheap, non-critical, redundant items | Unplanned downtime, secondary damage, emergency costs | Replacing a failed indicator lamp |
| **Preventive (time- or usage-based)** | Calendar interval or usage count | Simple to schedule; catches wear-out and slow degradation | May replace healthy parts; does not help random failures | Annual terminal re-torque, scheduled battery replacement |
| **Condition-based** | A measured condition crosses a threshold | Acts only when needed | Requires measurement points and defined limits | Replace fan when cabinet temperature rise exceeds a limit |
| **Predictive** | Trend analysis forecasts when a limit will be reached | Schedules work just before failure; supports spares planning | Needs quality data, baselines, and analysis | Forecasting when a 24 V supply's ripple will exceed spec |
| **Proactive / reliability-centered** | Root-cause elimination and risk ranking | Removes recurring failure sources | Needs engineering effort and organizational discipline | Redesigning cabinet cooling after repeated thermal faults |

Most successful programs blend all of these. Low-cost, low-consequence items run to failure, wear-out items get preventive replacement, and high-consequence or hard-to-replace items get condition monitoring.

### Reliability Fundamentals

**Failure-rate behavior.** Many electronic and electromechanical components follow the "bathtub curve": an early-life period of elevated failures (infant mortality), a long useful-life period with a roughly constant random failure rate, and a wear-out period where the failure rate climbs. The curve decides which maintenance tool applies at each stage.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="Arial, sans-serif" font-size="12">
<title>Bathtub Curve and Maintenance Strategy (svg_diagram)</title>
<rect width="700" height="340" fill="#ffffff" />
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Bathtub Curve and Maintenance Strategy (svg_diagram)</text>
<line x1="60" y1="270" x2="660" y2="270" stroke="#333333" stroke-width="2" />
<line x1="60" y1="270" x2="60" y2="45" stroke="#333333" stroke-width="2" />
<text x="360" y="300" text-anchor="middle" fill="#111111">Operating time or cycles</text>
<text x="18" y="160" text-anchor="middle" fill="#111111" transform="rotate(-90 18 160)">Failure rate</text>
<line x1="200" y1="50" x2="200" y2="270" stroke="#999999" stroke-dasharray="5,4" />
<line x1="460" y1="50" x2="460" y2="270" stroke="#999999" stroke-dasharray="5,4" />
<path d="M 60 90 C 100 200, 150 225, 200 225 L 460 225 C 520 225, 620 190, 655 75" fill="none" stroke="#1a56b0" stroke-width="3" />
<text x="130" y="62" text-anchor="middle" font-weight="bold" fill="#b00020">Infant mortality</text>
<text x="130" y="78" text-anchor="middle" fill="#333333">Weibull shape &lt; 1</text>
<text x="330" y="62" text-anchor="middle" font-weight="bold" fill="#2e7d32">Useful life</text>
<text x="330" y="78" text-anchor="middle" fill="#333333">Weibull shape ≈ 1 (random)</text>
<text x="560" y="62" text-anchor="middle" font-weight="bold" fill="#b00020">Wear-out</text>
<text x="560" y="78" text-anchor="middle" fill="#333333">Weibull shape &gt; 1</text>
<text x="130" y="248" text-anchor="middle" fill="#111111">Commissioning tests,</text>
<text x="130" y="262" text-anchor="middle" fill="#111111">burn-in, loop checks</text>
<text x="330" y="248" text-anchor="middle" fill="#111111">Condition monitoring,</text>
<text x="330" y="262" text-anchor="middle" fill="#111111">spares, quick repair</text>
<text x="560" y="248" text-anchor="middle" fill="#111111">Scheduled replacement,</text>
<text x="560" y="262" text-anchor="middle" fill="#111111">predictive trending</text>
</svg>

**Key metrics.**

Mean time between failures (MTBF) for a repairable item and mean time to repair (MTTR):

$$MTBF = \frac{T_{operating}}{N_{failures}}$$

Steady-state availability:

$$A = \frac{MTBF}{MTBF + MTTR}$$

Under a constant failure rate $\lambda = 1/MTBF$, reliability over time $t$ is:

$$R(t) = e^{-\lambda t}$$

The more general Weibull model, with scale $\eta$ and shape $\beta$, is:

$$R(t) = e^{-(t/\eta)^{\beta}}$$

where $\beta < 1$ indicates infant mortality, $\beta \approx 1$ random failures, and $\beta > 1$ wear-out.

**Key insight:** Preventive replacement only improves reliability for items with an increasing failure rate ($\beta > 1$). For items with random failures ($\beta \approx 1$), the failure rate is independent of age, so replacing a healthy part on a schedule gives no reliability benefit and can introduce installation errors or new infant-mortality risk. This is why relay contacts, fans, batteries, and electrolytic capacitors are good PM candidates, while many solid-state modules are better served by monitoring and spares.

**Example: availability and the value of spares**

A production cell's control system has an aggregate MTBF of 8,000 h.

- With MTTR = 4 h (parts must be ordered): $A = 8000/8004 = 0.99950$, or 99.95%. Expected downtime is about $(1 - 0.99950) \times 8760 \approx 4.4\ h$ per year.
- With MTTR = 1 h (spare on the shelf, backup ready): $A = 8000/8001 = 0.99988$. Downtime is about $1.1\ h$ per year.

**Output (interpretation):** Cutting MTTR, through spares and current backups, improved availability as much as a large MTBF improvement would have, and often at lower cost.

**Example: Weibull-based replacement interval for a wear-out item**

An output relay has a characteristic life $\eta = 100{,}000$ operations and shape $\beta = 3$ (illustrative values). To keep the probability of survival at $R = 0.95$, solve for $t$:

$$t = \eta \left(-\ln R\right)^{1/\beta} = 100000 \times (0.0513)^{1/3} \approx 37{,}200\ \text{operations}$$

**Output (interpretation):** Replacing or moving the load to a different output at about 37,000 operations limits the chance of wear-out failure to roughly 5%. Real $\eta$ and $\beta$ come from vendor life data (which depends heavily on load type and current) or from the site's own failure history.

### Scope of a PLC Maintenance Program

**Failure modes, preventive actions, and predictive indicators by component**

| Component | Common failure mode | Preventive action | Predictive / condition indicator |
| --- | --- | --- | --- |
| **24 V DC power supply** | Aging electrolytic capacitors, rising ripple, voltage sag, overheating | Measure output voltage under load; replace at end of service life | Trend of supply voltage, ripple, and supply temperature; supply "DC OK" contact |
| **Backup battery** | Depletion causing loss of retentive memory or clock | Replace on the vendor's schedule; record install date | Battery-low status bit or LED |
| **Cooling fans and filters** | Bearing wear, clogged filters | Clean or replace filters; replace fans by age | Cabinet-to-ambient temperature rise; fan tachometer signal |
| **Relay outputs** | Contact wear, pitting, welding | Replace by operation count or use solid-state or interposing relays | Operation counter; command-versus-feedback mismatch |
| **Screw terminals** | Loosening from vibration and thermal cycling | Re-torque to specification | Thermal imaging trend; voltage drop across the terminal |
| **Communication cabling and connectors** | Damage, corrosion, loose connectors | Inspect and reseat; replace damaged cable | CRC errors, retries, and lost frames |
| **Removable memory (SD/flash)** | Finite write endurance, corruption | Replace per vendor guidance; limit unnecessary logging to the card | Card health flags, if provided |
| **Surge protection devices** | Degraded or spent varistors | Inspect status windows; replace after a surge event | Status contact or indicator |
| **UPS and battery backup** | Capacity fade | Load-test and replace on schedule | Runtime test results, battery impedance where available |
| **Field sensors and actuators** | Calibration drift, sticking, slowing response | Calibrate; exercise valves | Response-time and drift trends |
| **Enclosure** | Failed door seals, moisture, dust ingress | Inspect gaskets, glands, and drains | Humidity and temperature sensors |
| **Software assets** | Lost or outdated backups, undocumented changes | Backup, version control, restore drills | Online/offline program comparison, checksum mismatch |

### Preventive Maintenance Program

#### Suggested Task Schedule

Intervals depend on the environment (dust, heat, vibration, washdown), criticality, and vendor recommendations. The schedule below is a starting point, not a standard.

| Interval | Tasks |
| --- | --- |
| **Each shift / daily** | Check status LEDs and HMI diagnostic screens; note active alarms; listen for fan noise; check for odors or discoloration |
| **Weekly / monthly** | Review the CPU diagnostic buffer and event logs; check network error counters; confirm automated backups ran; review cabinet temperature trend; check door seals and filters visually |
| **Quarterly** | Clean or replace filters (more often in dusty areas); perform thermal imaging under normal load; check surge device indicators; check UPS status; verify time synchronization |
| **Annually** | Measure supply voltages and ripple under load; re-torque screw terminals per specification; test grounding and bonding; verify online program matches the archived copy; perform a restore drill; verify the battery status; test critical I/O points; verify analog calibration; review firmware and security patches; update the spares inventory |
| **Multi-year** | Replace backup batteries and UPS batteries per vendor intervals; replace aging fans and power supplies; replace removable memory cards; review component lifecycle status and plan module refresh |

#### Power and Backup Battery

- Measure the DC rail at the module terminals under normal load, not only at the supply. Many 24 V DC modules are specified around a 19.2–28.8 V continuous range (a commonly cited figure in IEC 61131-2 style specifications), but check each module's datasheet.
- Record supply ripple with an oscilloscope, or a meter with a peak-to-peak function, if the datasheet specifies a limit.
- Replace lithium memory-backup batteries on the manufacturer's schedule. Removing both main power and the battery can erase retentive memory and the real-time clock on some models, so many vendors recommend replacing the battery with power applied. This is vendor-specific, so follow the manual and have a current backup first. Some newer PLCs use capacitors or no battery at all.
- Test the UPS under load rather than assuming it works, because battery capacity fades gradually.

#### Cabinet Environment

PLC hardware commonly specifies an operating ambient in the range of about 0–55 °C, though ratings vary by model. Heat is the dominant accelerator of electronics aging.

A widely used rule of thumb for electrolytic capacitor life is that it halves for each 10 °C rise in temperature:

$$L = L_0 \cdot 2^{\frac{T_0 - T}{10}}$$

**Example:** A capacitor rated 10,000 h at 105 °C operating at 65 °C: $L = 10000 \times 2^{4} = 160{,}000\ h$ (about 18 years). At 85 °C the estimate falls to $40{,}000\ h$. This is an approximation; real life depends on ripple current, design, and manufacturer.

**Forced-air cooling estimate.** The airflow needed to remove a heat load $P$ (in W) with an allowed temperature rise $\Delta T$ (in K) is approximately:

$$\dot{V} \approx \frac{3.1 \cdot P}{\Delta T}\ \ \text{m}^3/\text{h}$$

This approximation applies to air at roughly sea-level conditions. For 300 W and a 10 K allowed rise, $\dot{V} \approx 93\ m^3/h$. Clogged filters reduce airflow, so the inside-to-outside temperature difference rises. That makes the temperature difference a useful predictive indicator.

#### Terminations and Thermal Imaging

- Re-torque screw terminals to the manufacturer's value with a calibrated torque driver. Spring-clamp and push-in terminals generally do not need re-torquing but still need visual inspection.
- Use thermal imaging under normal load to find hot connections. Compare like terminals against each other, since relative differences are more meaningful than absolute readings. Thresholds should come from site procedure or a recognized practice such as NFPA 70B.
- Opening an energized enclosure for imaging exposes personnel to arc-flash hazards. Follow the facility's electrical safety program, and consider infrared inspection windows.

#### Software and Configuration Assets

Software failures are often the longest outages because the fix depends on having the right files.

- **Backups:** Keep the full project (logic, hardware configuration, network settings, HMI project, safety program, retained data or recipes) in at least two independent locations, commonly described by the "3-2-1" practice: three copies, two media types, one offsite.
- **Version control:** Store programs in a version control or change-management system with a change description, author, and date.
- **Online/offline comparison:** Periodically compare the running program with the archived copy to detect undocumented changes. Many engineering tools provide a compare function or checksum.
- **Restore drill:** Restore a backup to a spare or test controller at least annually. An untested backup is an unverified assumption.
- **Firmware:** Track firmware versions for every module and drive. Read release notes, test in a non-production environment, and schedule installation in a downtime window.
- **Cybersecurity hygiene:** Review user accounts and passwords, disable unused ports and services, and apply security updates under change control. IEC 62443 provides a framework for industrial automation and control system security.
- **Real-time clock:** Verify clock accuracy or time-synchronization status, since timestamps matter for event correlation and trend analysis.

#### Network and Communications

- Inspect cables, connectors, shield terminations, and strain relief.
- Read managed switch counters (port errors, discards, link flaps) and store baselines.
- Verify redundancy features (ring recovery, redundant links) with a controlled test, since a failed redundant path is silent until the primary fails.
- Keep configurations of switches and gateways in the backup set.

#### Spare Parts Management

Rank spares by criticality (production impact, lead time, and availability). For identical items with a constant failure rate, the expected failures in a period $T$ across $N$ units is $\mu = N \lambda T$, and the probability of needing more than $s$ spares (a stockout) follows the Poisson distribution:

$$P(X > s) = 1 - \sum_{k=0}^{s} \frac{\mu^k e^{-\mu}}{k!}$$

**Example:** 20 identical modules, each with an MTBF of 500,000 h, over one year (8,760 h): $\mu = 20 \times 8760 / 500000 = 0.35$.

- With no spare: $P(X > 0) = 1 - e^{-0.35} \approx 0.30$.
- With one spare: $P(X > 1) \approx 0.05$.
- With two spares: $P(X > 2) \approx 0.006$.

**Output (interpretation):** The first spare removes most of the risk and later spares add little, so stock depth follows criticality. [Inference] Vendor MTBF values are often prediction-based and may differ from field experience, so adjust with the site's own failure history.

Spares practices:

- Store spares in ESD-safe packaging in a clean, temperature-controlled location.
- Match firmware and hardware revisions, or document how to update a spare.
- Keep spare configuration media or documented procedures with the spares.
- Rotate or power-test spares periodically. Stored electronics and batteries also age.

#### Lifecycle and Obsolescence

Manufacturers publish product lifecycle phases (naming differs by vendor, for example active, mature, limited availability, discontinued). Track each installed model's phase, plan migrations before spares become unavailable, and buy last-time spares deliberately.

### Predictive and Condition-Based Maintenance

#### Condition Indicators Available from the PLC System

| Indicator | Source | What it may reveal |
| --- | --- | --- |
| CPU scan time (current, maximum, average) | System data or diagnostic function | Program growth, communication load, watchdog margin erosion |
| CPU/module temperature | Diagnostic data, if supported | Cooling problems, ambient rise |
| Cabinet and ambient temperature | Added sensors | Filter clogging, fan failure |
| 24 V rail voltage | Analog input on the supply rail | Supply aging, overload, voltage drop |
| Supply "DC OK" or fault contacts | Digital input | Supply degradation |
| Channel diagnostics (wire break, short, over/under range) | I/O module diagnostic data | Field wiring and sensor faults |
| Output operation counts | Counter in program | Relay wear |
| Command versus feedback mismatch | Program logic | Welded contacts, failed actuators |
| Communication counters (CRC errors, retries, timeouts) | Device/driver/switch diagnostics | Cable damage, noise, failing connectors |
| Response time of actuators (for example valve travel time) | Timer in program | Wear, sticking, air-supply problems |
| Motor current or drive diagnostics | Drive data | Mechanical loading, bearing wear |
| Event and fault log frequency | Diagnostic buffer | Recurring intermittent faults |
| Battery status bit | System data | Approaching battery depletion |

Names, access methods, and availability differ by platform.

#### Analysis Techniques

**Baselining.** Capture the indicator under known-good conditions and normalize it for known influences. For example, use the difference between cabinet and ambient temperature $\Delta T = T_{cabinet} - T_{ambient}$ so summer heat is not mistaken for a fan failure.

**Statistical control limits.** For an indicator with baseline mean $\mu$ and standard deviation $\sigma$, flag an abnormal condition using:

$$UCL = \mu + 3\sigma$$

**Exponentially weighted moving average (EWMA).** This smooths noise and highlights slow drift:

$$z_t = \lambda x_t + (1 - \lambda) z_{t-1}, \qquad 0 < \lambda \le 1$$

A small $\lambda$ gives heavier smoothing and slower response.

**Rate of change.** A parameter moving quickly is often more informative than its absolute value.

**Remaining useful life (RUL) by linear extrapolation.** With a limit $x_{limit}$, current value $x_{now}$, and slope $m$:

$$t_{RUL} \approx \frac{x_{limit} - x_{now}}{m}$$

**Example:** Baseline cabinet temperature rise is 12 K. It is now 18 K and rising 0.5 K/month. The site limit is 25 K:

$$t_{RUL} \approx \frac{25 - 18}{0.5} = 14\ \text{months}$$

**Output (interpretation):** A linear estimate is only a planning aid. Filter clogging and fan degradation are usually nonlinear, so set an earlier action threshold (for example 20 K) to schedule cleaning well before the limit.

**Multi-indicator reasoning.** Combine indicators to avoid false conclusions. A rising CRC count together with a simultaneous rise in a motor's start frequency points toward electrical noise, while a rising CRC count on a single port with stable neighbors points toward that cable or connector.

[Inference] Machine-learning anomaly detection can reduce false alarms when many correlated indicators exist, but it needs representative, labeled, and well-governed baseline data. Simple thresholds and trends are often sufficient for PLC hardware health.

**Alert design.** Route maintenance conditions to maintenance staff and the work-order system rather than the operator alarm list, to avoid alarm floods (see ISA-18.2 and IEC 62682 for alarm management practice). Use two levels, a warning that schedules work and an alarm that indicates imminent failure, with time-delay debouncing.

#### Data Architecture for Condition Monitoring

```mermaid
flowchart LR
    A["PLC diagnostics: module status, scan time, comms counters"] --> B["Data acquisition: OPC UA, MQTT, or vendor drivers"]
    C["Added sensors: cabinet temperature, humidity, 24 V rail"] --> A
    D["Managed switch counters: SNMP"] --> B
    B --> E["Historian or time-series database"]
    E --> F["Trend analysis: baselines, limits, RUL estimate"]
    F --> G{"Limit approached?"}
    G -->|"No"| E
    G -->|"Yes"| H["CMMS work order with asset and priority"]
    H --> I["Planned maintenance task and spares"]
    I --> J["Update baselines and records"]
    J --> E
```

Design notes:

- Sample at a rate that matches the failure dynamics. Cabinet temperature can be sampled every minute or less, while communication counters over intervals of tens of seconds to minutes are often enough.
- Store timestamps, units, and the asset identifier with each value.
- Read-only monitoring paths reduce the risk that a monitoring tool disturbs the control system. Apply network segmentation and access control per IEC 62443 principles.
- Excessive polling or logging can add load to the CPU and network, so measure the impact before deployment.

#### PLC-Side Monitoring Examples

The following IEC 61131-3 Structured Text function blocks are illustrative. System data access (for example scan time) and available data types vary by platform, so adapt them to the target controller.

**Example: scan time statistics and watchdog-margin warning**

```iecst
FUNCTION_BLOCK FB_ScanMonitor
VAR_INPUT
    scanTime_ms  : REAL;   (* current scan time from platform-specific system data *)
    warnLimit_ms : REAL;   (* site warning limit *)
    watchdog_ms  : REAL;   (* configured watchdog time *)
    resetStats   : BOOL;
END_VAR
VAR_OUTPUT
    maxScan_ms : REAL;
    avgScan_ms : REAL;
    warnScan   : BOOL;
    marginLow  : BOOL;
END_VAR
VAR
    alpha       : REAL := 0.01;   (* EWMA weight *)
    initialized : BOOL;
END_VAR

IF resetStats OR NOT initialized THEN
    maxScan_ms  := scanTime_ms;
    avgScan_ms  := scanTime_ms;
    initialized := TRUE;
END_IF;

IF scanTime_ms > maxScan_ms THEN
    maxScan_ms := scanTime_ms;
END_IF;

avgScan_ms := alpha * scanTime_ms + (1.0 - alpha) * avgScan_ms;

warnScan  := maxScan_ms > warnLimit_ms;
marginLow := maxScan_ms > 0.5 * watchdog_ms;   (* 50 percent is a design guideline, not a standard *)
END_FUNCTION_BLOCK
```

**Output (expected behavior):** `avgScan_ms` follows the typical scan time, `maxScan_ms` captures the worst case since the last reset, and `marginLow` warns when the worst-case scan approaches the watchdog limit, giving early notice of program growth or communication load before a watchdog fault stops the CPU.

**Example: relay output cycle counter with wear warning**

```iecst
FUNCTION_BLOCK FB_OutputCycles
VAR_INPUT
    outputState : BOOL;        (* state of the monitored output *)
    resetCount  : BOOL;        (* maintenance reset after replacement; restrict access *)
    ratedCycles : UDINT := 100000;   (* from datasheet at the actual load type *)
END_VAR
VAR_OUTPUT
    fltWarn    : BOOL;         (* 80 percent of rated cycles *)
    fltReplace : BOOL;         (* 100 percent of rated cycles *)
END_VAR
VAR RETAIN
    cycleCount : UDINT;
END_VAR
VAR
    rtOn : R_TRIG;
END_VAR

rtOn(CLK := outputState);
IF rtOn.Q THEN
    cycleCount := cycleCount + 1;
END_IF;

IF resetCount THEN
    cycleCount := 0;
END_IF;

fltWarn    := cycleCount >= (ratedCycles / 10) * 8;
fltReplace := cycleCount >= ratedCycles;
END_FUNCTION_BLOCK
```

Notes: Edge detection is scan-based, so on/off transitions faster than the scan time can be missed. Rated electrical life depends on load type and current (inductive and inrush loads shorten it), so use the datasheet's electrical-life curve for the actual load.

**Example: run-hour meter for service-interval maintenance**

```iecst
FUNCTION_BLOCK FB_RunHours
VAR_INPUT
    running           : BOOL;
    serviceInterval_h : UDINT;
    resetService      : BOOL;    (* maintenance reset after service *)
END_VAR
VAR_OUTPUT
    hoursSinceService : UDINT;
    serviceDue        : BOOL;
END_VAR
VAR RETAIN
    secondsSinceService : UDINT;
END_VAR
VAR
    tickTon : TON;
END_VAR

tickTon(IN := running AND NOT tickTon.Q, PT := T#1S);

IF tickTon.Q THEN
    secondsSinceService := secondsSinceService + 1;
END_IF;

IF resetService THEN
    secondsSinceService := 0;
END_IF;

hoursSinceService := secondsSinceService / 3600;
serviceDue        := hoursSinceService >= serviceInterval_h;
END_FUNCTION_BLOCK
```

Note: Each one-second tick takes the preset time plus up to one scan, so the count runs slightly slow. If precision matters, accumulate elapsed time from the system clock instead.

**Example: EWMA trend monitor with debounced warning and alarm**

```iecst
FUNCTION_BLOCK FB_TrendMonitor
VAR_INPUT
    x         : REAL;               (* monitored value, for example cabinet temperature rise in K *)
    lambda    : REAL := 0.05;       (* smoothing factor *)
    warnHigh  : REAL;
    alarmHigh : REAL;
END_VAR
VAR_OUTPUT
    ewma  : REAL;
    warn  : BOOL;
    alarm : BOOL;
END_VAR
VAR
    initialized : BOOL;
    tonWarn     : TON;
    tonAlarm    : TON;
END_VAR

IF NOT initialized THEN
    ewma        := x;
    initialized := TRUE;
END_IF;

ewma := lambda * x + (1.0 - lambda) * ewma;

tonWarn(IN := ewma >= warnHigh,  PT := T#10M);
tonAlarm(IN := ewma >= alarmHigh, PT := T#10M);

warn  := tonWarn.Q;
alarm := tonAlarm.Q;
END_FUNCTION_BLOCK
```

**Output (expected behavior):** Brief spikes are smoothed out. A warning is raised only after the smoothed value stays above the warning limit for 10 minutes, and likewise for the alarm. Pick the timers and limits from the baseline data. Very slow drift may need trending outside the PLC in a historian.

**Example: communication error-ratio monitor using counter deltas**

```iecst
FUNCTION_BLOCK FB_CommHealth
VAR_INPUT
    totalFrames : UDINT;   (* cumulative counter from device or driver diagnostics *)
    errorFrames : UDINT;   (* cumulative CRC or retry counter *)
    sampleTrig  : BOOL;    (* pulse once per window, for example every 60 s *)
    warnRatio   : REAL := 0.001;
    alarmRatio  : REAL := 0.01;
END_VAR
VAR_OUTPUT
    errorRatio : REAL;
    noTraffic  : BOOL;
    warn       : BOOL;
    alarm      : BOOL;
END_VAR
VAR
    rtSample  : R_TRIG;
    prevTotal : UDINT;
    prevError : UDINT;
    dTotal    : UDINT;
    dError    : UDINT;
END_VAR

rtSample(CLK := sampleTrig);
IF rtSample.Q THEN
    (* Unsigned subtraction handles counter rollover on most platforms; behavior may vary.
       The first window after startup holds a large delta unless prev values are initialized. *)
    dTotal    := totalFrames - prevTotal;
    dError    := errorFrames - prevError;
    prevTotal := totalFrames;
    prevError := errorFrames;

    noTraffic := (dTotal = 0);
    IF dTotal > 0 THEN
        errorRatio := UDINT_TO_REAL(dError) / UDINT_TO_REAL(dTotal);
    ELSE
        errorRatio := 0.0;
    END_IF;

    warn  := errorRatio >= warnRatio;
    alarm := errorRatio >= alarmRatio;
END_IF;
END_FUNCTION_BLOCK
```

Notes: Using deltas over a window measures current link health rather than a lifetime average. Zero traffic is reported separately, because a dead link produces no errors but is worse than a noisy one.

### Setting Intervals and Priorities

**Criticality ranking.** Rank assets by consequences of failure (safety, environmental, production, quality), likelihood, and detectability. Failure mode and effects analysis (FMEA) expresses this as a risk priority number:

$$RPN = S \times O \times D$$

where $S$ is severity, $O$ is occurrence likelihood, and $D$ is detection difficulty, each scored on a defined scale. Give the highest-RPN items tighter inspection, better monitoring, and spares.

**Choosing the strategy for each item.**

1. Are consequences of failure low and the item cheap and quick to replace? Use run-to-failure.
2. Does the item wear out with age, cycles, or hours ($\beta > 1$)? Use a preventive replacement schedule.
3. Does a measurable indicator degrade before failure? Use condition-based or predictive maintenance.
4. Are failures random with high consequence? Use redundancy, spares, and fast-restore preparation such as backups and documented procedures.

**Adjusting over time.** Start with vendor recommendations, then adjust using the site's failure records. Lengthen intervals where inspections consistently find nothing, and shorten them where failures occur between inspections.

### Running the Program

**Roles and records.**

- Assign an owner for each asset class (for example, controls engineering for software, electrical maintenance for cabinets).
- Record each task in a computerized maintenance management system (CMMS) with the asset ID, task, date, findings, measurements, parts used, and technician.
- Maintain an asset register that includes model, serial number, firmware, install date, location, and lifecycle status.

**Example maintenance record entry**

| Field | Example content |
| --- | --- |
| Asset | Cabinet CP-12, 24 V DC supply PS-1 |
| Task | Annual supply voltage and ripple check |
| Measured | Output under load and ripple, recorded against the previous year |
| Finding | Ripple increased versus baseline; within datasheet limit |
| Action | Retest in six months; order a spare supply |
| Technician / date | Name, date |

**Workflow for a condition alert.**

```mermaid
flowchart TD
    A["Condition alert raised"] --> B{"Confirmed by check or second indicator?"}
    B -->|"No"| C["Log as false alarm and review threshold"]
    B -->|"Yes"| D{"Immediate risk to safety or production?"}
    D -->|"Yes"| E["Emergency response under LOTO and safe-state procedure"]
    D -->|"No"| F["Create planned work order and reserve spares"]
    F --> G["Perform work in scheduled downtime"]
    E --> H["Verify operation and restore backups if needed"]
    G --> H
    H --> I["Record findings and update baselines and documents"]
```

**Key performance indicators.**

$$\text{PM compliance} = \frac{N_{\text{completed on time}}}{N_{\text{scheduled}}} \times 100\%$$

Other useful measures are MTBF and MTTR trends, availability, the ratio of planned to unplanned work, repeat failures on the same asset, the number of alerts that led to confirmed findings versus false alarms, backup restore-test pass rate, and spares stockout events.

### Safety and Standards

- **Safety-instrumented functions:** Safety PLCs and safety functions have proof-test intervals derived from the safety integrity calculation. Follow the safety manual and the applicable functional safety standards (for example IEC 61508 and IEC 61511). Do not treat proof testing as ordinary PM.
- **Electrical safety:** NFPA 70E addresses electrical safety in the workplace. NFPA 70B is a recommended practice for electrical equipment maintenance, and it covers thermal inspection and testing practices.
- **Equipment requirements:** IEC 61131-2 defines PLC equipment requirements and test criteria, including electrical and environmental ratings.
- **Condition monitoring:** ISO 17359 provides general guidelines for condition monitoring and diagnostics of machines, and ISO 13374 addresses condition monitoring data processing.
- **Asset management and security:** ISO 55000 covers asset management systems, and IEC 62443 covers industrial automation and control system security.

Consult the current editions and local regulations, since requirements differ by jurisdiction.

### Common Pitfalls

- Treating backups as complete without ever testing a restore.
- Backing up the logic but not the hardware configuration, network settings, HMI project, or retained data.
- Replacing a memory battery without a current backup and without confirming the vendor's procedure.
- Scheduling replacement of items with random failure patterns, which adds work without improving reliability.
- Measuring supply voltage only at the supply, so cable and terminal drop go unnoticed.
- Setting monitoring thresholds without a baseline, producing either constant nuisance alerts or none.
- Sending maintenance alerts to the operator alarm list, causing alarm floods.
- Ignoring seasonal ambient effects when trending temperature.
- Letting firmware drift across identical modules so that spares are not interchangeable.
- Leaving forces or temporary changes in the program after troubleshooting.
- Failing to update drawings, spare lists, and the asset register after modifications.

**Key Points**

- Combine strategies: run-to-failure for cheap, low-impact items, preventive replacement for wear-out items, and condition-based or predictive maintenance where a measurable indicator degrades before failure.
- Preventive replacement only improves reliability for components whose failure rate increases with age or use. Do not schedule replacement for purely random failures.
- Availability depends on both MTBF and MTTR, and spares, current backups, and documented restore procedures reduce MTTR cheaply.
- The highest-value PM tasks for PLC systems are terminal inspection and torque, power supply and battery checks, cabinet thermal management, and verified software backups.
- Cabinet temperature rise, 24 V rail quality, scan-time margin, communication error counters, and output cycle counts are practical, low-cost condition indicators.
- Baselines and normalization are what make trend analysis meaningful.
- Route maintenance alerts to maintenance staff and the CMMS, and use warning and alarm levels with time delays.
- Safety functions follow their own proof-test requirements from the safety manual and applicable standards.
- Intervals, ratings, and diagnostics access vary by manufacturer and model, so confirm against vendor documentation.

**Conclusion**

Preventive and predictive maintenance turn PLC reliability from luck into a managed process. A sound program identifies which components wear out and which fail randomly, applies scheduled work where it helps, and uses measurements to act only when needed. Its software side matters as much as its hardware side: verified backups, controlled firmware, and documented configurations keep a hardware failure from becoming a lengthy outage. Combined with trend data from the PLC itself, spares sized to criticality, and records that feed continuous improvement, this approach reduces unplanned downtime and lets teams spend their effort on planned work.

**Related Topics**

- Reliability-centered maintenance (RCM) and FMEA for control systems
- Weibull analysis and life-data analysis
- CMMS configuration and asset hierarchies for automation equipment
- Thermal imaging and electrical predictive maintenance techniques
- Cabinet thermal design and environmental protection
- Backup, version control, and disaster recovery for industrial control systems
- Firmware management and industrial cybersecurity (IEC 62443)
- Network monitoring with SNMP and industrial protocol diagnostics
- Condition monitoring of drives, motors, and field devices
- Safety instrumented system proof testing
- Lifecycle management and migration planning for legacy PLC platforms
- Alarm management for maintenance notifications (ISA-18.2)