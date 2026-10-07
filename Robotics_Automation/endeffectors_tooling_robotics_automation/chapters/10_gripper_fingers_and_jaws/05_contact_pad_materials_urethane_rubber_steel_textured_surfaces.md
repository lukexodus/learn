## Contact Pad Materials (Urethane, Rubber, Steel, Textured Surfaces)


### Overview

A **contact pad** (also called a fingertip pad, gripping insert, jaw liner, or wear pad) is the replaceable element on a gripper finger that touches the workpiece. The finger body provides stiffness and mounting geometry; the pad provides the interface properties: friction, compliance, wear resistance, marking behavior, chemical and thermal compatibility, cleanliness, and electrical characteristics. Choosing the pad material is often the fastest and cheapest way to change grasp performance, because it can raise or lower holding force, protect finished surfaces, or extend tooling life without redesigning the finger.

Four families cover most industrial applications:

1. **Urethane (polyurethane, PU)**: tough elastomers in a wide hardness range with high abrasion resistance and good friction.
2. **Rubber and other elastomers** (nitrile, silicone, EPDM, neoprene, fluoroelastomer, natural rubber): softer, highly compliant, high-friction surfaces with material-specific chemical and temperature limits.
3. **Steel** (hardened tool steel, stainless steel, carbide inserts, coated steel): rigid, wear-resistant, high-load contacts for hot, abrasive, or heavy applications.
4. **Textured surfaces** (knurling, serrations, teeth, diamond grit, laser texture, molded patterns, micro-structures): a surface treatment applicable to most base materials that raises effective friction or provides mechanical engagement.

**Key Points**

- The pad governs the **coefficient of friction**, **contact pressure distribution**, **marking risk**, **wear life**, and **positional stiffness**. These properties conflict: soft pads give high friction and low marking but lower stiffness and shorter life; hard pads give stiffness and life but higher pressure and marking risk.
- Friction is not a material constant. It depends on the pair of surfaces, roughness, pressure, temperature, speed, and contamination (oil, coolant, dust, moisture).
- Elastomer pad stiffness depends strongly on geometry (thickness and the shape factor), not only on hardness.
- Every value in this item is indicative. Confirm against supplier data sheets and with production-part tests, especially for friction and pressure limits.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Contact pad / insert | Replaceable surface element mounted on the finger |
| Shore hardness (A, D) | Indentation hardness of elastomers and plastics; Shore A for soft to medium, Shore D for hard materials |
| Durometer | Instrument for Shore hardness |
| Coefficient of friction ($\mu$) | Ratio of friction force to normal force; static $\mu_s$ and kinetic $\mu_k$ differ |
| Compression set | Permanent deformation of an elastomer after sustained compression |
| Shape factor ($S_f$) | Loaded area divided by free (bulge) area of a bonded elastomer layer; governs compressive stiffness |
| Abrasion resistance | Resistance to material loss from rubbing |
| Tear strength | Resistance of an elastomer to crack growth |
| Modulus ($E$) | Elastic stiffness; for elastomers it depends on hardness and strain rate |
| Hysteresis | Energy lost in a loading cycle; contributes to friction and damping in elastomers |
| Marking | Visible or measurable surface damage or transfer from the pad to the part |
| Knurl | Pattern of pyramids or ridges cut or rolled into a surface |
| Serration | Ridged or toothed surface, typically linear |
| Grit coating | Abrasive particles (carbide, diamond) bonded to a surface |
| Transfer | Material moved from pad to part (or vice versa), for example rubber residue or metal smear |

---

### Friction and Contact Fundamentals

#### Friction Regimes

For most engineering surfaces, the friction force satisfies Amontons' law at first approximation:

$$F_t \le \mu_s N$$

For hard, rough pairs (steel on steel), friction arises from asperity contact and adhesion. For elastomers, two mechanisms add:

- **Adhesion**: molecular attraction at the contact interface, important on clean, smooth surfaces, and significant in dry conditions.
- **Hysteresis (deformation)**: energy dissipated as the elastomer deforms around surface asperities during sliding; dominant on rough surfaces.

An approximate decomposition is:

$$\mu \approx \mu_{adh} + \mu_{hys}$$

Elastomer friction also depends on contact pressure: the real contact area for soft materials rises with load sublinearly, so $\mu$ often **decreases** as pressure increases, and it decreases with wet or oily contamination [Inference: typical trends; verify for the specific material and finish].

#### Friction Required for a Grasp

The friction requirement follows from the load and safety factor:

$$\mu_{req} = \frac{m (g + a)\, S}{n\, F_G}$$

For a chosen grip force $F_G$ per finger with $n$ contacts, the pad must deliver at least $\mu_{req}$ under worst-case conditions (lowest friction, contaminated surface).

**Example**: $m = 2\,\text{kg}$, $a = 6\,\text{m/s}^2$, $S = 2$, $n = 2$, and $F_G = 80\,\text{N}$:

$$\mu_{req} = \frac{2 \times 15.81 \times 2}{2 \times 80} = \frac{63.2}{160} = 0.40$$

A smooth steel pad on oily steel ($\mu \approx 0.05$ to 0.15) cannot meet this; a urethane or textured pad might, while a dry rubber pad on clean metal ($\mu \approx 0.6$ to 1.0) would exceed it under dry conditions but must be verified when oil is present.

#### Effect of Contamination

Fluids act as lubricants, and their effect can be severe. Typical qualitative behavior on hard surfaces:

- Oil and coolant films reduce friction to a fraction (often one third or less) of dry values for smooth surfaces.
- Textured or grooved surfaces can penetrate or displace the film, retaining some grip.
- Porous or absorbent pad materials may soak up fluids and change properties (swelling, softening).
- Water can lower friction on some polymers and raise it on some elastomers (through increased adhesion) depending on the pair [Unverified: material-specific].

Design for the worst realistic condition, and test with the actual contaminant.

#### Contact Pressure and Compliance

