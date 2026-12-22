## Water Treatment Plant Simulation


### Introduction

This capstone builds the control system for a municipal surface-water treatment plant, together with a **process simulation** that stands in for the real plant. The simulation runs on the same PLC (or on a soft PLC or external model). That lets you commission, fault-test, and demonstrate the control logic without physical equipment.

The deliverable is an IEC 61131-3 Structured Text project containing:

- A plant process model (storage tanks, disinfectant decay, coagulation, filter clogging, pumps, valves).
- Control modules (analog input conditioning, PID, pump control, duty/standby alternation, flow-paced chemical dosing).
- A filter backwash sequencer with line-level arbitration.
- Interlocks and alarms.
- A fault-injection layer and a verification test plan.

The simulated plant is a conventional treatment train: raw-water pumping, coagulation, flocculation, sedimentation, rapid gravity filtration, chemical disinfection and pH adjustment, a clearwell (contact tank), high-lift pumping, and a distribution reservoir.

**Key Points**

- A control simulation is only as useful as its **interface fidelity**. The plant model should exchange raw I/O counts and discrete bits with the control program, so scaling, range checking, and fault detection are exercised exactly as in the field.
- **Feedforward plus feedback** is the dominant pattern in water treatment. Chemical dose is paced by flow (feedforward) and trimmed by an analyzer (feedback).
- Disinfection performance is governed by **CT** (residual concentration multiplied by effective contact time). Clearwell level is therefore a *compliance variable*, not only a hydraulic one.
- Filter operation is a **batch cycle on a continuous process**. Each filter alternates between long filtration runs and short backwash sequences, and the sequences must be arbitrated so the remaining filters are never overloaded.
- Process models in this project are deliberately simplified. Parameter values are illustrative design values for the exercise, not vendor or regulatory data, and they must be re-derived for a real plant.
- Drinking-water treatment involves public-health and chemical-handling hazards. A simulation does not replace hazard analysis, safety-rated protection, or field validation.

---

### Project Scope and Objectives

| Objective | Description |
| --- | --- |
| Process understanding | Document the treatment train, hydraulic profile, and control philosophy |
| Plant model | Implement dynamic models sufficient to exercise every control loop and sequence |
| Control program | Modular, reusable function blocks with consistent mode, alarm, and fault handling |
| Sequencing | Plant start/stop and per-filter backwash with resource arbitration |
| Protection | Interlocks and alarms rationalized by consequence |
| Verification | Scripted scenarios with quantitative pass criteria |
| Documentation | I/O list, control narrative, alarm list, test report |

**Out of scope:** sludge dewatering and residuals handling, chlorine gas systems and scrubbers, membrane and UV stages, SCADA historian design, and regulatory reporting. These are listed under Related Topics.

---

### Process Description

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 340" width="960" height="340" font-family="Arial, sans-serif" font-size="12">

<text x="480" y="24" text-anchor="middle" font-size="15" font-weight="bold">Water Treatment Plant Process Flow (svg_diagram)</text>

<rect x="10" y="50" width="100" height="70" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="60" y="76" text-anchor="middle">Raw Water</text>

<text x="60" y="92" text-anchor="middle">Intake</text>

<text x="60" y="110" text-anchor="middle" font-size="9" fill="`#555555`">LIT-001</text>

<rect x="130" y="50" width="100" height="70" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="180" y="76" text-anchor="middle">Raw Water</text>

<text x="180" y="92" text-anchor="middle">Pumps</text>

<text x="180" y="110" text-anchor="middle" font-size="9" fill="`#555555`">P-101A/B, FIT-101</text>

<rect x="250" y="50" width="100" height="70" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="300" y="76" text-anchor="middle">Rapid Mix</text>

<text x="300" y="92" text-anchor="middle">(Coagulant)</text>

<text x="300" y="110" text-anchor="middle" font-size="9" fill="`#555555`">AIT-201, AIT-202</text>

<rect x="370" y="50" width="100" height="70" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="420" y="76" text-anchor="middle">Flocculation</text>

<text x="420" y="92" text-anchor="middle">Basins</text>

<text x="420" y="110" text-anchor="middle" font-size="9" fill="`#555555`">mixers</text>

<rect x="490" y="50" width="100" height="70" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="540" y="76" text-anchor="middle">Sedimentation</text>

<text x="540" y="92" text-anchor="middle">Clarifiers</text>

<text x="540" y="110" text-anchor="middle" font-size="9" fill="`#555555`">AIT-301</text>

<rect x="610" y="50" width="100" height="70" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="660" y="76" text-anchor="middle">Rapid Gravity</text>

<text x="660" y="92" text-anchor="middle">Filters 1-4</text>

<text x="660" y="110" text-anchor="middle" font-size="9" fill="`#555555`">AIT-40x, DPT-30x</text>

<rect x="730" y="50" width="100" height="70" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="780" y="76" text-anchor="middle">Clearwell</text>

<text x="780" y="92" text-anchor="middle">(Contact Tank)</text>

<text x="780" y="110" text-anchor="middle" font-size="9" fill="`#555555`">LIT-501, AIT-501/2</text>

<rect x="850" y="50" width="100" height="70" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="900" y="76" text-anchor="middle">High-Lift</text>

<text x="900" y="92" text-anchor="middle">Pumps</text>

<text x="900" y="110" text-anchor="middle" font-size="9" fill="`#555555`">P-501A/B, FIT-501</text>

<line x1="110" y1="85" x2="128" y2="85" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<line x1="230" y1="85" x2="248" y2="85" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<line x1="350" y1="85" x2="368" y2="85" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<line x1="470" y1="85" x2="488" y2="85" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<line x1="590" y1="85" x2="608" y2="85" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<line x1="710" y1="85" x2="728" y2="85" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<line x1="830" y1="85" x2="848" y2="85" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<rect x="250" y="210" width="100" height="60" rx="6" fill="`#fff4e0`" stroke="`#333333`" />

<text x="300" y="237" text-anchor="middle">Coagulant</text>

<text x="300" y="253" text-anchor="middle">Dosing</text>

<line x1="300" y1="210" x2="300" y2="122" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<rect x="610" y="210" width="100" height="60" rx="6" fill="`#f0f0f0`" stroke="`#333333`" />

<text x="660" y="237" text-anchor="middle">Backwash and</text>

<text x="660" y="253" text-anchor="middle">Waste</text>

<line x1="660" y1="122" x2="660" y2="208" stroke="`#777777`" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#wtpArrow)" />

<rect x="730" y="210" width="100" height="60" rx="6" fill="`#fff4e0`" stroke="`#333333`" />

<text x="780" y="237" text-anchor="middle">NaOCl and pH</text>

<text x="780" y="253" text-anchor="middle">Dosing</text>

<line x1="780" y1="210" x2="780" y2="122" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<rect x="850" y="210" width="100" height="60" rx="6" fill="`#e6f4ea`" stroke="`#333333`" />

<text x="900" y="237" text-anchor="middle">Distribution</text>

<text x="900" y="253" text-anchor="middle">Reservoir</text>

<line x1="900" y1="122" x2="900" y2="208" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<line x1="900" y1="270" x2="900" y2="298" stroke="`#333333`" stroke-width="2" marker-end="url(#wtpArrow)" />

<text x="900" y="316" text-anchor="middle">Distribution demand</text>

<rect x="10" y="210" width="200" height="60" rx="6" fill="`#f5f5f5`" stroke="`#333333`" />

<text x="110" y="237" text-anchor="middle">PLC: control program</text>

<text x="110" y="253" text-anchor="middle">and plant model</text>

<text x="10" y="316" font-size="11" fill="`#555555`">Solid: product flow and chemical feed. Dashed: waste and backwash.</text>

</svg>

#### Treatment Stage Summary

| Stage | Purpose | Main Controlled / Monitored Variables |
| --- | --- | --- |
| Raw water pumping | Deliver flow at the commanded rate | Flow, pump speed, intake level |
| Rapid mix and coagulation | Destabilize colloids by adding coagulant | Coagulant dose, raw turbidity, raw pH |
| Flocculation | Grow flocs by gentle mixing | Mixer speed |
| Sedimentation | Settle flocs | Settled turbidity, sludge blanket |
| Filtration | Remove residual particles | Headloss, effluent turbidity, run time |
| Disinfection | Inactivate pathogens | Chlorine residual, contact time, pH |
| pH adjustment | Stabilize water for the distribution system | Final pH |
| Clearwell and high-lift pumping | Buffer volume, provide contact time, pressurize | Level, pump speed |
| Distribution reservoir | Buffer demand variation | Level |

---

### Design Basis

The simulation uses the following design values. They are exercise parameters for a hypothetical plant.

| Parameter | Value | Note |
| --- | --- | --- |
| Design capacity | 10 ML/d, about 417 m³/h | $10000/24 \approx 417$ |
| Raw water | Surface source, 5 to 50 NTU normal, storm events higher | Turbidity in NTU |
| Rapid mix | 45 s retention, about 5.2 m³ |  |
| Flocculation | 25 min retention, about 175 m³ |  |
| Sedimentation | 3 h retention, about 1,250 m³ |  |
| Filters | 4 rapid gravity units, 16 m² each | 6.5 m/h with 4 in service, 9 m/h maximum |
| Backwash | Air scour 3 min, water wash 7 min at 40 m/h | About 640 m³/h, about 75 m³ per wash |
| Clearwell | 600 m³ (150 m² by 4.0 m) | Baffling factor 0.5 |
| High-lift pumps | 2 × 600 m³/h with VFD, duty/standby |  |
| Distribution reservoir | 3,200 m³ (400 m² by 8 m) |  |
| Hypochlorite | About 12% solution, about 120 g/L available chlorine | Metering pump 0 to 20 L/h |
| Coagulant | Liquid, about 600 g/L (product basis) | Metering pump 0 to 60 L/h |

