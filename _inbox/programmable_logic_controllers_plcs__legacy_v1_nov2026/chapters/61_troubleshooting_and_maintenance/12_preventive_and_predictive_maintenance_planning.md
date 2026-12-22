## Preventive and Predictive Maintenance Planning


### Prerequisites and Learning Progression

Maintenance planning for PLC-based systems rests on a handful of ideas. Each is listed with a short refresher so the later sections have a firm foundation.

| Prerequisite | Why it is needed first | Refresher |
| --- | --- | --- |
| PLC system architecture | Maintenance tasks are assigned to specific blocks (power, CPU, I/O, network, field devices, panel). | A PLC scans inputs, executes logic, and updates outputs. Hardware includes power supplies, CPU, I/O modules, communication modules, and cabinet infrastructure. |
| Failure, failure rate, and MTBF | Task intervals depend on how and when things fail. | Failure rate $\lambda$ is failures per unit time. For a constant rate, Mean Time Between Failures is $MTBF = 1/\lambda$. |
| Failure Mode and Effects Analysis (FMEA) | It identifies which failure modes matter and which tasks address them. | FMEA is a bottom-up method that lists failure modes, effects, causes, and controls, and ranks them by severity, occurrence, and detection. |
| Bathtub curve | It explains why some parts are replaced by time and others are inspected. | Failure rate is often high early (infant mortality), roughly constant in useful life, and rising in wear-out. |
| Basic measurement tools | Predictive work depends on measurements. | Multimeter, clamp meter, loop calibrator, thermal camera, and insulation tester each measure a specific quantity. |
| Safety procedures | Maintenance work exposes people to energy. | Lockout/tagout (LOTO) isolates and locks energy sources before work begins. |

**Learning progression used in this reference**

1. We need the maintenance strategy vocabulary first, because planning is a choice among strategies for each asset.
2. Then the failure-pattern logic, because the pattern determines which strategy fits.
3. Then PLC-specific tasks and intervals, because they turn strategy into a schedule.
4. Then predictive data from the PLC itself, because it connects theory to practice.
5. Then program logic, tools, metrics, and documentation, because they make the plan sustainable.

### Starting Concrete: One Plan from One Asset

Consider a 24 VDC power supply in a control cabinet. It runs continuously, sits in a warm enclosure, and contains electrolytic capacitors that dry out as they age. Three different maintenance responses are possible.

1. **Run to failure:** wait until it fails, then replace it. The PLC and all I/O lose power without warning.
2. **Preventive replacement:** replace it on a fixed calendar interval, whether or not it shows signs of wear.
3. **Predictive action:** monitor output voltage, ripple, and cabinet temperature, and replace it when trends show degradation.

Which response is best depends on the consequence of failure, the cost of each action, and how well the failure can be predicted. Maintenance planning is the disciplined process of making that choice for every asset and turning it into a schedule.

```mermaid
flowchart LR
    A["Asset: 24 VDC supply"] --> B{"Consequence of failure?"}
    B -->|"Low, cheap spare"| C["Run to failure"]
    B -->|"High, failure is age related and time predictable"| D["Preventive: scheduled replacement"]
    B -->|"High, failure shows measurable warning signs"| E["Predictive: monitor and act on condition"]
    B -->|"Unacceptable consequence"| F["Redundancy or redesign"]
```

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Corrective maintenance** | Repair performed after a failure has occurred. |
| **Reactive maintenance (run to failure)** | A deliberate or accidental decision to act only after failure. |
| **Preventive maintenance (PM)** | Planned tasks performed at fixed time, usage, or cycle intervals to reduce failure likelihood. |
| **Predictive maintenance (PdM)** | Tasks triggered by measured condition or trend, intended to act shortly before functional failure. |
| **Condition-based maintenance (CBM)** | Maintenance triggered by a measured condition threshold. PdM is often treated as CBM with trend-based forecasting. |
| **Proactive maintenance** | Eliminating root causes of failure, such as improving cooling or shielding, so failures do not occur. |
| **Prescriptive maintenance** | Analytics that recommend a specific action in addition to predicting a condition. |
| **Failure-finding task** | A scheduled test that reveals hidden failures of protective functions. |
| **PM interval** | Time, operating hours, or cycle count between repeated PM tasks. |
| **Work order** | A documented request and record of a maintenance task. |
| **CMMS** | Computerized Maintenance Management System, the software that holds assets, schedules, work orders, spares, and history. |
| **Asset criticality** | A ranking of how severely loss of an asset affects safety, environment, production, and cost. |
| **P-F interval** | The time between the point a developing failure becomes detectable (P, potential failure) and the point of functional failure (F). |
| **Planned maintenance percentage (PMP)** | Share of maintenance hours that were planned and scheduled. |
| **Mean Time To Repair (MTTR)** | Average time to restore function after a failure. |
| **Availability** | Fraction of time an asset is able to perform its function. |

