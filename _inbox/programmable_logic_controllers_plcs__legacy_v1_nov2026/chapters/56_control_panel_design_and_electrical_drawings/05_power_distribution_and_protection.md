## Power Distribution and Protection

<syllabot_broad_topic/>

### Purpose and Scope

Power distribution and protection covers how electrical energy enters a PLC control panel, is divided into circuits at the correct voltages, and is protected against overloads, short circuits, ground faults, surges, and power quality problems. A well-designed distribution system does three things:

1. **Delivers** the correct voltage and current to every load (motors, drives, heaters, control circuits, the PLC and its 24 VDC field network).
2. **Protects** people, conductors, and equipment by clearing faults quickly and by limiting the fault energy that devices must withstand.
3. **Isolates** faults so that a failure in one branch does not shut down the whole panel.

The topic spans the following layers:

| Layer | Typical devices |
| --- | --- |
| Incoming supply | Terminals or power distribution blocks, phase monitor, surge protective device (SPD) |
| Disconnecting means | Fusible switch, non-fused switch, molded-case circuit breaker, rotary load-break switch |
| Feeder protection | Current-limiting fuses (for example Class J or Class T), circuit breakers |
| Branch protection | Motor circuit protectors, motor protection circuit breakers, fuses, miniature circuit breakers |
| Control power | Control transformer, protective fuses, 120 VAC or 230 VAC control bus |
| DC power | 24 VDC switch-mode supplies, redundancy modules, electronic or magnetic DC breakers |
| Grounding and bonding | Protective earth (PE) bar, bonding jumpers, functional earth |
| Power quality | Line reactors, filters, phase and voltage monitors, UPS |

[Inference] Rule sets differ by jurisdiction and edition. This material uses North American practice (NEC, NFPA 79, UL 508A) and IEC practice (IEC 60204-1, IEC 60947, IEC 60364) as reference frameworks, and the figures given are simplified engineering illustrations. Verify against the adopted codes, the customer specification, and manufacturer data sheets.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Disconnecting means | A device that isolates the panel from its supply so it can be serviced safely, normally lockable in the OFF position |
| Feeder | The circuit conductors between the supply (or the main device) and the final branch-circuit protective devices |
| Branch circuit | The portion of the wiring after the final overcurrent protective device that serves a load |
| Overcurrent protective device (OCPD) | A fuse or circuit breaker that opens the circuit when current exceeds a set limit |
| Overload | A sustained current above rating, but within the normal path (for example a jammed motor) |
| Short circuit | An abnormal low-impedance connection between conductors of different potential, producing very high current |
| Ground fault | An unintended current path between a live conductor and earth or an exposed conductive part |
| Ampere rating | The continuous current a device or conductor is rated to carry |
| Interrupting rating (IR, AIC) | The maximum fault current a protective device can safely interrupt |
| Short-circuit current rating (SCCR) | The maximum prospective fault current a device or an entire assembly can withstand when protected by specified upstream devices |
| Available fault current | The maximum current the supply could deliver into a fault at a given point |
| Current-limiting | A device that clears a fault so quickly that peak current and let-through energy are reduced below what the prospective current would produce |
| Selectivity (coordination) | The property that only the protective device closest to a fault opens, leaving upstream circuits energized |
| PE | Protective earth: the conductor and system that provides a safe low-impedance path for fault current |

### Power Distribution Architecture

