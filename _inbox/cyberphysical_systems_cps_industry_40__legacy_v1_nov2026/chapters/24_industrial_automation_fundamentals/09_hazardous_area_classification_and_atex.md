## Hazardous Area Classification and ATEX


### Overview

A **hazardous area** (also called an *explosive atmosphere location*) is a place where flammable gases, vapors, mists, or combustible dusts may be present in quantities that could ignite and cause an explosion. **Hazardous area classification** is the systematic process of identifying such places, estimating how likely and how long an explosive atmosphere is to be present, and assigning **zones** (IEC/ATEX) or **Classes/Divisions** (North American) that drive the selection, installation, and maintenance of electrical and non-electrical equipment.

**ATEX** (from the French *ATmosphères EXplosibles*) refers to two European Union directives:

- **Directive 2014/34/EU** (the "Equipment Directive"): sets essential health and safety requirements and conformity assessment procedures for **equipment and protective systems intended for use in potentially explosive atmospheres**. It binds manufacturers.
- **Directive 1999/92/EC** (the "Workplace Directive", sometimes written ATEX 137): sets minimum requirements for improving the safety and health protection of **workers** potentially at risk from explosive atmospheres. It binds employers, who must classify areas into zones, prepare an **Explosion Protection Document (EPD)**, and ensure suitable equipment is used.

The international counterpart is the **IECEx** system, built on the **IEC 60079** series. In the United Kingdom, the equivalent requirements are the **UKEX** regulations (the Equipment and Protective Systems Intended for Use in Potentially Explosive Atmospheres Regulations 2016) with UKCA marking [Unverified: confirm current UK transition rules and dates].

In **Cyber-Physical Systems (CPS)** and **Industry 4.0** plants (chemical, oil and gas, pharmaceutical, food and grain, wood, metal powder, battery, and hydrogen facilities), hazardous areas are a hard constraint on where sensors, actuators, drives, wireless devices, edge computers, drones, and mobile robots may be deployed. Every digital capability that reaches into the physical process (smart instrumentation, condition monitoring, AMRs, handheld devices) must be compatible with the area classification.

**Key Points**

- An explosion requires fuel (gas, vapor, mist, or dust), oxidizer (usually air), and an ignition source, all in the right proportions. Hazardous area practice controls the first and third.
- Classification is a **site- and process-specific engineering judgement**, documented and reviewed; it is not a property of a product.
- Equipment is selected by matching **zone → equipment category/EPL → gas or dust group → temperature class/maximum surface temperature → ambient range → ingress protection**.
- ATEX places obligations on both **manufacturers** (Directive 2014/34/EU) and **users/employers** (Directive 1999/92/EC).
- Standards, editions, and regional rules change, so confirm current versions for the target market [Unverified: edition-specific].

---

### The Explosion Triangle and Explosion Characteristics

For an explosion to occur, three elements must coincide:

1. **Fuel** within its flammable concentration range.
2. **Oxidizer**, typically oxygen in air (about 21% by volume).
3. **Ignition source** with sufficient energy.

Dusts add two more conditions for an explosion (as opposed to a fire): **dispersion** of the dust in air and **confinement**, together forming the "explosion pentagon".

#### Key Flammability Parameters

| Parameter | Symbol / Term | Meaning |
| --- | --- | --- |
| Lower Explosive Limit | LEL (LFL) | Minimum concentration of gas/vapor in air that can ignite |
| Upper Explosive Limit | UEL (UFL) | Maximum concentration that can ignite; above it the mixture is too rich |
| Flash point | – | Lowest liquid temperature at which enough vapor forms to create an ignitable mixture at the surface |
| Auto-ignition temperature | AIT | Lowest temperature at which a mixture ignites without an external spark |
| Minimum ignition energy | MIE | Smallest spark energy that ignites the most easily ignitable mixture |
| Maximum experimental safe gap | MESG | Largest gap in a test joint that prevents flame propagation to the surrounding mixture; basis of gas grouping |
| Minimum igniting current ratio | MIC ratio | Alternative grouping basis relative to methane |
| Relative vapor density | – | Vapor density relative to air; indicates whether releases accumulate low or rise |
| Dust: minimum ignition temperature | MIT (cloud / layer) | Lowest temperature igniting a dust cloud or a dust layer |
| Dust: maximum explosion pressure | $P_{max}$ | Peak pressure in a standard closed vessel |
| Dust: explosibility index | $K_{St}$ | Normalized rate of pressure rise, defined by the cubic law below |
| Dust: minimum explosible concentration | MEC | Lowest dust cloud concentration that can propagate an explosion |

The **cubic law** defines the dust explosibility index (and the analogous $K_G$ for gases):

$$K_{St} = \left(\frac{dP}{dt}\right)_{max} V^{1/3}$$

where $(dP/dt)_{max}$ is the maximum rate of pressure rise in bar/s measured in a test vessel of volume $V$ in m³. Dusts are commonly grouped by $K_{St}$ into classes St 1 (up to 200 bar·m/s), St 2 (200–300), and St 3 (above 300), with higher classes indicating more violent explosions [Unverified: class boundaries as commonly cited; verify against the applicable standard].

#### Mixture Concentration for Vapors

For a liquid at temperature $T$, the vapor concentration above it can be estimated from its vapor pressure using Raoult's/Dalton's relations:

$$y = \frac{P_{vap}(T)}{P_{total}}$$

where $y$ is the vapor volume (mole) fraction and $P_{vap}(T)$ the vapor pressure at liquid temperature. If $y$ lies between LEL and UEL at the liquid surface, the headspace is ignitable.

**Example**

For acetone with LEL about 2.5 vol% and a headspace at 20 °C: vapor pressure is roughly 24 kPa, so $y = 24/101.3 \approx 0.24$ (24 vol%). That value lies inside the flammable range (about 2.5–13 vol%, [Unverified: published limits vary slightly by source]) only if it falls below the UEL; here it is above the UEL, so the closed headspace is too rich to burn, but the mixture passes through the flammable range at vent points where it dilutes with air. This is why vents and leak paths, not only the vessel interior, drive classification.

---

### Classification Systems

#### Zone System (IEC / ATEX)

| Zone | Gas / Vapor / Mist | Dust | Presence of Explosive Atmosphere |
| --- | --- | --- | --- |
| **0** | Zone 0 | – | Continuously, for long periods, or frequently |
| **1** | Zone 1 | – | Likely to occur occasionally in normal operation |
| **2** | Zone 2 | – | Not likely in normal operation; if it occurs, only for a short period |
| **20** | – | Zone 20 | Cloud of combustible dust present continuously, for long periods, or frequently |
| **21** | – | Zone 21 | Likely to occur occasionally in normal operation |
| **22** | – | Zone 22 | Not likely in normal operation; if it occurs, only for a short period |