---

### Instrumentation and I/O List

| Tag | Description | Type | Range | Notes |
| --- | --- | --- | --- | --- |
| LIT-001 | Intake wet-well level | AI | 0 to 6 m | Raw pump permissive |
| FIT-101 | Raw water flow | AI | 0 to 600 m³/h | Primary plant flow |
| AIT-201 | Raw turbidity | AI | 0 to 500 NTU | Coagulant feedforward |
| AIT-202 | Raw pH | AI | 0 to 14 |  |
| AIT-301 | Settled water turbidity | AI | 0 to 20 NTU |  |
| AIT-401 to 404 | Filter effluent turbidity (one per filter) | AI ×4 | 0 to 2 NTU | Backwash trigger and alarm |
| DPT-301 to 304 | Filter headloss (one per filter) | AI ×4 | 0 to 4 m | Backwash trigger |
| LIT-501 | Clearwell level | AI | 0 to 5 m | CT compliance variable |
| AIT-501 | Free chlorine residual | AI | 0 to 5 mg/L | Dose feedback |
| AIT-502 | Final pH | AI | 0 to 14 |  |
| FIT-501 | High-lift discharge flow | AI | 0 to 600 m³/h |  |
| LIT-601 | Reservoir level | AI | 0 to 8 m | Production demand |
| SC-101A/B | Raw pump speed | AO | 0 to 100% |  |
| SC-501A/B | High-lift pump speed | AO | 0 to 100% |  |
| SP-201 | Coagulant pump speed | AO | 0 to 100% |  |
| SP-501 | Hypochlorite pump speed | AO | 0 to 100% |  |
| SP-502 | pH reagent pump speed | AO | 0 to 100% |  |
| P-xxx RUN/FLT | Pump run feedback and drive fault | DI | n/a | Per pump |
| XV-30x A to F | Filter valves: inlet, outlet, backwash water, waste, air, filter-to-waste | DO and DI (ZSO/ZSC) | n/a | 6 per filter |
| LSLL-70x | Chemical day-tank level switches | DI | n/a | Dosing permissive |
| ESTOP_OK | Emergency stop healthy | DI | n/a | Hardwired path outside this model |

The scaling convention used in the code (0 to 27648 counts for 4 to 20 mA) is common on some platforms. Others use different count ranges or native engineering-unit channels, so verify against the target hardware.

---

### Simulation Architecture

#### Fidelity Levels

| Level | Description | Use |
| --- | --- | --- |
| 0 | Static signal generators | Basic I/O checkout |
| 1 | First-order lags, transport delays, algebraic relations | This project |
| 2 | Coupled mass balances (tanks, residence time distributions) | Included for storage and clearwell |
| 3 | Mechanistic chemistry and hydraulics (alkalinity-pH equilibria, pipe networks) | Extension; external tools such as EPANET for distribution hydraulics |

#### Architecture Options

| Option | Description | Trade-off |
| --- | --- | --- |
| In-PLC simulation | Plant model runs as a program in the same task | Simplest, self-contained, shares scan |
| Soft PLC plus external model | Process model in another language or tool, linked by Modbus TCP or OPC UA | Richer models, adds integration and timing issues |
| Hardware-in-the-loop | Real PLC, simulator drives I/O hardware or fieldbus | Highest realism, highest cost |
| 3D process visualization tools | Graphical simulators linked over OPC or Modbus | Good for demonstration |

Tool availability and licensing vary by vendor. This project uses the in-PLC option, structured so it can be moved to an external model by remapping the I/O image.

```mermaid
flowchart LR
    HMI["HMI / SCADA"] <--> CTRL
    subgraph PLC["PLC (hardware or soft PLC)"]
        CTRL["PRG_Main: loops, sequences, interlocks, alarms"]
        IMG["I/O image: raw counts and bits"]
        SIM["PRG_PlantSim: process models and fault injection"]
        CTRL <--> IMG
        IMG <--> SIM
    end
    SIM -.-> HIST["Trend / historian"]
    EXT["Optional external model via Modbus TCP or OPC UA"] <-.-> IMG
```

#### Execution Rules

- The control program reads the I/O image, computes outputs, and writes the image. The simulation then reads the outputs and updates the inputs, so the controller sees the plant response **one scan late**, like real I/O.
- The simulation writes **raw counts**, not engineering units, so analog scaling and wire-break detection are exercised.
- All function blocks receive a single *plant time step* `rDt_s` computed as `cScanTime_s * rTimeScale`. At `rTimeScale = 1.0` it equals the scan time. At `rTimeScale = 60.0` one real minute simulates one plant hour, and PID integral times, sequence timers, and model dynamics all advance in plant time.
- Explicit Euler integration is used for slow mass balances. Fast first-order dynamics use the unconditionally stable backward-Euler form. Verify stability at the highest time scale used.

#### Register Map for an External Model (Illustrative)

| Address (holding register) | Signal | Direction | Scaling |
| --- | --- | --- | --- |
| 0 | Raw pump 1 speed command | PLC to model | 0 to 27648 = 0 to 100% |
| 1 | Raw pump 2 speed command | PLC to model | same |
| 2 | Coagulant pump command | PLC to model | same |
| 3 | Hypochlorite pump command | PLC to model | same |
| 100 | Raw flow | Model to PLC | 0 to 27648 = 0 to 600 m³/h |
| 101 | Clearwell level | Model to PLC | 0 to 27648 = 0 to 5 m |
| 102 | Chlorine residual | Model to PLC | 0 to 27648 = 0 to 5 mg/L |
| 200 | Fault-injection bit field | PLC to model | Bit per fault |

---

### Mathematical Models

#### Storage Volume Balance

For a tank of cross-section $A$, level $h$, inflow $Q_{in}$, and outflow $Q_{out}$:

$$A\,\frac{dh}{dt} = Q_{in} - Q_{out}$$

Explicit Euler with step $\Delta t$:

$$h_{k+1} = h_k + \frac{\Delta t}{A}\left(Q_{in} - Q_{out}\right)$$

#### Disinfectant Mass Balance (Continuous Stirred Tank with Decay)

For volume $V$, inlet concentration $C_{in}$, bulk concentration $C$, and first-order decay coefficient $k$:

$$\frac{d(VC)}{dt} = Q_{in}C_{in} - Q_{out}C - kVC$$

Expanding the left side and substituting $dV/dt = Q_{in} - Q_{out}$ gives the form implemented in the model:

$$V\,\frac{dC}{dt} = Q_{in}\left(C_{in} - C\right) - kVC$$

At constant volume and flow, the steady state and effective time constant are:

$$C_{ss} = \frac{C_{in}}{1 + k\tau}, \quad \tau = \frac{V}{Q}, \quad \tau_{eff} = \frac{1}{Q/V + k}$$

Explicit Euler is stable for this equation when $\Delta t < 2\tau_{eff}$.

#### First-Order Lag (Backward Euler)

For $\tau\,\dot{y} + y = Ku$:

$$y_{k+1} = y_k + \frac{\Delta t}{\tau + \Delta t}\left(Ku_k - y_k\right)$$

This form is stable for any $\Delta t > 0$, so it suits instrument, pump, and pH dynamics.

#### Flow-Paced Chemical Dosing

For plant flow $Q$ in m³/h, target dose $D$ in mg/L, and stock concentration $C_{stock}$ in g/L (note that mg/L equals g/m³):

$$q_{chem} = \frac{D \cdot Q}{C_{stock}} \quad [\text{L/h}]$$

#### CT Disinfection Metric

$$CT = C \cdot T_{10}, \quad T_{10} = BF \cdot \frac{V}{Q}$$

Here $BF$ is the baffling factor (the ratio of the time that 10% of the water has spent in the tank to the theoretical retention time). Required CT values depend on the target inactivation, temperature, pH, and local regulation.

#### Filter Hydraulics

Filtration rate and headloss (clean bed plus accumulated clogging):

$$q = \frac{Q_{total}}{N_{svc}\,A_f}, \quad H = H_0(q) + H_c, \quad \frac{dH_c}{dt} = k_c\,q\,T_{in}$$

Here $q$ is in m/h, $T_{in}$ in NTU, and $k_c$ in 1/NTU (an empirical lumped constant, [Inference: real values are fitted from plant data]). The minimum number of filters that must remain in service is:

$$N_{min} = \left\lfloor \frac{Q}{A_f\,q_{max}} \right\rfloor + 1$$

#### Coagulation Efficiency Surrogate

A bell-shaped removal efficiency around an optimum dose $D_{opt}$ captures both under-dosing and over-dosing:

$$\eta = \eta_{max}\exp\left(-\left(\frac{D - D_{opt}}{\sigma}\right)^2\right), \quad T_{settled} = T_{raw}(1-\eta) + T_{floor}$$

Real optimum doses come from jar tests or streaming-current instruments. A linear form $D_{opt} = a + bT_{raw}$ is a modeling convenience [Inference].

#### pH Surrogate

$$pH_{out} = pH_{raw} - k_a D_{coag} + k_b D_{base}$$

A linear surrogate for a narrow operating range, with example $k_a \approx 0.012$ and $k_b \approx 0.03$ per mg/L [Inference]. Real pH response is strongly nonlinear and depends on alkalinity, so this model is only valid near the operating point.

#### Pump Affinity Laws

$$\frac{Q_2}{Q_1} = \frac{n_2}{n_1}, \quad \frac{H_2}{H_1} = \left(\frac{n_2}{n_1}\right)^2, \quad \frac{P_2}{P_1} = \left(\frac{n_2}{n_1}\right)^3$$

The model uses the first relation only (flow proportional to speed). A refinement intersects the pump curve with the system curve.

