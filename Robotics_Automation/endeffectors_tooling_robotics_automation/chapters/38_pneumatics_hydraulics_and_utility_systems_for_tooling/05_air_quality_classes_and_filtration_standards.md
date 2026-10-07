## Air Quality Classes and Filtration Standards


### Overview and Scope

An **end-of-arm tool (EOAT)** is the end effector and its supporting hardware. Its pneumatic grippers, vacuum ejectors, valves, and cylinders depend on compressed air that is clean, dry, and (where specified) oil-controlled. Compressed air leaving a compressor is never ready for use. It carries atmospheric dust, water vapor, compressor oil aerosol and vapor, pipe scale, and microorganisms. These contaminants cause seal wear, valve sticking, ejector fouling, corrosion, icing at exhaust, and product contamination in food, medical, electronics, and paint-shop applications.

Air quality is specified in **ISO 8573-1**, which classifies compressed air by three contaminant groups: solid particles, water, and total oil. Companion parts of ISO 8573 define test methods for each contaminant. Filter performance is validated under separate standards such as **ISO 12500** (oil aerosol and vapor filters) and **ISO 8573-4/-5** (measurement methods). Selection of filters, dryers, and treatment sequence translates the specified purity class into hardware.

**Key Points**

- ISO 8573-1 expresses purity as a three-digit class code `[particles : water : oil]`, such as `[1:4:1]` or `[2:4:2]`. Each digit is independent.
- The **pressure dew point (PDP)** governs water classes. It is the temperature at which water vapor condenses at line pressure. The line must stay warmer than the PDP, or condensation forms.
- Oil classes cover **total oil**: liquid, aerosol, and vapor together. Standard coalescing filters remove liquid and aerosol, but only adsorption (activated carbon) removes vapor.
- Specify the class at the **point of use**. Quality measured at the compressor outlet does not apply after long piping, with corrosion and re-contamination along the way.
- Most general EOAT pneumatics are satisfied by classes in the range of `[6:4:4]` to `[3:4:3]`. Vacuum ejectors, precision valves, and paint, food, or electronics applications often need tighter classes. Always check component datasheets.
- Filter ratings are test-condition dependent. A "5 µm" or "0.01 µm" label is meaningful only with its test standard and efficiency basis.
- Class definitions, edition numbers, and test requirements change between revisions of the standards. Verify the current edition before specifying.

### The ISO 8573-1 Classification System

#### Class Code Format

The class is written as three numbers in square brackets, ordered **solid particles, water, oil**:

```plaintext
ISO 8573-1:2010 [A:B:C]
        A = solid particle class
        B = water (pressure dew point or liquid water) class
        C = total oil class (liquid + aerosol + vapor)
```

The 2010 edition of the standard is the widely cited revision. Earlier editions (1991, 2001) used different class limits. Specifications must name the edition. Classes can be designated with an `X` where a requirement is outside the tabulated limits and is stated explicitly.

#### Solid Particle Classes

Particle classes (2010 edition) specify the maximum number of particles per cubic meter in three size bands. The reference conditions are 20 °C and 1 bar(a), referenced to ambient-equivalent volume.

| Class | 0.1–0.5 µm (max per m³) | 0.5–1.0 µm (max per m³) | 1.0–5.0 µm (max per m³) |
| --- | --- | --- | --- |
| 0 | Defined by user or supplier, stricter than Class 1 | Same | Same |
| 1 | ≤ 20,000 | ≤ 400 | ≤ 10 |
| 2 | ≤ 400,000 | ≤ 6,000 | ≤ 100 |
| 3 | Not specified | ≤ 90,000 | ≤ 1,000 |
| 4 | Not specified | Not specified | ≤ 10,000 |
| 5 | Not specified | Not specified | ≤ 100,000 |

Classes 6 and 7 are defined by **mass concentration** instead of particle count:

| Class | Mass concentration (mg/m³) |
| --- | --- |
| 6 | 0 < C ≤ 5 |
| 7 | 5 < C ≤ 10 |

