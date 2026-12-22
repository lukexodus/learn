## Short Circuit Current Rating and Arc Flash Labels


### Overview

Two related but distinct safety ratings and markings apply to every industrial control panel that is connected to a power source:

1. **Short-circuit current rating (SCCR)** is a property of the *equipment*. It is the maximum prospective short-circuit current, at a stated voltage, that a component or an assembly can withstand when protected by specified overcurrent protective devices, without creating a fire or shock hazard or a rupture of the enclosure. It is marked on the panel nameplate.
2. **Arc flash labels** (also called arc flash warning labels) communicate a property of the *installation and the work situation*. They warn qualified persons that an arc flash hazard exists, and they record data such as the nominal system voltage, the arc flash boundary, and the incident energy or the required personal protective equipment (PPE) category. They are applied in the field to equipment such as panelboards, switchboards, industrial control panels, and motor control centers that are likely to be examined, adjusted, serviced, or maintained while energized.

A panel can have a high SCCR and still present a severe arc flash hazard, because the two ratings answer different questions:

| Aspect | Short-Circuit Current Rating | Arc Flash Label |
| --- | --- | --- |
| **Question answered** | Can the equipment survive a fault without catastrophic failure? | How much energy could a worker be exposed to during energized work, and how should they be protected? |
| **Property of** | The equipment (design and component selection) | The installation (system studies, upstream devices, location) |
| **Determined by** | Component ratings, tested combinations, UL 508A Supplement SB, listings | Arc flash study per IEEE 1584 or table methods per NFPA 70E |
| **Typical marking** | Nameplate: "Short Circuit Current Rating: 65 kA RMS Symmetrical, 480 V Maximum" | Warning label with boundary, incident energy, PPE or category, voltage |
| **Applied by** | Panel builder at the factory | Owner, contractor, or engineer in the field after the study |
| **Key standards** | UL 508A, NFPA 79, NFPA 70 (NEC) 409.110, IEC 60204-1, IEC 61439-1 | NFPA 70E, IEEE 1584, NFPA 70 (NEC) 110.24 and 110.16, ANSI Z535.4 |
| **Changes when** | Components are added, replaced, or substituted | The utility source, upstream protection, transformer, or system configuration changes |

[Inference] Standards editions, local amendments, and authority having jurisdiction (AHJ) requirements vary, so confirm the edition in force for each project.

### Fault Current Fundamentals

#### Types of Faults

A short circuit occurs when current flows through an unintended low-impedance path. Industrial power systems experience several fault types:

| Fault Type | Description | Typical Severity |
| --- | --- | --- |
| **Three-phase (bolted)** | All three phases shorted together with negligible impedance | Usually the highest current in a three-phase system; the basis for SCCR and interrupting rating comparisons |
| **Line-to-line** | Two phases shorted | About 87% of the three-phase value (a standard approximation) |
| **Line-to-ground** | One phase to ground or equipment frame | Can be higher or lower than the three-phase value depending on source grounding |
| **Arcing fault** | Fault current flows through an ionized air gap rather than a solid conductor | Lower current than a bolted fault but sustained, producing intense heat and pressure |

#### Available Fault Current

The **available fault current** (also called prospective short-circuit current) at a point is the maximum current the system could deliver to a bolted fault at that point. It depends on the source impedance, transformer impedance, conductor impedance, and contribution from motors.

For a three-phase transformer, the full-load current is:

$$I_{FL} = \frac{S}{\sqrt{3} \cdot V_{LL}}$$

where $S$ is the transformer rating in VA and $V_{LL}$ is the secondary line-to-line voltage. If the transformer impedance is $Z\%$ and the source (utility) is considered infinite, the maximum available fault current at the transformer secondary terminals is approximately:

$$I_{sc} = \frac{I_{FL}}{Z_{pu}} = \frac{I_{FL} \cdot 100}{Z\%}$$

**Example**

A 500 kVA, 480 V three-phase transformer with 5.75% impedance:

$$I_{FL} = \frac{500000}{1.732 \cdot 480} \approx 601\ \text{A}$$



$$I_{sc} = \frac{601 \cdot 100}{5.75} \approx 10{,}450\ \text{A}$$

**Output**

The available fault current at the transformer secondary is about 10.5 kA, assuming an infinite source. Real systems have finite source impedance, so the actual value is somewhat lower.

#### Effect of Conductor Impedance

Conductor impedance between the source and the panel reduces the available fault current. A widely used simplified approach, the **point-to-point method**, calculates a multiplier:

$$f = \frac{1.732 \cdot L \cdot I_{sc,upstream}}{C \cdot n \cdot V_{LL}}, \qquad M = \frac{1}{1 + f}, \qquad I_{sc,downstream} = I_{sc,upstream} \cdot M$$

where $L$ is the one-way conductor length in feet, $C$ is a constant that depends on conductor size, material, and raceway type (taken from published tables), $n$ is the number of conductors per phase, and $V_{LL}$ is the line-to-line voltage.

**Example**

Take $I_{sc,upstream} = 10{,}450\ \text{A}$ at 480 V, a feeder of $L = 100\ \text{ft}$, $n = 1$, and an illustrative constant $C = 10{,}000$. [Inference] The value of $C$ is an assumed illustrative number. Use the published table for the actual conductor size and raceway material.

$$f = \frac{1.732 \cdot 100 \cdot 10450}{10000 \cdot 1 \cdot 480} = \frac{1{,}810{,}000}{4{,}800{,}000} \approx 0.377$$



$$M = \frac{1}{1 + 0.377} \approx 0.726$$



$$I_{sc,downstream} \approx 10450 \cdot 0.726 \approx 7{,}590\ \text{A}$$

**Output**

