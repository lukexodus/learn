## Elastomers and Contact Materials Selection


**Key Points**

- The contact interface (pad, cup, jaw, or nest surface) controls grip reliability, part marking, sealing, wear life, contamination, and positioning accuracy. It is often the cheapest component to change and the most common source of production failures.
- Elastomers are cross-linked polymers that recover from large strains. They dominate contact surfaces because they combine conformity, high friction, sealing, and damping. Selection depends on hardness, chemistry, temperature, fluid exposure, regulatory compliance, and surface effects such as tack and staining.
- Friction coefficients for elastomers are not constants. They vary with pressure, speed, temperature, roughness, and contamination, so design with measured values and generous safety factors.
- Hardness sets compliance, but pad thickness, geometry (shape factor), and texture strongly modify the effective stiffness and grip.
- Chemistry decides fluid, ozone, steam, and temperature compatibility. A material that suits one fluid (for example nitrile in oil) can fail quickly in another (for example in ketones or steam).
- Non-elastomer contact options (hard plastics, textured metals, foams, coatings, dry adhesives, electroadhesion) are better in some situations and should be considered at the start of selection.
- Property values and compatibility ratings below are typical and compound-dependent. Verify with supplier data and immersion, friction, and life tests on the real workpiece and environment.

### Scope and Purpose of Contact Materials

An **end-effector contact interface** is the material that physically touches the workpiece. Its functions include:

- **Force transmission and friction**: generating shear capacity with limited normal force.
- **Conformity**: adapting to surface irregularity and spreading load to lower contact pressure.
- **Sealing**: forming a vacuum seal on cups and gaskets.
- **Protection**: avoiding scratches, dents, and stains.
- **Damping**: reducing impact, vibration, and part bounce.
- **Environmental function**: electrostatic dissipation, hygiene, and thermal insulation.
- **Sensing**: carrying tactile or force sensors in soft fingertips.