Verify these values against the current published table, as limits are defined in the standard itself.

#### Water Classes

Water classes 0 to 6 are set by **pressure dew point** for vapor, and classes 7 to 9 are set by **liquid water content**:

| Class | Pressure dew point (PDP) |
| --- | --- |
| 0 | As specified by user or supplier, stricter than Class 1 |
| 1 | ≤ −70 °C |
| 2 | ≤ −40 °C |
| 3 | ≤ −20 °C |
| 4 | ≤ +3 °C |
| 5 | ≤ +7 °C |
| 6 | ≤ +10 °C |

| Class | Liquid water content $C_w$ (g/m³) |
| --- | --- |
| 7 | $C_w \le 0.5$ |
| 8 | $0.5 < C_w \le 5$ |
| 9 | $5 < C_w \le 10$ |

A refrigerated dryer typically delivers a PDP around +3 °C (Class 4). A desiccant (adsorption) dryer reaches −40 °C (Class 2) or −70 °C (Class 1), depending on design.

#### Oil Classes

The oil class applies to **total oil**, meaning liquid oil, oil aerosol, and oil vapor combined:

| Class | Total oil: liquid + aerosol + vapor (mg/m³) |
| --- | --- |
| 0 | As specified by user or supplier, stricter than Class 1 |
| 1 | ≤ 0.01 |
| 2 | ≤ 0.1 |
| 3 | ≤ 1 |
| 4 | ≤ 5 |

Class 0 does **not** mean "zero oil". It means the user and equipment supplier agree on a specification stricter than Class 1, and the supplier must document testing. Oil-free compressors (certified under ISO 8573-1 Class 0) address contamination at the source, but intake air may still carry hydrocarbons, so treatment is still needed.

#### Interpreting a Class Code

**Example**

A specification calls for `ISO 8573-1:2010 [2:4:2]`.

- Particles: Class 2 means ≤ 400,000 particles/m³ of 0.1–0.5 µm, ≤ 6,000/m³ of 0.5–1 µm, and ≤ 100/m³ of 1–5 µm.
- Water: Class 4 means PDP ≤ +3 °C.
- Oil: Class 2 means total oil ≤ 0.1 mg/m³.

**Output**

This is a common treatment target for general automation with some sensitivity to oil, and is reached with a coalescing filter, a refrigerated dryer, and typically an adsorption stage or oil-free compressor upstream (see the treatment train below). Always confirm against component datasheets.

### Contaminants and Their Effects on Tooling

| Contaminant | Source | Effect on EOAT Components |
| --- | --- | --- |
| Solid particles (dust, scale, rust) | Intake air, pipe corrosion, desiccant fines | Abrades seals and bores, jams spool valves, clogs ejector nozzles and flow-control needles, fouls vacuum cup filters |
| Liquid water | Condensation after compression and cooling | Corrodes cylinders and valves, washes lubricant from seals, freezes at exhaust, damages electronics-grade processes |
| Water vapor | Humid intake air | Condenses downstream when air cools below the PDP, particularly in cold dress packs and at expansion exhaust |
| Oil aerosol and liquid oil | Lubricated compressors | Swells or degrades some elastomers, contaminates paint and food product, clogs fine filters, cooks onto hot surfaces |
| Oil vapor | Lubricated compressors, intake hydrocarbons | Passes through coalescing filters, causes odor and taste issues, contaminates sensitive surfaces |
| Microorganisms | Intake air, wet piping | Food, pharmaceutical, and medical contamination, biofilm in wet lines |
| Gaseous contaminants (CO, SO₂, hydrocarbons) | Intake air | Relevant for breathing air and process gases, outside the scope of general EOAT use |

**Vacuum ejector note.** Ejectors use compressed air through very small nozzles. Particles and water in the supply can erode or block the nozzle, and the exhaust of an ejector can carry contaminants into a vacuum line. Many ejector manufacturers specify filtered supply air (commonly a fine filter around 5 µm or finer) and a dry supply. Always check the datasheet.

