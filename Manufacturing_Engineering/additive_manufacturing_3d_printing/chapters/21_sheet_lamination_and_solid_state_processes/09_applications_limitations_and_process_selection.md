## Applications, Limitations and Process Selection


### Overview

Sheet lamination and solid state additive manufacturing (AM) processes build parts without bulk melting of the feedstock. This group includes:

- **Laminated Object Manufacturing (LOM):** sheets of paper, plastic, or composite are bonded with adhesive and cut to contour layer by layer.
- **Ultrasonic Additive Manufacturing (UAM):** metal foils are welded together by high-frequency (about 20 kHz) ultrasonic oscillation under normal force, usually combined with CNC machining in a hybrid system.
- **Selective Deposition Lamination (SDL) and similar adhesive-bonded sheet processes:** sheets are bonded with selectively applied adhesive and then cut.
- **Cold Spray Additive Manufacturing (CSAM):** metal particles are accelerated in a supersonic gas jet and bond by high-velocity plastic deformation on impact.
- **Additive Friction Stir Deposition (AFSD):** a rotating, consumable feedstock rod is forced through a tool, and frictional heating plasticizes the material for deposition without melting.
- **Friction-based sheet and bar processes** (for example, friction stir additive manufacturing variants and Friction Surfacing).

This topic covers where these processes are used, where they fall short, and how to choose among them (and against fusion-based AM or conventional manufacturing) for a given part.

**Key Points**

- Solid state processes avoid solidification defects (porosity from gas entrapment, hot cracking, columnar grain structure) because the material never fully melts. They usually keep wrought-like or fine-grained microstructure.
- Their distinctive strengths are **dissimilar material joining**, **embedding of components**, **large build volumes**, **high deposition rates** (for AFSD and cold spray), and **low residual stress and distortion**.
- Their characteristic weaknesses are limited geometric freedom, weaker or anisotropic interlayer properties (for UAM and LOM), coarse surface finish, and the need for post-machining.
- Process selection should be driven by **material, geometry, required properties, volume, and cost**, not by a single process preference.

---

### 1. Process Families at a Glance

| Process | Feedstock | Bonding mechanism | Typical materials | Typical role |
| --- | --- | --- | --- | --- |
| LOM (adhesive sheet) | Paper, plastic, or composite sheet with adhesive | Adhesive bonding; laser or blade cutting | Paper, PVC, some composites | Visual models, low-cost prototypes, molds |
| SDL | Paper sheets | Selective adhesive; cutting | Paper (full-color possible) | Color models |
| UAM | Metal foil, about 100–150 µm thick | Ultrasonic solid-state welding | Al, Cu, Ti, Ni, steels, dissimilar combinations | Embedded sensors, heat exchangers, metal-matrix composites, dissimilar joints |
| Cold spray | Metal powder (and some composites or polymers) | Plastic deformation on high-velocity impact | Al, Cu, Ti, Ni alloys, others | Repair, coatings, near-net-shape deposits |
| AFSD | Solid metal bar or rod | Frictional heating and plastic flow | Al, Mg, Cu, steels, Ti, Ni alloys (varies) | Large structures, repair, dissimilar cladding |

[Inference] Machine capabilities, materials qualified, and published property data vary by vendor and by year, so the table summarizes typical patterns rather than guarantees.

```mermaid
flowchart TD
    A[Solid State and Sheet Lamination AM] --> B[Sheet-based]
    A --> C[Particle-based]
    A --> D[Friction-based]
    B --> B1[LOM and SDL: adhesive bonding]
    B --> B2[UAM: ultrasonic welding of foils]
    C --> C1[Cold spray: supersonic particle impact]
    D --> D1[AFSD: friction-stir deposition of rod]
```

---

### 2. Applications

#### 2.1 Embedded sensors and smart structures

UAM bonds metal at low bulk temperature, so fragile elements can be placed inside a part between layers. Examples include metallized optical fibers (such as Fiber Bragg Grating sensors), thermocouples, shape memory alloy wires, and thin-film electronics. The workflow is typically: bond layers, machine a channel, place the element, and bond a covering foil over it.

**Typical uses:** structural health monitoring of aluminum parts, in-situ temperature measurement in tooling, and adaptive composite structures.