### Maintenance Strategies Compared

| Strategy | Trigger | Strengths | Weaknesses | Typical PLC-system use |
| --- | --- | --- | --- | --- |
| **Run to failure** | Failure | No planning cost; no wasted life | Unplanned downtime; possible secondary damage; safety risk if the asset is protective | Non-critical indicator lamps, spare I/O channels, low-cost easily replaced items with on-hand spares |
| **Time-based preventive** | Calendar time | Simple, predictable workload | Can replace parts with life left; can introduce infant-mortality faults through disturbance | Batteries, fans, filters, contactors, torque checks |
| **Usage-based preventive** | Operating hours or cycles | Matches wear to actual duty | Needs counters and data | Contactors by switching cycles; pumps by run hours |
| **Condition-based** | Measured threshold | Acts when evidence exists | Needs sensors and defined limits | Supply voltage, cabinet temperature, communication error counters |
| **Predictive (trend-based)** | Forecast from trends | Can time the action close to need | Needs data history and analysis; false alarms possible | Scan-time growth, drive thermal trends, vibration trends |
| **Proactive (root-cause elimination)** | Recurring failure patterns | Removes the cause | Needs engineering effort | Add filters, shielding, ventilation, strain relief |

**Key Points**

- No single strategy is best for all assets. A balanced plan applies different strategies to different assets.
- A strategy is only valid if the failure it targets can be influenced by that strategy. Replacing a part on a schedule does not help a failure that is random and unrelated to age.
- Hidden failures need failure-finding tests regardless of how reliable the device is believed to be.

### Failure Patterns and Strategy Selection

Different components fail in different ways over time, and the pattern determines which strategy is justified.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 360" width="680" height="360" role="img" aria-labelledby="pf-title">
<title id="pf-title">P-F Curve (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">P-F Curve (svg_diagram)</text>
<line x1="70" y1="300" x2="640" y2="300" stroke="currentColor" stroke-width="2" />
<line x1="70" y1="300" x2="70" y2="50" stroke="currentColor" stroke-width="2" />
<path d="M 70 90 L 300 95 C 380 105, 430 150, 470 200 C 500 240, 520 270, 540 290" fill="none" stroke="currentColor" stroke-width="3" />
<line x1="70" y1="170" x2="640" y2="170" stroke="currentColor" stroke-width="1" stroke-dasharray="6,4" />
<text x="635" y="162" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">Detection threshold</text>
<circle cx="425" cy="170" r="6" fill="currentColor" />
<text x="425" y="150" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">P (detectable)</text>
<circle cx="540" cy="290" r="6" fill="currentColor" />
<text x="540" y="280" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">F (failed)</text>
<line x1="425" y1="320" x2="540" y2="320" stroke="currentColor" stroke-width="2" />
<text x="482" y="340" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">P-F interval</text>
<text x="190" y="75" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Healthy operation</text>
<text x="355" y="335" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Time</text>
<text x="28" y="175" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 28 175)">Asset condition</text>
</svg>

**Using the P-F interval**

The inspection or monitoring interval must be shorter than the P-F interval, or the failure can develop and complete between two checks. A commonly cited rule of thumb sets the inspection interval at about half the P-F interval, so there is time to react after detection. This is a heuristic, not a guarantee.

**Example**

If a connector develops detectable heating about 6 weeks before it fails (P-F interval of 6 weeks), a thermal inspection every 3 weeks gives a good chance of detecting it with about 3 weeks left to plan the repair. A thermal inspection every 12 weeks has a high chance of missing the window entirely.

**Matching strategy to failure behavior**

| Failure behavior | Example in PLC systems | Suitable approach |
| --- | --- | --- |
| Age-related wear-out with predictable life | Relay contacts, contactors, fans, batteries | Usage-based or time-based replacement |
| Gradual, measurable degradation | Supply output voltage, transmitter drift, terminal heating | Condition-based or predictive monitoring |
| Random failures with no early warning | Many electronic component failures | Redundancy, spares, fast repair (preventive replacement does not help) |
| Early failures after installation | Loose terminations, wiring errors | Commissioning checks, re-torque inspection after initial service |
| Hidden failures of protective devices | Interlocks, high-level trips | Proof tests (failure-finding tasks) |
| Systematic software failures | Scan-time overruns, logic defects | Change control, code review, runtime monitoring |

