## Burner Management Systems (NFPA 85 and NFPA 86)


### Purpose and Scope

A **Burner Management System (BMS)** is the safety system that starts, supervises, and shuts down fuel-fired combustion equipment so that an uncontrolled accumulation of unburned fuel cannot ignite inside a furnace, firebox, oven, or boiler. The central hazard is the **furnace explosion**: fuel enters an enclosed volume without being burned continuously, mixes with air inside the flammable range, and meets an ignition source. The result is a rapid pressure rise (or, in large boilers, an implosion after a fan or fuel trip).

A BMS is implemented with flame detectors, pressure and flow switches, safety shutoff valves, a **logic solver** (a listed flame safeguard controller or a safety-rated PLC), and operator interfaces. Two NFPA documents are the most widely applied prescriptive standards:

- **NFPA 85, Boiler and Combustion Systems Hazards Code**: boilers, stokers, fluidized-bed boilers, pulverized fuel systems, and heat recovery steam generators (HRSG).
- **NFPA 86, Standard for Ovens and Furnaces**: industrial heat-processing equipment (Class A, B, C, and D ovens and furnaces).

This content covers standards selection, combustion hazard fundamentals, the sequence of operation, permissives and trips, fuel train design, flame supervision, logic solver and PLC implementation, the relationship to IEC 61511 SIL verification, testing, maintenance, and common failure causes. Edition-specific numbers (purge volumes, trial-for-ignition times, flame failure response times, valve proving thresholds) change between editions and depend on fuel, burner, and jurisdiction. Always verify against the edition adopted by the **Authority Having Jurisdiction (AHJ)**, the burner manufacturer's instructions, and the controller's safety manual.

### Governing Standards and Related Documents

| Document | Scope and Relevance |
| --- | --- |
| NFPA 85 | Boiler and combustion systems hazards: single burner, multiple burner, stoker, fluidized-bed, pulverized fuel, HRSG |
| NFPA 86 | Ovens and furnaces (Class A, B, C, D); combustion safeguards, purge, ventilation, special atmospheres |
| NFPA 87 | Fluid heaters (process heaters) |
| ASME CSD-1 | Controls and safety devices for automatically fired boilers (commonly applied to smaller boilers below the NFPA 85 size threshold) |
| NFPA 54 / NFPA 31 | Fuel gas code and oil-burning equipment installation |
| API 556 / API 560 | Fired heaters in refinery and petrochemical service (process-industry practice) |
| IEC 61511 / ISA-84 | SIS lifecycle and SIL verification; can be applied alongside or in support of prescriptive codes |
| IEC 61508 | Functional safety of electrical, electronic, and programmable systems |
| UL 372, UL 1998, FM Approvals 7605 / 7610 | Listing and approval of primary safety controls, combustion safeguards, flame sensing, and safety software (listing and approval programs vary) |
| EN 746-2 | European safety requirements for industrial thermoprocessing equipment combustion systems |
| IEC 62443 | Industrial cybersecurity |

**Key Points**

- NFPA 85 and NFPA 86 are **prescriptive**: they specify required interlocks, sequences, and equipment. IEC 61511 is **performance-based**: it requires a hazard analysis, SIL targets, and verification. Many sites satisfy both.
- NFPA codes are revised on a cycle of a few years. Existing installations are generally governed by the edition in force at design, plus any retroactive provisions and the site's own policy.
- Use of programmable logic for combustion safety is allowed under conditions in each standard (for example, listed or certified safety-rated equipment, independence from non-safety control, and documented testing). [Unverified: exact wording and any SIL expectation depend on the standard edition and AHJ.]

### Choosing the Applicable Standard

```mermaid
flowchart TD
    A[Fuel-fired heat equipment] --> B{Steam or hot water boiler or HRSG}
    B -- Yes --> C{Fuel input at or above about 12.5 MMBtu per hour}
    C -- Yes --> D[NFPA 85]
    C -- No --> E[ASME CSD-1 and local code]
    B -- No --> F{Industrial oven or furnace for heating products}
    F -- Yes --> G[NFPA 86 - determine Class A, B, C, or D]
    F -- No --> H{Fluid heater or fired process heater}
    H -- Yes --> I[NFPA 87 or API 556 and 560]
    H -- No --> J[Consult AHJ and applicable code]
```

#### NFPA 85 versus NFPA 86

| Aspect | NFPA 85 | NFPA 86 |
| --- | --- | --- |
| Typical equipment | Utility and industrial boilers, HRSG duct burners, stokers, pulverized fuel | Ovens, dryers, kilns, heat-treat furnaces, thermal oxidizers (depending on classification) |
| Primary hazard | Furnace explosion and implosion, large fuel inventories | Fuel hazard plus hazards from process materials (solvent vapors, special atmospheres) |
| Trip philosophy | **Master Fuel Trip (MFT)** with defined initiating conditions | Safety interlocks and combustion safeguards, with purge and flame supervision |
| Purge basis | Furnace and gas-passage volume changes at a minimum airflow fraction, with a minimum time (commonly cited) | Volume changes of the work chamber and associated ductwork (commonly cited as four volume changes) |
| Process-side hazards | Not a primary focus | Ventilation to keep vapors below a fraction of the lower flammable limit (LFL); special atmosphere handling |
| Hardware | Hardwired manual trip, MFT relay or equivalent, burner-level flame supervision | Combustion safeguards, safety shutoff valves, excess temperature limit controller, airflow proving |

[Unverified: purge criteria, applicability thresholds, and terminology vary by edition; confirm against the adopted edition.]

### Combustion Hazard Fundamentals

#### Flammable Range and Mixture

For natural gas (mostly methane), the flammable range in air at ambient conditions is roughly 5 to 15 percent by volume. A fuel-air mixture inside this range ignites readily. A BMS keeps the furnace from ever holding such a mixture unless a verified ignition source and stable flame are present.

