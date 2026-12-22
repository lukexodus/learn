## Redundant I/O and Power Supplies


### Overview

**Redundancy** is the deliberate duplication of critical components so that the failure of one component does not stop the system. **High availability (HA)** is the resulting ability of a system to keep delivering its function for a very high percentage of time. A **single point of failure (SPOF)** is any component whose failure alone interrupts the function.

A Programmable Logic Controller (PLC) is built from a power chain (mains source, power supplies, distribution), a processing unit (CPU), input/output (I/O) modules, field devices (sensors and actuators), and the networks connecting them. Making the CPU redundant while leaving the power supply or I/O as single points of failure only moves the weak spot. In practice, **power supplies and I/O are statistically among the most common causes of unplanned PLC downtime**, because they contain electrolytic capacitors, relays, fans, and field-facing circuits exposed to surges, wiring faults, and heat [Inference: based on general industry experience; failure statistics vary by site and product].

**Key Points**

- Redundancy must be applied to the **entire signal and power path**, from the energy source to the actuator, or the weakest unduplicated link sets the availability.
- Redundancy without **monitoring and alarming** degrades silently. A failed spare is not discovered until the second failure causes an outage.
- **Common-cause failures** (shared feeder, shared backplane, shared field power, same firmware bug, same environment) can dominate the availability of a redundant design.
- Each power supply in a 1+1 pair must be able to carry **100% of the load** on its own.
- Redundant I/O wiring has electrical side effects (loop compliance, input loading, back-feed) that must be calculated, not assumed.
- Implementations vary by vendor, model, and firmware. Confirm wiring, failover behavior, and hot-swap rules in the manufacturer's documentation.

---

### Redundancy Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Hot standby** | Spare is powered, synchronized, and takes over in milliseconds or less |
| **Warm standby** | Spare is powered but needs time or a manual step to take over |
| **Cold standby** | Spare is stored unpowered and installed after a failure |
| **Active-active (load sharing)** | All units work simultaneously; the survivors carry the load after a failure |
| **Active-standby** | One unit works; the other waits and takes over |
| **Bumpless transfer** | Switchover with no disturbance to outputs or process |
| **Fault tolerance** | Ability to continue correct operation after a fault |
| **Degraded mode** | System runs after the first failure but has no remaining spare |

#### Configuration Notation

The "k out of n" (koon) notation is used in two senses. In an **availability** sense it means *k* of *n* units must be healthy for the function to continue. In **functional safety** (IEC 61508 style) it describes how many channels must demand a trip, so 1oo2 trips on either channel and trades more spurious trips for higher safety. This topic uses the availability sense. Always confirm which meaning a document uses.

| Configuration | Meaning (availability sense) | Typical use |
| --- | --- | --- |
| 1oo1 | One unit, no redundancy | Non-critical loads |
| 1oo2 (1+1) | Two units, one is sufficient | Dual power supplies, dual I/O modules |
| 2oo3 | Three units, two must agree or be healthy | Triple sensors with median voting |
| N+1 | N units needed for the load, plus one spare | Larger 24 VDC systems, rack supplies |
| 2N | Two complete, independent paths | Critical feeds, dual networks |

---

### Availability Mathematics

**Availability** $A$ is the fraction of time a system is functioning. It depends on the **Mean Time Between Failures (MTBF)**, the average operating time between failures of a repairable item, and the **Mean Time To Repair (MTTR)**, the average time to detect and restore a failed item.

$$A = \frac{MTBF}{MTBF + MTTR}$$

**Unavailability** is $U = 1 - A = \frac{MTTR}{MTBF + MTTR}$.

For elements in series (all must work), availabilities multiply:

$$A_{series} = \prod_{i=1}^{n} A_i$$

For $n$ identical independent elements in parallel (any one suffices):

$$A_{parallel} = 1 - U^{n}$$

When a **common-cause failure** fraction $\beta$ (the fraction of failures that hit both units at once) is included, a simplified approximation for a 1+1 pair is:

$$U_{sys} \approx \big((1-\beta)\,U\big)^{2} + \beta\,U$$

This is a simplified model. It assumes independent repair and that every failure is detected promptly. Real systems also have undetected latent failures.

**Example**

A 24 VDC power supply with an assumed MTBF of 500,000 h and MTTR of 8 h (illustrative values, not product data):

