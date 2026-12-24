## Air quality classes under ISO 8573 and filtration


### Overview

Compressed air for pneumatic end effectors is a manufactured utility with a specified quality. Grippers, vacuum ejectors, directional valves, regulators, and sensors tolerate only limited amounts of solid particles, water, and oil. ISO 8573 is the series of standards that defines how those contaminants are classified, measured, and specified, and filtration is one of the main ways to reach a class.

ISO 8573-1 specifies purity classes for particles, water, and oil regardless of where in the system the air is specified or measured. It also gives general information on contaminants and links to the other parts of the series, and it identifies gaseous and microbiological contaminants as well. ISO 8573-1:2010 is listed by standards sellers as the latest edition, although DIN lists a revision project registered as ISO/AWI 8573-1 with a start date of December 2025. Check the ISO catalogue for a newer edition before citing class tables in a contract. [compressed air contaminants and purity classes +2](https://knowledge.bsigroup.com/products/compressed-air-contaminants-and-purity-classes)

**Key Points**

- A purity class is a limit on contaminant concentration. A lower class number means cleaner air, and class 0 means a stricter limit agreed between supplier and user.
- Air is specified by three class numbers written as `[particles:water:oil]`, for example `[2:4:2]`.
- The class is only meaningful at a defined point of measurement and under defined conditions, so a requirement must state where it applies.
- Filters, separators, and dryers each address a different contaminant. No single device achieves all three classes.
- Manufacturers of grippers and ejectors state their own supply requirements. The datasheet takes precedence over general guidance.

### Contaminants and Their Effects on End Effectors

| Contaminant | Typical sources | Effects on pneumatic end effectors |
| --- | --- | --- |
| Solid particles | Ambient dust at the compressor intake, pipe rust and scale, desiccant dust, worn seals | Scored piston and rod surfaces, jammed valve spools, clogged fine orifices and ejector nozzles, fouled silencers and sensors |
| Liquid water | Condensation in cooling air, wet receivers, cold pipe sections | Corrosion, washed-out grease, sluggish valves, freezing at exhausts, product contamination |
| Water vapor | Humid ambient air carried through the compressor | Condenses later whenever the pipe temperature falls below the pressure dew point |
| Oil aerosol and liquid oil | Compressor lubricant carry-over, line lubricators | Seal swelling, sticky valves, contaminated product surfaces, blocked sensors |
| Oil vapor and hydrocarbons | Ambient vapors drawn into the intake, oil vapor from the compressor | Odor, product contamination, carbon-filter loading |
| Microorganisms | Wet pipes, stagnant condensate | Hygiene risk in food, pharma, and medical handling |
| Gases (for example CO, CO₂, SO₂) | Ambient air near combustion or process emissions | Relevant mainly for breathing air and sensitive processes |

**Pressure dew point (PDP)** is the temperature at which water vapor starts to condense at the line pressure. A dew point stated at line pressure is much higher than the dew point of the same air expanded to atmospheric pressure.

### Structure of the ISO 8573 Series

ISO 8573-1 sets the classes. The other parts of the series describe test methods for oil aerosol, humidity, solid particles by count and by mass concentration, oil vapor and organic solvents, gaseous contaminants, viable microbiological contaminants, and liquid water. [standards](https://shop.standards.ie/en-ie/standards/nf-iso-8573-1-2010-65754_saig_afnor_afnor_140188)

| Part | Subject |
| --- | --- |
| ISO 8573-1 | Contaminants and purity classes |
| ISO 8573-2 | Test methods for oil aerosol content |
| ISO 8573-3 | Test methods for measurement of humidity |
| ISO 8573-4 | Test methods for solid particle content (counting) |
| ISO 8573-5 | Test methods for oil vapor and organic solvent content |
| ISO 8573-6 | Test methods for gaseous contaminant content |
| ISO 8573-7 | Test method for viable microbiological contaminant content |
| ISO 8573-8 | Test methods for solid particle content by mass concentration |
| ISO 8573-9 | Test methods for liquid water content |

Related standards used alongside the series include ISO 7183 for compressed-air dryers and the ISO 12500 series for test methods on compressed-air filters.

### ISO 8573-1 Purity Classes

#### Designation Format

The class designation lists particle, water, and oil classes in that order:

```text
ISO 8573-1:2010 [A:B:C]      e.g.  ISO 8573-1:2010 [1:2:1]
A = solid particle class
B = water class (pressure dew point or liquid water)
C = total oil class (aerosol, liquid, and vapor)
```

A contaminant that is not specified is typically written with a dash, and a class can be replaced by explicit measured or required values [Inference: notation conventions may vary, so confirm in the licensed text]. Always include the edition year. Class limits differ between editions, particularly for particles, so an older document that cites a class without an edition may mean something different from the 2010 table.

#### Solid Particles

Classes 1 to 5 limit the number of particles per cubic metre in three size ranges. A dash means no limit is set in that range.

| Class | 0.1-0.5 µm | 0.5-1.0 µm | 1.0-5.0 µm |
| --- | --- | --- | --- |
| 0 | Stricter than class 1, as specified by the user |  |  |
| 1 | ≤ 20,000 | ≤ 400 | ≤ 10 |
| 2 | ≤ 400,000 | ≤ 6,000 | ≤ 100 |
| 3 | - | ≤ 90,000 | ≤ 1,000 |
| 4 | - | - | ≤ 10,000 |
| 5 | - | - | ≤ 100,000 |

For dirtier air, classes 6 and 7 are expressed as mass concentration: class 6 is up to 5 mg/m³, class 7 is above 5 and up to 10 mg/m³, and class X is above 10 mg/m³.

#### Water

| Class | Pressure dew point (vapor) |
| --- | --- |
| 0 | Stricter than class 1, as specified |
| 1 | ≤ -70 °C |
| 2 | ≤ -40 °C |
| 3 | ≤ -20 °C |
| 4 | ≤ +3 °C |
| 5 | ≤ +7 °C |
| 6 | ≤ +10 °C |

Liquid water classes cover wet air that exceeds a vapor class: class 7 is up to 0.5 g/m³, class 8 is above 0.5 and up to 5 g/m³, class 9 is above 5 and up to 10 g/m³, and class X is above 10 g/m³.

#### Total Oil

Total oil includes aerosol, liquid oil, and oil vapor.

| Class | Total oil concentration |
| --- | --- |
| 0 | Stricter than class 1, as specified |
| 1 | ≤ 0.01 mg/m³ |
| 2 | ≤ 0.1 mg/m³ |
| 3 | ≤ 1 mg/m³ |
| 4 | ≤ 5 mg/m³ |
| X | > 5 mg/m³ |

Particle and oil concentrations are stated at a reference condition (about 20 °C and 100 kPa), so a measurement at line pressure has to be converted before comparison [Inference: verify the reference conditions in the licensed edition].

#### Point of Measurement and Averaging

The 2001 edition stated that a purity class should rest on the mean of an agreed number of measurements and applies at the point where the measurement is made. The same practical rule applies today: a requirement is verified at a stated location, such as the inlet of the end-effector filter-regulator, not at the compressor room. [iteh](https://cdn.standards.iteh.ai/samples/29301/2fae700733a24bc1b14bdad0f72007c3/ISO-8573-1-2001.pdf)

#### Reading Older Documents

Older documentation and some catalogs use class codes from an earlier edition. Water and oil class definitions are broadly stable between editions, but particle class limits changed, so `[1:2:1]` written under an earlier edition does not guarantee the same particle limits as the 2010 table [Inference: confirm the edition for any legacy specification].

### Filtration Technology

#### Particle Capture Mechanisms

Particles are captured as air passes through a fibrous or porous medium. The main mechanisms are:

- **Direct interception:** a particle following the flow touches a fiber and sticks.
- **Inertial impaction:** a heavier particle cannot follow the flow around a fiber and hits it.
- **Diffusion (Brownian motion):** very small particles wander across streamlines and contact fibers.
- **Sieving:** a particle larger than the pore is stopped.

Impaction increases with the Stokes number:

$$Stk = \frac{\rho_p\, d_p^2\, U}{18\,\mu\, d_f}$$

where $\rho_p$ is particle density, $d_p$ particle diameter, $U$ approach velocity, $\mu$ gas viscosity, and $d_f$ fiber diameter. Diffusion is characterized by the Péclet number:

$$Pe = \frac{U\, d_f}{D}, \qquad D = \frac{k_B T\, C_c}{3\pi\mu\, d_p}$$

with $D$ the particle diffusion coefficient, $k_B$ Boltzmann's constant, $T$ temperature, and $C_c$ the slip correction factor. Large particles are caught by impaction and interception, very small ones by diffusion, and particles in between (commonly in the 0.1 to 0.3 µm region) penetrate most easily. This is the **most penetrating particle size** and is why filter tests report efficiency at fine sizes [Inference: the exact size depends on face velocity and media].

#### Coalescing Filters

A coalescing filter removes liquid and aerosol droplets of oil and water. It works in three steps:

1. **Capture:** fine aerosol droplets are caught on the microfibers of the element.
2. **Coalescence:** captured droplets merge into larger drops.
3. **Drainage:** the large drops are pushed by the flow and gravity through a drainage layer into the bowl, where they are drained.

Most coalescing elements are used with **inside-to-outside flow**, so drops that have formed on the outside can drain away without being re-entrained.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img">
<title>Coalescing Filter Flow and Drainage Schematic (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Coalescing Filter Flow and Drainage Schematic (svg_diagram)</text>
<rect x="240" y="50" width="280" height="40" rx="6" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<text x="380" y="75" text-anchor="middle" font-size="12" fill="currentColor">Filter head</text>
<rect x="260" y="90" width="240" height="225" rx="10" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="340" y="90" width="80" height="170" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="380" y="112" text-anchor="middle" font-size="11" fill="currentColor">Coalescing</text>
<text x="380" y="126" text-anchor="middle" font-size="11" fill="currentColor">element</text>
<text x="380" y="190" text-anchor="middle" font-size="11" fill="currentColor">core</text>
<rect x="262" y="262" width="236" height="51" fill="currentColor" fill-opacity="0.35" />
<text x="380" y="292" text-anchor="middle" font-size="12" fill="currentColor">Collected liquid</text>
<line x1="60" y1="70" x2="238" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#filtarr)" />
<text x="60" y="58" font-size="12" fill="currentColor">Inlet: air with oil and water aerosol</text>
<line x1="522" y1="70" x2="700" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#filtarr)" />
<text x="530" y="58" font-size="12" fill="currentColor">Outlet: treated air</text>
<line x1="380" y1="92" x2="380" y2="170" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#filtarr)" />
<line x1="342" y1="150" x2="296" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#filtarr)" />
<line x1="342" y1="200" x2="296" y2="200" stroke="currentColor" stroke-width="2" marker-end="url(#filtarr)" />
<line x1="418" y1="150" x2="464" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#filtarr)" />
<line x1="418" y1="200" x2="464" y2="200" stroke="currentColor" stroke-width="2" marker-end="url(#filtarr)" />
<text x="120" y="176" font-size="12" fill="currentColor">Flow passes inside to outside</text>
<text x="120" y="194" font-size="12" fill="currentColor">through the element wall</text>
<line x1="290" y1="230" x2="290" y2="258" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#filtarr)" />
<line x1="470" y1="230" x2="470" y2="258" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#filtarr)" />
<text x="520" y="236" font-size="12" fill="currentColor">Large drops drain down</text>
<line x1="380" y1="315" x2="380" y2="352" stroke="currentColor" stroke-width="2" marker-end="url(#filtarr)" />
<text x="392" y="346" font-size="12" fill="currentColor">Drain (automatic or manual)</text>
<text x="530" y="82" font-size="11" fill="currentColor">Clean air leaves the outer annulus to the outlet</text>
</svg>

#### Other Filter and Separator Types

| Device | Function | Notes |
| --- | --- | --- |
| Cyclone / centrifugal water separator | Removes bulk liquid water by swirling the air | Removes liquid only, does not lower the dew point |
| General-purpose particulate filter | Removes dust, rust, and scale above its micron rating | Often combined with a regulator at the point of use |
| Fine particulate filter | Removes finer particles, for example after a desiccant dryer | Protects downstream components from desiccant dust |
| Coalescing filter | Removes oil and water aerosols and fine particles | Needs bulk liquid removed upstream so it is not flooded |
| High-efficiency coalescing filter | Further reduces oil aerosol | Placed after a standard coalescing filter |
| Activated carbon filter | Adsorbs oil vapor and odors | Does not handle liquid or aerosol, so protect it with a coalescing filter upstream |
| Sterile filter | Removes microorganisms | Used in food, pharma, and medical handling [Inference: grade and validation depend on the hygiene code] |

#### Efficiency Metrics

Removal efficiency for a contaminant with inlet concentration $C_{in}$ and outlet concentration $C_{out}$ is:

$$\eta = 1 - \frac{C_{out}}{C_{in}}$$

For stages in series, penetrations multiply:

$$\eta_{total} = 1 - \prod_i (1 - \eta_i)$$

Particle filters are sometimes rated with a **beta ratio** at a particle size $x$, the ratio of upstream to downstream particle counts:

$$\beta_x = \frac{N_{up}}{N_{down}}, \qquad \eta_x = 1 - \frac{1}{\beta_x}$$

For example, $\beta_x = 1000$ corresponds to 99.9% efficiency. Efficiency values from different manufacturers are comparable only if they were measured with the same method, particle size, and flow. Test methods for compressed-air filters are given in the ISO 12500 series.

#### Pressure Drop and Element Condition

- A new dry element has a clean pressure drop. Drop rises as the element loads with particles and wets with liquid, so a differential pressure indicator or gauge is the main condition-monitoring tool.
- Flow rating must be applied at the actual operating pressure. For a constant actual (compressed) flow velocity through the element, free-air capacity scales with absolute pressure:

$$Q_{FAD,op} \approx Q_{FAD,rated}\,\frac{p_{op} + p_0}{p_{rated} + p_0}$$

where pressures are gauge values and $p_0 \approx 1.013$ bar. Manufacturers publish their own correction factors, which take precedence [Inference: the simple ratio is a first estimate].

- Each filter's pressure drop must be supplied by the compressor. A rule of thumb is about 7% extra compressor power per bar of pressure drop [Inference: varies with machine and range].
- Choose the lowest-drop element that still meets the required class, and replace elements before drop becomes excessive.

#### Housing and Material Compatibility

- Bowls are made of metal or polymer. Some polymer bowls can be attacked by certain synthetic compressor lubricants and solvents, so check compatibility, and use a metal bowl or a guard where in doubt [Inference: compatibility depends on the lubricant and polymer].
- Use bowl guards and pressure-rated housings, and relieve pressure before removing a bowl.
- Elements use media such as glass microfiber, sintered metal or polymer, pleated media, and activated carbon beds.

### Matching Classes to Equipment

#### Dryers and the Water Class

| Dryer type | Typical PDP | Water class |
| --- | --- | --- |
| Refrigerant | About +3 °C | 4 |
| Desiccant (heatless, heated, blower purge, heat of compression) | About -40 °C | 2 |
| Desiccant, deeper drying | About -70 °C | 1 |
| Membrane | Depends on flow and purge | Depends, usually point-of-use |

Choose a PDP at least about 10 °C below the lowest temperature that the piping, valves, or tools will see, including outdoor sections and expansion cooling at exhausts [Inference: common guideline]. Condensation depends on the **temperature of the surface**, not on the humidity of the exhaust air. The relative humidity of line air after expansion to atmospheric pressure is:

$$RH_{exh} = \frac{p_{sat}(T_{dp})\,\dfrac{p_0}{p_{line}}}{p_{sat}(T)}$$

This is usually low, which is why exhaust air from a dried system feels dry, but the line itself can still condense water if it gets colder than the dew point.

#### Filters and Particle and Oil Classes

Indicative performance of filter grades in a treated system is below. Actual class depends on inlet conditions, flow, element age, and the manufacturer's tested data [Inference: vendor-specific, confirm with tested performance].

| Filter stage | Particle class | Oil class |
| --- | --- | --- |
| Water separator only | Not rated | Not rated (bulk liquid only) |
| General-purpose filter (5 to 40 µm) | About 4 to 6 | About 4 |
| Coalescing filter, standard | About 2 to 3 | About 2 to 3 |
| High-efficiency coalescing filter | About 1 to 2 | About 1 |
| Coalescing plus activated carbon | About 1 to 2 | About 1 including vapor |

#### Indicative Requirements by Application

[Inference: indicative ranges only. Use the component datasheet and the industry hygiene code for the real requirement.]

| Application | Particles | Water | Oil |
| --- | --- | --- | --- |
| General grippers, cylinders, and directional valves | 4-6 | 4-5, lower in cold areas | 4, or as the lubrication instruction requires |
| Precision grippers, fine-orifice valves, proportional regulators | 3-4 | 3-4 | 3 |
| Vacuum ejectors and pressure or vacuum sensors | 3-4 | 3-4 | 3 |
| Blow-off or exhaust onto painted, electronic, or optical parts | 2 | 3-4 | 1-2 |
| Product contact, food, pharma, cleanroom | 1-2 | 2-3 | 1 (or 0 by agreement) |

#### Selection Logic

```mermaid
flowchart TD
    A["Identify the most sensitive component and any exhaust or product exposure"] --> B{"Does air contact product or a cleanroom?"}
    B -- "Yes" --> C["Target ISO 8573-1 classes 1 to 2 for particles and oil and verify at point of use"]
    B -- "No" --> D{"Fine nozzles, precision valves, or ejectors?"}
    D -- "Yes" --> E["Fine particulate and coalescing filter at the point of use"]
    D -- "No" --> F["General filter-regulator per the datasheet"]
    C --> G{"Lowest temperature seen by piping and tools?"}
    E --> G
    F --> G
    G --> H["Select dryer with PDP at least 10 C below that temperature"]
    H --> I["Place filters after the dryer and add a coalescing filter before a desiccant dryer"]
    I --> J["Measure the class at the point of use and record a baseline"]
    J --> K["Monitor differential pressure and replace elements on schedule"]
```

### Filter Placement and Installation

A typical order along the air path is:

1. **Water separator and drain** after the aftercooler, to remove bulk liquid.
2. **Wet receiver**, where more liquid settles.
3. **Coalescing pre-filter** ahead of a desiccant dryer, so oil does not coat the desiccant. This is not needed ahead of a refrigerant dryer in all designs, so follow the dryer manufacturer's instruction.
4. **Dryer**, which sets the water class.
5. **Particulate after-filter** behind a desiccant dryer, to catch desiccant dust.
6. **Coalescing and optional carbon filters** at the point of use for oil-sensitive end effectors.
7. **Filter-regulator** at the tool, with a bowl drain.

Installation practice:

- Respect the flow direction marked on the housing, and mount vertically with space to remove the bowl or element.
- Fit isolation valves and, for critical filters, a bypass so elements can be changed without stopping the line, with bypass use controlled so unfiltered air does not reach the tool.
- Use automatic drains that do not blow compressed air, and route condensate to an oil-water separator.
- Size each filter for the peak flow at the operating pressure, not the average flow.
- Install filters close to the tool for the final class, because piping downstream of a central filter can add rust and scale.

### Measurement and Verification

| Contaminant | Typical method | Notes |
| --- | --- | --- |
| Particles (count) | Laser particle counter with isokinetic sampling and a diluter | Per ISO 8573-4. Sampling conditions strongly affect results |
| Particles (mass) | Filter membrane weighing | Per ISO 8573-8 |
| Water vapor | Dew-point sensor or hygrometer | Per ISO 8573-3. Sensor mounted at line pressure or sampled with correction |
| Liquid water | Collection or membrane method | Per ISO 8573-9 |
| Oil aerosol and liquid | Collection on a membrane or filter with analysis | Per ISO 8573-2 |
| Oil vapor and solvents | Adsorbent tubes with analysis | Per ISO 8573-5 |
| Microorganisms | Impaction sampling onto culture media | Per ISO 8573-7 |

Practical notes:

- Sample at the stated point of use with clean sampling lines and proper pressure reduction so the measurement does not change the contaminant.
- Take an agreed number of readings and use the mean, and record the operating conditions, the measurement method, and the date.
- Continuous sensors such as dew-point transmitters are common for water. Particle and oil monitoring is usually periodic.
- Keep the baseline so deterioration, such as a failing dryer or saturated carbon bed, is detected early.

### Worked Example

The script classifies measured data at three points of a supply line against the ISO 8573-1:2010 limits, checks them against a requirement of `[2:4:2]`, computes the relative humidity of expanded exhaust for a +3 °C PDP, derates a filter's flow rating for a lower operating pressure, calculates the oil removal efficiency needed to reach class 1, and estimates the energy cost of filter pressure drop. The measured values are illustrative.

**Example**

```python
import math

P_ATM_KPA = 101.325

# ISO 8573-1:2010 limits (particles per m3 in three size bins; None = not specified)
PARTICLE_LIMITS = {
    1: (20_000, 400, 10),
    2: (400_000, 6_000, 100),
    3: (None, 90_000, 1_000),
    4: (None, None, 10_000),
    5: (None, None, 100_000),
}
PDP_LIMITS_C = {1: -70.0, 2: -40.0, 3: -20.0, 4: 3.0, 5: 7.0, 6: 10.0}
OIL_LIMITS_MG_M3 = {1: 0.01, 2: 0.1, 3: 1.0, 4: 5.0}
X = 99  # sentinel for "worse than the highest defined class"


def particle_class(counts):
    for cls in range(1, 6):
        limits = PARTICLE_LIMITS[cls]
        if all(lim is None or n <= lim for n, lim in zip(counts, limits)):
            return cls
    return X


def water_class(pdp_c):
    for cls, lim in PDP_LIMITS_C.items():
        if pdp_c <= lim:
            return cls
    return X


def oil_class(total_oil_mg_m3):
    for cls, lim in OIL_LIMITS_MG_M3.items():
        if total_oil_mg_m3 <= lim:
            return cls
    return X


def fmt(c):
    return "X" if c == X else str(c)


def designation(p, w, o):
    return f"[{fmt(p)}:{fmt(w)}:{fmt(o)}]"


def meets(measured, required):
    return all(m <= r for m, r in zip(measured, required))


def magnus_psat_kpa(t_c):
    return 0.61094 * math.exp(17.625 * t_c / (t_c + 243.04))


def rh_after_expansion(pdp_c, p_line_gauge_bar, t_c):
    p_line_kpa = P_ATM_KPA + p_line_gauge_bar * 100.0
    pv_atm = magnus_psat_kpa(pdp_c) * P_ATM_KPA / p_line_kpa
    return pv_atm / magnus_psat_kpa(t_c)


def filter_capacity_fad_lps(rated_fad_lps, rated_p_gauge_bar, op_p_gauge_bar):
    return rated_fad_lps * (op_p_gauge_bar * 100 + P_ATM_KPA) / (rated_p_gauge_bar * 100 + P_ATM_KPA)


def required_efficiency(c_in, c_target):
    return 1.0 - c_target / c_in


def beta_to_efficiency(beta):
    return 1.0 - 1.0 / beta


points = [
    ("Compressor outlet",         (2_500_000, 300_000, 80_000), 35.0, 2.5),
    ("After dryer + coalescing",  (350_000, 5_000, 80),         3.0,  0.08),
    ("Point of use, ejector inlet", (12_000, 250, 6),           -42.0, 0.008),
]
required = (2, 4, 2)
print(f"Requirement {designation(*required)}")
for name, counts, pdp, oil in points:
    m = (particle_class(counts), water_class(pdp), oil_class(oil))
    status = "PASS" if meets(m, required) else "FAIL"
    print(f"{name:<28} {designation(*m):<10} {status}")

rh = rh_after_expansion(3.0, 7.0, 20.0)
print(f"RH of expanded exhaust at 20 C for PDP +3 C at 7 bar(g): {rh*100:.1f} %")

cap = filter_capacity_fad_lps(100.0, 7.0, 6.0)
print(f"Filter capacity at 6 bar(g): {cap:.1f} l/s FAD (rated 100.0 at 7 bar(g))")
print(f"Loading at 70 l/s demand   : {70.0 / cap * 100:.0f} %")

eff = required_efficiency(3.0, 0.01)
print(f"Single-stage oil efficiency needed, 3.0 -> 0.01 mg/m3: {eff*100:.2f} %")
stage1 = 0.99
c_mid = 3.0 * (1 - stage1)
eff2 = required_efficiency(c_mid, 0.01)
print(f"After 99 % stage: {c_mid:.2f} mg/m3, second stage needs {eff2*100:.1f} %")
print(f"Beta 1000 corresponds to {beta_to_efficiency(1000)*100:.1f} % efficiency")

dp_total_bar = 0.5
penalty = dp_total_bar * 0.07
print(f"Filter drop {dp_total_bar:.1f} bar -> about {penalty*100:.1f} % extra compressor power")
print(f"On a 22 kW compressor: {22.0 * penalty:.2f} kW")
```

**Output**

```text
Requirement [2:4:2]
Compressor outlet            [5:X:4]    FAIL
After dryer + coalescing     [2:4:2]    PASS
Point of use, ejector inlet  [1:2:1]    PASS
RH of expanded exhaust at 20 C for PDP +3 C at 7 bar(g): 4.1 %
Filter capacity at 6 bar(g): 87.5 l/s FAD (rated 100.0 at 7 bar(g))
Loading at 70 l/s demand   : 80 %
Single-stage oil efficiency needed, 3.0 -> 0.01 mg/m3: 99.67 %
After 99 % stage: 0.03 mg/m3, second stage needs 66.7 %
Beta 1000 corresponds to 99.9 % efficiency
Filter drop 0.5 bar -> about 3.5 % extra compressor power
On a 22 kW compressor: 0.77 kW
```

**Interpretation**

- The compressor outlet air is class 5 for particles and class 4 for oil. Its water class is X because a +35 °C PDP is above the +10 °C limit for vapor classes, and any liquid water present would be rated separately in the liquid water classes 7 to 9.
- After a refrigerant dryer and a coalescing filter, the air already matches `[2:4:2]`. The point-of-use air, after deeper drying and fine filtration, reaches `[1:2:1]`, which is cleaner than the requirement.
- Expanded exhaust from a +3 °C PDP supply is very dry (about 4% relative humidity at 20 °C). Condensation risk therefore sits in cold pipe sections or valves, not in the exhaust stream.
- Reducing the operating pressure from 7 to 6 bar(g) cuts the filter's free-air capacity to about 87.5 l/s, so a 70 l/s demand loads it to 80%. Loading that high leaves little margin for a rising pressure drop.
- Going from 3.0 mg/m³ oil to the class 1 limit needs 99.67% overall removal. Splitting it across two stages makes the second stage's job much easier, which illustrates why staged filtration is common.
- A 0.5 bar filter drop costs about 3.5% in compressor energy by the rule of thumb. This is an indicative value, so measure actual power where it matters.

### Maintenance and Monitoring

- Replace elements by differential-pressure indicator, by the manufacturer's time or hour limit, or both, whichever comes first. A common alarm threshold is a few tenths of a bar above the clean drop, but follow the vendor figure [Inference: thresholds vary by product].
- Check automatic drains regularly. A stuck-closed drain floods a coalescing filter, and a stuck-open drain wastes compressed air.
- Replace activated carbon elements on schedule, since saturated carbon stops adsorbing and can release vapor, so a pressure-drop indicator does not detect it.
- Log dew point, pressure drop, and periodic class measurements, and compare with the baseline.
- After any contamination event, such as a compressor oil carry-over or dryer failure, inspect and replace downstream elements, and check the end effectors' seals and valves.
- Disposal: used elements and condensate may be classed as oily waste under local rules.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Water in filter bowls or at tools | Dryer failure, drain failure, dew point too high for ambient | Check dryer outlet PDP, drains, and coldest pipe temperature |
| Oil film in lines or on parts | Compressor carry-over, failed or flooded coalescing filter, saturated carbon | Inspect coalescing element, check upstream separator, sample oil content |
| Ejector loses vacuum or slows | Clogged nozzle or silencer, particle load, pressure outside the optimum | Clean or replace, add fine filtration at the ejector, check pressure |
| Valves or grippers stick | Oil or water contamination, lubrication change, dirt | Check filter class, drains, and whether lubrication was added or withdrawn |
| High pressure drop across a filter | Loaded or wet element, undersized filter, wrong flow correction | Check element condition, flow versus rated capacity at actual pressure |
| Rust in distribution | Corroding pipe, wet air | Fit separator and dryer, flush, consider corrosion-resistant pipe |
| Frosting at exhausts | Humid air and strong expansion cooling | Lower the PDP and review exhaust design |

### Safety

- Depressurize and lock out the supply before removing a bowl or element, and verify zero pressure on a gauge.
- Fit bowl guards, and replace cracked or crazed bowls. A failing polymer bowl can burst.
- Use hose restraints and route exhaust away from operators.
- Compressed air is not breathing air. Breathing-air quality requires its own classification, filtration, and monitoring, and is outside industrial pneumatic tool supply.
- Handle used carbon and oily elements as waste according to local regulation.

### Practical Guidelines

- Start from the most sensitive component's datasheet and any product or hygiene requirement, and express the specification as an ISO 8573-1 class designation with edition, point of measurement, and method.
- Treat centrally to a reasonable class and add point-of-use filtration for sensitive tools. This avoids over-treating the whole plant.
- Match each filter to a contaminant: separators for liquid, particulate filters for dust, coalescing filters for aerosols, carbon for vapor, and dryers for vapor water.
- Protect each stage from the one before it, for example a coalescing filter ahead of a desiccant dryer and a coalescing filter ahead of a carbon filter.
- Size filters for peak flow at actual operating pressure, with margin for element loading.
- Keep pressure drop and energy in the specification, and review them with each element change.
- Verify with measurements at the point of use, record the baseline, and repeat after changes or incidents.

### Common Mistakes

- Specifying "ISO 8573-1 class 2" without saying which contaminant, edition, or measurement point.
- Treating a water separator as a dryer, or a refrigerant dryer as equivalent to a desiccant dryer.
- Installing a carbon filter without a coalescing filter upstream, so liquid oil saturates the carbon.
- Using a filter at a lower pressure than its rating without derating capacity.
- Ignoring drains, so filters flood or waste air.
- Selecting a PDP that is too close to the minimum ambient or pipe temperature.
- Letting unfiltered air reach the tool through an uncontrolled bypass during element changes.
- Mixing lubricated and non-lubricated air on the same end-effector circuit.
- Assuming "oil-free compressor" means class 1 oil at the tool without measuring.
- Comparing vendor efficiency numbers that were measured with different methods.

**Conclusion**

ISO 8573-1 gives a common way to specify compressed air quality through three class numbers for particles, water, and oil. Filtration and drying are how those classes are reached: separators and dryers control water, particulate filters handle dust, coalescing and carbon filters handle oil, and each stage protects the next. For pneumatic end effectors the right target comes from the most sensitive component and from whether the exhaust touches the product. Reliable results require a stated point of measurement, correct sizing, a pressure drop that is monitored for both performance and energy, and periodic verification of the air actually delivered to the tool.

**Related Topics**

- Compressed air generation, aftercooling, and drying
- Pressure dew point, ambient temperature margin, and condensation control
- Filter-regulator sizing and ISO 6358 flow characterization
- Vacuum ejector supply conditions and nozzle protection
- Lubricated versus non-lubricated pneumatic components
- ISO 12500 filter test methods and ISO 7183 dryer specifications
- Compressed air sampling, particle counting, and oil measurement
- Hygiene codes and clean-air requirements for food, pharma, and cleanroom handling
- Condensate treatment and disposal
- Energy cost of pressure drop in compressed air systems
- Pneumatic exhaust treatment, silencing, and clean exhaust design