Stoichiometric combustion of methane:

$$CH_4 + 2O_2 \rightarrow CO_2 + 2H_2O$$

With air at roughly 21 percent oxygen by volume, the stoichiometric air requirement is about 9.5 volumes of air per volume of methane.

#### Excess Air

Firing with air in excess of stoichiometric prevents unburned fuel from accumulating. A commonly used estimate from dry flue gas oxygen (complete combustion, no leaks) is:

$$\� \approx \frac{O_2}{21 - O_2} \times 100$$

where $O_2$ is the measured dry flue gas oxygen percentage. Fuel-rich firing (insufficient air) produces carbon monoxide and unburned fuel, which is a primary explosion precursor.

#### Heat Input

Burner heat input is the fuel flow multiplied by its heating value:

$$Q_{in} = \dot{V}_{fuel} \times HHV$$

**Example**

A boiler burns natural gas at 12,500 scfh with a higher heating value of 1,000 Btu/scf.

$$Q_{in} = 12{,}500 \times 1{,}000 = 12.5 \times 10^{6}\ \text{Btu/h}$$

**Output**

$Q_{in} = 12.5$ MMBtu/h, which is at the commonly cited boundary where NFPA 85 begins to apply to boilers. Equipment below this threshold commonly falls under ASME CSD-1 or local code. [Unverified: confirm thresholds against the adopted editions and local regulations.]

#### Why Purge Matters

An unburned fuel pocket may remain in the furnace after a failed light-off or a trip. Purging with air displaces it before any ignition source is introduced. The purge time to achieve $N$ volume changes of a chamber of volume $V$ at airflow $Q$ is:

$$t_{purge} = \frac{N \cdot V}{Q}$$

The applied purge time is the larger of the calculated time and any minimum time specified by the standard or manufacturer, with airflow proven throughout.

**Example (boiler)**

Furnace and gas-passage volume $V = 40{,}000\ \text{ft}^3$, required $N = 5$ volume changes, full-load airflow 150,000 acfm, purge at 25 percent of full load ($Q = 37{,}500$ acfm), minimum purge time 5 minutes.

$$t_{purge} = \frac{5 \times 40{,}000}{37{,}500} = 5.33\ \text{min} = 320\ \text{s}$$

**Output**

The calculated 320 s exceeds the 300 s minimum, so 320 s governs. [Inference: the 25 percent airflow, 5 volume change, and 5 minute figures are commonly cited for boilers but must be confirmed against the applicable edition and boiler type.]

**Example (oven)**

Oven volume $V = 2{,}500\ \text{ft}^3$, $N = 4$ volume changes, purge airflow $Q = 6{,}000$ scfm.

$$t_{purge} = \frac{4 \times 2{,}500}{6{,}000} = 1.67\ \text{min} = 100\ \text{s}$$

**Output**

100 s, subject to any minimum time and manufacturer requirements.

#### Furnace Pressure Excursions

- **Explosion**: ignition of an accumulated mixture produces a pressure spike.
- **Implosion** (large boilers): sudden loss of flame or a large fan or fuel trip cools gases rapidly, creating strongly negative furnace pressure. NFPA 85 addresses structural design and draft control for this event, and BMS design includes furnace pressure trips for it.

### BMS Functions and Sequence of Operation

A BMS performs five core functions:

1. **Permissive verification**: confirm that conditions for start are met (fuel valves proven closed, airflow available, limits healthy).
2. **Pre-ignition purge**: displace combustibles at proven airflow for the required time.
3. **Ignition and flame establishment**: light the pilot (or ignitor), prove flame within a limited **Trial For Ignition (TFI)**, then admit main fuel and prove main flame within a limited period.
4. **Run-time supervision**: continuously supervise flame, airflow, fuel pressure, and limits, and trip on abnormal conditions.
5. **Shutdown**: close fuel valves (with the vent valve opening), optionally post-purge, and lock out until reset when a trip has occurred.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> PurgePermissive: Start request and limits OK
    PurgePermissive --> Purge: Dampers in purge position and valves proven closed
    Purge --> PurgeComplete: Purge time elapsed with airflow proven
    Purge --> Purge: Airflow lost - timer restarts
    PurgeComplete --> PilotTrial: Light-off permissives OK
    PilotTrial --> MainTrial: Pilot flame proven
    PilotTrial --> Lockout: Pilot not proven within TFI
    MainTrial --> Run: Main flame proven
    MainTrial --> Lockout: Main flame not proven
    Run --> Lockout: Flame loss or trip condition
    Run --> PostPurge: Normal stop
    PostPurge --> Idle: Post-purge complete
    Lockout --> Idle: Manual reset after conditions clear
