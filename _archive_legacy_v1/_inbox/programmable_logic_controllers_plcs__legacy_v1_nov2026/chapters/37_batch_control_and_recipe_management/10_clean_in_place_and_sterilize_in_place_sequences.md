## Clean in Place and Sterilize in Place Sequences


### Overview

**Clean in Place (CIP)** is the automated cleaning of process equipment (tanks, piping, pumps, valves, heat exchangers, filling lines) without disassembly. A cleaning solution is circulated or sprayed through the equipment under controlled conditions so that product residues, soils, and microbial load are removed. **Sterilize in Place (SIP)** is the automated sterilization (or, in food and beverage, often "sanitization" or "pasteurization in place") of the same equipment, most commonly using saturated steam, but also hot water or chemical sanitizers, without disassembly.

In a PLC-based batch system, CIP and SIP are implemented as **procedures** built from **phases** (pre-rinse, caustic wash, intermediate rinse, acid wash, final rinse, sanitize, steam-up, hold, cool-down, and others) that run on a **CIP skid or CIP circuit** and use **flow paths** (routes) through the target equipment. The PLC is responsible for route proofing, flow and temperature control, chemical dosing, conductivity monitoring, timing of the validated exposure, drain and blow-down control, and recording of the critical parameters that demonstrate that the cycle succeeded.

This topic covers cleaning theory, circuit and equipment architecture, cycle recipe structure, phase logic, route control, chemical control, critical parameter monitoring, SIP sequences, state-model interaction (hold, abort, restart), scheduling and equipment status, records and validation, failure handling, and testing.

### Foundational Concepts

#### Standards and Regulatory Context

- **ISA-88 (IEC 61512)** models batch control. A CIP or SIP cycle is a **recipe** (often called a *cleaning recipe* or *utility recipe*) consisting of unit procedures, operations, and phases that execute on a CIP unit and on the target equipment.
- **ISA-95 (IEC 62264)** provides the enterprise-to-control model that MES and ERP systems use to schedule cleaning and to track equipment status.
- Hygienic design and cleaning guidance are provided by sources such as **3-A Sanitary Standards**, **EHEDG** guidelines, and **ASME BPE** (bioprocessing equipment). Regulated industries (pharmaceutical cGMP, food safety schemes) require **validated** cleaning and sterilization. [Unverified] The applicable standards, validation expectations, and acceptance criteria depend on jurisdiction, industry, and product risk, so confirm them with the quality and regulatory organization.

#### Key Terms

| Term | Meaning |
| --- | --- |
| CIP | Clean in Place: automated cleaning without disassembly |
| SIP | Sterilize in Place: automated sterilization, usually with steam |
| COP | Clean out of Place: cleaning of removable parts in a washer or tank |
| Soil | Product residue or contamination to be removed |
| Circuit | The set of equipment and piping cleaned together in one flow path |
| Supply / return | Piping carrying cleaning solution to and from the circuit |
| CIP skid / CIP set | Equipment that prepares, heats, doses, and delivers cleaning solutions |
| Single-use (once-through) CIP | Solutions are used once and sent to drain |
| Reuse CIP | Solutions are recovered and reused across cycles |
| Spray device | Spray ball or rotating jet that wets tank surfaces |
| Dead leg | A pipe branch with stagnant flow where cleaning and steam may be ineffective |
| Conductivity | Electrical property used to infer detergent concentration |
| F0 | Equivalent sterilization time at a reference temperature, in minutes at $121.1^\circ\text{C}$ |
| Cold spot | The location in the equipment that reaches the target temperature last |
| Blow-down | Removal of liquid with compressed air, nitrogen, or steam |
| Clean hold time | Maximum time that cleaned equipment may remain idle before it must be recleaned |
| Dirty hold time | Maximum time soiled equipment may wait before cleaning starts |

#### Sinner's Circle

Cleaning effectiveness depends on four interacting factors, commonly described by the **Sinner's Circle**:

| Factor | Controlled By | Typical Monitoring |
| --- | --- | --- |
| Chemical action | Detergent type and concentration | Conductivity, dosing volume, titration (lab) |
| Temperature | Heat exchanger or steam injection | Supply and return temperature |
| Mechanical action | Flow velocity or spray coverage | Flow, pressure, spray-ball pressure |
| Time | Duration of exposure | Phase timers |

If one factor is reduced, others must be increased to compensate. Validated cycles define the minimum values for each factor.

```mermaid
flowchart LR
    SC["Sinner's Circle"] --> C["Chemical: concentration"]
    SC --> T["Temperature"]
    SC --> M["Mechanical: flow / spray"]
    SC --> TI["Time"]
    C -.->|"Lower value needs more of others"| T
    T -.-> M
    M -.-> TI
    TI -.-> C
```

**Key Points**

- A cleaning cycle is only effective if **every critical factor** is achieved **at the worst-case location**, not merely at the skid outlet. Return-line sensors measure the circuit's outlet conditions, which is the usual place to verify that the solution has traversed the whole circuit.
- Validated cleaning parameters are **minimums**, and the PLC should measure them, time them only while they are in range, and record them.
- Cleaning and sterilization conditions are **qualification-based**. Changes to temperature, concentration, time, flow, or route generally require change control and revalidation.

### Architecture

#### Typical CIP System

A CIP system consists of a **CIP skid** (tanks, pumps, heat exchanger, dosing, instruments), **supply and return piping**, **route control** (valve matrix or mix-proof valves), and the **target circuit** (tanks, lines, and equipment to clean).

```mermaid
flowchart LR
    WT["Water tank"] --> SP["CIP supply pump"]
    CT["Caustic tank"] --> SP
    AT["Acid tank"] --> SP
    CH["Chemical dosing: caustic, acid, sanitizer"] --> SP
    SP --> HX["Heat exchanger"]
    HX --> SUP["Supply header"]
    SUP --> VM["Valve matrix / route"]
    VM --> TGT["Target circuit: tank, lines, pumps"]
    TGT --> RET["Return header"]
    RET --> RP["Return pump or gravity"]
    RP --> RV["Return diversion valve"]
    RV --> WT
    RV --> CT
    RV --> AT
    RV --> DR["Drain"]
    RET -.-> INST["Return conductivity, temperature, flow"]
```

#### Single-Use vs. Reuse Systems

| Aspect | Single-use (once-through) | Reuse (recovery) |
| --- | --- | --- |
| Solution handling | Mixed or dosed in line, sent to drain | Stored in tanks, returned, and reused |
| Cross-contamination risk | Low | Higher; needs controls on solution quality |
| Water and chemical use | Higher | Lower |
| Complexity | Lower | Higher (tank concentration control, fouling, microbial control) |
| Typical use | Biopharmaceutical, high-purity | Dairy, beverage, high-volume food |