### Typical Quality Requirements by Application

[Inference: the following table gives commonly used practice ranges, not mandatory values. Component and process specifications always govern.]

| Application | Typical Class Target | Notes |
| --- | --- | --- |
| General pneumatic cylinders and grippers | `[6:4:4]` to `[3:4:3]` | Datasheet limits for the specific valve and cylinder apply. |
| Precision valves, small ejectors, flow sensors | `[3:4:2]` to `[2:4:2]` | Fine nozzles and low-force valves tolerate little contamination. |
| Painting and coating lines | `[1:4:1]` to `[1:2:1]` (silicone-free supplies) | Oil and silicone cause surface defects (fisheyes). Use silicone-free components. |
| Food and beverage contact | `[1:4:1]` or better, with an oil-free source or specified food-grade controls | Verify applicable food safety and hygiene requirements. |
| Electronics and cleanroom handling | `[1:2:1]` or tighter, often with a point-of-use filter | Particle shedding of EOAT materials also matters. |
| Cold environments or outdoor lines | Lower PDP, such as `[x:2:x]` or `[x:1:x]` | PDP must remain below the lowest ambient temperature along the line. |
| Medical device assembly | Per process and regulatory requirements | Specify class and validation scope with the quality group. |

### Water and Dew Point Behavior

#### Why Dew Point Matters

Atmospheric air holds a limited mass of water vapor at a given temperature. Compressing the air raises its partial pressure of water vapor, and after cooling the air is saturated and sheds liquid water. Downstream, any section colder than the **pressure dew point** will condense water.

A key practical rule: the **air temperature anywhere in the system must stay above the PDP**. A PDP of +3 °C is adequate in a heated factory, but lines passing through a cold dock, a cold cell, or outdoors in winter will condense water. Class 2 (−40 °C) PDP or lower is used for outdoor lines and for expansion-cooled exhaust.

#### Pressure Dew Point versus Atmospheric Dew Point

Pressure dew point is measured at line pressure. The corresponding **atmospheric dew point** (the dew point when the same air expands to atmospheric pressure) is much lower.

[Inference: the exact conversion uses saturation vapor pressure data for the chosen temperature and pressure.]

Conceptually, the water vapor mole fraction is fixed after the dryer. Expansion to atmospheric pressure reduces the vapor's partial pressure, so the atmospheric dew point is lower. Do not mix the two when comparing dryer ratings, and confirm which one a datasheet quotes.

#### Expansion Cooling at Exhaust

Air expanding at exhaust ports and through ejectors cools sharply. If the residual moisture in the exhaust air exceeds the saturation capacity at the cooled temperature, ice forms. This can freeze silencers, ejector exhausts, and quick-exhaust valves. Using a lower PDP for high-flow, fast-cycling tooling reduces icing risk.

#### Water Content Estimate

For saturated air, the water vapor mass per volume of free air depends on temperature. As an orientation, saturated air at 20 °C holds on the order of 17 g of water vapor per cubic meter of free air [Inference: approximate value, verify with psychrometric tables]. The water mass condensed per hour from a compressor delivering $Q_{free}$ is:

$$\dot m_{w} = Q_{free}\,\left(x_{in} - x_{out}\right)$$

where $x_{in}$ and $x_{out}$ are the water vapor contents (kg per m³ of free air) before and after the aftercooler and dryer.

### Filtration Principles and Filter Grades

#### Particle Capture Mechanisms

| Mechanism | Dominant Particle Size | Description |
| --- | --- | --- |
| Inertial impaction | Large particles | Particles cannot follow the streamline around a fiber and hit it. |
| Interception | Mid-size | Particles following a streamline touch a fiber. |
| Diffusion (Brownian) | Very small (below roughly 0.1–0.3 µm) | Random motion carries particles into fibers. |
| Electrostatic attraction | Varies | Charged media attract particles. Performance can change as charge dissipates. |

