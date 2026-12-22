## Energy Monitoring and Management


Energy monitoring and management measures electrical power, energy, and utility consumption (compressed air, gas, steam, water, chilled water) at the machine, line, and plant level. It contextualizes that data with production information and uses it for cost allocation, efficiency tracking, peak-demand control, and standby reduction. In a PLC-centric architecture, the PLC reads meters and drives, calculates reliable consumption deltas, aligns them with machine state and production context, and can act on them (demand limiting, standby control). The Manufacturing Execution System (MES) or an Energy Management System (EnMS) handles allocation, baselining, reporting, and governance.

**Key Points**

- **Power** (kW) is an instantaneous rate. **Energy** (kWh) is power integrated over time. Always prefer a meter's **cumulative energy register** over integrating sampled power in the PLC, because it captures energy consumed between polls and during communication outages.
- **Demand** (kW averaged over a utility-defined window) often drives a large share of the electricity bill, so it needs its own real-time monitoring logic.
- Energy only becomes actionable once **contextualized**: per machine state, per order, per product, per shift, and per unit produced (Specific Energy Consumption, SEC).
- Compare actual consumption against a **normalized baseline** (regression on production volume, weather, and similar drivers). Raw totals mislead because consumption changes with output.
- Handle **counter rollover and meter resets**, **data quality flags**, and **time alignment** explicitly, or the totals will be wrong without any visible error.
- Keep **measurement** (PLC/edge) separate from **policy** (tariffs, baselines, targets, emission factors) so policy can change without a PLC download.

---

### Core Concepts

#### Terminology

| Term | Definition |
| --- | --- |
| **Active power (P)** | Real power doing work, in W or kW. |
| **Reactive power (Q)** | Power exchanged with inductive or capacitive loads that performs no net work, in var or kvar. |
| **Apparent power (S)** | Vector combination of P and Q, in VA or kVA. |
| **Power factor (PF)** | Ratio $P/S$. |
| **Active energy** | Accumulated P over time, in Wh or kWh. |
| **Demand** | Average power over a defined interval (commonly 15 or 30 minutes, set by the utility or tariff). |
| **Peak demand** | Highest demand value in a billing period. |
| **Load factor** | Ratio of average demand to peak demand over a period. |
| **SEC** | Specific Energy Consumption: energy per unit of output (kWh/unit, kWh/kg, kWh/m³). |
| **EnPI** | Energy Performance Indicator: a quantified measure of energy performance used by an energy management system. |
| **EnB** | Energy Baseline: a reference quantifying energy performance over a defined period, used to compare later periods. |
| **Sub-metering** | Metering downstream of the utility meter to allocate consumption to areas, lines, or machines. |
| **Standby / idle energy** | Energy consumed while equipment is powered but not producing. |

#### Core Equations

For a balanced three-phase load, with $V_{LL}$ the line-to-line voltage and $I_L$ the line current:

$$S = \sqrt{3}\, V_{LL}\, I_L, \qquad P = \sqrt{3}\, V_{LL}\, I_L \cos\varphi, \qquad Q = \sqrt{S^2 - P^2}$$



$$PF = \frac{P}{S}$$

Energy is the integral of power. A PLC that must approximate it from sampled power uses a rectangular or trapezoidal sum:

$$E = \int_{t_0}^{t_1} P(t)\,dt \;\approx\; \sum_k P_k \,\Delta t_k$$

Demand over a window of length $T_w$ is the average power over that window:

$$D = \frac{E_{window}}{T_w}$$

Load factor, specific energy consumption, and emissions:

$$LF = \frac{D_{avg}}{D_{peak}}, \qquad SEC = \frac{E_{consumed}}{N_{good}}, \qquad CO_2e = E \times EF$$

Here $EF$ is the emission factor (mass of CO2-equivalent per kWh), a policy value that varies by grid, region, and year. Keep it in the MES or reporting layer.

#### Energy Carriers Commonly Monitored

| Carrier | Typical Measurement | Notes |
| --- | --- | --- |
| **Electricity** | kWh, kW, kvarh, PF, V, I | Most common starting point. Meters or VFD/drive-reported values. |
| **Compressed air** | Flow (thermal mass flow meter), pressure, compressor power | Often a major hidden cost. Track kW per unit of delivered flow. |
| **Natural gas** | Volume or energy via flow meter and correction | Requires temperature and pressure correction. |
| **Steam** | Mass flow (vortex or differential pressure), pressure, temperature | Energy content calculated from steam tables in the controller or edge layer. |
| **Water / chilled water** | Flow plus supply and return temperature | Thermal energy: $Q = \dot{m}\, c_p\, \Delta T$. |

---

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 410" width="900" height="410" role="img" font-family="sans-serif">

<title>Energy Monitoring Data Architecture (svg_diagram)</title>

<rect width="900" height="410" fill="`#ffffff`" />