For a soft pad of thickness $t_p$ and effective compressive modulus $E_c$ under nominal pressure $p$, the compressive strain is approximately:

$$\varepsilon = \frac{p}{E_c}, \qquad \delta_p = \varepsilon\, t_p$$

For a **bonded elastomer layer** loaded in compression, the effective compressive modulus is much larger than the material's Young's modulus because lateral bulging is restrained. A common approximation for a bonded rubber layer:

$$E_c \approx E_0 \,(1 + 2 k S_f^2)$$

where $E_0$ is the material's Young's modulus, $k$ is a material constant (about 0.5 to 1 depending on hardness), and $S_f$ is the shape factor $= \dfrac{\text{loaded area}}{\text{force-free (bulge) area}}$. For a rectangular pad of loaded area $A = w \ell$ and thickness $t_p$, the bulge area is $2 (w + \ell) t_p$, so:

$$S_f = \frac{w \ell}{2(w+\ell)\, t_p}$$

**Example**: A polyurethane pad 20 mm × 20 mm × 3 mm (Shore A 70, $E_0 \approx 6\,\text{MPa}$, $k \approx 0.6$):

$$S_f = \frac{0.020 \times 0.020}{2 \times 0.040 \times 0.003} = \frac{4\times10^{-4}}{2.4\times10^{-4}} = 1.67$$



$$E_c \approx 6\,(1 + 2 \times 0.6 \times 1.67^2) = 6 \,(1 + 3.35) = 26\,\text{MPa}$$

Under a nominal pressure of 1 MPa, strain is about $1/26 = 3.8\%$ and deflection about $0.115\,\text{mm}$. A thin, wide pad is many times stiffer than the material's modulus suggests, and a thick, narrow pad is far softer. This is why pad geometry is a design variable comparable to the material choice [Inference: approximate relation; use supplier or test data for critical designs].

The pad's stiffness in series with the finger stiffness gives the total contact stiffness:

$$\frac{1}{k_{total}} = \frac{1}{k_p} + \frac{1}{k_f}, \qquad k_p = \frac{E_c A}{t_p}$$

Pad compliance lowers positional stiffness, but it evens out pressure across a non-flat or slightly misaligned contact.

---

### Urethane (Polyurethane) Pads

#### Material Characteristics

Polyurethanes are block copolymers of soft (polyol) and hard (isocyanate/chain extender) segments. Grades are tunable over a very wide hardness range, from Shore 20A gels to Shore 75D rigid plastics, and two chemistries dominate:

| Type | Characteristics |
| --- | --- |
| Polyester-based PU | High tensile strength, tear and abrasion resistance, good oil and fuel resistance; poorer hydrolysis resistance (degrades in hot, humid, or aqueous conditions) |
| Polyether-based PU | Better hydrolysis and microbial resistance, better low-temperature flexibility; lower oil resistance and slightly lower mechanical strength |

Manufacturing options: **cast urethane** (liquid casting, the most common for pads and custom inserts, giving excellent wear properties), **thermoplastic polyurethane (TPU)** (injection molded, extruded, or 3D printed), and **millable urethane**.

#### Typical Properties

| Property | Typical range (indicative) |
| --- | --- |
| Hardness | Shore 60A to 95A for most gripping pads; 40D to 75D for harder inserts |
| Dry friction on steel | About 0.5 to 1.0 (soft grades higher) |
| Working temperature | Roughly −30 to +80 °C for general grades; specialty grades to about 100 to 120 °C [Unverified: grade-specific] |
| Abrasion resistance | Excellent, often the best among elastomers |
| Tear and cut resistance | Excellent |
| Oil and grease resistance | Good (polyester grades better) |
| Compression set | Moderate; increases with temperature |
| Hydrolysis | Polyester grades susceptible to hot water and steam |

#### Advantages

- Excellent combination of friction, toughness, and wear resistance.
- Wide hardness range for tuning compliance versus positional stiffness.
- Cast to complex shapes (cradles, V-profiles, textured faces), with bonded or mechanically retained inserts.
- Good resistance to oils and many solvents, useful in machine-tending environments.
- Non-marking on many finished surfaces when clean.

#### Limitations

- Temperature limits: softens and creeps above about 80 °C for general grades; degrades with prolonged heat.
- Hydrolysis of polyester grades in wet, warm environments.
- Compression set and creep under sustained load, which changes the pad over time and reduces grip force if the gripper is position-controlled.
- Can pick up dirt, chips, and swarf that embed and cause marking.
- Some grades attract dust through static charge, and pads may not be ESD-safe unless specified.
- Can transfer color or plasticizer to sensitive surfaces (verify for cosmetic or cleanroom parts).

#### Selection Guidance

- **Shore 60A to 75A**: highly compliant, best for fragile or irregular parts and gentle grips; lower positional stiffness.
- **Shore 80A to 90A**: general-purpose gripping pads; good balance of friction and stiffness.
- **Shore 95A to 60D**: stiff, wear-resistant; used where positional accuracy matters and pad thickness is small.
- **Thickness**: 1 to 5 mm typical. Thin pads (with high shape factor) are stiff; thick pads are compliant. Bond or retain positively to avoid peeling.

---

### Rubber and Other Elastomer Pads

#### Elastomer Families

