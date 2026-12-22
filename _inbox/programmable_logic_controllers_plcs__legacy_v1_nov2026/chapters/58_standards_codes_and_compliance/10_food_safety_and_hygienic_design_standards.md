## Food Safety and Hygienic Design Standards


### Purpose and Scope

In food, beverage, dairy, meat, and packaged-goods plants, a PLC is both a production controller and a food safety control element. It enforces critical limits (time, temperature, flow, concentration), sequences cleaning cycles, prevents cross-contamination through valve interlocks, rejects contaminated product, and generates the records auditors rely on. Its hardware is also exposed to daily high-pressure, hot, chemical wash-down, so the enclosures, sensors, HMIs, and cabling must not become a contamination source.

This topic covers two connected areas:

1. **Food safety standards** that define what must be controlled and recorded (HACCP, FSMA, ISO 22000, GFSI schemes).
2. **Hygienic design standards** that define how equipment, including automation hardware, must be built and installed so it can be cleaned (EHEDG, 3-A, EN 1672-2, ISO 14159).

Food safety (preventing biological, chemical, physical, and allergen hazards in the product) is distinct from functional safety (protecting people from machine hazards, e.g., IEC 61508/ISO 13849) and from product quality. A PLC program may need to satisfy all three, and they are validated separately.

### Regulatory and Standards Landscape

| Category | Standard / Regulation | Relevance to PLC and Automation Work |
| --- | --- | --- |
| Codex | Codex Alimentarius *General Principles of Food Hygiene* (CXC 1-1969, with HACCP annex) | Global basis for HACCP's seven principles and prerequisite programs |
| US regulation | FSMA, 21 CFR Part 117 (CGMP, Hazard Analysis, Risk-Based Preventive Controls) | Preventive controls, monitoring, corrective actions, verification, and records; equipment must be designed to be cleanable (§117.40) |
| US regulation | 21 CFR Part 121 (Intentional Adulteration) | Food defense; restricting and logging access to critical process steps |
| US dairy | Pasteurized Milk Ordinance (PMO) | Prescriptive pasteurizer controls: flow diversion, pressure differential, recorder-controllers |
| EU regulation | Reg. (EC) 852/2004, 178/2002, 1935/2004, 2023/2006 | Food hygiene, traceability, food-contact materials, and GMP for materials |
| EU machinery | Directive 2006/42/EC (Annex I, §2.1 foodstuffs machinery); Regulation (EU) 2023/1230 (applies from 20 January 2027) | Hygiene requirements for machinery placed on the EU market |
| Management systems | ISO 22000:2018; ISO/TS 22002-1 (PRPs for food manufacturing) | Hazard control plans (HACCP/OPRP); equipment suitability, cleaning, and maintenance |
| GFSI schemes | FSSC 22000, BRCGS Food Safety, SQF, IFS Food | Certification audits covering equipment design, CCP monitoring, calibration, and records |
| Hygienic design | EHEDG guidelines (e.g., Doc. 8, 10, 13) | Cleanability criteria and test methods; certification of components |
| Hygienic design | 3-A Sanitary Standards; NSF/ANSI 3; ANSI/NSF 14159-1 | US dairy and general food equipment sanitary criteria; meat and poultry equipment |
| Machinery hygiene | EN 1672-2, EN ISO 14159 | Hygiene requirements for design of food processing machinery |
| Enclosures | IEC 60529 (IP code), ISO 20653 (IP69K), NEMA 250 | Ingress protection for wash-down environments |
| Materials | EU 1935/2004, 21 CFR 174–178, NSF H1 / ISO 21469 (lubricants) | Food-contact suitability of seals, plastics, and lubricants |

**Key Points**

- Standards editions and certification scheme versions change regularly. [Unverified] Confirm the currently applicable edition of FSSC 22000, BRCGS, SQF, IFS, the PMO, and EHEDG documents with the certification body or regulator before design freeze.
- Regulations tell you *what outcome* is required; hygienic design standards tell you *how* hardware is built. The PLC engineer must satisfy both.
- Customer and site hygiene specifications are often stricter than the baseline standards and take precedence in project scope.

### HACCP Fundamentals for PLC Engineers

HACCP (Hazard Analysis and Critical Control Points) is the structured method behind nearly every food safety scheme. Its seven principles are:

1. Conduct a hazard analysis.
2. Determine the critical control points (CCPs).
3. Establish critical limits.
4. Establish monitoring procedures.
5. Establish corrective actions.
6. Establish verification procedures.
7. Establish record-keeping and documentation.

ISO 22000 distinguishes **CCPs** (controls with defined critical limits where loss of control requires product disposition) from **OPRPs** (operational prerequisite programs, controls managed by action criteria rather than critical limits). The distinction affects how strictly the PLC must enforce a limit and what the corrective action is.

```mermaid
flowchart TD
    A["Hazard analysis"] --> B["CCP / OPRP identified"]
    B --> C["Critical limit or action criterion defined"]
    C --> D["Instrument measures parameter"]
    D --> E["PLC compares value to limit"]
    E -->|"Within limit"| F["Record value, continue"]
    E -->|"Deviation"| G["Automatic corrective action: divert, stop, hold, reject"]
    G --> H["Alarm, operator acknowledgment, deviation record"]
    F --> I["Verification: calibration, audits, record review"]
    H --> I
    I --> J["Validation: evidence the control works"]
    J --> A
```

#### Typical CCPs and Their PLC Implementation

| Process Step | Hazard | Critical Parameter | Typical PLC Action on Deviation |
| --- | --- | --- | --- |
| HTST pasteurization | Pathogen survival | Temperature at holding tube outlet, holding time, pressure differential | Divert flow to balance tank (fail-safe) |
| Cooking / baking | Pathogen survival | Core or oven temperature, dwell time | Hold or re-route product, alarm |
| Retort / UHT sterilization | Spore survival | Temperature, time, $F_0$ value | Reject batch, hold for review |
| Chilling / cold storage | Pathogen growth | Temperature, time to reach target | Alarm, hold product |
| CIP (cleaning in place) | Residual soil, allergen, chemical | Time, temperature, concentration, flow | Extend or repeat step, lock out production start |
| Metal detection / X-ray | Physical contaminants | Detector sensitivity verified, reject confirmation | Stop line if reject not confirmed |
| Checkweighing / dosing | Labeling, formulation, allergen accuracy | Weight, recipe verification | Reject, stop |
| Allergen changeover | Cross-contact | Completed cleaning cycle, verification sign-off | Block start of next recipe |

### Hygienic Design Principles

Hygienic design standards share a common philosophy: *equipment must be cleanable to the required microbiological standard, must not contaminate the product, and must allow inspection and maintenance without compromising hygiene.* The following principles are synthesized from EHEDG, EN 1672-2, ISO 14159, and 3-A guidance:

1. **Cleanability.** Product-contact and splash-zone surfaces must be smooth, crevice-free, and drain freely.
2. **Material compatibility.** Materials must resist the product, cleaning chemicals, temperatures, and corrosion, and must be non-toxic and non-absorbent.
3. **Accessibility.** Surfaces must be reachable for inspection, cleaning, and disinfection, including behind and under equipment.
4. **No dead zones or niches.** Avoid pockets, dead legs, open threads, hollow bodies, and horizontal ledges where product or water can accumulate.
5. **Protection from the environment.** Enclosures and seals must keep water, product, and pests out and must not trap them.
6. **Drainability.** Surfaces must be sloped, with no pooling.
7. **Hygienic installation.** Equipment is mounted with adequate stand-off from walls and floors so cleaning reaches all sides.
8. **Compatible interfaces.** Sensors, connectors, and cable entries must keep the hygienic integrity of the equipment they are attached to.

#### Surface and Material Criteria

- **Stainless steel:** AISI 304 for general use, AISI 316L where chlorides, acids, or aggressive cleaners are present.
- **Product-contact roughness:** Commonly $R_a \le 0.8\ \mu\text{m}$ (about 32 µin in 3-A practice); confirm the exact requirement in the applicable standard and customer specification.
- **Elastomers and plastics:** Must be compliant with 21 CFR 177 (US) or Regulation (EC) 1935/2004 (EU) where product contact is possible. Typical choices include EPDM, FKM, and silicone, selected for the chemicals and temperatures involved.
- **Lubricants:** NSF H1 registered (incidental food contact) and preferably ISO 21469 certified (hygienic manufacture) wherever contact is conceivable.
- **Welds and finish:** Continuous, ground and polished welds; avoid tack welds, crevices, and exposed fasteners in food-contact and splash zones.