<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="`#111827`">Energy Monitoring Data Architecture (svg_diagram)</text>

<rect x="30" y="50" width="560" height="52" rx="6" fill="`#ede9fe`" stroke="`#5b21b6`" />

<text x="310" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="`#3b0764`">Enterprise (ERP / Sustainability / Tariff)</text>

<text x="310" y="90" text-anchor="middle" font-size="11" fill="`#4c1d95`">Cost centers, tariffs, emission factors, targets</text>

<rect x="30" y="122" width="560" height="52" rx="6" fill="`#dbeafe`" stroke="`#1e40af`" />

<text x="310" y="144" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1e3a8a`">MES / EnMS</text>

<text x="310" y="162" text-anchor="middle" font-size="11" fill="`#1e40af`">Allocation per order, EnPI, baselines, CUSUM, reports</text>

<rect x="30" y="194" width="560" height="52" rx="6" fill="`#cffafe`" stroke="`#0e7490`" />

<text x="310" y="216" text-anchor="middle" font-size="13" font-weight="bold" fill="`#164e63`">Edge Gateway / Historian</text>

<text x="310" y="234" text-anchor="middle" font-size="11" fill="`#155e75`">Buffering, protocol translation, time-series storage</text>

<rect x="30" y="266" width="560" height="52" rx="6" fill="`#dcfce7`" stroke="`#166534`" />

<text x="310" y="288" text-anchor="middle" font-size="13" font-weight="bold" fill="`#14532d`">PLC / HMI</text>

<text x="310" y="306" text-anchor="middle" font-size="11" fill="`#166534`">Scaling, deltas, demand control, state-linked allocation</text>

<rect x="30" y="338" width="560" height="52" rx="6" fill="`#fef9c3`" stroke="`#a16207`" />

<text x="310" y="360" text-anchor="middle" font-size="13" font-weight="bold" fill="`#713f12`">Field Devices</text>

<text x="310" y="378" text-anchor="middle" font-size="11" fill="`#854d0e`">Power meters (CT/VT), VFDs, flow meters, sub-meters</text>

<line x1="310" y1="338" x2="310" y2="319" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="310" y1="266" x2="310" y2="247" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="310" y1="194" x2="310" y2="175" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="310" y1="122" x2="310" y2="103" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<text x="615" y="80" font-size="12" fill="`#374151`">Reports, carbon, cost</text>

<text x="615" y="152" font-size="12" fill="`#374151`">kWh per order / SEC</text>

<text x="615" y="224" font-size="12" fill="`#374151`">OPC UA / MQTT / REST</text>

<text x="615" y="296" font-size="12" fill="`#374151`">Modbus TCP / PROFINET / EtherNet/IP</text>

<text x="615" y="368" font-size="12" fill="`#374151`">Current transformers, pulses, fieldbus</text>

</svg>

#### Data Pipeline

```mermaid
flowchart TD
    A["Meters, drives, flow sensors"] --> B["PLC reads registers in one block request"]
    B --> C["Validate quality and scale values"]
    C --> D["Compute delta from cumulative counter"]
    D --> E{"Delta plausible?"}
    E -- "No" --> F["Flag anomaly, hold delta at zero, raise diagnostic"]
    E -- "Yes" --> G["Accumulate by state, order, shift"]
    G --> H["Demand monitor: predict window demand"]
    H --> I{"Predicted demand above limit?"}
    I -- "Yes" --> J["Request load shed or setpoint reduction"]
    I -- "No" --> K["Normal operation"]
    G --> L["Publish interval record to edge or MES"]
    L --> M["MES: allocate, normalize, compare to baseline"]
    M --> N["Dashboards, alarms, EnPI, reports"]
```

---

### Metering and Instrumentation

#### Measurement Points

| Level | Typical Meter | Purpose |
| --- | --- | --- |
| **Utility / main incomer** | Revenue or billing meter, main power meter | Total site consumption, demand, PF |
| **Distribution / feeder** | Multifunction power meter on a panel feeder | Area or line allocation |
| **Machine / load** | Compact meter, smart breaker, or motor starter | Machine energy and state-correlated analysis |
| **Drive / motor** | VFD reported power and energy | Per-motor consumption without extra hardware |
| **Utility lines** | Flow meters and temperature sensors | Compressed air, gas, steam, water |

#### Accuracy and Standards

| Standard | Scope |
| --- | --- |
| **IEC 62053-21** | Static meters for active energy, classes 1 and 2 |
| **IEC 62053-22** | Static meters for active energy, classes 0.2S and 0.5S |
| **IEC 62053-24** | Static meters for reactive energy |
| **IEC 61557-12** | Performance measuring and monitoring devices (PMD) |
| **IEC 61869** series | Instrument transformers (current and voltage) |

Billing-grade metering is governed by local regulation and the utility. Process-level sub-metering normally has looser requirements, but the metering error still propagates into allocation and EnPI results. Total accuracy depends on the meter and the current transformers together.