### Criticality Ranking: Deciding Where Effort Goes

Maintenance effort is finite, so the first planning step is to rank assets.

**Illustrative criticality scoring**

Score each asset from 1 (low) to 5 (high) for each factor, then combine.

| Factor | Question |
| --- | --- |
| Safety and environment | Could failure harm people or release material? |
| Production impact | How much output is lost per hour of downtime? |
| Repair difficulty | How long is the lead time for parts and how complex is the repair? |
| Failure likelihood | How often has this asset failed or how likely is it to fail? |
| Detectability | Would the failure be noticed before it causes the consequence? |

One simple combined index is:

$$Criticality = Safety \times Production \times Likelihood$$

Teams may add repair difficulty and detectability as multipliers or tie-breakers. The weighting is a local policy decision. The scores are ordinal and subjective, so they should be calibrated by a cross-functional group using site data.

**Example**

| Asset | Safety | Production | Likelihood | Criticality | Resulting class |
| --- | --- | --- | --- | --- | --- |
| Main CPU | 3 | 5 | 2 | 30 | A (high) |
| 24 VDC supply | 3 | 5 | 3 | 45 | A (high) |
| Conveyor limit switch | 2 | 3 | 4 | 24 | B (medium) |
| Panel indicator lamp | 1 | 1 | 4 | 4 | C (low) |

**Arithmetic check:** $3 \times 5 \times 3 = 45$ and $2 \times 3 \times 4 = 24$.

A reasonable policy is: Class A receives preventive and predictive tasks plus on-site spares; Class B receives preventive tasks and shared spares; Class C may run to failure with stocked replacements.

**Checkpoint 1.** An asset scores Safety 4, Production 2, Likelihood 3. Compute the index above and say which class it would belong to if Class A starts at 40 and Class B starts at 20. (Answers at the end.)

### Building the Preventive Maintenance Plan

```mermaid
flowchart TD
    A["1. Build asset register and hierarchy"] --> B["2. Rank asset criticality"]
    B --> C["3. Identify failure modes: FMEA or vendor guidance"]
    C --> D["4. Select strategy per failure mode"]
    D --> E["5. Define tasks, procedures, and acceptance limits"]
    E --> F["6. Set intervals: time, usage, or condition"]
    F --> G["7. Assign skills, tools, parts, and shutdown windows"]
    G --> H["8. Load into CMMS and schedule"]
    H --> I["9. Execute and record results"]
    I --> J["10. Review KPIs and failure history"]
    J --> K["11. Adjust tasks and intervals"]
    K -.-> D
```

**Step-by-step guidance**

1. **Build the asset register.** List every PLC, rack, module, power supply, network device, HMI, drive, field device, and panel component with a unique tag, location, model, firmware version, and installation date. Group into a hierarchy such as site, line, cabinet, device.
2. **Rank criticality** as shown above.
3. **Identify failure modes.** Use FMEA, vendor maintenance guidance, and site failure history.
4. **Select the strategy** for each failure mode using the pattern table.
5. **Write task procedures.** Each task needs an objective, safety precautions, tools, steps, acceptance limits, and what to do if limits are exceeded. Vague tasks such as "check panel" produce inconsistent results.
6. **Set intervals.** Start from vendor recommendations, adjust for environment and criticality, then refine from collected data.
7. **Assign resources.** Match tasks to skill levels, and schedule tasks that need a shutdown into planned downtime windows.
8. **Load into the CMMS** so work orders are generated automatically.
9. **Execute and record** measured values, not just "OK".
10. **Review and adjust** at defined intervals.

**Interval principles**

- Intervals must come from evidence. Typical starting points are given below, but vendor documentation and local conditions take precedence.
- Harsh environments (dust, heat, vibration, corrosive atmosphere, washdown) shorten intervals.
- Clean, climate-controlled rooms may justify longer ones.
- Consider grouping tasks onto a common schedule to reduce downtime windows, but avoid grouping so aggressively that tasks are performed far more often than needed.

### Typical PLC Maintenance Tasks and Starting-Point Intervals

[Unverified] The intervals below are commonly used industry starting points. They are not universal requirements, and vendor manuals and site conditions determine the actual values. Treat them as defaults to adjust from data.

**Daily or per-shift (operator rounds)**