### Hygienic Design of PLC Hardware

#### Hygienic Zoning of Control Hardware

Sites often divide a plant into hygiene zones (commonly product/food zone, splash zone, and non-food zone). The four-tier view below is used for hardware placement decisions; site conventions vary.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img">
<title>Hygienic Zoning of PLC Hardware (svg_diagram)</title>
<rect width="760" height="430" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Hygienic Zoning of PLC Hardware (svg_diagram)</text>
<rect x="20" y="45" width="720" height="85" rx="6" fill="#f8d7da" stroke="#a94442" stroke-width="2" />
<text x="35" y="70" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Zone 1: Product contact and direct splash</text>
<text x="35" y="92" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hygienic RTDs, flow and pressure transmitters (EHEDG / 3-A), valve position sensors</text>
<text x="35" y="112" font-family="Arial, sans-serif" font-size="12" fill="#111111">316L, flush diaphragms, hygienic process connections, IP69K</text>
<rect x="20" y="140" width="720" height="85" rx="6" fill="#fff3cd" stroke="#8a6d3b" stroke-width="2" />
<text x="35" y="165" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Zone 2: Near product, wash-down exposure</text>
<text x="35" y="187" font-family="Arial, sans-serif" font-size="12" fill="#111111">IP69K M12 connectors, stainless IO-Link hubs and valve terminals, hygienic HMI</text>
<text x="35" y="207" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sealed cable glands, chemical-resistant cables, stainless fasteners</text>
<rect x="20" y="235" width="720" height="85" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="35" y="260" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Zone 3: Processing area, no product contact</text>
<text x="35" y="282" font-family="Arial, sans-serif" font-size="12" fill="#111111">Stainless wash-down enclosures (IP66 / IP69K, NEMA 4X), sloped tops, remote I/O</text>
<text x="35" y="302" font-family="Arial, sans-serif" font-size="12" fill="#111111">Wall stand-off, hygienic mounting feet, no cable trays above open product</text>
<rect x="20" y="330" width="720" height="85" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="35" y="355" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Zone 4: Remote / electrical room</text>
<text x="35" y="377" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC CPUs, switchgear, drives, servers, switches; climate-controlled, dry-cleaned</text>
<text x="35" y="397" font-family="Arial, sans-serif" font-size="12" fill="#111111">Preferred location for most control hardware; not hosed down</text>
</svg>

**Key Points**

- Prefer locating PLC CPUs, power supplies, drives, and switches in a dedicated electrical room (Zone 4) and bringing only rugged field devices into the processing area.
- Each device placed in a wash-down zone must be specified for the *actual* cleaning regime (pressure, temperature, chemicals), not only for a generic IP rating.

#### Enclosure Design Requirements

| Feature | Hygienic Requirement | Rationale |
| --- | --- | --- |
| Material | 316L (or 304) stainless steel, or compatible polymer | Corrosion resistance against chlorides and cleaning agents |
| Rating | IP66 / IP69K; NEMA 4X (NEMA 6P where submersion is possible) | Ingress protection under wash-down |
| Roof | Sloped (commonly 15° or more), no flat top | Prevents pooling and soil build-up |
| Seals | Continuous, food-compatible gasket in a groove; no foam-in-place gaps | Prevents ingress; resists degradation |
| Fasteners | Stainless, domed or sealed heads; no exposed threads | Eliminates niches |
| Hinges and latches | External hinges avoided or hygienic type; flush, cleanable latches | Prevents soil traps |
| Mounting | Stand-off or wall-bracket with open access for cleaning (commonly 100 to 150 mm; confirm in site hygiene specification) [Inference] | Allows cleaning behind the enclosure |
| Entries | Hygienic cable glands, sealed from the outside; unused entries plugged | Maintains IP rating |
| Thermal management | Closed-loop cooling (heat exchanger, vortex cooler, or filtered air conditioner), not open vents | Prevents ingress and contamination |
| Condensation | Heaters, breathers (e.g., pressure-equalizing membranes), drain provisions | Prevents internal moisture and corrosion |
| Interior | Cleanable layout; no components that rely on open ventilation | Reduces failures from moisture |

#### Ingress Protection Reference

