## Cup Materials Including NBR, Silicone, Polyurethane, and FKM


### Overview

The elastomer of a vacuum cup determines how well it seals, how long it lasts, what it can touch, and what environment it survives. Four material families cover most industrial vacuum cups:

- **NBR (nitrile butadiene rubber)**: the economical general-purpose choice, with good oil resistance.
- **Silicone (VMQ, vinyl methyl silicone)**: soft, high-friction, wide temperature range, and widely available in food-grade and non-marking forms.
- **Polyurethane (PU, designated AU or EU under ISO 1629)**: very high abrasion and tear resistance, suited to rough surfaces and high cycle counts.
- **FKM (fluoroelastomer)**: heat, oil, fuel, and chemical resistance, at higher cost.

Cup geometry (flat, bellows, oval, double-lip) and the vacuum generator also affect performance, but material selection is often the deciding factor for service life, product marking, contamination risk, and regulatory compliance.

**Key Points**

- No single elastomer is best in all categories. Selection is a trade-off among temperature, chemical exposure, wear, surface sensitivity, friction, and cost.
- Hardness (Shore A) governs the balance between sealing conformity and dimensional stability.
- Silicone, plasticizer-bearing compounds, and carbon-black fillers can contaminate or mark workpieces. Silicone is a particular concern in paint shops.
- Published values are typical. Compound formulation, cure system, and manufacturer vary widely, so always confirm against the specific datasheet and validate on the real workpiece.

### Elastomer Fundamentals for Vacuum Cups

#### Material Designations

| Common name | ISO 1629 / ASTM D1418 code | Chemical basis |
| --- | --- | --- |
| Nitrile rubber | NBR | Copolymer of acrylonitrile and butadiene |
| Silicone | VMQ (also MQ, PVMQ) | Polysiloxane backbone |
| Polyurethane | AU (polyester), EU (polyether) | Urethane linkages, polyester or polyether soft segments |
| Fluoroelastomer | FKM | Fluorinated copolymers or terpolymers (for example vinylidene fluoride with hexafluoropropylene) |

#### Properties That Matter for Gripping

| Property | Why it matters for a vacuum cup |
| --- | --- |
| **Shore A hardness** | Softer lips conform to texture and wrinkles. Harder lips resist collapse and give better lateral stiffness. |
| **Friction coefficient** | Determines resistance to sliding under side loads and acceleration. |
| **Compression set** | Measures permanent deformation after sustained compression. High compression set flattens the lip and degrades the seal over time. |
| **Abrasion resistance** | Governs wear on rough, dirty, or sharp-edged workpieces and over high cycle counts. |
| **Tear and cut resistance** | Prevents lip damage on edges, burrs, and sharp features. |
| **Temperature range** | Sets the safe operating window. Cold stiffens the cup and heat accelerates aging and compression set. |
| **Chemical and fluid resistance** | Oils, coolants, solvents, cleaners, and steam can swell, harden, or degrade the elastomer. |
| **Marking and residue** | Pigments, plasticizers, and migrating oils can mark or contaminate the workpiece. |
| **Electrical behavior** | Standard cups are insulating. Conductive grades are needed for ESD-sensitive products. |
| **Compliance and certification** | Food, pharmaceutical, cleanroom, and automotive paint-shop requirements restrict allowable materials. |

#### Mathematical Relationships

The theoretical normal holding force of a cup is the pressure differential multiplied by the effective sealed area:

$$F_N = \Delta P \cdot A_{eff}, \qquad A_{eff} = \eta \cdot \frac{\pi d^2}{4}$$

where $\Delta P$ is the pressure differential, $d$ is the nominal sealing diameter, and $\eta$ is an effective-area factor that depends on cup type and hardness. [Inference] Softer, more flexible cups tend to have lower $\eta$ because they deform under load.

When the load acts parallel to the cup face (side loading, acceleration in the plane of the workpiece), shear capacity is friction-limited:

$$F_{shear} \approx \mu \cdot F_N$$

where $\mu$ is the friction coefficient between cup lip and workpiece. The coefficient depends heavily on the surface pair, contamination, and the presence of oil or moisture. Material friction values must therefore come from testing or vendor data. For safety, the required capacity is:

$$\mu \cdot \Delta P \cdot A_{eff} \ge S \cdot m \cdot a_{\parallel}$$