**Safety note:** Never open-circuit the secondary of an energized current transformer, because dangerous voltages can develop. Meter and CT installation must be done by qualified personnel under local electrical codes.

#### Sensor Technologies

- **Current transformers (CT):** wired, high accuracy, require a conductor to be opened or panel access to install.
- **Split-core CT / Rogowski coils:** easier retrofit, with accuracy dependent on conductor positioning and model.
- **Drive-reported values:** convenient and free of extra hardware, but accuracy varies by drive and operating point [Inference: often adequate for trending, not for billing].
- **IO-Link or smart-sensor energy modules:** useful for individual loads and compressed-air monitoring on machines.
- **Pulse outputs (S0 or KYZ):** simple, but pulse counting needs correct debounce, a defined pulse weight (Wh per pulse), and handling of missed pulses.

---

### Communication Interfaces

| Interface | Typical Use | Notes |
| --- | --- | --- |
| **Modbus RTU/TCP** | Power meters, drives | Register maps are vendor-specific. |
| **PROFINET / PROFIenergy** | Siemens-style plants, drives and robots | PROFIenergy standardizes pause/standby commands and energy measurement queries. |
| **EtherNet/IP (CIP)** | Rockwell-style plants | Meters and drives expose assemblies or add-on profiles. |
| **OPC UA** | PLC to MES or SCADA | Structured, secure, subscription-based. |
| **MQTT (Sparkplug B)** | Edge to cloud or MES | Birth/death messages expose meter or gateway disconnects. |
| **BACnet / M-Bus** | Building and sub-meter equipment | Common for utilities-side meters. |

#### Modbus Register Handling Pitfalls

Meters publish values as 16-bit registers combined into 32-bit integers or IEEE 754 floats. The following illustrative map is generic. Actual addresses, scaling, and data types vary by vendor and firmware, so verify against the device manual.

| Quantity | Registers (illustrative) | Type | Scaling |
| --- | --- | --- | --- |
| Active power total | 2 | FLOAT32 | kW |
| Voltage L-L average | 2 | FLOAT32 | V |
| Current average | 2 | FLOAT32 | A |
| Power factor total | 2 | FLOAT32 | unitless |
| Active energy import | 4 | UINT64 or two UINT32 | Wh or kWh (check unit) |

- **Word and byte order:** float and 32-bit values may use ABCD, CDAB, BADC, or DCBA ordering. Test with a known value.
- **Block reads:** read related values in a single request. Separate requests can produce a "torn" snapshot where energy and power come from different instants.
- **Cumulative counters:** a 32-bit counter in Wh wraps at about 4.29 million kWh. A 32-bit counter in 0.1 kWh units wraps much sooner. Confirm the unit and width.
- **Polling skew:** polling many meters in sequence spreads their timestamps. For interval accounting, either use meter-side interval data or accept and document the skew.

---

### PLC-Side Implementation

The following Structured Text (IEC 61131-3) examples are vendor-neutral. Unsigned-arithmetic overflow behavior, timing functions, and retentive-memory declarations differ between platforms (CODESYS, TwinCAT, Siemens, Rockwell), so adapt and verify them for the target runtime.

#### Meter Data Structure

```iecst
TYPE ST_EnergyMeter :
STRUCT
    rActivePowerKW   : REAL;     // instantaneous active power
    rReactivePowerKvar : REAL;
    rPowerFactor     : REAL;
    rVoltageLL_V     : REAL;
    rCurrentA        : REAL;
    udiActiveEnergyWh : UDINT;   // cumulative register as read from the meter
    bCommsOk         : BOOL;     // device communication healthy
    bQualityGood     : BOOL;     // value quality flag from driver
END_STRUCT
END_TYPE
```

#### Delta Calculation from a Cumulative Counter

Using the meter's cumulative register means no energy is lost during missed polls. After a communication gap, the next valid sample's delta contains the energy for the entire gap.

```iecst
FUNCTION_BLOCK FB_EnergyDelta
VAR_INPUT
    udiMeterWh   : UDINT;    // cumulative register from meter
    bValid       : BOOL;     // comms and quality good
    udiMaxStepWh : UDINT;    // plausibility ceiling per valid-sample step
END_VAR
VAR_OUTPUT
    udiDeltaWh   : UDINT;    // energy since last valid sample
    bNewDelta    : BOOL;     // TRUE for one scan when udiDeltaWh is valid
    bAnomaly     : BOOL;     // reset, rollback or implausible jump detected
END_VAR
VAR
    udiPrev      : UDINT;
    bHavePrev    : BOOL;
END_VAR

bNewDelta := FALSE;
udiDeltaWh := 0;

IF NOT bValid THEN
    RETURN;   // keep udiPrev, so a later valid sample recovers the gap
END_IF

IF NOT bHavePrev THEN
    udiPrev   := udiMeterWh;
    bHavePrev := TRUE;
    RETURN;
END_IF

// Modular subtraction handles a clean 32-bit wraparound on typical runtimes.
// Some runtimes can trap on overflow, so verify behavior on the target.
udiDeltaWh := udiMeterWh - udiPrev;

IF udiDeltaWh > udiMaxStepWh THEN
    // Counter reset, rollback (meter replaced), or implausible jump:
    // do not add to totals. Re-baseline and raise a diagnostic.
    bAnomaly   := TRUE;
    udiDeltaWh := 0;
ELSE
    bNewDelta := TRUE;
END_IF

udiPrev := udiMeterWh;
```