The available fault current at the panel is about 7.6 kA. Longer or smaller feeders reduce it further, which is why the same panel can be adequately rated at one location and inadequately rated at another.

#### Motor Contribution

Running motors act as generators for a few cycles after a fault and feed current back into it. A common planning approximation is that induction motor contribution is about four to six times the combined motor full-load current, so a bank of motors adds measurably to the available fault current at nearby buses. [Inference] The multiplier used by a study depends on the motor type and the method adopted.

### Short-Circuit Current Rating (SCCR)

#### Definitions and Related Ratings

Several ratings are often confused. They are related but not interchangeable.

| Rating | Applies To | Meaning |
| --- | --- | --- |
| **Short-circuit current rating (SCCR)** | Component or assembly (panel) | Maximum prospective fault current the equipment can withstand when protected by specified devices |
| **Interrupting rating (IR) / ampere interrupting capacity (AIC)** | Overcurrent protective devices (breakers, fuses) | Maximum fault current the device can safely interrupt at a stated voltage |
| **Withstand rating** | Equipment (for example, a busbar or disconnect) | Ability to carry a fault current for a time without damage, often tied to a specific upstream device |
| **Series rating** | A combination of two devices | A tested combination in which the upstream device helps the downstream one interrupt a fault above its own interrupting rating |
| **Short-time withstand current ($I_{cw}$)** | Assemblies per IEC 61439 | Current the assembly can carry for a specified time, typically 1 s |
| **Conditional short-circuit current ($I_{cc}$)** | Assemblies per IEC 61439 | Prospective current the assembly can withstand when protected by a specified short-circuit protective device |

Key relationship: the **interrupting rating of an overcurrent device must equal or exceed the available fault current at its line terminals**, and the **SCCR of the panel must equal or exceed the available fault current at the point where the panel is installed**.

$$SCCR_{panel} \geq I_{available,\ at\ panel\ line\ terminals}$$

#### The Weakest Link Principle

For an industrial control panel evaluated under UL 508A, the panel SCCR is limited by the **lowest-rated power-circuit component** in the assembly, unless the rating is increased by methods the standard permits. The control circuit is evaluated separately (generally a smaller concern, subject to limits on the transformer and the control-circuit overcurrent protection used).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-label="Weakest-link principle for panel short-circuit current rating, showing a bar chart of component SCCR values with the lowest limiting the panel to 5 kA unless current-limiting protection raises it">
<rect x="0" y="0" width="760" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Panel SCCR Limited by Weakest Component (svg_diagram)</text>
<line x1="90" y1="50" x2="90" y2="290" stroke="#333333" stroke-width="2" />
<line x1="90" y1="290" x2="730" y2="290" stroke="#333333" stroke-width="2" />
<text x="30" y="170" font-family="Arial, sans-serif" font-size="12" fill="#222222" transform="rotate(-90 30 170)" text-anchor="middle">Component SCCR (kA, illustrative)</text>
<line x1="86" y1="290" x2="94" y2="290" stroke="#333333" /><text x="80" y="294" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">0</text>
<line x1="86" y1="230" x2="94" y2="230" stroke="#333333" /><text x="80" y="234" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">20</text>
<line x1="86" y1="170" x2="94" y2="170" stroke="#333333" /><text x="80" y="174" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">40</text>
<line x1="86" y1="110" x2="94" y2="110" stroke="#333333" /><text x="80" y="114" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">60</text>
<line x1="86" y1="62" x2="94" y2="62" stroke="#333333" /><text x="80" y="66" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">80</text>
<rect x="120" y="98" width="70" height="192" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="155" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">65</text>
<text x="155" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Disconnect</text>
<rect x="220" y="62" width="70" height="228" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="255" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">100</text>
<text x="255" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Branch fuses</text>
<rect x="320" y="170" width="70" height="120" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="355" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">40</text>
<text x="355" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">VFD</text>
<rect x="420" y="260" width="70" height="30" fill="#fde7d3" stroke="#c26a00" stroke-width="3" />
<text x="455" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c26a00">5</text>
<text x="455" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Contactor</text>
<rect x="520" y="140" width="70" height="150" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="555" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">50</text>
<text x="555" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Terminal blocks</text>
<rect x="620" y="200" width="70" height="90" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="655" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">30</text>
<text x="655" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Power dist. block</text>
<line x1="95" y1="260" x2="725" y2="260" stroke="#c26a00" stroke-width="2" stroke-dasharray="7,4" />
<text x="725" y="254" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c26a00">Panel SCCR = lowest = 5 kA</text>
<text x="380" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">A current-limiting device ahead of the contactor, per its tested combination, may allow a higher panel rating.</text>
</svg>

### Determining Panel SCCR Under UL 508A

UL 508A, Supplement SB, describes a structured procedure for assigning an SCCR to an industrial control panel without testing the complete assembly. The summary below reflects the general method. [Inference] Exact procedure steps, tables, and permitted shortcuts depend on the edition of UL 508A, so follow the edition in force.

#### Method Overview

```mermaid
flowchart TD
    A["Identify all power-circuit components in the panel"] --> B["Find each component SCCR or tested combination rating"]
    B --> C{"Component has marked or listed SCCR?"}
    C -- "No" --> D["Use default rating from UL 508A table or replace component"]
    C -- "Yes" --> E["Record the rating, and any required upstream protection"]
    D --> E
    E --> F["Check for current-limiting devices: Class CC, J, L, R, T fuses or listed current-limiting breakers"]
    F --> G{"Current-limiting device upstream of lower-rated components?"}
    G -- "No" --> H["Panel SCCR = lowest component SCCR"]
    G -- "Yes" --> I["Compute limited let-through for the device at the available fault level"]
    I --> J{"Let-through at or below each downstream component rating?"}
    J -- "No" --> K["Panel SCCR limited by that component, or upgrade the component or fuse"]
    J -- "Yes" --> L["Panel SCCR may be raised to the rating of the current-limiting device"]
    H --> M["Compare with available fault current at installation"]
    K --> M
    L --> M
    M --> N{"Panel SCCR at or above available fault current?"}
    N -- "No" --> O["Redesign: upgrade components, add current-limiting fuses, or add a reactor or transformer"]
    O --> B
    N -- "Yes" --> P["Mark SCCR on nameplate and document in the SCCR calculation"]
```