- Single supply: $U = \frac{8}{500008} \approx 1.6\times10^{-5}$. Expected downtime is $1.6\times10^{-5} \times 8760\ \text{h} \approx 0.14\ \text{h}$, about **8.4 minutes per year**.
- Ideal 1+1 pair: $U = (1.6\times10^{-5})^2 \approx 2.56\times10^{-10}$. Expected downtime is about **8 milliseconds per year**.
- With a 5% common-cause fraction ($\beta = 0.05$): $U_{sys} \approx (0.95 \times 1.6\times10^{-5})^2 + 0.05 \times 1.6\times10^{-5} \approx 8.0\times10^{-7}$. Expected downtime is about **25 seconds per year**.

**Conclusion of the example:** the ideal pair looks nearly perfect, but even a small common-cause fraction dominates the result. Separate feeders, separate breakers, diverse hardware, and physical separation matter more than adding a third unit.

Also note that MTTR includes **detection time**. A failure that no one is alerted to has an effective MTTR of "until the next inspection", which erases much of the benefit of redundancy.

---

### Redundant Power Supplies

#### Power Chain Architecture

A resilient power chain duplicates each stage and keeps the two paths independent until they merge at a decoupling element.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 450" width="700" height="450" role="img" aria-label="Redundant 24 VDC power architecture">
<rect x="0" y="0" width="700" height="450" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Redundant 24 VDC Power Architecture (svg_diagram)</text>
<rect x="40" y="50" width="170" height="44" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="125" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">AC Feeder A</text>
<text x="125" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">own breaker, own source</text>
<rect x="490" y="50" width="170" height="44" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="575" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">AC Feeder B (or UPS)</text>
<text x="575" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">own breaker, own source</text>
<line x1="125" y1="94" x2="125" y2="130" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<line x1="575" y1="94" x2="575" y2="130" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="130" width="170" height="50" rx="6" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="2" />
<text x="125" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">PSU A (100% rated)</text>
<text x="125" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">24 VDC, DC-OK contact</text>
<rect x="490" y="130" width="170" height="50" rx="6" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="2" />
<text x="575" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">PSU B (100% rated)</text>
<text x="575" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">24 VDC, DC-OK contact</text>
<polyline points="125,180 125,243 240,243" fill="none" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<polyline points="575,180 575,243 460,243" fill="none" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<rect x="240" y="215" width="220" height="56" rx="6" fill="#fff4e0" stroke="#e8590c" stroke-width="2" />
<text x="350" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Redundancy module</text>
<text x="350" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">decoupling + alarm output</text>
<line x1="350" y1="271" x2="350" y2="305" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<rect x="60" y="305" width="580" height="14" rx="3" fill="#343a40" />
<text x="350" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">24 VDC bus (protected by per-branch electronic breakers)</text>
<line x1="120" y1="319" x2="120" y2="350" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<line x1="350" y1="319" x2="350" y2="350" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<line x1="580" y1="319" x2="580" y2="350" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="350" width="160" height="50" rx="6" fill="#f3e8ff" stroke="#7048e8" stroke-width="2" />
<text x="120" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">PLC rack / CPU</text>
<text x="120" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">reads DC-OK inputs</text>
<rect x="270" y="350" width="160" height="50" rx="6" fill="#f3e8ff" stroke="#7048e8" stroke-width="2" />
<text x="350" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">I/O power group 1</text>
<text x="350" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">sensor supply</text>
<rect x="500" y="350" width="160" height="50" rx="6" fill="#f3e8ff" stroke="#7048e8" stroke-width="2" />
<text x="580" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">I/O power group 2</text>
<text x="580" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">output loads</text>
<polyline points="40,155 20,155 20,425 120,425 120,400" fill="none" stroke="#c92a2a" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arr)" />
<polyline points="660,155 685,155 685,425 120,425" fill="none" stroke="#c92a2a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="350" y="442" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c92a2a">Dashed: DC-OK / alarm contacts wired to PLC digital inputs</text>
</svg>

#### Stage 1: Redundant AC Source

- **Dual feeders** from independent breakers, ideally from independent distribution panels or transformers. Two breakers in the same panel fed by one transformer still share a failure mode.
- **Automatic Transfer Switch (ATS):** an electromechanical switch that moves a load from a failed source to an alternate source. Transfer typically takes tens of milliseconds, so downstream equipment needs hold-up.
- **Static Transfer Switch (STS):** a semiconductor-based switch with much faster transfer (typically a fraction of a cycle), used for sensitive loads.
- **Uninterruptible Power Supply (UPS):** a battery-backed unit. An **online (double-conversion)** UPS continuously regenerates clean AC and has zero transfer time. A line-interactive or standby UPS has a small transfer delay.
- **Generator backup** covers outages longer than battery runtime.
- Use a **dual-corded** arrangement where equipment offers two AC inputs, with each cord on a different feeder.