#### Instrumentation

| Instrument | Purpose | Notes |
| --- | --- | --- |
| Supply flow meter | Verify flow rate (velocity) | Magnetic flow meters are common for conductive liquids |
| Supply pressure transmitter | Verify spray-device pressure and pump function | Needed for spray-ball coverage |
| Return flow switch / meter | Confirm that solution returns from the circuit | Detects blockage, leakage, or wrong route |
| Supply temperature | Control heating |  |
| Return temperature | Verify the circuit reached target temperature (usually the critical measurement) | Located at the point most representative of worst case |
| Supply and return conductivity | Verify concentration and rinse completeness | Temperature-compensated |
| Turbidity or TOC sensors | Verify rinse quality in some applications | Use depends on process |
| Level transmitters | Tank levels in CIP tanks and target vessel | Prevent overflow and dry running |
| Valve position feedback | Route proof | Required for each route valve |
| Steam pressure and temperature (SIP) | Verify steam supply |  |
| Condensate trap temperature (SIP) | Verify steam penetration at the lowest point | Coldest point of the system |
| Pressure at the target vessel (SIP) | Maintain steam sterilization pressure | Vessel pressure rating applies |

### Anatomy of a CIP Cycle

A typical caustic and acid CIP sequence has the following phases. The actual phases, durations, temperatures, and concentrations are process- and soil-specific and come from validated cleaning development.

| Step | Phase | Purpose | Key Controlled Variables |
| --- | --- | --- | --- |
| 1 | Pre-rinse | Remove gross soil with water | Flow, time, or return turbidity/conductivity |
| 2 | Caustic wash | Remove organic soils (fats, proteins) by hydrolysis and saponification | Temperature, concentration, flow, time |
| 3 | Intermediate rinse | Remove caustic | Flow, return conductivity or pH |
| 4 | Acid wash | Remove mineral scale and inorganic deposits | Temperature, concentration, flow, time |
| 5 | Final rinse | Remove acid and residues, final quality water | Flow, return conductivity, sometimes TOC |
| 6 | Sanitize or sterilize | Reduce microbial load | Temperature and time, or sanitizer concentration, or SIP |
| 7 | Blow-down / drain / dry | Remove standing water | Pressure, time, drain confirmation |
| 8 | Release equipment status | Set the equipment status to Clean with timestamp | Records complete, parameters in range |

Pharmaceutical and biotech cycles often use WFI (water for injection) or purified water for the final rinse, with **conductivity** of the rinse as a completion criterion. Dairy and beverage cycles commonly use a caustic and acid sequence with a hot-water or chemical sanitization step. [Inference] Practical sequences differ between industries and soils, and a given plant's sequence must come from its own cleaning validation.

```mermaid
flowchart TD
    S["Start: equipment dirty, route selected"] --> RP["Route proof and permissives"]
    RP --> PR["Pre-rinse"]
    PR --> CW["Caustic wash"]
    CW --> IR["Intermediate rinse"]
    IR --> AW["Acid wash"]
    AW --> FR["Final rinse"]
    FR --> SAN["Sanitize or SIP"]
    SAN --> BD["Blow-down / drain"]
    BD --> OK{"All critical parameters met?"}
    OK -->|"Yes"| CL["Status: Clean (timestamp, record sealed)"]
    OK -->|"No"| FL["Cycle failed: hold or abort, deviation, reclean"]
```

#### Timing Logic: Time at Temperature

For a wash phase the **timed exposure** should start only when the **return** temperature reaches the minimum and the concentration is verified, and it should stop counting (or reset, per validated rule) if conditions fall out of range:

$$t_{\text{exposure}} = \int \mathbf{1}\left[T_{\text{ret}} \ge T_{\min} \;\wedge\; C \in [C_{\min}, C_{\max}] \;\wedge\; Q \ge Q_{\min}\right] dt$$

where $T_{\text{ret}}$ is the return temperature, $C$ the concentration (conductivity-based), and $Q$ the flow. The phase is complete when $t_{\text{exposure}} \ge t_{\text{required}}$. Whether out-of-range time pauses, resets, or fails the phase is a **validated rule** set for each cycle.

#### Flow and Velocity

For pipe cleaning, turbulent flow is typically required. The velocity is calculated from flow and diameter:

$$v = \frac{4Q}{\pi D^{2}}$$

A commonly cited guideline is a minimum velocity of about $1.5\ \text{m/s}$ ($\approx 5\ \text{ft/s}$) for turbulent flow in piping cleaning. [Unverified] The required velocity or flow rate depends on the equipment, soil, and validation. Use the value established during cleaning development rather than a generic number.

The Reynolds number characterizes the flow regime:

$$Re = \frac{\rho v D}{\mu}$$

Flow is generally treated as turbulent when $Re$ is well above approximately 4000.

For tank cleaning, spray devices are specified by **flow rate and pressure** (and sometimes rotation speed or cycle time), not by pipe velocity. Use the spray-device manufacturer data and verified coverage (for example, riboflavin or similar coverage testing during qualification).

#### Concentration Control by Conductivity

For many caustic and acid solutions, conductivity increases with concentration over a working range, so a lookup curve or a linear approximation can be used:

$$C \approx f(\kappa_{\text{comp}}), \qquad \kappa_{\text{comp}} = \frac{\kappa_{\text{meas}}}{1 + \alpha\,(T - 25)}$$

where $\kappa_{\text{meas}}$ is measured conductivity, $T$ is temperature in $^\circ\text{C}$, and $\alpha$ is the temperature coefficient (a few percent per degree for many solutions). The function $f$ should be determined from calibration against laboratory titration for the actual chemical, and conductivity-concentration relationships are often non-linear and can have a maximum, so verify the usable range.

Dosing quantity for a target concentration $C_t$ in a volume $V$ using a stock of concentration $C_s$:

$$V_{\text{dose}} = V \cdot \frac{C_t - C_{\text{current}}}{C_s - C_t}$$

This is valid for dilute additions, and typical systems trim dosing using the measured conductivity as feedback.

### CIP Route Control and Circuit Management

#### Circuit Definition

A **circuit** is a validated set of equipment and a defined route (supply path, target, return path). Each circuit has:

- A **circuit ID** and description.
- A list of **valves and expected positions** per phase (route matrix).
- A list of **permissives** (target not in production, product lines isolated, return valve ready).
- **Phase parameters** (flow, temperature, time, concentration) specific to the circuit.
- **Maximum soiled and clean hold times**.