```

**Key Points**

- A failed light-off or a trip requires a **full repurge** before another ignition attempt. Repeated "retries" without purge are a classic explosion cause.
- Trip response is **latched**: a trip locks out and needs a deliberate manual reset, never an automatic one.
- Some standards permit specific exemptions (for example, relighting in a furnace above a stated temperature under defined conditions). These exemptions are narrow and edition-specific. [Unverified: confirm conditions against NFPA 86 and the adopted edition before relying on any purge exemption.]

### Permissives, Interlocks, and Trips

#### Typical Light-Off Permissives

| Permissive | Reason |
| --- | --- |
| All fuel safety shutoff valves proven closed (proof-of-closure or valve proving passed) | Prevent fuel entering the furnace before purge |
| Combustion air flow proven at purge rate and then at light-off rate | Ensure displacement of combustibles and proper mixing |
| Fuel pressure within high and low limits | Stable ignition and stable burner operation |
| Limit chain healthy (excess temperature, water level, exhaust and circulation fans, door position as applicable) | Prevent ignition into an unsafe state |
| No flame signal present before ignition | Detect false flame or detector failure (otherwise lockout) |
| Purge completed | Remove accumulated combustibles |

#### NFPA 85-Style Master Fuel Trip Conditions (Typical Examples)

Initiators commonly include:

- Loss of all flame (or loss of flame at a burner in a single-burner boiler)
- Loss of forced draft or induced draft fan, or air flow below the minimum
- Furnace pressure high-high or low-low
- Low drum water level (or low-low water level)
- Fuel supply pressure high or low beyond limits
- Loss of control power or BMS logic fault
- Manual MFT pushbutton
- Excessive time for light-off sequence or burner-specific failure conditions

[Unverified: the specific required MFT initiators vary by boiler type, fuel, and edition. Use the standard's chapter for the exact boiler configuration.]

On an MFT, all fuel valves close, the ignition source is removed, and the system latches until a purge and reset are completed. A **hardwired manual trip** that actuates the MFT independently of the logic solver is a common requirement for large boilers. [Unverified: verify the exact requirement for the applicable edition.]

#### NFPA 86-Style Interlocks (Typical Examples)

| Interlock | Notes |
| --- | --- |
| Low fuel gas pressure | Prevents unstable flame and flashback |
| High fuel gas pressure | Prevents over-firing and flame lift-off |
| Combustion air flow low | Prevents fuel-rich operation |
| Exhaust and recirculation fan failure | Preserves ventilation and mixing |
| Excess temperature limit controller (ETLC) | Independent high-temperature protection separate from the operating controller |
| Flame failure | Trips on loss of supervised flame within the flame failure response time |
| Solvent vapor concentration (LFL monitoring) where used | Maintains vapor below a safe fraction of LFL |
| Special atmosphere flow and pressure (Class C) | Prevents air ingress or atmosphere loss |
| Door, conveyor, or process interlocks where hazard-related | Prevents unsafe operation of the process |

### Fuel Train Design

#### Double Block and Bleed Arrangement

The main gas fuel train commonly uses **two safety shutoff valves (SSOVs) in series with a normally open vent valve between them**. When the SSOVs are closed, the vent valve opens, so leakage past the upstream valve discharges to a safe location instead of passing through the downstream valve into the furnace.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="Arial, Helvetica, sans-serif">
<title>Gas Fuel Train Schematic (svg_diagram)</title>
<rect x="0" y="0" width="800" height="300" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Gas Fuel Train Schematic (svg_diagram)</text>

<line x1="30" y1="150" x2="650" y2="150" stroke="#333333" stroke-width="4" />
<polygon points="22,140 36,150 22,160" fill="#333333" />
<text x="30" y="128" font-size="11" fill="#111111">Gas supply</text>

<polygon points="62,138 98,162 98,138 62,162" fill="#eeeeee" stroke="#333333" stroke-width="2" />
<text x="80" y="188" text-anchor="middle" font-size="11" fill="#111111">Manual</text>
<text x="80" y="201" text-anchor="middle" font-size="11" fill="#111111">shutoff</text>

<rect x="125" y="136" width="40" height="28" fill="#eeeeee" stroke="#333333" stroke-width="2" />
<text x="145" y="188" text-anchor="middle" font-size="11" fill="#111111">Strainer</text>

<circle cx="225" cy="150" r="16" fill="#eeeeee" stroke="#333333" stroke-width="2" />
<text x="225" y="188" text-anchor="middle" font-size="11" fill="#111111">Regulator</text>

<line x1="280" y1="150" x2="280" y2="100" stroke="#333333" stroke-width="2" />
<rect x="262" y="76" width="36" height="24" fill="#dbeafe" stroke="#333333" stroke-width="2" />
<text x="280" y="93" text-anchor="middle" font-size="11" fill="#111111">PSL</text>

<rect x="330" y="132" width="44" height="36" fill="#fde2e0" stroke="#333333" stroke-width="2" />
<text x="352" y="154" text-anchor="middle" font-size="11" fill="#111111">SSOV 1</text>

<line x1="410" y1="150" x2="410" y2="100" stroke="#333333" stroke-width="2" />
<rect x="392" y="76" width="36" height="24" fill="#dbeafe" stroke="#333333" stroke-width="2" />
<text x="410" y="93" text-anchor="middle" font-size="11" fill="#111111">VPS</text>
<line x1="410" y1="150" x2="410" y2="200" stroke="#333333" stroke-width="2" />
<rect x="392" y="200" width="36" height="24" fill="#fff3cd" stroke="#333333" stroke-width="2" />
<text x="410" y="217" text-anchor="middle" font-size="11" fill="#111111">Vent</text>
<line x1="410" y1="224" x2="410" y2="244" stroke="#333333" stroke-width="2" />
<text x="410" y="258" text-anchor="middle" font-size="11" fill="#111111">To safe location</text>

<rect x="446" y="132" width="44" height="36" fill="#fde2e0" stroke="#333333" stroke-width="2" />
<text x="468" y="154" text-anchor="middle" font-size="11" fill="#111111">SSOV 2</text>

<line x1="530" y1="150" x2="530" y2="100" stroke="#333333" stroke-width="2" />
<rect x="512" y="76" width="36" height="24" fill="#dbeafe" stroke="#333333" stroke-width="2" />
<text x="530" y="93" text-anchor="middle" font-size="11" fill="#111111">PSH</text>

<polygon points="567,138 603,162 603,138 567,162" fill="#eeeeee" stroke="#333333" stroke-width="2" />
<text x="585" y="188" text-anchor="middle" font-size="11" fill="#111111">Flow control</text>
<text x="585" y="201" text-anchor="middle" font-size="11" fill="#111111">valve</text>

<rect x="650" y="125" width="70" height="50" fill="#eeeeee" stroke="#333333" stroke-width="2" />
<text x="685" y="154" text-anchor="middle" font-size="12" fill="#111111">Burner</text>
<polygon points="720,150 765,132 765,168" fill="#f59e0b" stroke="#b45309" stroke-width="2" />
<text x="400" y="286" text-anchor="middle" font-size="11" fill="#111111">Double block and bleed: vent valve normally open between SSOV 1 and SSOV 2; VPS proves valve tightness</text>
</svg>

#### Component Notes

| Component | Function and Design Notes |
| --- | --- |
| Manual shutoff valve | Positive isolation for maintenance, locked out and tagged during work |
| Strainer / filter | Protects valve seats from debris that would cause leakage |
| Pressure regulator | Stabilizes supply pressure to the burner's required range |
| Low pressure switch (PSL) | Trip on loss of fuel pressure; setting based on burner stable range |
| High pressure switch (PSH) | Trip on excessive pressure; commonly located downstream of the regulator |
| SSOV 1 and SSOV 2 | Fast-closing, fail-closed valves, listed or approved for the service, with proof-of-closure where required |
| Vent valve | Normally open, closes when SSOVs are energized; vent piping must discharge to a safe location |
| Valve proving system (VPS) | Pressure-based leak test of the SSOVs before or after firing; required for certain fuel train configurations (thresholds are edition-dependent) |
| Flow control valve | Modulates firing rate; **not** a safety shutoff device |

**Key Points**

- Safety shutoff valves must be **fail-closed**, typically spring-return, and de-energize to close. Positive indication of closure (proof-of-closure limit switch) supports the "valves proven closed" permissive.
- A modulating control valve must never be relied on as a shutoff, because its leakage is not designed to a tight shutoff class.
- Vent piping is routed outdoors to a safe location and sized to avoid back-pressure that would impair venting.
- For oil firing, additional interlocks apply (atomizing medium pressure, oil pressure and temperature, oil line purge after shutdown).

### Flame Detection and Supervision

#### Detector Technologies

| Technology | Principle | Typical Use | Considerations |
| --- | --- | --- | --- |
| Ultraviolet (UV) | Detects UV radiation from the flame | Gas and light oil burners | Self-checking types needed for continuous operation; can respond to spark ignition or hot refractory depending on type |
| Infrared (IR) | Detects flame flicker in infrared | Oil, coal, and heavier fuels | Can be affected by hot refractory glow, so flicker-frequency discrimination is used |
| Flame rod (ionization) | Flame conducts a small current through a rectifying circuit | Gas pilots and small burners | Needs a good ground path and suitable placement in the flame |
| UV/IR combination | Requires agreement of two technologies | Where false-signal discrimination matters | More complex; follow manufacturer guidance |

#### Design Principles

- **Self-checking** or periodically checked detectors are used where the burner runs continuously, so that a failed-safe detector fault (reading "flame present" with no flame) is revealed.
- **Scanner sighting** must discriminate the supervised flame from adjacent burners and from hot refractory. Poor sighting is a leading cause of false "flame present" signals and unsafe operation.
- **Flame failure response time (FFRT)** is the maximum time from loss of flame to the fuel valves beginning to close. It is a combination of detector amplifier response and logic. A figure on the order of a few seconds is commonly specified. [Unverified: exact FFRT limits are edition- and equipment-specific.]
- Where a PLC does the logic, the flame signal typically comes from a **listed flame safeguard amplifier or relay**, and the PLC logic reads its output. The PLC scan time and the flame safeguard response must fit within the required FFRT.
- **Pilot and main flame** are supervised separately during light-off so that a main flame is not credited when only the pilot is present.

### Logic Solver Options and Architecture

#### Options

| Option | Description | Typical Use |
| --- | --- | --- |
| Packaged flame safeguard controller | Listed, pre-engineered microprocessor or relay-based controller with fixed sequence | Single burners, ovens, small boilers |
| Modular BMS (relay or listed modular logic) | Flexible listed modules with configurable sequences | Mid-size furnaces and boilers |
| Safety PLC-based BMS | Certified safety PLC with application logic, sometimes combined with listed flame amplifiers | Large boilers, multi-burner systems, complex furnaces |
| Non-safety PLC plus hardwired safety chain | Standard PLC for sequencing and HMI, hardwired safety relays and listed flame safeguard for the safety functions | Common in ovens and furnaces where permitted |

#### Architectural Principles

- **Independence from the BPCS**: combustion control (fuel-air ratio, temperature) and combustion safety are separate. A control failure must not defeat a trip.
- **Hardwired path to final elements**: the trip path to SSOVs and the vent valve typically does not depend on communications networks.
- **Hardwired manual trip** pushbuttons placed at the operator station and local to the equipment.
- **Redundant or diverse monitoring** of critical measurements (for example, separate switches or transmitters for fuel pressure and airflow) as required by risk and SIL analysis.
- **Fail-safe wiring**: de-energize to trip for SSOVs, with open-circuit and loss-of-power resulting in closure.

```mermaid
flowchart LR
    subgraph Field[Field Devices]
        FS[Flame Scanners and Amplifiers]
        PS[Fuel Pressure Switches]
        AF[Airflow Switch or Transmitter]
        LIM[Limit Devices - ETLC, Water Level, Door]
        MT[Manual Trip Pushbutton]
    end
    subgraph Logic[BMS Logic Solver]
        IN[Safety Inputs]
        SEQ[Sequence and Interlock Logic]
        MFT[Trip Latch and Reset]
        OUT[Safety Outputs]
    end
    subgraph Final[Final Elements]
        V1[SSOV 1 and SSOV 2]
        VV[Vent Valve]
        IG[Ignitor and Pilot Valve]
        DMP[Air Damper and Fan Interface]
    end
    FS --> IN
    PS --> IN
    AF --> IN
    LIM --> IN
    MT --> IN
    MT -. hardwired .-> OUT
    IN --> SEQ --> MFT --> OUT
    OUT --> V1
    OUT --> VV
    OUT --> IG
    SEQ --> DMP
    SEQ <--> HMI[Operator Interface and Alarms]
    SEQ <--> BPCS[Combustion Control - ratio and temperature]