#### Stage 2: Redundant 24 VDC Supplies

Most PLC systems run on 24 VDC (many devices tolerate roughly -15% to +20%, about 20.4 V to 28.8 V, but verify each datasheet). Two supplies cannot simply be wired together, because a short or fault inside one supply would pull down the shared bus. A **redundancy module** decouples them.

| Decoupling Method | Typical Characteristics | Notes |
| --- | --- | --- |
| Diode module | About 0.5 V to 0.8 V drop per path | Simple and inexpensive. Dissipates $V_f \times I$ as heat (about 10 W per path at 15 A and 0.7 V) |
| MOSFET (active OR-ing) module | Drop of tens of millivolts | Cooler and more efficient. Usually has alarm contacts |
| Module with monitoring | Reports per-path status and reverse current | Preferred, because it turns a silent failure into an alarm |
| PSU with built-in parallel/redundancy mode | Internal decoupling, optional current sharing | Follow the vendor's wiring rules exactly |

**Sizing rules for a 1+1 pair**

1. Each supply must carry the full load alone, at the highest ambient temperature, after applying the datasheet derating.
2. Include startup and inrush currents of capacitive loads and relay coils.
3. Account for voltage drop across the redundancy module. Adjust the supply output voltage (for example 24.5 V to 25 V for a diode module) so the load still receives a valid voltage.
4. Set both supplies to the same output voltage, so that sharing is predictable.
5. Feed each supply from a **different AC feeder and breaker**.

**Example: sizing a 1+1 24 VDC system**

| Load | Current |
| --- | --- |
| PLC CPU, backplane, and module logic | 4 A |
| 24 V sensors and field instruments | 3 A |
| Output loads (relay coils, solenoids, pilot lamps) | 5 A |
| **Total** | **12 A** |

Adding a 25% margin gives $12 \times 1.25 = 15\ \text{A}$. Choosing two 20 A (480 W) supplies leaves headroom for derating and aging. In normal operation with active current sharing each supply carries about 6 A, and without sharing the split is uneven. If one supply fails, the other carries 12 A, which is within its rating. Select a redundancy module rated for at least 20 A per path.

Note that when mains-side inrush from two supplies overlaps at startup, upstream breaker characteristics (for example type C or D) must tolerate the combined inrush.

#### Stage 3: Ride-Through and DC UPS

- Supplies have a **hold-up time** (the time output stays within tolerance after input loss), often specified in milliseconds at full load. For longer ride-through, use **DC buffer modules** (capacitor-based, for short dips) or a **DC UPS** (battery-based, for minutes).
- IEC 61131-2 (the standard for PLC equipment requirements) defines tolerated supply interruptions. Verify the exact classes and durations for your hardware [Unverified: figures differ by supply class].

**Example: DC UPS runtime estimate**

Runtime is approximated by usable battery energy divided by load power:

$$t \approx \frac{E_{batt} \times \eta \times k}{P_{load}}$$

where $E_{batt}$ is nominal battery energy, $\eta$ is converter efficiency, and $k$ is a usable-capacity factor covering aging and depth of discharge.

With two 12 V, 7 Ah batteries in series (24 V, so $E_{batt} = 24 \times 7 = 168\ \text{Wh}$), $\eta = 0.95$, $k = 0.8$, and a 150 W load:

$$t \approx \frac{168 \times 0.95 \times 0.8}{150} \approx 0.85\ \text{h} \approx 51\ \text{min}$$

Real runtime is typically lower at high discharge rates and low temperatures, so treat this as an upper estimate and derate it.

#### Stage 4: Distribution and Branch Protection

- Split the 24 VDC bus into **independent branches** using electronic circuit breakers or fused distribution blocks, so that a short in one field circuit does not collapse the whole bus.
- Keep **CPU/logic power** separate from **field power** (sensors, outputs). A field short should never brown out the controller.
- **Selectivity:** the supply must deliver enough short-circuit current to trip the downstream breaker quickly. Supplies with a "power boost" or high peak current help. In a 1+1 pair after one supply fails, only one supply provides that boost, so verify breaker tripping in the degraded condition too.
- Protect against **reverse polarity** and use **diode isolation** where two sources feed one branch.

#### Stage 5: Monitoring Power Health in the PLC