| Elastomer | Key properties | Typical limits | Typical use |
| --- | --- | --- | --- |
| Natural rubber (NR) | Highest resilience and dry friction, good tear strength | Poor oil, ozone, and weather resistance; about −50 to +70 °C | Dry, clean handling; packaging |
| Nitrile (NBR) | Good oil, fuel, and hydraulic-fluid resistance, good abrasion resistance | Poor ozone and weather resistance; about −30 to +100 °C | Machining, oily parts, hydraulic environments |
| Hydrogenated nitrile (HNBR) | Better heat and chemical resistance than NBR | To about 150 °C | Hotter, oily environments |
| Silicone (VMQ) | Wide temperature range, inert, low compression set at heat, food and medical grades, high friction on smooth surfaces | About −60 to +200 °C; low tear and abrasion strength; swells in some oils | Food, medical, semiconductor, high-temperature soft handling |
| EPDM | Excellent ozone, weather, steam, and water resistance | Poor resistance to mineral oils | Washdown, water, brake fluid contexts |
| Neoprene (CR) | Balanced oil, weather, and flame resistance | About −40 to +100 °C | General purpose |
| Fluoroelastomer (FKM/Viton) | Excellent chemical and heat resistance | Poorer low-temperature; higher cost; about −20 to +200 °C | Aggressive chemicals, hot oil |
| Styrene-butadiene (SBR) | Good abrasion resistance, low cost | Poor oil resistance | General non-oily service |
| Thermoplastic elastomers (TPE/TPV) | Moldable, recyclable, wide hardness range | Lower heat resistance | Molded, cost-sensitive pads |
| Foam rubber, sponge, and closed-cell foams | Very compliant, low contact pressure | Low positional stiffness, wear, compression set | Fragile, irregular, or porous items |

Temperature values are indicative and grade-dependent.

#### Rubber Behavior in Gripping

- Very high friction on clean, dry, smooth surfaces (friction coefficient often 0.8 to 1.2 or higher for soft grades on glass or polished metal) [Unverified: strongly condition-dependent].
- Friction drops sharply with lubrication; the pad may hydroplane on a thin oil film.
- Conformability lets the pad adapt to surface irregularities, spreading load and reducing peak pressure.
- Tackiness, particularly for soft silicone and natural rubber, may cause parts to stick on release (adhesion). Design in release (blow-off, positive stripper, or lower tack surface treatments).
- Compression set and hardening with age, heat, ozone, or chemicals change grip performance; inspect on a schedule.
- Wear can generate particles, which is undesirable in cleanrooms unless the material is qualified.

#### Hardness Selection

| Shore A range | Behavior | Typical use |
| --- | --- | --- |
| 20 to 40 | Very soft, gel-like | Delicate parts, food, irregular shapes |
| 40 to 60 | Soft | General soft gripping, medium friction |
| 60 to 80 | Medium | Balanced pads |
| 80 to 95 | Firm | Wear-resistant, higher positional stiffness |

Soft pads increase real contact area and friction but wear faster and may extrude at edges if unsupported. A retaining recess (pocket) that supports the pad's sides increases stiffness and prevents extrusion.

#### Cleanroom, Food, and Medical Considerations

- Use certified grades (FDA 21 CFR 177.2600 for rubber articles in food contact in the US, EU 1935/2004 and related regulations, USP Class VI for medical) as required; verify the current regulations for the application.
- Silicone and specific white or blue metal-detectable TPE grades are common in food handling.
- Low-outgassing, low-particulate materials for semiconductor and vacuum use.

---

### Steel Pads and Hard Contacts

#### Material Options

| Material | Hardness (indicative) | Properties | Use |
| --- | --- | --- | --- |
| Mild steel (low carbon) | About 120 to 180 HB | Cheap, machinable, low wear resistance, rusts | Prototypes, low-duty |
| Medium-carbon and alloy steels (1045, 4140), through-hardened | 28 to 50 HRC | Strong, good wear resistance | General heavy-duty fingers |
| Tool steels (A2, D2, O1, S7), hardened | 55 to 62 HRC | High wear resistance, retain serrations | Serrated pads, high-wear contacts |
| Case-hardened steels (8620, carburized) | Surface 58 to 62 HRC, tough core | Wear-resistant surface, shock-tolerant core | Heavy-duty, impact conditions |
| Stainless steel (304, 316) | About 150 to 250 HB (work-hardened higher); 17-4PH up to 40+ HRC | Corrosion resistance, hygiene | Food, medical, washdown |
| Tungsten carbide inserts or grit | 1400 to 2000+ HV | Extreme wear resistance, brittle | Abrasive parts, long-life contacts |
| Ceramic (alumina, zirconia) | Very hard | Electrical insulation, wear and chemical resistance, brittle | Electrical isolation, hot or corrosive service |
| Bronze / brass | 60 to 150 HB | Soft metal that protects harder parts, self-lubricating grades | Protecting ground or finished steel |
| Aluminum (anodized) | Anodize about 60 HRC surface | Light, can be non-marring on some parts | Lightweight pads |
| Coated steel (nitride, DLC, chrome, TiN) | Coating hardness 1000 to 3000 HV | Wear or corrosion resistance, tuned friction | Enhanced life |

#### Characteristics

- **High stiffness**: excellent location accuracy, minimal pad compliance.
- **High wear resistance** when hardened: pads keep their geometry for millions of cycles.
- **Temperature capability**: usable at several hundred °C, suited to forging, casting, and heat-treated parts (with attention to the temper temperature of the steel).
- **Low friction on smooth surfaces, especially when oily** ($\mu$ about 0.1 to 0.25), so smooth steel pads rely on high clamp force or geometry.
- **High contact pressure**: little conformability, especially with line or point contact.
- **Marking risk**: hard pads on softer or finished parts indent or scratch; galling between similar metals (especially stainless on stainless) can occur under sliding.

#### Contact Stress Check for Hard Pads

Contact between a rigid pad and a curved or rough part follows Hertz theory. For a flat steel pad against a cylinder (radius $R$, length $\ell$, load $N$):

$$b = \sqrt{\frac{4 N R}{\pi \ell E^*}}, \qquad p_{max} = \frac{2N}{\pi b \ell}$$

**Example**: $N = 300\,\text{N}$, $R = 15\,\text{mm}$, $\ell = 20\,\text{mm}$, steel on aluminum ($E_1 = 210$ GPa, $\nu_1 = 0.3$; $E_2 = 70$ GPa, $\nu_2 = 0.33$):

$$\frac{1}{E^*} = \frac{0.91}{210\times10^9} + \frac{0.891}{70\times10^9} = 4.33\times10^{-12} + 1.273\times10^{-11} = 1.706\times10^{-11} \Rightarrow E^* = 58.6\,\text{GPa}$$