A commonly cited rule of thumb associates Zone 0 with more than about 1,000 hours per year, Zone 1 with roughly 10 to 1,000 hours per year, and Zone 2 with less than about 10 hours per year of explosive atmosphere presence. These figures are **informal guidance** from older practice and are not mandated limits; the standards define zones by likelihood and persistence [Unverified: hour thresholds vary by source].

**Zone for dust layers.** A dust *layer* is a separate hazard from a dust *cloud*: layers can self-heat and smolder, and when disturbed they create a cloud. Zones 20/21/22 relate to clouds, while layer effects are handled through temperature limits and housekeeping.

#### Class / Division System (North America)

| Class | Material | Division 1 | Division 2 |
| --- | --- | --- | --- |
| **Class I** | Flammable gases, vapors | Ignitable concentrations exist under normal operating conditions, or frequently due to maintenance or leakage | Ignitable concentrations are handled in closed containers/systems and escape only in abnormal conditions |
| **Class II** | Combustible dust | Ignitable dust in suspension under normal operation, or conductive dust present | Dust not normally in suspension; layers may be present |
| **Class III** | Ignitable fibers and flyings | Fibers handled or processed | Fibers stored or handled other than in processing |

North America also allows the **Zone** method (NEC Article 505 and 506, and CEC Section 18 for Canada), and the groups are:

- **Class I**: Groups A (acetylene), B (hydrogen), C (ethylene), D (propane, gasoline, many solvents).
- **Class II**: Groups E (metal dusts), F (carbonaceous dusts, such as coal), G (grain, flour, plastics, wood).

#### Rough Correspondence (for orientation only)

| IEC/ATEX Zone | North American Division |
| --- | --- |
| Zone 0, Zone 1 | Division 1 (approximately) |
| Zone 2 | Division 2 (approximately) |
| Zone 20, 21 | Division 1 |
| Zone 22 | Division 2 |

The mapping is approximate and legal equivalence is not automatic. Equipment certified for one system is not necessarily acceptable in the other, and the local authority having jurisdiction decides.

```mermaid
flowchart TD
    A[Is a flammable gas, vapor, mist, or combustible dust handled or stored?] -->|No| N[No classification required]
    A -->|Yes| B[Identify sources of release: grade of release and location]
    B --> C{Grade of release}
    C -->|Continuous| D[Zone 0 / Zone 20 inside source]
    C -->|Primary| E[Zone 1 / Zone 21]
    C -->|Secondary| F[Zone 2 / Zone 22]
    D --> G[Assess ventilation: degree and availability]
    E --> G
    F --> G
    G --> H[Adjust zone type and extent]
    H --> I[Determine gas/dust group, temperature class, and MIE]
    I --> J[Document: classification drawings and Explosion Protection Document]
```

---

### The Classification Process

The standard method follows **IEC 60079-10-1** (explosive gas atmospheres) and **IEC 60079-10-2** (explosive dust atmospheres), with industry guidance in documents such as the Energy Institute Model Code of Safe Practice Part 15 (EI 15) and NFPA 497 and NFPA 499 in the United States, and API RP 505 and API RP 500 for the petroleum sector.

#### Step-by-Step Procedure

1. **Define the scope**: process units, storage, loading, laboratories, battery rooms, waste handling.
2. **Collect material data**: LEL/UEL, flash point, vapor density, AIT, MIE, gas group, temperature class, dust MIT, MEC, particle size distribution, moisture.
3. **Identify sources of release (SoR)** and assign a **grade of release**:
   - **Continuous grade**: continuous or expected to occur for long periods (for example, the surface of a flammable liquid in a fixed-roof tank vent).
   - **Primary grade**: expected to occur periodically or occasionally in normal operation (for example, seals that routinely release small amounts, sampling points, drain points opened regularly).
   - **Secondary grade**: not expected in normal operation and, if it does occur, only infrequently and for short periods (for example, flange gaskets, valve stems, pump seals under normal condition).
4. **Evaluate ventilation**: determine the **degree** (high, medium, low) and **availability** (good, fair, poor) of dilution ventilation. Natural, general mechanical, or local mechanical extraction all count, but only if reliably available.
5. **Determine the zone type** from the grade of release and the effectiveness of ventilation.
6. **Determine the zone extent** (distance from the source) using calculation, consequence modeling, or guidance tables, accounting for release rate, density, obstructions, and temperature.
7. **Specify temperature class and gas/dust group** for equipment selection.
8. **Document** classification in drawings (plan and elevation views), schedules, and the EPD, and **review** after any change to the process, ventilation, or materials.

#### Combining Grade of Release and Ventilation

Following the IEC 60079-10-1 logic (simplified):

| Grade of release | High ventilation, good availability | Medium ventilation, good availability | Low ventilation or poor availability |
| --- | --- | --- | --- |
| Continuous | Non-hazardous (extent negligible) or Zone 2 around a Zone 0 NE | Zone 0 NE + Zone 2 | Zone 0 |
| Primary | Non-hazardous (extent negligible) or Zone 2 NE | Zone 2 | Zone 1 (or Zone 0 if conditions persist) |
| Secondary | Non-hazardous | Non-hazardous | Zone 2 |

"NE" means "negligible extent": the zone exists but its size is so small that it need not be treated as hazardous. The table is a **simplified illustration** and the standard's full matrix has additional conditions (for example, ventilation availability and effects of higher-than-estimated release rates), so classification must follow the standard directly [Unverified: simplified for teaching; do not use for design].

#### Estimating Ventilation Dilution (Illustrative)

For an enclosed space, a first-order estimate of the steady-state concentration $C$ from a continuous release rate $G$ (m³/s of gas) into a ventilation flow $Q$ (m³/s) with a mixing factor $k$ (about 1 for good mixing and larger for poor mixing, so that effective dilution drops) is:

$$C = \frac{G}{Q/k}$$

A design target is typically to keep $C$ well below the LEL, commonly a fraction of LEL (for example 25%) [Unverified: target fraction is a design decision, not a universal requirement].

**Example**

A leak releases 0.002 m³/s of methane into a room with 1.0 m³/s of fresh air and $k=3$. The concentration is $C = 0.002/(1.0/3) = 0.006 = 0.6$ vol%. Methane's LEL is about 4.4–5 vol%, so $C$ is about 12–14% of LEL, which satisfies a 25%-of-LEL target in this idealized steady state. This ignores local pockets, stratification, and start-up transients, so real classification uses more detailed methods.

#### Zone Extent: Illustrative Factors