| Rating | Protection | Notes |
| --- | --- | --- |
| IP65 | Dust-tight; low-pressure water jets | Dry or lightly cleaned areas |
| IP66 | Dust-tight; powerful water jets | Common minimum for wash-down |
| IP67 | Dust-tight; temporary immersion | Immersion is not the same as high-pressure jets |
| IP69K | Dust-tight; high-pressure, high-temperature spray (approximately 80 to 100 bar at about 80 °C, per ISO 20653 test) | Preferred for hose-down cleaning; IEC 60529 "IP69" is defined with different test parameters, so confirm which test the datasheet cites |

A device with only IP67 is **not** automatically suitable for wash-down. Immersion rating and high-pressure jet rating are separate tests.

#### Field Devices, HMIs, and Cabling

- **Sensors:** Select sensors with hygienic process connections (e.g., Tri-Clamp ISO 2852/DIN 32676, DIN 11864 aseptic fittings). Slotted-nut dairy fittings per DIN 11851 are generally regarded as less hygienic with standard gaskets, so consider hygienic-gasket variants. Prefer flush diaphragms for pressure and level and avoid dead legs on thermowells.
- **Certification:** EHEDG-certified or 3-A-authorized components reduce design-review effort.
- **Connectors and hubs:** Stainless-body, IP69K M12 connectors; IO-Link or fieldbus I/O modules in IP69K housings keep wiring short and sealed.
- **HMIs:** Stainless, flush-mounted IP69K panels, flat front, no gap between bezel and glass, glove-compatible touch. Avoid keyboards, USB ports, and open cutouts in wash-down areas.
- **Cabling:** Jackets (e.g., PUR or TPE variants) that resist the cleaning chemicals and temperatures; avoid PVC where fats, oils, or aggressive disinfectants are used unless validated. Route cabling on stand-off brackets and avoid cable trays that create horizontal ledges.
- **Pneumatics:** Use stainless or sealed valve terminals; route exhaust air away from open product; supply air quality per ISO 8573-1 where air may contact product.
- **Lighting and beacons:** Sealed, hygienic LED stack lights with smooth profiles.

### PLC Software Patterns for Food Safety

#### Design Rules

1. **Fail-safe default.** On power loss, air loss, communication loss, or invalid signal, the process must go to the safe state (e.g., flow diverts, valves close, heating stops). Use spring-return valves and de-energize-to-safe outputs where appropriate.
2. **Conservative evaluation.** When using redundant sensors for a CCP, evaluate against the less favorable value (e.g., the lower of two temperatures) and alarm on disagreement.
3. **Separate CCP logic.** Keep CCP enforcement in dedicated, clearly named function blocks with minimal dependencies, so validation and change control are easy.
4. **No bypass without authorization.** Overrides, force tables, and simulation modes must be access-controlled, time-limited, alarmed, and logged.
5. **Deterministic scan.** Run time-based calculations (hold timers, lethality integration) in a fixed-interval cyclic task so sample time is known.
6. **Deviation handling.** Every critical-limit violation produces an automatic action, an alarm, and a timestamped record linked to the batch or lot.
7. **Verified feedback.** Do not assume commanded actions occurred. Confirm with valve position feedback, reject confirmation sensors, and pump run-proving.

#### Example: HTST Flow Diversion Logic (Structured Text)

HTST pasteurization of milk is commonly specified at 72 °C for 15 seconds (verify current PMO and local regulations). The flow diversion valve (FDV) must be in the divert position whenever the legal temperature is not met, the pressure differential in the regenerator is not maintained, or the system cannot prove its condition. All numeric values below are illustrative and must be set and validated by the process authority.