```

### Boiler-Specific Considerations (NFPA 85)

- **Single burner boilers**: supervised by one burner management sequence. Loss of flame trips the MFT.
- **Multiple burner boilers**: individual **burner light-off sequences** with burner-level flame supervision, coordination of burner valves, and an MFT for furnace-wide events. Rules cover which burners may be lit and in what circumstances, and light-off must not take place when the furnace is operating outside defined conditions.
- **Draft control and furnace pressure**: furnace pressure measurement (often 2oo3 transmitters on large units) supports high and low pressure trips and implosion protection.
- **Drum level and feedwater**: low water cutoffs are required protection for the boiler itself, and are typically integrated into the MFT.
- **HRSG duct burners**: purge of the HRSG with the gas turbine exhaust flow, with purge credit rules in the standard for HRSGs. [Unverified: confirm the purge credit provisions for the applicable edition.]
- **Pulverized fuel and stoker systems**: additional hazards (dust, fuel feed), with their own interlocks, which are beyond this introductory scope.
- **Fuel transfer and multi-fuel**: transitions between fuels require specific permissives and often a trip if both fuel trains are in an invalid state.
- **Furnace purge after MFT**: a unit purge is mandatory before restart, and the standard defines when a purge credit may be recorded.

### Oven and Furnace Considerations (NFPA 86)

#### Oven and Furnace Classes

| Class | Hazard Basis (Summary) |
| --- | --- |
| Class A | Hazard from flammable volatiles or combustible materials in the product or process being heated (for example, solvent-bearing coatings) |
| Class B | Hazards arise from the fuel and heating system, with no flammable volatiles or combustible materials in the process |
| Class C | Furnaces using a flammable special atmosphere (for example, hydrogen-bearing or endothermic gases) in addition to other hazards |
| Class D | Vacuum furnaces operating below atmospheric pressure, with hazards such as quench media and heating systems |

[Unverified: confirm class definitions against the adopted edition, as wording and sub-classifications differ.]

#### Solvent Vapor Ventilation (Class A)

The ventilation must keep the vapor concentration below a safe fraction of the **lower flammable limit (LFL)**. A common basis is 25 percent of LFL, with a higher fraction (commonly 50 percent) permitted when continuous LFL monitoring and interlocks are provided. [Unverified: confirm limits and conditions against NFPA 86.]

The minimum ventilation flow for a vapor generation rate $\dot{V}_{vapor}$ and safe fraction $f$ of LFL (expressed as a volume fraction $LFL_{frac}$) is:

$$\dot{V}_{vent} \ge \frac{\dot{V}_{vapor}}{f \cdot LFL_{frac}}$$

**Example**

A solvent evaporates at a vapor rate of 2 scfm. The solvent's LFL is 1.0 percent by volume ($LFL_{frac} = 0.01$). The safe fraction is $f = 0.25$.

$$\dot{V}_{vent} \ge \frac{2}{0.25 \times 0.01} = 800\ \text{scfm}$$

**Output**

At least 800 scfm of ventilation is required (before safety margins). LFL decreases with temperature, so a temperature correction at the operating temperature applies. [Inference: apply temperature-adjusted LFL data and the NFPA 86 design procedure for formal calculations.]

#### Other NFPA 86 Features

- **Excess Temperature Limit Controller (ETLC)**: an independent device, separate from the operating temperature controller, that trips the heat source on excessive temperature.
- **Exhaust and circulation fan proving**: loss of ventilation or circulation interlocks the heat source and often the process.
- **Special atmosphere furnaces**: atmosphere flow and pressure supervision, purge with an inert gas before introducing or after removing a flammable atmosphere, and flame curtains at openings.
- **Safety relief**: explosion relief panels or other relief arrangements for Class A ovens and furnaces, depending on design.
- **Operational limits for relight**: requirements about when relight without a purge is permitted, tied to furnace temperature and burner interlocks. [Unverified: check the specific criteria in the adopted edition.]

### Trial For Ignition and Flame Establishment Timing

| Timing Item | Meaning | Typical Treatment |
| --- | --- | --- |
| Pilot TFI | Time the ignitor and pilot fuel may be on before pilot flame must be proven | Limited, commonly on the order of 10 to 15 seconds |
| Main flame trial | Time main fuel may be admitted before main flame must be proven | Limited, commonly a few seconds up to about 15 seconds depending on burner and standard |
| FFRT | Time from flame loss to fuel valve closure initiation | Commonly specified as a few seconds |
| Valve closure time | Time for SSOVs to fully close | Specified by the valve listing and the process safety time |

[Unverified: exact limits depend on fuel, burner type, input rating, and edition. Follow the standard and the burner manufacturer.]

Total fuel exposure time during a failed light-off affects the size of a potential accumulation. Limiting TFI keeps the unburned fuel quantity small enough for the combustion chamber and its relief provisions.

### PLC Implementation of a Burner Sequencer

The following Structured Text (IEC 61131-3) is **illustrative only**. In a certified BMS the equivalent logic uses the vendor's certified function blocks and observes the safety manual's restrictions. Flame signals come from a listed flame safeguard amplifier. Timing values are placeholders and must come from the standard, the burner manufacturer, and the design basis.

```iecst
(* Illustrative gas burner sequencer: prepurge, pilot TFI, main flame trial, run, postpurge *)
FUNCTION_BLOCK FB_BurnerSequencer
VAR_INPUT
    bStartReq          : BOOL;   (* Firing request *)
    bResetCmd          : BOOL;   (* Manual lockout reset *)
    bManualMFT         : BOOL;   (* TRUE when manual trip is active (from hardwired chain) *)
    bLimitsOK          : BOOL;   (* Limit chain healthy: ETLC, water level, fans, etc. *)
    bAirflowProven     : BOOL;   (* Combustion air flow proven *)
    bPurgeAirflowOK    : BOOL;   (* Air flow at or above required purge rate *)
    bFuelPressOK       : BOOL;   (* Fuel pressure between low and high limits *)
    bValvesProvenClosed: BOOL;   (* Proof of closure or valve proving passed *)
    bPilotFlame        : BOOL;   (* Pilot flame from flame safeguard *)
    bMainFlame         : BOOL;   (* Main flame from flame safeguard *)
    bDamperPurgePos    : BOOL;   (* Damper feedback: purge position *)
    bDamperLightoffPos : BOOL;   (* Damper feedback: light-off position *)