#### Route Matrix

| Valve | Pre-rinse | Caustic | Rinse | Acid | Final Rinse | Blow-down |
| --- | --- | --- | --- | --- | --- | --- |
| Supply isolation (V101) | Open | Open | Open | Open | Open | Closed |
| Target inlet (V201) | Open | Open | Open | Open | Open | Open |
| Return valve (V301) | Open | Open | Open | Open | Open | Open |
| Product line isolation (V401) | Closed | Closed | Closed | Closed | Closed | Closed |
| Diversion to drain (V501) | Open | Closed | Open | Closed | Open | Open |
| Air blow-down (V601) | Closed | Closed | Closed | Closed | Closed | Open |

A route matrix like this is data (a table in the PLC, a recipe, or a configuration database), not hard-coded logic, so circuits can be added or edited under change control.

#### Route Proof and Separation

| Control | Purpose |
| --- | --- |
| Position feedback on every route valve | Confirm the intended path is physically established |
| Mix-proof (double-seat) valves or double-block-and-bleed | Separate cleaning fluid from product, with leakage detection |
| Product isolation checks | Prevent cleaning solution from entering product lines |
| Interlock with production | Equipment in use for production cannot be cleaned, and equipment being cleaned cannot be filled |
| Reservation of the circuit | Two cleaning jobs cannot share a line simultaneously |
| Return proof | Return flow or return level confirms solution is coming back |
| Tank level safety | Overflow and dry-run protection on CIP and target vessels |

**Key Points**

- Route proof uses **feedback**, not commands. A valve that was commanded open but did not move can leave a branch uncleaned or push caustic into product.
- Separation between cleaning chemicals and product is a **quality and safety critical** function. Implement it with appropriate valve technology and independent interlocks per risk assessment.
- Return conditions (return temperature, return flow, return conductivity) demonstrate that the solution reached the end of the circuit.

### Implementing a CIP Phase in a PLC

The following IEC 61131-3 Structured Text example implements a **caustic wash phase** with route proof, flow and temperature conditions, concentration control, and an exposure timer that counts only while all conditions are met. Data types, retentive declarations, and timer syntax vary by platform and version. Adapt the code to your controller documentation.

**Example**

```iecst
TYPE E_CIPState :
(
    IDLE       := 0,
    RUNNING    := 1,
    COMPLETE   := 2,
    HOLDING    := 3,
    HELD       := 4,
    RESTARTING := 5,
    STOPPING   := 6,
    STOPPED    := 7,
    ABORTING   := 8,
    ABORTED    := 9
);
END_TYPE

TYPE E_WashStep :
(
    W_ROUTE   := 0,    // Establish and prove route
    W_FILL    := 1,    // Fill and prime the circuit
    W_HEAT    := 2,    // Circulate and heat to target
    W_DOSE    := 3,    // Adjust concentration
    W_EXPOSE  := 4,    // Timed exposure at validated conditions
    W_DRAIN   := 5     // Return solution to storage or drain
);
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_CausticWash
VAR_INPUT
    Cmd              : INT;        // 1=Start 2=Hold 3=Restart 4=Stop 5=Abort 6=Reset (consumed on change)
    // Recipe parameters (from validated cycle definition)
    TRetMin_C        : REAL;       // Minimum return temperature
    TSupSP_C         : REAL;       // Supply temperature setpoint
    ConcMin_pct      : REAL;       // Minimum concentration
    ConcMax_pct      : REAL;       // Maximum concentration
    FlowMin_m3h      : REAL;       // Minimum supply flow
    ReqTime          : TIME;       // Required exposure time at valid conditions
    HeatTimeout      : TIME;       // Maximum time allowed to reach conditions
    // Measurements
    SupFlow_m3h      : REAL;
    SupFlowQual      : BOOL;
    RetTemp_C        : REAL;
    RetTempQual      : BOOL;
    Conc_pct         : REAL;       // Temperature-compensated, calibrated
    ConcQual         : BOOL;
    RetFlowOK        : BOOL;       // Return flow proven
    RouteProven      : BOOL;       // All route valves match expected feedback
    SupplyLevelOK    : BOOL;
END_VAR
VAR_OUTPUT
    State            : E_CIPState;
    Step             : E_WashStep;
    SupPumpRun       : BOOL;
    HeatEnable       : BOOL;
    DoseEnable       : BOOL;
    ReturnToCaustic  : BOOL;       // Route return to the caustic tank (reuse system)
    ReturnToDrain    : BOOL;
    ExpTimeDone      : TIME;       // Accumulated valid exposure time
    ExcCode          : INT;        // 0=None 1=RouteFault 2=LowFlow 3=SensorFault 4=HeatTimeout 5=LowLevel 6=ConcRange
END_VAR
VAR RETAIN
    AccumTime        : TIME;       // Preserved across hold and power cycle
END_VAR
VAR
    prevCmd          : INT;
    newCmd           : BOOL;
    tHeat            : TON;
    tFlowDly         : TON;
    tTick            : TON;
    CondOK           : BOOL;
    SensorsOK        : BOOL;
END_VAR

newCmd  := (Cmd <> prevCmd) AND (Cmd <> 0);
prevCmd := Cmd;

SensorsOK := SupFlowQual AND RetTempQual AND ConcQual;
CondOK    := SensorsOK
             AND (RetTemp_C >= TRetMin_C)
             AND (Conc_pct  >= ConcMin_pct) AND (Conc_pct <= ConcMax_pct)
             AND (SupFlow_m3h >= FlowMin_m3h)
             AND RetFlowOK;

// Abort priority
IF newCmd AND Cmd = 5 AND State <> E_CIPState.ABORTED AND State <> E_CIPState.IDLE THEN
    State := E_CIPState.ABORTING;
END_IF;

CASE State OF

E_CIPState.IDLE:
    SupPumpRun := FALSE; HeatEnable := FALSE; DoseEnable := FALSE;
    IF newCmd AND Cmd = 1 THEN
        AccumTime := T#0S; ExcCode := 0; Step := E_WashStep.W_ROUTE;
        State := E_CIPState.RUNNING;
    END_IF;

E_CIPState.RUNNING:
    // Continuous exception checks
    IF NOT RouteProven THEN
        ExcCode := 1; State := E_CIPState.HOLDING;
    ELSIF NOT SupplyLevelOK THEN
        ExcCode := 5; State := E_CIPState.HOLDING;
    ELSIF NOT SensorsOK AND Step >= E_WashStep.W_HEAT THEN
        ExcCode := 3; State := E_CIPState.HOLDING;
    ELSIF newCmd AND Cmd = 2 THEN
        State := E_CIPState.HOLDING;
    ELSIF newCmd AND Cmd = 4 THEN
        State := E_CIPState.STOPPING;
    ELSE
        CASE Step OF

        E_WashStep.W_ROUTE:
            IF RouteProven THEN Step := E_WashStep.W_FILL; END_IF;

        E_WashStep.W_FILL:
            SupPumpRun := TRUE; ReturnToCaustic := TRUE; ReturnToDrain := FALSE;
            // Low flow after a settling delay indicates a blocked route or empty tank
            tFlowDly(IN := SupPumpRun AND (SupFlow_m3h < FlowMin_m3h), PT := T#10S);
            IF tFlowDly.Q THEN
                ExcCode := 2; State := E_CIPState.HOLDING;
            ELSIF SupFlow_m3h >= FlowMin_m3h AND RetFlowOK THEN
                Step := E_WashStep.W_HEAT;
            END_IF;

        E_WashStep.W_HEAT:
            HeatEnable := TRUE; DoseEnable := TRUE;
            tHeat(IN := TRUE, PT := HeatTimeout);
            IF CondOK THEN
                tHeat(IN := FALSE, PT := HeatTimeout);
                Step := E_WashStep.W_EXPOSE;
            ELSIF tHeat.Q THEN
                ExcCode := 4; State := E_CIPState.HOLDING;
            END_IF;

        E_WashStep.W_EXPOSE:
            HeatEnable := TRUE;
            DoseEnable := (Conc_pct < ConcMin_pct);          // Trim only when low
            // Accumulate valid time in one-second increments (platform specific tick source)
            tTick(IN := CondOK AND NOT tTick.Q, PT := T#1S);
            IF tTick.Q THEN
                AccumTime := AccumTime + T#1S;
            END_IF;
            ExpTimeDone := AccumTime;
            IF AccumTime >= ReqTime THEN
                Step := E_WashStep.W_DRAIN;
            END_IF;

        E_WashStep.W_DRAIN:
            HeatEnable := FALSE; DoseEnable := FALSE;
            // Return changes to storage or drain per recipe; the phase completes when the route is empty
            State := E_CIPState.COMPLETE;
        END_CASE;
    END_IF;

E_CIPState.HOLDING:
    // Hold action: stop dosing and heating; circulation behavior is a design decision
    HeatEnable := FALSE; DoseEnable := FALSE;
    State := E_CIPState.HELD;

E_CIPState.HELD:
    IF newCmd AND Cmd = 3 THEN
        IF RouteProven AND SupplyLevelOK AND SensorsOK THEN
            ExcCode := 0;
            State := E_CIPState.RESTARTING;
        END_IF;
    ELSIF newCmd AND Cmd = 4 THEN
        State := E_CIPState.STOPPING;
    END_IF;

E_CIPState.RESTARTING:
    // Re-enter the heat step: conditions must be re-proven before exposure time counts again
    Step := E_WashStep.W_HEAT;
    State := E_CIPState.RUNNING;

E_CIPState.STOPPING:
    SupPumpRun := FALSE; HeatEnable := FALSE; DoseEnable := FALSE;
    State := E_CIPState.STOPPED;

E_CIPState.ABORTING:
    SupPumpRun := FALSE; HeatEnable := FALSE; DoseEnable := FALSE;
    ReturnToCaustic := FALSE; ReturnToDrain := TRUE;
    State := E_CIPState.ABORTED;

E_CIPState.COMPLETE, E_CIPState.STOPPED, E_CIPState.ABORTED:
    SupPumpRun := FALSE; HeatEnable := FALSE; DoseEnable := FALSE;
    IF newCmd AND Cmd = 6 THEN State := E_CIPState.IDLE; END_IF;

END_CASE;
```

