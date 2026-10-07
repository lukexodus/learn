## Leak Detection and Vacuum Diagnostics


### Overview

**Leak detection and vacuum diagnostics** is the discipline of locating, quantifying, and trending unwanted air ingress in a vacuum gripping circuit, and of using pressure, flow, and timing signals to assess the health of the whole system. Leaks arise at cup-to-part interfaces (which are often intentional or unavoidable on porous loads), at fittings, tubing, check valves, valve seats, filters, and reservoirs. Diagnostics turns raw sensor data (vacuum level, pump-down time, decay rate, restart count, supply consumption) into maintenance actions before failures cause dropped parts or line stoppages.

Refresher on the circuit context: a **vacuum circuit** is the pneumatic network between the vacuum source (ejector, pump, or blower) and the suction cups. A **check valve** retains vacuum on the cup side after the supply stops, so its leakage sets hold time. A **vacuum sensor** placed on the cup side of the check and zone valves reports real cup vacuum, and a **zone valve** isolates a cup group so that a leak in one zone can be located separately from the rest.

**Key Points**

- A leak is characterized by its **flow** $Q_{leak}$ (free-air equivalent, NL/min) at a stated vacuum level, not by a pressure reading alone.
- Two complementary test families exist: **decay tests** (source isolated, watch vacuum rise) and **flow-balance tests** (source running, compare steady vacuum or supply consumption against a baseline).
- Diagnostics work best against a **stored baseline** recorded on a known-good gripper; absolute thresholds without a baseline are weak indicators.
- Segment isolation (zone valves, manual valves, blanking plugs) turns a whole-circuit problem into a search over a few segments.
- Leak sources fall into categories with distinct signatures: part-interface leaks depend on the load, hardware leaks are constant, and valve-seat leaks depend on valve state.
- Ultrasonic, soap-solution, and pressure-rise methods are the practical field tools; helium mass-spectrometer methods target deep-vacuum systems and are rarely justified for suction gripping.

### Leak Physics

#### Leak Flow Versus Vacuum Level

Flow through a small leak path depends on the pressure ratio across it. For a leak from atmosphere ($p_{atm}$) into a circuit at absolute pressure $p$, the flow is subsonic when $p/p_{atm}$ exceeds the critical ratio and choked (sonic) when it falls below it:

$$\frac{p^*}{p_{atm}} = \left(\frac{2}{\gamma + 1}\right)^{\frac{\gamma}{\gamma - 1}} \approx 0.528 \quad (\gamma = 1.4)$$

At working vacuum levels in suction gripping, $p$ is typically between about 20 and 60 kPa absolute, so many leaks are at or near choked conditions (below about 53.5 kPa absolute) and their mass flow is then nearly independent of the downstream vacuum level. [Inference: real leak paths (porous media, labyrinth seals, cracks) may be laminar or transitional rather than orifice-like, and the pressure dependence varies with geometry.]

For an orifice-like leak of effective area $A_L$ in the choked regime:

$$\dot{m}_{leak} = C_d A_L p_{atm} \sqrt{\frac{\gamma}{R T}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{\gamma-1}}}$$

A useful conversion links leak flow to an equivalent orifice diameter. At standard conditions a choked orifice passes roughly 0.5 to 1 NL/min per 0.1 mm² of area [Inference: order-of-magnitude figure; verify with a flow standard], so a 0.3 mm diameter hole (area 0.07 mm²) leaks on the order of a few tenths of a NL/min.

#### Effective Leak Conductance

For comparison across vacuum levels, express a leak as an effective conductance $L$ (volumetric, at local conditions):

$$L = \frac{Q_{leak}}{\Delta p}\bigg|_{\text{operating point}}$$

where $\Delta p$ is the pressure difference across the leak. Conductance is only meaningful at the operating point at which it was measured.

#### Steady Vacuum Under Leakage

With the source running, the achievable vacuum is set where source flow equals leak flow:

$$Q_s(p_v) = Q_{leak}(p_v)$$

Graphically this is the intersection of the source flow curve (from the ejector or pump datasheet) and the leak characteristic. A growing leak moves the intersection toward shallower vacuum, which is why a slowly rising leak first appears as a gradual drop in maximum achieved vacuum.

### Detection and Quantification Methods