#### Step-by-Step Procedure

1. **List all power-circuit components.** Include the main disconnect, branch protective devices, motor controllers (contactors, starters, VFDs), overload relays, power distribution blocks, terminal blocks, busbars, transformers, and any component that carries power-circuit current. Control-circuit devices, such as pushbuttons and PLC I/O powered from a limited-energy control circuit, are generally evaluated separately.
2. **Find each component's SCCR.** Take it from the manufacturer's marking, datasheet, or listing. Some components carry a standard rating; others have ratings that depend on the type and size of the upstream protective device (a **tested combination**).
3. **Apply default values where no rating is marked.** UL 508A provides default SCCR values for certain components when the manufacturer has not assigned a higher one. [Inference] These defaults are generally low (for example, a few kA for some component types), and the specific values depend on the edition. A common practice is to replace such parts with components that have a marked rating.
4. **Evaluate current-limiting protection.** A **current-limiting** device (for example, certain fuse classes or listed current-limiting circuit breakers) reduces the peak let-through current and the thermal energy so that downstream components see a smaller fault than the available one. When a downstream component's rating is higher than the let-through of the device protecting it at the available fault level, that component's effective limit can be raised.
5. **Determine the panel SCCR.** The panel rating is the lowest of the limiting values after considering any allowed increases. If the panel has several branches, consider each, with the lowest governing the panel unless the design isolates higher-rated sections.
6. **Compare with available fault current.** Confirm that the panel SCCR is equal to or greater than the available fault current at the installation point.
7. **Mark the nameplate** with the SCCR value, the maximum voltage, and any required upstream protection.
8. **Document the calculation** in the design record so it can be re-checked after any change.

#### Ways to Raise the Panel SCCR

| Method | How It Works | Considerations |
| --- | --- | --- |
| **Select components with higher marked SCCR** | Directly raises the limiting component | Sometimes costs more or increases size |
| **Use tested combinations** | Pairs a device with a specific upstream breaker or fuse that was tested to a higher rating | The upstream device must match the tested type, size, and class exactly |
| **Add current-limiting fuses** | Reduce let-through current for all downstream components | Fuse class, rating, and let-through data must be checked at the available fault level |
| **Add a current-limiting circuit breaker** | Same principle, with resettable protection | Must be listed as current limiting for the rating claimed |
| **Use an isolation or control transformer** | Impedance limits the fault current on the secondary | Applies to the secondary side only, and ratings must be verified |
| **Add line reactors or use a feeder with greater impedance** | Reduces the available fault current at the panel | Impacts voltage drop and may be impractical |
| **Divide the panel into separate enclosures or sections** | Isolates low-rated components behind additional protection | Increases cost and space |
| **Have the assembly tested** | Full-assembly testing establishes the rating by test | Costly; limited to specific configurations |

**Key Points**

- The **panel SCCR is not the sum or average** of component ratings. It is limited by the lowest-rated power-circuit component, subject to permitted improvements.
- A **marked SCCR on a component** is valid only for the conditions stated on the nameplate or datasheet, such as the type of protective device, maximum voltage, and maximum rating of the upstream device.
- **Substituting a component** (for example, a different brand of contactor) can change the SCCR. Every substitution should trigger a review.
- SCCR values are **specific to a voltage**. A rating at 480 V does not automatically apply at 600 V.

### SCCR Calculation Example

A simple 480 V, 3-phase motor control panel contains the components below. The available fault current at the installation is 22 kA. Ratings are illustrative. [Inference] Real ratings depend on the manufacturer, catalog number, and the upstream protection used.

| Component | Tag | Marked SCCR (kA) | Condition |
| --- | --- | --- | --- |
| Fusible disconnect | DS1 | 100 | With Class J fuses up to 60 A |
| Class J fuses | F1-F3 | 200 | Current-limiting |
| Power distribution block | PDB1 | 30 | With upstream Class J fuses, max 100 A |
| Starter (contactor + overload) | M1 | 65 | With Class J fuses up to 30 A |
| VFD | VFD1 | 100 | With Class J fuses up to 60 A, or specified breaker |
| Control transformer | T1 | 5 | Default value, no marked rating |
| Terminal block (power) | TB1 | 10 | Default value for the type |

**Analysis**

1. **Without improvement:** the lowest power-circuit component rating is the terminal block at 10 kA (and the transformer at 5 kA, if its primary is in the power circuit and unprotected by a limiting device). Panel SCCR would be 5 kA, which is below the 22 kA available.
2. **Control transformer:** the primary side is protected by dedicated fuses in the design. For primary-side fuses that are current limiting and are listed for the transformer, the transformer's limiting value can be improved. [Inference] Whether this approach is accepted depends on the edition of UL 508A and the marked data of the transformer.
3. **Terminal block:** the 10 kA rating is too low for 22 kA. Options are to replace it with a power terminal block marked for at least 22 kA with the specified fuses, or to locate it downstream of fuses that limit let-through below its withstand level.

**Output**