**Key Points**

- The exposure timer (`AccumTime`) advances **only while all validated conditions are true**, so the recorded time represents time at valid conditions.
- The heat-up step has its own **timeout**. If the circuit cannot reach conditions, the phase holds with a cause code instead of waiting indefinitely.
- On restart, the phase returns to the **heat step** so conditions are re-proven. Whether accumulated exposure is retained, reset, or invalidated after a hold is a **validated rule** for the cycle and must be taken from the cleaning validation documentation.
- The block uses **return** temperature and flow proof as critical measurements, because they indicate the condition at the end of the circuit.
- Outputs are driven by state and step, so a hold removes heating and dosing deterministically. [Inference] Whether circulation should continue during a hold depends on the chemistry and equipment, so define it per circuit.
- A real implementation adds escalation timers on hold actions, a bad-quality filter, dosing safety limits (maximum dose volume per interval), and an exception for chemical tank low level.

### Procedure-Level Sequencing

A full CIP cycle is a **procedure** that sequences phases and manages the circuit, the CIP skid, and the target equipment.

| Level | Element | Example |
| --- | --- | --- |
| Procedure | CIP cycle | "Standard Tank CIP" |
| Unit procedure | Run on the CIP skid; run on the target | "CIP-Skid-Cycle", "Tank-T201-Cleaning" |
| Operation | Wash stage | "Caustic stage" |
| Phase | Single action | "Route set-up", "Caustic circulate", "Drain" |

#### Cycle Parameter Table

Cleaning parameters are data in a recipe or configuration, so they can be reviewed, versioned, and approved.

| Parameter | Pre-rinse | Caustic | Intermediate Rinse | Acid | Final Rinse |
| --- | --- | --- | --- | --- | --- |
| Medium | Water | Caustic solution | Water | Acid solution | Final-quality water |
| Min return temp (C) | Ambient | 75 | Ambient | 60 | Ambient |
| Concentration range (%) | n/a | 1.0 to 2.0 | n/a | 0.5 to 1.0 | n/a |
| Min flow (m3/h) | 12 | 12 | 12 | 12 | 12 |
| Required time (min) | 5 | 20 | 5 | 10 | 5 |
| Completion criterion | Time | Time at valid conditions | Return conductivity below limit | Time at valid conditions | Return conductivity below limit |

The values are **illustrative only**. Actual parameters come from cleaning development and validation for the specific soil, equipment, and chemical.

#### Rinse Completion by Conductivity

A rinse can be considered complete when the return conductivity approaches the supply water conductivity:

$$\kappa_{\text{ret}} \le \kappa_{\text{sup}} + \Delta\kappa_{\text{limit}} \quad \text{for} \quad t \ge t_{\text{confirm}}$$

The confirmation time $t_{\text{confirm}}$ prevents a momentary reading from ending the rinse early. Where conductivity is not sensitive to the residual (for example, non-ionic cleaners), use another method such as pH, TOC, or a fixed validated volume or time.