END_VAR
VAR_OUTPUT
    bSSOV1             : BOOL;   (* TRUE = energized = open (de-energize to trip) *)
    bSSOV2             : BOOL;
    bVentClose         : BOOL;   (* TRUE = energized = vent closed; de-energized = vent open *)
    bPilotValve        : BOOL;
    bIgniter           : BOOL;
    bCmdPurgeDamper    : BOOL;
    bCmdLightoffDamper : BOOL;
    bLockout           : BOOL;
    iState             : INT;    (* 0 Idle, 10 PurgePerm, 20 Purge, 30 PurgeDone, 40 PilotTFI, 50 MainTrial, 60 Run, 70 PostPurge, 99 Lockout *)
    iFirstOut          : INT;    (* 0 none, 1 manual, 2 limits, 3 fuel pressure, 4 airflow, 5 false flame, 6 pilot TFI, 7 main trial, 8 flame loss *)
END_VAR
VAR
    tonPurge           : TON;
    tonPilot           : TON;
    tonMain            : TON;
    tonLoss            : TON;
    tonPost            : TON;
    fbReset            : R_TRIG;
    tPurgeTime         : TIME := T#320s;  (* From design: max(calculated volume-change time, minimum time) *)
    tPilotTFI          : TIME := T#10s;   (* Placeholder: per standard and burner manufacturer *)
    tMainTrial         : TIME := T#10s;   (* Placeholder *)
    tFFRT              : TIME := T#3s;    (* Placeholder: logic share of flame failure response *)
    tPostPurge         : TIME := T#30s;
    bTrip              : BOOL;
    iCode              : INT;