$$b = \sqrt{\frac{4 \times 300 \times 0.015}{\pi \times 0.020 \times 5.86\times10^{10}}} = \sqrt{\frac{18}{3.68\times10^{9}}} = 7.0\times10^{-5}\,\text{m}$$



$$p_{max} = \frac{600}{\pi \times 7.0\times10^{-5} \times 0.020} = \frac{600}{4.40\times10^{-6}} = 1.36\times10^{8}\,\text{Pa} \approx 136\,\text{MPa}$$

A peak pressure of 136 MPa approaches or exceeds the yield strength of many aluminum alloys (for 6061-T6, yield about 275 MPa, but for softer grades or cast aluminum, 100 to 150 MPa), so it risks local denting. A urethane or bronze pad would reduce the peak pressure substantially [Inference: order of magnitude; verify by test].

#### Steel Pad Use Cases

- Hot forging and foundry handling (hardened or heat-resistant alloys, cooled if necessary).
- Heavy castings, forgings, and steel bar handling where surface finish is not critical.
- Abrasive environments (chips, sand, scale).
- Clamping for machining or welding fixtures where positional stiffness and heat tolerance dominate.
- Interfaces requiring electrical conductivity or ground continuity (carbide or metal pads) [Inference: verify per application].

---

### Textured Surfaces

Texture changes the effective friction of a pad without changing its base material. It can act by **mechanical interlocking** (indenting into the part), **increasing real contact pressure at asperity tips**, **channeling lubricant away from the contact**, or **increasing the effective contact stiffness of soft materials**.

#### Texture Types

| Texture | Description | Mechanism | Best for | Risks |
| --- | --- | --- | --- | --- |
| Knurling (diamond, straight) | Pyramid or ridge patterns rolled or cut | Indentation into softer or rough parts | Forgings, castings, bars, unfinished parts | Marks and burrs; embeds chips; not for finished surfaces |
| Serrations / teeth (linear, pyramidal) | Sharper ridges, often on hardened jaw inserts | Positive bite; high effective friction | Rough stock, chucks, heavy loads | Marks and deforms soft or thin parts |
| Diamond or carbide grit coating | Hard abrasive particles bonded to metal | Micro-indentation, high friction on hard smooth surfaces | Hard, smooth, or oily metal parts | Scratching; wear-out of grit; contamination by particles |
| Sandblasted / shot-peened / bead-blasted | Random roughness | Increased asperity engagement | Moderate friction gain, cosmetic tolerance varies | Roughness changes over wear |
| EDM or laser-textured | Controlled micro-patterns (dimples, grooves) | Tailored friction and fluid drainage | Oily or wet parts, precision | Cost; wear of pattern |
| Molded or cast patterns on elastomer (ribs, pyramids, dots, waffle) | Raised features on soft pads | Lower contact area with local compliance, fluid drainage, resists suction and sticking | Wet, oily, or smooth parts; release aid | Feature wear; dirt retention |
| Grooved elastomer with channels | Drainage channels | Squeezes out fluid | Oil-coated parts | Reduced contact area on clean parts |
| Fabric-backed or flock surfaces | Fibers on pad face | Non-marking, moderate friction | Delicate, polished parts | Fiber wear, contamination |
| Micro-structured dry-adhesive (gecko-inspired) | Micro-pillars or wedges | Van der Waals adhesion | Smooth, flat, clean parts, vacuum | Clean-surface dependent, limited load [Inference: specialized use] |
| Hook-like or mesh interfaces | Interlocking elements | Mechanical engagement | Textiles, foams, composites | Part-specific, can snag |

#### Effect of Texture on Effective Friction

For penetrating textures (teeth, knurls) on a softer part, the tangential resistance comes from **plowing** and local shear of the part material rather than pure friction. An approximate contact model gives an effective coefficient:

$$\mu_{eff} \approx \mu_0 + \mu_{plow}$$

where $\mu_{plow}$ depends on the indentation depth and geometry. For a wedge-shaped asperity of half-angle $\theta_a$ (measured from the surface normal) plowing a softer material, the plowing contribution is approximately $\mu_{plow} \approx \tan\theta_a \cdot \dfrac{2}{\pi}$ for a rigid conical asperity [Inference: idealized rigid-plastic model; real values depend on material and depth]. Sharper, deeper teeth give higher grip and more damage.

#### Penetration Depth and Marking

To estimate whether serrations will mark a part, compare the nominal pressure on the tooth tips to the part's hardness $H$ (Brinell or Vickers, converted to MPa). The indentation depth stabilizes when the applied load per tip equals $H \times$ (projected area of indentation). For $n_t$ teeth sharing a normal force $N$, with each tooth a pyramid of included angle $2\theta_p$ and penetration depth $d_i$:

$$N = n_t \, H \, A_{proj}, \qquad A_{proj} = 4 d_i^2 \tan^2\theta_p \; \text{(square pyramid, approx.)}$$

so:

$$d_i = \sqrt{\frac{N}{4 n_t H \tan^2\theta_p}}$$

**Example**: $N = 200\,\text{N}$ over $n_t = 100$ teeth, part hardness $H = 1000\,\text{MPa}$ (mild steel about 100 to 150 HB, roughly 1000 to 1500 MPa), pyramid half-angle $\theta_p = 45°$ ($\tan^2 = 1$):

$$d_i = \sqrt{\frac{200}{4 \times 100 \times 1\times10^{9} \times 1}} = \sqrt{5\times10^{-10}} = 2.2\times10^{-5}\,\text{m} = 0.022\,\text{mm}$$

A 22 µm indentation depth is negligible for a rough forging but is visible on a polished or ground finish. On aluminum with $H = 300\,\text{MPa}$, depth increases to about 0.04 mm. Use the estimate to decide whether texture is allowed for a part's surface specification [Inference: simplified plastic-indentation model; verify by test].

#### Texture on Elastomer Pads