#### Volume-Based Rinse

A once-through rinse can be defined by a volume multiple of the circuit hold-up volume:

$$V_{\text{rinse}} \ge N \cdot V_{\text{holdup}}$$

where $N$ is a validated factor. Totalize the flow and complete the phase when both volume and conductivity criteria are met.

### Sterilize in Place (SIP)

#### Purpose and Principle

SIP uses **saturated steam** to reach and hold a minimum temperature throughout the equipment for a defined time. Saturated steam is favored because it transfers large amounts of latent heat when it condenses on surfaces, which heats the equipment quickly and uniformly. Saturated steam temperature and pressure are directly related, so measuring either gives the other for pure saturated steam. [Inference] Air or non-condensable gases in the equipment reduce the temperature below the saturation value for the measured pressure, so a pressure measurement alone does not prove sterilization conditions. Temperature at the coldest point is the proper evidence.

Typical sterilization conditions are around $121^\circ\text{C}$ for at least 15 to 30 minutes at the coldest point, or higher temperatures with shorter times, but the validated values depend on the equipment and the product. [Unverified] Use the conditions defined by your validation and quality system.

#### SIP Phases

| Step | Phase | Purpose |
| --- | --- | --- |
| 1 | Pre-conditions check | Equipment clean, route set, steam available, pressure rating confirmed |
| 2 | Air removal / purge | Displace air with steam (or use vacuum pulses for vessels) |
| 3 | Pressurize / steam-up | Raise temperature and pressure to target |
| 4 | Sterilization hold | Maintain temperature at the coldest points for the required time |
| 5 | Cool-down | Replace steam with sterile air or nitrogen to maintain positive pressure while the system cools |
| 6 | Positive pressure hold | Maintain sterile barrier until use |
| 7 | Release | Status set to Sterile, with record and time limit |

```mermaid
flowchart TD
    P["Pre-conditions: clean status, route, steam available"] --> AR["Air removal: steam purge or vacuum pulses"]
    AR --> SU["Steam-up: raise to target temperature"]
    SU --> CP{"All cold-point temperatures at or above target?"}
    CP -->|"No, timeout"| FAULT["Hold or abort: steam-up failure"]
    CP -->|"Yes"| SH["Sterilization hold: timer runs while all points valid"]
    SH --> CD["Cool-down under sterile air or nitrogen pressure"]
    CD --> PH["Positive pressure hold"]
    PH --> REL["Status: Sterile, timestamp, expiry window"]
```

#### Equivalent Sterilization Time (F0)

The lethality delivered over time is often expressed as $F_0$:

$$F_0 = \int_{t_0}^{t_1} 10^{\frac{T(t) - 121.1}{z}}\, dt, \qquad z = 10\ ^\circ\text{C}$$

where $T$ is the temperature in $^\circ\text{C}$ at the coldest point, time is in minutes, and $z$ is the temperature change that produces a tenfold change in the microbial death rate (commonly $10^\circ\text{C}$ for steam sterilization with the reference organism). $F_0$ is the equivalent number of minutes at $121.1^\circ\text{C}$.

A discrete calculation in a PLC sampling every $\Delta t$ minutes:

$$F_0 \approx \sum_{k} 10^{\frac{T_k - 121.1}{10}}\,\Delta t$$

A validated cycle may specify a minimum $F_0$ (for example, a cycle defined as a minimum $F_0$ of some value) or a minimum temperature and time at each cold point. Use the criterion in the validation protocol.

#### Saturated Steam Relationship

For pure saturated steam, the temperature follows the pressure. Approximate values:

| Gauge Pressure | Approx. Saturation Temperature |
| --- | --- |
| 0 bar(g) (1.013 bar abs) | 100 C |
| 1.0 bar(g) | about 120 C |
| 1.1 bar(g) | about 121 C |
| 2.0 bar(g) | about 134 C |

[Unverified] Use steam tables or the instrument vendor's calculation for precise values, and verify that vessel and gasket pressure and temperature ratings permit the SIP conditions.

#### SIP Sequence Logic in a PLC

The following Structured Text implements steam sterilization hold logic. The hold timer and the $F_0$ accumulation count only while **every** monitored cold-point temperature is at or above the minimum. Platform-specific syntax, such as `EXPT` for exponentiation, may differ between controllers.

**Example**

```iecst
FUNCTION_BLOCK FB_SIPHold
VAR_INPUT
    Enable       : BOOL;
    TMin_C       : REAL;          // Minimum sterilization temperature at each cold point
    F0Min        : REAL;          // Minimum F0 (minutes), 0 to disable F0 criterion
    ReqTime      : TIME;          // Minimum hold time at valid conditions
    CycleTime_s  : REAL;          // Scan or sample interval in seconds
    TempCP       : ARRAY[1..4] OF REAL;   // Cold-point temperatures (for example, trap and low-point sensors)
    TempQual     : ARRAY[1..4] OF BOOL;
    PressVessel  : REAL;          // Vessel pressure, barg
    PMin_barg    : REAL;
    PMax_barg    : REAL;
END_VAR
VAR_OUTPUT
    HoldValid    : BOOL;          // All conditions valid right now
    HoldTimeDone : TIME;          // Accumulated valid hold time
    F0           : REAL;          // Accumulated F0 (minutes)
    Done         : BOOL;
    Fault        : INT;           // 0=None 1=SensorBad 2=PressureRange
END_VAR
VAR RETAIN
    AccumTime    : TIME;
    AccumF0      : REAL;
END_VAR
VAR
    i            : INT;
    allOK        : BOOL;
    TMinPoint    : REAL;
    dtMin        : REAL;
    tTick        : TON;
END_VAR

IF NOT Enable THEN
    AccumTime := T#0S; AccumF0 := 0.0; Done := FALSE; Fault := 0;
    HoldValid := FALSE;
ELSE
    allOK := TRUE;
    TMinPoint := TempCP[1];
    FOR i := 1 TO 4 DO
        IF NOT TempQual[i] THEN allOK := FALSE; END_IF;
        IF TempCP[i] < TMinPoint THEN TMinPoint := TempCP[i]; END_IF;
        IF TempCP[i] < TMin_C THEN allOK := FALSE; END_IF;
    END_FOR;

    IF NOT (TempQual[1] AND TempQual[2] AND TempQual[3] AND TempQual[4]) THEN
        Fault := 1;
    ELSIF PressVessel < PMin_barg OR PressVessel > PMax_barg THEN
        Fault := 2;
        allOK := FALSE;
    ELSE
        Fault := 0;
    END_IF;

    HoldValid := allOK;
    dtMin := CycleTime_s / 60.0;

    IF HoldValid THEN
        // F0 uses the coldest point; 10^x implemented with the platform's exponent function
        AccumF0 := AccumF0 + EXPT(10.0, (TMinPoint - 121.1) / 10.0) * dtMin;
        tTick(IN := NOT tTick.Q, PT := T#1S);
        IF tTick.Q THEN AccumTime := AccumTime + T#1S; END_IF;
    END_IF;
    // Policy for out-of-range conditions (pause, reset, or fail) is validation defined; this example pauses.

    F0 := AccumF0;
    HoldTimeDone := AccumTime;
    Done := (AccumTime >= ReqTime) AND ((F0Min <= 0.0) OR (AccumF0 >= F0Min)) AND (Fault = 0);
END_IF;
```