An **elastomer** is a polymer network with a glass transition temperature well below service temperature and chemical or physical cross-links. This gives low modulus (roughly 1–20 MPa for common grades), large reversible strain, and near-incompressible behavior (Poisson's ratio close to 0.5).

### Contact Mechanics Fundamentals

#### Friction of Elastomers

The grip capacity of a friction pad depends on the friction coefficient $\mu$ and the normal force $F_n$:

$$F_{friction} \le \mu F_n$$

Elastomer friction is commonly described as two contributions:

$$\mu \approx \mu_{adh} + \mu_{hys}$$

- $\mu_{adh}$ comes from molecular adhesion over the real contact area. It dominates on smooth, clean, dry surfaces and is why silicone and soft elastomers feel tacky on glass.
- $\mu_{hys}$ comes from bulk viscoelastic energy loss as the rubber deforms around asperities of the counter surface. It matters on rough and textured surfaces and works in wet conditions where adhesion is reduced.

Practical consequences:

- Friction typically decreases as nominal contact pressure increases and as sliding speed or temperature changes. [Inference: this is often modeled by a weak power law in pressure, but exponents vary by compound and surface.]
- Oil, water, dust, release agents, and plasticizer films can reduce friction dramatically. A pad specified using dry data can fail on an oily line.
- Adhesion-dominated friction depends strongly on cleanliness and surface energy. Smooth silicone on clean glass can show high friction, but contamination can reduce it sharply.
- Always measure $\mu$ for the real pad and workpiece pair under realistic pressure, speed, and contamination.

#### Hardness and Modulus

Hardness is measured by durometer (ASTM D2240, Shore A for soft to medium, Shore D for hard, Shore 00 for very soft) or IRHD (ISO 48). An approximate conversion from Shore A $S$ to Young's modulus is the Gent relation:

$$E \approx \frac{0.0981\,(56 + 7.62336\,S)}{0.137505\,(254 - 2.54\,S)}\ \text{MPa}$$

| Shore A | Approx. $E$ (MPa) |
| --- | --- |
| 30 | 1.1 |
| 40 | 1.7 |
| 50 | 2.5 |
| 60 | 3.6 |
| 70 | 5.5 |
| 80 | 9.4 |
| 90 | 20.8 |

[Inference: this is an empirical estimate. Real moduli depend on the compound, strain level, strain rate, and temperature, and elastomers show nonlinear stress-strain behavior.]

#### Pad Compression Stiffness and Shape Factor

An elastomer pad bonded to a rigid backing resists compression more than its bulk modulus suggests, because the rubber cannot bulge freely. The **shape factor** is

$$S_f = \frac{\text{loaded area}}{\text{force-free (bulge) area}}$$

For a rectangular pad of width $w$, length $l$, and thickness $t$:

$$S_f = \frac{w\,l}{2\,t\,(w + l)}$$

An approximate compression modulus and pad stiffness are

$$E_c \approx E\,(1 + 2S_f^2), \qquad k_{pad} = \frac{E_c A}{t}$$

Thin, wide pads (large $S_f$) are stiff and give accurate positioning but little conformity. Thick, narrow pads (small $S_f$) are soft and conform, but they deflect and can reduce grip stiffness. [Inference: this formula neglects bulk compressibility and non-uniform bonding, so it overestimates stiffness at large $S_f$ and is a first estimate.]

#### Hertzian Contact Stress for a Curved Tip

For a spherical elastomer tip of radius $R$ pressed with force $F$ against a rigid flat, with elastomer Poisson's ratio $\nu \approx 0.5$:

$$E^* = \frac{E}{1 - \nu^2}, \qquad a = \left(\frac{3FR}{4E^*}\right)^{1/3}, \qquad p_{max} = \frac{3F}{2\pi a^2}$$

where $a$ is the contact radius and $p_{max}$ the peak pressure. This is useful for delicate parts such as produce, glass, or thin-walled plastics. Hertz theory assumes small strains, so treat results as estimates for soft pads under large deformation.

#### Tack, Adhesion, and Release

Soft, clean elastomers (especially silicone) can adhere to smooth parts. This helps lifting but makes release slow, can cause part drag, and may leave residues. Mitigations include harder compounds, textured surfaces, surface halogenation or coatings, active blow-off, and surface treatment to reduce tack.

#### Hysteresis and Damping

Elastomers dissipate energy cyclically (loss factor $\tan\delta$). High-damping compounds reduce bounce and vibration. High-resilience compounds (natural rubber) return energy and can cause part rebound at high speed. For high-speed pick and place, balance grip with damping.

### Elastomer Families and Properties

| Elastomer | Code | Typical hardness | Approx. service range (°C) | Strengths | Limitations | Typical contact use |
| --- | --- | --- | --- | --- | --- | --- |
| Natural rubber | NR | 30A–90A | -50 to 80 | High resilience, tear and abrasion resistance, high grip | Poor ozone, UV, and oil resistance | Dry high-grip pads |
| Styrene-butadiene | SBR | 40A–90A | -40 to 100 | Low cost, abrasion resistance | Poor oil and ozone resistance | Low-cost pads and mats |
| Nitrile | NBR | 40A–90A | -30 to 100 | Oil and fuel resistance, good abrasion | Limited ozone and weather resistance | Cups for oily sheet metal |
| Hydrogenated nitrile | HNBR | 50A–90A | -30 to 150 | Oil with heat, better ozone resistance | Higher cost | Hot, oily environments |
| Chloroprene | CR | 40A–90A | -40 to 100 | Balanced weathering and flame resistance | Moderate oil resistance | General pads |
| EPDM | EPDM | 40A–90A | -50 to 130 | Water, steam, ozone, polar-fluid resistance | Swells in mineral oils and fuels | Washdown, steam, glycol-based fluids |
| Silicone | VMQ | 20A–80A | -55 to 200 | Wide temperature range, food and medical grades, low compression set | Low tear and abrasion resistance, tack, silicone transfer | Glass, food, hot parts, soft contact |
| Fluorosilicone | FVMQ | 40A–80A | -60 to 175 | Fuel and oil resistance with silicone temperature range | Cost, tear strength | Specialty |
| Fluoroelastomer | FKM | 60A–90A | -20 to 200 (low-temp grades lower) | Chemical, oil, and heat resistance | Poor cold flexibility; attacked by ketones and amines | Chemical and hot service |
| Perfluoroelastomer | FFKM | 65A–90A | up to about 260 or more | Near-universal chemical and high-temperature resistance, low contamination | Very high cost | Semiconductor and aggressive chemicals |
| Butyl | IIR | 40A–80A | -50 to 120 | Low gas permeability, damping | Poor oil resistance | Rare for cups |
| Cast polyurethane | PU | 60A–75D | -30 to 80 | Best abrasion and tear resistance, high load capacity | Hydrolysis (ester types), limited temperature | Abrasive-service pads and cups, hard jaws |
| Thermoplastic polyurethane | TPU | 60A–75D | -30 to 80 | Injection moldable and printable, abrasion resistant | Creep, limited heat resistance | Printed and overmolded pads |
| Thermoplastic elastomers | TPE (SEBS, TPV) | 10A–90A | -40 to 100–125 | Overmoldable, colorable, recyclable | Compression set, fluids, temperature | Overmolded grips, soft fingertips |
| Elastomer foams | EPDM, NBR, PU, silicone | low density | varies | Conform to rough surfaces, seal porous parts | Liquid absorption, compression set | Carton and rough-surface vacuum grippers |

Ranges are approximate and depend on compound and exposure time. Some compounds are formulated for far wider ranges.

#### Polyurethane Chemistry Note

Polyester-based polyurethanes generally have better abrasion, tear, and oil resistance but are prone to hydrolysis in hot, humid conditions. Polyether-based polyurethanes resist hydrolysis and microbial attack better but typically have somewhat lower mechanical performance. Pick the chemistry based on moisture and temperature exposure.

### Properties That Govern Contact Performance

| Property | Why it matters | Typical test standard |
| --- | --- | --- |
| Hardness | Sets compliance and contact pressure | ASTM D2240, ISO 48-4 |
| Tensile strength and elongation | Resistance to tearing, handling damage | ASTM D412, ISO 37 |
| Tear strength | Edge and lip durability, especially for vacuum cups | ASTM D624, ISO 34-1 |
| Compression set | Loss of height and sealing force after sustained compression | ASTM D395, ISO 815-1 |
| Abrasion resistance | Wear life on rough or abrasive parts | ISO 4649, ASTM D5963 |
| Resilience (rebound) | Bounce versus damping | ISO 4662, ASTM D2632 |
| Fluid resistance (swell) | Dimensional and property change in oils, coolants, cleaners | ASTM D471, ISO 1817 |
| Heat aging | Hardening, cracking, set at temperature | ASTM D573, ISO 188 |
| Ozone resistance | Surface cracking under strain | ASTM D1171, ISO 1431-1 |
| Low-temperature behavior | Stiffening, loss of seal | ASTM D1329, ISO 2921 |
| Friction coefficient | Grip capacity | ASTM D1894, ASTM G115 (guide) |
| Electrical resistance | ESD behavior | ANSI/ESD STM11.11, STM11.12 |
| Outgassing | Vacuum and cleanroom use | ASTM E595 |
| Regulatory compliance | Food, medical, cleanroom use | See compliance section |

### Marking, Staining, and Contamination

Marking and contamination are frequent reasons for rejecting a pad material even when grip is adequate.

- **Carbon black rub-off**: black filled rubbers can leave marks on light surfaces. Use non-marking (gray, white, or translucent) compounds.
- **Plasticizer and antiozonant migration**: certain additives bleed from the rubber, stain polymers, soften plastics, or leave films. Amine-based antiozonants can stain light-colored materials.
- **Silicone transfer**: low-molecular-weight silicone can migrate to the workpiece and cause paint cratering, poor adhesion, or bonding failure. Paint shops and bonding lines often require silicone-free materials. Contamination limits are often defined by customer-specific paint-wetting-impairment tests.
- **Pressure and heat marking**: some materials leave impressions or discoloration when pressed against sensitive surfaces for a long time or at elevated temperature.
- **Particles**: abrasion of pads and lips creates debris, a concern for cleanrooms, optics, and food.

Qualification tests should press the actual pad against the actual finished surface at representative pressure, temperature, and duration, and then inspect. Where applicable, include downstream process checks such as paint adhesion or bonding.

### Alternatives and Complements to Elastomers

| Contact approach | Material examples | Best use | Cautions |
| --- | --- | --- | --- |
| Hard thermoplastic pads | POM, PA, UHMW-PE, PEEK | Positioning accuracy, wear, low friction, sacrificial non-marking contact | Lower friction; may slip; limited conformity |
| Textured or coated metal | Knurled or serrated hardened steel, tungsten carbide grit, diamond grit | Heavy, hard, oily parts; high grip on rough forgings and castings | Marks and damages softer parts |
| Sprayed or molded coatings | PU or rubber coatings on metal jaws | Thin non-marking layer, lower cost | Thin layer wears; adhesion at edges |
| Closed-cell foams | EPDM, NBR, PU, silicone foam | Rough, porous, or uneven surfaces for vacuum gripping | Liquid absorption, dust, set, particle shedding |
| Felt and fabric | Aramid felt, glass fabric, graphite felt | Hot parts and heat shielding | Particle shedding, limited friction control |
| Porous vacuum media | Sintered porous polymer or ceramic | Thin, flexible, or delicate sheets and films | Clogging; cleaning |
| Microstructured dry adhesives | Gecko-inspired PDMS or polyurethane structures | Smooth, clean surfaces in cleanrooms and vacuum | Limited load, contamination sensitive, wear |
| Electroadhesion | Dielectric film with electrodes | Thin, light, flat items and fabric | Needs high voltage, limited force, humidity and surface sensitivity |
| Non-contact (Bernoulli) | Air-flow plates, often with soft stand-offs | Wafers and delicate surfaces | Requires airflow; lateral restraint and stand-off contact materials still needed |

[Inference: performance of emerging dry adhesives and electroadhesion is strongly application-specific. Confirm with supplier data and testing.]

### Vacuum Cup Materials and Selection

#### Holding Force

For a cup of effective diameter $d$ at gauge vacuum $\Delta P$, the theoretical holding force is

$$F_{theoretical} = \Delta P\,\frac{\pi d^2}{4}$$

Vertical lift capacity is reduced by the safety factor and by dynamic loads. Shear capacity (resistance to horizontal acceleration) relies on friction:

$$F_{shear,max} \approx \mu\,F_{normal}$$

with $F_{normal}$ approximately equal to the vacuum force. Cup suppliers provide recommended safety factors, which usually increase for horizontal and dynamic loads. Follow the supplier's calculation method.

#### Cup Types and Material Choice

| Cup style | Typical features | Common materials | Notes |
| --- | --- | --- | --- |
| Flat | Low volume, stable, fast response | NBR, silicone, PU | Rigid, accurate placement; flat, smooth parts |
| Bellows (1.5 to 3.5 folds) | Compensates height, curved surfaces, soft landing | NBR, silicone, PU | Compliance can cause swing at high acceleration |
| Oval | Long thin parts, profiles | NBR, silicone, PU | Orientation matters |
| Deep or with lip | Curved or textured surfaces | Silicone, soft NBR | Lip conformity |
| Foam-based | Rough, porous, or uneven surfaces | Closed-cell EPDM, NBR, PU foam | Absorbs liquid if open-celled |
| Conductive or ESD | Electronics and films | Carbon-filled NBR or silicone | Check resistance and marking |

| Condition | Typical material direction |
| --- | --- |
| Smooth glass, polished or painted surfaces | Soft silicone or non-marking NBR or PU |
| Oily sheet metal | NBR, HNBR, polyether PU |
| Abrasive or burred parts | PU (high abrasion resistance) |
| High temperature (over about 100 °C) | Silicone, FKM, or special high-temperature grades |
| Food and washdown | Compliant silicone, EPDM, or PU grades |
| Cardboard and porous materials | Foam or bellows with larger area |
| Electronics and films | ESD-dissipative silicone or NBR, low-marking |

#### Dynamic Considerations

- Soft, tall bellows cups conform well but allow the part to sway and delay response. Stiffer, low-profile cups improve placement accuracy and high-speed handling.
- Lip wear and tearing govern life. Harder, abrasion-resistant compounds last longer but conform less.
- Leakage over textured surfaces reduces effective vacuum. Soft lips, foam rims, or higher flow vacuum generators may be necessary.
- Contamination of the lip by oil or dust can reduce friction and sealing. Plan cleaning or replacement intervals.

### Gripper Finger Pads and Jaw Interfaces

#### Hardness and Thickness Selection

| Pad hardness | Behavior | Typical use |
| --- | --- | --- |
| Very soft (below 30A) | Highly conformal, low pressure, can deflect and sag | Delicate or irregular items, soft produce |
| Soft (30A–50A) | Conformal, high grip on smooth surfaces | Glass, polished parts, bags, fruit |
| Medium (60A–75A) | Balanced grip and positional accuracy | General industrial parts, bottles |
| Hard (80A–95A, 50D–75D) | High positional stiffness, abrasion resistance | Castings, forgings, precision and heavy parts |

Thicker pads increase conformity but reduce positioning accuracy and grip stiffness. Thin pads bonded to rigid fingers give higher stiffness and more precise part location. Check that the pad does not allow unacceptable part motion under acceleration.

#### Texture and Geometry

- Diamond, pyramid, and groove textures increase effective friction and let fluids escape in wet or oily conditions.
- V-grooves and radiused pockets locate round parts and increase contact area.
- Contoured form-fit pads reduce required clamp force and can reduce marking, but they are part-specific.
- Edge radii and chamfers reduce pad edge lift-off and tearing.

#### Attachment

- **Vulcanized or cast-to-metal bonding** uses primers and bonding agents and gives strong adhesion if the substrate is properly prepared (grit blast, degrease, primer).
- **Adhesive-bonded pads** are common for replaceable pads but need surface preparation. Failure usually occurs at the bond line, not in the elastomer.
- **Mechanical retention** (dovetails, clips, screws, clamping plates) allows quick replacement and avoids bond failure.
- **Printed TPU slip-on pads** provide fast prototyping and custom geometry.

#### Contact Pressure Check

Contact pressure $p = F_n/A$ should remain below the allowable surface pressure of the workpiece. Delicate parts may need larger or softer pads, form-fit contours, or lower grip force with higher-friction pads.

### Application-Specific Selection

| Workpiece or environment | Candidate contact materials | Key considerations |
| --- | --- | --- |
| Smooth glass, displays, mirrors | Soft silicone, non-marking NBR or PU, low-tack textured pads | Tack and release, particle and film transfer, scratching from trapped dirt |
| Painted or pre-paint surfaces | Silicone-free, paint-compatible NBR or PU | Paint contamination and marking; qualify against customer tests |
| Oily sheet metal | NBR, HNBR, polyether PU | Oil swell, burr abrasion, cup lip wear |
| Cartons and corrugated board | Closed-cell foam, bellows cups | Porosity and dust, leakage |
| Plastic films and bags | Soft flat or bellows cups, low-force vacuum | Static, wrinkling, release |
| Unpackaged food | FDA- and EU-compliant silicone, EPDM, PU; detectable colors | Hygiene, washdown, cleaning chemicals, extractables |
| Medical and pharmaceutical | Medical-grade silicone, TPE, FFKM | Extractables and leachables, sterilization compatibility |
| Wafers and electronics | FFKM, ESD silicone, PEEK, ceramic | Particles, ESD, outgassing, chemical exposure |
| Hot parts (about 120–250 °C) | Silicone, FKM, FFKM, aramid or graphite felt, high-temperature thermoplastics | Thermal aging of pad, heat transfer to gripper |
| Castings and forgings | Hard PU, serrated hardened steel, carbide-grit jaws | Abrasion, sharp edges, scale, high clamp pressure |
| Bottles and containers | PU or silicone V-pads, ring pads | Wet conditions, squeeze deformation |
| Battery cells and electronics | Non-conductive or dissipative non-marking pads | Short-circuit risk, ESD, compression limits |
| Uncured composite plies | Porous or foam vacuum surfaces, release-coated pads | Tack, silicone transfer to bonding surfaces |

### Environmental and Chemical Compatibility

General qualitative ratings (E = excellent, G = good, F = fair, P = poor). Results depend strongly on compound, concentration, temperature, and exposure time. Verify with supplier charts and immersion tests.

| Exposure | NBR | EPDM | VMQ (silicone) | FKM | PU (polyether) |
| --- | --- | --- | --- | --- | --- |
| Mineral oil and grease | E | P | F | E | G |
| Water and washdown | G | E | G | G | G |
| Saturated steam (moderate) | P | E | F | F | P |
| Dilute acids | F | G | F | G | P |
| Dilute alkalis | F | G | F | F | P |
| Alcohols | G | G | G | F | F |
| Ketones and esters | P | G | P | P | P |
| Ozone and UV | P | E | E | E | G |
| Hot air aging | F | G | E | E | P |

Additional considerations:

- Polyester-based PU in hot, humid conditions can degrade by hydrolysis.
- Silicone swells in some oils and solvents and can be damaged by steam or strong acids and bases.
- FKM is attacked by ketones, some esters, and amines.
- Cleaning agents can differ from process fluids. Check disinfectants, sanitizers, and solvents used during maintenance.
- Elastomers harden over time at elevated temperature. As a rule of thumb, chemical aging rates roughly double for every 10 K rise, so a pad at 60 °C may age about four times faster than one at 40 °C. [Inference: the Arrhenius activation energy varies by compound and degradation mechanism.]

### Compliance, Cleanliness, and Electrical Behavior

#### Food and Medical Compliance

- Food contact rubber articles for repeated use in the US are covered by FDA 21 CFR 177.2600. Plastics-like materials (TPU, TPE) may fall under other parts of 21 CFR 177.
- In the EU, Regulation (EC) 1935/2004 is the framework regulation, and Regulation (EU) 10/2011 applies to plastics. Rubber and silicone are handled through national rules and guidelines (for example, German BfR recommendations). [Unverified: confirm the applicable rules and edition for the specific material and market.]
- Medical contact may require USP Class VI or ISO 10993 biocompatibility testing.
- Food lines often use metal-detectable and X-ray-detectable pad compounds in non-natural colors (such as blue) so fragments can be identified.
- Hygienic design follows 3-A or EHEDG guidelines where relevant. Smooth, non-porous, crevice-free pad attachments are easier to clean.

#### Electrostatics

Most elastomers are electrical insulators and can accumulate charge through contact and separation (triboelectric charging). Peeling films and electronic parts from pads can generate significant static. Options include carbon-black, carbon-nanotube, or metal-filled conductive and dissipative grades, antistatic coatings, and grounded fingers. Static classification is commonly defined by surface resistance, with common classes of conductive (below $10^4\ \Omega$), static dissipative ($10^4$ to below $10^{11}\ \Omega$), and insulative ($10^{11}\ \Omega$ and above). Confirm definitions in the current ANSI/ESD standards. Conductive fillers can affect color, marking, hardness, and wear.

#### Cleanroom and Vacuum

Low-particle generation, low outgassing, and cleanability matter. Perfluoroelastomers and high-purity silicones are common. Outgassing screening with ASTM E595 commonly uses a total mass loss limit of 1.0% and a collected volatile condensable material limit of 0.1%.

### Surface Engineering of Contact Surfaces

- **Texturing**: molded textures (diamond, pyramid, dimples), blasted mold surfaces, or laser-textured molds increase friction, create drainage channels, and reduce adhesion on smooth parts.
- **Coatings**: thin polyurethane, fluoropolymer, parylene, or anti-stick coatings change friction and release. Antimicrobial or antistatic coatings serve hygiene and ESD.
- **Surface treatment of elastomers**: halogenation or plasma treatment can reduce tack and friction. Talc or dry lubricants reduce sticking but contaminate. [Inference: effectiveness and durability vary by compound.]
- **Metal substrate preparation**: grit blasting, anodizing, and primers influence bond durability. Poor preparation is a common cause of pad delamination.
- **Color-coded or layered pads**: a visible wear layer or contrasting color helps operators judge replacement time.

### Quantitative Design Examples

**Example**

```python
import math

def gent(S):                      # Shore A -> Young's modulus [MPa], approximate
    return 0.0981*(56 + 7.62336*S) / (0.137505*(254 - 2.54*S))

for S in (30, 40, 50, 60, 70, 80, 90):
    print("Gent", S, round(gent(S), 2))

# Pad compression stiffness: bonded 15 x 10 x 4 mm pad, 70A
w, l, t = 15.0, 10.0, 4.0
Sf = w*l / (2*t*(w + l))
E = gent(70); Ec = E*(1 + 2*Sf**2)
A = w*l*1e-6
k = Ec*1e6*A / (t*1e-3)
print("S", Sf, "E", round(E, 2), "Ec", round(Ec, 2),
      "k N/mm", round(k/1000, 1), "defl@60N mm", round(60/(k/1000), 3))

# Hertz contact: 5 mm radius spherical tip, 60A, 5 N
Eel = gent(60); nu = 0.5; Es = Eel/(1 - nu**2)
F = 5.0; R = 5e-3
a = (3*F*R/(4*Es*1e6))**(1/3)
pmax = 3*F/(2*math.pi*a**2)
print("Hertz E60", round(Eel, 2), "E*", round(Es, 2),
      "a mm", round(a*1e3, 3), "pmax MPa", round(pmax/1e6, 3))

# Friction grip: 2 kg part, a = 8 m/s^2, SF = 2.5, 2 contacts, 150 mm^2 pads
m, acc, SF, n = 2.0, 8.0, 2.5, 2
Apad = 150.0
for name, mu in [("Silicone", 0.8), ("PU", 0.6), ("NBR", 0.5), ("POM", 0.25)]:
    Fn = m*(9.81 + acc)*SF/(mu*n)
    print(name, mu, round(Fn, 1), "N", round(Fn/Apad, 3), "MPa")

# Vacuum: 4 cups, 40 mm, 60 kPa gauge, 3 kg part
d = 0.040; dP = 60e3; cups = 4
Fc = dP*math.pi*d**2/4
print("cup F", round(Fc, 1), "total", round(Fc*cups, 1))
mp = 3.0
req = mp*(9.81 + 5)*2
print("req vertical", round(req, 1), "util %", round(100*req/(Fc*cups), 1))
shear_req = mp*8*2
mu = 0.5
print("shear req", shear_req, "capacity", round(mu*Fc*cups, 1))

# Weighted decision matrix: oily steel blanks with vacuum cups
w_ = [0.25, 0.25, 0.20, 0.10, 0.10, 0.10]   # oil, seal/friction, wear, marking, temp, cost
sc = {"NBR": [5,4,4,3,3,5], "PU": [4,4,5,4,2,4], "Silicone": [2,5,2,5,5,3],
      "FKM": [5,4,3,3,5,1], "EPDM": [1,4,3,3,4,5]}
for name, s in sc.items():
    print(name, round(sum(a_*b_ for a_, b_ in zip(w_, s)), 2))
```

**Output**

```text
Gent 30 1.14
Gent 40 1.69
Gent 50 2.46
Gent 60 3.61
Gent 70 5.52
Gent 80 9.35
Gent 90 20.84
S 0.75 E 5.52 Ec 11.73 k N/mm 439.9 defl@60N mm 0.136
Hertz E60 3.61 E* 4.81 a mm 1.574 pmax MPa 0.963
Silicone 0.8 55.7 N 0.371 MPa
PU 0.6 74.2 N 0.495 MPa
NBR 0.5 89.1 N 0.594 MPa
POM 0.25 178.1 N 1.187 MPa
cup F 75.4 total 301.6
req vertical 88.9 util % 29.5
shear req 48.0 capacity 150.8
NBR 4.15
PU 4.0
Silicone 3.45
FKM 3.75
EPDM 3.05
```

Interpretation:

- **Pad stiffness**: the 15 × 10 × 4 mm 70A pad has shape factor 0.75 and compression modulus about 11.7 MPa, giving about 440 N/mm stiffness and only about 0.14 mm deflection at 60 N. A pad that is "soft" by hardness can still be stiff in a thin bonded geometry.
- **Hertz contact**: a 5 mm radius 60A tip under 5 N has a contact radius of about 1.6 mm and a peak pressure of about 0.96 MPa. Compare with the allowable surface pressure of the workpiece.
- **Friction grip**: for the same part and safety factor, switching from POM (assumed $\mu = 0.25$) to PU (assumed $\mu = 0.6$) cuts the required normal force per finger from 178 N to 74 N and the contact pressure from 1.19 MPa to 0.50 MPa. Friction values here are assumed for illustration, and real values depend on contamination and surface condition.
- **Vacuum**: four 40 mm cups at 60 kPa provide about 302 N theoretical, so a 3 kg part with a safety factor of 2 and 5 m/s² vertical acceleration uses about 30% of theoretical capacity. Horizontal shear demand is 48 N against about 151 N capacity with an assumed $\mu = 0.5$. Real systems must also consider moment loads, leakage, and supplier-recommended safety factors.
- **Decision matrix**: for oily steel blanks, NBR (4.15) and PU (4.0) rank highest under the stated weights. The scores and weights are illustrative judgments, so test sensitivity by changing weights and confirm with trials. [Inference]

### Reference Diagram: Pad Stack and Contact Interface

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="100%" role="img" aria-label="Pad stack and contact interface">
<rect width="720" height="380" fill="#f7f8fa" stroke="#c9ced6" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1f2933">Pad Stack and Contact Interface (svg_diagram)</text>
<rect x="80" y="90" width="120" height="200" fill="#9aa5b1" stroke="#1f2933" />
<rect x="200" y="90" width="8" height="200" fill="#e0b84c" stroke="#1f2933" />
<polygon points="208,90 278,90 290,100 278,110 290,120 278,130 290,140 278,150 290,160 278,170 290,180 278,190 290,200 278,210 290,220 278,230 290,240 278,250 290,260 278,270 290,280 278,290 208,290" fill="#f6b26b" stroke="#1f2933" />
<rect x="290" y="90" width="140" height="200" fill="#d9d2e9" stroke="#1f2933" />
<polygon points="512,90 442,90 430,100 442,110 430,120 442,130 430,140 442,150 430,160 442,170 430,180 442,190 430,200 442,210 430,220 442,230 430,240 442,250 430,260 442,270 430,280 442,290 512,290" fill="#f6b26b" stroke="#1f2933" />
<rect x="512" y="90" width="8" height="200" fill="#e0b84c" stroke="#1f2933" />
<rect x="520" y="90" width="120" height="200" fill="#9aa5b1" stroke="#1f2933" />
<text x="140" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f2933">A</text>
<text x="204" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f2933">B</text>
<text x="243" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f2933">C</text>
<text x="360" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1f2933">Workpiece</text>
<line x1="100" y1="190" x2="180" y2="190" stroke="#1f2933" stroke-width="2" marker-end="url(#arr)" />
<text x="140" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1f2933">Fn</text>
<line x1="620" y1="190" x2="540" y2="190" stroke="#1f2933" stroke-width="2" marker-end="url(#arr)" />
<text x="580" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1f2933">Fn</text>
<line x1="360" y1="200" x2="360" y2="250" stroke="#1f2933" stroke-width="2" marker-end="url(#arr)" />
<text x="360" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1f2933">m(g+a)</text>
<text x="40" y="324" font-family="Arial, sans-serif" font-size="13" fill="#1f2933">A. Finger body (metal or PEEK): sets positioning stiffness and carries clamp force</text>
<text x="40" y="344" font-family="Arial, sans-serif" font-size="13" fill="#1f2933">B. Bond line (primer plus adhesive, or vulcanized): the most common delamination site</text>
<text x="40" y="364" font-family="Arial, sans-serif" font-size="13" fill="#1f2933">C. Elastomer pad: hardness and thickness set compliance; texture sets friction and drainage</text>
</svg>

### Selection Workflow

```mermaid
flowchart TD
    A["Define part: material, surface, mass, fragility, finish"] --> B["Define duty: acceleration, cycle rate, hold time, force"]
    B --> C["Define environment: temperature, fluids, cleaning, cleanroom, ESD, regulations"]
    C --> D{"Contact mechanism?"}
    D -->|"Friction grip"| E["Pad: elastomer or textured hard material"]
    D -->|"Vacuum"| F["Cup or foam: elastomer chemistry and geometry"]
    D -->|"Form fit"| G["Contoured pad or nest: elastomer or thermoplastic"]
    D -->|"Non-contact or special"| H["Bernoulli, porous media, dry adhesive, electroadhesion"]
    E --> I["Shortlist by hardness, chemistry, marking risk, wear"]
    F --> I
    G --> I
    H --> I
    I --> J["Screen: fluids, temperature, compliance, contamination"]
    J --> K{"Meets requirements?"}
    K -->|"No"| D
    K -->|"Yes"| L["Measure mu and marking on real part"]
    L --> M["Cycle and environmental life test"]
    M --> N["Specify, release, define replacement interval"]
```

Recommended sequence:

1. Characterize the workpiece surface (material, finish, texture, cleanliness, fluids present, fragility, allowable contact pressure).
2. Quantify loads: part mass, acceleration, orientation, hold time, impact, and required safety factors.
3. Define the environment: temperature range, fluids and cleaners, cleanroom or food requirements, ESD, and sterilization.
4. Choose the contact mechanism (friction grip, vacuum, form fit, or special), then shortlist materials and geometry.
5. Screen the shortlist for chemical compatibility, temperature, marking and contamination risk, and regulatory compliance.
6. Measure friction, marking, and contamination on real parts under realistic conditions.
7. Run cycle-life and environmental aging tests, then set a replacement interval and inspection method.

#### Weighted Scoring

A weighted decision matrix combines criteria scores $s_i$ with weights $w_i$:

$$S = \sum_i w_i s_i, \qquad \sum_i w_i = 1$$

It is useful for making trade-offs explicit, but weights and scores are judgments. Run a sensitivity check by varying weights, and treat any close ranking as a reason to test candidates rather than choose by score.

### Specifying Contact Materials

A clear specification reduces substitution risk. Include:

- Base polymer and chemistry (for example NBR, polyether PU, platinum-cured silicone) rather than only a trade name.
- Hardness with tolerance (for example 70 ± 5 Shore A) and the test method.
- Color, and a requirement for non-marking, silicone-free, or low-migration where relevant.
- Required fluid, temperature, and aging performance, and the test standard.
- Regulatory compliance and documentation (food, medical, cleanroom, ESD).
- Surface texture and finish, bond or attachment method, and substrate preparation.
- Rubber classification callouts, where used, such as the ASTM D2000 / SAE J200 line callout system, which encodes heat resistance, oil swell, hardness, and tensile strength. Refer to the standard for the exact coding.
- Lot traceability and incoming inspection (hardness, dimensions, and periodic friction check).

### Failure Modes and Troubleshooting

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Part slips | Contamination, worn or hardened pad, low normal force, insufficient friction | Clean or change pad, textured pad, drainage pattern, higher-friction compound, increase force or contact count |
| Marks, stains, or residue on part | Migration, carbon black, silicone transfer, pressure and heat | Non-marking low-migration or silicone-free compound, test under real conditions |
| Pad delamination | Poor surface preparation, fluid attack at bond line, shear or peel at edges | Better primer and surface preparation, mechanical retention, chamfered edges |
| Rapid pad wear | Abrasive surface, burrs, high pressure | Higher-abrasion-resistance material (PU), harder compound, sacrificial pad |
| Swelling, softening, or dissolving | Incompatible oils, solvents, or cleaners | Change elastomer chemistry, verify with immersion test |
| Hardening and cracking | Heat, ozone, UV aging | Ozone- and heat-resistant polymer (EPDM, FKM, silicone), protect from UV |
| Hydrolysis of PU | Hot, humid exposure with polyester PU | Polyether PU, reduce temperature and humidity, change elastomer |
| Compression set and loss of height | Long hold, high temperature, wrong compound | Low-compression-set compound, avoid sustained load, replace on schedule |
| Vacuum leakage | Worn or damaged lip, rough surface, wrong cup | Replace cup, softer lip, foam rim, check surface and vacuum flow |
| Slow release or part sticking | Tack and adhesion, vacuum decay | Harder or textured pad, blow-off, change material, reduce area |
| Static damage or attraction | Triboelectric charging | Dissipative grade, grounding, ionization |
| Part damage | High local pressure, hard pad, impact | Softer or larger pad, form-fit contour, lower force, damping |

```mermaid
flowchart TD
    A["Part slips or drops"] --> B{"Contaminated surface?"}
    B -->|"Yes"| C["Clean; use textured or drainage pattern; check fluid compatibility; consider harder pad"]
    B -->|"No"| D{"Pad worn or hardened?"}
    D -->|"Yes"| E["Replace pad; review abrasion, aging, compression set"]
    D -->|"No"| F{"Normal force adequate?"}
    F -->|"No"| G["Increase force or contact count; use higher-mu pad; revisit safety factor"]
    F -->|"Yes"| H{"Slip during high acceleration?"}
    H -->|"Yes"| I["Reduce acceleration; add form-fit or stops; increase friction"]
    H -->|"No"| J["Check bond line, finger flex, release timing, vacuum decay"]
```

### Validation and Testing Practice

A practical friction and marking test for pad candidates:

1. Prepare representative workpiece samples, including surface finish, coatings, and typical contaminants (oil, water, dust).
2. Use a sled or pad-on-plate friction test (guided by ASTM D1894 or ASTM G115) at the actual contact pressure, speed, and temperature.
3. Record friction versus pressure and contamination level, since a single coefficient is rarely sufficient.
4. Hold pads against sensitive surfaces under load at elevated temperature for an extended period, then inspect for marking, residue, or discoloration.
5. Run cycle-life tests with realistic stroke, force, and contamination, tracking friction, wear, leak rate (for cups), and appearance.
6. Age samples in representative fluids and temperatures and measure hardness, swell, and dimensional change.
7. Include downstream process checks (paint adhesion, bonding, cleanliness) where contamination could matter.

### Design Guidelines Checklist

- Choose the contact mechanism first, then the material. Sometimes a textured hard pad, a foam, or a form-fit contour solves the problem better than a softer elastomer.
- Use measured friction data for the actual workpiece and contamination, not generic values, and include a safety factor suited to the consequences of dropping the part.
- Match elastomer chemistry to all fluids, including cleaning agents, and to temperature extremes.
- Qualify marking, staining, and silicone transfer on real parts, especially for painted, optical, and bonded surfaces.
- Keep pad thickness and shape factor consistent with the positioning accuracy required.
- Secure pads with robust attachment and use proper substrate preparation, because bond-line failure is common.
- Design pads and cups as quick-change wear parts, with standardized sizes and a defined replacement interval.
- Provide drainage or texture for wet and oily parts.
- Account for static, cleanroom, and regulatory requirements early, since they narrow the material choices.
- Verify behavior experimentally. Datasheet values are typical, and compound, supplier, geometry, and exposure history can change real performance.

**Conclusion**

Contact materials determine whether an end-effector can hold, place, and release parts reliably without damaging them. Elastomers are the default choice because they provide friction, conformity, and sealing, but the correct selection depends on a combination of hardness, pad geometry, polymer chemistry, fluid and temperature exposure, marking and contamination behavior, and regulatory or electrical requirements. Alternatives such as hard thermoplastics, textured metals, foams, and special adhesion methods fill the gaps where elastomers are weak. A disciplined workflow of defining part, duty, and environment, shortlisting by mechanism and chemistry, measuring friction and marking on real parts, and life testing before release gives dependable results. Scheduled pad replacement is part of the design because contact materials are consumables.

**Next Steps**

- Build a pad and cup selection sheet for your parts that records surface, fluids, temperature, allowable pressure, and measured friction for each candidate material.
- Set up a repeatable friction and marking test rig and log results against pressure, contamination, and aging.
- Define replacement intervals and inspection criteria (hardness, wear, leak rate, bond integrity) and track them against actual production data.

**Related Topics**

- Vacuum Gripper Design and Vacuum Generator Sizing
- Friction Gripper Force Calculation and Safety Factors
- Soft Robotic Grippers and Hyperelastic Material Modeling
- Engineering Plastics and Composites for Structural Tooling
- Coatings and Surface Treatments for Wear and Release
- ESD, Cleanroom, and Vacuum-Compatible Tooling
- Hygienic and Washdown Design for Food and Pharmaceutical Grippers
- Adhesive and Vulcanized Bonding of Elastomers to Metal
- Tactile Sensing and Sensorized Fingertips
- Elastomer Aging, Fatigue, and Lifetime Prediction