Wire each supply's **DC-OK** contact (and the redundancy module's alarm contact, where present) to PLC digital inputs, and measure the bus voltage with an analog input. Alarm on the first failure, so repair happens before the second.

**Example: IEC 61131-3 Structured Text power monitor**

```iecst
FUNCTION_BLOCK FB_PowerMonitor
VAR_INPUT
    PsuA_OK       : BOOL;   // DC-OK contact, TRUE = healthy
    PsuB_OK       : BOOL;
    BusVoltage    : REAL;   // measured 24 VDC bus in volts
    UpsOnBattery  : BOOL;
    UpsLowBattery : BOOL;
    AlarmReset    : BOOL;   // maintenance acknowledge
END_VAR
VAR_OUTPUT
    PsuA_Fault     : BOOL;
    PsuB_Fault     : BOOL;
    RedundancyLost : BOOL;  // one supply left: running, but no spare
    PowerCritical  : BOOL;  // no healthy supply, undervoltage, or battery nearly empty
    LatchedAlarm   : BOOL;  // stays on until acknowledged and condition cleared
END_VAR
VAR
    tFaultA : TON;
    tFaultB : TON;
    tUnderV : TON;
    UnderVoltageLimit : REAL := 21.6;   // volts; set from device tolerance
END_VAR

// Debounce so contact chatter does not cause nuisance alarms
tFaultA(IN := NOT PsuA_OK, PT := T#500ms);
tFaultB(IN := NOT PsuB_OK, PT := T#500ms);
tUnderV(IN := BusVoltage < UnderVoltageLimit, PT := T#1s);

PsuA_Fault := tFaultA.Q;
PsuB_Fault := tFaultB.Q;

RedundancyLost := PsuA_Fault XOR PsuB_Fault;
PowerCritical  := (PsuA_Fault AND PsuB_Fault)
                  OR tUnderV.Q
                  OR (UpsOnBattery AND UpsLowBattery);

IF RedundancyLost OR PowerCritical OR UpsOnBattery THEN
    LatchedAlarm := TRUE;
END_IF;

IF AlarmReset AND NOT (RedundancyLost OR PowerCritical OR UpsOnBattery) THEN
    LatchedAlarm := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Condition | PsuA_Fault | PsuB_Fault | RedundancyLost | PowerCritical | LatchedAlarm |
| --- | --- | --- | --- | --- | --- |
| Both supplies healthy | FALSE | FALSE | FALSE | FALSE | FALSE |
| PSU A fails (more than 0.5 s) | TRUE | FALSE | TRUE | FALSE | TRUE, stays on until reset |
| Both supplies fail | TRUE | TRUE | FALSE | TRUE | TRUE |
| Bus below 21.6 V for more than 1 s | any | any | any | TRUE | TRUE |

The alarm should also be sent to SCADA or the maintenance system so that the failed unit is replaced within the MTTR target.

#### Rack-Based and Modular Power Supplies

Some modular PLC platforms allow **two power supply modules in one chassis** that share the load or act as primary and backup, with a status output to the CPU. Others power the backplane from a single module and rely on external 24 VDC redundancy. The mechanisms, status reporting, and hot-swap behavior vary by vendor and model [Unverified for any specific platform; consult the vendor's redundancy manual].

---

### Redundant I/O

#### Levels of I/O Redundancy

Redundant controllers (two synchronized CPUs) do not by themselves protect the signal path. I/O redundancy is applied at several levels:

| Architecture | Description | Remaining single points of failure |
| --- | --- | --- |
| **Simplex I/O with redundant controllers** | Two CPUs, single I/O modules | I/O modules, field devices, field wiring |
| **Switched (single-sided) I/O** | Remote I/O station reachable by either CPU through redundant links | I/O module, field device |
| **Redundant I/O modules** | Two modules per signal, with logic or hardware selecting the active one | Field device, shared terminal wiring |
| **Redundant field devices** | Two sensors or actuators per measurement or action | Common process connection (for example a shared impulse line) |
| **Triple modular redundancy (TMR)** | Three of everything, with voting | Common-cause and systematic faults |

Choose the level that matches the consequence of loss. Duplicating a module for a non-critical signal adds cost and complexity without value.

#### Redundant Discrete Inputs

Two common approaches:

1. **Two sensors, two input modules.** Each sensor wires to a different module. Logic combines them (OR or AND, depending on whether availability or false-trip avoidance matters) and checks that they agree.
2. **One sensor, two input channels.** One sensor feeds two channels in parallel. This protects against module failure but not sensor failure. Check that the sensor can supply the combined input current, and use diode isolation so a de-energized module does not load or back-feed the signal.

Always monitor **discrepancy**: if the two channels disagree for longer than a plausible switching skew, raise a diagnostic alarm.

**Example: dual-channel input with discrepancy monitoring**

```iecst
FUNCTION_BLOCK FB_DualChannelDI
VAR_INPUT
    Ch1, Ch2        : BOOL;
    VoteOR          : BOOL := TRUE;     // TRUE: either channel asserts; FALSE: both must assert
    DiscrepancyTime : TIME := T#200ms;
    Reset           : BOOL;