- **Release rate** and **pressure** (high-pressure jets disperse farther).
- **Density**: gases heavier than air (propane, butane, many solvent vapors) travel along floors, into pits, trenches, and low-lying drains; lighter gases (hydrogen, methane, ammonia) rise and accumulate at ceilings, under roofs, and in upper parts of enclosures.
- **Obstacles and walls** limit dispersion, while pits and sumps trap heavy gases.
- **Ventilation** type and direction.
- **Temperature**, since higher liquid temperature raises vapor pressure and can push a liquid below its flash point into the flammable regime.

Liquids handled **at least 5 K to 15 K below their flash point** are often treated as non-hazardous in guidance, provided no mist can form [Unverified: margin differs between standards and jurisdictions].

#### Example Classification Sketch: Solvent Dispensing Station



```
Plan view (not to scale)

   Zone 0   : inside the drum/tank vapor space (continuous release)
   Zone 1   : 1.0 m radius around open drum bung during filling
              (primary release)
   Zone 2   : additional 1.0 m around Zone 1, plus 0.5 m above the
              floor outward 3 m for heavier-than-air vapors (secondary release)
   Non-haz  : beyond Zone 2 with mechanical ventilation confirmed
```

The distances are **illustrative only**. Real classification derives extents from release calculations, standard tables, and consequence analysis, and is documented with the underlying assumptions.

---

### Gas and Dust Groups, Temperature Classes, and Markings

#### Equipment Groups

| Group | Application |
| --- | --- |
| **Group I** | Mines susceptible to firedamp (methane) and/or combustible dust |
| **Group II** | Surface industries (all other places with explosive atmospheres) |

**Group II gas subdivisions** (based on MESG or MIC ratio): **IIA** (least easily ignited, typical propane), **IIB** (typical ethylene), **IIC** (most easily ignited, typical hydrogen and acetylene). Equipment certified for IIC is suitable for IIB and IIA applications, and IIB covers IIA.

**Group III dust subdivisions:** **IIIA** (combustible flyings), **IIIB** (non-conductive dust), **IIIC** (conductive dust).

#### Temperature Classes (Group II Gas)

| Temperature class | Maximum surface temperature |
| --- | --- |
| T1 | 450 °C |
| T2 | 300 °C |
| T3 | 200 °C |
| T4 | 135 °C |
| T5 | 100 °C |
| T6 | 85 °C |

The equipment's maximum surface temperature must stay **below the auto-ignition temperature** of the gas or vapor present, with the standard margins applied. A gas with AIT 180 °C (such as carbon disulfide, AIT about 90 °C, is the extreme case needing special attention) cannot be served by T3-or-hotter equipment in an unfavorable situation.

**Dust** equipment is marked with the **actual maximum surface temperature** (for example T 85 °C) rather than a class. The selection rules compare that value against the dust's minimum ignition temperatures:

$$T_{max,equip} \le \min\left(\tfrac{2}{3}\,T_{MIT,cloud},\; T_{MIT,layer(5\,mm)} - 75\,\text{K}\right)$$

where temperatures are in °C for the 75 K layer margin and cloud temperature factor of 2/3 follows IEC 60079-14/ATEX practice. For layers thicker than 5 mm, an additional reduction applies [Unverified: confirm margins and layer-thickness rules against the current edition of IEC 60079-14].

**Example**

For a dust with $T_{MIT,cloud}=450$ °C and $T_{MIT,layer(5\,mm)}=250$ °C: the cloud criterion gives $\tfrac{2}{3}(450)=300$ °C and the layer criterion gives $250-75=175$ °C. The limit is $175$ °C, so equipment with a marked maximum surface temperature of T 135 °C or lower (such as T 120 °C) is acceptable, while T 200 °C is not.

#### Equipment Protection Level (EPL)

| EPL | Applicable zone | Meaning |
| --- | --- | --- |
| Ma | Mines | Very high protection: safe even with rare equipment faults, remains energized in an explosive atmosphere |
| Mb | Mines | High protection: de-energized when an explosive atmosphere appears |
| **Ga** | Zone 0 | Very high protection, safe with two independent faults |
| **Gb** | Zone 1 | High protection, safe with one fault |
| **Gc** | Zone 2 | Enhanced protection, safe in normal operation |
| **Da** | Zone 20 | Very high protection |
| **Db** | Zone 21 | High protection |
| **Dc** | Zone 22 | Enhanced protection |

#### ATEX Equipment Categories

| Category | EPL equivalent | Zone (gas / dust) | Level of protection |
| --- | --- | --- | --- |
| **1G / 1D** | Ga / Da | 0 / 20 | Very high |
| **2G / 2D** | Gb / Db | 1 / 21 | High |
| **3G / 3D** | Gc / Dc | 2 / 22 | Normal |
| M1 | Ma | Mines | Very high |
| M2 | Mb | Mines | High |

Equipment of a higher category may generally be used where a lower category is required (for example, 1G equipment in Zone 1 or 2), subject to its other markings (group, temperature class, ambient range).

---

### Protection Concepts

Each concept breaks one or more legs of the ignition triangle by preventing the atmosphere from reaching an ignition source, containing an explosion, or limiting energy and temperature.

| Concept | Code | IEC 60079 Part | Principle | Typical Use / EPL |
| --- | --- | --- | --- | --- |
| Flameproof enclosure | **Ex d** | 60079-1 | Enclosure withstands internal explosion and prevents flame transmission through flame paths | Motors, switchgear, junction boxes; Gb (some Ga with special measures not permitted) |
| Increased safety | **Ex e** | 60079-7 | No arcing, sparking, or hot surfaces in normal service; enhanced insulation, creepage, terminals | Terminal boxes, lighting, motors; Gb |
| Intrinsic safety | **Ex ia / ib / ic** | 60079-11 | Limits energy (voltage, current, capacitance, inductance) so sparks and heat cannot ignite | Instrumentation, sensors; ia = Ga, ib = Gb, ic = Gc |
| Pressurization | **Ex p** (px, py, pz) | 60079-2 | Enclosure kept at positive pressure of protective gas, with purge before energizing | Analyzers, large motors, control rooms; Gb or Gc |
| Encapsulation | **Ex m** (ma, mb, mc) | 60079-18 | Components embedded in compound excluding the atmosphere | Electronics, solenoids; Ga/Gb/Gc |
| Oil immersion | **Ex o** | 60079-6 | Live parts immersed in oil | Transformers, switchgear; Gb |
| Powder filling | **Ex q** | 60079-5 | Sand or quartz filling prevents arc propagation | Capacitors, small electronics; Gb |
| Type of protection "n" | **Ex nA, nC, nR** | 60079-15 (now merged into other parts in later editions) | Non-sparking, enclosed break, restricted breathing | Zone 2 equipment; Gc |
| Optical radiation | **Ex op** (is, pr, sh) | 60079-28 | Limits optical power or uses shutdown | Fiber, lasers, sensors |
| Dust protection by enclosure | **Ex t** (ta, tb, tc) | 60079-31 | Dust-tight enclosure with surface temperature limitation | Dust areas; Da/Db/Dc |
| Constructional safety | **Ex h** | ISO 80079-36/-37 | Non-electrical equipment protection (c, b, k) | Mechanical equipment, couplings, gearboxes |