The combined efficiency curve has a minimum at the **most penetrating particle size (MPPS)**, typically in the 0.1–0.3 µm range. Filters are therefore rated at or near the MPPS when high efficiency is claimed.

#### Coalescing Filters

A coalescing filter removes liquid droplets and oil aerosol. Fine aerosol droplets are captured by the fibrous media, merge into larger droplets (coalesce), and drain by gravity out of the element and into a bowl or through an automatic drain.

- Flow direction is typically **inside-to-outside** through the element, so the coalesced liquid migrates to the outer drainage layer and is not re-entrained.
- Performance depends on the filter being fed with **liquid-free air**. A pre-filter protects the coalescer from bulk liquid and large particles.
- Coalescing filters do **not** remove oil vapor or gaseous contaminants.

#### Adsorption (Activated Carbon) Filters

Activated carbon removes oil vapor and odor by adsorption. The carbon bed saturates over time and then passes vapor, so elements need a defined change interval.

- Place the carbon stage **after** the coalescing filter so it is not flooded with liquid oil.
- Carbon fines can release particles, so a **particulate after-filter** follows the carbon element when particle class is critical.
- Carbon capacity is temperature dependent. Hot air reduces adsorption capacity.

#### Particulate and Dust Filters

General-purpose particulate filters (commonly 5 µm or 40 µm elements) remove dust and scale. They are positioned after desiccant dryers to catch desiccant dust and before sensitive components as protection.

#### Sterile and Microbial Filters

Sterile-grade filters (membrane media with a rated bacterial retention) are used in food, pharmaceutical, and medical air. They need steam or chemical sanitization procedures and validated integrity testing. [Inference: specifics depend on applicable regulatory and plant quality requirements.]

#### Nominal versus Absolute Ratings

| Term | Meaning |
| --- | --- |
| **Nominal** rating | Approximate size above which a percentage (often 85–98%, varies by maker) of particles is captured. Not a guarantee. |
| **Absolute** rating | Size above which essentially all particles are captured under a defined test. |
| **Beta ratio** $\beta_x$ | Ratio of particles of size $x$ upstream to downstream. |
| **Efficiency** | Percent removal at a defined size and condition. |

$$\beta_x = \frac{N_{up}(x)}{N_{down}(x)}, \qquad \eta_x = \left(1 - \frac{1}{\beta_x}\right)\times 100\%$$

**Example**

A filter has $\beta_5 = 100$ at 5 µm.

$$\eta_5 = \left(1 - \frac{1}{100}\right) \times 100\% = 99\%$$

**Output**

The filter captures 99% of particles at 5 µm under the test conditions. Beta ratios apply to the specific test (such as ISO 16889 for hydraulic filters). Pneumatic filters are rated under separate methods, so do not mix these claims.

#### Filter Grades Commonly Found in Air Treatment

[Inference: grade names and exact numbers differ by manufacturer, so the table shows the general pattern only.]

| Grade | Typical Function | Typical Removal Rating | Usual Position |
| --- | --- | --- | --- |
| General-purpose / pre-filter | Bulk particles and liquid | About 5–40 µm | Upstream of dryers and fine filters |
| Fine coalescing | Oil aerosol, fine particles | About 1 µm down to 0.01 µm particle size (varies by grade) | After the pre-filter |
| High-efficiency coalescing | Very low oil aerosol | Typically ≤ 0.01 mg/m³ remaining oil aerosol | Precision and paint applications |
| Activated carbon | Oil vapor and odor | Oil vapor reduction to low residuals | After the coalescer |
| Dust (after-filter) | Desiccant and carbon fines | Typically 1 µm or finer | After adsorption dryers and carbon stages |
| Sterile | Microorganisms | Membrane-rated | At point of use in hygienic air |

### Dryers

