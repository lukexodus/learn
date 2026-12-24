## Nonmarking and Conductive Cup Options

### Overview

Standard black elastomer vacuum cups can leave visible marks on finished surfaces, and standard insulating elastomers can accumulate and discharge static electricity near sensitive electronics. Two specialty cup families address these problems:

- **Nonmarking cups**: formulated to avoid leaving residue, discoloration, or visible marks on the workpiece. They are typically light-colored (grey, white, translucent, blue) and use filler and additive systems that minimize transfer.
- **Conductive and dissipative cups**: formulated with conductive fillers, most commonly carbon black, carbon fiber, carbon nanotubes, or metal particles, so that electrical charge flows from the workpiece to ground in a controlled way rather than accumulating.

The two requirements are often in tension. Conductive grades usually depend on carbon-based fillers that are black and can themselves mark light surfaces. A few applications need both properties, which requires careful supplier consultation and testing.

**Key Points**

- Marking is a transfer phenomenon. It is caused by carbon black, pigments, plasticizers, mold-release agents, processing oils, and low-molecular-weight additives migrating from the cup to the workpiece, or by mechanical scuffing.
- Nonmarking does not mean contamination-free. A nonmarking cup may still leave invisible residues that affect painting, bonding, printing, or cleanroom requirements.
- Conductive cup performance depends on the entire electrical path: workpiece, cup, fitting, tube, manifold, tool flange, robot, and ground. A conductive cup on an ungrounded gripper does not dissipate charge.
- Resistance values vary with humidity, temperature, wear, contamination, and compression. Specify and verify under realistic conditions.
- Published properties are typical values. Always confirm against the manufacturer datasheet and validate on the real workpiece.

### Marking Mechanisms

| Mechanism | Description | Typical visible result |
| --- | --- | --- |
| **Filler transfer** | Carbon black particles rub off the elastomer surface | Grey or black smudges on light, glossy, or painted surfaces |
| **Plasticizer and oil migration** | Mobile low-molecular-weight components diffuse out and deposit on the surface | Oily rings or halos, sometimes delayed |
| **Chemical interaction** | Additives react with or soften the workpiece coating or plastic | Staining, discoloration, tacky or dulled patches |
| **Mechanical scuffing** | Lip slides, scratches, or burnishes the surface | Scratches, polish marks, glossy or matte patches |
| **Pressure imprint** | Lip deforms a soft or thin surface under vacuum | Ring-shaped dents or witness marks |
| **Contamination pickup** | Dirty cup lips transfer dust or particles | Dirt rings and random specks |
| **Vulcanization byproducts** | Residual curing agents or peroxide byproducts bloom to the surface | Fine whitish or oily bloom on the cup, then transferred to the part |

[Inference] Marking tends to increase with higher temperature, longer dwell time, higher contact pressure, and higher humidity, since each accelerates migration or deformation. The magnitude varies with compound and surface, so measure rather than assume.

### Nonmarking Cup Options

#### Material Families

| Material | Nonmarking availability | Strengths | Limitations |
| --- | --- | --- | --- |
| **Nonmarking NBR** | Common (light grey, blue, or white grades) | Economical, oil-resistant, good general sealing | Poor ozone and UV resistance, limited temperature range. Some grades can still leave faint residue |
| **Silicone (VMQ)** | Widely available (translucent, white, or colored) | Soft, high friction, wide temperature range, many food and pharma grades | Can transfer silicone oil, which is a serious problem in paint shops. Poor abrasion resistance |
| **Polyurethane (PU)** | Available (light colored, antistatic or nonmarking) | High wear resistance, cut resistance, long life | Limited temperature range, hydrolysis in hot humid conditions |
| **FKM** | Available in light grades, less common | Heat and chemical resistance | High cost, limited marking-free options |
| **Thermoplastic elastomers (TPE, TPU)** | Available in some cup designs | Clean surface, recyclable, good processing | Compression set and temperature limits vary |
| **Specialty polymers and coatings** | Surface-coated or treated cups | Can reduce surface tack and transfer | Coating durability varies, verify life |