#### Distribution Demand Profile

With $t$ in hours of the day and $\bar{Q}$ the average demand:

$$Q_d(t) = \bar{Q}\left[1 + 0.3\sin\left(\frac{2\pi(t-9)}{24}\right) + 0.15\sin\left(\frac{4\pi(t-6)}{24}\right)\right]$$



---

### Worked Example

**Example**

Using the design basis: $Q = 417$ m³/h, clearwell $V = 600$ m³, decay $k = 0.2$ 1/h, instantaneous chlorine demand 0.4 mg/L, target residual 1.0 mg/L, hypochlorite 120 g/L available chlorine, pump maximum 20 L/h.

Clearwell retention and steady-state requirement:

$$\tau = \frac{600}{417} = 1.439\ \text{h}, \quad C_{in} = 1.0\,(1 + 0.2 \times 1.439) = 1.288\ \text{mg/L}$$

Applied dose (add demand) and pump command:

$$D = 1.288 + 0.4 = 1.688\ \text{mg/L}, \quad q = \frac{1.688 \times 417}{120} = 5.87\ \text{L/h} \Rightarrow 29.3\%\ \text{of 20 L/h}$$

Effective time constant of the residual response:

$$\tau_{eff} = \frac{1}{417/600 + 0.2} = 1.117\ \text{h} \approx 67\ \text{min}$$

CT at full clearwell with $BF = 0.5$:

$$T_{10} = 0.5 \times 86.3 = 43.2\ \text{min}, \quad CT = 1.0 \times 43.2 = 43.2\ \text{mg·min/L}$$

With a project design target of 30 mg·min/L (not a regulatory value), the minimum clearwell volume at design flow is:

$$V_{min} = \frac{CT_{req}\,Q}{C \cdot BF} = \frac{30 \times 6.95}{1.0 \times 0.5} = 417\ \text{m}^3 \Rightarrow h_{min} = \frac{417}{150} = 2.78\ \text{m}$$

The clearwell low-level alarm is set to 2.8 m, and backwash is blocked unless the level can absorb the 75 m³ wash volume (0.5 m) without crossing that limit, so the backwash permissive level is 3.4 m.

Coagulant at 30 mg/L and 600 g/L stock:

$$q = \frac{30 \times 417}{600} = 20.85\ \text{L/h} \Rightarrow 34.8\%\ \text{of 60 L/h}$$

Filter run length with 4 filters in service, 16 m² each, $H_0 = 0.04q$, $k_c = 0.0047$, settled turbidity 2 NTU, and a headloss trigger of 2.5 m:

$$q = \frac{417}{4 \times 16} = 6.52\ \text{m/h}, \quad \frac{dH_c}{dt} = 0.0047 \times 6.52 \times 2 = 0.0613\ \text{m/h}$$



$$t = \frac{2.5 - 0.26}{0.0613} \approx 36.5\ \text{h}$$

With a storm raising settled turbidity to 8 NTU, the same filters reach the trigger in about 9.1 h.

**Output**

```plaintext
Chlorine dose required      : 1.688 mg/L  (pump 5.87 L/h = 29.3 %)
Steady-state residual check : 1.288 / (1 + 0.2 x 1.439) = 1.000 mg/L
Residual time constant      : 67 min
CT at full clearwell        : 43.2 mg.min/L
Minimum clearwell level     : 2.78 m for CT target 30
Filter run (2 NTU / 8 NTU)  : 36.5 h / 9.1 h
```

---

### Implementation: Common Types and Constants

```iecst
TYPE E_Mode :
(
    Off    := 0,
    Manual := 1,
    Auto   := 2
) INT;
END_TYPE

TYPE E_FilterStep :
(
    InService     := 0,
    Requested     := 10,
    DrainDown     := 20,
    AirScour      := 30,
    WaterWash     := 40,
    Settle        := 50,
    FilterToWaste := 60,
    Returning     := 70,
    Faulted       := 99
) INT;
END_TYPE

VAR_GLOBAL CONSTANT
    cScanTime_s   : REAL := 0.1;      // cyclic task period
    cDesignFlow   : REAL := 417.0;    // m3/h
    cNumFilters   : INT  := 4;
    cFilterArea   : REAL := 16.0;     // m2 per filter
    cMaxFiltRate  : REAL := 9.0;      // m/h
    cCWArea       : REAL := 150.0;    // m2
    cCWCTLevel    : REAL := 2.8;      // m, minimum level for CT target
    cBWPermitLvl  : REAL := 3.4;      // m, level required to start a backwash
    cPi           : REAL := 3.14159265;
END_VAR

VAR_GLOBAL
    rTimeScale    : REAL := 1.0;      // plant seconds per real second
    rDt_s         : REAL;             // plant seconds per scan
END_VAR
```

Enumeration qualification (`E_Mode.Auto` versus `Auto`) and implicit conversions differ between PLC platforms. Adjust to the target runtime.

---

### Implementation: Utility Blocks

#### Simulated-Time Timer, Lag, and Transport Delay

```iecst
FUNCTION_BLOCK FB_SimTimer
VAR_INPUT
    bIn    : BOOL;
    rPT_s  : REAL;
    rDt_s  : REAL;
END_VAR
VAR_OUTPUT
    bQ     : BOOL;
    rET_s  : REAL;
END_VAR

IF bIn THEN
    rET_s := rET_s + rDt_s;
ELSE
    rET_s := 0.0;
END_IF
bQ := bIn AND (rET_s >= rPT_s);
END_FUNCTION_BLOCK


FUNCTION_BLOCK FB_Lag
VAR_INPUT
    rIn    : REAL;
    rK     : REAL := 1.0;
    rTau_s : REAL := 10.0;
    rDt_s  : REAL;
    bInit  : BOOL;       // TRUE forces the output to rInit
    rInit  : REAL;
END_VAR
VAR_OUTPUT
    rOut   : REAL;
END_VAR

IF bInit THEN
    rOut := rInit;
ELSIF rTau_s <= 0.0 THEN
    rOut := rK * rIn;
ELSE
    rOut := rOut + (rDt_s / (rTau_s + rDt_s)) * (rK * rIn - rOut);
END_IF
END_FUNCTION_BLOCK


FUNCTION_BLOCK FB_TransportDelay
VAR_INPUT
    rIn      : REAL;
    rDelay_s : REAL;
    rDt_s    : REAL;
END_VAR
VAR_OUTPUT
    rOut     : REAL;
END_VAR
VAR
    aBuf     : ARRAY[0..299] OF REAL;
    nHead    : INT := 0;
    bInit    : BOOL := TRUE;
    nDelay   : INT;
    nRead    : INT;
    i        : INT;
END_VAR

IF bInit THEN
    FOR i := 0 TO 299 DO
        aBuf[i] := rIn;
    END_FOR
    bInit := FALSE;
END_IF

IF rDt_s > 0.0 THEN
    nDelay := LIMIT(0, REAL_TO_INT(rDelay_s / rDt_s), 299);
ELSE
    nDelay := 0;
END_IF

aBuf[nHead] := rIn;
nRead := nHead - nDelay;
IF nRead < 0 THEN
    nRead := nRead + 300;
END_IF
rOut  := aBuf[nRead];
nHead := (nHead + 1) MOD 300;
END_FUNCTION_BLOCK
```

The maximum delay of the transport block is 299 samples. At a 0.1 s plant step that is about 30 s, and it grows with the time scale. Delay length in samples changes if the time scale changes during a run.

#### Analog Input Conditioning

```iecst
FUNCTION_BLOCK FB_AnalogIn
VAR_INPUT
    nRaw      : INT;
    rEngLo    : REAL;
    rEngHi    : REAL;
    nRawLo    : INT  := 0;          // 4 mA
    nRawHi    : INT  := 27648;      // 20 mA
    nFaultLo  : INT  := -1382;      // about 3.6 mA, wire break or under-range
    nFaultHi  : INT  := 29030;      // about 20.8 mA, over-range
    rFilter_s : REAL := 1.0;
    rDt_s     : REAL;
END_VAR
VAR_OUTPUT
    rPV       : REAL;
    bBad      : BOOL;
END_VAR
VAR
    rInst     : REAL;
    bFirst    : BOOL := TRUE;
END_VAR

bBad := (nRaw < nFaultLo) OR (nRaw > nFaultHi);

IF NOT bBad THEN
    rInst := rEngLo + (INT_TO_REAL(nRaw - nRawLo) / INT_TO_REAL(nRawHi - nRawLo)) * (rEngHi - rEngLo);
    IF bFirst THEN
        rPV    := rInst;
        bFirst := FALSE;
    ELSE
        rPV := rPV + (rDt_s / (rFilter_s + rDt_s)) * (rInst - rPV);
    END_IF
END_IF
// On a bad signal the last good value is held; consumers must check bBad.
END_FUNCTION_BLOCK
```

#### PID Controller