| Type | Typical PDP | Method | Notes |
| --- | --- | --- | --- |
| Refrigerated | About +3 °C (Class 4) | Cools air to condense water, which is then drained | Low cost, low operating cost. Cannot go below freezing. |
| Desiccant (heatless, regenerative) | −40 °C (Class 2) to −70 °C (Class 1) | Adsorbs water on a desiccant bed, with a purge flow regenerating the off-line tower | Uses a fraction of output air for regeneration, so energy cost is higher. |
| Desiccant (heated or blower purge) | −40 °C to −70 °C | Heat-assisted regeneration | Lower purge air consumption, higher capital cost. |
| Membrane | Typically moderate dew-point suppression, limited to certain ranges | Selective permeation of water vapor | No moving parts, small footprint, suited to point-of-use, with continuous purge loss. |
| Deliquescent | Dependent on inlet temperature, with limited suppression | Hygroscopic tablets dissolve | Rare in modern automation, and consumable. |

The correct dryer depends on the PDP class needed, ambient conditions, flow, and acceptable operating cost.

### Treatment Train Design

#### Typical Sequence

A conventional treatment train, from compressor to point of use:

1. Compressor and **aftercooler** (removes bulk water by cooling).
2. **Wet receiver** (stores air, drops bulk condensate).
3. **Pre-filter / general-purpose filter** (removes bulk liquid and dust).
4. **Dryer** (refrigerated or desiccant).
5. **Coalescing filter** (oil aerosol and fine particles).
6. **Activated carbon filter** (oil vapor), where oil Class 1 or lower is required.
7. **Dust after-filter** (carbon or desiccant fines), when particle class is critical.
8. **Dry receiver** (optional, buffers demand).
9. **Distribution piping** with sloped runs, drain legs, and top-of-main takeoffs.
10. **Point-of-use FRL (filter-regulator-lubricator) or FR (filter-regulator)** at the tool.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="880" height="330" role="img" aria-labelledby="svgT3">
<title id="svgT3">Compressed Air Treatment Train (svg_diagram)</title>
<rect x="0" y="0" width="880" height="330" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Compressed Air Treatment Train (svg_diagram)</text>
<rect x="15" y="60" width="90" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="60" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Compressor +</text>
<text x="60" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">aftercooler</text>
<rect x="125" y="60" width="90" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="170" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Wet receiver</text>
<text x="170" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">+ drain</text>
<rect x="235" y="60" width="90" height="56" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="280" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Pre-filter</text>
<text x="280" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">(bulk)</text>
<rect x="345" y="60" width="90" height="56" rx="6" fill="#fdecea" stroke="#b03a2e" stroke-width="2" />
<text x="390" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Dryer</text>
<text x="390" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">(water class)</text>
<rect x="455" y="60" width="90" height="56" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="500" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Coalescing</text>
<text x="500" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">filter</text>
<rect x="565" y="60" width="90" height="56" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="610" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Carbon</text>
<text x="610" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">(oil vapor)</text>
<rect x="675" y="60" width="90" height="56" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="720" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Dust</text>
<text x="720" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">after-filter</text>
<rect x="785" y="60" width="80" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="825" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Point of</text>
<text x="825" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">use FR</text>
<line x1="105" y1="88" x2="123" y2="88" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a3)" />
<line x1="215" y1="88" x2="233" y2="88" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a3)" />
<line x1="325" y1="88" x2="343" y2="88" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a3)" />
<line x1="435" y1="88" x2="453" y2="88" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a3)" />
<line x1="545" y1="88" x2="563" y2="88" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a3)" />
<line x1="655" y1="88" x2="673" y2="88" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a3)" />
<line x1="765" y1="88" x2="783" y2="88" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a3)" />
<text x="60" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Hot, wet,</text>
<text x="60" y="153" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">oily air</text>
<text x="390" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Sets PDP</text>
<text x="500" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Liquid + aerosol</text>
<text x="610" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Vapor</text>
<text x="825" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Clean, dry</text>
<text x="825" y="153" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">air at tool</text>
<text x="440" y="200" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Contaminant removal by stage (illustrative)</text>
<text x="440" y="226" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Particles: pre-filter, coalescer, after-filter</text>
<text x="440" y="246" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Water: aftercooler, receiver, dryer, drains</text>
<text x="440" y="266" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Oil: coalescer (liquid, aerosol), carbon (vapor)</text>
<text x="440" y="296" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Order matters: each stage protects the one that follows.</text>
</svg>