```mermaid
flowchart TD
    A[Leak suspected] --> B{Source running or isolated?}
    B -- Isolated --> C[Pressure-rise / decay test]
    B -- Running --> D[Steady-state vacuum or flow comparison]
    C --> E[Compute Q_leak from decay rate]
    D --> F[Compare against baseline]
    E --> G{Above limit?}
    F --> G
    G -- No --> H[Log result, continue]
    G -- Yes --> I[Segment isolation]
    I --> J[Locate: ultrasonic / soap / blanking]
    J --> K[Repair or replace, retest]
```

#### Pressure-Rise (Decay) Test

Isolate a segment of known volume (close the source and any zone valves, leaving the check valve and cups sealed against a blank or a sealed part), record the initial vacuum, and observe the rise in absolute pressure over time. For small changes relative to atmosphere and a constant leak:

$$\frac{dp}{dt} \approx \frac{p_{atm}\, Q_{leak}}{V}$$

so:

$$Q_{leak} \approx \frac{V}{p_{atm}} \cdot \frac{\Delta p}{\Delta t}$$

with $V$ the isolated volume, $\Delta p$ the pressure rise, and $\Delta t$ the observation time. [Inference: constant-leak, isothermal approximation; the isothermal assumption fails immediately after rapid evacuation because gas warms as it re-equilibrates, and outgassing or adsorbed moisture adds an apparent leak on top.]

**Example**

A cup manifold and tubing with isolated volume $V = 0.35$ L is evacuated to -70 kPa gauge (31.3 kPa abs.). With the source closed and the check valve holding, the sensor records a rise to -58 kPa gauge (43.3 kPa abs.) over 6 s.

$$\Delta p = 43.3 - 31.3 = 12.0\ \text{kPa}$$



$$Q_{leak} \approx \frac{0.35}{101.3} \times \frac{12.0}{6.0} = 0.00691\ \text{L/s} = 0.415\ \text{L/min}$$

**Output**

| Quantity | Value |
| --- | --- |
| Pressure rise | 12.0 kPa in 6 s (2.0 kPa/s) |
| Estimated leak flow | ~0.42 L/min (free-air equivalent) |

[Inference] The constant-leak assumption slightly overestimates the flow when the pressure rise is large relative to atmosphere, because the driving difference shrinks as vacuum decays. Use a shorter window or fit the early slope for better accuracy.

**Practice notes for decay tests:**

- Wait a short settling time (for example, 0.5 to 1 s) after shutoff so that thermal transients and valve dynamics do not distort the slope.
- Use the same evacuation level and observation window for baseline and later tests.
- Test with a blank (sealed plate or a known-good part) to isolate hardware leaks from part-interface leaks.
- Repeat and average; single readings are noisy on small volumes.

#### Steady-State Flow Comparison

With the source running against a blanked gripper, the steady vacuum level reached (for a given source) indicates total leakage: a shallower plateau means more leak. Record the plateau against a baseline for each gripper. If the source is an ejector with a flow sensor or air-consumption meter, a rise in consumption at constant vacuum setpoint (under air-saving control, more supply-on time) also signals leakage.

The restart interval under hysteresis control gives a continuous, in-process leak indicator. With retained volume $V_{ret}$ and hysteresis band $\Delta H$:

$$t_{decay} \approx \frac{V_{ret}\,\Delta H}{p_{atm}\,Q_{leak}} \quad\Rightarrow\quad Q_{leak} \approx \frac{V_{ret}\,\Delta H}{p_{atm}\, t_{decay}}$$

**Example**

Retained volume 0.3 L, band 15 kPa, measured interval between supply restarts (decay time) 4.4 s:

$$Q_{leak} \approx \frac{0.3 \times 15}{101.3 \times (4.4/60)} = \frac{4.5}{7.43} = 0.606\ \text{L/min}$$

**Output**

The implied leak is about 0.6 L/min, consistent with a moderately leaky part interface or worn cup.

#### Pump-Down Time Trending

Time to reach a target vacuum from atmosphere rises with leak flow and with loss of source flow (clogged filters, worn cups, contaminated nozzle):

$$t_{pd} \approx \frac{V_{total}}{S_{eff} - Q_{leak}'} \ln\left(\frac{p_{atm}}{p_2}\right)$$

where $Q_{leak}'$ is the leak flow expressed at local conditions and the denominator represents net pumping speed. [Inference: a simple net-speed approximation; it fails as $S_{eff} - Q_{leak}'$ approaches zero, where the target vacuum becomes unreachable.]