```iecst
FUNCTION_BLOCK FB_PID
VAR_INPUT
    rSP      : REAL;
    rPV      : REAL;
    rKp      : REAL := 1.0;
    rTi_s    : REAL := 60.0;      // 0 disables integral action
    rTd_s    : REAL := 0.0;
    rTf_s    : REAL := 5.0;       // derivative filter time constant (on PV)
    rOutMin  : REAL := 0.0;
    rOutMax  : REAL := 100.0;
    bDirect  : BOOL := FALSE;     // TRUE: output rises when PV rises
    bManual  : BOOL;
    rManOut  : REAL;
    bTrack   : BOOL;              // forces output to rManOut (bad PV, interlock, not running)
    rDt_s    : REAL;
END_VAR
VAR_OUTPUT
    rOut     : REAL;
    rErr     : REAL;
    bSatHi   : BOOL;
    bSatLo   : BOOL;
END_VAR
VAR
    rI       : REAL;
    rP       : REAL;
    rD       : REAL;
    rPVf     : REAL;
    rPVfPrev : REAL;
    rIinc    : REAL;
    rUnsat   : REAL;
    rSign    : REAL;
    bFirst   : BOOL := TRUE;
END_VAR

IF rDt_s <= 0.0 THEN
    RETURN;
END_IF

IF bDirect THEN rSign := 1.0; ELSE rSign := -1.0; END_IF
rErr := rSign * (rPV - rSP);

IF bFirst THEN
    rPVf     := rPV;
    rPVfPrev := rPV;
    bFirst   := FALSE;
END_IF

// Filtered derivative acts on the measurement only (no kick on setpoint change)
rPVf     := rPVf + (rDt_s / (rTf_s + rDt_s)) * (rPV - rPVf);
rD       := rKp * rTd_s * rSign * (rPVf - rPVfPrev) / rDt_s;
rPVfPrev := rPVf;
rP       := rKp * rErr;

IF bManual OR bTrack THEN
    rOut := LIMIT(rOutMin, rManOut, rOutMax);
    rI   := rOut - rP;               // bumpless transfer: P + I equals the current output
ELSE
    IF rTi_s > 0.0 THEN
        rIinc := rKp * rErr * rDt_s / rTi_s;
    ELSE
        rIinc := 0.0;
    END_IF
    rUnsat := rP + rI + rIinc + rD;
    // Conditional integration (anti-windup): freeze the integrator while saturated in the same direction
    IF NOT (((rUnsat > rOutMax) AND (rIinc > 0.0)) OR ((rUnsat < rOutMin) AND (rIinc < 0.0))) THEN
        rI := rI + rIinc;
    END_IF
    rOut := LIMIT(rOutMin, rP + rI + rD, rOutMax);
END_IF

bSatHi := rOut >= rOutMax;
bSatLo := rOut <= rOutMin;
END_FUNCTION_BLOCK
```

With `rTi_s = 0` the integrator acts as a manual-reset bias set during tracking, so the block behaves as P-only with bumpless start.

**Key Points**

- Direction convention: **flow control and reservoir-level control are reverse acting** (output rises as PV falls), **clearwell-level control of the high-lift pumps is direct acting**, and chemical trim loops are reverse acting.
- Always drive `bTrack` when the PV is bad, the equipment is not running, or an interlock holds the output. This prevents windup and gives bumpless starts.

#### Pump Control Module

```iecst
FUNCTION_BLOCK FB_Pump
VAR_INPUT
    eMode        : E_Mode;
    bAutoRun     : BOOL;          // from duty/standby logic
    rAutoSpeed   : REAL;          // percent, from the controller
    bManRun      : BOOL;
    rManSpeed    : REAL;
    bPermissive  : BOOL;          // process interlocks (TRUE = permitted to run)
    bRunFB       : BOOL;
    bDriveFault  : BOOL;
    bReset       : BOOL;
    rMinSpeed    : REAL := 30.0;
    rMaxSpeed    : REAL := 100.0;
    rFeedback_s  : REAL := 10.0;  // allowed time without run feedback
    rDt_s        : REAL;
END_VAR
VAR_OUTPUT
    bRunCmd      : BOOL;
    rSpeedCmd    : REAL;
    bAvailable   : BOOL;
    bTripped     : BOOL;
    bFeedbackFail: BOOL;
END_VAR
VAR
    rTmr         : REAL;
    bWantRun     : BOOL;
    rSpd         : REAL;
END_VAR

IF eMode = E_Mode.Auto THEN
    bWantRun := bAutoRun;  rSpd := rAutoSpeed;
ELSIF eMode = E_Mode.Manual THEN
    bWantRun := bManRun;   rSpd := rManSpeed;
ELSE
    bWantRun := FALSE;     rSpd := 0.0;
END_IF

// Latched trip on drive fault or run-feedback mismatch
IF bDriveFault THEN
    bTripped := TRUE;
END_IF

IF bRunCmd AND NOT bRunFB THEN
    rTmr := rTmr + rDt_s;
ELSE
    rTmr := 0.0;
END_IF
IF rTmr >= rFeedback_s THEN
    bTripped      := TRUE;
    bFeedbackFail := TRUE;
END_IF

IF bReset AND NOT bDriveFault THEN
    bTripped      := FALSE;
    bFeedbackFail := FALSE;
    rTmr          := 0.0;
END_IF

bRunCmd := bWantRun AND bPermissive AND NOT bTripped;

IF bRunCmd THEN
    rSpeedCmd := LIMIT(rMinSpeed, rSpd, rMaxSpeed);
ELSE
    rSpeedCmd := 0.0;
END_IF

bAvailable := (eMode = E_Mode.Auto) AND NOT bTripped;
END_FUNCTION_BLOCK
```

Loss of a process permissive stops the pump without latching a trip. Hardware faults and feedback mismatch latch a trip that needs an explicit reset.

#### Duty/Standby Alternation

```iecst
FUNCTION_BLOCK FB_DutyStandby2
VAR_INPUT
    bDemand  : BOOL;
    bAvail1  : BOOL;
    bAvail2  : BOOL;
    rHours1  : REAL;
    rHours2  : REAL;
END_VAR
VAR_OUTPUT
    bCmd1    : BOOL;
    bCmd2    : BOOL;
    nLead    : INT := 1;
    bNoPump  : BOOL;
END_VAR
VAR
    rtDemand : R_TRIG;
END_VAR

rtDemand(CLK := bDemand);

// Select the lead pump at each new demand: the available pump with fewer run hours
IF rtDemand.Q THEN
    IF bAvail1 AND bAvail2 THEN
        IF rHours1 <= rHours2 THEN nLead := 1; ELSE nLead := 2; END_IF
    ELSIF bAvail1 THEN
        nLead := 1;
    ELSIF bAvail2 THEN
        nLead := 2;
    END_IF
END_IF

// Automatic fail-over while running
IF bDemand THEN
    IF (nLead = 1) AND NOT bAvail1 AND bAvail2 THEN
        nLead := 2;
    ELSIF (nLead = 2) AND NOT bAvail2 AND bAvail1 THEN
        nLead := 1;
    END_IF
END_IF

bCmd1   := bDemand AND (nLead = 1) AND bAvail1;
bCmd2   := bDemand AND (nLead = 2) AND bAvail2;
bNoPump := bDemand AND NOT bAvail1 AND NOT bAvail2;
END_FUNCTION_BLOCK
```

#### Flow-Paced Chemical Dosing

```iecst
FUNCTION_BLOCK FB_ChemDose
VAR_INPUT
    rPlantFlow_m3h  : REAL;
    rDoseSP_mgL     : REAL;
    rTrim_pct       : REAL;       // feedback trim, typically -30 to +30
    rStock_gL       : REAL;
    rPumpMax_Lh     : REAL;
    rMinFlow_m3h    : REAL;       // no-flow, no-dose threshold
    bPermissive     : BOOL;       // day-tank level, flow proven, mixer running
END_VAR
VAR_OUTPUT
    rPumpCmd_pct    : REAL;
    rDoseActual_mgL : REAL;
    bDosing         : BOOL;
    bSaturated      : BOOL;
END_VAR
VAR
    rQchem_Lh       : REAL;
END_VAR

bDosing := bPermissive AND (rPlantFlow_m3h >= rMinFlow_m3h)
           AND (rStock_gL > 0.0) AND (rPumpMax_Lh > 0.0);

IF bDosing THEN
    rDoseActual_mgL := MAX(0.0, rDoseSP_mgL * (1.0 + rTrim_pct / 100.0));
    rQchem_Lh       := rDoseActual_mgL * rPlantFlow_m3h / rStock_gL;
    rPumpCmd_pct    := LIMIT(0.0, 100.0 * rQchem_Lh / rPumpMax_Lh, 100.0);
ELSE
    rDoseActual_mgL := 0.0;
    rPumpCmd_pct    := 0.0;
END_IF
bSaturated := bDosing AND (rPumpCmd_pct >= 100.0);
END_FUNCTION_BLOCK
```

**Key Points**

- **No-flow, no-dose** is the most important chemical interlock. Dosing without forward flow produces a slug of concentrated chemical that is later swept into the process.
- When the analyzer fails, the trim loop tracks zero and dosing falls back to the flow-paced base dose, so the plant keeps operating on feedforward alone.

---

### Implementation: Plant Model Blocks

#### Pump, Valve, and Storage Models