After replacing the terminal block with a part marked at 65 kA (with Class J fuses) and adding Class CC current-limiting fuses for the control transformer primary, the limiting component becomes the starter at 65 kA when protected by Class J fuses up to 30 A. The panel SCCR is **65 kA at 480 V**, which exceeds the 22 kA available.

**Nameplate example**

```plaintext
INDUSTRIAL CONTROL PANEL
Model:                CP-101
Serial No.:           2026-0142
Supply Voltage:       480 V AC, 3 Phase, 60 Hz
Full Load Current:    32 A (largest motor 15 A)
Short Circuit Current Rating:  65 kA RMS SYMMETRICAL, 480 V MAXIMUM
When protected by:    Class J fuses, 60 A maximum (feeder)
Enclosure Type:       NEMA 12
Wiring Diagram No.:   CP-101-E-001 Rev C
Manufacturer:         Example Controls, Anytown
Listing mark:         (as applicable for the listing body)
```

### Nameplate and Marking Requirements

Industrial control panels must carry a **nameplate** with certain data. The list depends on the standard and jurisdiction. Typical items under NFPA 70 (NEC) 409.110 and UL 508A include:

- Manufacturer's name, trademark, or other identification.
- Supply voltage, number of phases, and frequency.
- Full-load current for the panel, and the rating of the largest motor if applicable.
- **Short-circuit current rating** of the panel, with the voltage.
- Electrical wiring diagram number or the identification of the diagram or the location where it can be found.
- The enclosure type rating (if applicable).
- Any required upstream protection specification, for example "maximum fuse class and rating" or "when protected by a circuit breaker with a rating of..."

NEC 409.22 requires that the available fault current at the industrial control panel's installation location not exceed its marked short-circuit current rating, and that the installer document the available fault current and the calculation date. [Inference] Specific paragraph numbers and wording change between NEC editions, so verify them in the edition adopted locally.

For machinery covered by NFPA 79, the nameplate also states the short-circuit current rating of the machine's industrial control panel, and the installer must confirm that the available fault current does not exceed it. For IEC 60204-1 machine panels, the technical documentation records the prospective short-circuit current at the supply terminals and the short-circuit protective device ratings. For IEC 61439 assemblies, the rated short-time withstand current ($I_{cw}$) and the rated conditional short-circuit current ($I_{cc}$) are stated by the original manufacturer.

### Overcurrent Protection and Interrupting Rating

Selecting overcurrent devices for short-circuit capability follows two checks:

1. **Interrupting rating check.** Each breaker or fuse must have an interrupting rating at least equal to the available fault current at its line terminals.
2. **Component protection check.** Downstream components must withstand the let-through current and energy of the upstream device (this is what the SCCR evaluation covers).

#### Fuse Classes and Current Limitation

| Fuse Class | Typical Interrupting Rating | Current Limiting | Typical Use |
| --- | --- | --- | --- |
| **Class CC** | 200 kA | Yes | Control transformers, small loads |
| **Class J** | 200 kA | Yes | Motor branch circuits, feeders |
| **Class T** | 200 kA | Yes | Compact panels, high-density applications |
| **Class L** | 200 kA | Yes | Main feeders, large currents |
| **Class RK1 / RK5** | 200 kA | RK1 higher than RK5 | General branch protection |
| **Class H (plug or cartridge)** | 10 kA | No | Older or low-fault applications |

[Inference] Ratings above are typical published values and vary by manufacturer and voltage. Confirm in the fuse datasheet.

Current-limiting devices clip the fault before it reaches its prospective peak. For example, an available fault of 50 kA symmetrical RMS has a prospective peak of roughly 2.3 times the RMS value in a highly inductive circuit (about 115 kA), but a current-limiting fuse may restrict the peak to a fraction of that. Manufacturers publish **peak let-through** and **$I^2t$** curves, which are compared with the withstand data of the protected components.

The thermal stress during a fault is proportional to:

$$E_{thermal} = \int i^2 \, dt = I^2 t$$

where $I$ is the RMS current and $t$ is the clearing time. Current-limiting devices reduce $I^2 t$ by clearing quickly at lower peak current.

### Arc Flash Hazard

#### What an Arc Flash Is

An **arc flash** is a rapid release of energy caused by an electric arc between conductors or between a conductor and ground. It can produce temperatures of many thousands of degrees, intense radiant heat and light, a pressure wave, molten metal and shrapnel, and toxic gases. Causes include dropped tools, contamination, insulation failure, corrosion, and incorrect work practices. Even a fault with modest current can be dangerous if the clearing time is long.

#### Arc Flash vs Shock Hazard

| Hazard | Primary Mechanism | Protection Boundary |
| --- | --- | --- |
| **Arc flash** | Thermal and pressure effects of an arc | Arc flash boundary |
| **Shock** | Current through the body | Limited approach and restricted approach boundaries (NFPA 70E) |

Both are addressed in the electrical safety program, but the label focuses on arc flash.

#### Incident Energy

**Incident energy** is the thermal energy impressed on a surface at a specified working distance from the arc, normally expressed in cal/cm² (or J/cm²). A common reference is that about 1.2 cal/cm² can cause the onset of a second-degree burn on unprotected skin. [Inference] The threshold is a commonly cited value from NFPA 70E, and the burn injury physiology varies.

Conversion:

$$1\ \text{cal/cm}^2 = 4.184\ \text{J/cm}^2$$

Incident energy depends strongly on:

- **Available bolted fault current.**
- **Arcing current**, which is lower than bolted current.
- **Clearing time** of the upstream protective device (dominant factor).
- **System voltage** and **grounding**.
- **Electrode configuration** (for example, vertical conductors in a box, horizontal in a box, open air) and **enclosure dimensions**.
- **Working distance** (for example, 18 inches or 455 mm for low-voltage panels, a typical assumed value).
- **Gap between conductors**.

