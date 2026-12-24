## Anodizing, Plating, and Corrosion Protection


### Overview

End-effector tooling operates in environments that attack bare metal: cutting fluids and coolants, washdown water, humid factory air, food acids, cleaning chemicals, plasma and weld spatter, and sweat from handling. It also experiences repeated contact, abrasion, and fretting at jaw faces, tool-changer interfaces, and dowel bores. Surface engineering addresses both problems by adding or converting a thin surface layer that resists corrosion, wear, galling, or electrical and thermal conditions, while the substrate carries the structural load.

Three families dominate tooling work:

- **Conversion coatings and anodizing**, in which the surface of the base metal is chemically or electrochemically converted into a protective layer (aluminum anodizing, black oxide on steel, passivation of stainless steel, chromate and chromate-free conversion coatings).
- **Plating and deposited coatings**, in which a different metal or alloy is deposited onto the part (electroless nickel, electrolytic nickel, hard chrome, zinc and zinc-nickel, and others).
- **Organic and hybrid barrier systems**, such as powder coating, paint, e-coat, and PTFE-impregnated or dry-film lubricant finishes.

Tolerances matter as much as protection. Every process adds, removes, or distorts material, so precision features must be planned for before coating. Specific thicknesses, hardness values, and salt-spray hours below are typical figures from common specifications and shop practice. They vary with alloy, bath chemistry, process control, and supplier, so confirm against the governing specification and the finisher's capability data.

**Key Points**

- Select the finish from the failure mode (corrosion, wear, galling, electrical, cosmetic), the substrate, and the allowed dimensional change together.
- Anodizing applies only to aluminum, magnesium, and titanium. Hard anodize (Type III) grows about half of its thickness into the part and half outward.
- Electroless nickel gives uniform thickness on complex shapes and is a common default for steel and aluminum tooling that needs corrosion and wear resistance.
- Galvanic coupling between dissimilar metals, and coating discontinuities such as pores and scratches, control real-world corrosion behavior.
- Plated high-strength steel can suffer hydrogen embrittlement, so baking after plating is required for susceptible parts.
- Mask or finish-machine datum faces, bores, threads, and electrical contact surfaces.
- Verify the finish with thickness, adhesion, and corrosion tests, and record the results with the tool's traceability file.

### Corrosion Fundamentals for Tooling

Corrosion is an electrochemical process. An anode (where metal oxidizes and dissolves), a cathode (where a reduction reaction such as oxygen reduction occurs), an electrolyte (moisture with dissolved ions), and a metallic path between anode and cathode are all needed. Remove any one and corrosion stops. Coatings work by cutting off the electrolyte (barrier protection), by supplying a sacrificial anode (zinc on steel), or by forming a stable passive layer (chromium oxide on stainless steel, aluminum oxide on aluminum).

**Forms of corrosion that affect tooling**

| Form | Description | Typical Tooling Situation |
| --- | --- | --- |
| Uniform corrosion | Even loss over the surface | Unprotected carbon steel in humid air |
| Galvanic corrosion | The less noble metal corrodes when coupled to a more noble metal in an electrolyte | Aluminum bracket bolted with stainless or plated steel fasteners in a wet cell |
| Pitting | Localized deep attack, often breaking down a passive film | Stainless steel in chloride-bearing washdown water |
| Crevice corrosion | Attack in oxygen-starved gaps | Under gaskets, washers, and clamp interfaces |
| Fretting corrosion | Micro-motion wears protective films and debris oxidizes | Dowel pins, tool-changer faces, press-fit joints |
| Stress corrosion cracking (SCC) | Cracking under tensile stress in a specific environment | Some high-strength aluminum alloys and stainless steels under sustained stress |
| Intergranular corrosion | Attack along grain boundaries | Sensitized stainless steel after welding; some aluminum tempers |
| Hydrogen embrittlement | Hydrogen absorbed during processing or service reduces ductility | High-strength steel fasteners and springs after plating or pickling |

**Galvanic series and design.** Metals are ranked by their corrosion potential in a given electrolyte (commonly seawater, as in the galvanic series tables used by the military and aerospace standards). The farther apart two metals are, the stronger the galvanic driving force. A small anode coupled to a large cathode corrodes quickly, because the whole cathodic current concentrates on a small area. The reverse (small cathode, large anode) is far milder. Designers use this area-ratio effect, for example by choosing fasteners that are slightly more noble or similar to the part, and by coating the cathodic member rather than only the anodic one when only one can be coated, so that a defect in the coating does not create a small anode.

Practical rules:

1. Keep dissimilar metals in the same galvanic group, or isolate them with nonconductive washers, sleeves, gaskets, or sealant.
2. Avoid drawing electrolyte into crevices; use sealant, drainage, and continuous welds.
3. Prefer coatings that match or sit slightly noble to the substrate in the expected environment.
4. Do not rely on a single thin coating to protect a mixed-metal joint in a wet environment.

### Aluminum Anodizing

**What it is.** Anodizing is an electrolytic process in which aluminum is the anode in an acid electrolyte. The surface converts to aluminum oxide, a porous, hard, and electrically insulating layer integral to the base metal, rather than a deposited coating. The porous structure is then sealed to improve corrosion resistance. Because the oxide grows from the surface of the part, it adheres far better than paint or plating.