where $S$ is a safety factor, $m$ is workpiece mass, and $a_{\parallel}$ is the peak acceleration along the face. For vertical lifting with a side-mounted cup, replace $a_{\parallel}$ with $(g + a)$.

**Compression set** (ISO 815-1 or ASTM D395 Method B) is calculated as:

$$CS = \frac{t_0 - t_i}{t_0 - t_n} \times 100\%$$

where $t_0$ is original thickness, $t_i$ is thickness after recovery, and $t_n$ is thickness under compression. Lower values indicate better recovery.

Thermal aging is often approximated by an Arrhenius-type temperature acceleration, giving a rule of thumb that aging rate roughly doubles for every 10 K increase:

$$L_2 \approx L_1 \cdot 2^{\frac{T_1 - T_2}{10}}$$

[Inference] This rule is a rough engineering approximation. The true activation energy is material- and degradation-mechanism-specific, so use it only for first-pass estimates.

For wear, an Archard-type relationship $V = k_w \, F_N \, s / H$ is sometimes used for sliding wear. For elastomers, abrasion is more commonly characterized by standardized volume loss (ISO 4649), and field wear depends strongly on contaminants and surface roughness.

### Hardness and Cup Behavior

Shore A hardness (ISO 48-4, ASTM D2240) measures resistance to indentation of a standard indenter. Within a given elastomer family it correlates with stiffness.

| Hardness level | Effect on cup behavior | Typical use |
| --- | --- | --- |
| Soft (about 30 to 45 Shore A) | Excellent conformity to texture, wrinkles, and slight curvature. Prone to collapse, lower lateral stiffness, higher wear. | Delicate films, bags, uneven or fine-textured surfaces |
| Medium (about 50 to 65 Shore A) | Balanced seal and stability | General-purpose handling of rigid, smooth parts |
| Hard (about 70 to 90 Shore A) | High stability, low deformation, strong wear resistance, poorer conformity to uneven surfaces | Rough, heavy, abrasive workpieces and precise positioning |

Hardness classes are approximate and compound-dependent. Hardness also changes with temperature, since cold stiffens the elastomer and heat softens it.

### Material Profiles

#### NBR (Nitrile Rubber)

**Composition and variants**

NBR is a copolymer of acrylonitrile (ACN) and butadiene. Higher ACN content (commonly in the range of roughly 18 to 50 percent) improves oil and fuel resistance and hardness but reduces low-temperature flexibility. Compounds are typically carbon-black reinforced, which makes black NBR cups common. Non-marking grades (often light-colored, with different filler and plasticizer systems) are available. Hydrogenated NBR (HNBR) offers improved heat, ozone, and wear resistance at higher cost.

**Strengths**

- Low cost and wide availability across cup sizes and shapes.
- Good resistance to mineral oils, greases, many hydraulic fluids, and aliphatic hydrocarbons.
- Good mechanical strength and moderate abrasion resistance.
- Good sealing on oily and dry sheet metal.

**Limitations**

- Poor ozone, UV, and weathering resistance. Surface cracking can occur with prolonged outdoor exposure or storage near ozone sources.
- Typical continuous temperature limit around 100 °C, with some compounds slightly higher.
- Standard black grades can leave marks on light-colored or painted surfaces.
- Limited resistance to ketones, esters, strong acids, and aromatic or chlorinated solvents.

**Typical applications**

Sheet metal pressing lines, cardboard and carton handling, wood and panel handling, general pick-and-place, and oily stamped parts.

#### Silicone (VMQ)

**Composition and variants**

Silicone elastomers have a polysiloxane backbone (alternating silicon and oxygen atoms with organic side groups). Cups are typically made from high-temperature-vulcanized (HTV) or liquid silicone rubber (LSR). Platinum-cured, post-cured grades have lower extractables and volatiles and are preferred for food, pharmaceutical, and medical environments. Translucent, white, or color-coded versions are available, and fluorosilicone (FVMQ) improves fuel resistance.

**Strengths**

- Very wide temperature range, commonly about -50 °C up to about 200 °C, with special grades extending further.
- Soft and compliant, producing high friction on smooth surfaces and excellent sealing on films and delicate parts.
- Excellent ozone, UV, and weathering resistance.
- Low compression set at elevated temperature.
- Widely available in food-contact and non-marking grades.

**Limitations**