Ribs, pyramids, and dots on soft pads change the contact mechanics: raised features deform under load, concentrating contact pressure locally (raising local friction through hysteresis and adhesion), while valleys allow fluid escape and reduce suction sticking. The optimum geometry depends on part surface and fluid; testing is the reliable approach.

---

### Material Comparison

| Property | Urethane | Rubber / Elastomers | Steel (hardened) | Textured (metal) | Textured (elastomer) |
| --- | --- | --- | --- | --- | --- |
| Dry friction on metal | 0.5 to 1.0 | 0.6 to 1.2 | 0.15 to 0.3 (smooth) | 0.3 to 0.6+ (with indentation) | 0.6 to 1.0+ |
| Oily friction | Moderate (falls to about 0.2 to 0.4) | Low to moderate; drops sharply | Very low (0.05 to 0.15) | Better than smooth (0.2 to 0.4) | Improved with drainage channels |
| Contact stress | Low | Very low | High | Very high at tips | Low to moderate |
| Marking risk | Low | Very low | High | High | Low |
| Positional stiffness | Moderate | Low | Very high | Very high | Moderate |
| Wear life | Excellent among elastomers | Fair to good | Excellent | Good; texture wears down | Fair |
| Max temperature (typical) | 80 to 100 °C | 70 to 200+ °C by type | Several hundred °C | Several hundred °C | Elastomer-limited |
| Chemical/oil resistance | Good (polyester) | Type-dependent | Excellent (stainless best for corrosion) | Excellent | Type-dependent |
| Cost | Low to moderate | Low to moderate | Moderate | Moderate to high | Moderate |
| Typical use | General machine tending, gentle grips | Fragile, irregular, wet or food handling | Heavy, hot, abrasive | Rough, forged, oily metal | Wet, oily, smooth parts |