#### Ordering Rules

- Remove **bulk liquid first**, then fine aerosol, then vapor. A carbon bed flooded with liquid oil saturates immediately.
- A **refrigerated dryer** is normally placed *before* the fine coalescing filters, since cooled air has dropped most of its water, and the coalescer then works on liquid-free air.
- A **desiccant dryer** is protected by an upstream coalescing filter (oil fouls desiccant) and followed by a dust after-filter (desiccant fines).
- Place **point-of-use filtration** close to sensitive loads, since distribution piping can re-contaminate air.
- Distribution piping should not be the source of contamination. Stainless, aluminum, or coated piping and sloped runs with drain legs reduce corrosion scale and pooled condensate.

#### Mapping Class to Hardware

[Inference: the following mappings reflect common practice, and exact equipment grades must be confirmed against manufacturer performance data and measurement.]

| Target class | Typical treatment |
| --- | --- |
| `[3:4:3]` | Pre-filter, refrigerated dryer, general coalescing filter |
| `[2:4:2]` | Pre-filter, refrigerated dryer, fine coalescing filter, particulate after-filter |
| `[1:4:1]` | Pre-filter, refrigerated dryer, high-efficiency coalescing filter, carbon filter, after-filter |
| `[1:2:1]` | Pre-filter, coalescing filter, desiccant dryer (−40 °C), carbon filter, after-filter |
| `[1:1:1]` | As above with −70 °C desiccant dryer and tight control of the downstream line |
| `[x:x:0]` | Oil-free compressor (certified Class 0), with intake and water treatment as needed |

#### Sizing Filters and Dryers

Filter and dryer capacities are rated at reference conditions. The usable flow at actual pressure and temperature differs.

**Pressure correction.** Rated flow is quoted at a reference inlet pressure (commonly 7 bar(g)). At lower pressure, capacity falls roughly in proportion to absolute pressure. As a first-order correction:

$$Q_{actual} \approx Q_{rated}\,\frac{p_{actual,abs}}{p_{ref,abs}}$$

Manufacturers publish correction factor tables, which should be used in preference to this relation.

**Temperature correction.** Dryers (especially refrigerated) are rated at a reference inlet temperature, commonly 35 °C, and ambient of 25 °C. Hotter inlet air carries much more water, so dryer capacity drops. Use the manufacturer's temperature correction factors.

**Example**

A fine coalescing filter is rated for 600 L/min free air at 7 bar(g). The EOAT supply runs at 5 bar(g). Take $p_{atm} = 1.013$ bar.

$$p_{ref,abs} = 8.013\ \text{bar}, \qquad p_{actual,abs} = 6.013\ \text{bar}$$



$$Q_{actual} \approx 600 \times \frac{6.013}{8.013} = 450\ \text{L/min}$$

**Output**

The filter handles about 450 L/min free air at 5 bar(g), so a peak demand above that requires a larger filter. Use the manufacturer's correction table for final selection.

**Pressure drop.** Clean filters add differential pressure, commonly in the range of tenths of a bar when new at rated flow, rising as the element loads. Oversizing the filter lowers pressure drop and extends element life. Differential-pressure gauges or indicators signal when to replace elements.

### Measurement and Verification

#### Test Methods (ISO 8573 Series)

| Part | Subject |
| --- | --- |
| ISO 8573-1 | Contaminants and purity classes |
| ISO 8573-2 | Oil aerosol content |
| ISO 8573-3 | Humidity |
| ISO 8573-4 | Solid particle content |
| ISO 8573-5 | Oil vapor and organic solvent content |
| ISO 8573-6 | Gaseous contaminants |
| ISO 8573-7 | Viable microbiological contaminants |
| ISO 8573-8 | Solid particle content by mass concentration |
| ISO 8573-9 | Liquid water content |