#### 2.2 Metal matrix composites and functionally graded structures

Continuous ceramic fibers (for example, silicon carbide) can be laid between foils to form metal matrix composites with higher stiffness or tailored thermal expansion. Because foil layers are separate, the material can change layer by layer, giving **functionally graded** structures such as Al-to-Cu or Cu-to-steel transitions.

The longitudinal modulus estimate for a continuous-fiber composite uses the rule of mixtures:

$$E_c=V_fE_f+(1-V_f)E_m$$

where $V_f$ is the fiber volume fraction, and $E_f$ and $E_m$ are the fiber and matrix moduli. This is an ideal upper bound that assumes perfect bonding and no voids.

#### 2.3 Thermal management and heat exchangers

Hybrid UAM can machine internal channels into a layer and then cover them with a foil, producing **conformal cooling channels** and compact heat exchangers. Copper and aluminum are good candidates because of their conductivity. Metal foil bonding also allows dissimilar pairings, such as copper heat spreaders bonded to aluminum bodies.

**Typical uses:** cold plates for electronics, satellite thermal hardware, tooling with internal cooling, and heat pipe integration.

#### 2.4 Dissimilar material joining

Solid state bonding avoids the brittle intermetallic phases that often form when dissimilar metals are melted together (for example, aluminum-steel or aluminum-titanium). Where bonding temperature stays low, interface growth of intermetallics is limited, though the interface may still form thin reaction layers. [Inference] The degree of intermetallic formation depends on the material pair and the thermal history, and should be verified by metallography for each combination.

#### 2.5 Large-scale deposition and repair (AFSD and cold spray)

- **AFSD:** high deposition rates (reported in the range of several kilograms per hour on larger machines) make it suited to large structural preforms, cladding, and repair with minimal heat-affected zone.
- **Cold spray:** deposits can restore worn or corroded components (for example, dimensional restoration of aluminum or magnesium aerospace parts) and add corrosion-resistant layers, with very low oxidation because particles stay below their melting point.

#### 2.6 Prototyping, tooling, and visualization (LOM and SDL)

- Paper and plastic LOM parts give inexpensive large concept models, form-and-fit checks, and casting patterns.
- Full-color sheet processes produce visual or anatomical models for communication, education, and architecture.
- Laminated composite tooling can be built from stacked sheets for low-volume molding.

#### 2.7 Application summary

| Domain | Representative use | Preferred process |
| --- | --- | --- |
| Aerospace | Smart brackets, thermal hardware, repair | UAM, cold spray, AFSD |
| Energy | Heat exchangers, cladding, repair | UAM, cold spray |
| Electronics | Cold plates, embedded wiring | UAM |
| Automotive and tooling | Cooled tooling, patterns | UAM, LOM |
| Defense and marine | Large structures, repair, dissimilar cladding | AFSD, cold spray |
| Education, design, architecture | Visual models | LOM, SDL |

---

### 3. Advantages Relative to Fusion-Based AM

1. **No melt pool:** avoids solidification cracking, keyhole porosity, and many forms of in-process vaporization loss. Many alloys that are difficult to weld (some high-strength aluminum alloys) are candidates for solid state processing.
2. **Low residual stress and distortion:** lower peak temperatures reduce thermal gradients, so large flat parts and thin features distort less.
3. **Dissimilar materials in one part:** layers of different foils or bars can be joined without a shared melting range.
4. **Embedding:** components that would not survive melting can be placed inside the part.
5. **Scalability:** AFSD and cold spray are not constrained by a powder bed or a sealed inert chamber, so very large parts are feasible.
6. **Microstructure:** UAM and AFSD tend toward fine, equiaxed, recrystallized grains rather than coarse columnar grains. [Inference] Properties vary with alloy and parameter window.

---

### 4. Limitations

#### 4.1 Geometric freedom

- **UAM and LOM** build in planar layers. Overhangs and complex internal cavities are possible mainly via machining and foil bridging, not free-form support structures.
- **Cold spray and AFSD** have limited resolution (on the order of millimeters for AFSD, and a few hundred micrometers to millimeters for cold spray). Fine features and tight internal channels require machining.
- **Wall thickness and aspect ratio** are limited by foil width (UAM) and by tool or nozzle size.