All friction, temperature, and life values above are indicative ranges rather than guarantees.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="100%" role="img" aria-label="Contact pad material families and trade-offs (svg_diagram)">
<title>Contact Pad Materials and Trade-Offs (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" stroke="#999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial" font-size="18" font-weight="bold">Contact Pad Materials and Trade-Offs (svg_diagram)</text>


<text x="150" y="62" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Urethane pad</text>

<rect x="60" y="85" width="40" height="100" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="100" y="95" width="16" height="80" fill="`#f7d774`" stroke="`#a37c00`" stroke-width="2" />

<rect x="124" y="95" width="60" height="80" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<text x="150" y="205" text-anchor="middle" font-family="Arial" font-size="11">tough, moderate compliance</text>

<text x="150" y="220" text-anchor="middle" font-family="Arial" font-size="11">mu 0.5 to 1.0 dry</text>



<text x="450" y="62" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Rubber / silicone pad</text>

<rect x="360" y="85" width="40" height="100" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<path d="M400,95 Q422,100 418,130 Q422,160 400,175 Z" fill="`#9ad19a`" stroke="`#1e7a34`" stroke-width="2" />

<circle cx="470" cy="135" r="34" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<path d="M418,130 Q432,135 436,135" fill="none" stroke="`#1e7a34`" stroke-width="2" />

<text x="450" y="205" text-anchor="middle" font-family="Arial" font-size="11">very compliant, low stress</text>

<text x="450" y="220" text-anchor="middle" font-family="Arial" font-size="11">high friction, lower stiffness</text>



<text x="750" y="62" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Steel serrated pad</text>

<rect x="660" y="85" width="40" height="100" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<polyline points="700,95 708,105 700,115 708,125 700,135 708,145 700,155 708,165 700,175" fill="none" stroke="#333" stroke-width="2" />

<rect x="708" y="95" width="70" height="80" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<text x="750" y="205" text-anchor="middle" font-family="Arial" font-size="11">rigid, hot and abrasive duty</text>

<text x="750" y="220" text-anchor="middle" font-family="Arial" font-size="11">bites in: high grip, marks part</text>



<text x="450" y="268" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Relative trade-offs (qualitative)</text>

<text x="60" y="300" font-family="Arial" font-size="11">Friction (clean, dry)</text>

<rect x="250" y="288" width="120" height="14" fill="`#f7d774`" stroke="`#a37c00`" />

<rect x="250" y="306" width="160" height="14" fill="`#9ad19a`" stroke="`#1e7a34`" />

<rect x="250" y="324" width="60" height="14" fill="`#c9d6e8`" stroke="`#1f4e9c`" />

<text x="420" y="299" font-family="Arial" font-size="10">urethane</text>

<text x="420" y="317" font-family="Arial" font-size="10">rubber</text>

<text x="420" y="335" font-family="Arial" font-size="10">smooth steel</text>

<text x="520" y="300" font-family="Arial" font-size="11">Positional stiffness / heat</text>

<rect x="700" y="288" width="80" height="14" fill="`#f7d774`" stroke="`#a37c00`" />

<rect x="700" y="306" width="40" height="14" fill="`#9ad19a`" stroke="`#1e7a34`" />

<rect x="700" y="324" width="170" height="14" fill="`#c9d6e8`" stroke="`#1f4e9c`" />

<text x="60" y="375" font-family="Arial" font-size="11">Part-marking risk (lower is gentler)</text>

<rect x="250" y="363" width="50" height="14" fill="`#f7d774`" stroke="`#a37c00`" />

<rect x="250" y="381" width="25" height="14" fill="`#9ad19a`" stroke="`#1e7a34`" />

<rect x="250" y="399" width="170" height="14" fill="`#c9d6e8`" stroke="`#1f4e9c`" />

<text x="520" y="375" font-family="Arial" font-size="11">Wear life</text>

<rect x="700" y="363" width="130" height="14" fill="`#f7d774`" stroke="`#a37c00`" />

<rect x="700" y="381" width="80" height="14" fill="`#9ad19a`" stroke="`#1e7a34`" />

<rect x="700" y="399" width="170" height="14" fill="`#c9d6e8`" stroke="`#1f4e9c`" />

<text x="450" y="445" text-anchor="middle" font-family="Arial" font-size="11">Yellow = urethane, green = rubber, blue = steel. Bar length is an illustrative ranking, not measured data.</text>

</svg>

---

### Attachment and Mechanical Design of Pads

#### Retention Methods

| Method | Description | Pros | Cons |
| --- | --- | --- | --- |
| Screws / bolts through pad | Direct fastening | Simple, replaceable | Local stress; screw heads must be recessed; sealing gaps |
| Backing plate + screws | Elastomer bonded to metal plate, plate bolted to finger | Even load, easy replacement, prevents peeling | Adds thickness and mass |
| Adhesive bonding (cyanoacrylate, epoxy, urethane adhesive, pressure-sensitive adhesive) | Glue to finger | Low profile, no fasteners | Peel failures in shear or heat; surface preparation critical; harder to replace |
| Vulcanizing / molding to metal | Elastomer bonded during manufacture | Very strong bond | Requires manufacturing tooling; replacing is a swap of the whole insert |
| Dovetail or T-slot retention | Mechanical capture in a groove | Tool-free replacement possible | Requires precise geometry; risk of creep and looseness |
| Snap-in or clip retention | Elastic clips or detents | Fast change | Limited load, wear of retention feature |
| Magnetic retention | Magnets hold steel-backed pads | Very fast changeover | Limited shear capacity; not for large forces or heat |
| Press-fit pins/plugs | Interference fit | Simple | Limited force |

#### Design Rules for Elastomer Pads

- **Support the pad's sides**: constrain elastomer inside a pocket to prevent bulging and extrusion; leave a small relief so the pad can flow under compression without being trapped.
- **Bond or retain against shear**: tangential friction loads try to peel or roll the pad. Ensure the attachment resists the full friction force $F_t = \mu N$ with safety factor.
- **Choose thickness by function**: 1 to 3 mm for stiff, accurate pads; 3 to 10 mm for compliance and conformability.
- **Break the edges** and add fillets to prevent tearing at corners.
- **Provide space for wear**: replaceable pads with visible wear indicators (groove depth, color layer).

#### Shear Load on Bonded Pads

A pad of area $A$ bonded to the finger resists tangential force $F_t$ through shear stress:

$$\tau = \frac{F_t}{A}$$

Adhesive shear strengths vary from about 1 MPa (weak pressure-sensitive adhesives) to over 20 MPa (structural epoxies) [Unverified: product-specific]. For a friction load of $F_t = 0.5 \times 300 = 150\,\text{N}$ on a 20 × 20 mm pad ($A = 400\,\text{mm}^2$): $\tau = 0.375\,\text{MPa}$, comfortably below typical structural adhesive strength but higher than a weak pressure-sensitive tape can carry over time with cyclic and thermal loading. Use safety factors and consider peel (the elastomer's edge lifting under shear and moment).

#### Combined Metal-Elastomer Designs

Hybrid pads combine benefits:

- **Elastomer over hardened steel serrations**: soft pad handles delicate finishing, steel teeth engage when the pad compresses beyond a threshold (a two-stage contact).
- **Steel body with urethane face plates**: rigidity and heat resistance in the structure, gentle contact at the surface.
- **Bronze or brass pads with fluorinated coating**: non-marking yet wear-resistant.
- **Metal mesh or fabric-reinforced elastomer**: stiffer in shear, less creep, longer life.
- **Elastomer with embedded hard particles or fibers**: raise friction and abrasion resistance.

---

### Environmental and Regulatory Considerations

| Environment | Consideration | Material guidance |
| --- | --- | --- |
| Cutting oils, coolant | Swelling, softening, friction loss | Polyester urethane, NBR, HNBR; grooved or textured surfaces; verify compatibility |
| Hydraulic fluids, phosphate esters | Fluid compatibility varies widely | EPDM for phosphate esters; NBR/FKM for mineral oils [Inference: check fluid and elastomer charts] |
| Water, steam, washdown | Hydrolysis, swelling | Polyether urethane, EPDM, silicone; stainless steel |
| High temperature (above 100 °C) | Softening, creep, aging | Silicone, FKM, PEEK, high-temperature polymers, steel, ceramic |
| Hot workpieces (forgings, castings) | Radiant and conductive heat | Steel or ceramic pads with heat shields or cooling; avoid elastomers |
| Cold or cryogenic | Elastomer hardening (glass transition) | Silicone, specific low-temperature grades; verify Tg |
| Cleanroom, vacuum | Particle generation, outgassing | Certified low-particle silicones, PEEK, PTFE; avoid plasticized PVC and generic rubbers |
| Food and pharma | Approved materials, cleanability | FDA/EU compliant silicone, TPU, stainless steel; smooth crevice-free design |
| Electrostatic sensitivity (ESD) | Static generation and discharge | ESD-safe (dissipative) urethane or filled polymers, conductive pads |
| Electrical isolation | Insulation vs conduction | Ceramic, PEEK, urethane for insulation; metal or conductive elastomer for grounding |
| Chemicals, solvents | Swelling, cracking | FKM, PTFE, PEEK, stainless; chemical compatibility charts |
| Radiation (nuclear) | Polymer degradation | Metals, ceramics, radiation-resistant polymers (for example PEEK) [Inference] |
| UV, ozone (outdoor) | Cracking of unsaturated rubbers | EPDM, silicone, polyurethane (some grades); avoid NR and SBR unprotected |
| Magnetic sensitivity | Attraction of ferrous debris | Non-magnetic stainless, bronze, plastics |

---

### Selection Methodology

```mermaid
flowchart TD
    A[Define part material, surface finish, mass, and load case] --> B{Surface can be marked or indented?}
    B -- No: cosmetic or finished --> C[Soft or non-marking pad: urethane, silicone, rubber, POM, bronze]
    B -- Yes: rough or unfinished --> D{Hot, abrasive, or very heavy?}
    D -- Yes --> E[Hardened steel, carbide, or ceramic; serrated or knurled]
    D -- No --> F[Urethane or textured metal depending on grip need]
    C --> G{Oily, wet, or contaminated?}
    F --> G
    E --> G
    G -- Yes --> H[Add texture or drainage grooves; verify fluid compatibility]
    G -- No --> I[Smooth or lightly textured pad]
    H --> J[Check environment: temperature, chemicals, cleanliness, ESD]
    I --> J
    J --> K[Compute required mu and contact pressure; confirm pad meets both]
    K --> L{Meets friction, pressure, positional accuracy, life?}
    L -- No --> A
    L -- Yes --> M[Prototype and test with real parts and contaminants; define wear limits]
```

#### Step-by-Step

1. **Characterize the part**: material, hardness, surface finish, coating, cosmetic requirements, cleanliness, temperature, contamination.
2. **Define the load and required friction**: use $\mu_{req} = m(g+a)S/(nF_G)$ for a feasible grip force $F_G$.
3. **Set constraints**: marking limits, maximum contact pressure, positional accuracy (stiffness), temperature, chemicals, regulatory, ESD.
4. **Shortlist materials**: start with urethane for general duty, elastomers for fragile or wet parts, steel or carbide for hot, heavy, or abrasive, texture where friction must be raised.
5. **Check contact pressure and deformation**: Hertz for hard pads; shape-factor method for elastomers.
6. **Check durability**: expected cycles, abrasive wear, compression set, temperature aging, chemical attack.
7. **Design attachment and replacement**: retention, wear indicators, spares.
8. **Test**: static holding (pull test), dynamic holding at production acceleration, contamination, marking inspection, wear tracking.

---

### Worked Example: Pad Selection for an Oily Aluminum Housing

**Application**: A robot picks machined aluminum housings (mass 1.8 kg, machined surface roughness Ra 0.8 µm, coated with a thin film of water-based coolant) from a CNC machine. Peak robot acceleration 7 m/s² added to gravity in the worst case. Two-finger parallel gripper, two contacts. The gripped faces are non-functional but should not be dented or scratched noticeably. Ambient temperature 20 to 40 °C. Available grip force: up to 150 N per finger. Safety factor $S = 2.5$.

**Step 1: Required friction.**

$$\mu_{req} = \frac{m (g + a) S}{n F_G} = \frac{1.8 \times (9.81 + 7) \times 2.5}{2 \times 150} = \frac{75.6}{300} = 0.25$$

The pad must deliver $\mu \ge 0.25$ on wet aluminum, at 150 N grip force.

**Step 2: Screen materials (wet, coolant-coated).**

| Candidate | Estimated wet $\mu$ on aluminum | Marking risk | Comment |
| --- | --- | --- | --- |
| Smooth hardened steel | 0.08 to 0.15 | Moderate (dents at high pressure) | Fails friction requirement |
| Smooth polished urethane (Shore 85A) | 0.2 to 0.4 | Low | Marginal in the worst case |
| Urethane with molded ribs/pyramids (drainage) | 0.35 to 0.6 | Low | Good |
| Nitrile rubber with grooves, Shore 70A | 0.4 to 0.7 | Very low | Good; check coolant compatibility |
| Diamond-grit steel | 0.4 to 0.7 | High (scratching) | Unsuitable for cosmetic requirement |
| Serrated steel | 0.4+ | High (indentation) | Unsuitable |

Estimates are indicative and must be validated with test coupons.

**Step 3: Chemistry check.** Water-based coolant: polyester urethane is susceptible to hydrolysis over long exposure, particularly warm and alkaline coolants; choose polyether urethane or nitrile rubber, and verify coolant compatibility (coolant additives, biocides, and pH can attack some elastomers).

**Step 4: Select** nitrile (NBR) or polyether urethane pad, Shore 70A to 80A, with a molded pyramid or rib texture (drainage channels), pad thickness 3 mm, bonded to an aluminum backing plate mounted to the finger with two screws.

**Step 5: Contact pressure.** Pad contact area (effective, textured) 20 mm × 30 mm = 600 mm², with 40% real contact from texture (250 mm²):

$$p_{nom} = \frac{150}{600\times10^{-6}} = 0.25\,\text{MPa (nominal)}, \qquad p_{local} \approx \frac{150}{240\times10^{-6}} = 0.63\,\text{MPa}$$

Both are well below dent-causing levels for aluminum, satisfying the marking requirement.

**Step 6: Positional stiffness.** For a Shore 70A pad ($E_0 \approx 4\,\text{MPa}$), area 600 mm², thickness 3 mm: shape factor $S_f = \dfrac{0.020 \times 0.030}{2(0.020 + 0.030) \times 0.003} = \dfrac{6\times10^{-4}}{3\times10^{-4}} = 2.0$; $E_c \approx 4(1 + 2 \times 0.6 \times 4) = 4 \times 5.8 = 23\,\text{MPa}$. Pad compression at nominal pressure of 0.25 MPa: $\varepsilon = 0.25/23 = 1.1\%$, $\delta_p = 0.033\,\text{mm}$ per pad. Good positional stiffness for a soft pad (though texture adds some additional local compliance), so location accuracy is dominated by the gripper and finger, not the pad.

**Step 7: Validation plan.**

- Pull test on wet parts to measure slip force; verify at least $2.5 \times$ the maximum load.
- 50,000-cycle test at production acceleration with coolant; inspect pad wear, texture retention, and any swelling.
- Inspect part surfaces for marks after each 5,000 cycles.
- Verify coolant compatibility by immersion test of pad samples (mass and hardness change within limits).
- Define replacement criteria: texture depth loss over 50%, hardness change beyond ±5 Shore A points, visible tears.

**Conclusion**: The required friction of 0.25 falls between smooth steel (which would fail) and textured elastomer (which passes with margin). The chosen pad has the friction margin needed for wet aluminum, low contact pressure to prevent dents, adequate positional stiffness through geometry (shape factor), and chemistry suited to the coolant.

---

### Wear, Aging, and Maintenance

#### Wear Mechanisms

| Mechanism | Description | Typical materials affected |
| --- | --- | --- |
| Abrasive wear | Hard particles or rough surfaces remove pad material | Elastomers, urethane, softer metals |
| Adhesive wear / galling | Material transfer between mating metals | Stainless-on-stainless, aluminum on steel |
| Fatigue and tearing | Cyclic strain causes crack growth in elastomers | Elastomers at corners and thin sections |
| Compression set and creep | Permanent deformation under sustained load | Rubbers and urethane, especially at elevated temperature |
| Chemical degradation | Swelling, hardening, cracking from fluids, ozone, UV, hydrolysis | Elastomers |
| Contamination embedding | Chips, swarf, and grit embed in soft pads and scratch parts | Soft elastomers |
| Corrosion | Rust or oxidation on steel pads | Carbon steel |
| Texture flattening | Serrations or knurls dulled by wear | Metal textures |

A simple wear model (Archard) predicts material loss volume:

$$V_w = k_w \, \frac{N\, s}{H}$$

where $k_w$ is a dimensionless wear coefficient, $N$ is normal load, $s$ is sliding distance, and $H$ is hardness of the softer surface. Even small sliding (micro-slip at each grasp) accumulates over millions of cycles; a design with less relative motion at the contact (form closure, adequate friction margin, straight approach) lasts far longer [Inference: qualitative use of Archard's law; coefficients vary widely].

#### Inspection and Replacement

- Inspect pads at defined intervals (by cycle count or time) for wear, cuts, embedded debris, swelling, hardening, and bond integrity.
- Track **friction health indicators**: increased closing stroke at a given force (wear), reduced slip force on a test part, or drifting force-current relationships in electric grippers.
- Use **wear indicators** such as color layers, molded depth grooves, or witness marks.
- Keep **spare pads** and record material batch and hardness.
- **Clean** pads periodically (compatible solvents or wipes) to restore friction; avoid solvents that swell or embrittle the pad.
- Replace pads in matched pairs so friction and stiffness stay symmetric.

---

### Testing and Characterization

#### Friction Measurement

- **Inclined-plane test**: place a pad-faced block on the part material and tilt until it slips; $\mu_s = \tan\theta_{slip}$.
- **Pull test on a gripper**: grip a representative part with a known force and pull along the load direction with a force gauge; the slip force gives $\mu_{eff} = F_{slip}/(nF_G)$.
- **Tribometer** (pin-on-disk, block-on-ring, or linear reciprocating) for controlled speed, load, and temperature.
- **Repeat under production conditions**: contaminant type and amount, temperature, part surface finish, pad age.

Record the **minimum** value across repeats, not only the average, and apply the safety factor to the low end.

#### Other Tests

| Test | Purpose |
| --- | --- |
| Shore hardness | Verify grade and monitor aging |
| Compression set (ASTM D395 / ISO 815 methods) | Long-term creep tendency |
| Abrasion (DIN, Taber, or custom) | Wear life ranking |
| Fluid immersion (ASTM D471 / ISO 1817) | Swelling and property change in coolant, oil, cleaner |
| Ozone and UV exposure | Weathering |
| Contact pressure mapping (pressure-sensitive film) | Distribution and edge loading |
| Marking inspection | Visual, profilometer, or gloss measurement on parts after cycles |
| Statistical reliability test | Number of successful grasps to demonstrate a target success rate |

For reliability, zero failures in $N$ trials gives a lower bound on the success probability at confidence $C$:

$$R_{lower} = (1 - C)^{1/N}$$

For example, 300 zero-failure trials support about 99.0% at 95% confidence, and about 30,000 zero-failure trials would be needed for about 99.99%.

---

### Common Pitfalls

- Using catalog or handbook friction values for dry, clean conditions when the actual surface is oily or wet.
- Using a single friction coefficient without checking pressure, temperature, and contamination dependence.
- Choosing a polyester urethane for hot, wet service and suffering hydrolysis.
- Choosing an elastomer without checking compatibility with the process fluid, causing swelling or hardening.
- Ignoring compression set and creep in position-controlled electric grippers, where creep lowers the actual grip force over time.
- Specifying thick soft pads where positional accuracy matters, or thin hard pads where compliance is needed.
- Using serrated or grit surfaces on cosmetic or precision surfaces.
- Not supporting or retaining elastomer pads against shear, causing peeling or rolling.
- Allowing chips to embed in soft pads and scratch the part.
- Selecting stainless steel pads for stainless parts under sliding, and encountering galling.
- Overlooking pad tack and release problems with soft silicone or natural rubber.
- Neglecting ESD, cleanroom, or food-contact requirements when choosing pad materials.
- Failing to define a wear limit and inspection schedule, so friction degrades unnoticed.

---

### Emerging Directions

- **3D-printed pads and custom textures** (TPU, silicone, multi-material printing), enabling part-specific geometry and graded stiffness.
- **Micro- and nano-structured surfaces**, including dry adhesives and directional (anisotropic) friction textures for gentle handling of smooth, delicate parts [Inference: maturity varies; specialized use].
- **Laser and femtosecond texturing** of metal pads for tailored friction and fluid drainage.
- **Smart pads with embedded sensors**: tactile, pressure, temperature, and wear sensing to monitor pad health and grasp quality.
- **Self-healing and low-tack elastomers**, and electroadhesive layers for controllable holding of thin or flat parts [Inference: emerging].
- **Sustainable and recyclable materials**, including bio-based polyurethanes and TPE alternatives.
- **Data-driven material selection** using friction databases and simulation of contact mechanics with measured material models.

---

**Related Topics**

- Finger design principles and contact geometry
- Prismatic, V-shaped, and form-fitting contact surfaces
- Grip force calculation and safety factors
- Friction, adhesion, and tribology of elastomer contacts
- Hertzian contact stress and part protection
- Fingertip sensing, tactile pads, and slip detection
- Vacuum and electroadhesive gripping surfaces
- Elastomer chemistry, aging, and fluid compatibility
- Quick-change pad and insert systems
- Wear analysis and predictive maintenance of gripper tooling