**Dimensional growth.** The oxide layer grows both into and out of the original surface. For a coating of total thickness $t$, the dimensional change per surface is approximately:

$$\Delta_{surface} \approx +0.5\,t \quad \text{(outward growth)}, \qquad \text{penetration} \approx 0.5\,t$$

For a hole or shaft, diameter changes by twice the per-surface growth. For a 50 µm hard anodize coat:

$$\Delta_{surface} \approx 25\ \mu\text{m}, \qquad \Delta D \approx 50\ \mu\text{m}$$

Many drawings state "dimensions after anodize." If the size is meant to be before anodize, say so clearly and allow for the growth. Rule-of-thumb growth fractions (about 50% out, 50% in) vary by process, alloy, and bath conditions, so confirm with the anodizer for tight-tolerance features.

**Types** (per MIL-A-8625, now maintained as the AMS 2468 and AMS 2469 families, and ISO 7599 and ISO 10074 for decorative and hard anodizing):

| Type / Process | Electrolyte | Typical Thickness | Typical Features | Tooling Use |
| --- | --- | --- | --- | --- |
| Type I (chromic acid) | Chromic acid | About 0.5–2.5 µm | Very thin, low fatigue penalty, minimal dimensional change | Fatigue-critical parts and tight-fit assemblies; use is limited by hexavalent chromium regulations |
| Type II (sulfuric acid) | Sulfuric acid | About 5–25 µm | Good corrosion resistance, dyeable, moderate hardness | General brackets, adapters, cosmetic and color-coded fingers |
| Type IIB (thin sulfuric) | Sulfuric acid | About 2.5–7.5 µm | Thin film replacing Type I in some applications | Parts needing small dimensional change |
| Type III (hard coat) | Sulfuric acid at low temperature, high current density | About 25–75 µm | Hard, wear-resistant, thicker, insulating | Gripper jaws, sliding parts, wear surfaces, tool-changer faces (with masking where needed) |
| Boric-sulfuric and tartaric-sulfuric | Mixed acids | Thin | Chromate-free alternatives for aerospace fatigue-sensitive parts | Specialized applications |

**Hardness and wear.** Hard anodize coatings typically reach hardness in the range of about 400–600 HV (vendor and alloy dependent), far harder than the base aluminum alloy. Wear resistance depends on the alloy: high-copper alloys (2xxx, some 7xxx) and high-silicon casting alloys produce thinner, softer, or more irregular coatings than 5052, 6061, or 6063.

**Alloy considerations**

| Alloy Group | Anodizing Behavior |
| --- | --- |
| 6061, 6063 | Good all-around; clear, uniform films; common for tooling |
| 5052, 5xxx | Good; may show shade variation |
| 7075 | Anodizes well for hard coat but is prone to SCC in some tempers; the film is slightly less uniform |
| 2xxx (copper-bearing) | Harder to anodize; lower corrosion performance; thinner or darker films |
| Cast alloys with high silicon (e.g., A356, AlSi10Mg) | The silicon particles interrupt oxide growth; the finish looks patchy and may be softer; test before committing |
| Welded zones | Filler alloy differs from base alloy, so welded areas often color differently |

**Sealing.** After anodizing, the pores are sealed to improve corrosion resistance and stain resistance:

- **Hot water (hydrothermal) sealing:** converts oxide to hydrated boehmite, which swells and closes pores.
- **Nickel acetate sealing:** commonly used after dyeing; improves corrosion resistance and dye retention.
- **Sodium or potassium dichromate sealing:** traditionally gives excellent corrosion resistance but uses hexavalent chromium and is increasingly restricted.
- **Cold sealing (nickel fluoride):** lower-energy sealing, often followed by additional treatment.
- **PTFE impregnation (a hard coat with PTFE):** gives reduced friction and added lubricity for sliding fingers.

Hard anodize sealing is sometimes omitted or modified when wear resistance and dimensional stability matter more than corrosion resistance. Unsealed or lightly sealed coatings absorb contaminants and are more vulnerable in aggressive environments, so specify sealing explicitly.

**Dyeing and color.** Type II films accept organic and inorganic dyes. Black, red, blue, gold, and clear are common. Color coding of fingers and fixtures is a useful assembly aid. Organic dyes can fade under UV or heat, so check the environment.

**Fatigue and mechanical effects.** Anodic films are brittle compared to the base metal and can crack, which reduces fatigue life, especially for thick hard coatings on highly stressed or cyclically loaded parts. The effect is typically more pronounced for high-strength alloys and thicker coatings [Inference; confirm by fatigue testing for critical parts]. For fatigue-critical or highly cycled members, use thinner coatings, shot peening before anodizing where justified, or alternative treatments, and validate by test.

**Electrical effects.** Anodic films are electrical insulators. This can be beneficial (isolating metals to limit galvanic coupling, protecting against short circuits) or problematic (grounding paths, ESD requirements, electrical contact points). Mask areas that need conductivity, or use a conductive conversion coating such as chromate or chromate-free (e.g., trivalent chromium) conversion coating, per MIL-DTL-5541, which maintains electrical continuity better than anodize.

**Design guidance for anodized tooling**