**Key Points**

- The hold counts only while **every** cold-point sensor is valid and above the minimum, and the **coldest** sensor drives $F_0$.
- **Bad quality** on a cold-point sensor stops the hold. Sterilization cannot be claimed without a trustworthy measurement.
- Condensate drain traps and low points are monitored because they are the **last locations to reach temperature**.
- Pressure limits protect the vessel and gaskets, and also reveal air pockets (a mismatch between pressure and temperature).
- Whether time out of range pauses, resets, or fails the cycle is a **validated rule**. The example pauses and accumulates, but many validated cycles require a reset or failure.

#### Steam Barriers and Cool-Down

- **Steam barriers** use steam locks across valves or connections between sterile and non-sterile zones. Steam flows continuously to the condensate trap, and temperature monitoring at the trap confirms the barrier.
- **Cool-down** replaces condensing steam with sterile filtered air or nitrogen to keep **positive pressure**. Without it, cooling steam collapses and creates a vacuum, which can draw in contamination or damage the vessel.
- A **vacuum break** and **vent filter** integrity (including filter heating to prevent wetting) are considered in the design.
- The **sterile hold** after SIP has a validated maximum duration, after which the equipment must be re-sterilized before use.

**Key Points**

- Always verify that vessels, gaskets, instruments, and filters are **rated** for the SIP temperature and for vacuum if the cool-down can produce it.
- Do not start SIP unless the equipment has **Clean** status. Steam bakes residues on surfaces.
- Pressure must be maintained during cool-down, and the logic should detect and alarm on loss of positive pressure.

### Equipment Status, Hold Times, and Release

Cleaning and sterilization results are used to control whether equipment may be used.

| Status | Meaning | Transition Trigger |
| --- | --- | --- |
| Dirty | Used or soiled | End of production batch |
| In Cleaning | CIP in progress | CIP start |
| Cleaned (Clean) | CIP completed with all criteria met | CIP complete and record valid |
| In Sterilization | SIP in progress | SIP start |
| Sterile | SIP completed with all criteria met | SIP complete and record valid |
| In Use | Allocated to a batch | Batch start |
| Expired Clean / Expired Sterile | Hold time exceeded | Clean-hold or sterile-hold timer exceeds limit |
| Out of Service | Maintenance or failed cycle | Fault or manual action |

```mermaid
stateDiagram-v2
    [*] --> Dirty
    Dirty --> InCleaning : CIP start
    InCleaning --> Clean : CIP success
    InCleaning --> Dirty : CIP fail or abort
    Clean --> InSterilization : SIP start
    InSterilization --> Sterile : SIP success
    InSterilization --> Clean : SIP fail (re-evaluate)
    Clean --> InUse : Batch start (non-sterile process)
    Sterile --> InUse : Batch start (sterile process)
    Clean --> Dirty : Clean hold time exceeded
    Sterile --> Clean : Sterile hold exceeded (re-sterilize needed)
    InUse --> Dirty : Batch end
    Dirty --> [*]
```

**Key Points**

- **Clean-hold** and **dirty-hold** timers are tracked by the PLC or the batch server. Production start is inhibited when the status is not valid for the planned product.
- A **failed or aborted** cycle returns the equipment to Dirty (or a quarantined status), not Clean.
- A product-to-product **changeover** matrix defines which cleaning type is required between specific products, for example, a full caustic and acid CIP when changing allergen status, and a simple rinse otherwise.
- Equipment status should be stored in **retentive** memory and mirrored in the batch server. Re-derive it carefully after a controller restart, since an unknown status should default to the safe value (Dirty).

### Interaction with Batch Control

#### Scheduling and Coordination

CIP and SIP interact with production scheduling. A CIP skid is a shared resource, and many circuits may need it.

| Element | Coordination |
| --- | --- |
| Resource arbitration | The batch server allocates the CIP skid to one circuit at a time (or according to skid capacity) |
| Equipment reservation | Target equipment is reserved so no production batch starts during CIP |
| Cleaning triggers | End of batch, end of campaign, product change, time since last clean |
| Chained cycles | CIP followed by SIP as a combined recipe |
| Priority | Cleaning of equipment needed for the next batch gets priority |
| Handoff | Batch end event triggers a cleaning request; cleaning complete event updates equipment status |

#### Hold, Stop, and Abort

- A **hold** during a wash phase suspends exposure timing and stops chemical addition. Whether the solution continues to circulate is defined per circuit.
- A **restart** returns to a **re-verification step** so that valid conditions are demonstrated again before time is counted.
- An **abort** moves the equipment to Dirty and the circuit to a safe state (pumps stopped, valves in defined positions, chemicals isolated, and drain per design).
- After **power loss**, active cycles come back as Held. The cycle must not resume unattended, and the equipment status is not promoted to Clean without completing the validated criteria.
- A hold or abort during **SIP** may leave the system hot and pressurized. The safe state must define pressure relief, steam isolation, and maintained positive pressure to protect the vessel and the sterile boundary.

### Chemical Management

| Topic | Practice |
| --- | --- |
| Storage | Dedicated tanks, level monitoring, secondary containment, compatibility of materials |
| Dosing | Metered pumps or flow-based dosing with feedback from conductivity |
| Concentration verification | Conductivity with periodic laboratory titration for calibration |
| Chemical identity | Verify the correct chemical tank or drum is connected (scanner or interlock) |
| Mixing hazards | Prevent caustic and acid contact in the piping (isolation and rinse between) |
| Neutralization | Effluent pH control before discharge, where required |
| Safety | Eyewash, ventilation, personal protective equipment, relevant safety interlocks |
| Records | Chemical lot, concentration, volume dosed, and tank assignments |

**Key Points**