```iecst
FUNCTION_BLOCK FB_SimPump
VAR_INPUT
    bRunCmd      : BOOL;
    rSpeed_pct   : REAL;
    rQmax_m3h    : REAL := 600.0;
    rTau_s       : REAL := 5.0;
    bInjectFault : BOOL;            // fault-injection hook
    rDt_s        : REAL;
END_VAR
VAR_OUTPUT
    bRunFB       : BOOL;
    bFault       : BOOL;
    rQ_m3h       : REAL;
END_VAR
VAR
    fbLag        : FB_Lag;
    rStartTmr    : REAL;
END_VAR

bFault := bInjectFault;
IF bRunCmd AND NOT bFault THEN
    rStartTmr := rStartTmr + rDt_s;
    bRunFB    := rStartTmr >= 2.0;       // contactor pull-in delay
ELSE
    rStartTmr := 0.0;
    bRunFB    := FALSE;
END_IF

// Flow proportional to speed (affinity); system curve interaction is neglected
fbLag(rIn := SEL(bRunFB, 0.0, rQmax_m3h * rSpeed_pct / 100.0), rTau_s := rTau_s, rDt_s := rDt_s);
rQ_m3h := fbLag.rOut;
END_FUNCTION_BLOCK


FUNCTION_BLOCK FB_SimValve
VAR_INPUT
    bOpenCmd  : BOOL;
    rStroke_s : REAL := 15.0;
    bStuck    : BOOL;               // fault injection: valve does not move
    rDt_s     : REAL;
END_VAR
VAR_OUTPUT
    rPos_pct  : REAL;
    bZSO      : BOOL;
    bZSC      : BOOL := TRUE;
END_VAR
VAR
    rStep     : REAL;
END_VAR

rStep := 100.0 * rDt_s / MAX(rStroke_s, 0.001);
IF NOT bStuck THEN
    IF bOpenCmd THEN
        rPos_pct := MIN(100.0, rPos_pct + rStep);
    ELSE
        rPos_pct := MAX(0.0, rPos_pct - rStep);
    END_IF
END_IF
bZSO := rPos_pct >= 99.9;
bZSC := rPos_pct <= 0.1;
END_FUNCTION_BLOCK


FUNCTION F_InPos : BOOL
VAR_INPUT
    bCmd : BOOL;
    bZSO : BOOL;
    bZSC : BOOL;
END_VAR
F_InPos := (bCmd AND bZSO) OR (NOT bCmd AND bZSC);
END_FUNCTION


FUNCTION_BLOCK FB_SimStorage
VAR_INPUT
    rQin_m3h      : REAL;
    rQout_m3h     : REAL;             // requested outflow
    rCin_mgL      : REAL;             // inflow disinfectant concentration
    rK_perh       : REAL := 0.2;
    rArea_m2      : REAL := 150.0;
    rVmin_m3      : REAL := 5.0;      // outflow limited to inflow at or below this volume
    rVmax_m3      : REAL := 600.0;    // volume above this overflows
    rDt_s         : REAL;
END_VAR
VAR_OUTPUT
    rVol_m3       : REAL := 450.0;
    rLevel_m      : REAL;
    rCl_mgL       : REAL := 0.8;
    rQout_act_m3h : REAL;
    rOverflow_m3h : REAL;
END_VAR
VAR
    rDtH          : REAL;
END_VAR

rDtH := rDt_s / 3600.0;

IF rVol_m3 <= rVmin_m3 THEN
    rQout_act_m3h := MIN(rQout_m3h, rQin_m3h);
ELSE
    rQout_act_m3h := rQout_m3h;
END_IF

// V dC/dt = Qin (Cin - C) - k V C
IF rVol_m3 > rVmin_m3 THEN
    rCl_mgL := rCl_mgL + rDtH * (rQin_m3h * (rCin_mgL - rCl_mgL) / rVol_m3 - rK_perh * rCl_mgL);
    rCl_mgL := MAX(0.0, rCl_mgL);
END_IF

// dV/dt = Qin - Qout
rVol_m3       := rVol_m3 + rDtH * (rQin_m3h - rQout_act_m3h);
rOverflow_m3h := 0.0;
IF rVol_m3 > rVmax_m3 THEN
    rOverflow_m3h := (rVol_m3 - rVmax_m3) / rDtH;
    rVol_m3       := rVmax_m3;
END_IF
rVol_m3  := MAX(0.0, rVol_m3);
rLevel_m := rVol_m3 / rArea_m2;
END_FUNCTION_BLOCK
```

The same storage block serves the clearwell (decay 0.2 1/h, 150 m²) and the distribution reservoir (smaller decay, 400 m²) by changing parameters.

#### Filter Model

```iecst
FUNCTION_BLOCK FB_SimFilter
VAR_INPUT
    bInService   : BOOL;           // inlet and outlet open, flow to clearwell
    bFTW         : BOOL;           // inlet open, flow to waste
    bWash        : BOOL;           // air scour or water wash active
    rQ_m3h       : REAL;           // flow through this filter
    rTin_NTU     : REAL;           // settled water turbidity
    rArea_m2     : REAL := 16.0;
    rKc_perNTU   : REAL := 0.0047;
    rH0Coef_m    : REAL := 0.04;   // clean-bed headloss per (m/h)
    rTauWash_s   : REAL := 120.0;
    rEta         : REAL := 0.985;  // particle removal fraction
    rSpike_NTU   : REAL := 0.4;    // post-backwash ripening spike
    rTauRipen_s  : REAL := 600.0;
    rBreakRun_h  : REAL := 60.0;
    rBreakSlope  : REAL := 0.01;   // NTU per hour beyond rBreakRun_h
    rDt_s        : REAL;
END_VAR
VAR_OUTPUT
    rHeadloss_m  : REAL;
    rTout_NTU    : REAL := 0.05;
    rRun_h       : REAL;
    rRate_mh     : REAL;
END_VAR
VAR
    rHc          : REAL;           // accumulated clogging headloss, m
    rSinceBW_s   : REAL := 1.0E6;
    rDtH         : REAL;
    rBreak       : REAL;
    rRipen       : REAL;
END_VAR

rDtH     := rDt_s / 3600.0;
rRate_mh := 0.0;

IF bWash THEN
    rHc        := rHc * rTauWash_s / (rTauWash_s + rDt_s);   // clogging headloss decays during wash
    rRun_h     := 0.0;
    rSinceBW_s := 0.0;
ELSIF bInService OR bFTW THEN
    rRate_mh   := rQ_m3h / rArea_m2;
    rSinceBW_s := rSinceBW_s + rDt_s;
    rHc        := rHc + rDtH * rKc_perNTU * rRate_mh * rTin_NTU;
    IF bInService THEN
        rRun_h := rRun_h + rDtH;
    END_IF
    rBreak    := rBreakSlope * MAX(0.0, rRun_h - rBreakRun_h);
    rRipen    := rSpike_NTU * EXP(-rSinceBW_s / rTauRipen_s);
    rTout_NTU := rTin_NTU * (1.0 - rEta) + rBreak + rRipen;
END_IF

IF rRate_mh > 0.0 THEN
    rHeadloss_m := rH0Coef_m * rRate_mh + rHc;
ELSE
    rHeadloss_m := 0.0;      // a differential-pressure cell reads about zero with no flow
END_IF
END_FUNCTION_BLOCK
```

The ripening spike and breakthrough terms are qualitative surrogates [Inference]. Their purpose is to give the controller realistic reasons to apply filter-to-waste and turbidity-triggered backwash.

---

### Implementation: Filter Backwash Sequencer

Each filter runs its own sequence. A line-level arbiter allows only one filter at a time to leave service.

```mermaid
stateDiagram-v2
    [*] --> InService
    InService --> Requested : Trigger (headloss, run time, turbidity, manual)
    Requested --> DrainDown : Grant from arbiter
    DrainDown --> AirScour : Timer and valves in position
    AirScour --> WaterWash : Timer
    WaterWash --> Settle : Timer
    Settle --> FilterToWaste : Timer
    FilterToWaste --> Returning : Timer
    Returning --> InService : Valves in position
    DrainDown --> Faulted : Valve position timeout
    AirScour --> Faulted : Valve position timeout
    WaterWash --> Faulted : Valve position timeout
    Faulted --> Settle : Reset
```

```iecst
FUNCTION_BLOCK FB_FilterSeq
VAR_INPUT
    bEnable       : BOOL;
    bManualBWReq  : BOOL;
    bGrant        : BOOL;      // one-scan pulse from the arbiter
    bValvesInPos  : BOOL;      // aggregated valve position feedback
    bReset        : BOOL;
    rHeadloss_m   : REAL;
    rRun_h        : REAL;
    rTout_NTU     : REAL;
    rHLMax_m      : REAL := 2.5;
    rRunMax_h     : REAL := 48.0;
    rTurbMax_NTU  : REAL := 0.3;
    rTurbDelay_s  : REAL := 600.0;
    rDrain_s      : REAL := 300.0;
    rAir_s        : REAL := 180.0;
    rWash_s       : REAL := 420.0;
    rSettle_s     : REAL := 120.0;
    rFTW_s        : REAL := 900.0;
    rValveTO_s    : REAL := 60.0;
    rDt_s         : REAL;
END_VAR
VAR_OUTPUT
    eStep         : E_FilterStep := E_FilterStep.InService;
    bRequest      : BOOL;
    bInletOpen    : BOOL;
    bOutletOpen   : BOOL;
    bBWWaterOpen  : BOOL;
    bWasteOpen    : BOOL;
    bFTWOpen      : BOOL;
    bBlower       : BOOL;
    bBWPump       : BOOL;
    bFault        : BOOL;
    bInService    : BOOL;
    bWash         : BOOL;
    bFTW          : BOOL;
END_VAR
VAR
    ePrev         : E_FilterStep := E_FilterStep.Faulted;   // forces a step-timer reset on the first scan
    rStepTime_s   : REAL;
    tmrTurb       : FB_SimTimer;
    bTrig         : BOOL;
END_VAR

// Step timer restarts on every step change
IF eStep <> ePrev THEN
    rStepTime_s := 0.0;
    ePrev       := eStep;
ELSE
    rStepTime_s := rStepTime_s + rDt_s;
END_IF

tmrTurb(bIn := (eStep = E_FilterStep.InService) AND (rTout_NTU > rTurbMax_NTU),
        rPT_s := rTurbDelay_s, rDt_s := rDt_s);

// Safe defaults every scan: everything closed or off
bInletOpen := FALSE;  bOutletOpen := FALSE;  bBWWaterOpen := FALSE;
bWasteOpen := FALSE;  bFTWOpen    := FALSE;  bBlower      := FALSE;
bBWPump    := FALSE;  bFault      := FALSE;

// Valve position supervision
IF (eStep <> E_FilterStep.InService) AND (eStep <> E_FilterStep.Requested)
   AND (eStep <> E_FilterStep.Faulted) AND NOT bValvesInPos AND (rStepTime_s > rValveTO_s) THEN
    eStep := E_FilterStep.Faulted;
END_IF

CASE eStep OF

    E_FilterStep.InService:
        bInletOpen  := TRUE;
        bOutletOpen := TRUE;
        bTrig := bManualBWReq OR (rHeadloss_m >= rHLMax_m) OR (rRun_h >= rRunMax_h) OR tmrTurb.bQ;
        IF bTrig AND bEnable THEN
            bRequest := TRUE;
            eStep    := E_FilterStep.Requested;
        END_IF

    E_FilterStep.Requested:
        bInletOpen  := TRUE;
        bOutletOpen := TRUE;
        bRequest    := TRUE;
        IF bGrant THEN
            bRequest := FALSE;
            eStep    := E_FilterStep.DrainDown;
        END_IF

    E_FilterStep.DrainDown:           // inlet closed, outlet open: water level falls toward the media
        bOutletOpen := TRUE;
        IF (rStepTime_s >= rDrain_s) AND bValvesInPos THEN
            eStep := E_FilterStep.AirScour;
        END_IF

    E_FilterStep.AirScour:
        bWasteOpen := TRUE;
        bBlower    := TRUE;
        IF (rStepTime_s >= rAir_s) AND bValvesInPos THEN
            eStep := E_FilterStep.WaterWash;
        END_IF

    E_FilterStep.WaterWash:
        bWasteOpen   := TRUE;
        bBWWaterOpen := TRUE;
        bBWPump      := TRUE;
        IF (rStepTime_s >= rWash_s) AND bValvesInPos THEN
            eStep := E_FilterStep.Settle;
        END_IF

    E_FilterStep.Settle:              // all closed, media restratifies
        IF rStepTime_s >= rSettle_s THEN
            eStep := E_FilterStep.FilterToWaste;
        END_IF

    E_FilterStep.FilterToWaste:       // ripening water goes to waste
        bInletOpen := TRUE;
        bFTWOpen   := TRUE;
        IF (rStepTime_s >= rFTW_s) AND bValvesInPos THEN
            eStep := E_FilterStep.Returning;
        END_IF

    E_FilterStep.Returning:
        bInletOpen  := TRUE;
        bOutletOpen := TRUE;
        IF (rStepTime_s >= 10.0) AND bValvesInPos THEN
            eStep := E_FilterStep.InService;
        END_IF

    E_FilterStep.Faulted:
        bFault := TRUE;
        IF bReset THEN
            eStep := E_FilterStep.Settle;
        END_IF
END_CASE

bInService := (eStep = E_FilterStep.InService) OR (eStep = E_FilterStep.Requested);
bWash      := (eStep = E_FilterStep.AirScour) OR (eStep = E_FilterStep.WaterWash);
bFTW       := (eStep = E_FilterStep.FilterToWaste);
END_FUNCTION_BLOCK
```