END_VAR

(* Timers are called every scan, driven by state *)
tonPurge(IN := (iState = 20) AND bPurgeAirflowOK AND bDamperPurgePos, PT := tPurgeTime);
tonPilot(IN := (iState = 40), PT := tPilotTFI);
tonMain (IN := (iState = 50), PT := tMainTrial);
tonLoss (IN := (iState = 60) AND NOT bMainFlame, PT := tFFRT);
tonPost (IN := (iState = 70), PT := tPostPurge);
fbReset (CLK := bResetCmd);

(* ---- Trip evaluation: first, unconditional, highest priority ---- *)
iCode := 0;
IF bManualMFT THEN
    iCode := 1;
ELSIF NOT bLimitsOK THEN
    iCode := 2;
ELSIF (iState >= 40) AND (iState <= 60) AND NOT bFuelPressOK THEN
    iCode := 3;
ELSIF (iState >= 40) AND (iState <= 60) AND NOT bAirflowProven THEN
    iCode := 4;
ELSIF (iState >= 10) AND (iState <= 30) AND (bPilotFlame OR bMainFlame) THEN
    iCode := 5;   (* False flame: flame signal during purge or before ignition *)
ELSIF (iState = 40) AND tonPilot.Q AND NOT bPilotFlame THEN
    iCode := 6;
ELSIF (iState = 50) AND tonMain.Q AND NOT bMainFlame THEN
    iCode := 7;
ELSIF (iState = 60) AND tonLoss.Q THEN
    iCode := 8;
END_IF

bTrip := (iCode <> 0);

IF bTrip AND (iState <> 99) THEN
    iFirstOut := iCode;   (* First-out capture *)
    iState    := 99;
END_IF

(* ---- Sequence ---- *)
CASE iState OF
    0:  (* Idle *)
        iFirstOut := 0;
        IF bStartReq AND bLimitsOK THEN
            iState := 10;
        END_IF

    10: (* Purge permissive: fuel valves proven closed, damper to purge position *)
        IF NOT bStartReq THEN
            iState := 0;
        ELSIF bDamperPurgePos AND bValvesProvenClosed THEN
            iState := 20;
        END_IF

    20: (* Purge: timer restarts automatically if airflow is lost *)
        IF NOT bStartReq THEN
            iState := 0;
        ELSIF tonPurge.Q THEN
            iState := 30;
        END_IF

    30: (* Purge complete: move damper to light-off position, verify permissives *)
        IF NOT bStartReq THEN
            iState := 0;
        ELSIF bDamperLightoffPos AND bAirflowProven AND bFuelPressOK THEN
            iState := 40;
        END_IF

    40: (* Pilot trial for ignition *)
        IF bPilotFlame THEN
            iState := 50;
        END_IF

    50: (* Main flame trial *)
        IF bMainFlame THEN
            iState := 60;
        END_IF

    60: (* Run *)
        IF NOT bStartReq THEN
            iState := 70;
        END_IF

    70: (* Post-purge *)
        IF tonPost.Q THEN
            iState := 0;
        END_IF

    99: (* Lockout: manual reset only after causes clear *)
        IF fbReset.Q AND NOT bManualMFT AND bLimitsOK AND NOT bPilotFlame AND NOT bMainFlame THEN
            iState := 0;   (* Restart will require a full repurge *)
        END_IF