| Task | What to check | Acceptance indicator |
| --- | --- | --- |
| PLC status LEDs | Run, fault, battery, communication LEDs | Normal pattern per vendor manual |
| HMI and alarm log | New or repeated alarms | No unexplained recurring alarms |
| Cabinet exterior | Door closed, fan running, no unusual noise or smell | Normal condition |
| Cabinet temperature display (if available) | Within design limits | Below the lowest rated limit of the components |

**Monthly**

| Task | What to check |
| --- | --- |
| Diagnostic buffer review | Recurring warnings, module faults, communication errors |
| Fan and filter inspection | Dirt loading, airflow, fan rotation |
| Backup verification | Latest program and configuration backup exists and is readable |
| Spare parts count | Quantities against minimum stock levels |

**Quarterly or semiannual**

| Task | What to check |
| --- | --- |
| Visual inspection of terminals and wiring | Discoloration, loose or damaged conductors, damaged insulation |
| Thermal imaging under normal load | Hot spots at terminals, breakers, contactors, supplies |
| Power supply measurements | Output voltage within tolerance, ripple level, load percentage |
| Communication health | Error counters, link status, switch port statistics |
| Proof tests of protective functions | Interlocks, high-level switches, emergency stop circuits function as intended |
| Contactor and relay inspection | Contact condition, operation counts versus rated life |

**Annual**

| Task | What to check |
| --- | --- |
| Terminal torque verification | Per manufacturer's torque specification, with the equipment de-energized and locked out |
| Grounding and shielding check | Continuity of ground connections and shield terminations |
| Surge protection devices | Status indicators or replace-after-event rule |
| Instrument calibration checks | Transmitters against reference standards |
| Battery replacement (battery-backed models) | Replace on the manufacturer's schedule, usually with power applied so retentive data is preserved if the vendor specifies this |
| Firmware and software review | Known vendor advisories, supported versions, patch policy |
| Disaster recovery test | Restore a backup to a spare or test CPU to prove the process works |
| Documentation audit | Drawings, I/O lists, and program match the installed system |

**Event-driven tasks**

| Event | Action |
| --- | --- |
| Power disturbance or lightning | Inspect surge protection; check supplies and communication modules |
| Water or contamination ingress | Inspect, clean, and dry before re-energizing |
| After any modification | Update drawings and backups; verify the backup is current |
| Repeated nuisance trips | Open a root cause investigation |

**Key Points**

- A battery-backed retentive memory loss is a classic preventable failure. Where the CPU uses a battery, track its replacement date as a hard task with no deferral.
- Torque checks should follow the manufacturer's values and apply to de-energized, locked-out equipment.
- Many modern PLCs avoid batteries by using non-volatile memory. Check the specific model to see whether a battery task applies.

### Replacement Interval Reasoning

**Wear-out replacement using cycle counts**

For an electromechanical device with a rated electrical life of $N_{rated}$ operations, the expected time to reach that life at a switching rate of $r$ operations per hour is:

$$T_{life} = \frac{N_{rated}}{r}$$

**Example**

A contactor with an electrical life of 500,000 operations that switches 40 times per hour:

$$T_{life} = \frac{500000}{40} = 12500\ \text{hours} \approx 1.43\ \text{years of continuous operation}$$

If the process is operated 16 hours per day, 5 days per week (about 4160 hours per year), the life is about $12500/4160 \approx 3.0$ years. A planned replacement is typically scheduled with a safety margin before the rated life, such as at 70 to 80 percent of rated operations, which is a policy choice and not a standard. Rated life depends on load type and category, so use the manufacturer's data for the actual load.

**Choosing a replace-versus-run decision by cost**

For an age-replacement policy with constant costs, a classic formulation chooses the replacement age $T$ that minimizes expected cost per unit time:

$$C(T) = \frac{C_p \cdot R(T) + C_f \cdot (1 - R(T))}{\int_0^T R(t)\,dt}$$

where $C_p$ is the cost of a planned replacement, $C_f$ is the cost of a failure replacement (including downtime), and $R(t)$ is the reliability function. This only produces a finite optimum when the failure rate increases with age (wear-out). With a constant failure rate, scheduled replacement does not reduce expected cost.

**Why constant failure rate defeats time-based replacement**

For an exponential life with constant $\lambda$, $R(t) = e^{-\lambda t}$ and the remaining life of a surviving part is statistically the same as that of a new part. Replacing it earlier gains nothing and adds the cost and risk of the replacement activity.

**Checkpoint 2.** A relay is rated for 100,000 operations and cycles 25 times per hour. How many hours until it reaches its rated life? (Answers at the end.)

### Predictive Maintenance Using PLC Data