- Never allow an acid and a hypochlorite-based sanitizer to mix in an uncontrolled way. Acid and chlorine-based chemicals can release toxic chlorine gas. Route design, rinse steps, and interlocks should prevent contact.
- Chemical identity checks are as important as concentration checks. Connecting the wrong drum can produce a damaging or hazardous cycle.
- A conductivity probe reading must be **temperature compensated** and periodically verified.

### Data Recording and Reporting

#### Critical Process Parameters to Record

| Parameter | Recording Method |
| --- | --- |
| Circuit ID, recipe ID and version | Cycle header |
| Start and end times (UTC) | Event record |
| Each phase start, end, and result | Phase record |
| Supply and return temperatures | Trend, with min, max, and time in range |
| Flow and pressure | Trend, with minimum during exposure |
| Concentration and conductivity | Trend and snapshot at phase start and end |
| Exposure time at valid conditions | Calculated value |
| Chemical volumes dosed and lots | Totalizer and lot record |
| Final rinse conductivity or TOC | End snapshot |
| SIP cold-point temperatures, pressure, $F_0$ | Trend and calculated values |
| Alarms, holds, and operator actions | Event journal |
| Equipment status transitions | Status record |
| Signatures | Operator, reviewer, QA, where required |

**Example**

```sql
CREATE TABLE cip_cycle (
    cycle_id        BIGSERIAL PRIMARY KEY,
    circuit_id      VARCHAR(32)  NOT NULL,
    cycle_type      VARCHAR(16)  NOT NULL CHECK (cycle_type IN ('CIP','SIP','CIP_SIP')),
    recipe_id       VARCHAR(32)  NOT NULL,
    recipe_version  VARCHAR(16)  NOT NULL,
    start_utc       TIMESTAMP    NOT NULL,
    end_utc         TIMESTAMP,
    result          VARCHAR(12)  CHECK (result IN ('PASS','FAIL','ABORTED','OPEN')),
    prior_product   VARCHAR(32),
    operator_id     VARCHAR(16)
);

CREATE TABLE cip_phase_record (
    phase_rec_id    BIGSERIAL PRIMARY KEY,
    cycle_id        BIGINT NOT NULL REFERENCES cip_cycle(cycle_id),
    phase_name      VARCHAR(32) NOT NULL,
    start_utc       TIMESTAMP   NOT NULL,
    end_utc         TIMESTAMP,
    min_ret_temp_c  NUMERIC(6,2),
    max_ret_temp_c  NUMERIC(6,2),
    min_flow_m3h    NUMERIC(8,2),
    min_conc_pct    NUMERIC(6,3),
    max_conc_pct    NUMERIC(6,3),
    exposure_sec    INTEGER,
    required_sec    INTEGER,
    f0_min          NUMERIC(10,3),
    result          VARCHAR(12),
    source_id       VARCHAR(32),
    source_seq      BIGINT,
    UNIQUE (source_id, source_seq)          -- Idempotent PLC re-delivery
);
```

**Output**

```text
==============================================================
 CIP CYCLE REPORT   Circuit: TK-201-CIRC   Cycle: 55812
==============================================================
 Recipe : CIP-TANK-STD v2.1       Prior product : Syrup Base A
 Start (UTC) : 2026-11-10 02:10:05   End : 03:02:47   Result : PASS
--------------------------------------------------------------
 Phase          Dur(min)  Ret T min/max(C)  Flow min(m3/h)  Conc(%)    Result
 Pre-rinse         5.0      22.1 / 31.4         12.6          -        PASS
 Caustic wash     20.0 req  76.2 / 80.5         12.4     1.4 - 1.7     PASS (exposure 20.0)
 Interm. rinse     6.5      40.0 / 62.0         12.5          -        PASS (kappa 0.12 mS/cm)
 Acid wash        10.0 req  61.0 / 64.3         12.3     0.6 - 0.8     PASS (exposure 10.0)
 Final rinse       5.5      21.8 / 24.0         12.5          -        PASS (kappa 0.09 mS/cm)
--------------------------------------------------------------
 Holds: 1  (Caustic wash, E-HEAT, 94 s)   Overrides: 0   Bypasses: 0
 Status transition: Dirty -> Clean at 03:02:47 UTC   Clean-hold expires: 2026-11-12 03:02 UTC
==============================================================
```

**Key Points**

- Record the **actual conditions**, not only the pass or fail result, because a reviewer must be able to confirm the cycle met its criteria.
- Use **UTC source timestamps** and **sequence numbers**, and send records through an acknowledged, idempotent store-and-forward mechanism.
- Seal and archive the cycle report with its trend references. [Inference] Archived records should remain readable for the retention period set by the quality system.
- Cycle reports are commonly **reviewed by exception**, which requires that the exception rules be validated.

### Validation and Qualification

| Activity | Purpose |
| --- | --- |
| Cleaning development | Determine worst-case soil, hardest-to-clean locations, and effective parameters |
| Coverage testing | Demonstrate that spray devices wet all surfaces (for example, riboflavin) |
| Cleaning validation runs | Demonstrate repeated success, often three successful runs, with residue and microbial testing |
| Swab and rinse sampling | Measure product, detergent, and bioburden residues against acceptance limits |
| Temperature mapping (SIP) | Locate cold spots and confirm the cold point reaches target temperature |
| Biological indicators (SIP) | Demonstrate lethality using resistant spore indicators at cold spots |
| Hold-time studies | Establish clean-hold and sterile-hold limits |
| Computer system validation | Verify PLC logic, recipes, records, security, and audit trail |
| Change control and revalidation | Reassess after changes to the circuit, chemical, parameters, or equipment |
| Periodic review | Confirm the cycle remains in a state of control |

[Unverified] The number of runs, sampling methods, and acceptance limits depend on regulatory expectations and the organization's validation master plan. Confirm them with quality and regulatory personnel.

### Failure Handling and Reliability

| Failure Scenario | Recommended Design |
| --- | --- |
| Valve fails to reach position | Route proof fails; hold; do not advance; require verification |
| Low supply flow | Time-delayed exception; hold; check pump, strainer, tank level, route blockage |
| No return flow | Hold; suspect blocked return, wrong route, or leakage; stop dosing |
| Return temperature below minimum | Do not count exposure; heat-up timeout leads to hold |
| Conductivity sensor failure | Bad-quality handling; hold; do not substitute without validated rule |
| Chemical tank low level | Hold; prevent dry running; alert operator |
| Dosing pump over-dosing | Maximum dose limit per interval; high-concentration alarm; flush and dilute procedure |
| Wrong chemical connected | Chemical identity interlock; block the cycle |
| Power loss during wash | Retained state comes up Held; re-verify route and conditions before resuming |
| Steam loss during SIP | Hold; maintain pressure with sterile gas if safe; sterilization hold is invalid and must restart per validated rule |
| Loss of positive pressure after SIP | Alarm; status changes from Sterile to Clean or Dirty per design |
| Vacuum formation on cool-down | Sterile gas make-up and vacuum breaker; protect against vessel collapse |
| Communication loss to batch server | Cycle continues if designed for autonomy; records queued; status updates reconcile after reconnection |
| Cycle aborted | Equipment status returns to Dirty; abort is recorded with the reason |
| Duplicate record delivery | Unique `(source_id, source_seq)` key makes inserts idempotent |