END_VAR
VAR_OUTPUT
    Value            : BOOL;
    DiscrepancyFault : BOOL;
END_VAR
VAR
    tDisc : TON;
END_VAR

tDisc(IN := (Ch1 <> Ch2), PT := DiscrepancyTime);

IF tDisc.Q THEN
    DiscrepancyFault := TRUE;
END_IF;

IF Reset AND (Ch1 = Ch2) THEN
    DiscrepancyFault := FALSE;
END_IF;

IF VoteOR THEN
    Value := Ch1 OR Ch2;
ELSE
    Value := Ch1 AND Ch2;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

If `Ch1` goes TRUE while `Ch2` stays FALSE for more than 200 ms, `DiscrepancyFault` latches TRUE. With `VoteOR := TRUE`, `Value` is TRUE (the process continues using the active channel). With `VoteOR := FALSE`, `Value` stays FALSE. The fault stays until the channels agree and `Reset` is pressed.

#### Redundant Analog Inputs

A 4-20 mA loop carries the measurement as current. Redundancy options:

- **Two transmitters on the same process point**, each wired to its own module.
- **Three transmitters with 2oo3 median selection**, which tolerates one drifting or failed transmitter while still having a valid result.
- **One transmitter feeding two modules in series** in the current loop. This protects against module failure but needs a loop compliance check.

**Loop compliance check.** The loop supply must cover the transmitter's minimum operating voltage plus the voltage dropped across everything in series:

$$V_{supply} \ge V_{Tx,min} + I_{max}\,\big(R_{in,1} + R_{in,2} + R_{wire}\big)$$

**Example**

Take $V_{Tx,min} = 12\ \text{V}$, two modules with 250 Ω input resistance each, 40 Ω total wiring, and $I_{max} = 20\ \text{mA}$:

$$V_{required} = 12 + 0.020\,(250 + 250 + 40) = 12 + 10.8 = 22.8\ \text{V}$$

At a 24 V supply the margin is only 1.2 V. At 21.6 V (24 V minus 10%) the loop **fails** to meet the requirement. Worst-case design should use the highest current the loop can carry, including fault-signaling currents (often above 21 mA). Remedies are modules with lower input burden, a higher loop supply voltage, or **loop isolators/signal splitters** that feed each module from a separate, isolated copy of the signal.

**Hot-swap caution.** In a series connection, removing one module opens the loop unless the module has a bypass or the wiring includes one. Parallel connection of high-impedance voltage inputs across a single precision shunt avoids this, but the shunt then becomes a single point of failure. Consult the module documentation for removal-under-power behavior.

**Signal validity (NAMUR NE43).** NAMUR NE43 is an industry recommendation defining the valid measurement range of a 4-20 mA signal as roughly 3.8 mA to 20.5 mA. Values below about 3.6 mA or above about 21 mA indicate a fault (wire break, short, or transmitter failure). The PLC should convert the current to an engineering value and a **quality flag**:

```iecst
FUNCTION FC_Scale4_20 : REAL
VAR_INPUT
    mA       : REAL;
    EngLow   : REAL;
    EngHigh  : REAL;
END_VAR
VAR_OUTPUT
    Quality  : BOOL;   // TRUE = inside NE43 valid range
END_VAR

Quality := (mA >= 3.8) AND (mA <= 20.5);
FC_Scale4_20 := EngLow + (mA - 4.0) * (EngHigh - EngLow) / 16.0;
END_FUNCTION
```

#### Signal Selection and Voting

```mermaid
flowchart TD
    A["Read three transmitter inputs"] --> B["Check each channel against NE43 range and diagnostics"]
    B --> C{"How many channels good?"}
    C -- "3" --> D["Median select"]
    C -- "2" --> E["Average of the two good channels, flag Degraded"]
    C -- "1" --> F["Use single channel, flag Degraded and raise alarm"]
    C -- "0" --> G["Hold last good value, set PV bad, drive process to defined fallback"]
    D --> H{"Spread above MaxDeviation?"}
    E --> H
    H -- "Yes" --> I["Raise deviation alarm for maintenance"]
    H -- "No" --> J["Publish PV and quality to control logic"]
    I --> J
    F --> J
    G --> J
```