Variations such as simultaneous low-rate air and water, or a surface-wash step, are plant specific and change the step list.

#### Backwash Arbitration (Line Level)

```iecst
// Executes each scan before the filter sequence blocks
nBusy := 0;
nSvc  := 0;
FOR i := 1 TO 4 DO
    IF (aSeq[i].eStep <> E_FilterStep.InService) AND (aSeq[i].eStep <> E_FilterStep.Requested) THEN
        nBusy := nBusy + 1;                       // filter is washing, draining, returning or faulted
    END_IF
    IF aSeq[i].bInService THEN
        nSvc := nSvc + 1;
    END_IF
END_FOR

// Minimum filters that must remain in service at the current plant flow (TRUNC returns an integer type)
nMin := TRUNC(rQsp / (cFilterArea * cMaxFiltRate)) + 1;

bPermit := (nBusy = 0)
           AND ((nSvc - 1) >= nMin)
           AND (aiCWLevel.rPV >= cBWPermitLvl)
           AND bPlantRunning
           AND NOT bBWInhibit;

nPick := 0;
IF bPermit THEN
    FOR k := 1 TO 4 DO
        i := ((nLast - 1 + k) MOD 4) + 1;         // round-robin starting after the last granted filter
        IF (nPick = 0) AND aSeq[i].bRequest THEN
            nPick := i;
        END_IF
    END_FOR
END_IF

FOR i := 1 TO 4 DO
    aGrant[i] := (i = nPick);
END_FOR
IF nPick > 0 THEN
    nLast := nPick;
END_IF
```

The grant lasts one scan. The requesting filter leaves `Requested` immediately, which makes `nBusy` non-zero on the next scan and blocks any second grant.

---

### Implementation: Analog Alarms

```iecst
FUNCTION_BLOCK FB_AnalogAlarm
VAR_INPUT
    rPV         : REAL;
    rLimit      : REAL;
    rDeadband   : REAL;
    bHighType   : BOOL;
    rOnDelay_s  : REAL;
    bEnable     : BOOL := TRUE;     // FALSE when shelved, out of service, or PV bad
    bAck        : BOOL;
    rDt_s       : REAL;
END_VAR
VAR_OUTPUT
    bActive     : BOOL;
    bUnack      : BOOL;
END_VAR
VAR
    rTmr        : REAL;
    bRaise      : BOOL;
    bClear      : BOOL;
END_VAR

IF bHighType THEN
    bRaise := rPV > rLimit;
    bClear := rPV < (rLimit - rDeadband);
ELSE
    bRaise := rPV < rLimit;
    bClear := rPV > (rLimit + rDeadband);
END_IF

IF NOT bActive THEN
    IF bRaise AND bEnable THEN
        rTmr := rTmr + rDt_s;
        IF rTmr >= rOnDelay_s THEN
            bActive := TRUE;
            bUnack  := TRUE;
            rTmr    := 0.0;
        END_IF
    ELSE
        rTmr := 0.0;
    END_IF
ELSIF bClear OR NOT bEnable THEN
    bActive := FALSE;
    rTmr    := 0.0;
END_IF

IF bAck THEN
    bUnack := FALSE;
END_IF
END_FUNCTION_BLOCK
```

#### Alarm List (Design Values)

Priorities follow a consequence-based rationalization in the spirit of ISA-18.2 (the alarm management standard for process industries, which defines a lifecycle of philosophy, rationalization, design, and monitoring). Limits shown are project values.

| Tag | Condition | Limit | Delay | Priority | Action |
| --- | --- | --- | --- | --- | --- |
| LIT-501 | High-high | 3.9 m | 5 s | Critical | Stop raw flow (overflow protection) |
| LIT-501 | High | 3.7 m | 30 s | Minor | Advisory |
| LIT-501 | Low | 3.0 m | 30 s | Minor | Block backwash, advisory |
| LIT-501 | Low-low (CT margin) | 2.8 m | 30 s | Major | CT compliance alarm |
| LIT-501 | Pump protection | 1.0 m | 5 s | Critical | Trip high-lift pumps |
| AIT-501 | Low | 0.6 mg/L | 120 s | Minor | Advisory |
| AIT-501 | Low-low | 0.3 mg/L | 60 s | Major | Escalate, consider production hold |
| AIT-501 | High-high | 3.0 mg/L | 30 s | Major | Stop hypochlorite dosing |
| AIT-401 to 404 | High | 0.15 NTU | 60 s | Minor | Advisory |
| AIT-401 to 404 | High-high | 0.30 NTU | 600 s | Major | Backwash request |
| AIT-401 to 404 | Excessive | 1.0 NTU | 30 s | Critical | Remove filter from service |
| AIT-502 | High / low | 8.5 / 6.5 | 120 s | Major | Stop pH reagent dosing if high |
| DPT-30x | High | 2.5 m | 60 s | Minor | Backwash request |
| DPT-30x | High-high | 3.2 m | 60 s | Major | Escalate, filter fault check |
| Day tank | Low-low switch | n/a | 5 s | Major | Stop that dosing pump |
| Pump | Fail to start | n/a | 10 s | Major | Fail over to standby |
| FIT-101 vs FIT-501 | Mismatch above 10% | 10% | 600 s | Advisory | Instrument or leak check |
| Any AI | Bad signal | n/a | 5 s | Minor | Hold last value, trim tracks |

Regulatory values (for example minimum disinfectant residual, maximum disinfectant level, and turbidity performance limits) vary by jurisdiction and source type. Confirm the current applicable regulation before using any limit for a real plant [Unverified: the values above are exercise values].

---

### Implementation: Main Control Program

The scan order is: condition inputs, evaluate permissives and safety, compute production setpoint, run loops and pumps, run dosing, run sequences, write outputs, then run the simulation.