The following one-line diagram shows the typical hierarchy of a PLC panel fed from a three-phase supply.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 510" width="820" height="510" role="img" aria-labelledby="pdoTitle">
<title id="pdoTitle">Panel Power Distribution One-Line (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Panel Power Distribution One-Line (svg_diagram)</text>
<rect x="310" y="36" width="200" height="34" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="410" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Incoming 480 VAC, 3-phase</text>
<line x1="410" y1="70" x2="410" y2="90" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<rect x="285" y="90" width="250" height="42" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="410" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Main Disconnect (lockable)</text>
<text x="410" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">ampacity, hp rating, door interlock</text>
<line x1="410" y1="132" x2="410" y2="152" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<rect x="285" y="152" width="250" height="42" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="410" y="170" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Feeder Fuses or Breaker</text>
<text x="410" y="186" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">interrupting rating, SCCR</text>
<line x1="535" y1="173" x2="590" y2="173" stroke="currentColor" stroke-width="2" />
<rect x="590" y="152" width="200" height="42" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="690" y="170" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Surge Protective Device</text>
<text x="690" y="186" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Type 2, MCOV, VPR</text>
<line x1="410" y1="194" x2="410" y2="220" stroke="currentColor" stroke-width="2" />
<line x1="130" y1="220" x2="690" y2="220" stroke="currentColor" stroke-width="3" />
<text x="410" y="213" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">distribution bus or power distribution block</text>
<line x1="130" y1="220" x2="130" y2="248" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<line x1="410" y1="220" x2="410" y2="248" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<line x1="690" y1="220" x2="690" y2="248" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<rect x="30" y="248" width="200" height="66" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="130" y="272" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Motor Branch</text>
<text x="130" y="292" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">branch OCPD, contactor, OL</text>
<rect x="310" y="248" width="200" height="66" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="410" y="272" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">VFD Branch</text>
<text x="410" y="292" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">drive fuses, line reactor</text>
<rect x="590" y="248" width="200" height="66" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="690" y="272" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Control Transformer</text>
<text x="690" y="292" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">primary + secondary fuses</text>
<line x1="130" y1="314" x2="130" y2="344" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<text x="130" y="362" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">to motor M1</text>
<line x1="410" y1="314" x2="410" y2="344" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<text x="410" y="362" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">to VFD-fed motor</text>
<line x1="690" y1="314" x2="690" y2="344" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<rect x="590" y="344" width="200" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="690" y="364" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">120 VAC Control Bus</text>
<text x="690" y="380" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">branch fuses or breakers</text>
<line x1="690" y1="388" x2="690" y2="416" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<rect x="590" y="416" width="200" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="690" y="436" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">24 VDC Power Supply</text>
<text x="690" y="452" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">current, margin, derating</text>
<line x1="590" y1="438" x2="510" y2="438" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<rect x="310" y="416" width="200" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="410" y="436" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">24 VDC Distribution</text>
<text x="410" y="452" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">electronic or DC breakers</text>
<line x1="310" y1="438" x2="230" y2="438" stroke="currentColor" stroke-width="2" marker-end="url(#pdoArr)" />
<rect x="30" y="416" width="200" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="130" y="436" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">PLC, I/O, Field Devices</text>
<text x="130" y="452" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">modules, sensors, valves</text>
<line x1="30" y1="488" x2="790" y2="488" stroke="currentColor" stroke-width="3" stroke-dasharray="8 5" />
<text x="410" y="504" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Protective Earth (PE) bar: all enclosures, devices, shields, and SPD ground</text>
</svg>

#### Design Workflow

```mermaid
flowchart TD
    A["Collect supply data: voltage, grounding system, available fault current"] --> B["Build load schedule: motors, heaters, control, 24 VDC"]
    B --> C["Size disconnect and feeder conductors"]
    C --> D["Select feeder and branch protection"]
    D --> E["Size control transformer and DC supplies"]
    E --> F["Select SPD, grounding, and power quality devices"]
    F --> G{"Panel SCCR at or above available fault current?"}
    G -->|No| H["Upgrade components or add current-limiting protection"]
    H --> D
    G -->|Yes| I{"Coordination between levels acceptable?"}
    I -->|No| H
    I -->|Yes| J["Document ratings, apply labels, release for build"]
```

The process runs from the supply inward. Short-circuit rating and coordination are checks made after component selection, and a failed check sends the design back to the protection selection step.

### Supply Characteristics and System Grounding

#### Collecting Supply Data

Before any device is chosen, record:

- Nominal voltage, number of phases, and frequency
- System grounding arrangement
- Available fault current at the panel location (from the utility, the transformer data, or a short-circuit study)
- Allowed voltage variation, harmonic content, and known power quality problems
- Whether a neutral conductor is available and needed
- Feed arrangement (single or dual feed, generator or UPS backup)

#### System Grounding Types

| System | Description | Implications for panel design |
| --- | --- | --- |
| Solidly grounded wye (for example 480Y/277 V) | Transformer neutral bonded to earth at the source | Most common in North America. Ground faults produce high current and clear OCPDs. Slash-rated breakers are permitted when voltage limits are met |
| Ungrounded delta | No intentional earth reference | Continues running on the first ground fault, so ground-fault detection is needed. Slash-rated breakers are not suitable |
| Corner-grounded delta | One phase conductor is grounded | Requires straight-rated (not slash-rated) devices and attention to which pole is grounded |
| High-resistance grounded wye | Neutral grounded through a resistor that limits ground-fault current (often to about 5 A) | Allows continued operation on a first fault with alarm. Line-to-neutral loads are generally not served |
| IEC TN-S, TN-C-S | Separate PE and neutral conductors (TN-S) or combined then split (TN-C-S) | PE return path with low impedance trips the OCPD on a ground fault |
| IEC TT | Source and load have separate earth electrodes | Typically needs residual-current devices (RCDs) for fault disconnection |
| IEC IT | Isolated or impedance-grounded source | Needs an insulation monitoring device and a defined first-fault response |

Voltage ratings of protective devices are tied to the grounding system. A breaker marked with a slash rating (for example 480Y/277 V) is only suitable where the voltage to ground does not exceed the lower number and the line-to-line voltage does not exceed the higher number (this is the intent of NEC 240.85). A breaker marked with a single (straight) rating, such as 480 V, can be applied on any system up to that voltage.

#### Voltage Tolerance and Imbalance

Most industrial equipment is specified for a supply tolerance of about plus or minus 10%. Three-phase voltage imbalance causes disproportionate current imbalance in motors:

$$\%UB = 100 \times \frac{\max\left|V_i - V_{avg}\right|}{V_{avg}}$$

**Example**

Measured line voltages: 480 V, 485 V, and 470 V.

$$V_{avg} = \frac{480 + 485 + 470}{3} = 478.33\ \text{V}$$



$$\max\left|V_i - V_{avg}\right| = 8.33\ \text{V}$$



$$\%UB = 100 \times \frac{8.33}{478.33} \approx 1.74\ \%$$

[Inference] Motor standards such as NEMA MG 1 call for derating motors when imbalance exceeds about 1%, and imbalance beyond about 5% is generally not recommended for operation. A phase monitor relay with an imbalance setpoint is a common protective device for this condition.

### Disconnecting Means

#### Functional Requirements

A panel needs a way to remove all power from its power circuits. Common requirements from NFPA 79 and IEC 60204-1 include:

- A disconnecting means for each supply circuit entering the machine panel
- Operable from outside the enclosure through an external handle
- Lockable in the OFF position (and, where required, in other positions)
- Positive indication of the OFF state (contact position, handle position)
- A handle interlock that prevents opening the enclosure door while the disconnect is ON, with a defeat feature reserved for qualified persons
- A rating suitable for the load, interrupting capability, and fault current where it is installed

For combined motor and non-motor loads, the disconnect is typically sized at not less than 115% of the sum of the full-load currents of the motors and other connected loads, and must have a horsepower rating that covers the locked-rotor current of the largest motor. [Inference] Verify the exact percentage and calculation method in the code edition that applies.

#### Disconnect Device Types

| Device | Characteristics |
| --- | --- |
| Fusible disconnect switch | Switch with fuse holders. Combined with current-limiting fuses, it yields very high SCCR and is common in UL 508A panels |
| Non-fusible disconnect switch | Isolation only. It requires separate upstream or downstream protection |
| Molded-case circuit breaker (UL 489) | Combines disconnect and overcurrent protection. It may be paired with a handle mechanism for the door |
| Molded-case switch | Breaker-style switch with an instantaneous trip only for self-protection |
| Rotary load-break switch (IEC 60947-3) | Compact, selected by utilization category (for example AC-23A for mixed motor and resistive loads) |
| Power distribution block | Not a disconnect. It splits the feeder into branches and carries its own SCCR |

The emergency stop is a separate function. An emergency stop or emergency switching-off device initiates a controlled shutdown by control action or removal of power, and the disconnecting means is a service isolation device. A single device may serve both only if it complies with the requirements of each function.

### Overcurrent Protection Devices

#### Fuses

| Class (North America) | Typical features |
| --- | --- |
| Class J | 600 V, 200 kA interrupting rating, current-limiting, compact dimension-specific design, time-delay and fast-acting versions |
| Class CC | 600 V, 200 kA, small cylindrical form, common for control transformers and small branch circuits |
| Class RK1 and RK5 | 250 V or 600 V, 200 kA. RK1 is more current-limiting than RK5 |
| Class T | 300 V or 600 V, 200 kA, very compact, fast-acting, common in tight panels |
| Class L | 600 V, high amperage (601 A to 6000 A), bolt-in |
| gG / gL (IEC 60269) | General-purpose cable and line protection |
| aM (IEC 60269) | Partial-range motor short-circuit protection, requires a separate overload device |

**Key properties of fuses**

- Current-limiting action reduces peak current and let-through energy $I^2t$, which protects downstream conductors and components.
- Dual-element (time-delay) fuses tolerate motor starting inrush without nuisance opening.
- Fuse holders must be rated for the fuse class and carry their own SCCR. Class rejection features prevent fitting a lower-rated fuse type.
- A blown fuse always gives a clear sign that a fault occurred. It must be replaced with the same class and rating.

#### Circuit Breakers

| Type | Notes |
| --- | --- |
| Thermal-magnetic molded-case breaker (UL 489) | Inverse-time thermal element for overloads and magnetic element for short circuits. Resettable |
| Instantaneous-trip breaker or motor circuit protector (MCP) | Short-circuit protection only. A separate overload device is required |
| Manual motor controller or motor protection circuit breaker | Adjustable thermal overload plus magnetic trip in one device (UL 508 and IEC 60947-4-1 classes) |
| Miniature circuit breaker (IEC 60898-1) | Fixed trip curve, used for installation and small circuits |
| Supplementary protector (UL 1077) | Protects equipment inside a panel, but it is not accepted as branch-circuit protection |
| Electronic circuit breaker | Active current limiting, adjustable trip, used on 24 VDC branches |

**Trip curve classes for miniature and similar breakers**

| Curve | Magnetic (instantaneous) trip range | Typical application |
| --- | --- | --- |
| B | 3 to 5 times rated current | Long cable runs, resistive loads |
| C | 5 to 10 times rated current | General loads, small motors, moderate inrush |
| D | 10 to 20 times rated current | High inrush loads such as transformers and large solenoids |
| K | About 8 to 12 times rated current | Inductive loads (IEC 60947-2 devices) |
| Z | About 2 to 3 times rated current | Electronic and semiconductor protection |

[Unverified] Exact trip bands vary by standard edition and manufacturer. Use the published time-current curves of the selected device.

#### UL Device Categories That Matter for Panel Builders

| Category | Meaning |
| --- | --- |
| Branch-circuit protective device (UL 489 breakers, UL 248 fuses) | Accepted to protect branch circuits and conductors |
| Supplementary protective device (UL 1077) | Used only downstream of a branch-circuit device, for protection within equipment |
| Listed vs Recognized components | Listed devices are suitable for field use. Recognized components are intended for use inside a larger assembly under conditions of acceptability |
| Marked ratings | Tested combinations and SCCR values must be read from the device marking or data sheet |

### Device Ratings That Must Be Verified

| Rating | Requirement |
| --- | --- |
| Voltage rating | At least the circuit voltage. Check slash or straight rating against the grounding system. DC circuits need a DC voltage rating |
| Continuous current rating | At least the calculated load current. For continuous loads (operating three hours or more), the OCPD is typically sized at 125% of the continuous load unless it is listed for 100% operation |
| Interrupting rating | At least the available fault current at the device |
| SCCR (for assemblies) | At least the available fault current at the panel |
| Trip characteristic | Compatible with inrush and starting currents |
| Ambient temperature | Molded-case breakers are calibrated at a reference ambient temperature (commonly 40 °C [Unverified]) and derate in hot enclosures |
| Terminal rating | Conductor temperature rating and wire range must match the device terminals |

### Fault Current Analysis

#### Why It Is Needed

A protective device that cannot interrupt the fault current at its location can explode. A panel whose weakest component cannot withstand the available fault current is a hazard to personnel. The analysis determines the maximum current that can flow at each point so that devices and the panel assembly can be rated correctly.

#### Transformer Secondary Fault Current

For a three-phase transformer connected to an infinite upstream source:

$$I_{FLA} = \frac{kVA \times 1000}{\sqrt{3}\, V_{LL}}$$



$$I_{sc} = \frac{I_{FLA}}{Z_{pu}}, \qquad Z_{pu} = \frac{Z\%}{100}$$

For a single-phase transformer:

$$I_{sc} = \frac{kVA \times 1000}{V \, Z_{pu}}$$

The infinite-source assumption is conservative, because a real utility source adds impedance and lowers the current.

#### Reduction by Conductor Impedance (Point-to-Point Method)

Conductor impedance between the source and the panel lowers the fault current. A common hand-calculation approach is the point-to-point method:

$$f = \frac{\sqrt{3}\, L\, I_{sc,source}}{C\, n\, V_{LL}}, \qquad M = \frac{1}{1+f}, \qquad I_{sc,fault} = I_{sc,source}\, M$$

where $L$ is the conductor length in feet, $C$ is a published constant that depends on conductor size, material, and raceway type, $n$ is the number of parallel conductors per phase, and $V_{LL}$ is the line-to-line voltage. [Unverified] $C$ values differ among published tables and by raceway material, so confirm them in the source you use.

**Example**

A 500 kVA, 480 V transformer with 5% impedance feeds a panel through 75 ft of 4/0 AWG copper (one conductor per phase, steel conduit, $C = 15082$).

$$I_{FLA} = \frac{500000}{\sqrt{3} \times 480} \approx 601.4\ \text{A}$$



$$I_{sc,source} = \frac{601.4}{0.05} \approx 12028\ \text{A}$$



$$f = \frac{\sqrt{3} \times 75 \times 12028}{15082 \times 1 \times 480} \approx 0.2158$$



$$M = \frac{1}{1 + 0.2158} \approx 0.8225$$



$$I_{sc,panel} = 12028 \times 0.8225 \approx 9893\ \text{A}$$

The panel must therefore have an SCCR of at least 9.9 kA, and the next standard rating that satisfies this is 10 kA.

#### Peak Current and Asymmetry

The first half-cycle of a fault contains a DC offset that raises the peak current above the symmetrical RMS value. The peak current is approximated by:

$$i_p = \kappa \sqrt{2}\, I_{sc}, \qquad \kappa \approx 1.02 + 0.98\, e^{-3R/X}$$

**Example**

With $X/R = 4$ (so $R/X = 0.25$) and $I_{sc} = 9.89\ \text{kA}$:

$$\kappa = 1.02 + 0.98\, e^{-0.75} \approx 1.483$$



$$i_p \approx 1.483 \times 1.414 \times 9.89 \approx 20.7\ \text{kA}$$

Protective device tests assume a defined test power factor (an X/R ratio). If the installation has a higher X/R than the test condition, the device duty may exceed what its rating assumed. [Inference] Check the applicable standard when X/R is high, such as near large transformers.

#### Motor Contribution

Running motors act briefly as generators during a fault and feed current back into it. A rough planning figure is a contribution of about four to six times the motor full-load current for the first cycles, which is usually small relative to the supply contribution in small panels. It matters more where large motor loads are present, and it affects the validity of series-rated combinations.

### Short-Circuit Current Rating of the Panel

#### Definition and Determination

The SCCR of an industrial control panel is generally limited by its lowest-rated power component, unless that component is protected by upstream devices with a tested combination rating. UL 508A provides evaluation procedures: each power circuit component is assigned a rating from its marking or from default values in the standard, and the assembly's rating is the lowest value after applying the allowed rules for current-limiting protection and transformers. [Unverified] Default values for unmarked components are low (commonly 5 kA or 10 kA depending on the device type), and they change between editions of the standard.

$$SCCR_{panel} \geq I_{sc,available}$$

The panel must be marked with its SCCR (NEC 409.110 in the United States), and the installation must not exceed that rating at the point of use.

**Example**

For the 9.9 kA example, consider these illustrative component values:

| Component | Standalone SCCR | SCCR with specified upstream protection |
| --- | --- | --- |
| Fusible disconnect with Class J fuses | 100 kA | 100 kA |
| Power distribution block | 10 kA | 10 kA |
| Motor starter (IEC contactor and overload) | 5 kA | 65 kA when protected by 20 A Class J fuses |
| Variable frequency drive | 5 kA | 100 kA when protected by the recommended Class J fuses |
| Control transformer circuit with Class CC fuses | Per marking | Per marking |

The lowest value is the 10 kA power distribution block, so the panel SCCR is 10 kA. That exceeds the 9.9 kA available by about 1%. Any change that raises the available current, such as a shorter feeder, a transformer replacement, or an added transformer in parallel, could make the installation unsafe, so selecting a distribution block with a higher marked rating is the more robust design.

#### Ways to Raise SCCR

- Use current-limiting fuses (Class J, T, or CC) ahead of the weakest components, within the tested combinations the manufacturer lists
- Choose components with higher marked SCCR
- Add current-limiting reactors or a higher-impedance supply transformer to reduce the available fault current
- Use series-rated or tested breaker combinations as listed

Series-rated combinations let a lower-rated downstream breaker be used with a current-limiting upstream device. NEC 240.86(C) restricts them where connected motors can contribute more than 1% of the interrupting rating of the lower-rated breaker. [Inference] Verify this against the adopted code edition when motors are present.

### Selectivity and Coordination

Selectivity means that only the device nearest the fault clears. In a panel, a fault in a 24 VDC branch should not trip the main feeder.

#### Fuse Selectivity

For fault currents in the current-limiting region, two fuses are selective if the total clearing $I^2t$ of the downstream fuse is less than the melting (pre-arcing) $I^2t$ of the upstream fuse:

$$I^2t_{clear,downstream} < I^2t_{melt,upstream}$$

A common manufacturer guideline for same-family current-limiting fuses (for example Class J time-delay to Class J time-delay) is an ampere-rating ratio of at least about 2:1. [Unverified] Manufacturer selectivity tables are the authoritative source and are the basis for any claim of selectivity.

#### Breaker Selectivity

- Compare the time-current curves of upstream and downstream devices and keep a gap between them over the whole fault range.
- Above the upstream breaker's instantaneous pickup, selectivity is lost unless the downstream device is current-limiting and the manufacturer publishes tested selectivity values.
- Zone-selective interlocking and electronic trip units can improve selectivity in larger systems.

#### Selectivity Versus Series Rating

Selective coordination and series-rated combinations pull in different directions: series ratings rely on the upstream device opening during a high fault, which defeats selectivity. A mandatory-selectivity requirement (found, for example, for some emergency systems and elevators) therefore restricts the use of series ratings. Most industrial control panels are not subject to mandatory selectivity, but they benefit from it for availability.

#### IEC Coordination Types for Motor Starters

| Type | Condition after a short circuit |
| --- | --- |
| Type 1 | The starter may be damaged and need repair, provided there is no danger to people or the installation |
| Type 2 | Only light, easily separable contact welding is allowed, and the starter remains fit for further use |

### Conductor Sizing and Protection

#### Feeder Conductor Sizing for Motor and Mixed Loads

A common North American approach for the feeder ampacity of a panel with several motors and other loads is:

$$I_{feeder} \geq 1.25\, I_{FLC,largest} + \sum I_{FLC,other\ motors} + 1.25\sum I_{continuous\ non-motor}$$

Table full-load current values for three-phase induction motors at 460 V are used for power circuit sizing, and nameplate current is used for overload relay settings. [Inference] Confirm the table values and the percentages for the applicable code edition.

For feeder short-circuit protection, the maximum rating of the feeder device is generally the rating of the largest branch-circuit device plus the full-load currents of all other loads:

$$I_{feeder,OCPD,max} = I_{largest\ branch\ OCPD} + \sum I_{other\ loads}$$

The conductor ampacity must also respect termination temperature ratings, ambient temperature correction, and the number of current-carrying conductors in a raceway or bundle.

#### Short-Circuit Withstand of Conductors

During a fault, a conductor heats adiabatically, and the protective device must clear before the insulation is damaged. The IEC 60364 criterion is:

$$I^2t \leq k^2 S^2 \quad\Longrightarrow\quad S \geq \frac{\sqrt{I^2t}}{k}$$

where $S$ is the conductor cross-section in mm² and $k$ is a material and insulation constant (commonly 115 for PVC-insulated copper and 143 for XLPE or EPR-insulated copper).

**Example**

A current-limiting fuse has a let-through energy of $1.0 \times 10^5\ \text{A}^2\text{s}$ at the available fault current. For PVC-insulated copper:

$$S \geq \frac{\sqrt{1.0 \times 10^5}}{115} = \frac{316.2}{115} \approx 2.75\ \text{mm}^2$$

A 10 AWG conductor (about 5.26 mm²) comfortably satisfies this. The let-through value comes from the fuse manufacturer's data at the actual available current.

#### Voltage Drop

For a three-phase motor circuit at roughly unity power factor, an approximation is:

$$\Delta V \approx \sqrt{3}\, I\, R_{m}\, L$$

where $R_m$ is the conductor resistance per meter and $L$ is the one-way length. Copper resistance rises with temperature:

$$\rho_T = \rho_{20}\left[1 + 0.00393\,(T - 20)\right]$$

**Example**

A 14 A motor load on 40 m of 10 AWG copper (5.26 mm²) at a conductor temperature of 75 °C:

$$\rho_{75} = 0.0175 \times \left[1 + 0.00393 \times 55\right] \approx 0.02128\ \Omega\cdot\text{mm}^2/\text{m}$$



$$R_m = \frac{0.02128}{5.26} \approx 4.05\ \text{m}\Omega/\text{m}$$



$$\Delta V \approx 1.732 \times 14 \times 0.00405 \times 40 \approx 3.92\ \text{V}$$

This is $3.92/480 \approx 0.82\%$ of the supply voltage, which is within the roughly 3% branch-circuit recommendation commonly used as a design target.

### Motor Branch Circuit Protection

A motor branch circuit normally contains a disconnect, short-circuit and ground-fault protection, a controller (contactor, starter, or drive), and overload protection. Maximum short-circuit device ratings (as percentages of motor full-load current) from the common North American motor tables are:

| Short-circuit protective device | Typical maximum |
| --- | --- |
| Non-time-delay fuse (Class CC, J, T) | 300% |
| Dual-element (time-delay) fuse | 175% |
| Inverse-time circuit breaker | 250% |
| Instantaneous-trip circuit breaker (MCP) | 800% (up to 1300% for certain high-efficiency motors) |

[Inference] Where the calculated value falls between standard ratings, an exception generally permits the next higher standard size. Verify against the code edition and the motor controller's marking.

Overload relays protect the motor from sustained overcurrent and are set from the motor nameplate. For motors with a service factor of 1.15 or more, the maximum trip setting is commonly 125% of nameplate current, and 115% for other motors. [Inference] Verify against the applicable code edition.

For drive-fed motors, follow the drive manufacturer's recommended fuse type and rating. A drive provides motor overload protection internally, but its input protection is selected from its data sheet. The data sheet also lists line reactor or DC choke recommendations.

### Control Circuit Power

#### Control Transformer Sizing

A control transformer must supply the sealed (holding) load continuously and the inrush of coils pulling in, without a secondary voltage sag that prevents contactors from closing:

$$VA_{sealed} = \sum_i n_i \, VA_{sealed,i}$$



$$VA_{worst} = VA_{sealed} + \max_i\left(VA_{inrush,i} - VA_{sealed,i}\right)$$

The transformer is chosen at or above both $1.25\, VA_{sealed}$ (a growth margin) and $VA_{worst}$, then verified against the manufacturer's inrush and regulation data. The worst-case formula assumes only one coil closes at a time. If several coils can close simultaneously, include each of their inrush increments.

**Example**

| Load | Qty | Sealed VA | Inrush VA |
| --- | --- | --- | --- |
| 24 VDC power supply input | 1 | 272 | 272 |
| Contactor coils | 3 | 15 | 150 |
| Phase monitor relay | 1 | 5 | 5 |
| Pilot lights | 4 | 3 | 3 |

$$VA_{sealed} = 272 + 3(15) + 5 + 4(3) = 334\ \text{VA}$$



$$VA_{worst} = 334 + (150 - 15) = 469\ \text{VA}$$



$$\max(1.25 \times 334,\ 469) = \max(417.5,\ 469) = 469\ \text{VA}$$

The next standard size is 500 VA.

#### Control Transformer Protection

For a 500 VA, 480 V to 120 V transformer:

$$I_{primary} = \frac{500}{480} \approx 1.04\ \text{A}, \qquad I_{secondary} = \frac{500}{120} \approx 4.17\ \text{A}$$

A commonly applied approach for transformers rated 1000 V or less (the NEC 450.3(B) table) is:

| Protection method | Primary device (maximum) | Secondary device (maximum) |
| --- | --- | --- |
| Primary protection only | 125% (9 A or more), 167% (2 A to under 9 A), 300% (under 2 A) | Not required |
| Primary and secondary protection | 250% | 125% (9 A or more), 167% (under 9 A) |

**Example (primary and secondary protection)**

$$\text{Primary max} = 2.5 \times 1.04 = 2.6\ \text{A} \;\Rightarrow\; 2.5\ \text{A fuse}$$



$$\text{Secondary max} = 1.67 \times 4.17 \approx 6.96\ \text{A} \;\Rightarrow\; 6\ \text{A fuse}$$

[Inference] The permitted values and the option to round up depend on the code edition and on whether the control-circuit rules in NEC 430.72 apply. Verify before use.

Class CC time-delay fuses are widely used on the primary because they tolerate magnetizing inrush, which can reach several times the rated current for the first cycle.

#### Control Circuit Voltage and Grounding

- A common North American arrangement is a 120 VAC control circuit with the secondary conductor X2 grounded. Fuses are placed in the ungrounded conductor (X1), and the grounded conductor is bonded at one point.
- Under IEC 60204-1, control circuit voltage is limited (commonly to 277 V AC), and control circuits are either grounded with the control devices on the opposite side of the coil, or ungrounded with an insulation monitoring device. [Inference] Verify specific limits and arrangements in the current edition.
- Keep high-inrush loads off the PLC power circuit, and separate noisy AC loads (solenoids, brakes) from sensitive electronics where practical.

### 24 VDC Power Supplies and DC Distribution

#### Power Supply Selection

For a switch-mode 24 VDC power supply, key parameters are:

| Parameter | Considerations |
| --- | --- |
| Output current | Sum of all loads, a growth margin (commonly 20% to 25%), and temperature derating |
| Input range | Wide-range AC input versus fixed 120 VAC or 230 VAC. Three-phase input supplies are used for larger loads |
| Efficiency and heat | Losses add to the enclosure heat load |
| Inrush current | Affects the upstream breaker or fuse selection |
| Hold-up time | Time that output stays in regulation after input loss |
| Power boost or overload behavior | Constant-current, hiccup, or fold-back characteristics affect branch protection |
| Output voltage adjustment | Compensates for voltage drop on long distribution runs |
| Approvals | UL 508, UL 61010, IEC 61010 or similar, and Class 2 where required |

The sizing rule is:

$$I_{PS} \geq \frac{(1 + m)\sum_i I_i}{k_T}$$

where $m$ is the growth margin and $k_T$ is the temperature derating factor taken from the data sheet ($k_T = 1$ when no derating applies).

The supply's input current at full load is:

$$I_{in} = \frac{P_{out}}{\eta\, V_{in}\, PF}$$

and its heat loss is:

$$P_{loss} = P_{out}\left(\frac{1}{\eta} - 1\right)$$

**Example**

A 24 V, 10 A (240 W) supply with 93% efficiency, 120 V input, and power factor 0.95:

$$I_{in} = \frac{240}{0.93 \times 120 \times 0.95} \approx 2.26\ \text{A}$$



$$P_{loss} = 240\left(\frac{1}{0.93} - 1\right) \approx 18.1\ \text{W}$$

#### Class 2 and Extra-Low-Voltage Classifications

- **NEC Class 2** power sources are power-limited (a maximum of about 100 VA), which limits the shock and fire hazard and relaxes some wiring and protection rules. At 24 V, this corresponds to a supply of roughly 4 A. [Inference] Confirm the limits in the applicable table of NEC Chapter 9 (Table 11).
- **SELV and PELV** (IEC 60364-4-41) are extra-low-voltage systems that are safely separated from higher-voltage circuits. PELV circuits have a connection to protective earth, which is the common arrangement when a PLC system's 0 V is bonded to PE.

#### Redundancy

For availability-critical systems:

- Use two supplies feeding a redundancy module (diode- or MOSFET-based) so the load keeps running if one supply fails.
- Size each supply for the full load (1+1), or use N+1 arrangements for larger systems.
- Feed the two supplies from separate input protective devices, and from separate sources where possible.

#### DC Branch Protection

A 24 VDC supply has a limited short-circuit current, and an ordinary thermal-magnetic breaker may never see enough current to trip its magnetic element. The loop resistance of a two-wire run is:

$$R_{loop} = \frac{2\rho L}{A}$$

and the available fault current is limited by both the loop and the supply:

$$I_{fault} = \min\left(\frac{V}{R_{loop}},\ I_{supply,max}\right)$$

**Example**

A 20 m run of 1.5 mm² copper at 20 °C, protected by a 6 A C-curve breaker (magnetic trip guaranteed at about $10 \times I_n = 60\ \text{A}$), fed by a 10 A supply that can deliver at most about 15 A:

$$R_{loop} = \frac{2 \times 0.0175 \times 20}{1.5} \approx 0.467\ \Omega$$



$$\frac{V}{R_{loop}} = \frac{24}{0.467} \approx 51.4\ \text{A}$$



$$I_{fault} = \min(51.4,\ 15) = 15\ \text{A}$$

The available 15 A is far below the 60 A needed for assured magnetic tripping. The breaker would rely on its slow thermal element, and during that time the supply voltage may collapse and reset the PLC. Remedies include:

- Electronic DC circuit breakers or protection modules with active current limiting and adjustable thresholds
- Lower-rated breakers or fuses matched to the supply's real short-circuit capability
- A supply with power boost, or short branch cabling with larger conductors
- Separate supplies for the PLC logic and for noisy or high-inrush loads

#### Other DC Distribution Practices

- Distribute from a common bar or distribution terminal block rather than daisy-chaining from a single supply terminal.
- Compute voltage drop on long runs: $\Delta V = 2\rho L I / A$. A 0.25 A solenoid on 40 m of 1 mm² copper drops about 0.35 V, which is acceptable for most 24 V loads, but check each load's minimum operating voltage.
- Put flyback diodes or other suppression across inductive DC loads.
- Provide a way to measure or monitor supply current and status (a DC OK contact or a module with status output wired to a PLC input).

### Surge Protection and Power Quality

#### Surge Protective Devices

| Classification | UL 1449 | IEC 61643-11 | Typical placement |
| --- | --- | --- | --- |
| Line-side or service entrance | Type 1 | Type 1 (Class I) | Before the main overcurrent device |
| Load-side or distribution | Type 2 | Type 2 (Class II) | Downstream of the main disconnect and OCPD |
| Point-of-use | Type 3 | Type 3 (Class III) | Near sensitive equipment |

Parameters to compare:

- **MCOV or Uc:** maximum continuous operating voltage, which must exceed the system's maximum voltage with margin
- **Voltage protection rating (VPR) or Up:** the let-through voltage during a surge
- **Nominal discharge current ($I_n$) and maximum surge current:** surge capability
- **SCCR of the SPD:** must be at least the available fault current
- **Status indicators and remote alarm contacts:** show when the protection has been used up

Installation practices:

- Keep the connection leads short and straight. A common guideline is a total lead length under about 0.5 m [Inference].
- Install the SPD with the backup overcurrent protection that the manufacturer specifies.
- Bond the SPD ground to the PE bar with a low-impedance conductor.
- Add protection on communication and analog lines that leave the building, where exposure to surges is likely.

#### Power Quality Devices

| Device | Purpose |
| --- | --- |
| Phase monitor relay | Detects phase loss, phase reversal, undervoltage, overvoltage, and imbalance, and opens a contactor or alarms |
| Line reactor or DC choke | Reduces harmonics and surge current for drives, and limits fault current slightly |
| EMC filter | Reduces conducted emissions, which is often required for drives in IEC installations |
| Isolation transformer | Provides galvanic separation and can reduce ground-loop and common-mode noise |
| UPS | Provides ride-through and orderly shutdown during outages |

**UPS sizing**

The UPS must supply the load's real power and apparent power:

$$S_{UPS} \geq \frac{P_{load}}{PF_{load}}\left(1 + m\right), \qquad P_{UPS} \geq P_{load}\left(1 + m\right)$$

and the runtime is approximately:

$$t \approx \frac{E_{batt}\, \eta_{inv}\, DoD}{P_{load}}$$

where $E_{batt}$ is the battery energy, $\eta_{inv}$ the inverter efficiency, and $DoD$ the usable depth of discharge. Battery capacity decreases with age and temperature, so allow margin. For 24 VDC loads, a DC UPS or battery buffer module may be simpler than an AC UPS.

### Grounding and Bonding

#### Purposes

- **Protective bonding:** provides a low-impedance fault path so the OCPD opens quickly and exposed metal stays near earth potential.
- **Equipotential bonding:** keeps all conductive parts at about the same potential.
- **Functional earth:** provides a reference for noise suppression, shield termination, and measurement.

#### Practices

- Terminate all incoming PE conductors on a dedicated PE bar bonded to the enclosure, with a clearly marked PE terminal.
- Bond the mounting plate, door, and any removable panels to the enclosure with bonding jumpers. Remove paint or insulating coatings at bonding points, or use star-washer or bonding hardware designed for that purpose.
- Connect the 0 V of the 24 VDC system to PE at a single, defined point if the design calls for a PELV system.
- Keep cable shield terminations short and on 360-degree clamps where required for EMC.
- Run PE conductors alongside the associated live conductors, and avoid loops.

#### Protective Conductor Sizing

| IEC 60204-1 principle | PE conductor size |
| --- | --- |
| Phase conductor $S \leq 16\ \text{mm}^2$ | Same as $S$ |
| $16 < S \leq 35\ \text{mm}^2$ | $16\ \text{mm}^2$ |
| $S > 35\ \text{mm}^2$ | $S/2$ |

In North American practice, the equipment grounding conductor is selected from a table based on the rating of the upstream overcurrent device (NEC 250.122). Typical copper values are:

| Upstream OCPD rating | Minimum copper equipment grounding conductor |
| --- | --- |
| 15 A | 14 AWG |
| 20 A | 12 AWG |
| 60 A | 10 AWG |
| 100 A | 8 AWG |
| 200 A | 6 AWG |

[Inference] Conductors may need to be larger to compensate for voltage drop or where the code requires a larger size.

#### Ground-Fault and Residual-Current Protection

- In solidly grounded systems, a line-to-ground fault produces a high current, and the phase OCPD clears it.
- Ground-fault protection devices (GFP) or residual-current devices (RCDs) are used where the fault current may be too low to open the OCPD, or where personnel protection is required (for example convenience outlets in a panel).
- Drives with DC bus components can leave a DC residual current, so RCD selection (Type B or equivalent) must be reviewed against the drive manufacturer's recommendation. [Inference]
- Ungrounded and high-resistance grounded systems use ground-fault detection with alarm rather than tripping on the first fault.

### Safety Marking, Arc Flash, and Lockout

- **Panel nameplate:** supply voltage, phases, frequency, full-load current of the largest motor, total full-load current, SCCR, and the maximum size of the feeder protective device where specified.
- **Arc flash warning label:** required on equipment that may be examined, adjusted, serviced, or maintained while energized (NEC 110.16 and NFPA 70E for the practices).
- **Fuse labeling:** state the required fuse class and rating adjacent to each fuse holder.
- **Finger-safe components:** use IP20 or touch-safe components so energized parts are not exposed when the door is open.
- **Lockout/tagout:** the main disconnect must accept a lock. De-energize, lock, test for absence of voltage, and wait for stored energy to discharge (drives and capacitors can hold a dangerous charge for several minutes, and the drive manual gives the wait time).
- **Fault energy reduction:** current-limiting fuses and fast-clearing devices reduce arc-flash incident energy compared with slower or non-limiting devices.

### Layout and Installation Practices

- Group power components (disconnect, fuses, distribution blocks, starters, drives) away from low-level signal and communication wiring, and separate power and signal wiring in different ducts.
- Provide wire bending space and working clearance in front of devices as specified by the manufacturer and by the code.
- Torque all power terminals to the values on the device, and re-check after the first load cycles.
- Keep adequate spacing around power supplies and drives for convection cooling, and check the thermal load of the whole panel.
- Use power distribution blocks that are rated for the conductor sizes, voltage, and SCCR required.
- Apply the 125% rule for continuous loads (OCPD sized at 125% of the continuous load) unless the device is listed for continuous operation at 100%.
- Derate breakers and other devices that are mounted in hot enclosures, in line with manufacturer data.
- Place the SPD and phase monitor where their leads can be short and their status indicators visible.

### Worked Design: Power Distribution Schedule

**Example**

A 480 V, 3-phase panel contains three motors and a PLC system. Loads (table full-load currents at 460 V):

| Load | Rating | Current |
| --- | --- | --- |
| M1 | 10 hp, across-the-line starter | 14 A |
| M2 | 5 hp, across-the-line starter | 7.6 A |
| M3 | 3 hp, fed by a VFD | 4.8 A |
| Control transformer | 500 VA, 480 V primary | 1.04 A |

Available fault current at the panel: 9.9 kA (from the earlier transformer and feeder calculation).

**Feeder conductors**

$$I_{feeder} = 1.25(14) + 7.6 + 4.8 + 1.25(1.04) \approx 31.2\ \text{A}$$

10 AWG copper with 75 °C terminations has an ampacity of 35 A, which satisfies 31.2 A.

**Feeder overcurrent device maximum**

For M1, an inverse-time breaker could be up to $2.5 \times 14 = 35\ \text{A}$:

$$I_{feeder,OCPD,max} = 35 + 7.6 + 4.8 + 1.04 = 48.4\ \text{A} \;\Rightarrow\; 45\ \text{A}$$

**Disconnect**

$$I_{disc} \geq 1.15 \times (14 + 7.6 + 4.8 + 1.04) = 31.6\ \text{A}$$

A 30 A switch is too small, so a 60 A fusible disconnect (which also accepts 45 A fuses) is selected.

**Resulting schedule**

| Circuit | Protective device | Basis |
| --- | --- | --- |
| Main disconnect | 60 A, 600 V fusible switch, lockable, door-interlocked | At least 115% of load sum, accepts 45 A fuses |
| Feeder | 45 A Class J time-delay fuses | Largest branch device plus other loads, rounded down to a standard size |
| Feeder conductors | 10 AWG copper, 75 °C | 35 A at least equal to 31.2 A |
| M1 branch | 20 A Class J time-delay fuses | Within the 175% maximum (up to 25 A) and gives a 2.25:1 ratio to the 45 A feeder fuses |
| M2 branch | 15 A Class J time-delay fuses | Within the next-higher-size allowance above 175% (13.3 A), ratio 3:1 |
| M3 VFD branch | Drive manufacturer's recommended Class J fuses | Data sheet requirement, which also determines the drive SCCR |
| Control transformer primary | 2.5 A Class CC time-delay fuses | 250% maximum, rounded down |
| Control transformer secondary | 6 A fuse | 167% maximum, rounded down |
| 24 VDC supply input | Breaker on the 120 V bus, curve selected for supply inrush | About 2.26 A input at full load |
| 24 VDC branches | Electronic DC breaker module with several channels | Current limit and trip thresholds matched to each branch |
| SPD | Type 2, downstream of the main disconnect, with backup protection | Per manufacturer |
| Panel SCCR | At least 10 kA, with margin by selecting higher-rated blocks | Greater than or equal to 9.9 kA available |

The 2.25:1 and 3:1 ratios satisfy a typical 2:1 selectivity guideline. [Unverified] Confirm against the fuse manufacturer's selectivity tables and tested combinations.

### Calculation Script

The following Python helper reproduces the calculations in this reference. It is a documentation aid and does not replace manufacturer tools or code review.

```python
import math

SQRT3 = math.sqrt(3)

OCPD_SIZES = (15, 20, 25, 30, 35, 40, 45, 50, 60, 70, 80, 90, 100,
              110, 125, 150, 175, 200)
DISCONNECT_SIZES = (30, 60, 100, 200, 400, 600)
SMALL_FUSE_SIZES = (1, 1.5, 2, 2.5, 3, 3.5, 4, 5, 6, 7, 8, 10, 15, 20)
TX_VA_SIZES = (150, 250, 300, 500, 750, 1000, 1500, 2000)


def std_floor(value, sizes):
    return max(s for s in sizes if s <= value)


def std_ceil(value, sizes):
    return min(s for s in sizes if s >= value)


def transformer_fault(kva, v_ll, z_pct):
    i_fla = kva * 1000 / (SQRT3 * v_ll)
    return i_fla, i_fla / (z_pct / 100)


def point_to_point(i_sc_source, length_ft, c_const, n_par, v_ll):
    f = SQRT3 * length_ft * i_sc_source / (c_const * n_par * v_ll)
    m = 1 / (1 + f)
    return f, m, i_sc_source * m


def motor_feeder(motor_flc, other_flc):
    largest = max(motor_flc)
    rest = sum(motor_flc) - largest
    ampacity = 1.25 * largest + rest + 1.25 * sum(other_flc)
    ocpd_max = 2.5 * largest + rest + sum(other_flc)
    disc_min = 1.15 * (sum(motor_flc) + sum(other_flc))
    return ampacity, ocpd_max, disc_min


def control_tx_va(items, margin=0.25):
    # items: (quantity, sealed_va, inrush_va)
    sealed = sum(q * s for q, s, _ in items)
    worst = sealed + max(i - s for _, s, i in items)
    required = max(sealed * (1 + margin), worst)
    return sealed, worst, std_ceil(required, TX_VA_SIZES)


def control_tx_protection(va, v_pri, v_sec):
    i_p = va / v_pri
    i_s = va / v_sec
    p_max = 2.5 * i_p
    s_max = (1.67 if i_s < 9 else 1.25) * i_s
    return (i_p, i_s,
            std_floor(p_max, SMALL_FUSE_SIZES),
            std_floor(s_max, SMALL_FUSE_SIZES))


def psu_input(p_out, eff, v_in, pf):
    return p_out / (eff * v_in * pf), p_out * (1 / eff - 1)


def vd_3ph(i, l_m, area_mm2, v_ll, temp_c=75, rho20=0.0175, alpha=0.00393):
    rho = rho20 * (1 + alpha * (temp_c - 20))
    r_per_m = rho / area_mm2
    dv = SQRT3 * i * r_per_m * l_m
    return dv, 100 * dv / v_ll


def dc_branch_check(v, length_m, area_mm2, i_source_max, breaker_in,
                    k_mag=10, rho=0.0175):
    r_loop = 2 * rho * length_m / area_mm2
    i_loop = v / r_loop
    i_avail = min(i_loop, i_source_max)
    i_needed = k_mag * breaker_in
    return r_loop, i_loop, i_avail, i_needed, i_avail >= i_needed


def show(label, value):
    print(f"{label}: {value}")


if __name__ == "__main__":
    i_fla, i_sc_x = transformer_fault(500, 480, 5.0)
    f, m, i_sc_p = point_to_point(i_sc_x, 75, 15082, 1, 480)
    show("Transformer full-load current", f"{i_fla:.1f} A")
    show("Fault current at secondary", f"{i_sc_x:,.0f} A")
    show("Feeder f-factor / multiplier", f"{f:.4f} / {m:.4f}")
    show("Fault current at panel", f"{i_sc_p:,.0f} A")
    show("Required panel SCCR", f"at least {math.ceil(i_sc_p / 1000)} kA")

    amp, ocpd_max, disc_min = motor_feeder([14, 7.6, 4.8], [500 / 480])
    show("Feeder ampacity required", f"{amp:.1f} A")
    show("Feeder OCPD maximum",
         f"{ocpd_max:.1f} A -> {std_floor(ocpd_max, OCPD_SIZES)} A")
    show("Disconnect minimum",
         f"{disc_min:.1f} A -> {std_ceil(disc_min, DISCONNECT_SIZES)} A")

    sealed, worst, tx = control_tx_va(
        [(1, 272, 272), (3, 15, 150), (1, 5, 5), (4, 3, 3)])
    i_p, i_s, f_pri, f_sec = control_tx_protection(tx, 480, 120)
    show("Control load sealed / worst", f"{sealed} VA / {worst} VA")
    show("Control transformer", f"{tx} VA")
    show("Primary / secondary current", f"{i_p:.2f} A / {i_s:.2f} A")
    show("Max primary / secondary fuse", f"{f_pri} A / {f_sec} A")

    i_in, loss = psu_input(240, 0.93, 120, 0.95)
    show("24 V supply input current", f"{i_in:.2f} A")
    show("24 V supply heat loss", f"{loss:.1f} W")

    dv, pct = vd_3ph(14, 40, 5.26, 480)
    show("10 AWG motor feeder drop", f"{dv:.2f} V ({pct:.2f} %)")

    r, i_loop, i_av, i_need, ok = dc_branch_check(24, 20, 1.5, 15, 6)
    show("24 VDC loop resistance", f"{r:.3f} ohm")
    show("Theoretical short-circuit", f"{i_loop:.1f} A")
    show("Available from supply", f"{i_av:.1f} A")
    show("Magnetic trip needs", f"{i_need:.0f} A")
    show("Magnetic trip assured", "yes" if ok else "NO")
```

**Output**

```text
Transformer full-load current: 601.4 A
Fault current at secondary: 12,028 A
Feeder f-factor / multiplier: 0.2158 / 0.8225
Fault current at panel: 9,893 A
Required panel SCCR: at least 10 kA
Feeder ampacity required: 31.2 A
Feeder OCPD maximum: 48.4 A -> 45 A
Disconnect minimum: 31.6 A -> 60 A
Control load sealed / worst: 334 VA / 469 VA
Control transformer: 500 VA
Primary / secondary current: 1.04 A / 4.17 A
Max primary / secondary fuse: 2.5 A / 6 A
24 V supply input current: 2.26 A
24 V supply heat loss: 18.1 W
10 AWG motor feeder drop: 3.92 V (0.82 %)
24 VDC loop resistance: 0.467 ohm
Theoretical short-circuit: 51.4 A
Available from supply: 15.0 A
Magnetic trip needs: 60 A
Magnetic trip assured: NO
```

### Verification, Commissioning, and Maintenance

#### Pre-Energization Checks

| Check | Method and purpose |
| --- | --- |
| Visual and mechanical | Verify devices, ratings, fuse classes and sizes, labels, and mounting against the drawings and BOM |
| Terminal torque | Torque all power connections to the marked values and mark them |
| Protective bonding continuity | Measure the resistance from the PE terminal to exposed conductive parts, using a test current as specified by the standard (commonly around 10 A [Unverified]) |
| Insulation resistance | Test power circuits with a megohmmeter (commonly 500 V DC, with a minimum of about 1 megohm required by IEC 60204-1 [Unverified]), with electronics and surge devices disconnected as the manufacturer directs |
| Dielectric withstand | Perform if required by the standard or specification, with sensitive devices disconnected |
| Phase sequence | Verify rotation before connecting motors |
| Setpoints | Verify adjustable overload, MCP, and phase monitor settings |

#### Energization and Functional Checks

- Energize with downstream branches open, then close them one at a time while observing voltages.
- Measure supply voltage and imbalance, control voltage, and 24 VDC output voltage and ripple.
- Test the SPD status indicator, ground-fault devices (using their test button), and phase monitor trip functions.
- Check door interlock and lockout function.
- Measure load currents under real operating conditions and compare to ratings and overload settings.
- Record thermal imaging results of terminals, fuses, and distribution blocks under load where practical.

#### Periodic Maintenance

- Re-torque connections as recommended, and inspect for discoloration.
- Replace blown fuses only with the same class and rating, and keep spare fuses of the correct type.
- Check SPD status and replace used modules.
- Test GFCI or RCD devices periodically.
- Verify filter, fan, and heat load conditions that affect device derating.
- Keep as-built drawings and the protective device schedule current with every change.

#### Troubleshooting a Tripped Protective Device

```mermaid
flowchart TD
    A["Protective device tripped or fuse open"] --> B["De-energize, lock out, verify absence of voltage"]
    B --> C{"Overload or short-circuit indication?"}
    C -->|"Overload or thermal"| D["Measure load current, check mechanical load, ambient temperature, derating"]
    C -->|"Short circuit or magnetic"| E["Inspect wiring and devices, test insulation, check for damaged components"]
    D --> F{"Cause found and corrected?"}
    E --> F
    F -->|"No"| G["Do not increase device rating, escalate for investigation"]
    F -->|"Yes"| H["Replace with identical rated device, retest, record the event"]
```

Increasing the rating of a device to stop nuisance tripping removes the protection the device was selected to provide, and it can leave conductors and components exposed to damage.

### Common Pitfalls

- Using an AC-rated breaker or fuse on a DC circuit without a DC voltage rating
- Applying a slash-rated breaker on a corner-grounded or ungrounded system
- Selecting a disconnect or branch device without checking interrupting rating against the available fault current
- Assuming the panel SCCR equals the rating of the main device, when the weakest component sets it
- Leaving power distribution blocks, terminals, or fuse holders without marked short-circuit ratings
- Not checking whether the 24 VDC supply can deliver enough current to trip a DC branch breaker
- Sizing the control transformer for sealed VA only and ignoring coil inrush
- Choosing fuses or breakers that cannot ride through transformer or power supply inrush, causing nuisance trips
- Mixing fuse classes in the same fuse holders, or replacing fuses with a different class
- Ignoring selectivity, so a small branch fault takes out the whole panel
- Relying on a supplementary protector (UL 1077) as branch-circuit protection
- Mounting breakers in hot enclosures without derating
- Omitting PE bonding for doors and plates, or using painted surfaces for bonding
- Forgetting the SCCR and nameplate marking
- Placing an SPD with long leads, which defeats its purpose
- Changing a protective device rating to stop trips without finding the cause

**Key Points**

- Distribution flows from supply through disconnect and feeder protection to branch circuits, control power, and 24 VDC power, and each layer needs correctly rated protection.
- Interrupting ratings must be at least the available fault current at each device, and the panel SCCR must be at least the available fault current at the installation point.
- The weakest power component usually limits SCCR, and current-limiting fuses with tested combination ratings are the main way to raise it.
- Disconnect, feeder, and branch devices are sized from table or nameplate currents using the applicable code percentages and then checked for coordination.
- Control transformers are sized for sealed VA and inrush, and protected on the primary (and often the secondary) using the applicable code limits.
- 24 VDC supplies have limited fault current, so DC branch protection should be electronic or otherwise matched to the supply's real short-circuit capability.
- SPDs, phase monitors, line reactors, and UPS devices handle power quality, and grounding and bonding complete the fault path for protection.
- Verification by measurement, correct labeling, and disciplined maintenance keep the protection scheme valid over the life of the panel.

**Conclusion**

Power distribution and protection is the foundation of a safe, reliable PLC control panel. The design starts with the supply characteristics and available fault current, builds a hierarchy of disconnect, feeder, branch, control, and DC protection, and then checks interrupting ratings, panel SCCR, and coordination. Careful treatment of 24 VDC branch protection, surge protection, grounding, and marking addresses the faults that are most likely to cause nuisance downtime or hazards. The calculations here are simplified illustrations, and the final design must be validated against the applicable codes, standards, and manufacturer documentation for the equipment and jurisdiction.

**Related Topics**

- Short-circuit and arc-flash studies for control panels
- UL 508A panel certification and SCCR evaluation procedures
- NFPA 79 and IEC 60204-1 requirements for machine electrical equipment
- Motor starting methods, soft starters, and drive input protection
- Harmonics, line reactors, and EMC practices for drive installations
- Time-current curve analysis and protective device coordination
- 24 VDC redundancy, buffering, and electronic circuit breakers
- Grounding, bonding, and shielding practices for industrial control systems
- Surge protection design and lightning protection zones
- Enclosure thermal management and component derating
- Lockout/tagout procedures and electrical safety work practices