Set `udiMaxStepWh` from the physical rating: maximum possible power times the longest tolerated gap. If a communication outage can last minutes, the ceiling must scale with the gap duration, or legitimate recovery deltas are rejected.

#### Accumulation by Machine State

Energy can be attributed to a **machine state** (a single, mutually exclusive condition of the equipment such as Producing, Idle, Faulted, or Changeover, resolved by a priority-based state resolver). This separates productive energy from standby and fault energy.

```iecst
FUNCTION_BLOCK FB_EnergyByState
VAR_INPUT
    bNewDelta   : BOOL;
    udiDeltaWh  : UDINT;
    uiState     : UINT;     // machine state code, 0..15
    udiOrderId  : UDINT;
    bResetShift : BOOL;     // pulse at shift start
END_VAR
VAR_OUTPUT
    alrStateWh  : ARRAY[0..15] OF LREAL;  // per-state energy, current shift
    lrOrderWh   : LREAL;                  // current order energy
    lrTotalWh   : LREAL;
END_VAR
VAR
    udiLastOrder : UDINT;
END_VAR

IF bResetShift THEN
    FOR i := 0 TO 15 DO alrStateWh[i] := 0.0; END_FOR
END_IF

IF udiOrderId <> udiLastOrder THEN
    lrOrderWh    := 0.0;        // start a new order accumulator
    udiLastOrder := udiOrderId;
END_IF

IF bNewDelta AND (uiState <= 15) THEN
    alrStateWh[uiState] := alrStateWh[uiState] + UDINT_TO_LREAL(udiDeltaWh);
    lrOrderWh := lrOrderWh + UDINT_TO_LREAL(udiDeltaWh);
    lrTotalWh := lrTotalWh + UDINT_TO_LREAL(udiDeltaWh);
END_IF
```

Because a delta spans one polling interval, state transitions inside that interval cause attribution error. Shorter polling reduces it. [Inference: for slow processes with state changes every few minutes, polling at one to ten seconds typically keeps this error small; there is no universal value.] Accumulate in a floating-point type with enough precision (`LREAL`) because adding small deltas to a large `REAL` total loses resolution.

#### Demand Monitoring and Load Shedding

Utilities typically bill peak demand over fixed or sliding windows. A fixed-window monitor projects the end-of-window demand from energy consumed so far plus the present power held over the remaining time:

$$E_{pred} = E_{elapsed} + P_{inst}\,(T_w - t_{elapsed}), \qquad D_{pred} = \frac{E_{pred}}{T_w}$$

```iecst
FUNCTION_BLOCK FB_DemandMonitor
VAR_INPUT
    rPowerKW      : REAL;      // instantaneous total power
    udiCycleMs    : UDINT;     // elapsed time since last call, in ms
    bWindowSync   : BOOL;      // pulse from utility or time sync at window start
    udiWindowMs   : UDINT := 900000;   // 15 min
    rLimitKW      : REAL;      // demand target
    rHysteresisKW : REAL := 2.0;
END_VAR
VAR_OUTPUT
    rPredictedKW  : REAL;
    bShedRequest  : BOOL;
    rExcessKW     : REAL;      // instantaneous reduction needed to meet the limit
END_VAR
VAR
    lrEnergyKWh   : LREAL;
    udiElapsedMs  : UDINT;
    lrRemainH     : LREAL;
    lrPredKWh     : LREAL;
    xSyncPrev     : BOOL;
END_VAR

// Start a new window on a sync edge or when the window elapses
IF (bWindowSync AND NOT xSyncPrev) OR (udiElapsedMs >= udiWindowMs) THEN
    lrEnergyKWh  := 0.0;
    udiElapsedMs := 0;
END_IF
xSyncPrev := bWindowSync;

// Integrate energy for this call
lrEnergyKWh  := lrEnergyKWh + REAL_TO_LREAL(rPowerKW) * UDINT_TO_LREAL(udiCycleMs) / 3600000.0;
udiElapsedMs := udiElapsedMs + udiCycleMs;

// Predict end-of-window demand
IF udiElapsedMs < udiWindowMs THEN
    lrRemainH := UDINT_TO_LREAL(udiWindowMs - udiElapsedMs) / 3600000.0;
ELSE
    lrRemainH := 0.0;
END_IF
lrPredKWh    := lrEnergyKWh + REAL_TO_LREAL(rPowerKW) * lrRemainH;
rPredictedKW := LREAL_TO_REAL(lrPredKWh / (UDINT_TO_LREAL(udiWindowMs) / 3600000.0));

// Hysteresis on the shed request
IF rPredictedKW > rLimitKW THEN
    bShedRequest := TRUE;
ELSIF rPredictedKW < (rLimitKW - rHysteresisKW) THEN
    bShedRequest := FALSE;
END_IF

// Instantaneous power that must be held to land at the limit
IF (lrRemainH > 0.0) AND bShedRequest THEN
    rExcessKW := rPowerKW - LREAL_TO_REAL((REAL_TO_LREAL(rLimitKW) * (UDINT_TO_LREAL(udiWindowMs) / 3600000.0) - lrEnergyKWh) / lrRemainH);
ELSE
    rExcessKW := 0.0;
END_IF
```