```iecst
PROGRAM PRG_Main
VAR
    aiRawFlow, aiRawTurb, aiRawPH, aiSetTurb : FB_AnalogIn;
    aiCWLevel, aiCl2, aiFinalPH, aiHLPFlow   : FB_AnalogIn;
    aiResLevel                               : FB_AnalogIn;
    aiFiltTurb  : ARRAY[1..4] OF FB_AnalogIn;
    aiFiltDP    : ARRAY[1..4] OF FB_AnalogIn;
    pidRes, pidFlow, pidCW, pidCl2, pidPH : FB_PID;
    pumpRaw1, pumpRaw2, pumpHLP1, pumpHLP2 : FB_Pump;
    dsRaw, dsHLP    : FB_DutyStandby2;
    dosCoag, dosCl2, dosPH : FB_ChemDose;
    aSeq        : ARRAY[1..4] OF FB_FilterSeq;
    aGrant      : ARRAY[1..4] OF BOOL;
    tmrFlowProven : FB_SimTimer;
    // setpoints, run hours, counters, flags (declarations abbreviated)
    rQsp, rQspTarget, rQcap, rStep : REAL;
    nSvc, nBusy, nPick, nLast, i, k : INT;
    nMin : DINT;
END_VAR

rDt_s := cScanTime_s * rTimeScale;

// ---- 1. Input conditioning ----
aiCWLevel (nRaw := GVL_IO.I_LIT501, rEngLo := 0.0, rEngHi := 5.0,   rDt_s := rDt_s);
aiRawFlow (nRaw := GVL_IO.I_FIT101, rEngLo := 0.0, rEngHi := 600.0, rDt_s := rDt_s);
aiRawTurb (nRaw := GVL_IO.I_AIT201, rEngLo := 0.0, rEngHi := 500.0, rFilter_s := 30.0, rDt_s := rDt_s);
aiCl2     (nRaw := GVL_IO.I_AIT501, rEngLo := 0.0, rEngHi := 5.0,   rFilter_s := 20.0, rDt_s := rDt_s);
aiResLevel(nRaw := GVL_IO.I_LIT601, rEngLo := 0.0, rEngHi := 8.0,   rDt_s := rDt_s);
// ... remaining channels follow the same pattern

// ---- 2. Permissives ----
tmrFlowProven(bIn := aiRawFlow.rPV >= 0.2 * cDesignFlow, rPT_s := 10.0, rDt_s := rDt_s);
bFlowProven := tmrFlowProven.bQ;
bRawPermissive := GVL_IO.I_ESTOP_OK AND bIntakeLevelOK AND NOT bCWHighHigh;

// ---- 3. Production setpoint: reservoir level -> plant flow (percent of design) ----
pidRes(rSP := rResLevelSP_m, rPV := aiResLevel.rPV,
       rKp := 40.0, rTi_s := 1800.0, rOutMin := 40.0, rOutMax := 110.0,
       bDirect := FALSE,
       bManual := bResManual, rManOut := rResManOut,
       bTrack := aiResLevel.bBad,           // PV bad: hold the last output
       rDt_s := rDt_s);

// Capacity clamp: filters that remain in service limit the allowable flow
rQcap       := INT_TO_REAL(nSvc) * cFilterArea * cMaxFiltRate;
rQspTarget  := MIN(pidRes.rOut * cDesignFlow / 100.0, rQcap);

// Setpoint slew limit, rRamp_pct_per_min = 10.0
rStep := rRamp_pct_per_min / 100.0 * cDesignFlow / 60.0 * rDt_s;
rQsp  := rQsp + LIMIT(-rStep, rQspTarget - rQsp, rStep);

// ---- 4. Raw water pumps: flow loop with duty/standby ----
dsRaw(bDemand := bPlantRunning AND (rQsp > 0.0),
      bAvail1 := pumpRaw1.bAvailable, bAvail2 := pumpRaw2.bAvailable,
      rHours1 := rRunHrs[1], rHours2 := rRunHrs[2]);

pidFlow(rSP := rQsp, rPV := aiRawFlow.rPV,
        rKp := 0.1, rTi_s := 10.0, rOutMin := 30.0, rOutMax := 100.0,
        bDirect := FALSE,
        bTrack := NOT (dsRaw.bCmd1 OR dsRaw.bCmd2) OR aiRawFlow.bBad,
        rManOut := 50.0,                    // preset start speed, bumpless handover to the loop
        rDt_s := rDt_s);

pumpRaw1(eMode := eModeRaw1, bAutoRun := dsRaw.bCmd1, rAutoSpeed := pidFlow.rOut,
         bPermissive := bRawPermissive, bRunFB := GVL_IO.I_P101A_RUN,
         bDriveFault := GVL_IO.I_P101A_FLT, bReset := bResetCmd, rDt_s := rDt_s);
GVL_IO.Q_P101A_RUN := pumpRaw1.bRunCmd;
GVL_IO.Q_P101A_SPD := REAL_TO_INT(pumpRaw1.rSpeedCmd * 276.48);   // 27648 counts per 100 %
// pumpRaw2, pumpHLP1, pumpHLP2 follow the same pattern

// ---- 5. Clearwell level -> high-lift speed (direct acting) ----
pidCW(rSP := 3.5, rPV := aiCWLevel.rPV,
      rKp := 20.0, rTi_s := 600.0, rOutMin := 30.0, rOutMax := 100.0,
      bDirect := TRUE,
      bTrack := NOT (dsHLP.bCmd1 OR dsHLP.bCmd2) OR aiCWLevel.bBad,
      rManOut := 60.0, rDt_s := rDt_s);

// ---- 6. Chemical dosing ----
rCoagDose_mgL := LIMIT(5.0, 10.0 + 0.4 * aiRawTurb.rPV, 60.0);    // feedforward from raw turbidity
dosCoag(rPlantFlow_m3h := aiRawFlow.rPV, rDoseSP_mgL := rCoagDose_mgL, rTrim_pct := 0.0,
        rStock_gL := 600.0, rPumpMax_Lh := 60.0, rMinFlow_m3h := 0.2 * cDesignFlow,
        bPermissive := bFlowProven AND bCoagTankOK);
GVL_IO.Q_SP201 := REAL_TO_INT(dosCoag.rPumpCmd_pct * 276.48);

pidCl2(rSP := rCl2SP_mgL, rPV := aiCl2.rPV,
       rKp := 20.0, rTi_s := 3600.0, rOutMin := -30.0, rOutMax := 30.0,
       bDirect := FALSE,
       bTrack := aiCl2.bBad OR NOT dosCl2.bDosing, rManOut := 0.0, rDt_s := rDt_s);
dosCl2(rPlantFlow_m3h := aiRawFlow.rPV, rDoseSP_mgL := rCl2BaseDose_mgL,    // 1.7 mg/L initial estimate
       rTrim_pct := pidCl2.rOut, rStock_gL := 120.0, rPumpMax_Lh := 20.0,
       rMinFlow_m3h := 0.2 * cDesignFlow,
       bPermissive := bFlowProven AND bHypoTankOK AND NOT bCl2HighHigh);
GVL_IO.Q_SP501 := REAL_TO_INT(dosCl2.rPumpCmd_pct * 276.48);

// ---- 7. CT supervision ----
IF GVL_Sim.rQHLP_m3h > 1.0 THEN
    rT10_min := rBF * GVL_Sim.rCWVol_m3 / (GVL_Sim.rQHLP_m3h / 60.0);
    rCT      := aiCl2.rPV * rT10_min;
END_IF
bCTLow := rCT < rCTReq;

// ---- 8. Filter sequences (arbitration code precedes this loop) ----
FOR i := 1 TO 4 DO
    aSeq[i](bEnable := bPlantRunning, bGrant := aGrant[i], bValvesInPos := bFiltValvesInPos[i],
            bReset := bResetCmd, rHeadloss_m := aiFiltDP[i].rPV, rRun_h := rFiltRun_h[i],
            rTout_NTU := aiFiltTurb[i].rPV, rDt_s := rDt_s);
END_FOR
```

Tuning values are starting points [Inference]. Check them against the model response, for example by step-testing the chlorine loop against its 67 minute time constant.

---

### Plant-Level Sequencing

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting : Start command and permissives OK
    Starting --> Running : Flow proven and dosing active
    Running --> Standby : Reservoir high-high, production hold
    Standby --> Starting : Reservoir below restart level
    Running --> Stopping : Stop command
    Stopping --> Stopped : Flow zero and dosing off
    Starting --> Faulted : Critical alarm or ESD
    Running --> Faulted : Critical alarm or ESD
    Faulted --> Stopped : Reset and conditions clear