1. Specify type, class (clear or dyed), minimum thickness, sealing, and whether dimensions are before or after coating.
2. Allow for growth on critical bores, threads, and sliding fits. Typically, tight-tolerance holes are machined slightly oversized to anticipate buildup, or are masked.
3. Mask threads, dowel bores, and datum faces, or re-machine them after coating (re-machining removes the coating locally and destroys the protection there).
4. Provide an electrical contact point for racking. Rack marks are unavoidable; place them on non-cosmetic, non-critical surfaces.
5. Avoid sharp edges. Round to at least a small radius (commonly 0.25–0.5 mm or larger), since sharp corners produce thin, cracked films.
6. Avoid blind holes and trapped crevices that retain process fluid and later weep, or provide vent and drain holes.
7. Use compatible alloys. Avoid mixing cast and wrought alloys in a cosmetic assembly.

**Anodizing other metals.** Titanium anodizing produces colored interference films (no dye) used for identification and light wear protection. Magnesium anodizing (e.g., Tagnite, Anomag) provides improved corrosion protection but is a specialized process for magnesium-alloy tooling.

### Electroless Nickel and Other Plating

**Electroless nickel (EN).** Electroless nickel is deposited by an autocatalytic chemical reaction, with no applied current. The coating is a nickel-phosphorus (or nickel-boron) alloy. Because the deposit does not depend on current distribution, thickness is uniform on edges, recesses, and bores, which makes EN a favorite for complex tooling.

Typical EN classes (per ASTM B733 and MIL-C-26074 and AMS 2404 / AMS 2405 for aerospace) are:

| Type | Phosphorus Content | Typical Features | Typical Use |
| --- | --- | --- | --- |
| Low-phosphorus (about 1–5% P) | Low | Higher as-plated hardness, good wear, somewhat lower corrosion resistance in acids | Wear surfaces, alkaline environments |
| Medium-phosphorus (about 5–9% P) | Medium | Balanced hardness, corrosion resistance, and cost | General-purpose finish, common default |
| High-phosphorus (about 10–13% P) | High | Amorphous, non-magnetic, best corrosion resistance, lower as-plated hardness | Corrosive environments, non-magnetic requirements |
| EN-PTFE composite | Varies | Lubricity plus wear resistance | Sliding gripper fingers, release surfaces |
| EN with diamond or SiC particles | Varies | Extreme wear resistance | High-wear gripper faces |

Typical properties (approximate, process-dependent):

- Thickness commonly 5–25 µm for corrosion and wear service, up to about 75 µm or more for heavy wear.
- As-plated hardness roughly 500–700 HV (higher for low-phosphorus).
- Heat treatment (typically around 300–400 °C for about an hour or more) precipitates nickel phosphides and raises hardness to roughly 900–1100 HV, but reduces the corrosion resistance of high-phosphorus deposits because the amorphous structure crystallizes. It also can promote adhesion improvement on certain substrates (for example, a heat treatment to improve adhesion is commonly specified for aluminum and hardened steels).
- High-phosphorus deposits are generally non-magnetic, an advantage near magnetic sensors.

**Process notes:**

- The thickness is uniform, so dimensional allowance is straightforward: $\Delta D \approx 2t$ for an external diameter or a hole (diameter change of twice the thickness).
- Aluminum requires a zincate or equivalent pretreatment before EN to establish adhesion.
- EN is a barrier coating, not sacrificial. On steel, EN is cathodic, so pores or scratches expose the steel substrate to accelerated, localized attack. For this reason, specify adequate thickness and a pore-free deposit for corrosion service.
- Hydrogen embrittlement baking is required for high-strength steel (see below).

**Electrolytic (electroplated) nickel.** Bright or satin nickel from a Watts or sulfamate bath provides corrosion protection, wear resistance, and a base for chromium. Sulfamate nickel gives low internal stress and good ductility. Electroplating thickness varies with current density, so edges and protrusions plate thicker than recesses, a phenomenon called throwing power limitation. Parts with deep recesses or internal bores may need conforming anodes.