Practical considerations:

- Align the window to the **utility's** window. A window that is out of phase with the billing meter predicts the wrong peak. Sliding-window tariffs need a different algorithm (a rolling buffer of sub-interval energies).
- Early in a window, the projection is dominated by the instantaneous power and is noisy. Many implementations delay shedding until a minimum fraction of the window has elapsed, or filter $P_{inst}$.
- **Shed only non-critical loads** in a pre-agreed priority order (for example, battery chargers, comfort HVAC, deferrable batch heating) and never loads whose interruption affects safety, product quality, or equipment protection. Load shedding must not bypass safety functions.
- Use minimum on/off times and restore sequencing to prevent cycling and simultaneous restarts that create a new peak.

#### State-Driven Standby Management

When a machine is idle, reducing its consumption (switching off auxiliaries, lowering heater setpoints, putting drives or robots in a pause mode) saves energy only if the idle period is long enough. The break-even idle time is:

$$T_{idle} > \frac{E_{trans}}{P_{idle} - P_{standby}}$$

where $E_{trans}$ is the total energy cost of entering and leaving standby, $P_{idle}$ is the ready-idle power, and $P_{standby}$ is the standby power. The device must also satisfy its minimum recovery or pause time. PROFIenergy-capable devices report such timing parameters. Check the device documentation for exact command and parameter names.

A typical PLC sequence:

1. The state resolver reports Idle (no active order, no product present) continuously for a configurable time.
2. The PLC compares the expected idle duration (from the MES schedule, if available) with the break-even time.
3. If beneficial, it commands the pause or standby mode, in a defined shutdown order.
4. On a start request, it issues the wake command early enough to meet the recovery time, and blocks production start until the equipment reports ready.

---

### Contextualization and Allocation

Raw consumption is meaningful only alongside production context.

| Context | Source | Enables |
| --- | --- | --- |
| **Machine state** | PLC state resolver | Productive vs. standby vs. fault energy |
| **Work order / batch** | MES | Energy per order, cost per order |
| **Product / recipe** | MES | Energy per product type, recipe optimization |
| **Shift / calendar** | MES | Shift comparison, tariff period (time-of-use) cost |
| **Production count** | PLC counters | SEC (kWh per unit) |
| **External drivers** | Weather, ambient, material properties | Normalization of baselines |

#### Allocation of Shared Meters

When one meter feeds several machines or orders, allocation needs an explicit method:

- **Time-based:** energy during an order's active interval is allocated to that order. This is the simplest and suits one order at a time.
- **Proportional:** for concurrent orders, split by a driver such as units produced, machine-hours, or rated power.
- **Residual:** energy not attributable to any machine (lighting, HVAC) is allocated as overhead by a documented rule.
- **Unmeasured loads:** estimate as the difference between a parent meter and the sum of child meters. This difference includes losses and meter errors, so a persistently large residual signals a metering or configuration problem.

#### Tariff-Aware Cost

$$Cost = \sum_{t} E_t\, c_t \;+\; D_{peak}\, c_{d} \;+\; \text{fixed charges} \;+\; \text{penalties}$$

Here $E_t$ is energy in each tariff period (peak, off-peak), $c_t$ the energy price in that period, $D_{peak}$ the billed peak demand, and $c_d$ the demand charge rate. Tariff structures vary widely by utility and region. Store tariffs in the MES or reporting layer as time-versioned reference data.

---

### Baselines and Performance Indicators

#### Normalized Baseline

Consumption usually scales with output, so a raw comparison of two periods is misleading. A common approach is linear regression:

$$E_{expected} = \beta_0 + \beta_1 x_1 + \beta_2 x_2 + \dots$$

with $\beta_0$ the fixed (load-independent) energy and $x_i$ relevant variables such as units produced or degree-days. ISO 50001 defines the EnPI and EnB concepts, and ISO 50006 gives guidance on establishing them. ISO 50015 covers measurement and verification of energy performance.