- Low tear strength and poor abrasion resistance, so lifetime on rough surfaces is short.
- Poor resistance to mineral oils, fuels, and many non-polar solvents, which cause swelling.
- Can transfer low-molecular-weight siloxanes (silicone oil) to workpieces, causing paint-wetting defects, poor adhesion, or print and bonding problems.
- High friction and surface tackiness can slow release of very light parts. Blow-off helps.
- Steam and hot water are generally tolerated, but sustained hot steam in confined conditions can cause hydrolytic degradation. [Inference] Lifetime in sterilization cycles depends on grade and cycle conditions, so verify with the supplier.

**Typical applications**

Food and beverage packaging, pharmaceutical and medical handling, hot parts (for example, freshly molded plastics and heated glass), glass and polished surfaces, thin films and bags, and electronics assembly (conductive grades).

#### Polyurethane (PU)

**Composition and variants**

Polyurethane cups are made from cast PU, thermoplastic PU (TPU), or millable PU. Two main families exist:

- **Polyester-based (AU)**: higher mechanical strength and oil resistance, poorer hydrolysis resistance.
- **Polyether-based (EU)**: better hydrolysis and microbial resistance and better low-temperature behavior, somewhat lower mechanical strength.

PU is commonly harder than other cup materials (often in the 60 to 90 Shore A range), with non-marking and antistatic versions available.

**Strengths**

- Outstanding abrasion, tear, and cut resistance, giving the longest wear life on rough, abrasive, or sharp-edged surfaces.
- High mechanical strength and load capacity.
- Good resistance to oils, greases, and many hydraulic fluids.
- Good ozone resistance.

**Limitations**

- Limited temperature range, typically about -20 °C to 80 or 90 °C.
- Susceptible to hydrolysis in hot, humid environments, especially polyester types, leading to softening and tackiness.
- Higher compression set than silicone, so permanent deformation can develop under sustained compression and heat.
- Attacked or swollen by ketones, esters, chlorinated solvents, and strong acids and bases.
- Less conformable than soft silicone or NBR, which reduces performance on very uneven surfaces.

**Typical applications**

Rough castings, raw and rough wood, corrugated and heavy cartons, concrete or masonry elements, high-cycle palletizing, and abrasive or contaminated environments.

#### FKM (Fluoroelastomer)

**Composition and variants**

FKM compounds are based on fluorinated polymers with high fluorine content (commonly in the range of roughly 65 to 70 percent). ASTM D1418 groups FKM into types according to monomer composition (for example, Types 1, 2, and 3). Grade selection affects chemical resistance, low-temperature performance, and cost. Standard grades are limited at low temperature, while low-temperature grades extend the range at some cost to other properties.

**Strengths**

- Excellent resistance to heat, with continuous service commonly up to about 200 °C and intermittent exposure higher.
- Excellent resistance to mineral oils, fuels, aromatic and aliphatic hydrocarbons, many chlorinated solvents, and many acids.
- Good ozone and weathering resistance.
- Low gas permeability and good compression set at high temperature.

**Limitations**

- Highest cost of the four.
- Poor resistance to ketones (such as acetone and MEK), low-molecular-weight esters, amines, and strong alkaline solutions. Some grades handle these better, so check the grade.
- Limited resistance to hot water and steam in many standard grades.
- Poor low-temperature flexibility in standard grades (often around -20 °C).
- Moderate abrasion resistance, below that of polyurethane.

**Typical applications**

Hot oily parts (for example, press-hardened or forged components), fuel and solvent-laden environments, chemically aggressive cleaning or coating processes, and high-temperature handling where silicone would swell.