Standard numbers and merges between editions change over time, so confirm the current part for each concept [Unverified: edition-specific].

#### Intrinsic Safety in Detail

Intrinsic safety (IS) is the most common concept for **instrumentation and CPS sensor networks** because it allows live work and uses simple wiring. An IS circuit consists of:

- an **intrinsically safe apparatus** (field device) in the hazardous area,
- an **associated apparatus** (a barrier, galvanic isolator, or IS interface module) in the safe area (or a designated place) that limits energy,
- the **interconnecting cable**, whose capacitance and inductance count toward the energy budget.

**Entity parameter rule.** The safe-area barrier's output limits must be **at or below** what the field device can accept, and the field device's storage values plus cable parameters must be **at or below** what the barrier allows:

$$U_o \le U_i,\qquad I_o \le I_i,\qquad P_o \le P_i$$



$$C_o \ge C_i + C_{cable},\qquad L_o \ge L_i + L_{cable}$$

where subscript $o$ denotes output limits of the associated apparatus (barrier), and subscript $i$ denotes input limits of the field device. $C_i$ and $L_i$ are the device's internal capacitance and inductance.

**Example**

A barrier supplies $U_o=28$ V, $I_o=93$ mA, $P_o=0.65$ W, $C_o=83$ nF, $L_o=3.9$ mH. A transmitter has $U_i=30$ V, $I_i=100$ mA, $P_i=0.75$ W, $C_i=5$ nF, $L_i=20$ µH. A cable has 200 pF/m and 1 µH/m over 300 m: $C_{cable}=60$ nF, $L_{cable}=0.3$ mH.

- Voltage: $28 \le 30$ ✔; Current: $93 \le 100$ ✔; Power: $0.65 \le 0.75$ ✔
- Capacitance: $C_i + C_{cable} = 5 + 60 = 65$ nF $\le 83$ nF ✔
- Inductance: $L_i + L_{cable} = 0.02 + 0.3 = 0.32$ mH $\le 3.9$ mH ✔