**Silicone-free grades** and **LABS-free grades** are separate requirements from nonmarking. A silicone cup may look clean and still contaminate a paint line. Conversely, a silicone-free black NBR cup may be paint-shop compatible but mark a white plastic cover.

#### Design Features That Reduce Marking

- **Light-colored or colorless compounds** that avoid carbon-black filler.
- **Post-cure (tempering)** that drives off volatile and mobile components before use, which lowers migration.
- **Surface finishing** such as polishing, plasma treatment, or washing that removes mold-release residue.
- **Soft, wide, thin-lip geometry** that reduces contact pressure and shear on delicate surfaces.
- **Low vacuum levels** that reduce imprint depth. A pressure regulator or vacuum-level setpoint helps for sensitive surfaces.
- **Foam or sponge pads** that distribute load over a large area, with the caveat that open-cell foam can absorb and release contaminants.
- **Stainless-steel or plastic support plates with a compliant covering** to spread vacuum load on thin panels.

#### Estimating Imprint Risk

Contact pressure under the lip is related to the force and contact area. For a cup with holding force $F_N$ and lip contact area $A_{lip}$, the average lip contact pressure is:

$$p_{lip} = \frac{F_N}{A_{lip}}$$

Widening the lip, softening the compound, or reducing the vacuum level lowers $p_{lip}$. [Inference] For soft coatings, polished surfaces, and thin sheet, the imprint risk scales with $p_{lip}$ and dwell time, but no universal threshold exists. Run contact trials with the real part, temperature, and dwell time.

#### Handling Sensitive Surface Types

| Surface | Typical nonmarking approach |
| --- | --- |
| High-gloss paint or lacquer | Light nonmarking NBR, PU, or silicone (only if no paint-wetting risk), soft wide-lip cups, low vacuum |
| Polished stainless steel and aluminum | Nonmarking NBR or PU, clean lips, avoid dirty cups |
| Glass, mirrors, and display panels | Nonmarking silicone or NBR, perhaps with soft foam or specialty pads |
| Anodized or coated metal | Nonmarking NBR or PU, check chemical compatibility with the coating |
| Soft plastics (ABS, PC, PMMA) | Verify plasticizer and solvent compatibility to avoid stress cracking or staining |
| Wood veneer, laminate, and furniture panels | Nonmarking NBR or PU, foam pads for porous surfaces |
| Painted automotive body panels | Silicone-free, LABS-free nonmarking cups, validated against the OEM specification |
| Food packaging film and cartons | Food-grade nonmarking grades, check migration compliance |
| Cosmetic and consumer-product housings | Nonmarking silicone or NBR, trial for delayed marking |

### Conductive and Dissipative Cup Options

#### Why Electrical Behavior Matters

Insulating elastomers can generate static charge through contact and separation (triboelectric charging). The charge generated at the cup interface can:

- Damage electrostatic-discharge-sensitive devices such as semiconductors, PCBs, sensors, and displays.
- Attract dust and particles, which contaminates cleanroom and optical surfaces.
- Cause thin films, foils, and light parts to cling to the cup and delay release.
- Ignite flammable atmospheres in hazardous areas (ATEX or hazardous-location installations).
- Disturb electronics or sensors near the gripper through discharge events.

#### Electrical Terminology

| Term | Meaning |
| --- | --- |
| **Conductive** | Low-resistance path, charge flows to ground quickly (commonly resistance below about $10^4\ \Omega$ in ESD classifications) |
| **Static dissipative** | Controlled moderate resistance, charge bleeds off in a controlled manner (commonly $10^4$ to $10^{11}\ \Omega$) |
| **Insulative** | High resistance, charge accumulates (above about $10^{11}\ \Omega$) |
| **Surface resistance** $R_s$ | Resistance measured between electrodes on the surface |
| **Volume resistance** $R_v$ | Resistance measured through the thickness of the material |
| **Resistance to ground** $R_g$ | Resistance measured from the product surface to a grounding point |

Exact class boundaries depend on the standard in use (for example, ANSI/ESD S20.20, IEC 61340-5-1, ANSI/ESD STM11.11, ANSI/ESD STM11.12, IEC 61340-2-3, IEC 60079-32-1 for hazardous areas). Confirm thresholds with the applicable standard and the customer requirement.