Baseline quality checks:

- Use a representative period covering normal operating variation.
- Check the coefficient of determination $R^2$ and residual patterns. [Inference: many practitioners require a minimum $R^2$ before accepting a model, but thresholds are a policy choice.]
- Remove or flag periods with known abnormal conditions (commissioning, major outages).
- Re-baseline after significant process or equipment changes, and keep the history of each baseline version.

#### CUSUM

The cumulative sum of deviations from the baseline shows when performance changes and by how much:

$$S_t = S_{t-1} + \left(E_{actual,t} - E_{expected,t}\right)$$

A sustained upward slope in $S_t$ indicates energy performance degradation (a developing leak, fouled heat exchanger, or worn equipment). A downward slope indicates improvement.

#### Useful EnPIs

| EnPI | Formula | Use |
| --- | --- | --- |
| **SEC** | $E / N_{good}$ | Efficiency per unit |
| **Idle share** | $E_{idle} / E_{total}$ | Standby waste |
| **Base load** | $\beta_0$ or off-shift power | Fixed consumption |
| **Load factor** | $D_{avg} / D_{peak}$ | Demand profile quality |
| **Compressed air specific power** | $kW / (m^3/min)$ | Air system efficiency |
| **Off-shift flow share** | $Q_{off\text{-}shift} / Q_{avg}$ | Leak indicator |
| **Energy intensity** | $E / \text{revenue or mass}$ | Reporting |

---

### Utility-Specific Considerations

#### Compressed Air

- Monitor compressor power, delivered flow, header pressure, and dew point.
- Estimate leakage from flow during non-production periods: $\text{Leak share} \approx Q_{non\text{-}prod} / Q_{avg}$.
- Track **specific power** to detect compressor or dryer degradation.
- Lowering header pressure reduces compressor power, but only to the minimum required by the most demanding consumer. Verify with production before changing setpoints.

#### Thermal Utilities

For a fluid with mass flow $\dot{m}$, specific heat $c_p$, and temperature difference $\Delta T$ between supply and return:

$$\dot{Q} = \dot{m}\, c_p\, \Delta T$$

Steam energy needs enthalpy values from steam tables based on pressure and temperature, usually calculated in the edge layer or historian rather than the PLC scan. Gas flow needs temperature and pressure compensation to standard conditions.

#### Motors and Drives

- Drive-reported power and energy give per-motor visibility without additional meters.
- Compare actual power against the expected power for the current speed and load to spot mechanical degradation (bearing wear, belt slip, blocked filters). [Inference: a rising power draw at constant output often precedes mechanical failures, but magnitude and lead time vary.]
- Efficiency classes for motor and drive systems are defined in standards such as IEC 60034-30-1 (motors) and EN 50598 (drive systems and power drive systems).

---

### MES and Data-Layer Design

#### Interval Record Payload

```json
{
  "schemaVersion": "1.0",
  "assetId": "SITE1/PACK/LINE01/FILLER01",
  "meterId": "PM-0147",
  "intervalStartUtc": "2026-11-17T04:00:00Z",
  "intervalEndUtc": "2026-11-17T04:15:00Z",
  "activeEnergyKWh": 9.482,
  "reactiveEnergyKvarh": 3.115,
  "avgPowerKW": 37.93,
  "maxPowerKW": 44.20,
  "avgPowerFactor": 0.95,
  "energyByStateKWh": {
    "PRODUCING": 8.710,
    "IDLE": 0.412,
    "FAULTED": 0.360
  },
  "orderId": "WO-100245",
  "goodCount": 3480,
  "quality": "GOOD",
  "sequence": 982341
}
```

Use UTC timestamps, a monotonically increasing sequence number per meter for de-duplication, and explicit quality flags (`GOOD`, `ESTIMATED`, `GAP`, `RESET_DETECTED`).

#### Example Schema

```sql
CREATE TABLE energy_interval (
    asset_id        VARCHAR(64)  NOT NULL,
    meter_id        VARCHAR(40)  NOT NULL,
    interval_start  TIMESTAMP    NOT NULL,   -- UTC
    interval_end    TIMESTAMP    NOT NULL,
    active_kwh      NUMERIC(14,4) NOT NULL,
    reactive_kvarh  NUMERIC(14,4),
    avg_kw          NUMERIC(10,3),
    max_kw          NUMERIC(10,3),
    avg_pf          NUMERIC(5,3),
    order_id        VARCHAR(40),
    good_count      INTEGER,
    quality         VARCHAR(16)  NOT NULL,   -- GOOD / ESTIMATED / GAP / RESET_DETECTED
    sequence_no     BIGINT       NOT NULL,
    PRIMARY KEY (meter_id, interval_start)
);

CREATE TABLE daily_energy (
    asset_id     VARCHAR(64) NOT NULL,
    day_utc      DATE        NOT NULL,
    energy_kwh   NUMERIC(14,3) NOT NULL,
    units        INTEGER     NOT NULL,
    PRIMARY KEY (asset_id, day_utc)
);
```