**Example: 2oo3 median selector with graceful degradation**

```iecst
FUNCTION_BLOCK FB_Select2oo3
VAR_INPUT
    PV1, PV2, PV3 : REAL;      // engineering units
    Q1, Q2, Q3    : BOOL;      // TRUE = channel quality good
    MaxDeviation  : REAL;      // allowed spread in engineering units
END_VAR
VAR_OUTPUT
    PV_Out         : REAL;
    PV_Good        : BOOL;
    Degraded       : BOOL;
    DeviationAlarm : BOOL;
    GoodCount      : INT;
END_VAR
VAR
    Median   : REAL;
    A, B     : REAL;
    LastGood : REAL := 0.0;
END_VAR

GoodCount := BOOL_TO_INT(Q1) + BOOL_TO_INT(Q2) + BOOL_TO_INT(Q3);
DeviationAlarm := FALSE;

CASE GoodCount OF
    3:
        Median := MAX(MIN(PV1, PV2), MIN(MAX(PV1, PV2), PV3));
        PV_Out := Median;
        DeviationAlarm := (ABS(PV1 - Median) > MaxDeviation)
                       OR (ABS(PV2 - Median) > MaxDeviation)
                       OR (ABS(PV3 - Median) > MaxDeviation);
    2:
        IF Q1 AND Q2 THEN
            A := PV1; B := PV2;
        ELSIF Q1 AND Q3 THEN
            A := PV1; B := PV3;
        ELSE
            A := PV2; B := PV3;
        END_IF;
        PV_Out := (A + B) / 2.0;
        DeviationAlarm := ABS(A - B) > MaxDeviation;
    1:
        IF Q1 THEN
            PV_Out := PV1;
        ELSIF Q2 THEN
            PV_Out := PV2;
        ELSE
            PV_Out := PV3;
        END_IF;
ELSE
    PV_Out := LastGood;        // no valid channel: hold last good value
END_CASE;

PV_Good  := GoodCount >= 1;
Degraded := GoodCount < 3;

IF PV_Good THEN
    LastGood := PV_Out;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| PV1 | PV2 | PV3 | Qualities | PV_Out | Degraded | DeviationAlarm (MaxDeviation = 2.0) |
| --- | --- | --- | --- | --- | --- | --- |
| 50.1 | 50.3 | 49.9 | all good | 50.1 (median) | FALSE | FALSE |
| 50.1 | 50.3 | 58.0 | all good | 50.3 (median) | FALSE | TRUE (PV3 deviates by 7.7) |
| 50.1 | 50.3 | 0.0 | Q3 bad | 50.2 (average) | TRUE | FALSE |
| 50.1 | 0.0 | 0.0 | Q2, Q3 bad | 50.1 | TRUE | FALSE |
| any | any | any | all bad | last good value | TRUE | FALSE, with PV_Good FALSE |

When only two channels remain and they disagree, the average may not be the correct choice. Many designs instead select the more conservative value for the process, or trip to a safe state. Choose the fallback per process hazard analysis.

#### Redundant Outputs

Outputs are harder to duplicate than inputs because two modules must not fight each other.

| Approach | Description | Trade-off |
| --- | --- | --- |
| Parallel discrete outputs with blocking diodes | Either module can energize the load | Diode drop and a stuck-on module cannot be overridden by the other |
| Series discrete outputs | Either module can de-energize the load | Typical for de-energize-to-trip, which favors safety over availability |
| Monitored changeover relay | Relay selects which module drives the load | Relay becomes a small but real single point of failure |
| Dedicated redundant output modules | Vendor hardware with internal switching and diagnostics | Wiring and bumpless behavior are vendor-specific |
| Redundant actuators | Two valves or drives sharing the duty | Costly. Needs power and process considerations |

For analog outputs, many platforms use dedicated redundant output modules or output selectors that hold the last value or switch to a fallback on failure [Unverified: behavior is vendor-specific]. Define the **output failure state** explicitly (hold last value, go to zero, go to a safe value) and match it to the actuator's mechanical fail-safe position (for example a spring-return valve).

#### Redundant I/O Network Paths

Remote I/O stations connect to the CPU over industrial Ethernet or fieldbus. The network must be redundant too.

| Technology | Principle | Recovery behavior |
| --- | --- | --- |
| **RSTP** (Rapid Spanning Tree Protocol, IEEE 802.1D/802.1w) | Blocks redundant links, activates on failure | Typically sub-second to seconds; depends on topology |
| **MRP** (Media Redundancy Protocol, IEC 62439-2) | Ring with a manager that blocks one port | Configurable profiles, with recovery in the tens to hundreds of milliseconds |
| **DLR** (Device Level Ring, ODVA, used with EtherNet/IP) | Ring with a supervisor node | Typically milliseconds to tens of milliseconds |
| **PRP** (Parallel Redundancy Protocol, IEC 62439-3) | Two independent LANs, frames sent on both | Zero recovery time |
| **HSR** (High-availability Seamless Redundancy, IEC 62439-3) | Ring where frames travel both directions | Zero recovery time |

Recovery times depend on implementation and configuration [Unverified; confirm against product specifications]. The key design rule is that the network recovery time plus margin must be shorter than the I/O watchdog time, or outputs will drop to their fail-safe state during the switchover:

$$T_{recovery} + T_{margin} < T_{watchdog}$$

#### Field Power and Common-Cause Control for I/O

- Feed redundant modules from **separately fused** field power branches, so a single blown fuse does not disable both.
- A shared **backplane** or **terminal block** can be a hidden single point of failure. Check how the vendor implements redundancy at the hardware level.
- Use **diversity** where the risk justifies it: different sensor technologies or manufacturers, so one systematic design flaw cannot hit both.
- Provide **physical separation** of redundant cables (different trays or routes) so one cut or one fire does not take both.

#### Online Replacement

A redundant design only pays off if a failed module can be replaced while the process runs. Verify, for each module type, whether **removal and insertion under power (RIUP)** is supported, whether keyed terminal blocks or field termination assemblies keep field wiring in place, and whether the system re-synchronizes the new module automatically. Never assume hot-swap capability. Some modules, backplanes, and wiring arrangements do not allow it safely.

---

### Failure Modes and Detection

| Component | Typical failure mode | Effect | Detection method |
| --- | --- | --- | --- |
| AC feeder | Breaker trip, source loss | Loss of one supply input | Supply DC-OK contact, UPS status, voltage monitoring |
| 24 VDC supply | Output loss, overvoltage, overload shutdown, aging | Loss of one path | DC-OK contact, bus voltage measurement, redundancy module alarm |
| Redundancy module | Diode or MOSFET short | Loss of decoupling (a faulty supply can drag the bus down) | Module alarm output, periodic test |
| Redundancy module | Open path | Silent loss of one supply's contribution | Per-path alarm, current monitoring |
| UPS battery | Aged or low capacity | Short or failed ride-through | Battery test, runtime check, SNMP/Modbus status |
| Discrete input channel | Stuck high or low, contact bounce | Wrong state seen | Dual-channel discrepancy, test pulses |
| Analog input channel | Drift, stuck value, open loop | Wrong or missing measurement | NE43 range check, deviation vs other channels |
| Sensor | Drift, plugged line, wire break | Incorrect value | Deviation alarm, rate-of-change check, quality flag |
| Output channel | Stuck-on, stuck-off | Actuator wrong | Output readback or feedback signal, discrepancy |
| Field branch | Blown fuse, short | Loss of a group of signals | Branch breaker status, group diagnostic |
| Network link | Cable break, port failure | Loss of I/O station or one path | Link status, ring supervisor, PRP/HSR counters |

---

### Design Checklist

| Area | Check |
| --- | --- |
| AC sources | Two independent feeders and breakers; ATS, STS, or UPS where required |
| 24 VDC supplies | Each rated for 100% load at maximum ambient; same setpoint; redundancy module fitted |
| Monitoring | DC-OK and module alarms wired to the PLC; alarms reach operators or maintenance |
| Distribution | Logic power separated from field power; branches protected; selectivity checked |
| I/O architecture | Redundancy level chosen per signal criticality; hot-swap capability confirmed |
| Analog loops | Loop compliance calculated at minimum supply voltage and maximum current |
| Signal handling | NE43 or equivalent validity checks; voting; deviation and discrepancy alarms |
| Outputs | Failure state defined; mechanical fail-safe position matched |
| Networks | Redundant path with recovery time below the watchdog time |
| Common cause | Separate routing, power, and, where justified, diverse hardware |
| Spares | Spare PSUs, modules, and fuses on site, with defined replacement procedure |

---

### Testing and Commissioning

Redundancy that has never been tested should be treated as unproven. Plan these tests with operations and safety staff, run them first on a simulator, test bench, or during a planned shutdown where possible, and perform live tests only after a risk assessment.

1. **Supply failover:** switch off one AC feeder, then the other, and confirm the process continues and the correct alarm appears each time.
2. **PSU removal:** remove or disable one supply, confirm no bus dip, and confirm the DC-OK alarm.
3. **UPS transfer:** simulate mains loss, confirm zero interruption, and measure actual runtime periodically.
4. **I/O module removal:** where hot-swap is supported, remove one module of a pair and confirm bumpless behavior and diagnostics.
5. **Channel faults:** disconnect one transmitter wire to confirm the NE43 quality flag and the degraded-mode logic.
6. **Network failover:** pull one ring or PRP/HSR cable, measure the interruption, and compare it with the watchdog time.
7. **Document** results, including measured recovery times, and repeat at defined intervals.

---

### Maintenance Practices

- Replace failed units promptly. Time to repair directly sets the real availability.
- Track supply age. A common rule of thumb says electrolytic capacitor life roughly halves for every 10 °C rise in operating temperature, so cool cabinets extend supply life.
- Replace UPS batteries on the manufacturer's schedule (often every few years for sealed lead-acid types) and test them under load.
- Avoid installing all supplies from the same batch into the same hot cabinet position, to reduce correlated wear-out.
- Keep firmware and configuration baselines for redundant modules, so replacements start in a known state.
- Keep spare parts stored so that spares are not aging beyond usable life.

---

### Standards and References

| Standard | Relevance |
| --- | --- |
| IEC 61131-2 | PLC equipment requirements, including power supply tolerances and interruption immunity |
| IEC 61508 | Functional safety, including voting architectures and common-cause treatment |
| IEC 62439-2 / -3 | MRP ring redundancy and PRP/HSR seamless redundancy |
| NAMUR NE43 | Standard signal levels for failure information of 4-20 mA transmitters |
| IEC 62443 | Industrial security, relevant because redundant paths and monitoring interfaces must also be secured |

Verify the current edition of each standard and the requirements of your industry before citing it in a design.

---

### Common Pitfalls

- **Both feeders from one source:** two breakers on one transformer or one panel share a failure mode.
- **Undersized supplies:** each unit in a 1+1 pair carries only half the load in design, so the failure of one overloads the survivor.
- **No monitoring:** the first failure goes unnoticed and the second causes the outage.
- **Redundancy module as a SPOF:** a plain diode module with no alarm hides open or degraded paths.
- **Ignoring loop compliance:** series-connected analog modules can push the loop below the transmitter's minimum voltage at low supply or high current.
- **Shared terminals or field power:** both sensors on the same fuse, terminal, or impulse line defeat the redundancy.
- **Voting logic as a common cause:** one software block that handles all channels can fail them all if it is faulty. Test it thoroughly.
- **Undefined failure states:** outputs that jump to an unsafe value on module loss or network recovery.
- **Network recovery slower than watchdog:** outputs drop during switchover.
- **Untested failover:** the first real test occurs during a real failure.
- **Hot-swap assumptions:** pulling a module that does not support RIUP can interrupt a loop or disturb other channels.

---

**Conclusion**

Redundant I/O and power supplies protect the part of a PLC system that most often causes unplanned stops: the energy source and the signal path. Effective design means independent feeders, correctly sized and decoupled 24 VDC supplies, redundant or voted I/O with explicit validity and discrepancy checks, redundant network paths whose recovery time stays below the watchdog, and monitoring that turns every first failure into an alarm. Availability calculations show that common-cause failures and detection delays, not the number of duplicated components, usually set the achievable result, so separation, diversity, testing, and fast repair matter as much as the redundant hardware itself.

**Related Topics**

- Controller (CPU) redundancy and hot-standby synchronization
- Bumpless transfer and state synchronization between redundant controllers
- Redundant industrial network design (ring, PRP, HSR)
- Functional safety architectures and voting (1oo2, 2oo3, TMR)
- Reliability and availability calculations (MTBF, MTTR, fault trees)
- UPS and DC power system design for control cabinets
- Diagnostics, alarm management, and condition monitoring of PLC hardware
- Fail-safe output design and actuator fail positions
- Spare parts strategy and online module replacement procedures
- Redundancy testing, proof testing, and change management