**Hard chrome (electrolytic hexavalent chromium).** Hard chrome plating produces a very hard (about 800–1000 HV), low-friction, wear-resistant, and corrosion-resistant coating at thicknesses commonly in the tens to hundreds of microns, used on rods, pistons, and wear surfaces. Hexavalent chromium plating baths are highly regulated for health and environmental reasons (for example, REACH in the EU and OSHA's hexavalent chromium standard in the United States). Alternatives include electroless nickel with hard particles, HVOF-sprayed tungsten carbide, and nanocrystalline cobalt-phosphorus or other emerging deposits. Hard chrome typically has microcracks, so it is usually applied over a corrosion barrier (such as nickel) for corrosion service.

**Zinc and zinc alloys.** Zinc provides sacrificial protection on steel, so it protects even at scratches and cut edges. Zinc plating is common on fasteners and bracketry.

| Coating | Typical Features | Notes |
| --- | --- | --- |
| Electrogalvanized zinc (ASTM B633, ISO 4042) | Thin (about 5–25 µm), inexpensive, often with a chromate-type passivate | Indoor and mild environments; clear, yellow (historically hexavalent), black, or trivalent passivates available |
| Zinc-nickel (about 12–16% Ni) | Higher corrosion resistance than pure zinc, often by a large margin | Automotive and industrial hardware in harsh environments; salt spray resistance can far exceed that of zinc |
| Hot-dip galvanizing (ASTM A123, A153, ISO 1461) | Thick (tens to over a hundred microns), rough, heavy | Large structural frames and outdoor fixtures; poor for precision fits |
| Zinc flake (e.g., Dacromet-type) | Thin, no hydrogen introduction in application, high salt spray performance | High-strength fasteners |
| Mechanical plating | Zinc deposited by tumbling with glass beads | Avoids hydrogen introduction for hardened parts |

**Cadmium plating.** Historically used on aerospace fasteners and electrical hardware. It is toxic and heavily restricted, so use is declining; specify alternatives such as zinc-nickel unless a legacy requirement demands otherwise.

**Other deposits and treatments used in tooling:**

- **Copper and silver plating:** electrical contact and conduction; silver for low contact resistance (tarnishes in sulfur environments).
- **Gold plating over nickel:** very low contact resistance and corrosion-immune connector contacts, used on sensor and tool-changer electrical contacts.
- **Tin plating:** solderability and mild corrosion resistance.
- **Black oxide on steel:** a conversion coating (magnetite) with minimal dimensional change (typically under about 1 µm), cosmetic, and low glare; offers very little corrosion protection unless it is oiled or waxed. Commonly used on fasteners and small steel fingers.
- **Phosphate conversion coatings** (zinc or manganese phosphate): porous, hold oil, used for wear, break-in, and paint adhesion; typically oiled for corrosion protection.
- **Nitriding, nitrocarburizing (e.g., Tenifer-type):** diffusion treatments that harden the surface and also improve corrosion resistance on some steels, with little dimensional change and no delamination risk.
- **Physical vapor deposition (PVD) and chemical vapor deposition (CVD) coatings** (TiN, TiCN, CrN, DLC): thin (1–5 µm), very hard, low-friction coatings for fingers and wear surfaces. DLC offers low friction and anti-galling. These need smooth, clean, hard substrates, since a thin hard film on a soft substrate cracks under load ("eggshell effect").
- **Thermal spray coatings** (HVOF carbide, plasma-sprayed ceramics): thick, extremely wear-resistant coatings for demanding applications, followed by grinding.

### Stainless Steel Passivation and Related Treatments

Stainless steel resists corrosion because chromium forms a thin, self-healing chromium oxide passive layer. Fabrication (machining, welding, grinding, contact with carbon steel tools) contaminates the surface with free iron and disrupts that layer. **Passivation** removes free iron and promotes restoration of the passive film.

**Passivation methods** (per ASTM A967 for stainless steel parts, and ASTM A380 for cleaning; AMS 2700 for aerospace):

- **Nitric acid passivation** at specified concentration, temperature, and time.
- **Citric acid passivation**, a lower-hazard alternative, widely used and accepted in ASTM A967.
- **Electropolishing**, an electrochemical process that removes a thin surface layer (commonly on the order of 5–40 µm), smooths microscopic peaks, and enriches chromium at the surface. It improves cleanability and corrosion resistance and is common for food, pharmaceutical, and cleanroom tooling. Tolerances shift slightly because material is removed.

**Weld treatment.** Welding creates heat tint (oxide discoloration) and a chromium-depleted zone beneath it. Remove heat tint by pickling (acid paste or bath) or mechanical methods followed by passivation. Specify low-carbon grades (304L, 316L) or stabilized grades to limit sensitization.

**Grade selection.** 304 and 303 are common general-purpose stainless steels; 316 and 316L contain molybdenum, giving better resistance to chlorides and pitting; 17-4PH offers high strength with moderate corrosion resistance; 440C is hardenable for wear applications but has lower corrosion resistance. Free-machining grades (such as 303) generally have lower corrosion resistance than 304 because of added sulfur. Grade selection should follow the actual chemistry of the environment, including chloride concentration and temperature [Inference; verify with corrosion data for the specific service].

### Organic and Barrier Coatings

| Finish | Description | Typical Features and Cautions |
| --- | --- | --- |
| Powder coat | Electrostatically applied polymer powder, cured by heat | Thick (about 50–150 µm), durable, good coverage, color options; insulating; mask datums and threads |
| Liquid paint (epoxy, polyurethane) | Multi-layer systems with primer and topcoat | Good corrosion protection; paint adhesion depends on surface preparation |
| E-coat (electrophoretic deposition) | Water-based paint deposited electrically, then cured | Uniform thin coverage into recesses; common in automotive and industrial hardware |
| Dry-film lubricants (MoS₂, graphite, PTFE) | Thin solid-lubricant films, sometimes baked | Reduce friction and galling on sliding parts; wear off in high-use areas |
| PTFE or FEP coatings | Low-friction, chemically resistant, non-stick | Release surfaces; limited abrasion resistance |
| Parylene | Vapor-deposited conformal polymer film | Pinhole-free conformal barrier for electronics and sensors; very thin |
| Rubber and polyurethane dip or spray coatings | Soft, grippy, damp-resistant | Gripper pads and protective surfaces |
| Oils, waxes, VCI (volatile corrosion inhibitor) | Temporary corrosion protection | Storage and shipping; needs periodic renewal |

**Surface preparation is the dominant success factor** for organic coatings: degreasing, abrasive blasting or chemical etching for profile, and conversion coating (phosphate or chromate-type) where applicable. Poor preparation causes adhesion failure that no top coat can fix.

### Matching Finish to Environment and Substrate

| Substrate | Typical Environment | Common Finish Choices |
| --- | --- | --- |
| Aluminum (6061, 5052) | General industrial | Clear or black Type II anodize, sealed |
| Aluminum | Wear on gripping faces or sliding rails | Type III hard anodize (PTFE-impregnated for sliding); electroless nickel |
| Aluminum | Electrical grounding or EMI needed | Chromate or trivalent conversion coating (conductive) |
| Aluminum | Washdown or chemical exposure | Sealed anodize with sealing verification; powder coat; passivated stainless alternative |
| Carbon and alloy steel | Dry indoor | Black oxide with oil; zinc plate with passivate |
| Carbon and alloy steel | Wet, humid, or coolant-exposed | Electroless nickel; zinc-nickel; powder coat or e-coat |
| Carbon and alloy steel | Heavy wear and galling | Nitriding; EN-composite; hard chrome or alternative; DLC or PVD on hardened steel |
| Stainless steel | Food, pharmaceutical, washdown | Passivation; electropolishing |
| Stainless steel | Galling threads and sliding | Anti-galling thread lubricants; dissimilar grades for mating parts; coatings such as silver-plated fasteners where allowed |
| Titanium | Corrosive or weight-critical | Typically uncoated; anodize for color and light wear; DLC or nitriding for wear |
| 3D-printed metal (e.g., AlSi10Mg, 316L) | Mixed | Machine or polish critical faces first; test anodize or EN on a coupon, since porosity and silicon content affect results |
| 3D-printed polymer | General | Sealing or vapor smoothing; specialty metallization for conductivity; paint |
| Welded steel frames | Plant floor | Powder coat or paint over cleaned surface; hot-dip galvanize for outdoor or large frames |

### Dimensional Planning for Coatings

Finishing changes dimensions, and machining before coating is necessary to hold final size. For a finish with thickness $t$ per surface:

- **Deposited coatings (EN, plated nickel, chrome, zinc, paint, powder):** each surface grows by $t$, so an external diameter grows by $2t$ and a hole shrinks by $2t$.
- **Anodizing:** each surface grows by approximately $0.5\,t$ and the part loses about the same amount to inward conversion, so diameters change by about $t$ (twice the per-surface growth of $0.5\,t$).
- **Black oxide, passivation, electropolishing:** negligible growth for black oxide and passivation; electropolishing removes material.

**Example**

A 10.000 mm H7 dowel bore ($+0.015/0$ mm) must finish at 10.000 to 10.015 mm after 25 µm (0.025 mm) of electroless nickel on its internal surface.

- Per-surface growth is 0.025 mm, so the bore diameter shrinks by $2\times0.025 = 0.050$ mm.
- Pre-coat target: $10.050$ to $10.065$ mm.
- However, EN thickness tolerance (commonly around ±10% of nominal, or tighter with good process control) adds uncertainty to the final size. For example, ±2.5 µm per surface adds about ±5 µm to the diameter, which consumes a third of the 15 µm tolerance band.

**Conclusion**

Tight-tolerance bores should either be masked, finish-machined after coating (accepting the loss of protection locally), reamed to size after coating, or specified with a thin, tightly controlled coating. A thick hard anodize or EN on a precision fit consumes much of the tolerance budget, so budget the coating variation explicitly.

For anodize on the same bore with a 25 µm (Type III, nominal) film, the diameter change is about $-0.025$ mm (approximately $2\times0.5\times t$), which is half of the EN effect for the same thickness.

### Hydrogen Embrittlement and Process Hazards

Hydrogen introduced during cleaning (acid pickling), electroplating (cathodic reactions), or corrosion can diffuse into high-strength steels and cause delayed, brittle fracture under sustained tensile stress, often at stresses well below yield. Susceptibility rises with hardness and strength. A common threshold in industry practice is steel above about 1000 MPa tensile strength (roughly 32 HRC), with particular concern above about 39 HRC; confirm against the governing specification.

**Mitigation:**

1. **Baking after plating** (typically at about 190–230 °C for several hours, commonly 3 to 24 hours depending on specification, strength level, and coating, per ASTM B850 and ASTM F1941 or the applicable customer specification). Bake as soon as possible after plating, before the coating seals in hydrogen.
2. **Avoid acid pickling and cathodic cleaning** for susceptible parts, using alkaline or mechanical cleaning instead.
3. **Select non-electrolytic coatings** such as zinc flake, mechanical plating, or EN processes, noting that EN deposition and its pretreatment steps can still introduce some hydrogen, so baking is still often specified for high-strength steel.
4. **Test per ASTM F519** (hydrogen embrittlement testing of plating and coating processes) and ASTM F1624 for qualification when required.
5. **Use lower-strength fasteners** when the design allows, because failures cluster in the highest-strength parts.

Other hazards in finishing: **hexavalent chromium** (carcinogenic; strongly regulated, with aerospace phasing to trivalent alternatives), **cadmium** (toxic), **cyanide** baths (older zinc, copper, silver, and gold processes), **strong acids and caustics**, and **RoHS and REACH** restrictions on hazardous substances in products. Specify compliant finishes and request a certificate of conformance.

### Wear, Galling, and Tribology

Gripper jaws, guideways, and tool-changer locking mechanisms experience sliding contact, fretting, and cyclic loading.

- **Galling** is adhesive transfer between sliding surfaces under pressure, common with stainless steel and aluminum against themselves. Use dissimilar hardness or material pairs, hard coatings (hard anodize, DLC, EN with PTFE), dry-film lubricants, and appropriate thread lubricants.
- **Fretting** at press fits and interfaces with micro-motion destroys protective films and produces abrasive oxide debris. Hard coatings, lubricants, increased preload, and avoiding micromotion help.
- **Abrasive wear** at gripping faces is reduced by hard surface treatments or replaceable, hardened, or elastomer-faced inserts.
- **Contact fatigue** on hardened surfaces calls for adequate case depth (nitriding, carburizing) and hard-coating thickness supported by a sufficiently hard substrate.

Archard's wear equation provides a first-order model of sliding wear volume:

$$V = \frac{K\,F_N\,s}{H}$$

where $V$ is the worn volume, $K$ is a dimensionless wear coefficient, $F_N$ is the normal load, $s$ is the sliding distance, and $H$ is the hardness of the softer surface. The equation shows why harder surfaces and lower loads reduce wear. $K$ varies by orders of magnitude with lubrication, pairing, and environment, so it must be measured or taken from test data for the specific pair.

**Example**

A gripper jaw face slides 2 mm per cycle against a part under $F_N = 50$ N. Over 1,000,000 cycles, $s = 2000$ m. Assume (for illustration only) $K = 1\times10^{-5}$ and $H = 1000$ N/mm² (about 100 HV) for bare aluminum:

$$V = \frac{1\times10^{-5}\times 50 \times (2\times10^{6}\ \text{mm})}{100\ \text{N/mm}^2} \cdot \frac{1}{\,}$$

Using consistent units with $H$ in N/mm² (100 HV is roughly 1000 MPa, so $H \approx 1000$ N/mm²), $s = 2\times10^{6}$ mm, and $F_N = 50$ N:

$$V = \frac{(1\times10^{-5})(50)(2\times10^{6})}{1000} = 1.0\ \text{mm}^3$$

Raising $H$ to about 5000 N/mm² (roughly 500 HV, typical of a hard-anodized or EN surface) reduces $V$ in the model to 0.2 mm³, a fivefold improvement for the same $K$. In practice, $K$ also changes with the coating, so real improvements can be larger or smaller. These values are illustrative assumptions, not measured data.

### Inspection, Testing, and Specification

**Thickness measurement**

| Method | Used For | Notes |
| --- | --- | --- |
| Eddy current | Non-conductive coatings (anodize, paint) on non-ferrous metals | Quick, nondestructive |
| Magnetic induction | Non-magnetic coatings on steel (zinc, paint, chrome, EN on steel depending on phosphorus) | Calibrate to the substrate |
| X-ray fluorescence (XRF) | Plating (nickel, gold, tin, zinc) | Gives thickness and composition |
| Micrometer before and after | Anodize and EN on precision features | Direct dimensional check on mating surfaces |
| Cross-section metallography | Referee measurements, adhesion, porosity | Destructive |

**Corrosion and performance tests**

| Test | Standard | Purpose and Limits |
| --- | --- | --- |
| Neutral salt spray (NSS) | ASTM B117, ISO 9227 | Common comparative test; hours-to-failure correlate poorly with real service life, so use for process control and specification checks [Inference] |
| Cyclic corrosion test | ASTM G85, ISO 11997, SAE J2334 | Wet, dry, and humidity cycles; generally a better correlation to service than constant salt spray |
| Sealing quality (anodize) | ASTM B137 (coating mass loss), ASTM B136 (dye stain), ISO 3210 | Verify that sealing is effective |
| Adhesion | ASTM B571 (plating adhesion), ASTM D3359 (tape test for paint) | Detect delamination risk |
| Coating hardness | Microhardness (Vickers, Knoop), ASTM E384 | Evaluate wear coatings on cross-sections |
| Wear and abrasion | ASTM D4060 (Taber), ASTM G99 (pin-on-disk) | Compare coatings |
| Porosity | ASTM B735 (nitric acid vapor for gold), ASTM B741, ferroxyl tests | Detect pores in nickel and noble-metal plating |
| Hydrogen embrittlement | ASTM F519 | Qualify plating process on susceptible steels |
| Surface cleanliness and passivation | ASTM A967 (water immersion, copper sulfate, high humidity tests), ASTM A380 | Verify free-iron removal on stainless steel |

**Common specifications referenced on drawings**

- **Anodizing:** MIL-A-8625 (Types I, II, III; Classes 1 and 2), AMS 2471 (sulfuric), AMS 2468 (hard coat), ISO 7599.
- **Electroless nickel:** ASTM B733, AMS 2404 and AMS 2405, MIL-C-26074.
- **Chromate and conversion coatings:** MIL-DTL-5541 (Classes 1A and 3), ASTM D1732.
- **Zinc electroplating:** ASTM B633, ISO 4042 and ISO 2081.
- **Hot-dip galvanizing:** ASTM A123, ASTM A153, ISO 1461.
- **Stainless passivation:** ASTM A967, AMS 2700.
- **Hard chrome:** AMS 2460, ASTM B650 (engineering chromium).
- **Hydrogen embrittlement relief:** ASTM B850 (post-coating treatments), ASTM F1941.

Standards are revised and renumbered (for example, MIL-A-8625 specifications have been superseded or cross-referenced by AMS numbers). Confirm the current revision with the finisher and the customer before release.

**Drawing callout example**

```text
FINISH: ANODIZE PER MIL-A-8625, TYPE III, CLASS 1 (CLEAR),
        COATING THICKNESS 0.050 mm +/- 0.010 mm,
        SEAL: NICKEL ACETATE. MASK BORES A AND B AND ALL THREADS.
        DIMENSIONS ARE FINAL AFTER FINISH. SURFACE C: NO RACK MARKS.
```

### Practical Code: Coating Dimensional Allowance Calculator

```python
from dataclasses import dataclass


@dataclass
class Finish:
    name: str
    thickness_um: float          # nominal total film thickness [um]
    outward_fraction: float      # fraction of thickness that grows outward (1.0 = pure deposit)
    thickness_tol_um: float      # +/- thickness tolerance [um]


def per_surface_growth_mm(f: Finish) -> float:
    return f.thickness_um * f.outward_fraction / 1000.0


def diameter_shift_mm(f: Finish, internal: bool) -> float:
    """Change in diameter caused by the finish.

    External features grow by 2 * growth; holes shrink by 2 * growth.
    """
    shift = 2.0 * per_surface_growth_mm(f)
    return -shift if internal else shift


def precoat_limits(lower: float, upper: float, f: Finish, internal: bool):
    """Return the pre-coat (lower, upper) diameter limits [mm] so that the
    nominal-thickness finish lands inside the final tolerance band.
    """
    shift = diameter_shift_mm(f, internal)
    return lower - shift, upper - shift


def tolerance_budget_mm(f: Finish) -> float:
    """Diameter variation consumed by coating thickness tolerance (+/-)."""
    return 2.0 * f.thickness_tol_um * f.outward_fraction / 1000.0


if __name__ == "__main__":
    en = Finish("Electroless nickel 25 um", 25.0, 1.0, 2.5)
    hard = Finish("Hard anodize 50 um", 50.0, 0.5, 5.0)

    lo, hi = 10.000, 10.015  # H7 dowel bore, final size [mm]
    for f in (en, hard):
        pre_lo, pre_hi = precoat_limits(lo, hi, f, internal=True)
        budget = tolerance_budget_mm(f)
        band = hi - lo
        print(f"{f.name}")
        print(f"  diameter shift  : {diameter_shift_mm(f, True):+.4f} mm")
        print(f"  pre-coat limits : {pre_lo:.4f} to {pre_hi:.4f} mm")
        print(f"  coating tol uses: +/-{budget:.4f} mm of a {band:.3f} mm band")
```

**Output**

```text
Electroless nickel 25 um
  diameter shift  : -0.0500 mm
  pre-coat limits : 10.0500 to 10.0650 mm
  coating tol uses: +/-0.0050 mm of a 0.015 mm band
Hard anodize 50 um
  diameter shift  : -0.0500 mm
  pre-coat limits : 10.0500 to 10.0650 mm
  coating tol uses: +/-0.0050 mm of a 0.015 mm band
```

The two cases give the same numbers here because a 50 µm hard anodize film at 50% outward growth produces 25 µm per surface, matching 25 µm of EN. The model assumes uniform thickness. Real parts show thicker films at edges and thinner films in recesses, and the outward-growth fraction varies by process. Treat the output as a planning estimate and confirm with the finisher.

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img">
<title>Coating Growth Versus Penetration (svg_diagram)</title>
<rect width="640" height="330" fill="#f8f9fa" stroke="#999999" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Coating Growth Versus Penetration (svg_diagram)</text>
<line x1="320" y1="40" x2="320" y2="310" stroke="#999999" stroke-dasharray="5,4" />

<text x="160" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#1a1a1a`">Anodize (conversion)</text>

<line x1="30" y1="150" x2="290" y2="150" stroke="`#c0392b`" stroke-width="2" stroke-dasharray="6,4" />

<text x="34" y="144" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Original surface</text>

<rect x="30" y="120" width="260" height="30" fill="`#7fb3d5`" stroke="`#1f3a5f`" />

<rect x="30" y="150" width="260" height="30" fill="`#7fb3d5`" stroke="`#1f3a5f`" />

<rect x="30" y="180" width="260" height="110" fill="`#dfe6ee`" stroke="`#1f3a5f`" />

<text x="160" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Outward growth ~ 0.5 t</text>

<text x="160" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Inward penetration ~ 0.5 t</text>

<text x="160" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Aluminum substrate</text>

<text x="480" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#1a1a1a`">Plating (deposit)</text>

<line x1="350" y1="180" x2="610" y2="180" stroke="`#c0392b`" stroke-width="2" stroke-dasharray="6,4" />

<text x="354" y="200" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Original surface</text>

<rect x="350" y="150" width="260" height="30" fill="`#f3d9a4`" stroke="`#7a5a1a`" />

<rect x="350" y="180" width="260" height="110" fill="`#dfe6ee`" stroke="`#1f3a5f`" />

<text x="480" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Outward growth = t</text>

<text x="480" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Steel substrate</text>

<text x="320" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">The dashed red line marks the original surface; t is the total coating thickness</text>

</svg>

### Finish Selection Workflow

```mermaid
flowchart TD
    A["Identify substrate, environment, and failure mode"] --> B{"Is the substrate aluminum?"}
    B -->|Yes| C{"Is wear or sliding the main need?"}
    C -->|Yes| D["Type III hard anodize, PTFE-sealed if sliding, or electroless nickel"]
    C -->|No| E{"Is electrical conductivity required?"}
    E -->|Yes| F["Conductive chromate or trivalent conversion coating"]
    E -->|No| G["Type II anodize, sealed, clear or dyed"]
    B -->|No| H{"Is it stainless steel?"}
    H -->|Yes| I["Passivate per ASTM A967; electropolish for hygienic service"]
    H -->|No| J{"Is the steel high strength, above about 1000 MPa?"}
    J -->|Yes| K["Plate with a hydrogen-safe process or bake per ASTM B850; consider nitriding or zinc flake"]
    J -->|No| L{"Is it a wet or corrosive environment?"}
    L -->|Yes| M["Electroless nickel, zinc-nickel, or e-coat and powder coat"]
    L -->|No| N["Black oxide with oil, or zinc plate with passivate"]
    D --> O["Define masking, dimensions after finish, inspection, and tests"]
    F --> O
    G --> O
    I --> O
    K --> O
    M --> O
    N --> O
```

### Common Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Bores too tight after coating | Coating growth not allowed for | Machine oversize before coating, mask bores, or ream after coating |
| Rust bleeds through electroless nickel on steel | Porous or thin deposit; scratch exposes steel (EN is cathodic to steel) | Increase thickness, use high-phosphorus EN, add an underlayer, or seal |
| Anodized part has patchy color or dull areas | Mixed alloys, welds, cast silicon, or poor rack contact | Use consistent alloy, test coupons, and mask or avoid welded cosmetic faces |
| Hard anodize chipping at sharp corners | Thick film cracking at edges | Radius edges, reduce thickness, or use a thinner type |
| Fatigue cracks in anodized aluminum arm | Brittle film cracking and initiating cracks | Thinner coating, shot peening before anodize, or alternative finish; test for fatigue |
| Galvanic corrosion at an aluminum-and-steel joint | Dissimilar metals in an electrolyte with a poor area ratio | Isolate with washers and sealant, use compatible fasteners, coat both members |
| Delayed fracture of plated high-strength bolts | Hydrogen embrittlement | Bake per ASTM B850, use zinc flake or mechanical plating, specify lower-strength fasteners |
| Plating peeling or blistering | Poor surface preparation, contamination, or substrate smut | Review cleaning and activation, and run adhesion tests |
| Pitting on stainless steel in washdown | Free iron contamination, chloride exposure, or inadequate grade | Passivate, electropolish, move to 316L or higher-alloy grade |
| Powder coat chipping at clamp points | Coating too brittle or thick at contact surfaces | Mask contact faces, use harder wear coatings, or insert replaceable pads |
| Electrical ground path lost | Insulating anodize or powder coat | Mask contact points, use conductive conversion coating, or add grounding hardware |
| Thread galling in stainless fasteners | Adhesive wear under load | Use anti-seize compound, dissimilar grades, silver plating, or lubricated coatings |
| Silicone mold or sensitive process fouled by coating | Outgassing or leaching from organic coating | Use sealed metallic or vapor-deposited finishes and verify compatibility |
| Part distortion after plating bake | Stress relief or thermal cycle | Stress relieve before final machining and plan machining stock |

### Design Checklist

- Failure mode (corrosion, wear, galling, electrical, cosmetic) and operating environment identified.
- Substrate and finish compatible, including galvanic pairs, fasteners, and welds.
- Dimensions defined as before or after finish, with growth and tolerance budgeted.
- Masking defined for bores, threads, datum faces, and electrical contacts.
- Edge radii, vent and drain holes, and rack positions designed for the process.
- Hydrogen embrittlement risk assessed and baking specified for susceptible steels.
- Regulatory compliance checked (hexavalent chromium, cadmium, RoHS, REACH, food contact, cleanroom).
- Sealing, thickness, adhesion, and corrosion tests specified with acceptance criteria.
- Finish tested on a coupon for 3D-printed metal and cast alloys.
- Certificate of conformance, inspection records, and finish callouts kept with the tool's traceability file.

**Conclusion**

Anodizing, plating, and corrosion protection extend the service life of end-effector tooling by controlling corrosion, wear, galling, and electrical behavior at the surface. Success depends on matching the finish to the substrate and environment, budgeting dimensional change for precision features, managing hydrogen embrittlement and galvanic coupling, and verifying the result with thickness, adhesion, and corrosion tests.

**Related Topics**

- Hard coatings (PVD, CVD, DLC) for gripper contact surfaces
- Thermal spray coatings and wear-resistant overlays
- Heat treatment, nitriding, and case hardening of tooling steels
- Galvanic corrosion design and fastener selection
- Food-grade, pharmaceutical, and cleanroom surface finishes
- Electrostatic discharge (ESD) control and conductive coatings
- Friction pads, grip surface texturing, and elastomer overlays
- Finishing of additively manufactured metal parts
- Environmental and regulatory compliance in surface finishing (REACH, RoHS)
- GD&T, tolerance stack-up, and inspection of coated parts