#### Example Queries

Specific energy consumption per order:

```sql
SELECT order_id,
       SUM(active_kwh)                       AS energy_kwh,
       SUM(good_count)                       AS good_units,
       SUM(active_kwh) / NULLIF(SUM(good_count), 0) AS kwh_per_unit
FROM   energy_interval
WHERE  asset_id = 'SITE1/PACK/LINE01/FILLER01'
  AND  quality IN ('GOOD', 'ESTIMATED')
  AND  interval_start >= CURRENT_TIMESTAMP - INTERVAL '7 days'
GROUP  BY order_id
ORDER  BY kwh_per_unit DESC;
```

Baseline fit (PostgreSQL regression aggregates; syntax differs on other databases):

```sql
SELECT regr_intercept(energy_kwh, units) AS beta0_kwh,
       regr_slope(energy_kwh, units)     AS beta1_kwh_per_unit,
       regr_r2(energy_kwh, units)        AS r_squared,
       COUNT(*)                          AS n_days
FROM   daily_energy
WHERE  asset_id = 'SITE1/PACK/LINE01/FILLER01'
  AND  day_utc BETWEEN DATE '2026-05-01' AND DATE '2026-10-31';
```

---

### Alarms and Analytics

| Alarm / Detection | Logic | Typical Response |
| --- | --- | --- |
| **High demand forecast** | $D_{pred} > $ limit | Load shed, operator notification |
| **High idle consumption** | Idle-state power above threshold for a set time | Investigate auxiliaries, trigger standby |
| **Off-shift baseline drift** | Non-production power above baseline | Check for equipment left running, leaks |
| **Low power factor** | PF below tariff threshold | Check capacitor banks or power factor correction |
| **Phase imbalance** | Current or voltage imbalance above limit | Electrical inspection |
| **Meter anomaly** | Rollback, reset, implausible delta | Maintenance ticket, data flagged |
| **Baseline deviation** | Actual vs. expected outside a control band | Review process or equipment |
| **Communication loss** | No valid data beyond timeout | Mark gap, alert, backfill on recovery |

Thresholds are site-specific policy values. Avoid alarm floods by using deadbands, delays, and severity levels (consistent with alarm management practice such as ISA-18.2).

---

### Worked Example

**Scenario:** A packaging line is metered at its feeder. During one day it produced 12,000 good units. Its baseline (fitted from prior data) is $E_{expected} = 40 + 0.0025\,N$ kWh per day, with $N$ the good unit count. The meter reported 76.0 kWh.

1. Expected energy: $40 + 0.0025 \times 12000 = 40 + 30 = 70$ kWh
2. Deviation: $76.0 - 70 = +6.0$ kWh, which is $6/70 \approx 8.6\%$ above baseline
3. SEC: $76.0 / 12000 \approx 0.00633$ kWh/unit, or about 6.33 Wh/unit
4. A state breakdown shows 4.1 kWh in Idle and 1.9 kWh in Faulted/Held states. The excess is largely explained by non-productive states, so the next step is to investigate idle auxiliaries and stop frequency.

**Demand check (15-minute window):**

- Window $T_w = 15$ min (0.25 h), elapsed 10 min, energy so far 6.0 kWh, present power 42 kW, demand limit 36 kW.
- Remaining time: 5 min = $1/12$ h.
- $E_{pred} = 6.0 + 42 \times \tfrac{1}{12} = 6.0 + 3.5 = 9.5$ kWh
- $D_{pred} = 9.5 / 0.25 = 38$ kW, which exceeds the 36 kW limit.
- To land at the limit, the window energy must be at most $36 \times 0.25 = 9.0$ kWh, so $6.0 + P \times \tfrac{1}{12} \le 9.0$ gives $P \le 36$ kW. The controller must shed about 6 kW (42 kW to 36 kW) for the rest of the window.

**Output** (monitor values at the 10-minute mark)

| Quantity | Value |
| --- | --- |
| Energy in window so far | 6.0 kWh |
| Present power | 42 kW |
| Predicted demand | 38 kW |
| Limit | 36 kW |
| Shed request | TRUE |
| Required reduction | about 6 kW |

---

### Data Quality and Validation

- **Quality flags:** every stored value carries a quality state. Estimated or gap-filled values are marked and excluded from audited reports unless the policy allows them.
- **Gap handling:** with a cumulative counter, backfill the interval total from the counter delta after recovery and distribute it by a documented rule (for example, evenly or by the shape of a neighboring meter). Mark those intervals `ESTIMATED`.
- **Meter replacement and reset:** record replacement events with the old final reading and new initial reading, and have the delta logic re-baseline instead of producing a negative or huge delta.
- **Reconciliation:** compare the parent meter against the sum of child meters regularly. A persistent residual beyond expected losses indicates a wiring, configuration, scaling (CT ratio, unit), or missing-meter issue.
- **Configuration management:** store CT and VT ratios, pulse weights, and register scaling as versioned configuration. A wrong CT ratio silently scales all energy data.
- **Time synchronization:** synchronize PLCs, edge devices, and meters (NTP or PTP). Mismatched clocks misalign state and energy data.
- **Cybersecurity:** treat meters and gateways as part of the industrial network. Use segmentation, authenticated protocols (OPC UA security, MQTT over TLS), and restricted write access, especially for load-shedding commands.