For a first-order feel of the time sensitivity, incident energy scales approximately in proportion to the arcing time when other factors are held constant:

$$E \propto I_{arc} \cdot t \cdot \frac{1}{D^{x}}$$

where $D$ is the working distance and $x$ is an exponent that depends on the configuration. [Inference] This is a qualitative relationship used for explanation only. It is not a substitute for the IEEE 1584 equations.

#### Arc Flash Boundary

The **arc flash boundary** is the distance from the arc source at which the incident energy equals **1.2 cal/cm²** (5 J/cm²). Persons inside the boundary require appropriate arc-rated PPE unless the equipment is placed in an electrically safe work condition.

### Arc Flash Risk Assessment Methods

NFPA 70E requires an **arc flash risk assessment** before work within the arc flash boundary on energized equipment. It identifies hazards, estimates the likelihood and severity of injury, and determines protective measures. Two approaches are permitted for specifying PPE:

| Method | Description | Typical Use |
| --- | --- | --- |
| **Incident energy analysis method** | An engineering study calculates incident energy and the arc flash boundary at each location, normally using IEEE 1584 | Detailed studies, high-energy systems, complex networks |
| **Arc flash PPE categories method** | Tables in NFPA 70E assign PPE categories (1 to 4) based on equipment type, voltage, and parameters such as maximum available fault current and maximum clearing time | Simple installations where the table conditions are satisfied |

The two methods must not be mixed on the same piece of equipment for the PPE selection (the label should use one method consistently). [Inference] The specific requirements of the current NFPA 70E edition should be followed.

#### IEEE 1584

IEEE 1584 provides empirical models for calculating arcing current, incident energy, and arc flash boundary for three-phase systems. The 2018 edition introduced significant changes versus the 2002 edition, including electrode configurations (for example VCB, VCBB, HCB, VOA, HOA), enclosure size corrections, and an expanded voltage range. [Inference] Calculation details are lengthy and differ by edition, so studies use dedicated software that implements the edition adopted by the project.

The overall workflow of an arc flash study is:

```mermaid
flowchart TD
    A["Collect data: one-line diagram, utility fault data, transformer, cable, device settings"] --> B["Build system model in study software"]
    B --> C["Run short-circuit study: bolted fault at each bus"]
    C --> D["Run protective device coordination study"]
    D --> E["Calculate arcing current and clearing time at each location"]
    E --> F["Calculate incident energy, arc flash boundary, working distance"]
    F --> G{"Incident energy acceptably low?"}
    G -- "No" --> H["Mitigate: faster trip settings, maintenance mode, current-limiting fuses, arc-resistant gear, remote operation"]
    H --> C
    G -- "Yes" --> I["Generate arc flash labels and report"]
    I --> J["Apply labels at each equipment location"]
    J --> K["Review and update when system changes or at least every 5 years"]
```

### Arc Flash Labels

#### Regulatory Basis

| Requirement | Source | Summary |
| --- | --- | --- |
| **Equipment field marking** | NFPA 70 (NEC) 110.16 | Electrical equipment such as switchboards, panelboards, industrial control panels, meter socket enclosures, and motor control centers in other than dwelling units, that are likely to require examination, adjustment, servicing, or maintenance while energized, shall be field marked with a label warning of potential electric arc flash hazards. The marking must be clearly visible to qualified persons before they work on the equipment. |
| **Label content (NEC)** | NFPA 70 (NEC) 110.16(B) | Warning label content includes the nominal system voltage, the arc flash boundary, and at least one of: the available incident energy with the corresponding working distance, the arc flash PPE category, the minimum arc rating of clothing, or the site-specific level of PPE. |
| **Label requirements (70E)** | NFPA 70E, Article 130 | Equipment labels must include the nominal system voltage and arc flash boundary, plus either available incident energy and working distance, or the arc-rated clothing minimum, or the site-specific PPE level. Labels must be updated when changes occur and the arc flash risk assessment must be reviewed at intervals not exceeding five years. |
| **Label design** | ANSI Z535.4 | Specifies signal words (Danger, Warning, Caution), colors, and layout for product safety signs and labels |
| **Service equipment and available fault current** | NFPA 70 (NEC) 110.24 | Service equipment in other than dwelling units must be field marked with the maximum available fault current and the date of the calculation |
| **Applicability in Canada** | CSA Z462 | Canadian workplace electrical safety standard aligned with NFPA 70E |
| **Regulatory enforcement (US workplace)** | OSHA 29 CFR 1910 Subpart S | OSHA requires employers to protect workers from electrical hazards. NFPA 70E is widely used as consensus guidance for demonstrating compliance. |

[Inference] Section numbers, wording, and exact requirements change between code editions, and local amendments apply. Confirm them in the edition adopted by the AHJ for each project.

#### Typical Label Elements

A conforming arc flash label usually presents the following information. The format varies by owner standard and software.

| Element | Description |
| --- | --- |
| **Signal word** | "WARNING" for arc flash and shock hazard in typical cases (orange header per ANSI Z535); "DANGER" may be used for incident energy above a company-defined threshold |
| **Hazard statement** | "Arc Flash and Shock Hazard. Appropriate PPE Required." |
| **Equipment identification** | Equipment tag or name, for example "CP-101 Main Panel" |
| **Nominal system voltage** | For example 480 VAC |
| **Arc flash boundary** | Distance, for example 36 in or 915 mm |
| **Incident energy** | For example 4.2 cal/cm² at an 18 in working distance |
| **Working distance** | Distance from the arc source to the worker's face and chest |
| **PPE category or minimum arc rating** | For example "Minimum arc rating of clothing: 8 cal/cm²" or "PPE Category 2" |
| **Shock hazard data** | Limited approach boundary, restricted approach boundary, glove class (from NFPA 70E Table 130.4(E)(a) for AC systems) |
| **Upstream protective device** | The device whose clearing time was used for the calculation |
| **Date of study or label** | For traceability and the five-year review |
| **Study reference** | Report number or software reference |
| **Contact** | Responsible party or QR code linking to the study data |