A PLC is itself a data source. Many failure precursors can be measured by the PLC, trended in a historian, and compared to limits.

**Measurable indicators**

| Indicator | Source | What a trend suggests |
| --- | --- | --- |
| Maximum and average scan time | CPU diagnostic data | Rising value suggests added logic, communication load growth, or a developing performance problem |
| CPU load | CPU diagnostics where available | Reduced headroom |
| 24 VDC supply voltage | Analog input from a supply or DC-OK relay contact | Sag under load suggests supply aging or overload |
| Cabinet temperature | Temperature sensor on an analog or RTD input | Rising baseline suggests filter clogging, fan failure, or increased heat load |
| Communication error counters and retries | Network and module diagnostics | Increasing counts suggest connector wear, interference, or switch problems |
| Motor current | Drive or current transmitter | Rise suggests bearing wear, mechanical load increase, or electrical issues |
| Drive heatsink or motor temperature | Drive data | Rising trend suggests airflow, load, or fouling |
| Actuator stroke time (valve or cylinder) | Timing between command and feedback | Lengthening suggests friction, wear, supply pressure issues |
| Contactor or relay operation count | Counter in logic | Approach to rated life |
| Pump run hours and starts | Run-time accumulator in logic | Maintenance due by usage |
| Sensor signal noise and drift | Analog statistics in logic | Developing instrument or wiring issues |
| Number of alarms or faults per asset | Alarm log | Chronic issues needing root cause review |

Diagnostic data availability varies by platform, model, and firmware. Confirm in the vendor documentation which items are exposed.

**Alarm design for condition indicators**

Use at least two levels:

- **Warning** at a limit that triggers planned action at the next opportunity.
- **Alarm** at a limit that triggers urgent action.

Apply deadbands and time delays so brief excursions do not cause nuisance alarms.

**Trend-based forecasting**

A simple method fits a line to a degrading indicator and estimates when it will cross a limit. Given indicator readings $y_i$ at times $t_i$, a linear fit $y = a + b\,t$ gives a slope $b$. If the current value is $y_{now}$ and the action limit is $y_{limit}$, the estimated time to limit is:

$$t_{remaining} \approx \frac{y_{limit} - y_{now}}{b}$$

**Example**

A cabinet temperature baseline rises from 32 °C to 38 °C over 12 weeks, so $b = 0.5$ °C per week. If the action limit is 45 °C:

$$t_{remaining} \approx \frac{45 - 38}{0.5} = 14\ \text{weeks}$$

This projection assumes the trend remains linear. Degradation is often non-linear and can accelerate, so forecasts should be updated with each new reading and treated as estimates, not promises.

**Statistical process-control style limits**

For a stable baseline with mean $\mu$ and standard deviation $\sigma$, a common approach sets a warning limit near $\mu + 2\sigma$ and an alarm limit near $\mu + 3\sigma$. These assume approximately normal variation and a stationary process, which should be checked for the signal in question.

**Example**

Baseline scan time has $\mu = 12.0$ ms and $\sigma = 0.5$ ms. Then the warning limit is $12.0 + 2(0.5) = 13.0$ ms, and the alarm limit is $12.0 + 3(0.5) = 13.5$ ms.

**Data pipeline architecture**

```mermaid
flowchart LR
    A["PLC: counters, diagnostics, process values"] --> B["Collector: OPC UA, MQTT, or vendor driver"]
    B --> C["Historian or time-series database"]
    C --> D["Analysis: thresholds, trends, statistical limits"]
    D --> E["Alerts and dashboards"]
    D --> F["CMMS: auto-generated work order"]
    F --> G["Technician executes and records result"]
    G --> C
```

**Design considerations**

- Collect only what supports a defined maintenance decision. Large volumes of unused data add cost and clutter.
- Timestamp data consistently and note the sampling rate, since sampling must be faster than the changes that matter.
- Keep the control network secure. Place collectors and historians behind appropriate network segmentation and follow the site's security policy.
- Predictive models need baseline data from healthy operation, and thresholds should be revisited when the process changes.

### Example PLC Logic: Run-Time, Cycle Counting, and Condition Flags

The following IEC 61131-3 Structured Text sketch accumulates run hours, counts starts, tracks a supply voltage warning, and flags maintenance due. Instruction names and retentive-variable behavior vary by vendor, so test on the target platform. This logic provides maintenance information and is not a safety function.