Distinguish causes by comparing two indicators:

| Indicator Change | Suggests |
| --- | --- |
| Pump-down time up, decay rate unchanged | Source-side flow loss (filter, silencer, nozzle, tubing restriction) |
| Pump-down time up, decay rate up | Leak growth (cups, fittings, check valve) |
| Decay rate up, pump-down time unchanged | Small leak growth, hold-time problem only |
| Both unchanged, part-lost trips increase | Threshold or dynamic loading problem, not a leak |

#### Ultrasonic Leak Detection

Turbulent flow through a leak radiates ultrasound (typically 20 to 100 kHz). A handheld ultrasonic detector with a directional probe converts it to audible tones.

- Works best for **pressure-side** leaks (air escaping outward), including compressed-air supply lines to ejectors and blow-off circuits.
- Vacuum-side leaks (air entering) are quieter and harder to hear; pressurizing the circuit with low-pressure air for the test (where component ratings allow) makes them easier to detect. [Inference: leak location by pressurization assumes the leak behaves the same in both directions, which does not hold for check valves or flap seals.]
- Background factory noise limits sensitivity; use a contact probe or waveguide tip and shroud the sensor.

#### Soap-Solution (Bubble) Testing

Apply a leak-detection fluid to fittings, tube joints, and valve bodies, then pressurize the circuit with low-pressure air (within component ratings) or watch for bubbles being drawn in under vacuum.

- Low cost, precise location of hardware leaks.
- Not suitable for sensors, filters, or fittings sensitive to liquid ingress; wipe and dry afterward.
- Use approved fluid that does not attack elastomers or leave residue on food or cleanroom parts.

#### Blanking and Segment Isolation

Split the circuit into segments with valves or plugs and measure decay in each:

1. Test the source-to-reservoir segment with the downstream valve closed.
2. Test each branch drop to its zone valve.
3. Test each cup-side volume with the check valve and manifold, cups blanked with a sealed plate.
4. Test individual cups by capping the others.

This sequential search reduces a whole-circuit problem to a handful of measurements. The segment with the largest decay slope contains the largest leak.

#### Tracer Gas Methods

Helium or hydrogen-mix sniffers and mass-spectrometer leak detectors reach very small leak rates but are intended for sealed systems and deep vacuum. For suction gripping, where acceptable leakage is often on the order of tenths of NL/min to many NL/min, they are rarely necessary. [Inference: may apply to critical hygienic or cleanroom equipment where a stricter integrity spec exists.]

#### Method Comparison

| Method | Detects | Sensitivity | Requires Shutdown | Typical Use |
| --- | --- | --- | --- | --- |
| Pressure-rise (decay) test | Total leak of an isolated segment | Moderate to high | Yes (brief) | Commissioning, periodic checks |
| In-process restart counting | Leak trend during production | Moderate | No | Continuous monitoring |
| Pump-down time trending | Combined leak and flow loss | Low to moderate | No | Predictive maintenance |
| Flow sensor in the suction line | Instantaneous leak flow | Moderate to high | No | Higher-end monitored grippers |
| Ultrasonic detector | Location of pressurized leaks | Moderate | Partly | Compressed-air side, hardware leaks |
| Soap solution | Location of hardware leaks | Moderate | Yes | Fitting and joint checks |
| Blanking and isolation | Segment containing leak | Depends on test | Yes | Systematic localization |
| Tracer gas | Very small leaks | Very high | Yes | Special cases |

### Sensor-Based Diagnostics

#### Signals and Derived Metrics

| Metric | Definition | What It Reveals |
| --- | --- | --- |
| Peak vacuum | Deepest vacuum reached per cycle | Source health, total leakage |
| Pump-down time | Time from supply-on to $H_{present}$ | Source flow, filter loading, leak |
| Hold decay rate | Slope of vacuum with supply off | Check valve and cup leakage |
| Restart count per cycle or minute | Supply reopen events | In-process leak severity |
| Supply on-time fraction | $D = t_{on}/t_{cycle}$ | Air use and leak trend |
| Release time | Time from blow-off start to $H_{rel}$ | Blow-off path health, cup condition |
| Vacuum at transport | Level during motion | Load leak and dynamic disturbances |

#### Baseline Establishment