#### Example Label Content

```plaintext
+-----------------------------------------------------------+
|  WARNING                                                  |
|  ARC FLASH AND SHOCK HAZARD                               |
|  APPROPRIATE PPE REQUIRED                                 |
+-----------------------------------------------------------+
|  Equipment:           CP-101 Main Control Panel           |
|  Nominal Voltage:     480 V AC                            |
|  Arc Flash Boundary:  915 mm (36 in)                      |
|  Incident Energy:     4.2 cal/cm2 at 455 mm (18 in)       |
|  Min. Arc Rating:     8 cal/cm2                           |
|  Upstream Device:     MCC-1 Feeder Breaker Q5             |
|  Limited Approach:    1.07 m (3 ft 6 in)                  |
|  Restricted Approach: Avoid contact                       |
|  Glove Class:         00 (500 V) minimum                  |
|  Study Date:          2026-03-12     Report: AFS-2026-07  |
+-----------------------------------------------------------+
|  DO NOT WORK ENERGIZED UNLESS JUSTIFIED AND PERMITTED     |
+-----------------------------------------------------------+
```

[Inference] The values above are illustrative only. Actual numbers come from the project's arc flash study.

#### Label Physical Requirements

- **Durable material** suitable for the environment, such as laminated vinyl or polyester with UV and chemical resistance. Outdoor and washdown panels need labels rated for those conditions.
- **Legible size and contrast.** Text must be readable at normal working distance. ANSI Z535 provides guidance on lettering height versus viewing distance.
- **Placement.** The label must be visible to a qualified person before the enclosure is opened or the work begins. Equipment with multiple doors or compartments may need a label on each, as the arc source can differ.
- **Attachment.** Use adhesive adequate for the surface and temperature, with mechanical fastening where adhesive is unreliable.
- **Do not cover required markings,** including the nameplate and SCCR marking.

#### Label Responsibility

| Party | Typical Responsibility |
| --- | --- |
| **Panel builder** | Applies the nameplate with SCCR, and may apply a generic arc flash warning label (which is a hazard warning, not a calculated label) |
| **Owner / facility** | Responsible for the arc flash risk assessment, updating labels, and the electrical safety program |
| **Engineering firm** | Performs the short-circuit, coordination, and arc flash studies |
| **Installing electrician / contractor** | Installs labels supplied by the study and records installation |

A panel builder does not normally know the upstream system data, so the **calculated** arc flash label is usually applied only after installation, when the owner's study identifies the upstream protective device and available fault current. The panel builder can still supply a **generic warning label** (the general arc flash hazard marking) so the equipment complies with the general field marking requirement, subject to the AHJ.

### Calculating a Simplified Estimate of Arc Flash PPE Category (Table Method)

NFPA 70E's PPE category tables give a PPE category for common tasks on common equipment, provided that the equipment's maximum short-circuit current and maximum fault clearing time do not exceed the stated parameters. For example, the table method for certain 600 V class motor control centers or panelboards specifies a limit on the available short-circuit current and the clearing time (such as 65 kA and 0.03 s for some task and equipment combinations). [Inference] The parameters and categories differ by edition and task, so consult the actual edition of the table. If either limit is exceeded, the table method does not apply and an incident energy analysis is required.

**Example**

A 480 V control panel has an available fault current of 22 kA and the upstream breaker clears the fault in 0.5 s for the relevant fault level. A table method row for the task requires a maximum clearing time of 0.03 s. Since 0.5 s is much longer, the table cannot be used. An incident energy analysis is needed.

**Output**

The study might return, for example, 6 cal/cm² at 18 in. A label using the incident energy method would carry that value and the required arc rating of clothing. The table method would not be valid for this equipment.

### Arc Flash Mitigation in Control Panel Design

Design decisions can lower the arc flash hazard and reduce the PPE burden. The following measures are used in industrial panels and in the supply equipment feeding them.

| Measure | How It Helps | Considerations |
| --- | --- | --- |
| **Faster clearing time** | Incident energy is roughly proportional to arcing duration, so shortening it reduces energy | Must remain coordinated with downstream devices |
| **Current-limiting fuses or breakers** | Clear the fault in under a half-cycle in their limiting range and cut the energy | Effective only above the device's current-limiting threshold |
| **Maintenance mode / energy-reducing switch** | Temporarily lowers the instantaneous trip setting during work | Must be applied and removed correctly; indicators should be provided |
| **Zone-selective interlocking (ZSI)** | Allows an upstream breaker to trip quickly for faults in its own zone, while maintaining coordination | Requires compatible trip units and wiring |
| **Arc flash relays and light sensing** | Detect arc light and current, then trip within a few milliseconds | Needs sensors in the compartments and proper commissioning |
| **Differential protection (bus)** | Fast clearing of bus faults | More common in larger gear |
| **Remote racking and remote operation** | Keeps personnel outside the arc flash boundary during switching | Needs suitable equipment |
| **Arc-resistant equipment** | Directs arc energy away from the operator by design and testing (IEEE C37.20.7 for medium voltage, and similar approaches for low voltage) | Requires correct installation and venting |
| **Finger-safe and IP2X-rated components, barriers, shutters** | Reduce the probability of an arc initiation during work | Does not change energy once an arc occurs |
| **Separating high-energy and low-energy sections** | Allows operators to work on the control section while the power section is closed | Panel design and compartment labeling |
| **Thermography windows, viewing ports, and remote diagnostics** | Allow inspection without opening doors | Windows must not compromise enclosure ratings or arc behavior |
| **Disconnect with through-door operation** | Operator switches the power off with the door closed | Door interlock defeat for troubleshooting must be controlled |
| **Reduce available fault current** | Lower fault energy by impedance or transformer selection | Interacts with SCCR and voltage drop |
| **Good maintenance** | Dust, loose connections, and moisture are common arc initiators | Include thermographic inspection and torque checks |