### Design Best Practices

- Measure at the points where decisions will be made, and decide up front who will use each value.
- Use cumulative energy registers for accounting and instantaneous power for control.
- Do arrays, long-term aggregation, regression, and reporting in the MES or edge layer, and keep the PLC scan light.
- Keep policy (tariffs, targets, emission factors) outside the PLC.
- Make every load-shedding or standby command reversible, interlocked with safety and quality conditions, and logged.
- Version baselines, tariffs, and meter configuration so historical reports are reproducible.
- Validate with a portable reference meter during commissioning.
- Start with the largest consumers and the cheapest fixes (idle and off-shift consumption, compressed air leaks) before instrumenting everything.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Integrating sampled power instead of reading the energy register | Lost energy during outages and between polls | Use cumulative counters, with deltas |
| Ignoring counter width and units | Rollover or 10x/1000x scaling errors | Check width, unit, and wrap point; test against a reference |
| Wrong word order on float or 32-bit values | Nonsense values | Test with a known load |
| Unaligned demand window | Wrong peak prediction | Synchronize to the utility's window |
| Comparing raw totals across periods | False improvement or degradation conclusions | Normalize with a regression baseline |
| Wrong CT ratio in configuration | Systematic error in all values | Versioned config and reference measurement |
| Accumulating in `REAL` | Small deltas vanish in large totals | Use `LREAL` or periodic roll-up |
| Shedding critical loads | Quality loss or safety risk | Approved priority list with interlocks |
| No handling of meter reset | Negative or huge deltas | Plausibility check and re-baselining |
| Local-time storage | Daylight-saving errors in interval data | Store UTC |
| Allocating overhead inconsistently | Disputed cost reports | Documented allocation rules |

### Testing and Validation

1. **Scaling test:** apply a known load and compare PLC values with a reference meter within the accuracy class.
2. **Rollover test:** simulate a counter near its maximum and confirm deltas stay correct.
3. **Reset test:** reset or swap the counter and confirm an anomaly flag with zero delta, and recovery on the next sample.
4. **Communication outage:** unplug the meter for several intervals, reconnect, and confirm the recovered total matches the counter difference with `ESTIMATED` interval flags.
5. **Demand test:** inject a ramp in power and confirm the predicted demand, the shed request, and hysteresis behavior.
6. **State attribution test:** change states within polling intervals and measure the attribution error.
7. **Standby test:** confirm break-even logic, the wake time, and that production start is inhibited until ready.
8. **Reconciliation:** compare the sum of sub-meters against the parent meter.
9. **Power-cycle test:** confirm retentive accumulators and sequence numbers persist and no duplicates reach the MES.

### Behavior Variability

Behavior varies by platform and vendor, including unsigned-arithmetic overflow handling, system-time and cycle-time functions, retentive-memory capacity and write endurance, Modbus register maps and word order, PROFIenergy command support per device, and OPC UA or MQTT stack features. Validate each pattern on the target hardware and firmware before production use.

**Conclusion**

Effective energy monitoring and management combines accurate measurement (correct meters, ratios, and registers), reliable PLC-side accounting (cumulative deltas, rollover and reset handling, state-linked allocation), real-time control (demand prediction and standby management), and MES-side analytics (normalized baselines, SEC, CUSUM, cost, and carbon). Keep measurement near the machine and policy in the MES, flag data quality openly, and verify every pattern against reference measurements before basing decisions or cost allocations on it.

**Related Topics**

- ISO 50001 energy management systems and the PDCA improvement cycle
- ISO 50006 EnPI and baseline methodology, ISO 50015 measurement and verification
- PROFIenergy and standby or pause management for drives, robots, and machines
- Downtime and event classification, and linking machine states to energy attribution
- OEE and the relationship between energy per unit and equipment effectiveness
- Power quality monitoring (harmonics, sags, swells, flicker) and IEC 61000 standards
- Power factor correction and reactive power billing
- Time-of-use tariffs, demand response, and production scheduling for energy cost
- Compressed air system auditing and leak management
- OPC UA information modeling and MQTT Sparkplug B for energy data
- Time-series databases and historian design for interval data
- Carbon accounting, emission factors, and sustainability reporting (Scope 1, 2, 3)
- Predictive maintenance using electrical signatures from drives and motors
- Cybersecurity for metering and gateway networks (IEC 62443)