Part numbering and titles can change between editions, so verify against the current catalog.

#### Instruments

| Parameter | Common Instrument |
| --- | --- |
| Pressure dew point | Chilled-mirror or capacitive polymer / ceramic dew-point sensor |
| Particle count | Optical particle counter with isokinetic sampling and a pressure reducer |
| Oil aerosol | Filter-membrane gravimetric or photoionization methods per ISO 8573-2 |
| Oil vapor | Adsorption tube sampling followed by lab analysis, or PID sensor |
| Liquid water | Coalescing sampler with gravimetric determination |

Measurements require correct sampling: isokinetic probes, a stable regulated sample pressure, and corrections to reference conditions. Poor sampling gives misleading results, especially for particles and oil aerosol.

#### Acceptance and Monitoring

1. Define the target class at each critical point of use.
2. Take baseline measurements at the point of use under normal demand.
3. Record differential pressure across each filter and dew point at the dryer outlet.
4. Replace elements on pressure-drop or time criteria, whichever comes first, using the manufacturer's interval.
5. Re-measure after major maintenance, compressor changes, or contamination events.

### Maintenance

| Item | Typical Practice |
| --- | --- |
| Coalescing and particulate elements | Replace at the manufacturer's interval (commonly around 12 months) or when differential pressure reaches the limit |
| Carbon elements | Replace on schedule, since they cannot signal saturation by pressure drop alone |
| Automatic drains | Test regularly. Failed-closed drains let liquid pass to downstream elements, and failed-open drains waste air |
| Desiccant beds | Replace per manufacturer guidance. Monitor outlet PDP and watch for breakthrough |
| Refrigerated dryer | Clean condenser, check drain, verify PDP |
| Piping and receivers | Drain receivers, inspect internal corrosion, check for scale |
| Regulators and lubricators | Inspect seats, refill compatible lubricant where used |

**Lubrication note.** Many modern pneumatic components are **pre-lubricated for life** and should run on **non-lubricated** air. Adding oil mist to a system previously run on lubricated air can be needed, but once oil is removed from the air, it generally cannot be reintroduced without washing out factory grease. Do not mix practices. Follow the component maker's guidance.

### Common Failure Modes

| Symptom | Likely Cause | Check or Remedy |
| --- | --- | --- |
| Water in air lines or valves | Dryer undersized or failed, drain failure, line colder than PDP | Check PDP, drains, line temperatures. Lower PDP if needed. |
| Ice at exhaust or ejector silencer | Moist air expanding rapidly | Use a lower PDP dryer. Add exhaust silencer with larger area. |
| Valves stick or respond slowly | Particulates, oil varnish, water-oil emulsions | Add or replace filters. Check oil carryover and element condition. |
| Ejector loses performance | Nozzle contamination, clogged silencer, wet supply air | Clean or replace nozzle. Add a fine point-of-use filter. |
| Paint defects (fisheyes, craters) | Oil or silicone in air or on EOAT components | Use oil-free supply with a carbon stage and silicone-free components. |
| Oil appears downstream of a filter | Saturated element, flooded coalescer, bypass | Replace element. Add a pre-filter. Check for filter housing leakage. |
| Filter pressure drop climbs fast | Heavy contamination upstream, undersized filter | Locate source (compressor, pipe scale). Resize or add a pre-filter. |
| Rust or scale in lines | Corroded black-iron piping with wet air | Replace piping, lower PDP, improve drain, add a point-of-use filter. |
| Odor or taste in air | Oil vapor, hydrocarbon intake | Add or renew a carbon stage, move the compressor intake. |
| Desiccant dust in valves | No after-filter, desiccant attrition | Add or replace the dust after-filter. |