### Typical Temperature Ranges

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 295" width="720" height="295" role="img" aria-labelledby="tempTitle">
<title id="tempTitle">Typical Continuous Service Temperature Ranges (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" fill="currentColor">Typical Continuous Service Temperature Ranges (svg_diagram)</text>

<line x1="250" y1="40" x2="250" y2="225" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" opacity="0.5" />

<text x="130" y="69" text-anchor="end" font-size="13" font-family="sans-serif" fill="currentColor">NBR</text>
<text x="130" y="114" text-anchor="end" font-size="13" font-family="sans-serif" fill="currentColor">Silicone</text>
<text x="130" y="159" text-anchor="end" font-size="13" font-family="sans-serif" fill="currentColor">Polyurethane</text>
<text x="130" y="204" text-anchor="end" font-size="13" font-family="sans-serif" fill="currentColor">FKM</text>

<rect x="195" y="50" width="238.3" height="26" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<rect x="158.3" y="95" width="458.4" height="26" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<rect x="213.3" y="140" width="183.4" height="26" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<rect x="213.3" y="185" width="403.4" height="26" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />

<text x="314" y="68" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">-30 to 100 °C</text>
<text x="387" y="113" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">-50 to 200 °C</text>
<text x="305" y="158" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">-20 to 80 °C</text>
<text x="415" y="203" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">-20 to 200 °C</text>

<line x1="140" y1="225" x2="690" y2="225" stroke="currentColor" stroke-width="2" />
<line x1="158.3" y1="225" x2="158.3" y2="231" stroke="currentColor" stroke-width="2" />
<line x1="250" y1="225" x2="250" y2="231" stroke="currentColor" stroke-width="2" />
<line x1="341.7" y1="225" x2="341.7" y2="231" stroke="currentColor" stroke-width="2" />
<line x1="433.3" y1="225" x2="433.3" y2="231" stroke="currentColor" stroke-width="2" />
<line x1="525" y1="225" x2="525" y2="231" stroke="currentColor" stroke-width="2" />
<line x1="616.7" y1="225" x2="616.7" y2="231" stroke="currentColor" stroke-width="2" />
<text x="158.3" y="246" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">-50</text>
<text x="250" y="246" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">0</text>
<text x="341.7" y="246" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">50</text>
<text x="433.3" y="246" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">100</text>
<text x="525" y="246" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">150</text>
<text x="616.7" y="246" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">200</text>
<text x="415" y="265" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Temperature (°C)</text>
<text x="415" y="284" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Typical values only. Actual limits depend on compound, fluid exposure, and load.</text>
</svg>

### Comparative Property Matrix

Ratings are general and indicative. Individual compounds vary.

| Property | NBR | Silicone | Polyurethane | FKM |
| --- | --- | --- | --- | --- |
| Typical hardness (Shore A) | about 50 to 70 | about 30 to 60 | about 60 to 90 | about 60 to 80 |
| Typical continuous temperature | about -30 to 100 °C | about -50 to 200 °C | about -20 to 80 °C | about -20 to 200 °C |
| Mineral oil and fuel resistance | Good to excellent | Poor | Good to excellent | Excellent |
| Ozone, UV, weathering | Poor | Excellent | Good | Excellent |
| Hot water and steam | Fair | Good (grade and cycle dependent) | Poor (hydrolysis) | Fair (grade dependent) |
| Abrasion resistance | Good | Poor | Excellent | Fair to good |
| Tear and cut resistance | Fair to good | Poor | Excellent | Fair |
| Compression set | Good | Good to excellent (hot) | Fair | Good |
| Conformity to uneven surfaces | Good | Excellent | Fair | Fair to good |
| Friction on smooth surfaces | Good | High | Moderate | Moderate |
| Marking tendency (standard grade) | Moderate to high | Low, but may transfer silicone oil | Low to moderate | Low to moderate |
| Food-contact grades | Available | Widely available | Available | Limited |
| Relative cost | Low | Medium | Medium | High |

### Other Materials Occasionally Used

| Material | Notes |
| --- | --- |
| **EPDM** | Good weathering and hot-water resistance, but poor resistance to mineral oils. Often used for foam pads. |
| **HNBR** | NBR with improved heat, ozone, and wear resistance. Higher cost. |
| **Natural rubber (NR)** | High elasticity and friction, poor oil and ozone resistance. |
| **Chloroprene (CR)** | Moderate oil, ozone, and weather resistance. Occasionally used for sealing. |
| **Fluorosilicone (FVMQ)** | Silicone with improved fuel and oil resistance. High cost. |
| **Vinyl and PVC foams, cellular rubbers** | Foam pad materials for leak-tolerant gripping on porous or rough surfaces. |
| **Conductive and ESD-dissipative grades** | Carbon-filled variants of NBR, silicone, and PU. |

### Special Requirements

#### Non-Marking Grades

Marking is caused by pigments (especially carbon black), plasticizers, and mobile additives transferring to the workpiece. Non-marking grades use light fillers and stabilized formulations. Marking tests should reproduce the real conditions of temperature, contact time, pressure, and surface finish. [Inference] Marking behavior can change with ambient temperature and humidity, so a pass at room temperature does not guarantee a pass in a warm production environment.

#### Paint-Shop Compatibility (LABS-Free)

Automotive and other coating lines require handling materials free of paint-wetting impairment substances (often abbreviated LABS from the German term). Silicone and silicone-containing additives are the primary concern, since even trace transfer can cause craters ("fisheyes") in paint. Silicone cups are normally excluded from such areas. Silicone-free NBR, PU, or FKM cups with LABS-free certification are used. A common reference test method is VW PV 3.10.7, though requirements vary by customer, so confirm the applicable specification.

#### ESD-Safe and Conductive Cups

Carbon- or metal-filled elastomers lower surface and volume resistance so charge dissipates safely, which is important for PCBs, semiconductors, and displays. Specify the required resistance range according to the applicable ESD standard (for example, IEC 61340-5-1) and verify the supplier's measurement method. Conductive grades are often black and may mark light surfaces.

#### Food, Pharmaceutical, and Medical Use

Food-contact materials must comply with regional rules. Examples include FDA 21 CFR 177.2600 (rubber articles intended for repeated use) in the United States and Regulation (EC) 1935/2004 in the EU, along with national or BfR recommendations for elastomers. Silicone grades are widely available with such certifications. Requirements also commonly address migration limits, color-pigment safety, and cleanability. Verify current regulations and the supplier's declaration of conformity for the exact material and application.

#### Cleanroom and Low-Contamination Use

Cleanroom applications need low outgassing, low particle generation, and compatibility with cleaning agents. Specially cured and cleaned silicone or PU grades exist for cleanroom classes defined by ISO 14644-1. [Inference] Particle shedding rises as the cup wears, so cleanroom lines usually shorten replacement intervals.

#### Sterilization and Cleaning

Cleaning-in-place agents, hot water, steam, hydrogen peroxide, ethylene oxide, and gamma radiation each affect elastomers differently. Silicone is the most common choice for repeated thermal sterilization. PU is vulnerable to hot, humid conditions, and NBR is limited by temperature and ozone-generating methods. Validate the full cycle with the supplier.

#### Hot Workpieces

For continuous contact with parts above 100 °C, select silicone (no oil present) or FKM (oil or solvents present). Remember that the contact temperature at the lip can be well below the part temperature at short contact times, but it approaches it for sustained holds. [Inference] Intermittent contact allows higher part temperatures than continuous contact, but there is no universal rule, so measure the lip temperature in service.

### Application-to-Material Guide

| Application | Typical recommendation | Reason |
| --- | --- | --- |
| Stamped sheet metal with drawing oil | NBR or PU | Oil resistance, good seal, wear resistance |
| Rough castings, forgings, masonry | PU | Abrasion and cut resistance |
| Corrugated cartons, wood | PU or NBR (or foam pads for leaky surfaces) | Wear resistance and cost |
| Glass, polished, or painted surfaces | Non-marking silicone or non-marking NBR/PU | Low marking, high friction |
| Thin films and flexible bags | Soft silicone or soft NBR/PU | Conformity and low marking |
| Food and beverage packaging | Food-grade silicone, NBR, or PU | Regulatory compliance |
| Hot plastic parts (150 to 200 °C) | Silicone | Heat resistance |
| Hot oily parts | FKM | Heat and oil resistance |
| Fuel, solvent, or chemically aggressive environments | FKM (verify against ketones, amines) | Chemical resistance |
| Automotive paint shop | Silicone-free, LABS-free NBR, PU, or FKM | Avoid paint-wetting defects |
| PCBs and ESD-sensitive items | Conductive silicone, PU, or NBR | Controlled charge dissipation |
| Pharmaceutical and sterilized lines | Platinum-cured silicone | Cleanliness and sterilization tolerance |

### Test Standards for Elastomer Properties

| Property | Common standards |
| --- | --- |
| Hardness | ISO 48-4, ASTM D2240 |
| Tensile properties | ISO 37, ASTM D412 |
| Tear strength | ISO 34-1, ASTM D624 |
| Compression set | ISO 815-1, ASTM D395 |
| Abrasion | ISO 4649, DIN 53516 |
| Fluid (swelling) resistance | ISO 1817, ASTM D471 |
| Heat aging | ISO 188, ASTM D573 |
| Ozone resistance | ISO 1431-1, ASTM D1149 |
| Rubber nomenclature | ISO 1629, ASTM D1418 |

Standards editions and test conditions vary. Compare materials only when the same method and conditions were used.

### Material Selection Flow

```mermaid
flowchart TD
    A["Start: define workpiece and environment"] --> B{"Paint shop or silicone-sensitive process?"}
    B -- "Yes" --> C["Exclude silicone, require LABS-free grade"]
    B -- "No" --> D{"Continuous temperature above 100 C?"}
    C --> D
    D -- "Yes" --> E{"Oils, fuels, or solvents present?"}
    E -- "Yes" --> F["FKM, check for ketones and amines"]
    E -- "No" --> G["Silicone, or FKM if silicone is excluded"]
    D -- "No" --> H{"Hot water, steam, or sterilization?"}
    H -- "Yes" --> I["Silicone, food or pharma grade"]
    H -- "No" --> J{"Rough, abrasive, or very high cycle count?"}
    J -- "Yes" --> K["Polyurethane"]
    J -- "No" --> L{"Marking-sensitive or delicate surface?"}
    L -- "Yes" --> M["Non-marking silicone, NBR, or PU, soft grade"]
    L -- "No" --> N["General-purpose NBR"]
    F --> O["Validate: marking, wear, and fluid compatibility on real parts"]
    G --> O
    I --> O
    K --> O
    M --> O
    N --> O
```

### Worked Examples

**Example: Friction-limited side loading**

A 50 mm cup runs at 40 kPa differential with an effective-area factor of 0.8. The normal holding force is:

$$F_N = 40000 \times \frac{\pi (0.05)^2}{4} \times 0.8 \approx 62.8\ \text{N}$$

With an illustrative friction coefficient of 0.6 (NBR), the friction-limited shear capacity is about 37.7 N. A higher friction coefficient of 0.9 (soft silicone on a smooth surface) raises it to about 56.5 N. [Inference] These friction coefficients are illustrative assumptions only. Measured values on the real surface pair, including oil film or dust, can differ substantially.

**Example: Compression set**

A lip section has an original thickness of 6.0 mm, is compressed to 4.5 mm, and recovers to 5.7 mm:

$$CS = \frac{6.0 - 5.7}{6.0 - 4.5} \times 100\% = 20\%$$

A 20 percent compression set means one fifth of the applied deflection remains permanent. Cups with high compression set gradually lose lip preload and sealing performance.

**Example: Temperature life scaling**

If a cup lasts 2 million cycles at 60 °C, then at 80 °C:

$$L_2 \approx 2\times10^6 \cdot 2^{(60-80)/10} = 2\times10^6 \cdot 2^{-2} = 5\times10^5\ \text{cycles}$$

[Inference] This is a rule-of-thumb estimate, and actual life depends on the degradation mechanism, oxygen availability, fluid exposure, and cup design.

**Example: Material screening helper**

```python
import math
from dataclasses import dataclass


@dataclass(frozen=True)
class Elastomer:
    name: str
    t_min_c: float
    t_max_c: float
    oil_fuel: bool
    hot_water_steam: bool
    high_abrasion: bool
    silicone_free: bool


# Illustrative screening data only. Always confirm with manufacturer datasheets.
CANDIDATES = [
    Elastomer("NBR",          -30, 100, True,  False, False, True),
    Elastomer("Silicone",     -50, 200, False, True,  False, False),
    Elastomer("Polyurethane", -20,  80, True,  False, True,  True),
    Elastomer("FKM",          -20, 200, True,  False, False, True),
]


def screen(t_min, t_max, needs_oil=False, needs_hot_water=False,
           needs_abrasion=False, needs_silicone_free=False):
    """Return material names that satisfy all stated hard constraints."""
    result = []
    for m in CANDIDATES:
        if m.t_min_c > t_min or m.t_max_c < t_max:
            continue
        if needs_oil and not m.oil_fuel:
            continue
        if needs_hot_water and not m.hot_water_steam:
            continue
        if needs_abrasion and not m.high_abrasion:
            continue
        if needs_silicone_free and not m.silicone_free:
            continue
        result.append(m.name)
    return result


def shear_capacity(dp_pa, dia_m, mu, eff=0.8):
    """Friction-limited shear capacity of one cup in newtons."""
    return mu * dp_pa * math.pi * dia_m**2 / 4 * eff


print(screen(0, 60, needs_abrasion=True))
print(screen(0, 150))
print(screen(-10, 90, needs_oil=True, needs_silicone_free=True))

# Illustrative friction coefficients, not measured data
for name, mu in [("NBR", 0.6), ("Silicone", 0.9), ("Polyurethane", 0.7), ("FKM", 0.6)]:
    print(f"{name:13s} shear capacity: {shear_capacity(40_000, 0.050, mu):.1f} N")
```

**Output**



```
['Polyurethane']
['Silicone', 'FKM']
['NBR', 'FKM']
NBR           shear capacity: 37.7 N
Silicone      shear capacity: 56.5 N
Polyurethane  shear capacity: 44.0 N
FKM           shear capacity: 37.7 N
```

The screening helper only filters hard constraints. Final selection must also consider marking, regulatory status, cost, hardness, and validation on the actual workpiece.

### Lifecycle, Inspection, and Storage

- **Wear monitoring**: inspect the lip for rounding, cuts, flats, cracking, swelling, or tackiness. Replace cups on a schedule based on cycle count and observed vacuum-time degradation.
- **Vacuum-time trend**: a rising evacuation time or falling vacuum level at constant conditions is an early indicator of lip wear or contamination.
- **Cleaning**: use cleaning agents compatible with the elastomer. Isopropyl alcohol is common but can swell some compounds with prolonged contact, so verify with the supplier.
- **Storage**: keep cups in the dark, cool, and dry, away from ozone sources (electric motors, UV lamps), solvents, and deformation. Standards such as ISO 2230 give guidance on rubber storage and shelf life, but actual limits depend on the compound.
- **Batch traceability**: for food, pharmaceutical, and paint-shop applications, retain compound and batch certifications.
- **Material mixing**: do not mix cup materials arbitrarily within a gripper unless intended. Different friction and compliance can cause uneven load sharing.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Cracks on the cup surface | Ozone or UV on NBR, heat aging, wrong storage | Switch to silicone, FKM, or HNBR, or improve storage and replacement schedule |
| Swollen, soft, or sticky cup | Incompatible oil, fuel, or solvent | Review fluid exposure and change material (for example, silicone to NBR/FKM, PU to NBR/FKM) |
| PU cup turns soft and tacky | Hydrolysis in hot, humid conditions | Use polyether PU or change to silicone or NBR |
| Rapid lip wear | Abrasive surface, high cycle count, silicone or soft grade | Use PU or a harder grade |
| Marks on workpiece | Carbon black, plasticizers, or silicone transfer | Use a non-marking grade, test on the real surface, clean cups |
| Paint craters after handling | Silicone or paint-wetting substances | Use LABS-free, silicone-free cups |
| Lip flattens permanently | High compression set, overheating | Use a lower-compression-set material or reduce temperature or load |
| Part slips under side loads | Low friction pair, oily surface, soft cup collapse | Use a higher-friction compound, a harder lip, more cups, or lower acceleration |
| Part sticks after release | High silicone tackiness, static, residual vacuum | Add blow-off, use an antistatic grade, or change material |
| Cup stiff and loses sealing in cold | Operating near or below the glass transition range | Use a low-temperature grade or silicone |
| ESD events | Insulating cup material | Use conductive or dissipative grade and check grounding |

### Alternatives and Complementary Approaches

When no elastomer meets all requirements, consider:

- Surface treatments or coatings that change friction or reduce marking. Verify durability.
- Cellular foam pads for porous or rough surfaces, trading higher flow demand for leakage tolerance.
- Non-contact methods (Bernoulli) for contamination-sensitive or very delicate parts.
- Replacing cups on a shorter service cycle when material compromises are unavoidable.

**Conclusion**

NBR, silicone, polyurethane, and FKM occupy distinct niches. NBR is the economical general-purpose and oil-resistant option. Silicone is the choice for heat, soft sealing, and hygienic or non-marking applications but wears quickly and can contaminate. Polyurethane gives the best wear and tear resistance on rough surfaces within a limited temperature and humidity envelope. FKM handles heat combined with oils, fuels, and many chemicals at a premium price. Reliable selection starts from the workpiece surface, process environment, and regulatory requirements, then uses datasheets and trials with the actual parts to confirm marking, wear, and chemical compatibility.

**Related Topics**

- Shore A hardness and its effect on cup stiffness and sealing
- Friction and slip behavior of vacuum cups on oily, wet, and dry surfaces
- Vacuum cup geometries: flat, bellows, oval, and double-lip
- Foam gripper pads and cellular materials
- ESD-safe and cleanroom gripper design
- Food-grade and hygienic end-effector design
- Paint-shop compatibility and silicone contamination control
- Cup wear monitoring and predictive maintenance
- Vacuum generators and sizing for leaky surfaces