### Design Procedure

1. **Define circuits** and their equipment, including dead legs, spray devices, and flow limits.
2. **Establish validated cycle parameters** for each circuit (temperature, concentration, flow, time, rinse criteria).
3. **Design routes** with feedback on every valve, separation between product and cleaning fluid, and a route matrix stored as data.
4. **Select instruments** and their locations, with return-side measurements for critical parameters and cold-point sensors for SIP.
5. **Define phase logic** with a standard state model, hold and restart rules, and acting-state timeouts.
6. **Define equipment status logic** including clean-hold and sterile-hold timers and changeover rules.
7. **Specify records**, signatures, and review rules.
8. **Implement using templates** for reusable phases (rinse, wash, SIP hold) with circuit-specific data.
9. **Test** normal runs, every exception path, power and network loss, and boundary conditions.
10. **Validate and review** periodically, and manage changes through change control.

### Validation Test Cases (Functional Testing)

| Test Case | Expected Result |
| --- | --- |
| Normal full CIP cycle | All phases complete, status becomes Clean, report matches trend data |
| Route valve feedback mismatch | Cycle blocked or held; cause recorded |
| Low flow during caustic wash | Exposure timer pauses; hold after delay; reason code recorded |
| Return temperature below minimum | Exposure does not accumulate; heat timeout produces a hold |
| Concentration above maximum | Dosing stops; alarm; exposure paused according to rule |
| Conductivity sensor bad quality | Hold; restart refused until sensor valid |
| Rinse conductivity not reached | Rinse extended until criterion met or timeout leads to hold |
| Production start requested on a Dirty unit | Start refused with status reason |
| Clean-hold time exceeded | Status changes to Expired or Dirty; production start inhibited |
| Hold and restart in the wash phase | Restarts at the re-verification step; exposure per validated rule |
| Abort during wash | Pumps stop, chemicals isolated, status Dirty, record sealed as aborted |
| Power cycle during CIP | Phase comes up Held; no unattended resume; restart event logged |
| Wrong chemical identity | Cycle blocked |
| SIP: one cold point below target | Hold timer does not accumulate; alarm after timeout |
| SIP: sensor bad quality | Hold timer stops; fault raised |
| SIP: loss of steam | Fault; sterilization invalid; cycle restarts per rule |
| SIP: loss of positive pressure after cool-down | Alarm; Sterile status removed |
| Record replay after network loss | Database unchanged on duplicate delivery |
| Report integrity | Recomputed hash matches stored hash |
| Operator override without authority | Denied and logged |

### Best Practices and Common Pitfalls

**Best Practices**

- Treat the validated cycle parameters as **data** under version control, and bind the recipe version to every cycle record.
- Measure critical parameters at the **worst-case location** (return side for CIP, cold points for SIP).
- Count exposure time **only while all conditions are valid**, and apply the validated rule for out-of-range excursions.
- Prove routes with **position feedback**, and keep product and cleaning fluids separated with appropriate valve technology.
- Verify **chemical identity** as well as concentration.
- Give every acting step a **timeout and escalation path**.
- Track **clean-hold, dirty-hold, and sterile-hold** times automatically, and inhibit production when status is invalid.
- Default unknown equipment status to the **safe value** (Dirty) after a controller restart or data loss.
- Maintain **positive pressure** during SIP cool-down and sterile hold.
- Use a standardized, reusable **phase template** and circuit configuration table to reduce logic variation.
- Review cycle data regularly for **trends**, such as slower heat-up, rising conductivity baselines, or increased holds.
- Test **failure modes** as deliberately as normal operation.

**Common Pitfalls**

- Starting the exposure timer when the supply reaches temperature instead of when the **return** reaches it.
- Relying on supply temperature, steam pressure, or time alone as evidence of cleaning or sterilization.
- Assuming a commanded valve is open without feedback.
- Ignoring dead legs, low points, and condensate traps in SIP temperature monitoring.
- Allowing steam to bake on residues by sterilizing equipment that has not been cleaned.
- Letting steam condense without sterile gas make-up, creating vacuum and contamination risk.
- Using an uncompensated or uncalibrated conductivity reading to claim concentration.
- Resuming after a hold or power loss directly into timed exposure without re-verification.
- Mixing incompatible chemicals through shared piping.
- Hard-coding cycle parameters and routes in logic, which makes change control and revalidation difficult.
- Overwriting or editing cycle records instead of adding corrections with reasons.
- Changing cycle parameters without change control or revalidation.
- Promoting equipment status to Clean when a cycle was aborted or incomplete.
- Not recording rinse completion evidence (conductivity or TOC) at the end of the final rinse.

**Conclusion**

Clean in place and sterilize in place sequences convert validated cleaning and sterilization science into controlled, repeatable, and documented automation. The PLC establishes and proves routes, controls temperature, flow, and chemical concentration, counts exposure only while valid conditions hold, and records the evidence. Standard phase state models give consistent hold, restart, and abort behavior, and equipment status logic ties cleaning results to what may be produced next. Reliable designs measure at the worst-case location, fail to safe states, treat parameters as validated data, maintain separation between product and cleaning fluids, and are tested thoroughly against both normal operation and failure conditions.

**Related Topics**

- ISA-88 Phase State Model and Phase Logic Design
- Batch Exceptions and Hold Logic
- Valve Matrix, Route Control, and Mix-Proof Valve Design
- Sinner's Circle and Cleaning Cycle Development
- Conductivity, pH, and TOC Instrumentation for Cleaning Verification
- Steam Systems, Condensate Traps, and Steam Quality for SIP
- F0 Calculation and Sterilization Lethality
- Cleaning Validation and Residue Acceptance Limits
- Equipment Status Management and Changeover Matrices
- Allergen Management and Product Changeover
- Batch Reports and Traceability
- Electronic Signatures, Audit Trails, and Data Integrity (ALCOA+)
- Chemical Dosing Control and Safety Interlocks
- Hygienic Design Standards (3-A, EHEDG, ASME BPE)
- Pasteurization and Thermal Process Control