The combination is acceptable by the entity method. Gas group IIC allowances (and the barrier's certified $C_o$ and $L_o$ for IIC, IIB, IIA) differ, so the permitted cable length must be checked against the group listed in the barrier's certificate.

**Fieldbus and Ethernet-based approaches:**

- **FISCO / FNICO** (Fieldbus Intrinsically Safe Concept): a simplified model for Foundation Fieldbus and PROFIBUS PA segments, which allows interchangeability of certified devices on one segment without calculating each entity parameter.
- **High-power trunk (Ex e / Ex ic) concepts** (such as segment protectors and "high-power trunk with IS spurs") provide more power while retaining IS at the spur.
- **Advanced Physical Layer (APL)** brings 10 Mbit/s single-pair Ethernet (10BASE-T1L) with intrinsic safety options for process instrumentation, based on IEEE 802.3cg and IEC TS 63444 [Unverified: confirm current status of APL specifications and device availability].

#### Flameproof Enclosure Principle (Ex d)

An Ex d enclosure does **not** keep gas out. It tolerates an internal explosion and cools escaping hot gas through narrow gaps so it cannot ignite the outside atmosphere. Design limits include **gap width and length (flame path)** versus gas group (a more demanding gap for IIC), enclosure **reference pressure**, and **cable entries** (certified glands, barrier glands, or conduit seals).

Flame-path gap limits are group-dependent and tightest for hydrogen and acetylene (IIC). Damaged, painted-over, or corroded flame paths invalidate the protection concept, so maintenance must never use gaskets, sealants, or paints on flame-path surfaces unless the certificate permits it.

#### Purge and Pressurization (Ex p)

Before energizing a pressurized enclosure, the system **purges** it with several enclosure volumes of clean air or inert gas to dilute any trapped atmosphere, then maintains **positive pressure** (commonly a minimum of 50 Pa overpressure, per the applicable standard and certificate) and a **minimum flow** to compensate for leakage. Loss of pressure triggers an alarm or power shutdown, depending on the type (px, py, pz) and zone.

**Purge volume:**

$$V_{purge} = n \cdot V_{enclosure},\quad n \ge 5\ \text{(commonly)}$$

where the number of volume changes $n$ is set by the system's certification and the enclosure's internal arrangement (including ducts). Use the manufacturer's certified purge time instead of an estimate.

**Example**

A 0.8 m³ enclosure with certified purge of 5 volume changes needs 4 m³ of purge gas. At 0.02 m³/s purge flow, the purge takes $4/0.02 = 200$ s before power can be applied.

---

### Marking and Interpreting ATEX Labels

An ATEX-certified equipment nameplate normally includes:

- **CE mark** with the Notified Body number (where quality assurance surveillance applies)
- The **hexagonal Ex symbol** (the "specific marking of explosion protection")
- **Equipment group and category** (for example II 2G)
- **Protection concept(s)** (Ex d, Ex e, Ex ia, ...)
- **Gas/dust group**, **temperature class** or **maximum surface temperature**
- **EPL**
- **Certificate number** (EU-type examination certificate, EU-TYPE) with an "X" or "U" suffix where special conditions apply
- **Ambient temperature range** if different from the default (-20 °C to +40 °C)
- **Manufacturer, type, serial number, year of manufacture**
- **IP rating** if relevant (especially for dust)

**Example 1: gas equipment**



```
CE 0123  <Ex>  II 2G  Ex db eb IIC T4 Gb
Ta = -20 °C to +60 °C
IECEx / EU-type certificate: ABC 21 ATEX 1234 X
```

**Interpretation:**

| Element | Meaning |
| --- | --- |
| `II` | Group II (surface industries) |
| `2G` | Category 2 for gas: suitable for Zone 1 (and 2) |
| `Ex db eb` | Protection concepts: flameproof enclosure (d, level b) with increased safety terminal compartment (e, level b) |
| `IIC` | Gas group: suitable for hydrogen/acetylene and, by inclusion, IIB and IIA |
| `T4` | Maximum surface temperature 135 °C |
| `Gb` | EPL for Zone 1 |
| `Ta` | Ambient temperature range for which the rating is valid |
| `X` | Specific conditions of use in the certificate that must be followed |

**Example 2: dust equipment**



```
II 2D  Ex tb IIIC T85°C Db  IP66
```

Category 2 dust equipment (Zone 21 and 22), protected by enclosure (Ex t, level b), suitable for conductive dust (IIIC), maximum surface temperature 85 °C, IP66 dust-tight.

**Example 3: instrumentation**



```
II 1G  Ex ia IIC T4 Ga
```

Intrinsically safe equipment at level "ia" suitable for Zone 0, gas group IIC, T4, but only when connected through a suitable associated apparatus within its entity parameters.

#### The "X" and "U" Suffix

- **X**: the certificate lists **specific conditions of use**. These must be implemented (for example, a restriction on cable type, minimum ambient temperature, or protection from electrostatic charging). Ignoring an X condition invalidates compliance.
- **U**: the item is an **unfinished Ex component** that cannot be used alone and must be assessed as part of a complete equipment or system.

---

### ATEX Directive 2014/34/EU: Conformity Assessment

| Category | Electrical equipment, non-electrical equipment (Gas/Dust) | Required conformity assessment procedure (summary) |
| --- | --- | --- |
| 1 (and M1) | Zone 0/20 equipment | **EU-type examination** by a Notified Body plus **production quality assurance** (Annex IV) or **product verification** (Annex V) |
| 2 (and M2) | Zone 1/21 equipment | **EU-type examination** plus **conformity to type based on internal production control and supervised product testing** or **product quality assurance**, depending on type (Annex VI/VII) |
| 2 (non-electrical) | Non-electrical equipment of category 2 | **Internal production control** with technical file deposited with a Notified Body (Annex VIII) |
| 3 | Zone 2/22 equipment | **Internal production control** (Annex VIII); the manufacturer self-declares |
| Protective systems | Flame arresters, explosion venting devices, suppression systems | EU-type examination or per-category procedures |
| Safety, controlling, and regulating devices | Devices outside the explosive area that assure safe function of equipment inside | Treated within the directive, and classified by their role in the safety function |

The summary is **simplified**: the exact module (Annex) depends on equipment category, whether it is electrical, and on the type of protection. Always confirm against the directive text and the notified body's guidance [Unverified: summary for orientation].

**Documentation set** for a manufacturer includes: technical file, risk analysis against the Essential Health and Safety Requirements (EHSRs in Annex II), **EU Declaration of Conformity**, instructions in the languages of the destination countries, and markings.

**Presumption of conformity** is available by applying **harmonized standards** (EN 60079 series for electrical equipment, EN ISO 80079 series for non-electrical equipment). The harmonized standards listed in the Official Journal change over time.

---

### ATEX Directive 1999/92/EC: Employer Obligations

An employer where explosive atmospheres may occur must:

1. **Assess explosion risks** (likelihood and duration, presence of ignition sources, installations, substances, interactions).
2. **Take technical and organizational measures** with the following hierarchy:
   - **Primary protection**: prevent formation of explosive atmospheres (substitution, inerting, limiting concentration, ventilation).
   - **Secondary protection**: avoid ignition sources (zoning, equipment selection, control of static electricity, hot work permits).
   - **Tertiary protection**: mitigate the effects (explosion-resistant design, venting, suppression, isolation, emergency procedures).
3. **Classify places** into zones and mark entrances with the **Ex warning sign** (a yellow triangle with black letters "Ex").
4. **Prepare an Explosion Protection Document (EPD)**, revised whenever the workplace, equipment, or work organization changes significantly.
5. **Coordinate** among employers sharing a workplace (contractors and operators).
6. **Train workers** and apply permit-to-work systems for maintenance.
7. **Verify the explosion safety of the overall installation** (including organizational measures and equipment) before first use, and re-verify when changes occur.

**Content of the Explosion Protection Document:**

- Explosion risk assessment results
- Measures taken to meet the directive's requirements
- Areas classified into zones, with drawings
- Areas where minimum requirements apply
- Workplace and work equipment design, operation, maintenance
- Coordination measures among employers
- Reference to relevant inspections, permit systems, and training

---

### Ignition Sources (13 Types)

EN 1127-1 lists thirteen potential ignition sources. Effective ignition source assessment is central to both manufacturers and users.

| # | Ignition Source | Example in Industrial Automation |
| --- | --- | --- |
| 1 | Hot surfaces | Motors, heaters, bearings, brakes, steam lines |
| 2 | Flames and hot gases (including hot particles) | Welding, grinding sparks, exhaust |
| 3 | Mechanically generated sparks | Friction, impact, grinding, metal-on-metal contact |
| 4 | Electrical apparatus | Switches, relays, contactors, motor windings |
| 5 | Stray electric currents and cathodic corrosion protection | Return currents, welding currents, induced currents |
| 6 | Static electricity | Moving conveyor belts, pneumatic conveying, plastic films, personnel |
| 7 | Lightning | Direct strikes and induced surges |
| 8 | Radio-frequency (RF) electromagnetic waves (9 kHz to 300 GHz) | Wireless devices, radar level gauges, RFID readers, antennas |
| 9 | Electromagnetic waves (300 GHz to 3×10⁶ GHz) | Strong focused light, lasers |
| 10 | Ionizing radiation | X-ray and isotope gauges |
| 11 | Ultrasonics | High-power transducers |
| 12 | Adiabatic compression and shock waves | Rapid gas compression, valve opening |
| 13 | Exothermic reactions, including self-ignition of dusts | Dust layer smoldering, chemical reactions |

**Static electricity** deserves attention in automation. Typical measures include:

- **Bonding and grounding** of all conductive parts, with resistance to earth below about $10^6\ \Omega$ for static dissipation (often a stricter value for practical monitoring) [Unverified: limit varies by standard; IEC TS 60079-32-1 is the usual reference].
- Using **dissipative** or **conductive** materials for conveyor belts, hoses, and flooring.
- Limiting flow velocities for non-conductive liquids when filling.
- Avoiding non-conductive plastic surfaces larger than the permitted area in Zone 0/1 and IIC environments.

#### Wireless and RF Ignition Risk

Radio-frequency sources can induce sparks in unintended receiving "antennas" (pipes, structures, cable runs). The threshold power depends on frequency and gas group. A commonly cited approach limits **threshold power** for transmitters in hazardous areas in line with **IEC 60079-0** (for example, 2 W for continuous transmitters in IIA/IIB, and lower, 1.5 W or 1 W, for IIC) [Unverified: thresholds depend on the edition and the radio frequency class; verify against IEC 60079-0 for the target edition]. Mobile phones, Wi-Fi, WirelessHART, ISA100, Bluetooth, and LoRa devices are normally certified for use in Zones 1 or 2 when listed with an appropriate Ex marking, or are controlled through procedures that keep non-certified devices out of the area.

---

### Installation, Inspection, and Maintenance

**IEC 60079-14** governs design, selection, and erection of electrical installations. **IEC 60079-17** covers inspection and maintenance. **IEC 60079-19** covers repair, overhaul, and reclamation of equipment, and **IEC 60079-10-1/-2** covers classification. **IEC 60079-29** addresses gas detectors. **IEC 60079-32-1** gives electrostatic guidance. In the EU, directive-compliant national regulations and employer procedures call for competent personnel.

#### Selection Checklist

1. Confirm the **zone** and **gas/dust group** of the location from the classification documents.
2. Pick the **equipment category/EPL** that suits that zone (or higher).
3. Verify **gas/dust group** ≥ requirement (IIC covers IIB/IIA).
4. Verify **temperature class/surface temperature** against the lowest AIT/MIT.
5. Check **ambient temperature range**, including solar loading and process heat.
6. Select the **IP rating** (especially IP6X for dust) and corrosion resistance for the environment.
7. Confirm **special conditions (X)** are achievable on site.
8. Use certified **cable glands, plugs, stopping plugs, and conduit seals** with correct entry thread and protection concept.
9. Plan **cable selection and routing**, including IS cable identification (commonly light blue sheaths) and separation from non-IS cables.
10. Prepare **documentation**: certificates, datasheets, loop drawings, IS entity checks, inspection records.

#### Types of Inspection (per IEC 60079-17)

| Type | Scope |
| --- | --- |
| **Initial** | Complete inspection of all equipment and installation before commissioning |
| **Periodic** | Recurring checks at planned intervals, based on equipment type, environment, and history |
| **Continuous supervision** | Frequent attendance, inspection, and maintenance by trained personnel |

Inspection grades are **Visual**, **Close**, and **Detailed**, with increasing depth of access and testing. Routine periodic intervals are often around 3 years for general installations when conditions are stable, shortened after faults, modifications, or in harsh environments [Unverified: interval is a risk-based decision and not a universal figure].

#### Common Faults in the Field

| Fault | Consequence | Prevention |
| --- | --- | --- |
| Missing blanking plugs or non-Ex plugs in unused entries | Loss of enclosure protection | Use certified plugs only |
| Wrong gland type or thread | Loss of Ex d flame path or IP rating | Verify certification and thread compatibility |
| Damaged flame paths (scratches, paint, corrosion) | Ex d protection voided | Handle covers carefully, never use sealants on flame paths unless permitted |
| Open covers or loose bolts | Loss of IP and flame containment | Torque-check, tag verification |
| Unauthorized modification (drilling, adding components) | Invalid certification | Management of change, re-certification |
| Intrinsic safety circuits mixed with non-IS circuits | Loss of energy limitation | Segregation, labelling, separate trunking |
| Missing earth bonding | Static or fault current hazard | Bonding checks as part of inspection |
| Corroded or damaged enclosures | Reduced IP and mechanical strength | Periodic inspection, replace as needed |
| Use of non-certified tools or portable devices | Potential ignition | Procedures and permit control |

---

### Non-Electrical Equipment and Explosion Protection of Plant

ATEX covers **non-electrical** equipment too, for which the **ISO 80079-36** (basic method and requirements) and **ISO 80079-37** (protection by constructional safety "c", control of ignition source "b", liquid immersion "k") standards apply. Typical items: pumps, gearboxes, couplings, brakes, fans, conveyors, bucket elevators, and valves.

For dust handling plants, **explosion protection by design** includes:

- **Prevention:** inerting, moisture control, ignition source elimination, housekeeping, earthing.
- **Containment:** pressure-shock-resistant vessels designed to withstand the maximum explosion pressure.
- **Explosion venting** (EN 14491 / NFPA 68): vent panels or doors sized from vessel volume, $K_{St}$, $P_{max}$, and reduced pressure $P_{red}$.
- **Explosion suppression** (EN 14373 / NFPA 69): detectors trigger suppressant discharge.
- **Explosion isolation:** rotary valves, fast-acting valves, chemical barriers, or flap valves prevent propagation between connected equipment.

**Vent area (illustrative, for orientation only).** A simplified correlation from older VDI 3673 practice relates vent area $A_v$ to vessel volume $V$, $K_{St}$, and reduced pressure $P_{red}$, for example:

$$A_v \approx \left[0.1264\log_{10}K_{St} - 0.0567\,P_{red,max} + 0.1075\,P_{stat} - 0.0000\ldots\right]V^{0.75}$$

This is **not given as a design formula here**, since the exact coefficient set depends on the standard and its validity ranges. Real vent sizing must use the current EN 14491 or NFPA 68 method and the supplier's certified vent devices [Unverified: coefficients omitted deliberately; use the standard].

---

### Hazardous Areas in Industry 4.0 and CPS

Hazardous areas pose design constraints and opportunities for CPS architectures.

| Domain | Challenge | Approach |
| --- | --- | --- |
| **Smart sensing** | Power budget of IS circuits limits sensor capability | Low-power sensors, energy harvesting, 4-20 mA HART, FISCO, Ethernet-APL |
| **Wireless instrumentation** | RF ignition limits, battery and surface temperature rules | Certified Ex wireless nodes (WirelessHART, ISA100.11a, LoRaWAN, Bluetooth LE) with limited transmit power |
| **Edge and compute** | Standard IT hardware is not Ex-rated | Place edge gateways in safe areas, or use Ex-certified (Ex d, Ex e, Ex p, Ex nA) industrial PCs and thin clients |
| **Mobile robots and drones** | Batteries, motors, sensors are ignition sources | Ex-certified inspection robots and drones (Zone 1/2 products exist for oil and gas and chemical use), or operate outside zones |
| **Condition monitoring** | Many sensors per asset | IS accelerometers and temperature sensors, wireless vibration nodes, Ex-rated cameras |
| **Gas detection** | Detection coverage, SIL requirements | Fixed catalytic, infrared, and open-path detectors with voting logic and safety function integration |
| **Remote operation** | Fewer people in hazardous areas | Remote I/O in Ex enclosures, remote operation rooms, and digital twin-based operations |
| **Digital twin and AR** | Handheld device use in zones | Ex-certified tablets and smart glasses, or AR content accessed from outside zones |
| **Maintenance** | Certified repair and records | Digital Ex equipment registers with certificate links, inspection history, and QR-linked records |
| **Cybersecurity** | Safety consequences of compromise | Network segmentation, IEC 62443 zones/conduits, secure remote access with permit control |

#### Remote I/O in Hazardous Areas

Remote I/O systems for Zone 1/2 can be installed:

- **in Zone 2 / Zone 1** with Ex e / Ex d / Ex p enclosures and **IS** field circuits on the module side (for example, modules with Ex ia/ib outputs), or
- **in the safe area**, with **IS barriers or isolators** connected to field devices by IS cabling.

#### Hazardous Area Asset Register (Data Model Example)

A data-driven approach treats each Ex asset as a record linked to its certificate and location classification. This supports automated verification that equipment is suitable for its zone.

```python
from dataclasses import dataclass

# Ordering: higher number = more severe/restrictive requirement
GAS_GROUP_RANK = {"IIA": 1, "IIB": 2, "IIC": 3}
EPL_FOR_ZONE   = {"0": "Ga", "1": "Gb", "2": "Gc"}
EPL_RANK       = {"Gc": 1, "Gb": 2, "Ga": 3}         # higher is more protective
TEMP_CLASS_MAX = {"T1": 450, "T2": 300, "T3": 200,
                  "T4": 135, "T5": 100, "T6": 85}   # deg C max surface temp

@dataclass
class Location:
    tag: str
    zone: str           # "0", "1", "2"
    gas_group: str      # required minimum group (IIA/IIB/IIC)
    ait_c: float        # lowest auto-ignition temperature of materials present
    ambient_max_c: float
    ambient_min_c: float

@dataclass
class ExAsset:
    tag: str
    epl: str            # Ga / Gb / Gc
    gas_group: str      # group the equipment is certified for
    temp_class: str     # T1..T6
    ta_min_c: float
    ta_max_c: float
    x_conditions: bool  # certificate has an 'X' suffix?

def check_suitability(loc: Location, asset: ExAsset) -> list[str]:
    issues = []
    if EPL_RANK[asset.epl] < EPL_RANK[EPL_FOR_ZONE[loc.zone]]:
        issues.append(f"EPL {asset.epl} insufficient for Zone {loc.zone}")
    if GAS_GROUP_RANK[asset.gas_group] < GAS_GROUP_RANK[loc.gas_group]:
        issues.append(f"Gas group {asset.gas_group} < required {loc.gas_group}")
    # Surface temperature must be below AIT, with a margin set by site policy.
    # Many standards require a 20 percent margin for T4-T6, 5 K for T1-T3 [Unverified: margin varies by edition]
    t_max = TEMP_CLASS_MAX[asset.temp_class]
    if t_max >= loc.ait_c:
        issues.append(f"Temp class {asset.temp_class} ({t_max} C) not below AIT {loc.ait_c} C")
    if asset.ta_min_c > loc.ambient_min_c or asset.ta_max_c < loc.ambient_max_c:
        issues.append("Ambient range of equipment does not cover site range")
    if asset.x_conditions:
        issues.append("Certificate has X conditions: verify compliance on site")
    return issues

loc = Location("TK-101-LT", zone="1", gas_group="IIB", ait_c=215.0,
               ambient_max_c=45.0, ambient_min_c=-10.0)
asset = ExAsset("LT-101", epl="Gb", gas_group="IIC", temp_class="T4",
                ta_min_c=-20.0, ta_max_c=60.0, x_conditions=True)

for line in check_suitability(loc, asset) or ["Suitable"]:
    print(line)
```

**Output**

```text
Certificate has X conditions: verify compliance on site
```

The script flags the X-condition for human review and finds nothing else wrong: EPL Gb meets Zone 1, group IIC covers IIB, T4 (135 °C) is below the 215 °C AIT, and the ambient range covers the site. The check is a **teaching sketch** that omits dust logic, ingress protection, cable glands, entity matching, and the margin rules, and does not replace a competent person's assessment.

---

### Gas Detection and Safety Functions

Fixed gas detection often serves as a **layer of protection** that is separate from zone-based equipment protection. Typical roles:

- **Early warning alarms** at a low alarm level (often 10–25% LEL) and **high alarm** at 20–60% LEL, driving ventilation increase or shutdown [Unverified: alarm setpoints are set by site risk assessment and regulation].
- **Safety instrumented functions (SIFs)** that isolate sources or de-energize non-Ex equipment on a confirmed high gas alarm, designed to **IEC 61511** (process industry) with a target SIL set by risk assessment.

**Detector technologies**

| Technology | Detects | Notes |
| --- | --- | --- |
| Catalytic bead | Most flammable gases | Needs oxygen, susceptible to poisoning (silicones, sulfur compounds) |
| Infrared point (NDIR) | Hydrocarbons, CO₂ | No oxygen needed, poison-resistant, not for hydrogen |
| Open-path infrared | Hydrocarbons over long beams | Wide-area coverage |
| Electrochemical | Toxic gases and oxygen | Limited life, drift |
| Thermal conductivity | Hydrogen, high-concentration gases | Hydrogen-capable |
| Ultrasonic gas leak detector | Pressurized gas releases | Detects acoustic signature of leaks |

**Voting logic.** Typical arrangements (1oo2, 2oo3) reduce spurious trips while retaining safety. For a system with $N$ detectors requiring $M$ in alarm ("MooN"), the spurious trip rate falls and the dangerous failure probability rises relative to 1ooN, so the architecture is a design trade-off.

```mermaid
flowchart LR
    GD1[Gas detector 1] --> LS[Logic solver: 2oo3 voting - SIL rated]
    GD2[Gas detector 2] --> LS
    GD3[Gas detector 3] --> LS
    LS --> A[Alarm and beacons]
    LS --> V[Increase ventilation]
    LS --> S[Shutdown non-Ex equipment]
    LS --> I[Isolate source valve]
    LS -. status via OPC UA .-> SCADA[SCADA / DCS / Alarm management]
```

---

### Worked Example: Classifying a Battery Charging Room

**Scenario.** A room houses 40 lead-acid forklift batteries charged simultaneously. During charging, batteries emit hydrogen and oxygen. The room is 12 m × 8 m × 4 m ($V = 384$ m³) and has a mechanical extract fan.

**Example**

**Step 1: Source of release.** Hydrogen evolves from each battery during charging, which is a **primary grade** of release (expected in normal operation periodically), concentrated at vents and the room's ceiling since hydrogen is much lighter than air.

**Step 2: Hydrogen generation estimate.** A common approximation for lead-acid cells during charging gives a hydrogen evolution of about $0.42\ \text{L/h}$ per Ah of overcharge current per cell [Unverified: coefficient and gassing fraction vary with charger type and battery state; use the battery manufacturer's data or the relevant standard, such as EN 50272-3 for traction batteries].

For 40 batteries, each with 24 cells and 1 A overcharge current at the gassing stage: total cell-amperes = $40 \times 24 \times 1 = 960$ A·cell, so

$$G_{H_2} \approx 0.42 \times 960 \approx 403\ \text{L/h} = 0.40\ \text{m}^3/\text{h}$$

**Step 3: Ventilation requirement.** To keep hydrogen below a safe fraction of its LEL (4 vol%), for example 1 vol% (25% of LEL):

$$Q_{req} = \frac{G_{H_2}}{C_{target}} = \frac{0.40}{0.01} = 40\ \text{m}^3/\text{h}$$

The room's extract fan delivering, say, 1,200 m³/h (about 3 air changes per hour for 384 m³) exceeds the requirement by a factor of 30, giving **high dilution** if air reaches the battery surfaces and the fan is reliable.

**Step 4: Zone assignment.** With high ventilation and good availability (fan interlocked with the chargers so charging stops if the fan fails), the explosive atmosphere is limited to a very small extent around vents, which falls under "negligible extent" or Zone 2 near the vents, and the bulk of the room is non-hazardous. If the ventilation is only natural or availability is poor, a Zone 1 or Zone 2 designation with larger extent is likely.

**Step 5: Equipment.** Where Zone 2 around vents applies, hydrogen requires **gas group IIC** and a temperature class that suits hydrogen (AIT about 560 °C, so T1 or higher is technically acceptable; T3 or T4 is commonly selected for practicality). Equipment must be at least **EPL Gc / category 3G**. Chargers are normally placed outside the room or in a separate non-classified space.

**Step 6: Controls and documentation.** Add a hydrogen detector at the ceiling (hydrogen rises), interlock chargers with the ventilation, post "no ignition sources" signage, and record the classification, assumptions, and drawings in the EPD.

**Conclusion of the example:** The calculation shows how process data (charging current), ventilation, and gas properties combine into a zone decision, and why ventilation availability is as important as ventilation capacity.

---

### Regional Systems and Equivalence

| Region / System | Directive / Scheme | Marking | Standards |
| --- | --- | --- | --- |
| European Union | ATEX 2014/34/EU and 1999/92/EC | CE + Ex hexagon | EN 60079, EN ISO 80079 |
| International | IECEx System | IECEx certificate and marking | IEC 60079 |
| United Kingdom | UKEX Regulations | UKCA + Ex hexagon [Unverified: confirm transition status] | BS EN 60079 (designated standards) |
| United States | NEC Articles 500–506, OSHA; NFPA | Class/Division or Zone marking; testing by NRTLs (UL, FM, CSA) | UL 60079 series, ANSI/ISA 60079, FM 3600 |
| Canada | CEC Section 18 | cCSAus or equivalent | CSA C22.2 / CSA 60079 |
| Brazil | INMETRO | OCP certificates | ABNT NBR IEC 60079 |
| China | CCC / NEPSI | China Ex marks | GB 3836 series |
| Russia and EAEU | EAC TR CU 012/2011 | EAC Ex | GOST |

Certificates are not always interchangeable between systems. IECEx certificates help global manufacturers, but local acceptance still follows national rules. Always verify the current regulation in the country of installation [Unverified: dates and schemes change].

---

### Common Misconceptions

| Misconception | Reality |
| --- | --- |
| "ATEX certification of a product means any area is OK" | Equipment must match **zone, group, temperature class, and ambient range** of the specific location. |
| "Ex d means gas cannot enter" | Ex d tolerates gas entry and contains an internal explosion. |
| "Zone 2 is safe for any electrical equipment" | Zone 2 still needs certified or suitably assessed equipment, with Gc/3G minimum (or non-sparking and hot-surface-limited per IEC 60079-15 practice). |
| "Non-electrical equipment is outside ATEX" | Pumps, gearboxes, couplings, brakes, and fans fall within Directive 2014/34/EU. |
| "Classification is done once" | It must be **reviewed** after process, material, layout, or ventilation changes. |
| "Wireless devices are harmless" | RF energy can ignite atmospheres through induced sparks; devices need appropriate certification or controls. |
| "IIC equipment can't be used in IIA" | IIC equipment **covers** IIB and IIA. |
| "A dust layer is not a hazard if there is no cloud" | Layers can self-heat and ignite and can become a cloud when disturbed. |
| "Intrinsic safety needs no documentation" | IS loops require **entity or system documentation** and verification. |

---

### Best Practices

**Key Points**

- **Eliminate or reduce the hazard first**: substitution, inerting, closed systems, and ventilation reduce the need for expensive Ex equipment.
- **Treat classification as a living document**: tie it to management of change, and re-review after process or layout changes.
- **Select by every attribute**: zone/EPL, group, temperature class or surface temperature, ambient range, IP rating, and special conditions.
- **Prefer intrinsic safety** for instrumentation and CPS sensor layers, because it lowers cost and allows live maintenance.
- **Keep non-Ex IT and edge computing in safe areas** where practical, and use certified Ex hardware only where required.
- **Manage electrostatics and RF**: bond and ground, use dissipative materials, and control wireless devices and portable equipment.
- **Inspect with competent personnel** per IEC 60079-17, record results, and keep the certificate and drawing set current.
- **Use certified accessories**: glands, plugs, and fittings are part of the protection concept.
- **Document everything**: classification drawings, EPD, equipment register, entity checks, inspection logs, and training records.
- **Combine layers of protection**: classification and equipment selection, gas detection, ventilation interlocks, safety instrumented functions, and mitigation measures.
- **Integrate with cybersecurity**: protect safety-relevant systems under IEC 62443, since compromise can create hazards.
- **Verify the local legal framework** and the current edition of every standard before design or procurement.

---

**Conclusion**

Hazardous area classification and ATEX form the safety backbone of any plant that handles flammable gases, vapors, mists, or combustible dusts. Classification quantifies where and how often an explosive atmosphere may exist, ATEX and IECEx ensure that equipment is built and certified to match, and the employer's obligations bind everything into an explosion protection document and an inspected, maintained installation. In Industry 4.0 and CPS contexts, sensors, wireless nodes, edge devices, and mobile robots must be deployed within these constraints, which pushes designs toward intrinsic safety, safe-area computing, Ex-certified hardware where needed, and strong asset and certificate data management. Successful programs combine sound engineering judgement, competent people, current standards, and continuous review.

**Related Topics**

- IEC 60079-10-1 and 10-2 classification calculations and software tools
- Intrinsic safety loop design, entity and FISCO verification
- Ethernet-APL and intrinsically safe industrial Ethernet
- Dust explosion protection: venting, suppression, and isolation design
- Pressurized enclosures and purge systems (Ex p)
- Electrostatic hazard control and IEC TS 60079-32-1
- Functional safety (IEC 61511, IEC 61508) and gas detection safety functions
- Wireless technologies and RF ignition limits in hazardous areas
- Ex-certified robots, drones, and mobile computing devices
- Explosion Protection Document preparation and management of change
- North American Class/Division versus Zone approaches (NEC 500/505)
- IEC 62443 cybersecurity for process and hazardous-area facilities