```iecst
FUNCTION_BLOCK FB_AssetMaintenance
VAR_INPUT
    running          : BOOL;     // TRUE while the asset (for example, a pump) is running
    supplyVoltage_V  : REAL;     // Measured 24 VDC supply voltage
    resetService     : BOOL;     // Technician reset after completing service
END_VAR
VAR_INPUT CONSTANT
    serviceHours     : REAL := 4000.0;    // Run-hours between services
    maxStarts        : UDINT := 100000;   // Rated starts for the contactor, with margin applied
    voltageWarnLow_V : REAL := 23.0;      // Warning threshold
END_VAR
VAR_OUTPUT
    serviceDue       : BOOL;
    startsLimitNear  : BOOL;
    supplyWarning    : BOOL;
    runHours         : REAL;
END_VAR
VAR RETAIN
    runSeconds       : UDINT;    // Retentive so it survives power cycles
    startCount       : UDINT;
    hoursAtService   : REAL;
END_VAR
VAR
    tonOneSecond     : TON;
    rtStart          : R_TRIG;
    tonVoltage       : TON;
END_VAR

(* 1. Run-time accumulation: one count per second while running *)
tonOneSecond(IN := running AND NOT tonOneSecond.Q, PT := T#1S);
IF tonOneSecond.Q THEN
    runSeconds := runSeconds + 1;
END_IF;
runHours := UDINT_TO_REAL(runSeconds) / 3600.0;

(* 2. Start counting on rising edge *)
rtStart(CLK := running);
IF rtStart.Q THEN
    startCount := startCount + 1;
END_IF;

(* 3. Service due based on hours since last service *)
serviceDue := (runHours - hoursAtService) >= serviceHours;

(* 4. Contactor life warning at 80 percent of the starts limit *)
startsLimitNear := startCount >= (maxStarts * 8) / 10;

(* 5. Supply voltage warning with time delay to avoid nuisance alarms *)
tonVoltage(IN := supplyVoltage_V < voltageWarnLow_V, PT := T#10S);
supplyWarning := tonVoltage.Q;

(* 6. Technician reset after service *)
IF resetService THEN
    hoursAtService := runHours;
END_IF;
END_FUNCTION_BLOCK
```

**Design notes**

- Retentive variables hold counters across power loss. Confirm how the target platform declares and preserves retentive data, and back up those values since a program download can reset them on some platforms.
- The one-second timer pattern avoids floating-point accumulation drift from adding scan-time fractions.
- A reset input should be accessible only to authorized personnel, and resets should be logged.
- The 80 percent margin and 10-second delay are illustrative policy values.

### Spare Parts Planning

**Selection criteria**

| Factor | Consideration |
| --- | --- |
| Criticality | Class A assets justify on-site spares |
| Lead time | Long lead times justify more stock |
| Installed base | Many identical modules can share one spare |
| Failure rate | Higher rate needs more spares |
| Cost of holding | Expensive parts need justification |
| Obsolescence risk | Discontinued parts need lifecycle buy or migration planning |

**Reorder logic**

A basic reorder point is:

$$ROP = d \times L + S_{safety}$$

where $d$ is average demand per time unit, $L$ is the lead time in the same time units, and $S_{safety}$ is the safety stock.

**Example**

If a module is consumed at 0.5 units per month, the supplier lead time is 3 months, and safety stock is 1:

$$ROP = 0.5 \times 3 + 1 = 2.5$$

Reorder when stock falls to 3 units, since stock is counted in whole units.

**Additional practices**

- Store spares in a clean, dry, anti-static environment, and label with part number, firmware version, and hardware revision.
- Keep configuration backups so a replacement can be loaded quickly.
- Test spares periodically where practical. Electrolytic capacitors in long-stored units can degrade.
- Maintain a lifecycle register that tracks vendor end-of-sale and end-of-support notices for each model.

### Software and Data Maintenance

Maintenance planning for PLC systems includes the program, not just the hardware.

| Task | Purpose |
| --- | --- |
| Versioned backups of programs, configurations, and HMI projects | Recovery after hardware failure or incorrect change |
| Backup storage in at least two locations, with one offline or off site | Protection against loss and ransomware |
| Restore tests | Proof that backups are complete and usable |
| Change control and revision history | Traceability of who changed what and why |
| Comparison of running program against the stored master | Detects unauthorized or unrecorded changes |
| Firmware review | Awareness of vendor fixes and security advisories |
| User account and password review | Remove accounts that are no longer needed |
| Time synchronization | Consistent timestamps for diagnostics and event sequences |
| Documentation of forced I/O and bypasses | Prevents bypasses from being left in place |

**Key Points**

- A backup that has never been restored is an untested assumption. Include scheduled restore tests in the plan.
- Maintenance windows for firmware changes should include a rollback plan and testing, since updates can change behavior.