1. Record metrics on a new or freshly serviced gripper with a known-good reference load (or sealed blank) across a representative number of cycles (for example, 50 to 200).
2. Compute the mean and standard deviation of each metric.
3. Set alert limits as a multiple of the deviation above the mean, or as a percentage change from the baseline (for example, +25% pump-down time), then refine from field experience.

**Example**

Baseline decay rate: mean 0.50 kPa/s, standard deviation 0.05 kPa/s. Alert at mean plus 3 standard deviations, and alarm at 2 times the mean:

$$r_{alert} = 0.50 + 3 \times 0.05 = 0.65\ \text{kPa/s}, \qquad r_{alarm} = 2 \times 0.50 = 1.0\ \text{kPa/s}$$

**Output**

| Measured decay | Status |
| --- | --- |
| 0.55 kPa/s | Normal |
| 0.70 kPa/s | Alert: schedule inspection |
| 1.20 kPa/s | Alarm: stop use or repair soon |

[Inference: thresholds require tuning to the process; distributions are often skewed by load variation, so per-part-type baselines are usually necessary.]

#### Diagnostic Logic Implementation

```python
# Vacuum diagnostics: decay-rate leak estimate, baseline comparison, and restart monitoring (illustrative)
import statistics
from collections import deque

P_ATM = 101.3  # kPa

class LeakDiagnostics:
    def __init__(self, v_ret_l, baseline_rates, alert_sigma=3.0, alarm_factor=2.0):
        # v_ret_l: retained volume in liters
        # baseline_rates: list of decay rates (kPa/s) from a known-good gripper
        self.v_ret = v_ret_l
        self.mean = statistics.fmean(baseline_rates)
        self.sd = statistics.pstdev(baseline_rates)
        self.alert_limit = self.mean + alert_sigma * self.sd
        self.alarm_limit = alarm_factor * self.mean
        self.history = deque(maxlen=200)

    def decay_rate(self, t_s, vac_kpa):
        # t_s and vac_kpa are equal-length sequences captured with the supply off.
        # vac_kpa is negative gauge pressure; rise toward zero is a positive slope.
        n = len(t_s)
        if n < 3:
            return None
        tm = sum(t_s) / n
        vm = sum(vac_kpa) / n
        num = sum((t - tm) * (v - vm) for t, v in zip(t_s, vac_kpa))
        den = sum((t - tm) ** 2 for t in t_s)
        return num / den if den > 0 else None

    def leak_flow_l_min(self, rate_kpa_s):
        # Q = V * (dp/dt) / p_atm, converted from L/s to L/min
        return self.v_ret * rate_kpa_s / P_ATM * 60.0

    def classify(self, rate_kpa_s):
        self.history.append(rate_kpa_s)
        if rate_kpa_s >= self.alarm_limit:
            return "alarm"
        if rate_kpa_s >= self.alert_limit:
            return "alert"
        return "normal"

    def trend_up(self, window=20):
        # Simple drift check: compare the recent mean against the older mean.
        if len(self.history) < 2 * window:
            return False
        vals = list(self.history)
        older = statistics.fmean(vals[-2 * window:-window])
        recent = statistics.fmean(vals[-window:])
        return recent > 1.2 * older
```

**Output**

`classify` returns `normal`, `alert`, or `alarm` for each measured decay slope, `leak_flow_l_min` converts a slope to an equivalent leak flow using the retained volume, and `trend_up` flags gradual drift even when a single reading is still inside limits. Sample rates must be high enough to capture the slope (typically tens to hundreds of Hz, depending on the decay speed).

#### Separating Part Leak from Hardware Leak

- **Hardware leak** appears in every cycle, including with a sealed blank or a known-good part; it is constant across parts and correlates with age and vibration.
- **Part-interface leak** varies by part type, orientation, and surface condition; it is absent on the blank.
- **Valve-seat leak** appears only in certain valve states (for example, a leaking supply valve wastes air while nominally off; a leaking zone valve bleeds vacuum from a held zone).

A two-step test separates them: run the decay test with (1) a sealed blank plate and (2) the production part. The difference between results indicates the part-interface contribution.

$$Q_{part} \approx Q_{total} - Q_{hardware}$$