END_CASE

(* ---- Outputs derived from state, with trip priority ---- *)
bLockout           := (iState = 99);
bCmdPurgeDamper    := (iState >= 10) AND (iState <= 20);
bCmdLightoffDamper := (iState >= 30) AND (iState <= 60);
bIgniter           := ((iState = 40) OR (iState = 50)) AND NOT bTrip;
bPilotValve        := ((iState = 40) OR (iState = 50)) AND NOT bTrip;
bSSOV1             := ((iState = 50) OR (iState = 60)) AND NOT bTrip;
bSSOV2             := bSSOV1;
bVentClose         := bSSOV1;   (* Vent opens whenever SSOVs are not energized *)
END_FUNCTION_BLOCK
```

**Key Points**

- The trip block is evaluated first on every scan, and the output equations also contain `NOT bTrip`, so a trip drops the fuel outputs in the same scan.
- Fuel valve outputs are **de-energize to trip**. The vent valve opens when the SSOVs are de-energized.
- Loss of purge airflow stops the TON (its input goes false), which **restarts** the purge timing.
- A flame signal during purge or before ignition is a **false flame** lockout, which reveals a faulted detector or a leaking valve.
- Lockout requires a manual reset on a rising edge with conditions cleared, and leads to Idle, so a full repurge precedes any new attempt.
- In a real system, the final fuel-valve energizing path usually also passes through hardwired safety relays or safety-rated outputs, and the actual FFRT is dominated by the flame safeguard amplifier and valve closure time, not the PLC alone.
- Behavior depends on scan time, platform, and certified library constraints.

### Purge Time Calculator

A small helper for design checks (the inputs and the governing minimums must come from the applicable standard):

```python
def purge_time_s(volume_ft3, n_changes, purge_flow_cfm, t_min_s=0.0):
    t_calc_s = (n_changes * volume_ft3 / purge_flow_cfm) * 60.0
    return max(t_calc_s, t_min_s)

# Boiler example: 5 volume changes at 25 percent of 150,000 acfm, 300 s minimum
boiler = purge_time_s(40000, 5, 0.25 * 150000, t_min_s=300)

# Oven example: 4 volume changes at 6,000 scfm
oven = purge_time_s(2500, 4, 6000)