#### Basic Electrical Relationships

Volume resistivity relates resistance to geometry:

$$R_v = \rho_v \frac{t}{A}$$

where $\rho_v$ is volume resistivity ($\Omega\cdot\text{m}$), $t$ is the conductive path length, and $A$ is the cross-sectional area.

The charge decay of an isolated charged body to ground through a dissipative path follows an exponential law:

$$V(t) = V_0 \, e^{-t/(R \cdot C)}$$

where $V_0$ is the initial voltage, $R$ is the resistance to ground, and $C$ is the capacitance of the charged body. The decay time constant is $\tau = RC$. A smaller $R$ gives faster charge decay, while a too-small $R$ in a system with a very high voltage source can allow a rapid, high-current discharge. This is why many ESD programs specify a dissipative band rather than the lowest possible resistance for sensitive components.

**Example:** For a workpiece with $C = 20\ \text{pF}$ and a grounding resistance of $R = 10^9\ \Omega$:

$$\tau = RC = 10^9 \times 20\times10^{-12} = 0.02\ \text{s}$$

For $R = 10^{11}\ \Omega$, $\tau = 2\ \text{s}$. [Inference] The suitable decay time depends on the application standard and the sensitivity of the component. Check the applicable specification.

For a path with resistances in series, the total is the sum:

$$R_{total} = R_{workpiece} + R_{cup} + R_{fitting} + R_{tube} + R_{tool} + R_{ground}$$

The cup must not be the weak link. Fittings with plastic or elastomer sections, anodized aluminum, painted flanges, and insulating tubing can break the ground path.

#### Conductive Filler Systems

| Filler type | Characteristics |
| --- | --- |
| **Carbon black** | Most common. Gives black or dark grey color. Conductivity depends on loading and structure of the carbon black. Can mark light surfaces |
| **Carbon fiber or carbon nanotubes** | Can achieve conductivity at lower loading. Better retention of mechanical properties, but higher cost |
| **Graphite** | Moderate conductivity, can leave dark residue |
| **Metal particles (silver, nickel, copper)** | High conductivity, used in specialty silicone compounds for EMI and ESD. High cost, color depends on filler |
| **Metal-coated particles** | Silver-coated glass or aluminum particles, used in conductive silicone |
| **Intrinsically conductive polymers or ionic additives** | Humidity-dependent dissipative behavior [Inference] Ionic and antistatic additives may depend on moisture and may lose effectiveness in dry environments or over time as the additive migrates or washes out |

#### Material Families for Conductive Cups

| Material | Typical electrical grade | Notes |
| --- | --- | --- |
| **Conductive NBR** | Dissipative to conductive | Economical, black, oil-resistant. Can mark light surfaces |
| **Conductive silicone** | Dissipative to conductive | Wide temperature range, soft, higher cost. Carbon- or metal-filled |
| **Conductive or antistatic PU** | Dissipative | High wear resistance. Often used for rough or abrasive handling with ESD needs |
| **Conductive FKM** | Dissipative to conductive | Specialty, expensive, for heat or chemical environments |
| **Antistatic (dissipative) additive grades** | Dissipative (surface-dependent) | Lower marking risk than carbon-filled, but performance can depend on humidity and aging |
| **Conductive foam** | Dissipative | For leak-tolerant gripping of electronics or cartons |

#### Mechanical Trade-offs of Conductive Fillers

High filler loading generally:

- Raises hardness and stiffness, which reduces conformity.
- Lowers tear strength, elongation, and sometimes abrasion resistance.
- Raises compression set in some compounds.
- Darkens the compound, increasing the risk of marking on light surfaces.
- Increases cost.

[Inference] Because electrical conduction in filled elastomers depends on a percolation network of filler particles, resistance can change sharply with compression, flex fatigue, and wear. Resistance is therefore best treated as a property that must be monitored over cup life, not a fixed number.

### Combined Requirements: Nonmarking and Conductive

Some lines need both properties, such as handling display glass, cosmetic electronics housings, or painted plastic parts with ESD-sensitive circuitry.