### Tools and Techniques for Condition Monitoring

| Technique | What it detects | Notes |
| --- | --- | --- |
| **Thermal imaging** | Loose or corroded connections, overloaded conductors, failing components | Take images under normal load, with enclosure access following arc-flash and electrical safety rules. Compare to baseline images. |
| **Multimeter and clamp meter** | Voltage, current, continuity | Use appropriately rated meters for the voltage category. |
| **Oscilloscope** | Ripple, noise, signal integrity, contact bounce | Use differential probes where needed for safety and accuracy. |
| **Loop calibrator** | 4–20 mA signals and transmitter response | Source or simulate loop current to test inputs and measure drift. |
| **Insulation resistance tester** | Degraded insulation in motors and cables | Requires de-energized, isolated equipment. |
| **Vibration analysis** | Bearing wear, misalignment, imbalance | Used on rotating equipment driven by PLC systems. |
| **Ultrasound** | Arcing, tracking, corona, leaks | Can find faults before they are visible. |
| **Network analyzers** | Packet loss, latency, retransmissions, duplicate addresses | Use port mirroring or vendor diagnostics. |
| **Power quality analyzer** | Sags, swells, harmonics, transients | Helps link random resets to supply events. |
| **Motor current signature analysis** | Electrical and mechanical motor issues | Specialized analysis of drive or motor current. |
| **Lubricant or fluid analysis** | Wear particles and contamination | Used on associated mechanical equipment. |

**Safety note:** Many condition monitoring tasks involve energized cabinets. Follow the site's electrical safety program, use appropriate personal protective equipment, and follow LOTO for any task that requires de-energizing.

### Key Performance Indicators

| KPI | Formula or definition | What it shows |
| --- | --- | --- |
| **Availability** | $A = \dfrac{MTBF}{MTBF + MTTR}$ | Fraction of time the asset can perform |
| **MTBF** | $\dfrac{\text{operating time}}{\text{number of failures}}$ | Reliability trend |
| **MTTR** | $\dfrac{\text{total repair time}}{\text{number of repairs}}$ | Repair speed |
| **PM compliance** | $\dfrac{\text{PM tasks completed on time}}{\text{PM tasks scheduled}} \times 100\%$ | Plan execution |
| **Planned maintenance percentage** | $\dfrac{\text{planned maintenance hours}}{\text{total maintenance hours}} \times 100\%$ | Proactive versus reactive balance |
| **Unplanned downtime** | Total hours of unplanned stoppage | Business impact |
| **Repeat failures** | Count of the same failure mode recurring | Root cause effectiveness |
| **Backlog** | Work hours waiting to be done | Resource adequacy |
| **Spare parts stockouts** | Count of events with no spare available | Inventory policy health |

**Example**

An asset operated for 4000 hours, had 4 failures, and total repair time was 20 hours.

$$MTBF = \frac{4000}{4} = 1000\ \text{h} \qquad MTTR = \frac{20}{4} = 5\ \text{h}$$



$$A = \frac{1000}{1000 + 5} \approx 0.995$$

The availability is about 99.5 percent.

**Using KPIs well**

- Compare trends over time and across similar assets rather than chasing a single absolute number.
- A high PM compliance value alone does not prove the plan is effective. Check that failure counts and unplanned downtime are falling.
- A very high PM compliance with unchanged failure rates may mean tasks do not address the actual failure modes.

### Documentation and Records

**Each work order should record**

- Asset tag, task identifier, date, and technician
- Measured values (as-found and as-left), not just pass or fail
- Parts used, with serial numbers where relevant
- Time spent
- Findings and any follow-up actions raised
- Link to related backups or drawing updates

**As-found and as-left readings** reveal drift between visits. As-found data is the basis for adjusting intervals: if as-found readings are always well within limits, the interval may be lengthened, and if readings are often near or beyond limits, it should be shortened.

**Maintenance plan document control**

- Keep the plan under revision control with an owner and review date.
- Link tasks to the FMEA entries, vendor manuals, and procedures that justify them.
- Keep procedures readable, with photos or diagrams where they reduce error.

### Optimizing the Plan Over Time

```mermaid
flowchart TD
    A["Collect failure and work order data"] --> B["Analyze: failure modes, repeats, as-found data"]
    B --> C{"Findings?"}
    C -->|"Task finds nothing for several cycles"| D["Lengthen interval or drop task"]
    C -->|"Failures occur between tasks"| E["Shorten interval or add monitoring"]
    C -->|"Same failure keeps recurring"| F["Root cause analysis and proactive fix"]
    C -->|"Failure no task can prevent"| G["Add redundancy, spares, or fast-repair provision"]
    D --> H["Update plan and CMMS"]
    E --> H
    F --> H
    G --> H
    H --> A
```