**Hierarchy of risk control.** Elimination of the hazard (working de-energized in an electrically safe work condition) is always preferred. NFPA 70E prioritizes de-energizing before work unless de-energizing introduces greater hazards or is infeasible, and justification for energized work must be documented and permitted.

#### Interaction with Panel Design

- A panel with separate control compartments or low-voltage control doors lets technicians adjust PLC and logic components without exposing power parts.
- PLC cabinets that contain only 24 VDC control, supplied from a separately protected circuit with limited energy, present a very low arc flash hazard in the control section itself. The hazard is concentrated in the power section, the incoming supply terminals, and the line side of the main disconnect.
- Line-side terminals of the main disconnect remain energized when the handle is off. Cover these with barriers and mark them clearly.

### Relationship Between SCCR and Arc Flash

The two topics share the same inputs, which are the available fault current and the upstream protection, but they answer different questions.

| Topic | Effect of Higher Available Fault Current | Effect of Faster Clearing |
| --- | --- | --- |
| **SCCR** | Requires a higher rated panel, since fault current must not exceed the rating | Current-limiting protection can raise the allowable panel rating |
| **Arc flash** | Typically raises incident energy, but a high fault current can also make instantaneous trips operate quickly, so the result depends on the protective device | Reduces incident energy |

An important consequence: **current-limiting fuses are beneficial to both**. They raise SCCR by cutting let-through and they lower incident energy by cutting clearing time, provided the arcing current is high enough to bring the fuse into its current-limiting region. At lower arcing currents, fuses can take longer to clear, and incident energy may be higher than a naive estimate suggests. [Inference] This is why studies evaluate a range of fault levels, not only the maximum.

### Documentation and Maintenance

#### Documentation for SCCR

- A **SCCR calculation record** showing each power-circuit component, its rating, the source of the rating, the protective device, and the resulting panel rating.
- **Datasheets or listing evidence** for each component's SCCR.
- A **nameplate** with the SCCR, voltage, and conditions.
- A record of the **available fault current at the installation** and the date of the calculation, as the installer's documentation (NEC 409.22).
- Controlled **change records**, because any substitution of a power-circuit component can alter the SCCR.

**Example SCCR record**

```plaintext
SCCR CALCULATION RECORD
Panel:            CP-101                    Revision: C
Voltage:          480 V AC, 3 Phase
Available fault current at site: 22 kA (source: Study AFS-2026-07, 2026-03-12)

Component     Tag     Marked SCCR   Condition                  Source
-----------   -----   -----------   -------------------------  ----------------
Disconnect    DS1     100 kA        Class J, <= 60 A           Datasheet p.14
Branch fuses  F1-F3   200 kA        Class J                    Datasheet p.3
PDB           PDB1    65 kA         Class J, <= 100 A          Listing file
Starter       M1      65 kA         Class J, <= 30 A           Datasheet p.9
VFD           VFD1    100 kA        Class J, <= 60 A           Manual sec. 2.4
Ctrl xfmr     T1      100 kA        Class CC primary fuses     Datasheet p.2
Terminal blk  TB1     65 kA         Class J                    Datasheet p.5

Lowest rating:               65 kA
Panel SCCR assigned:         65 kA at 480 V
Available fault current:     22 kA
Result:                      PASS (65 kA >= 22 kA)
Approved by: ____________    Date: __________
```

#### Documentation for Arc Flash

- The **arc flash study report** with input data, assumptions, results, and recommendations.
- **Label schedule** listing every label, its location, and its values.
- **Update triggers**: changes to the utility source, transformer, conductor, protective device types or settings, or equipment configuration, and the five-year review.
- Training records and the electrical safety program that explains how the labels are used.

#### Automated Check Example

A short script can compare available fault current with panel SCCR and flag any component whose rating is below the available level. [Inference] Column names and the rule are illustrative. A real check should also include the tested-combination conditions and current-limiting analysis.

**Example**

```python
import csv
import sys


def main(path, available_ka):
    lowest = None
    lowest_tag = None
    failures = []
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            sccr = float(row["sccr_ka"])
            if lowest is None or sccr < lowest:
                lowest, lowest_tag = sccr, row["tag"]
            if sccr < available_ka:
                failures.append((row["tag"], row["description"], sccr))
    print(f"Available fault current: {available_ka:.1f} kA")
    print(f"Panel SCCR (lowest component): {lowest:.1f} kA ({lowest_tag})")
    if failures:
        print("Components below available fault current:")
        for tag, desc, sccr in failures:
            print(f"  {tag:<6}{desc:<28}{sccr:>6.1f} kA")
        return 1
    print("PASS: all power-circuit components meet the available fault current.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1], float(sys.argv[2])))
```

Sample input `components.csv`:

```plaintext
tag,description,sccr_ka
DS1,Fusible disconnect,100
F1,Class J fuse,200
PDB1,Power distribution block,30
M1,Motor starter,65
TB1,Power terminal block,10
T1,Control transformer,5
```

Run with an available fault current of 22 kA:

**Output**