```iecst
FUNCTION_BLOCK FB_FlowDiversion
VAR_INPUT
    xEnable            : BOOL;   // Pasteurizer in production mode
    rTempA_C           : REAL;   // Holding tube outlet RTD A
    rTempB_C           : REAL;   // Holding tube outlet RTD B (redundant)
    rPresTreated_kPa   : REAL;   // Regenerator, pasteurized side
    rPresRaw_kPa       : REAL;   // Regenerator, raw side
    xTimingPumpRun     : BOOL;   // Run-proven feedback
    xSensorBad         : BOOL;   // Aggregated signal-quality fault
END_VAR
VAR_OUTPUT
    xForward           : BOOL;   // TRUE = forward flow; FALSE = divert (valve springs to divert)
    iDivertReason      : INT;    // 0 = none; see code below
END_VAR
VAR CONSTANT
    rCutOut_C          : REAL := 72.0;   // Legal temperature (illustrative)
    rCutIn_C           : REAL := 72.5;   // Cut-in must not be below cut-out
    rMaxDev_K          : REAL := 0.5;    // Max allowed RTD disagreement (illustrative)
    rMinDeltaP_kPa     : REAL := 6.9;    // About 1 psi (verify current PMO)
    tStable            : TIME := T#3S;   // Stability time before forward flow
END_VAR
VAR
    rTempMin_C         : REAL;
    xTempDev           : BOOL;
    xPresOK            : BOOL;
    xDivertReq         : BOOL;
    xCutInOK           : BOOL;
    tonCutIn           : TON;
END_VAR

rTempMin_C := MIN(rTempA_C, rTempB_C);
xTempDev   := ABS(rTempA_C - rTempB_C) > rMaxDev_K;
xPresOK    := (rPresTreated_kPa - rPresRaw_kPa) >= rMinDeltaP_kPa;

xDivertReq := (NOT xEnable) OR xSensorBad OR xTempDev
              OR (NOT xPresOK) OR (NOT xTimingPumpRun)
              OR (rTempMin_C < rCutOut_C);

// Reason code (priority order)
IF NOT xEnable THEN            iDivertReason := 1;
ELSIF xSensorBad THEN          iDivertReason := 2;
ELSIF xTempDev THEN            iDivertReason := 3;
ELSIF NOT xPresOK THEN         iDivertReason := 4;
ELSIF NOT xTimingPumpRun THEN  iDivertReason := 5;
ELSIF rTempMin_C < rCutOut_C THEN iDivertReason := 6;
ELSE                           iDivertReason := 0;
END_IF;

xCutInOK := (rTempMin_C >= rCutIn_C) AND (NOT xDivertReq);
tonCutIn(IN := xCutInOK, PT := tStable);

IF xDivertReq THEN
    xForward := FALSE;          // Divert immediately
ELSIF tonCutIn.Q THEN
    xForward := TRUE;           // Forward only after stable cut-in
END_IF;
END_FUNCTION_BLOCK
```

**Key Points**

- The default state of `xForward` is `FALSE`, and any single fault forces diversion.
- Using `MIN` of two RTDs makes the evaluation conservative.
- Cut-in above cut-out provides hysteresis so the valve does not chatter.
- Jurisdictions and regulators may require independent recorder-controllers or approved devices for legal temperature control, and may not accept a general-purpose PLC as the sole means. Confirm requirements with the regulatory authority before relying on PLC logic alone.

#### Holding Tube Sizing

The holding time must be satisfied for the fastest-moving fluid element, not the average one. The mean velocity follows from flow rate and cross-section:

$$v_{avg} = \frac{Q}{A} = \frac{4Q}{\pi D^2}$$