Behavior varies with component design, installation, and environment, so treat the table as a diagnostic starting point.

### Design Workflow

```mermaid
flowchart TD
    A["Identify the most sensitive component or process"] --> B["Read datasheet air-quality limits"]
    B --> C["Select ISO 8573-1 target class at point of use"]
    C --> D{"PDP below the coldest line temperature?"}
    D -- No --> E["Choose a drier dryer, such as desiccant"]
    E --> D
    D -- Yes --> F["Select oil class and stages: coalescer, carbon if needed"]
    F --> G["Select particle stages: pre-filter and after-filter"]
    G --> H["Size filters and dryer at actual pressure, flow, and temperature"]
    H --> I["Design piping: slope, drains, corrosion-resistant material"]
    I --> J["Add point-of-use filter-regulator at the tool"]
    J --> K["Measure at point of use and set maintenance intervals"]
```

### Safety Considerations

- Compressed air systems store energy. Depressurize and verify zero pressure before opening filter housings, since bowls under pressure can fail violently. Bowl guards and metal bowls reduce risk, and plastic bowls must be compatible with the chemicals present (some oils, solvents, and cleaning agents craze plastic).
- **Never use compressed air treated for general use as breathing air.** Breathing air requires separate standards (such as EN 12021 in Europe and CGA G-7.1 in the US), including limits on carbon monoxide and carbon dioxide, and dedicated equipment.
- Desiccant dust and spent carbon are respiratory irritants. Follow safety data sheets when handling.
- Condensate contains oil and may be regulated waste. Use an oil-water separator and follow local discharge rules.
- Drain valves discharging at pressure can throw debris and fluid. Direct the discharge safely.
- Exhaust silencers and mufflers can clog and raise back-pressure, so inspect them as part of maintenance.
- Verify applicable standards: ISO 4414 (pneumatic fluid power safety), ISO 8573 series (air purity), and relevant food, medical, or workplace regulations.

### Applicable Standards

Verify current revisions and applicability.

| Standard | Subject |
| --- | --- |
| ISO 8573-1 | Compressed air: contaminants and purity classes |
| ISO 8573-2 to -9 | Test methods for oil aerosol, humidity, particles, oil vapor, gases, microbiological contaminants, and liquid water |
| ISO 12500 (parts 1–4) | Filters for compressed air: test methods for oil aerosol, oil vapor, particulates, and bulk liquid |
| ISO 7183 | Compressed-air dryers: specifications and test |
| ISO 8778 | Pneumatic fluid power: standard reference atmosphere |
| ISO 4414 | Pneumatic fluid power: general safety requirements |
| ISO 1217 | Displacement compressors: acceptance tests |
| ISO 22000 / BCAS-IOFI guidance | Food safety and food-grade compressed air practice (verify applicability) |
| ISO 14644-1 | Cleanroom air cleanliness classes (for ambient air, distinct from compressed air purity) |
| EN 12021 / CGA G-7.1 | Breathing air quality (not for general EOAT air) |

### Related Topics

- Compressed air generation and compressor selection
- Pressure regulation and flow control circuits
- Tubing, fittings, and flow sizing
- Vacuum generation and ejector sizing
- Filter-regulator-lubricator (FRL) unit selection and placement
- Piping material selection and distribution layout
- Oil-free air strategies and food-grade lubricants
- Condensate management and oil-water separation
- Energy efficiency and leak management in compressed air systems
- Silicone-free and paint-compatible tooling design

**Conclusion**

ISO 8573-1 expresses compressed-air purity as a three-part class for particles, water, and oil, and the class must be specified at the point of use. Water classes depend on pressure dew point staying below the coldest temperature along the line, oil classes depend on controlling liquid, aerosol, and vapor, and particle classes depend on staged filtration. A treatment train should remove bulk liquid first, then fine aerosol, then vapor, with filters and dryers sized at actual flow, pressure, and temperature. Finally, verify by measurement at the point of use and maintain elements on schedule.