```plaintext
Available fault current: 22.0 kA
Panel SCCR (lowest component): 5.0 kA (T1)
Components below available fault current:
  TB1   Power terminal block          10.0 kA
  T1    Control transformer            5.0 kA
```

The script exits with status 1. Replacing or protecting TB1 and T1 as described in the SCCR example would resolve the failures.

### Compliance Matrix

| Region / Context | SCCR Basis | Arc Flash Basis |
| --- | --- | --- |
| **United States, industrial control panels** | UL 508A, NFPA 70 (NEC) Article 409 | NFPA 70 (NEC) 110.16, NFPA 70E, IEEE 1584, OSHA |
| **United States, industrial machinery** | NFPA 79 (with UL 508A for panels) | NFPA 70E, OSHA |
| **Canada** | CSA C22.2 No. 286, Canadian Electrical Code Part I | CSA Z462 |
| **IEC / Europe** | IEC 61439-1/-2 ($I_{cw}$, $I_{cc}$), IEC 60204-1 | IEC 61482 series for arc-rated clothing; national rules and IEC/IEEE 61000-series guidance; IEC TR 61641 for internal arc testing of assemblies |
| **International mining and petrochemical** | Site and industry standards | Company standards, IEEE 1584, API or IEC practice |

[Inference] Application of these standards varies by project and jurisdiction, and the AHJ or customer specification has the final say.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Assuming panel SCCR equals the main breaker or disconnect rating | Panel is under-rated because a weaker component limits it | Evaluate every power-circuit component |
| Using a component without a marked rating and assuming a high value | Default (low) value applies, so the panel SCCR collapses | Choose components with marked SCCR or verify the default |
| Substituting a component without re-checking SCCR | Panel no longer meets the marked rating | Treat every power-circuit substitution as a design change |
| Ignoring the conditions on a tested combination | The marked rating is invalid with different upstream protection | Match the type, class, and maximum size of the upstream device |
| Not comparing SCCR to the available fault current at the site | Equipment installed where the fault current exceeds its rating | Obtain the available fault current and record it |
| Confusing SCCR with interrupting rating | Wrong device or wrong marking | Check both ratings separately |
| Treating SCCR as an arc flash safety measure | Workers assume a high SCCR means a low incident energy | Treat arc flash as a separate assessment |
| Applying generic arc flash labels with invented values | False sense of safety, regulatory non-compliance | Use values from a study, or use a generic warning label without numbers |
| Using outdated labels after system changes | Incorrect PPE selection | Update labels when the system changes and review at intervals not exceeding five years |
| Mixing the incident energy method and the PPE category method on the same equipment | Conflicting PPE requirements | Use one method per piece of equipment |
| Using the maximum fault level only in the arc flash study | Underestimates energy where lower currents cause longer clearing | Study a range of fault levels and device behavior |
| Placing labels where they are hidden by doors, wiring, or other labels | Qualified persons do not see the warning before work | Place labels so they are visible before the enclosure is opened |
| Forgetting that line-side terminals remain energized with the disconnect off | Shock and arc flash exposure | Barrier and label the line-side terminals |
| Assuming a PLC panel with only 24 VDC control has no hazard anywhere | Power section and supply terminals are still hazardous | Assess the entire panel, including incoming power |

**Key Points**

- SCCR is an equipment property that states the maximum available fault current a panel can safely be connected to, whereas an arc flash label communicates a situational hazard for energized work.
- A panel's SCCR is limited by the lowest-rated power-circuit component, unless current-limiting protection or tested combinations permit a higher rating under the method of UL 508A Supplement SB.
- Interrupting rating (for devices) and SCCR (for components and assemblies) are different ratings, and both must meet the available fault current.
- The installation's available fault current must not exceed the marked panel SCCR, and the available current and calculation date should be documented.
- Incident energy depends heavily on the clearing time of the upstream protective device, so faster clearing is one of the most effective mitigation measures.
- Arc flash labels carry the nominal voltage, the arc flash boundary, and either the incident energy with working distance, the PPE category, the minimum arc rating, or a site-specific PPE level, and they must be updated when the system changes and reviewed at intervals not exceeding five years.
- The panel builder normally marks the SCCR on the nameplate, while calculated arc flash labels come from a study of the installed system and are the owner's responsibility.
- Current-limiting fuses help both ratings by lowering let-through current and clearing time, subject to the fault level reaching the current-limiting range.
- Standards, editions, and local requirements change, so confirm all values and obligations against the governing documents and the AHJ.

**Conclusion**

Short-circuit current rating and arc flash labeling form two complementary layers of electrical safety for PLC control panels. SCCR makes sure that the panel itself can contain a fault at its installation point, and it is established during design by selecting rated components, using tested combinations, and applying current-limiting protection, then documented on the nameplate and in a calculation record. Arc flash labels address the people working on or near energized equipment, using a study of the actual system to state the boundary, the incident energy, and the required protection. Because both depend on the available fault current and the speed of upstream protection, they should be coordinated at the design stage, re-verified whenever components or the electrical system change, and maintained for the life of the installation. Details differ by standard, edition, and jurisdiction, so always rely on the current governing codes, manufacturer data, and a qualified engineer's study.

**Related Topics**

- UL 508A industrial control panel construction and listing
- Short-circuit and protective device coordination studies
- Current-limiting fuses and let-through charts
- Overcurrent protection selection for motor branch circuits
- IEEE 1584 arc flash calculation methodology
- NFPA 70E electrical safety program and PPE selection
- Arc-resistant switchgear and motor control centers
- Maintenance switches, ZSI, and arc flash relays
- Enclosure ratings (NEMA Types and IP codes)
- Panel nameplates, warning labels, and ANSI Z535 label design
- Grounding and bonding of industrial control panels
- Lockout/tagout and electrically safe work conditions