#### 4.2 Mechanical property anisotropy and interlayer bond quality

- UAM interlayer bonding depends on achieving sufficient **Linear Weld Density (LWD)**, the fraction of the interface that is metallurgically bonded:

$$LWD=\frac{L_{bonded}}{L_{total}}\times100\%$$

- Even with high LWD, tensile properties perpendicular to the layers (z-direction) can be lower than in-plane properties, and unbonded regions behave like pre-existing cracks under fatigue. Heat treatment and hot isostatic pressing are sometimes explored to improve bond quality. [Inference] Their effectiveness is material- and process-specific.
- LOM parts are limited by adhesive properties. Paper-based parts are hygroscopic and have low strength and temperature resistance.

#### 4.3 Material restrictions

- **UAM:** works best with ductile, lower-strength foils (aluminum, copper). High-strength alloys such as titanium, steels, and nickel alloys require higher energy and are harder to bond at high LWD. Foil availability in thin gauges is also a constraint.
- **Cold spray:** the particle needs to exceed a **critical velocity** to bond. A common first-order guide is that harder, higher-density materials need higher velocities, which often means helium or high-temperature nitrogen process gas (cost and equipment implications).
- **AFSD:** feedstock is bar or rod, and the process window depends on flow stress and thermal conductivity. Very high-strength or low-conductivity materials can be challenging.

#### 4.4 Surface finish, accuracy, and post-processing

- As-deposited surfaces from AFSD and cold spray are rough and typically need machining.
- UAM hybrid machines can finish layers in place, which gives good accuracy but adds machining time and tool wear.
- LOM parts need decubing (removing the waste matrix), sealing, and finishing, with edge quality depending on cutting method.

#### 4.5 Defects and quality assurance challenges

| Defect | Process | Cause | Detection |
| --- | --- | --- | --- |
| Interlayer voids / low LWD | UAM | Insufficient force, amplitude, or surface preparation | Metallography, ultrasonic C-scan, CT |
| Foil edge gaps | UAM | Imperfect foil overlap | Cross-section inspection |
| Porosity and low cohesion | Cold spray | Low particle velocity or poor powder quality | Metallography, density measurement |
| Kissing bonds, flash, tool wear | AFSD | Parameter drift, feedstock contamination | Ultrasonic inspection, metallography |
| Delamination | LOM | Inadequate adhesive or pressure; moisture | Visual inspection, peel test |

Because defects such as unbonded interfaces can be tight and hard to see, NDT of solid state parts is more demanding than inspection of coarse defects, and certification pathways are less mature than for powder bed fusion.

#### 4.6 Economics

- UAM machines are capital-intensive and have a modest deposition rate, so they suit high-value, low-volume parts.
- Cold spray with helium has high operating cost. Nitrogen reduces cost but narrows the material range.
- AFSD offers high deposition rate but requires large, rigid machines and bar feedstock supply.

---

### 5. Comparison with Other Manufacturing Routes

| Attribute | Solid state / sheet lamination | Powder bed fusion | Directed energy deposition | Conventional machining or casting |
| --- | --- | --- | --- | --- |
| Geometric freedom | Low to moderate | High | Moderate | Low to moderate |
| Dissimilar materials | Excellent | Poor | Good (with graded feed) | Limited |
| Embedding components | Excellent (UAM) | Very difficult | Limited | Not applicable |
| Deposition rate | Low (UAM) to high (AFSD) | Low | Moderate to high | High |
| Residual stress | Low | High | Moderate to high | Low (machining) |
| Microstructure | Fine grain, wrought-like | Fine, anisotropic | Coarse, columnar | Wrought or cast |
| Surface finish | Rough (deposition) | Moderate | Rough | Excellent |
| Maturity and standards | Emerging | Mature | Maturing | Very mature |

---

### 6. Process Selection Methodology

#### 6.1 Selection workflow