print(f"Boiler purge time (s): {boiler:.1f}")
print(f"Oven purge time (s)  : {oven:.1f}")
```

**Output**



```
Boiler purge time (s): 320.0
Oven purge time (s)  : 100.0
```

### Safety Integrity Verification (Link to IEC 61511)

Prescriptive compliance does not by itself quantify the risk reduction of a BMS function. Many operators also treat key BMS functions (for example, flame failure trip, low airflow trip, high furnace pressure trip) as **Safety Instrumented Functions** and verify their **Probability of Failure on Demand (PFD)** against a SIL target.

For a low demand function, a simplified 1oo1 element has:

$$PFD_{avg} \approx \frac{\lambda_{DU} T_I}{2}$$

and a 1oo2 element with common cause (beta factor $\beta$):

$$PFD_{avg} \approx \frac{\left((1-\beta)\lambda_{DU} T_I\right)^2}{3} + \frac{\beta \lambda_{DU} T_I}{2}$$

The SIF value is the sum of the subsystem contributions:

$$PFD_{SIF} \approx PFD_{sensor} + PFD_{logic} + PFD_{final}$$

**Example**

A flame-failure trip: one flame scanner and amplifier (1oo1, $\lambda_{DU} = 2.0\times10^{-7}$ per hour), a safety PLC contribution of $8.76\times10^{-5}$ (from its safety manual), and two SSOVs in series (1oo2, $\lambda_{DU} = 1.0\times10^{-6}$ per hour each, $\beta = 0.10$). Proof test interval $T_I = 8760$ h.

$$PFD_{sensor} = \frac{2.0\times10^{-7} \times 8760}{2} = 8.76\times10^{-4}$$



$$PFD_{final} = \frac{(0.90 \times 8.76\times10^{-3})^2}{3} + \frac{0.10 \times 8.76\times10^{-3}}{2} = 2.07\times10^{-5} + 4.38\times10^{-4} = 4.59\times10^{-4}$$



$$PFD_{SIF} \approx 8.76\times10^{-4} + 8.76\times10^{-5} + 4.59\times10^{-4} = 1.42\times10^{-3}$$

**Output**

$PFD_{SIF} \approx 1.42\times10^{-3}$, giving a risk reduction factor of about 703, within the SIL 2 PFD band ($10^{-3}$ to $<10^{-2}$). The sensor (single scanner) is the largest contributor here, so a 1oo2 flame scanner arrangement or a shorter test interval would improve the margin. [Inference: values are illustrative. A formal verification needs traceable failure data, architectural constraints (HFT and SFF or Route 1H/2H), imperfect proof test coverage, and systematic capability.]

**Key Points**

- A SIL claim requires the PFD band, architectural constraints, and systematic capability all to be met.
- Meeting a SIL calculation does not replace the prescriptive requirements of NFPA 85 or NFPA 86, which are normally still required by the AHJ and insurers.
- Flame scanners, SSOVs, and airflow devices must be included with realistic failure rates and proof test coverage (SSOV seat leakage is covered by valve proving or leak testing).

### Operation, Testing, and Maintenance

#### Typical Tests and Frequencies

| Test | Purpose | Typical Frequency |
| --- | --- | --- |
| Flame failure response test (block or remove flame signal) | Verify trip and FFRT | At commissioning and periodically per manufacturer and site policy |
| Self-checking detector function test | Verify detector and amplifier self-check action | Per manufacturer and standard |
| Low and high fuel pressure switch trip test | Verify setpoints and trip action | At least periodically (often annual or more frequent) |
| Airflow switch or transmitter test | Verify trip on low airflow | Periodic |
| Interlock chain functional test (limits, ETLC, fans, doors) | Verify each trip path | Periodic |
| SSOV leak test or valve proving verification | Verify seat tightness | Periodic, per standard and manufacturer |
| SSOV closure time and proof-of-closure test | Verify closing performance and switches | Periodic |
| Ignitor and pilot test | Verify ignition capability and TFI timing | Periodic |
| Manual trip pushbutton test | Verify the hardwired path | Periodic |
| Purge sequence verification (airflow and timer) | Verify purge integrity | Periodic and after changes |

[Unverified: required frequencies depend on the standard, the equipment, and AHJ or insurer requirements. Typical practice is operator checks on a short cycle and a comprehensive test at least annually.]

The generic proof-testing concepts (as-found and as-left data, bypass control, compensating measures, test coverage) apply directly to BMS functions.

#### Operating Practices

- **Never** jumper, bypass, or defeat a combustion safeguard to keep a unit running. Interlock bypasses require formal authorization, time limits, and compensating measures.
- **Never** attempt a repeated light-off without a complete repurge.
- Do not relight a unit that has just tripped on flame failure until the cause is investigated.
- Train operators on the sequence, the trip causes, and the correct response to lockouts and alarms.
- Keep a **log of trips and failures** and review it for trends (nuisance trips often drive unsafe workarounds).
- Control all changes (setpoints, timers, logic, hardware, fuel changes, burner modifications) with **Management of Change**, with re-verification and retest before return to service.

### Commissioning and Verification

- **Factory acceptance test (FAT)**: test every sequence path, interlock, trip, first-out, reset behavior, and failure injection (loss of power, signal faults, communication loss).
- **Site acceptance test (SAT)**: loop checks, interlock tests with real devices, valve stroke and leakage tests, flame signal strength checks across the firing range, purge airflow and time verification, and FFRT measurement.
- **Combustion tuning** (fuel-air ratio, stable flame range, flame signal stability) is performed after the safety functions are verified, and the safety limits are confirmed to still bracket normal operation.
- **Documentation**: P&IDs, cause and effect matrix, loop diagrams, logic listings, purge calculations, operating and emergency procedures, test records, and the as-built dossier.

### Cybersecurity and Communications

- Keep trip paths **hardwired or on certified safety communication** protocols, not on general plant networks.
- Provide non-safety data (status, alarms, setpoint displays) to the DCS or SCADA as **read-only** where possible.
- Apply segmentation, access control, patching governance, and engineering workstation protection per IEC 62443. A compromised BMS application can disable the safety function.
- Protect the controller's program mode with a key switch or equivalent, and manage program changes under MOC.

### Common Causes of Combustion Incidents and Design Pitfalls

- **Bypassed or jumpered interlocks**, often to avoid nuisance trips.
- **Skipped or shortened purge**, including purge timers that do not reset on airflow loss.
- **Repeated light-off attempts** without repurge after a failed ignition.
- **Leaking fuel valves** that fill the furnace during shutdown or idle (no valve proving, no vent valve, vent blocked).
- **Flame scanner problems**: wrong sighting, detection of refractory or adjacent burners, fouled lens, or a failed detector that reads "flame present."
- **Fuel-rich operation** from air flow measurement or ratio control faults.
- **Common cause failure**: shared impulse lines, shared power, or identical devices from one batch.
- **Combustion control and safety combined** in one non-safety controller.
- **Unmanaged changes**: new fuel, burner replacement, logic edits, or altered setpoints without re-verification.
- **Inadequate vent routing** or no safe discharge location for vent valves.
- **Poor operator interface**: no first-out indication, confusing lockout screens, or alarm floods that hide the true trip cause.
- **Neglected maintenance and testing**, particularly of valve leakage and flame failure response.
- **Applying the wrong standard** (for example, treating an oven with solvent loading as a Class B system).

### Design Checklist

- Applicable standards and editions identified with the AHJ, insurer, and site policy
- Equipment class and hazards defined (boiler type, oven class, fuels, special atmospheres, solvents)
- Hazard analysis and SIL targets for key BMS functions documented
- Purge volume and time calculated, with airflow proving method defined
- Light-off sequence defined (pilot, main, TFI, FFRT) per burner and standard
- Permissives, interlocks, and MFT initiators listed in a cause and effect matrix
- Fuel train with SSOVs, vent valve, valve proving, and pressure switches specified
- Flame detector type, sighting, self-check, and FFRT verified
- Logic solver selected, listed or certified, and independent of combustion control
- Hardwired manual trip provided and tested
- Latched trips, manual reset, first-out, and repurge after trip implemented
- Bypass and override management defined, annunciated, time-limited, and logged
- ETLC, ventilation, and LFL provisions (ovens) or furnace pressure and drum level protection (boilers) implemented
- Power, instrument air, and fail-safe action verified
- FAT, SAT, and response time verification completed
- Test intervals, procedures, and records established; MOC process in place
- Cybersecurity controls applied

### Related Topics

- Safety Instrumented Function Design and SIL Verification
- Proof Testing and Partial Stroke Testing
- Emergency Shutdown System Design
- Probability of Failure on Demand
- Flame Scanner Selection, Sighting, and Diagnostics
- Valve Proving Systems and Safety Shutoff Valve Selection
- Fire and Gas System Design
- Furnace Draft Control and Boiler Combustion Control
- Fuel Oil and Multi-Fuel Burner Safety
- Thermal Oxidizer and Special Atmosphere Furnace Safety
- Bypass and Override Management
- Management of Change for Safety Systems
- Safety PLC Programming Restrictions and Certified Function Blocks