The fastest element in turbulent flow is commonly approximated as about 1.2 times the mean velocity (the factor depends on the flow regime and the regulator's accepted method), so the minimum tube length for a required hold time $t$ is:

$$L = 1.2\, v_{avg}\, t$$

**Example**

For $Q = 5000\ \text{L/h} = 1.389\times10^{-3}\ \text{m}^3/\text{s}$, inner diameter $D = 0.0476\ \text{m}$, and required hold $t = 15\ \text{s}$:

- Area: $A = \frac{\pi}{4}(0.0476)^2 \approx 1.78\times10^{-3}\ \text{m}^2$
- Mean velocity: $v_{avg} \approx 0.78\ \text{m/s}$
- Fastest element: $\approx 0.94\ \text{m/s}$
- Length: $L \approx 0.94 \times 15 \approx 14.1\ \text{m}$

The Reynolds number confirms turbulence, using approximate properties $\rho = 1030\ \text{kg/m}^3$ and $\mu = 0.6\ \text{mPa·s}$:

$$Re = \frac{\rho v D}{\mu} \approx \frac{1030 \times 0.78 \times 0.0476}{0.0006} \approx 6.4\times10^{4}$$

Property values are approximate, and actual design must use validated data and regulator-accepted methods.

### Thermal Process Lethality Calculation

Thermal processes are described by the decimal reduction time $D_T$ (time at temperature $T$ for a one-log reduction) and the temperature-sensitivity constant $z$ (temperature change giving a tenfold change in $D$):

$$\log_{10} N_0 - \log_{10} N = \frac{t}{D_T}$$



$$D_T = D_{T_{ref}} \cdot 10^{\frac{T_{ref}-T}{z}}$$

The accumulated lethality (F-value) for a time-varying temperature is:

$$F_{T_{ref}}^{z} = \int_0^{t} 10^{\frac{T(\tau)-T_{ref}}{z}}\,d\tau$$

For canned low-acid foods, $T_{ref} = 121.1\ ^\circ\text{C}$ and $z = 10\ \text{K}$ give the familiar $F_0$ value. A PLC approximates the integral by summing at a fixed scan interval:

```iecst
// Executed in a fixed-interval cyclic task (rCycle_s = task period in seconds)
rLethalRate := EXPT(10.0, (rTemp_C - rTref_C) / rZ_K);
rF_min      := rF_min + rLethalRate * (rCycle_s / 60.0);

IF rF_min >= rF_Target_min THEN
    xLethalityMet := TRUE;
END_IF;
```

**Key Points**

- The temperature input must come from a validated sensor location representing the *coldest point* of the product, determined by heat-penetration studies.
- A process authority sets $T_{ref}$, $z$, and the target F-value. The PLC only executes the validated recipe.
- Sensor response time and the scan period must be small relative to temperature change rates.

### CIP: Cleaning in Place

Cleaning effectiveness is classically described by the four factors of **Sinner's circle**: chemical action (concentration), temperature, mechanical action (flow velocity or spray coverage), and time. The PLC's job is to guarantee all four are met for the validated duration.

#### Typical Sequence

1. Pre-rinse (water, remove gross soil)
2. Alkaline wash (caustic, typically hot)
3. Intermediate rinse
4. Acid wash (to remove mineral deposits)
5. Final rinse (verify neutral conductivity or pH)
6. Sanitize or hot-water flush (where applicable)

#### Flow Velocity and Turbulence

Turbulent flow provides the mechanical scrubbing. A commonly cited target velocity for CIP in pipework is at least 1.5 m/s, with Reynolds number well above 10,000 (the exact criteria depend on the circuit and validation).

**Example**

Hot water at about 70 °C ($\rho \approx 978\ \text{kg/m}^3$, $\mu \approx 0.4\ \text{mPa·s}$) in a pipe with $D = 0.0476\ \text{m}$ at $v = 1.5\ \text{m/s}$:

$$Re \approx \frac{978 \times 1.5 \times 0.0476}{0.0004} \approx 1.7\times10^{5}$$

This is strongly turbulent.

#### CIP Step Verification Block

```iecst
FUNCTION_BLOCK FB_CIPStep
VAR_INPUT
    xStart            : BOOL;
    rTemp_C           : REAL;
    rCond_mScm        : REAL;   // Conductivity as proxy for concentration
    rFlow_Lpm         : REAL;
    rTempMin_C        : REAL;
    rCondMin_mScm     : REAL;
    rCondMax_mScm     : REAL;
    rFlowMin_Lpm      : REAL;
    tHoldRequired     : TIME;   // Required continuous in-spec time
    tStepTimeout      : TIME;   // Maximum allowed step duration
END_VAR
VAR_OUTPUT
    xComplete         : BOOL;
    xFailed           : BOOL;
    tHoldElapsed      : TIME;
END_VAR
VAR
    xInLimits         : BOOL;
    tonHold           : TON;
    tonTimeout        : TON;
END_VAR

xInLimits := (rTemp_C >= rTempMin_C)
         AND (rCond_mScm >= rCondMin_mScm)
         AND (rCond_mScm <= rCondMax_mScm)
         AND (rFlow_Lpm >= rFlowMin_Lpm);

// Hold timer restarts whenever any parameter leaves its limits
tonHold(IN := xStart AND xInLimits, PT := tHoldRequired);
tonTimeout(IN := xStart AND (NOT tonHold.Q), PT := tStepTimeout);

xComplete    := tonHold.Q;
xFailed      := tonTimeout.Q AND (NOT tonHold.Q);
tHoldElapsed := tonHold.ET;
END_FUNCTION_BLOCK
```

Restarting the hold timer on any excursion is a conservative policy. Some validated procedures allow accumulated time or pause-and-resume behavior, and that choice must come from the validated cleaning procedure.

#### Cross-Contamination Prevention

- Use **mixproof (double-seat) valves** or **double block-and-bleed** arrangements wherever product and cleaning solutions share adjacent piping.
- Program **route verification**: before a CIP step, confirm all required valve positions via proximity feedback, and block start if any feedback disagrees with the command.
- Detect **leakage** on leak-detection ports and alarm.
- Prevent **production start** until the latest required CIP cycle is complete and within its allowed hold time.
- Use ISA-88-style phases and recipes to keep cleaning programs consistent and auditable.

### Allergen Management and Changeover

- Define allergen status per recipe and per line in the recipe database.
- Require a completed **allergen-cleaning cycle** (and sign-off where verification by swab or ELISA is required) before a changeover from an allergen-containing recipe to an allergen-free one.
- Lock the start of the next batch until the cleaning record is complete.
- Store allergen status and cleaning-completion state in retained memory or a database so power cycles do not lose it.

### Foreign Body Control and Rejection

Metal detectors, X-ray inspection, vision systems, and checkweighers are frequent CCPs or OPRPs. The PLC integration must prove that detection leads to physical removal of the product.

- **Reject confirmation:** A sensor on the reject bin or reject path must confirm each rejection within a defined time window. If no confirmation arrives, stop the line and alarm.
- **Bin-full and door-open interlocks:** The reject system must not operate with a full or open collection bin.
- **Sensitivity verification:** Scheduled challenge tests using certified test pieces are logged. The PLC can prompt for tests at defined intervals and block production if overdue.
- **Fail-safe reject:** On detector fault or communication loss, treat product as rejected or stop the line (validated policy).
- **Traceability:** Link each reject event to lot and time.

### Records, Data Integrity, and Audit Trail

Records are evidence that controls operated. Auditors typically sample monitoring records, alarm and deviation logs, corrective actions, calibration certificates, and cleaning records.

#### Record Requirements

- Record CCP values at defined intervals plus every deviation, with timestamp, batch or lot ID, and the corrective action taken.
- Use time-synchronized clocks (for example NTP) so records from multiple devices align.
- Protect records against unauthorized modification: role-based access, individual logins, change logs, and secure backup.
- Retain records for the period required by the regulation, scheme, and customer (for instance, FSMA preventive controls generally require at least two years; verify the applicable retention period).
- Follow ALCOA+ principles (attributable, legible, contemporaneous, original, accurate, plus complete, consistent, enduring, available).
- 21 CFR Part 11 applicability depends on the predicate rule. [Unverified] FSMA's Part 117 contains its own electronic-records provisions and exempts records established under that part from Part 11, but other FDA-regulated records may still fall under Part 11. Confirm with regulatory and quality teams.

**Output**

A sample CCP monitoring record exported from a data logger or historian:



```
timestamp,batch_id,ccp,parameter,value,unit,limit,status,fdv_state,operator,action
2026-11-19T08:15:02Z,B20261119-03,CCP1,HoldTemp_min,72.6,C,>=72.0,OK,FORWARD,,
2026-11-19T08:15:03Z,B20261119-03,CCP1,DeltaP,18.2,kPa,>=6.9,OK,FORWARD,,
2026-11-19T08:42:17Z,B20261119-03,CCP1,HoldTemp_min,71.8,C,>=72.0,DEVIATION,DIVERTED,,Auto-divert
2026-11-19T08:44:51Z,B20261119-03,CCP1,HoldTemp_min,72.7,C,>=72.0,OK,FORWARD,jdelacruz,Deviation reviewed, product diverted volume recorded
```

### Food Defense and Cybersecurity

- FSMA's Intentional Adulteration rule (21 CFR Part 121) identifies actionable process steps whose compromise could cause widespread harm, which includes control systems for those steps. Restrict physical and logical access to those controllers.
- Use authenticated accounts, least-privilege roles, and network segmentation per IEC 62443 principles.
- Disable unused ports and services, lock PLC mode switches, and log project downloads, mode changes, and setpoint edits for CCP-related parameters.
- Treat CCP parameters (critical limits, cut-in and cut-out values) as protected data requiring authorized change control, not routine operator-editable setpoints.

### Verification, Validation, and Change Control

| Activity | Purpose | PLC-Specific Examples |
| --- | --- | --- |
| Validation | Prove the control measure is capable of achieving the hazard control | Heat-penetration study, microbiological challenge, cleaning validation, process authority letter |
| Verification | Confirm the control is operating as designed | Calibration of CCP instruments, record review, internal audit, alarm tests |
| Qualification (IQ/OQ/PQ) | Document installation, operation, and performance | Wiring and instrument checks, logic tests, runs under production conditions |
| FAT / SAT | Test at supplier and on site | Simulated deviations, fail-safe behavior on power and air loss |
| Change control | Ensure modifications do not silently invalidate food safety | Impact assessment, revalidation, versioned program backups, approval signatures |

#### Recommended Test Cases for CCP Logic

| Test | Expected Result |
| --- | --- |
| Temperature below cut-out while flowing | Immediate divert, alarm, record |
| One RTD disconnected or out of range | Divert, sensor-fault alarm |
| RTD disagreement beyond limit | Divert, disagreement alarm |
| Treated-side pressure drops below required differential | Divert, alarm |
| Timing pump stops | Divert |
| Loss of control power or compressed air | Valve spring returns to divert |
| PLC stop or communication loss | Outputs go to safe state |
| Attempt to change a critical limit without authorization | Change denied and logged |
| Restart after power loss | System starts in divert and does not resume forward flow until conditions are proven |

#### Instrument Calibration

- Use traceable reference standards and a defined calibration interval for each CCP instrument.
- Calibrate the full loop (sensor, transmitter, input module, scaling) where practical.
- Record as-found and as-left values. An out-of-tolerance as-found result triggers product impact assessment back to the last good calibration.

### Common Pitfalls

- Specifying IP67 devices for high-pressure wash-down where IP69K is needed.
- Using open-vented enclosure cooling in a wash-down area.
- Allowing sensors with dead legs, crevices, or non-hygienic fittings in product-contact lines.
- Relying on a single sensor for a CCP without redundancy or diagnostics.
- Forgetting that valves and conveyors may fail to a *non-safe* state on air or power loss.
- Using operator-editable setpoints for critical limits.
- Treating alarms as acknowledged-only events without recording corrective action.
- Making program changes without revalidation.
- Mounting cabinets flush to walls, creating uncleanable gaps.
- Using lubricants, gaskets, or cables with no food-compatibility evidence.
- Assuming a hygienic component certificate applies to a different configuration or gasket than the one tested.

### Implementation Checklist

1. Obtain the site HACCP plan and hygiene specification; list every CCP and OPRP involving automation.
2. Classify devices by hygienic zone and select enclosure, sensor, and cable types accordingly.
3. Choose EHEDG or 3-A compliant components for product-contact and splash zones.
4. Define fail-safe states for every actuator tied to a CCP.
5. Implement CCP logic in isolated, version-controlled function blocks with redundant measurement and diagnostics.
6. Implement CIP sequencing with route verification, mixproof interlocks, and production lockout until cleaning is complete.
7. Design data logging, alarms, and records with audit trails and secure time synchronization.
8. Restrict access to critical limits, mode switches, and program downloads.
9. Prepare IQ/OQ/PQ protocols, FAT/SAT scripts, and calibration plans.
10. Establish change control that triggers revalidation for any modification affecting a CCP.

**Conclusion**

Food safety and hygienic design standards shape both the PLC's logic and its physical form. The logic enforces validated critical limits, fails safe, proves actions occurred, and produces trustworthy records. The hardware is specified for the real cleaning regime, kept out of product zones where possible, and designed so it can be cleaned and inspected. Because standards editions, certification schemes, and local regulations change, always confirm current requirements with the regulator, certification body, and the site's food safety team before finalizing design.

**Related Topics**

- HACCP plan development and CCP/OPRP determination
- ISA-88 batch control for cleaning and recipe management
- PackML and packaging line state models
- EHEDG certification testing and cleanability test methods
- IEC 62443 industrial cybersecurity
- Functional safety (IEC 61508, ISO 13849) alongside food safety
- Calibration management and measurement uncertainty
- Electronic records, ALCOA+ data integrity, and audit trail design
- Allergen cleaning validation and ELISA verification
- Sanitary piping, valves, and mixproof valve architectures
- Industrial wash-down HMI and enclosure selection