| Approach | Description | Trade-offs |
| --- | --- | --- |
| **Light-colored dissipative compounds** | Antistatic additives, ionic or special fillers in light-colored elastomers | Dissipation can depend on humidity and aging. Validate resistance over life |
| **Nonmarking cup with a conductive carrier** | A nonmarking lip on a conductive body, fitting, or support, so that only the lip is nonmarking | Electrical path through the lip is limited. Effectiveness depends on design |
| **Coated cups** | Dissipative or antistatic coating on the cup surface | Coating durability and uniformity vary |
| **Ionization and neutralization** | Use a nonmarking insulating cup with an ionizer (air ionization bar or blow-off ionizer) | Adds equipment, needs maintenance, and needs air supply. Requires verification of residual charge |
| **Conductive foam pads** | Dissipative foam with a large contact area | Can shed particles or absorb contamination |

Supplier consultation is advised. Resistance, color, and marking should all be tested together, since an improvement in one can degrade another.

### Selection and Specification Guide

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 280" width="720" height="280" role="img" aria-labelledby="matrixTitle">
<title id="matrixTitle">Nonmarking and Conductive Option Map (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" fill="currentColor">Nonmarking and Conductive Option Map (svg_diagram)</text>

<rect x="140" y="50" width="260" height="95" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<rect x="400" y="50" width="260" height="95" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<rect x="140" y="145" width="260" height="95" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<rect x="400" y="145" width="260" height="95" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />

<text x="270" y="44" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Marking acceptable</text>
<text x="530" y="44" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Marking not acceptable</text>

<text x="130" y="98" text-anchor="end" font-size="13" font-family="sans-serif" fill="currentColor">ESD</text>
<text x="130" y="113" text-anchor="end" font-size="13" font-family="sans-serif" fill="currentColor">required</text>
<text x="130" y="193" text-anchor="end" font-size="13" font-family="sans-serif" fill="currentColor">ESD not</text>
<text x="130" y="208" text-anchor="end" font-size="13" font-family="sans-serif" fill="currentColor">required</text>

<text x="270" y="92" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Black conductive NBR,</text>
<text x="270" y="110" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">silicone, or PU</text>
<text x="270" y="128" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(PCBs, internal parts)</text>
<text x="530" y="92" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Light dissipative grades,</text>
<text x="530" y="110" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">ionizer, coated cups</text>
<text x="530" y="128" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(displays, cosmetic ESD parts)</text>
<text x="270" y="187" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Standard NBR or PU</text>
<text x="270" y="205" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(general handling)</text>
<text x="530" y="187" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Nonmarking NBR, PU,</text>
<text x="530" y="205" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">or silicone</text>
<text x="530" y="223" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(glass, paint, cosmetic)</text>
</svg>

#### Specification Checklist

| Parameter | What to specify |
| --- | --- |
| Workpiece surface | Material, finish, coating, sensitivity, cleanliness |
| Marking criterion | Visual standard, inspection method (lighting, distance), time to inspect (immediate and after 24 hours or more) |
| Contact conditions | Vacuum level, dwell time, temperature, humidity, side loads |
| Electrical requirement | Surface or volume resistance range, resistance to ground, charge-decay limit, test standard and test conditions |
| Contamination limits | Silicone-free, LABS-free, low outgassing, low particle, food-contact, pharma-compliant |
| Environment | Temperature, chemicals, cleaners, ozone, UV, humidity |
| Life requirement | Cycles to replacement and allowed change in resistance and marking |
| Documentation | Material certificates, batch traceability, test reports |

### Selection Flow

```mermaid
flowchart TD
    A["Start: define surface and electrical requirement"] --> B{"Is ESD control required?"}
    B -- "Yes" --> C{"Are visible marks acceptable?"}
    B -- "No" --> D{"Are visible marks acceptable?"}
    C -- "Yes" --> E["Black conductive NBR, silicone, or PU"]
    C -- "No" --> F["Light dissipative grade, coated cup, or ionizer with nonmarking cup"]
    D -- "Yes" --> G["Standard cup, select by wear and environment"]
    D -- "No" --> H{"Silicone-sensitive process?"}
    H -- "Yes" --> I["Silicone-free LABS-free nonmarking NBR, PU, or FKM"]
    H -- "No" --> J["Nonmarking silicone, NBR, or PU"]
    E --> K["Verify grounding path and resistance"]
    F --> K
    G --> L["Validate on real parts"]
    I --> L
    J --> L
    K --> L
```

### Grounding and System Integration

A conductive cup only works as part of a complete conductive path.

1. **Cup to fitting**: ensure contact between the conductive cup and a conductive fitting. Many cups are pushed or screwed onto fittings. Check that no insulating coating, paint, or anodizing breaks the contact.
2. **Fitting to manifold and tool**: use conductive materials (metal or conductive plastic) and avoid insulating adhesives or coatings at the joints.
3. **Tubing**: for pneumatic tubing between the cup and the tool, avoid long insulating runs where the cup is the only grounded element. Where needed, use conductive or antistatic tubing.
4. **End-effector to robot flange**: check that tool changers, isolation plates, and quick-change couplings do not insulate the tool. Some robotic crash-protection or collision-protection devices are electrically isolating, so bond across them with a grounding strap.
5. **Robot to facility ground**: ensure a low-impedance connection to the facility ESD ground.
6. **Verification**: measure resistance to ground from the cup lip to the ground point using a calibrated ohmmeter, under the conditions given in the applicable ESD standard.

Electrical isolation can also be a requirement. In some cases, such as welding cells or high-voltage environments, isolating the gripper electrically may be needed instead. Always check the specific application requirement.

#### Hazardous Areas

In potentially explosive atmospheres, electrostatic ignition control follows standards such as IEC 60079-32-1. Requirements on resistance, surface area of insulating materials, and grounding are application-specific and subject to local regulations. Consult the relevant standards and a qualified safety professional.

### Testing and Validation

#### Marking Tests

1. Clean the workpiece and cup to a defined state.
2. Apply the cup at the real vacuum level, dwell time, and temperature.
3. Optionally apply a motion or shear step that reproduces real use.
4. Release and inspect immediately under defined lighting and magnification.
5. Re-inspect after a defined delay, such as 24 hours and a week, since migration marks can appear later.
6. Optionally apply accelerated conditions, such as elevated temperature or humidity, to expose delayed marking.
7. Include cleaning steps after contact if the production process includes them, and test whether marks can be removed.

[Inference] Accelerated tests are useful for ranking materials, but their correlation with real production behavior is not guaranteed, so confirm with real-world trials.

#### Electrical Tests

| Test | Purpose | Typical standard family |
| --- | --- | --- |
| Surface and volume resistance | Characterize material conductivity | ANSI/ESD STM11.11, STM11.12, IEC 61340-2-3, ASTM D257 |
| Resistance to ground | Verify the installed path | ANSI/ESD STM4.1, IEC 61340-4-1 and related |
| Charge decay | Measure the ability to dissipate charge | ANSI/ESD STM3.1 and related |
| Triboelectric charge generation | Quantify the charge generated by contact and separation | Application-specific methods, such as test-fixture-based tribocharging |
| Residual voltage on the workpiece | Check the charge left after release | Field meter or electrostatic voltmeter |

Test methods, humidity conditions, and electrode types differ between standards, so compare values only when they were measured under the same method and environmental conditions. Specify these conditions explicitly.

### Example Calculations

**Example: Lip contact pressure for a delicate surface**

A 30 mm cup runs at 30 kPa differential with an effective-area factor of 0.8:

$$F_N = 30000 \times \frac{\pi (0.03)^2}{4} \times 0.8 \approx 17.0\ \text{N}$$

Assuming a lip contact area of $A_{lip} = 80\ \text{mm}^2 = 8\times10^{-5}\ \text{m}^2$:

$$p_{lip} = \frac{17.0}{8\times10^{-5}} \approx 2.1\times10^{5}\ \text{Pa} = 0.21\ \text{MPa}$$

If the vacuum is reduced to 15 kPa, the force and the lip pressure are approximately halved, to about 0.11 MPa. [Inference] The lip area in practice changes as the lip deforms under load, so this is a first estimate. The actual contact patch is best determined by a pressure-sensitive film or testing.

**Example: Series resistance budget for an ESD grounding path**

An ESD gripper has the following estimated resistances:

| Element | Resistance |
| --- | --- |
| Cup (dissipative) | $5\times10^{6}\ \Omega$ |
| Metal fitting | $< 1\ \Omega$ |
| Manifold and flange | $< 1\ \Omega$ |
| Grounding strap to robot | $< 1\ \Omega$ |
| Robot to facility ground | $< 10\ \Omega$ |

The total is dominated by the cup, so $R_{total} \approx 5\times10^{6}\ \Omega$. With a workpiece capacitance of 50 pF, the time constant is:

$$\tau = 5\times10^{6} \times 50\times10^{-12} = 2.5\times10^{-4}\ \text{s}$$

The charge decays quickly through this path. If a plastic isolation plate (resistance $>10^{12}\ \Omega$) is inserted between the tool and the robot without a bond strap, the total resistance rises dramatically and the cup is effectively ungrounded.

**Example: Python helper for ESD path checking and decay time**

```python
import math
from dataclasses import dataclass


@dataclass
class PathElement:
    name: str
    resistance_ohm: float


def total_resistance(elements):
    """Series resistance of the grounding path."""
    return sum(e.resistance_ohm for e in elements)


def decay_time_constant(r_ohm, c_farad):
    """RC time constant in seconds."""
    return r_ohm * c_farad


def time_to_fraction(r_ohm, c_farad, fraction_remaining):
    """Time for voltage to decay to a given fraction of its initial value."""
    return -decay_time_constant(r_ohm, c_farad) * math.log(fraction_remaining)


def classify(r_ohm):
    """Illustrative class boundaries. Confirm against the applicable standard."""
    if r_ohm < 1e4:
        return "conductive"
    if r_ohm <= 1e11:
        return "static dissipative"
    return "insulative"


def lip_pressure_pa(dp_pa, dia_m, lip_area_m2, eff=0.8):
    """Average lip contact pressure for one cup."""
    force_n = dp_pa * math.pi * dia_m**2 / 4 * eff
    return force_n / lip_area_m2


path = [
    PathElement("cup (dissipative)", 5e6),
    PathElement("metal fitting", 1.0),
    PathElement("manifold and flange", 1.0),
    PathElement("ground strap", 1.0),
    PathElement("robot to facility ground", 10.0),
]

r_total = total_resistance(path)
c_work = 50e-12
tau = decay_time_constant(r_total, c_work)
t_10pct = time_to_fraction(r_total, c_work, 0.10)

print(f"Total resistance: {r_total:.3e} ohm ({classify(r_total)})")
print(f"Time constant:    {tau:.3e} s")
print(f"Time to 10%:      {t_10pct:.3e} s")

for dp_kpa in (30, 15):
    p = lip_pressure_pa(dp_kpa * 1000, 0.030, 8e-5)
    print(f"Lip pressure at {dp_kpa} kPa: {p/1e6:.3f} MPa")

isolated = path + [PathElement("isolating plate", 1e12)]
r_iso = total_resistance(isolated)
print(f"With isolating plate: {r_iso:.3e} ohm ({classify(r_iso)})")
```

**Output**



```
Total resistance: 5.000013e+06 ohm (static dissipative)
Time constant:    2.500e-04 s
Time to 10%:      5.756e-04 s
Lip pressure at 30 kPa: 0.212 MPa
Lip pressure at 15 kPa: 0.106 MPa
With isolating plate: 1.000005e+12 ohm (insulative)
```

The classification boundaries are illustrative. Specific limits come from the applicable standard and customer specification.

### Lifecycle, Cleaning, and Maintenance

- **Inspection**: check lips for wear, smearing, embedded dirt, cracks, and swelling. A worn or dirty cup is a common cause of new marks.
- **Cleaning**: use cleaning agents compatible with the elastomer and the process. Isopropyl alcohol is common but can swell or extract additives from some compounds, so confirm with the supplier. Residue from cleaners can itself mark the workpiece.
- **Cleaning of conductive cups**: avoid cleaners that leave insulating films. Surface contamination can raise measured resistance considerably.
- **Resistance monitoring**: for conductive cups, measure resistance to ground on a schedule, since wear, contamination, and fatigue can change it. Record the values and trend them.
- **Replacement interval**: define the interval by cycle count, observed marking, or resistance drift, whichever occurs first.
- **Storage**: store in the dark, in a cool, dry place, in clean packaging, away from ozone sources and solvents. Antistatic additives and plasticizers can bloom or migrate in storage, so inspect new cups before use.
- **Handling**: handle new cups with clean gloves, since skin oils and powder from gloves can contaminate lips.
- **Traceability**: keep batch and material certificates for regulated and customer-audited lines.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Grey or black rings on light parts | Carbon black transfer from standard or conductive cups | Use light nonmarking grade, clean the cup, or use an ionizer with a nonmarking cup |
| Marks appear hours after handling | Migration of plasticizer or additives | Use a post-cured or low-migration grade, run delayed-inspection trials |
| Oily halo around contact area | Plasticizer or silicone oil migration | Change compound, use silicone-free grade, add cleaning step |
| Paint craters after handling | Silicone or other paint-wetting substances | Use silicone-free, LABS-free cups |
| Ring imprints on soft surface | High lip pressure or long dwell time | Lower vacuum, use a wider and softer lip, shorten dwell, use foam pad |
| Scuffs and scratches | Lateral sliding, dirty lip, hard compound | Reduce shear motion, clean the lip, use softer compound, adjust approach |
| Film or light part clings after release | Static charge | Use dissipative cups, ionizer, and blow-off |
| ESD events or high residual voltage | Broken ground path or insulating cup | Check path continuity, bond across isolating devices, use dissipative cups |
| Resistance of conductive cup rising | Wear, contamination, flex fatigue, additive depletion | Clean, re-test, and replace when out of specification |
| Conductive cup loses sealing or wears quickly | High filler loading reducing mechanical properties | Select a more wear-resistant grade or a different material |
| Dissipative performance changes with season | Humidity-dependent antistatic additives | Use carbon- or metal-filled grades, or control humidity |
| Surface damaged by cleaner | Solvent or chemical incompatibility with the cup or workpiece | Review chemical compatibility for both the cup and the workpiece |

### Alternatives and Complementary Approaches

When no cup material meets both marking and electrical requirements:

- **Non-contact grippers (Bernoulli)** for very delicate or ESD-sensitive thin parts such as wafers, with attention to the charge generated by airflow.
- **Ionizers**, either bar, nozzle, or blow-off types, to neutralize charge near the workpiece.
- **Protective interleaf or carrier films** that separate the cup from the surface.
- **Edge or frame gripping** to avoid contact on the cosmetic surface.
- **Support plates with soft covering** to distribute vacuum load.
- **Humidity control** to reduce triboelectric charging in the work cell. [Inference] Moderate relative humidity generally lowers static accumulation, but acceptable limits depend on the product and process, so follow the applicable ESD program requirements.

**Conclusion**

Nonmarking and conductive cup options extend vacuum gripping to cosmetic and ESD-sensitive workpieces, but the two properties are governed by different mechanisms and often pull the material choice in opposite directions. Nonmarking cups depend on clean, light-colored, low-migration compounds, controlled lip pressure, and clean handling. Conductive and dissipative cups depend on filler systems, a complete grounded path, and resistance that must be monitored over cup life. Parts that require both properties usually need supplier collaboration, combined testing, and sometimes supporting equipment such as ionizers. Because behavior varies with compound, humidity, temperature, wear, and surface, final selection should be validated with trials on the real workpiece and process.

**Related Topics**

- Cup materials: NBR, silicone, polyurethane, and FKM
- Paint-shop compatibility and LABS-free grades
- ESD control programs and standards for robotic cells
- Ionizers and static neutralization for pick-and-place
- Foam gripper pads and leak-tolerant gripping
- Cleanroom and low-contamination end-effectors
- Vacuum level control for delicate workpieces
- Grounding and bonding of end-effectors and tool changers
- Food-grade and hygienic cup options