### Locating Leaks by Segment

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" font-family="sans-serif" font-size="12">
<text x="450" y="24" text-anchor="middle" font-weight="bold">Segment Isolation for Leak Search (svg_diagram)</text>
<rect x="20" y="110" width="90" height="50" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="65" y="140" text-anchor="middle">Source</text>
<rect x="170" y="110" width="90" height="50" fill="#f2f2f2" stroke="#333" stroke-width="2" />
<text x="215" y="140" text-anchor="middle">Reservoir</text>
<rect x="320" y="110" width="90" height="50" fill="#f2f2f2" stroke="#333" stroke-width="2" />
<text x="365" y="140" text-anchor="middle">Zone valve</text>
<rect x="470" y="110" width="90" height="50" fill="#f2f2f2" stroke="#333" stroke-width="2" />
<text x="515" y="140" text-anchor="middle">Check valve</text>
<rect x="620" y="110" width="90" height="50" fill="#ffe3c2" stroke="#b36b00" stroke-width="2" />
<text x="665" y="140" text-anchor="middle">Manifold</text>
<rect x="770" y="110" width="90" height="50" fill="#ffe3c2" stroke="#b36b00" stroke-width="2" />
<text x="815" y="140" text-anchor="middle">Cups</text>
<line x1="110" y1="135" x2="170" y2="135" stroke="#1f5fa8" stroke-width="3" marker-end="url(#ld1)" />
<line x1="260" y1="135" x2="320" y2="135" stroke="#1f5fa8" stroke-width="3" marker-end="url(#ld1)" />
<line x1="410" y1="135" x2="470" y2="135" stroke="#1f5fa8" stroke-width="3" marker-end="url(#ld1)" />
<line x1="560" y1="135" x2="620" y2="135" stroke="#1f5fa8" stroke-width="3" marker-end="url(#ld1)" />
<line x1="710" y1="135" x2="770" y2="135" stroke="#1f5fa8" stroke-width="3" marker-end="url(#ld1)" />
<line x1="215" y1="100" x2="215" y2="70" stroke="#2f7d32" stroke-width="2" />
<text x="215" y="62" text-anchor="middle" fill="#2f7d32">T1: source + reservoir</text>
<line x1="365" y1="100" x2="365" y2="90" stroke="#2f7d32" stroke-width="2" />
<text x="420" y="82" text-anchor="middle" fill="#2f7d32">T2: line to zone valve</text>
<line x1="590" y1="180" x2="590" y2="210" stroke="#2f7d32" stroke-width="2" />
<text x="590" y="228" text-anchor="middle" fill="#2f7d32">T3: check valve + manifold</text>
<line x1="815" y1="180" x2="815" y2="210" stroke="#2f7d32" stroke-width="2" />
<text x="815" y="228" text-anchor="middle" fill="#2f7d32">T4: cups (blank plate)</text>
<text x="450" y="275" text-anchor="middle">Close valves to isolate each test region and measure decay separately</text>
</svg>

**Localization sequence:**

1. Close the main isolation valve and test the source-side reservoir and header (T1).
2. Open the isolation valve, close the zone valve, and test the branch line (T2).
3. Open the zone valve, and test the check valve and manifold with cups capped (T3).
4. Remove the cap and test with a blank plate over the cups, then with the production part (T4).

The first test whose decay exceeds the baseline points to the faulty segment.

### Component-Specific Signatures

| Component | Typical Leak Signature | Confirmation Method |
| --- | --- | --- |
| Suction cup lip | Leak rises with cup wear; appears mainly on rough or contaminated parts | Test on a smooth blank; inspect lip for cracks, wear, embedded debris |
| Bellows cup | Micro-cracks at folds; leak varies with compression | Visual inspection under flex; soap test while flexed |
| Push-in fitting | Slow, constant leak; worsens with vibration or tube cut angle | Soap test; re-cut the tube square and reseat |
| Tube | Pinholes, kinks, or collapse on soft tubing under vacuum | Inspect; check for flattening under vacuum |
| Check valve | Fast decay after shutoff with supply valve closed and cups blanked | Isolate and test on the bench; replace |
| Zone valve seat | Vacuum bleeds from a held zone to a vented line; leak depends on valve state | Test with the valve commanded closed; compare to the datasheet |
| Supply valve (ejector) | Compressed-air consumption while nominally off | Flow meter on the air supply with the valve commanded off |
| Filter housing seal | Slow leak that changes after filter service | Check O-ring seating and bowl tightness |
| Sensor port fitting | Small leak, often misattributed to the process | Cap the sensor port and retest |
| Reservoir | Slow decay across a large volume | Long-window decay test on the isolated vessel |
| Silencer or exhaust | Not an ingress leak; blocked exhaust reduces ejector vacuum | Check exhaust backpressure and clean or replace |