**Practical rules**

- Every task should trace to a failure mode it addresses. Tasks with no traceable purpose are candidates for removal.
- Review intervals using as-found data at least annually.
- Include a feedback path for technicians to propose changes, since they see conditions directly.
- Beware of over-maintenance. Each intervention carries a risk of introducing faults such as loose wiring, wrong settings, or damaged components.

### Planning Shutdowns and Execution

**Planning checklist for a shutdown window**

1. Define scope and tasks, with estimated durations.
2. Confirm access, permits, and LOTO plan.
3. Verify parts, tools, and test equipment are staged.
4. Back up the PLC program and configuration before starting.
5. Document starting conditions, including any forced I/O.
6. Execute tasks in a defined sequence, recording measurements.
7. Restore and test, including functional tests of interlocks and safety functions.
8. Confirm no forces, bypasses, or temporary changes remain.
9. Back up the final state and update documentation.
10. Review the outcome and capture lessons learned.

**Electrical safety reminder**

Work on or near energized electrical equipment is governed by regional rules and the site's electrical safety program. De-energize, lock out, and verify the absence of voltage before touching conductors where required. Be aware that some PLC cabinets contain multiple voltage sources, such as external 24 VDC, AC, and voltage from other panels, so check every source.

### Common Pitfalls and Best Practices

**Pitfalls**

- Copying a generic PM schedule without adjusting for criticality or environment.
- Treating all assets equally, which spreads effort thinly and misses the critical ones.
- Replacing parts by schedule when the failure is random and unrelated to age.
- Collecting condition data without defined limits, owners, or response actions.
- Setting alarm limits too tight, which causes alarm fatigue and ignored warnings.
- Never testing backups or spare parts.
- Skipping proof tests of protective functions because "they have never failed", which is exactly how hidden failures stay hidden.
- Leaving forces or bypasses in place after maintenance.
- Recording only "OK" with no measured values.
- Not updating drawings and program backups after changes.
- Ignoring obsolescence until a part is no longer available.
- Introducing faults through unnecessary intervention.

**Best practices**

- Rank assets by criticality and apply the right strategy to each.
- Base tasks on failure modes, using FMEA and failure history.
- Combine time-based tasks with condition monitoring where sensors and data are available.
- Schedule proof tests for all protective functions.
- Record measured as-found and as-left values.
- Keep backups versioned, stored in multiple places, and restore-tested.
- Review KPIs and adjust intervals annually.
- Track spares and obsolescence in a lifecycle register.
- Train technicians on the procedures and the reasons behind them.
- Keep safety procedures at the center of every task.

### Understanding Checkpoints Recap

**Checkpoint 3.** A pump has $MTBF = 2000$ h and $MTTR = 10$ h. Compute availability. (Answers below.)

**Checkpoint Answers**

1. Index: $4 \times 2 \times 3 = 24$. With Class A starting at 40 and Class B at 20, the asset is Class B. A reviewer should still look at the Safety score of 4, since a high safety score can justify a higher class regardless of the product.
2. $T_{life} = 100000 / 25 = 4000$ hours.
3. $A = 2000 / (2000 + 10) = 2000/2010 \approx 0.995$, about 99.5 percent.

**Conclusion**

Preventive and predictive maintenance planning turns an asset list into a prioritized, evidence-based schedule. The plan starts with criticality and failure modes, chooses a strategy that fits each failure pattern, sets tasks and intervals that come from data, and uses the PLC itself as a source of condition information. It is sustained by good records, spare parts and lifecycle management, tested backups, KPI review, and disciplined safety practice. Its effectiveness depends on feedback: as-found data, failure history, and technician input continuously refine what is done and how often.

**Related Topics**

- Failure Mode and Effects Analysis for task justification
- Reliability-Centered Maintenance task selection
- CMMS configuration and work order workflows
- Condition monitoring with OPC UA and MQTT data collection
- Thermal imaging inspection of control panels
- Proof testing and failure-finding intervals for safety functions
- Spare parts criticality classification and inventory policy
- PLC program backup, restore, and version control
- Obsolescence management and migration planning
- Root cause analysis for recurring failures
- Alarm management and rationalization
- Total Productive Maintenance and operator-led care
- Cybersecurity maintenance for industrial control systems