```mermaid
flowchart TD
    S[Define part requirements] --> Q1{Embedded sensors or fibers needed?}
    Q1 -- Yes --> UAM[Prefer UAM hybrid]
    Q1 -- No --> Q2{Dissimilar metals or graded transitions?}
    Q2 -- Yes --> Q3{Scale and detail}
    Q3 -- Small, precise, internal channels --> UAM
    Q3 -- Large, coarse --> AFSD[AFSD or cold spray]
    Q2 -- No --> Q4{Repair or coating of existing part?}
    Q4 -- Yes --> CS[Cold spray, AFSD, or DED]
    Q4 -- No --> Q5{Visual or low-load model?}
    Q5 -- Yes --> LOM[LOM or SDL]
    Q5 -- No --> Q6{Complex free-form geometry or high strength?}
    Q6 -- Yes --> PBF[Consider powder bed fusion or DED]
    Q6 -- No --> CONV[Consider conventional or hybrid manufacturing]
```

#### 6.2 Criteria and weighting

A common approach is a weighted decision matrix. For process $j$ with criterion scores $s_{ij}$ and weights $w_i$ (where $\sum w_i=1$):

$$S_j=\sum_{i}w_i\,s_{ij}$$

**Example:** A designer needs an aluminum cold plate with internal serpentine channels and an embedded thermocouple. Candidate processes: UAM, Powder Bed Fusion (PBF), and conventional machining with brazing.

| Criterion | Weight | UAM | PBF | Machining + brazing |
| --- | --- | --- | --- | --- |
| Internal channels | 0.30 | 4 | 5 | 3 |
| Embedded sensor | 0.25 | 5 | 1 | 2 |
| Thermal conductivity of final part | 0.20 | 4 | 3 | 4 |
| Unit cost at low volume | 0.15 | 3 | 3 | 4 |
| Lead time | 0.10 | 4 | 4 | 3 |

Scores use a 1–5 scale (5 is best), and these values are illustrative, not measured.

- UAM: $0.30(4)+0.25(5)+0.20(4)+0.15(3)+0.10(4)=1.20+1.25+0.80+0.45+0.40=4.10$
- PBF: $0.30(5)+0.25(1)+0.20(3)+0.15(3)+0.10(4)=1.50+0.25+0.60+0.45+0.40=3.20$
- Machining + brazing: $0.30(3)+0.25(2)+0.20(4)+0.15(4)+0.10(3)=0.90+0.50+0.80+0.60+0.30=3.10$

UAM scores highest primarily because of the embedded-sensor requirement. If the sensor requirement were removed (weight redistributed), the ranking could change, which shows how sensitive such matrices are to the weights.

#### 6.3 Reference implementation of a weighted screen

```python
import numpy as np

criteria = ["Internal channels", "Embedded sensor", "Conductivity", "Unit cost", "Lead time"]
weights = np.array([0.30, 0.25, 0.20, 0.15, 0.10])
assert abs(weights.sum() - 1.0) < 1e-9

scores = {
    "UAM":                np.array([4, 5, 4, 3, 4]),
    "PBF":                np.array([5, 1, 3, 3, 4]),
    "Machining+brazing":  np.array([3, 2, 4, 4, 3]),
}

results = {name: float(weights @ s) for name, s in scores.items()}
for name, total in sorted(results.items(), key=lambda kv: kv[1], reverse=True):
    print(f"{name:20s} {total:.2f}")

# Simple sensitivity check: perturb weights and count how often each process wins
rng = np.random.default_rng(0)
wins = {name: 0 for name in scores}
N = 5000
for _ in range(N):
    w = rng.dirichlet(np.ones(len(weights)))
    best = max(scores, key=lambda n: w @ scores[n])
    wins[best] += 1
print({k: round(v / N, 3) for k, v in wins.items()})
```

**Output**

```text
UAM                  4.10
PBF                  3.20
Machining+brazing    3.10
```

The second printed line is a dictionary of win fractions from random weights. Its values depend on the random draws and are not reproduced here.

#### 6.4 Quick selection heuristics