### Ejector Supply-Side Diagnostics

Compressed-air leakage on the supply side wastes energy and can mimic vacuum-side leakage because supply pressure sag reduces ejector performance.

- Measure air consumption at the tool with the vacuum function commanded off; any consumption indicates a leaking supply valve or fittings.
- Verify supply pressure at the ejector inlet under flow, not static; a large drop indicates undersized tubing or a clogged regulator.
- Check the silencer for clogging; backpressure at the exhaust lowers achieved vacuum in a way that resembles a leak.

Approximate energy value of a compressed-air leak with equivalent flow $Q_{air}$ (NL/min):

$$E_{yr} = Q_{air} \cdot 60 \cdot h \cdot e_c$$

with $h$ operating hours per year and $e_c \approx 1 \times 10^{-4}$ kWh/NL (rule of thumb; actual values vary with compressor efficiency and leakage). [Inference]

**Example**

A leaking supply valve passes 3 NL/min continuously for $h = 6{,}000$ h per year:

$$E_{yr} = 3 \times 60 \times 6000 \times 1 \times 10^{-4} = 108\ \text{kWh}$$

**Output**

About 108 kWh per year per leaking valve, a small individual loss that scales with the number of ejectors in a facility.

### Diagnostic Sequences in the Robot Cycle

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Pumping: Vacuum ON
    Pumping --> Holding: Vacuum deeper than H_present
    Pumping --> PickFault: Timeout
    Holding --> DecayCheck: Supply closed briefly (test window)
    DecayCheck --> Holding: Decay within limit
    DecayCheck --> LeakAlert: Decay above alert limit
    Holding --> Transport: Robot moves
    Transport --> LostFault: Vacuum shallower than H_lost
    Transport --> Releasing: At place position
    Releasing --> Idle: Vacuum near zero
    LeakAlert --> Transport: Log and continue if safe
    PickFault --> Idle: Retry or alarm
    LostFault --> Idle: Stop and alarm