```

| Phase | Sequence |
| --- | --- |
| Start permissives | Emergency stop healthy, clearwell above low limit, reservoir below restart level, at least $N_{min}$ filters available, chemical day tanks above low-low, at least one raw and one high-lift pump available |
| Start | Establish high-lift level control, confirm filters in service, start raw pump at preset speed, ramp flow setpoint at 10% of design per minute |
| Flow proven | Flow at or above 20% of design for 10 s enables coagulant, hypochlorite, and pH dosing |
| Running | Flow setpoint reached and dosing proven |
| Stop | Ramp flow down, dosing stops automatically under no-flow no-dose, stop raw pumps; high-lift pumps continue under level control |
| ESD | Dosing and raw pumps stop immediately, backwash sequences move to a safe state, high-lift pumps are protected only by their own low-level trip |

Starting dosing only after flow is proven and stopping it first when flow falls is the reverse of motion-line ordering, because the hazard here is chemical slugs rather than product accumulation.

---

### Interlocks

| Interlock | Condition | Result |
| --- | --- | --- |
| Raw pump permissive | Intake level OK, no ESD, no clearwell high-high | Pumps may run |
| No-flow no-dose | Plant flow below 20% of design or flow not proven | All dosing pumps stopped |
| Day tank empty | Low-low switch active | That dosing pump stopped, alarm |
| Chlorine overdose | Residual above 3.0 mg/L | Hypochlorite dosing stopped |
| pH out of band | Final pH above 8.5 | pH reagent dosing stopped |
| High-lift dry-run | Clearwell below 1.0 m | High-lift pumps tripped |
| Clearwell overflow | Level above 3.9 m | Raw flow stopped |
| Backwash permissive | One filter at a time, $N_{svc}-1 \ge N_{min}$, clearwell at or above 3.4 m | Backwash granted |
| Filter excessive turbidity | Effluent above 1.0 NTU | That filter removed from service |
| Valve position fault | Commanded position not reached within timeout | Filter sequence Faulted |

**Key Points**

- Interlocks that protect people or equipment from serious harm (chemical handling, electrical isolation, confined spaces, pressure systems) must be implemented with a risk-based safety function using appropriately rated hardware, not only in standard PLC logic.
- Alarm and interlock limits must account for the **response time** of the process. Chlorine residual responds over tens of minutes, so a 60 s alarm delay is a sensor-noise filter, not a protective delay.

---

### Fault Injection Layer

| Fault | Injection | Expected Behavior |
| --- | --- | --- |
| Pump drive fault | `bInjectFault` on a pump | Trip latch, fail-over to standby, alarm |
| Wire break on analyzer | Raw count set below the low fault threshold | PV held, bad-signal alarm, trim loop tracks, dosing falls back to base dose |
| Stuck valve | `bStuck` on a filter valve | Sequence Faulted after timeout, other filters continue, capacity clamp recalculates |
| Storm turbidity | Raw turbidity step | Coagulant dose rises, backwash frequency rises, effluent alarms possible |
| Coagulant day tank empty | Level switch forced | Coagulant dosing stops, alarm, turbidity degrades |
| Reservoir demand step | Demand profile override | Production setpoint follows within ramp limit |
| Sensor drift or freeze | Constant value or offset on an AI | Cross-checks (for example FIT-101 versus FIT-501) raise advisory |
| Power cycle | Warm restart | Dosing off until flow proven, filter sequences enter a safe state |

Simulation-only variables (injection bits, time scale, demand overrides) should be isolated in a dedicated global structure that the control program never reads.

---

### HMI and Trending

- **Overview screen:** treatment train with flow, level, turbidity, residual, pH, pump states, and active alarm count.
- **Filter screen:** four filter faceplates with step, headloss, run time, effluent turbidity, valve positions, and the arbiter's queue.
- **Dosing screen:** dose setpoint, actual dose, trim, pump percentage, day-tank status.
- **Disinfection screen:** residual, clearwell level, $T_{10}$, CT value against target, and low-CT indication.
- **Trends:** raw and settled turbidity, filter effluent turbidity, residual and setpoint, clearwell and reservoir level, headloss sawtooth per filter.
- **Faceplate conventions:** mode (Off, Manual, Auto), PV, SP, output, and quality indicator on every loop. Bad-quality values display with a distinct marker.
- **Simulation panel:** time scale, fault injection toggles, scenario selector, and a clear visual banner indicating simulation mode.

---

### Verification and Test Plan

#### Model Verification

| Check | Method | Acceptance |
| --- | --- | --- |
| Volume closure | Integrate inflow, outflow, overflow, and compare with volume change | Residual below 0.1% |
| Steady state | Hold constant inputs and compare residual with $C_{in}/(1+k\tau)$ | Within 1% |
| Step response | Step chlorine dose, measure 63% rise time | Within 5% of $\tau_{eff}$ |
| Time-scale invariance | Run at $\times 1$ and $\times 60$ and compare key trajectories | Within 2% |
| Numerical stability | Increase the time scale until the model degrades | Limit documented |

#### Control Verification

| ID | Scenario | Pass Criterion |
| --- | --- | --- |
| T1 | Nominal steady operation for 24 plant hours | Residual within ±0.1 mg/L of setpoint, effluent turbidity below 0.1 NTU |
| T2 | Diurnal demand following | Reservoir between 4.0 and 6.0 m, flow ramp no faster than 10% of design per minute |
| T3 | Duty raw pump fault | Fail-over, flow dip below 15% and recovered within 60 s, alarm raised |
| T4 | Both raw pumps unavailable | Dosing stops, plant stops cleanly, alarm raised |
| T5 | Storm turbidity step | Dose follows raw turbidity, filters request backwash, no instability |
| T6 | Coagulant tank empty | Dosing stopped within one scan, alarm raised |
| T7 | Chlorine analyzer failure | Trim tracks, base dose continues, no spurious low-residual alarm from the held value |
| T8 | All four filters request backwash together | Only one filter at a time, $N_{min}$ always maintained, permissive level respected |
| T9 | Filter valve fails to reach position | Filter Faulted within the timeout, capacity clamp reduces plant flow |
| T10 | Clearwell low level | CT alarm raised, backwash blocked |
| T11 | Zero demand | Production hold at minimum, reservoir does not overflow |
| T12 | Warm restart during Running | Dosing off until flow proven, no unsafe valve motion |
| T13 | Time scale $\times 1$ versus $\times 60$ | Equivalent results |
| T14 | HMI communications loss | Plant continues in last mode, setpoints unchanged |
| T15 | Chlorine overdose condition | Dosing stopped at the high-high limit |

---

### Example Run Trace

An illustrative plant-time log with a time scale of 60, including a backwash event, an analyzer failure, and a coagulant tank empty event.

**Output**

```plaintext
[00:00:00] START_CMD       Plant=Starting  Qsp=0 -> 417 m3/h (ramp 10 %/min)
[00:06:30] FLOW_PROVEN     FIT-101=86 m3/h  Dosing permissive=TRUE
[00:42:00] RUNNING         Qsp=417  Coag=20.9 L/h  NaOCl=5.9 L/h  Cl2=0.41 mg/L (rising)
[04:30:00] STEADY          Cl2=0.99 mg/L  Turb(AIT-40x)=0.05 NTU  CT=43 mg.min/L
[08:00:00] BW_REQUEST      F3  trigger=RUN_TIME (48.0 h)
[08:00:01] BW_GRANT        F3  (nSvc=4, nMin=3, LIT-501=3.62 m)
[08:00:01] F3 DRAIN_DOWN   Qsp capped at 3 x 16 x 9 = 432 m3/h (not binding)
[08:05:01] F3 AIR_SCOUR    blower on
[08:08:01] F3 WATER_WASH   BW pump on, about 640 m3/h from clearwell
[08:15:01] F3 SETTLE       LIT-501=3.21 m (high-lift loop slows pumps)
[08:17:01] F3 FILTER_TO_WASTE  ripening turbidity 0.41 NTU diverted to waste
[08:32:01] F3 RETURNING    InService, headloss reset to 0.26 m
[14:10:00] ALARM           AIT-501 BAD (wire break)  trim tracks, base dose active
[18:20:00] ALARM           Coagulant day tank LSLL  dosing stopped
[19:05:00] ALARM           AIT-401 high 0.15 NTU  (settled turbidity rising)
[19:12:00] RESET           Day tank refilled, dosing resumed after flow proven
```

Timestamps and values illustrate expected sequencing. They are not measured data, and the actual behavior depends on the tuned parameters.

---

### Common Pitfalls

- **Simulating the controller's own variables.** If the model reads measured PV instead of true physical state, closed-loop errors and instrument faults disappear from the test.
- **Mixing clocks.** Applying time scaling to the plant but not to controller timers (or the reverse) makes sequences and PID integral times inconsistent. Drive every time-dependent block from one plant step.
- **Unstable explicit integration at high time scale.** Check $\Delta t < 2\tau_{eff}$ for every mass balance at the highest time scale.
- **Forgetting the no-flow, no-dose interlock.** This causes chemical slugs on restart.
- **Letting two filters wash at once.** Without arbitration the remaining filters exceed the maximum filtration rate and turbidity breaks through.
- **Ignoring clearwell level as a compliance variable.** Low level shortens $T_{10}$ and can invalidate disinfection even when the residual looks fine.
- **Controller windup during saturation or bad PV.** Use tracking and conditional integration so starts and recoveries are bumpless.
- **Ignoring dead time.** Chlorine and pH loops with large dead time need conservative tuning, and a dead-time compensator is an extension worth testing.
- **Treating the simulation as validation of the real plant.** Model parameters, instrument behavior, and hydraulics differ in the field and need commissioning tests.
- **Leaving simulation hooks live in the production build.** Isolate and remove fault-injection and time-scale variables from the deployed control program.

---

### Capstone Deliverables and Evaluation

| Deliverable | Description |
| --- | --- |
| Process documentation | Treatment train description, design basis, hydraulic and CT calculations |
| I/O list and P&ID sketch | Tag list with ranges, scaling, and signal types |
| Plant model | Pump, valve, storage, filter, and water-quality models with parameters |
| Control library | Analog input, PID, pump, duty/standby, dosing, alarm blocks |
| Sequences | Plant start/stop and filter backwash with arbitration |
| Alarm and interlock list | Rationalized with priority and action |
| HMI screens | Overview, filter, dosing, disinfection, trends, simulation panel |
| Verification report | Model checks and test scenarios T1 to T15 with evidence |

| Criterion | Weight |
| --- | --- |
| Model fidelity and verification | 20% |
| Control loops and dosing strategy | 20% |
| Sequencing and arbitration | 20% |
| Interlocks, alarms, and fault handling | 15% |
| HMI and diagnostics | 10% |
| Test coverage and evidence | 10% |
| Documentation quality | 5% |

---

**Conclusion**

A water treatment plant simulation turns a process-control project into a testable system. A dynamic plant model that exchanges raw I/O with the control program, consistent plant-time handling, and a fault-injection layer let each loop, interlock, and sequence be proven against realistic disturbances such as demand swings, storms, equipment faults, and instrument failures. The control strategies to retain are flow-paced dosing with analyzer trim, level-based production control with a capacity clamp, CT-aware clearwell management, and an arbitrated filter backwash sequence. They must be re-parameterized and commissioned against the real plant, and safety-critical protection must remain independent of this layer.

**Related Topics**

- Residuals and sludge handling: thickening, dewatering, and decant return control
- Chlorine gas systems, leak detection, and scrubber interlocks
- UV disinfection and ozone stage control
- Membrane filtration (microfiltration, ultrafiltration, reverse osmosis) sequencing and fouling control
- Streaming-current detector and jar-test based coagulant optimization
- Dead-time compensation (Smith predictor) for chlorine and pH loops
- Distribution network hydraulics and water-quality modeling with EPANET
- ISA-18.2 alarm management and alarm flood analysis
- Virtual commissioning and hardware-in-the-loop testing
- OPC UA and Modbus TCP integration of external process models
- Cybersecurity for water-sector control systems (IEC 62443)
- SCADA data historian design and regulatory reporting