- **Needs embedded sensors or fibers:** UAM (or adhesive LOM for low-temperature, low-load applications).
- **Needs dissimilar-metal joints or graded layers:** UAM for compact parts, AFSD or cold spray for large ones.
- **Needs repair or dimensional restoration with minimal heat input:** cold spray, then AFSD or DED.
- **Needs very large deposits at high rate:** AFSD or wire-based DED.
- **Needs a color or visual model:** SDL or paper LOM.
- **Needs complex lattices, thin walls, or fine internal features at high strength:** consider powder bed fusion or DED, not solid state sheet processes.
- **Needs certified flight-critical parts today:** check the qualification status of the process and material, since fusion processes currently have more mature standards. [Inference] This situation is changing and should be checked against current standards and supplier data.

---

### 7. Design for Solid State and Sheet Lamination

1. **Orient layers with loading in mind:** place primary tensile loads in-plane rather than across the layer interfaces.
2. **Use hybrid machining:** design channels and cavities that are cut layer by layer, then closed with foil.
3. **Limit bridged spans:** foil over a wide channel can sag or collapse. Keep channel widths within process guidelines and add supports or filler material.
4. **Provide machining allowance:** add stock on as-deposited surfaces that will be finished.
5. **Plan egress and access:** for embedded elements, design exit paths, strain relief, and inspection windows from the start.
6. **Choose material pairs deliberately:** check galvanic compatibility and thermal expansion mismatch for dissimilar combinations.
7. **Design for NDT:** leave inspectable geometry or sacrificial coupons built alongside the part.

---

### 8. Qualification and Standards Considerations

- Qualification typically requires **process parameter windows, feedstock specifications, in-process monitoring, and destructive test coupons** tied to the part.
- Standards bodies publish general AM guidance (for example, ISO/ASTM 52900 for terminology and the process categories used here: sheet lamination, directed energy deposition, and others). Process-specific standards for solid state methods are less complete than for powder bed fusion. [Unverified] The exact set of published standards for each solid state process changes over time and should be checked directly with the standards organizations.
- Test plans commonly include tensile tests in multiple orientations, peel or shear tests of layer interfaces, fatigue testing, and microstructural characterization.

---

### 9. Worked Example: Selecting a Process for a Repair Task

**Scenario:** An aluminum aerospace housing has a corroded flange. About 1.5 mm of material has been lost over a 60 mm by 40 mm region. The part must keep its heat treatment condition as far as possible, and distortion must be minimal.

**Analysis:**

1. Volume to restore: $60\times40\times1.5=3600\ \text{mm}^3$.
2. Thermal sensitivity: the heat-treated condition is sensitive to high temperature, which argues against fusion-based DED and arc-based repair.
3. Candidate processes: cold spray (low heat input, high bonding via impact), AFSD (higher heat input but solid state), and DED (melting).
4. Property needs: restoring dimension and corrosion protection is the goal, not primary structural load transfer. [Inference] Cold spray deposits generally have lower ductility as-sprayed and might need post-spray treatment if structural performance is required.
5. Decision: cold spray is the preferred first option, followed by machining to final dimension, with adhesion and corrosion testing on witness coupons. If structural load transfer is needed, qualification data and heat treatment options must be evaluated.

---

**Conclusion**

Sheet lamination and solid state AM processes occupy a distinct niche: they excel where low process temperature, dissimilar material joining, component embedding, large-scale deposition, or repair matter more than geometric freedom or fine detail. Their limitations (layer-based geometry, interlayer property variation, roughness, and maturity of standards) mean that they complement rather than replace fusion-based AM and conventional manufacturing. Selecting a process is best done by listing the functional requirements, screening against process capability, and validating the shortlisted option with coupons and non-destructive evaluation. Behavior varies with machine, alloy, and parameter set, so claims here should be confirmed against current supplier data.

**Related Topics**

- Ultrasonic Additive Manufacturing Process Physics and Parameter Optimization
- Laminated Object Manufacturing and Selective Deposition Lamination Workflows
- Cold Spray Additive Manufacturing Fundamentals and Critical Velocity
- Additive Friction Stir Deposition Process Mechanics
- Linear Weld Density Measurement and Interface Characterization
- Metal Matrix Composites and Functionally Graded Materials by Solid State AM
- Hybrid Additive-Subtractive Manufacturing Systems
- Qualification, Certification, and Non-Destructive Evaluation of Additively Manufactured Parts
- Design for Additive Manufacturing Decision Frameworks and Cost Modeling