```

**Sequence notes:**

- A short **in-cycle decay check** (supply closed for a fraction of a second after reaching $H_{high}$) yields a leak estimate on every pick without extra time, provided the check valve holds.
- Alerts should not stop the robot unless the leak threatens holding force; log them and schedule maintenance. Separate the **alarm** that stops motion (based on holding-force limits) from the **maintenance alert** (based on trend).
- For safety-related vacuum-loss stops, use a dedicated interlock that does not depend on the diagnostic algorithm.

### Predictive Maintenance Integration

| Data Source | Collected By | Use |
| --- | --- | --- |
| Cycle metrics (pump-down, decay, restarts) | Controller or IO-Link module | Trend and threshold alerts |
| Cycle counter | Valve or module | Wear-based replacement of cups and valves |
| Air consumption | Flow meter on the supply | Energy and leak monitoring |
| Temperature and vibration | Sensor on pump or tool | Wear detection on mechanical sources |
| Filter differential pressure | Differential sensor | Service scheduling |
| Event log (faults, alerts) | Controller | Root-cause analysis |

Practical practices:

- Log metrics per gripper ID and part recipe; comparisons are meaningful only within a consistent context.
- Use rolling statistics (median, percentiles) rather than raw values to suppress noise.
- Correlate a rising metric with maintenance events (cup change, filter change) to validate the diagnostics.
- Set cup replacement by cycle counts and by leak trend, whichever occurs first.
- Send alerts through fieldbus, IO-Link event messages, or an edge gateway to a maintenance system.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Vacuum will not reach setpoint | Large hardware leak, blocked source filter, supply pressure too low | Run segment isolation tests; check supply pressure under flow; service filters |
| Fast decay after shutoff | Leaky check valve, worn cups, loose fitting | Test on a blank plate; replace check valve; soap test fittings |
| Decay differs between identical grippers | Unequal wear, different cup batches, tubing length differences | Compare against each gripper's baseline; inspect cups and fittings |
| Intermittent leak alarms | Part variation, cup contamination, vibration-loosened fittings | Trend by part type; clean cups; check fitting torque and tube seating |
| Leak alarms after maintenance | Fitting not fully seated, damaged O-ring, cross-threaded port | Re-inspect and re-seat; replace damaged seals |
| High air consumption with vacuum off | Leaking supply valve or blow-off valve | Isolate and test the valves; replace |
| Pump-down slow, decay normal | Filter loading, silencer clogging, source wear | Service filters and silencer; check the nozzle or pump |
| Diagnostics show no change but parts drop | Threshold too tight for dynamics, wrong sensor placement | Recheck placement on the cup side; review motion profile and thresholds |
| False leak reading on short tests | Thermal effects, valve settling, sensor lag | Add settling delay; lengthen the observation window |
| Leak in one zone collapses the gripper | No zone isolation or per-zone check valve | Add zone valves and check valves; use per-zone sensors |

### Safety Considerations

- Never rely on an inferred leak estimate as a safety function. A vacuum-loss interlock based on a sensor with documented diagnostic coverage must stop or control the robot independently.
- Verify **hold time** with realistic leakage margins, since the check valve, cups, and fittings degrade over time; hold-time tests should be part of periodic verification.
- Pressurizing a vacuum circuit for leak location must remain within component pressure ratings. Sensors, filters, and thin-walled vessels designed for vacuum may not tolerate positive pressure.
- Applying soap solution or solvents near food, pharmaceutical, or cleanroom products requires approved fluids and cleaning steps.
- Ultrasonic and compressed-air leak checks in a live cell need lockout of robot motion and control of stored energy.
- Safety-related functions may need to follow ISO 13849-1, ISO 10218, and ISO 4414; verify current editions and regional requirements. Behavior varies with component wear and contamination, so validate by test under worst-case conditions.

### Selection Guide

| Goal | Recommended Approach |
| --- | --- |
| Commissioning acceptance | Decay test on isolated segments with a blank plate, recorded as the baseline |
| Continuous leak watch on sealed parts | In-cycle decay check plus restart counting under hysteresis control |
| Leaky or porous loads | Trend pump-down time and plateau vacuum per part type; accept higher baseline leakage |
| Locating a known leak quickly | Segment isolation, then soap solution or ultrasonic detection |
| Multi-zone gripper | Per-zone sensors and zone valves for automatic localization |
| Energy auditing | Flow meter on the compressed-air supply with vacuum commanded off |
| Predictive maintenance program | IO-Link modules logging cycle metrics with rolling statistics and alerts |
| Cleanroom or hygienic system | Sealed-segment decay tests, approved leak fluids, documented results |

### Practical Design Tips

- Design the circuit with test provisions: isolation valves, a sensor port on each segment, and a blank plate or test fixture for the gripper face.
- Record a baseline at commissioning and after every major service, keyed to gripper ID and part recipe.
- Place the vacuum sensor on the cup side of the check and zone valves so that decay tests reflect the volume that must hold.
- Keep retained volume small and known; the leak calculation depends on the volume value.
- Distinguish part leaks from hardware leaks before replacing components, using a blank plate.
- Use trends and rolling statistics rather than single readings, and set alert and alarm thresholds separately.
- Re-cut tubing squarely and fully seat push-in fittings; a large share of field leaks originate at fittings.
- Check supply-side leaks and silencer backpressure before assuming vacuum-side leakage.
- Keep a spare set of cups, check valves, and fittings on the tooling stand for fast swaps.
- Periodically verify the sensor zero and calibration, since a drifting sensor mimics a changing leak.

**Conclusion**

Effective leak detection combines a physical understanding of leak flow with disciplined measurement: isolated decay tests to quantify, segment isolation to locate, and baseline-referenced trending to catch degradation early. In-process metrics such as pump-down time, decay rate, and restart counts provide continuous diagnostics at no extra cycle cost, and ultrasonic or soap methods complete localization of hardware leaks. Because leakage governs holding force, energy use, and part-drop risk, diagnostics should feed both maintenance planning and independent safety interlocks, and every threshold should be validated against the real gripper and load rather than assumed.

### Related Topics

- Vacuum Sensing, Switches, and Analog Monitoring
- Vacuum Circuit Design (Filters, Valves, Check Valves, Reservoirs)
- Energy-Saving and Air-Saving Ejector Controls
- Blow-Off and Part Release Control
- Vacuum Flow Sensing and Leak Quantification
- Predictive Maintenance and Condition Monitoring for Vacuum Systems
- Compressed-Air System Leak Detection and Energy Auditing
- Functional Safety of Vacuum Gripping Systems (ISO 13849-1)