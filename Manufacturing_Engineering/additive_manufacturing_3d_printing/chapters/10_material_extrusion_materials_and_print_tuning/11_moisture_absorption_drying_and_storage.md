## Moisture Absorption, Drying and Storage


### Overview

Many filaments used in material extrusion (FFF) take up water from the surrounding air. The absorbed water does not usually change how a spool looks or feels, but it changes how the material extrudes, how the finished part looks, and in some polymers how the molecular structure survives melting. Moisture management is therefore a process-control discipline: know which materials are sensitive, keep them dry in storage, dry them before printing, and keep them dry during printing.

The topic has three connected parts:

- **Absorption:** how and how fast a polymer takes up water, and how much it holds at equilibrium
- **Drying:** how water is removed, and what temperature, time and equipment make that practical without damaging the spool or the polymer
- **Storage:** how to limit re-absorption between drying and printing, and during long prints

**Key Points**

- Water uptake is driven by polymer polarity and free volume. Polymers with many polar groups that can hydrogen-bond (nylons, PVA and BVOH, TPU, PC, PETG, PEI, PPSU) absorb the most. Non-polar polymers (PP, PE) absorb almost none.
- Two separate failure modes occur at print temperature. **Steam formation** in the melt causes bubbles, popping, stringing and rough surfaces, and it is reversible in the sense that drying fixes the next print. **Hydrolysis** cleaves polymer chains in condensation polymers (polyesters, polyamides, polycarbonate, polyurethane) at melt temperature and permanently lowers molecular weight and toughness. Drying after the fact cannot undo it.
- Equilibrium moisture content depends on relative humidity (RH), temperature and polymer. The rate of uptake depends on diffusion, filament diameter, and how exposed the spool is.
- Drying is a diffusion process. Time scales with the square of the filament radius and falls steeply as temperature rises, but the temperature ceiling is set by the polymer's glass transition (Tg) or softening behavior, since spools deform and filament fuses to itself.
- Dry filament starts re-absorbing immediately. Hygroscopic materials such as nylon, PVA and BVOH can pick up enough water to degrade a print within a few hours of open-air exposure, so printing from a sealed, desiccated dry box matters more than the drying step itself for these materials.
- Weighing a spool before and after drying is a simple check, but it only works well when the moisture mass is large relative to the balance resolution (nylon, PVA, BVOH, TPU). For low-uptake materials, visual and acoustic print symptoms are more practical indicators.
- Humidity indicator cards and hygrometers measure the air in a container, not the moisture inside the filament, so they are indirect indicators.
- Drying temperatures from a datasheet are guidance. Verify against the manufacturer's technical data sheet (TDS) and against the temperature rating of the spool and the dryer.

### Polymer Chemistry of Water Uptake

Water is a small, polar molecule. It dissolves into a polymer mainly in the amorphous regions, where chains have free volume and polar sites available. Crystalline regions are densely packed and largely exclude water.

**Mechanisms:**

- **Hydrogen bonding:** hydroxyl (-OH), amide (-CONH-), urethane, ester, carbonate and imide groups can all accept or donate hydrogen bonds to water.
- **Free volume:** amorphous polymers with more free volume hold more water at the same polarity.
- **Crystallinity:** higher crystallinity lowers uptake, because water goes only into the amorphous fraction.
- **Fillers and additives:** natural fibers (wood, cellulose, hemp) and some colorants and processing aids add hygroscopic sites. Carbon fiber and glass fiber do not absorb water themselves, but the matrix still does.
- **Plasticization:** absorbed water sits between chains, loosens them, lowers Tg and softens the material. This is why wet nylon is tougher but less stiff, and why wet PVA and BVOH become sticky and soft.

**Effect of crystallinity (simplified):** if water enters only the amorphous phase, the overall equilibrium uptake scales roughly with the amorphous fraction:

$$M_{eq} \approx (1 - X_c)\, M_{eq,am}$$

where $X_c$ is the crystalline mass fraction and $M_{eq,am}$ is the equilibrium uptake of the fully amorphous polymer. This is a first-order model and ignores that crystals can alter chain constraint in the amorphous regions [Inference].

**Example**

A nylon with fully amorphous equilibrium uptake of 12% and crystallinity of 35% is estimated to absorb about:

$$M_{eq} \approx (1 - 0.35)(12\%) = 7.8\%$$

Measured values for nylons depend on grade, humidity and test method, so use this only as a rough illustration.

```mermaid
flowchart TD
    A["Humid air around filament"] --> B["Water adsorbs on filament surface"]
    B --> C["Water diffuses into amorphous regions"]
    C --> D["Hydrogen bonding to polar groups"]
    D --> E["Plasticization: lower Tg, softer filament"]
    E --> F["Heating in the hotend"]
    F --> G["Steam bubbles: popping, foam, stringing"]
    F --> H{"Condensation polymer?"}
    H -->|"Yes: PA, PET/PETG, PC, TPU, PEI"| I["Hydrolysis: chain scission, permanent loss of toughness"]
    H -->|"No: PLA is a polyester but hydrolyzes more slowly; PP, PE, ABS"| J["Mainly steam defects"]
```

### Moisture Sensitivity by Material

| Material family | Approximate equilibrium uptake in humid air | Sensitivity during printing | Notes |
| --- | --- | --- | --- |
| PLA | ~0.3% to 1% | Moderate | Wet PLA strings, loses gloss, and becomes brittle. Hydrolysis is slow at print temperature but real with prolonged exposure |
| PETG and copolyesters | ~0.1% to 0.4% | Moderate to high | Strings heavily and pops when wet. Hydrolysis lowers toughness |
| ABS and ASA | ~0.2% to 0.5% | Low to moderate | Defects appear as bubbles and rough surfaces. Hydrolysis is not the main concern |
| Nylon (PA6, PA66) | ~7% to 10% at saturation, ~2.5% to 3.5% at 50% RH | Very high | Fastest and largest uptake of common filaments |
| PA12, PA11 and long-chain nylons | ~1% to 2% at saturation | Moderate to high | Much lower than PA6 and PA66, but still needs drying |
| Polycarbonate | ~0.15% to 0.35% | High | Very sensitive to hydrolysis at melt temperature despite small uptake |
| TPU and TPE | ~0.3% to 1% | High | Polyester-based grades also hydrolyze |
| PP and PE | <0.05% | Very low | Drying rarely needed except for filled or modified grades |
| PEI and PPSU | ~0.4% to 1.3% | Very high | Dry at high temperature before printing |
| PEEK, PEKK, PPS | ~0.02% to 0.5% | Low to moderate | Low uptake, but drying is still standard practice |
| PVA and BVOH | Several percent, rapidly | Extreme | Absorb moisture within minutes to hours, and dry box printing is effectively mandatory |
| Wood, cellulose and bio-filled | Elevated, filler dependent | High | Filler absorbs water and thermally degrades at modest temperatures |
| Carbon or glass fiber filled | Set by the matrix | Matrix dependent | Fibers do not remove matrix sensitivity |

Values are approximate and depend on grade, humidity, temperature and measurement method. Confirm against the TDS.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 380" width="740" height="380" role="img">
<title>Approximate Equilibrium Moisture Uptake by Filament Type (svg_diagram)</title>
<rect x="0" y="0" width="740" height="380" fill="#ffffff" />
<text x="370" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Approximate Equilibrium Moisture Uptake, wt% (svg_diagram)</text>
<line x1="170" y1="55" x2="170" y2="310" stroke="#444444" stroke-width="1.5" />
<line x1="170" y1="310" x2="690" y2="310" stroke="#444444" stroke-width="1.5" />
<line x1="170" y1="310" x2="170" y2="316" stroke="#444444" />
<line x1="274" y1="310" x2="274" y2="316" stroke="#444444" />
<line x1="378" y1="310" x2="378" y2="316" stroke="#444444" />
<line x1="482" y1="310" x2="482" y2="316" stroke="#444444" />
<line x1="586" y1="310" x2="586" y2="316" stroke="#444444" />
<line x1="690" y1="310" x2="690" y2="316" stroke="#444444" />
<text x="170" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">0</text>
<text x="274" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">2</text>
<text x="378" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">4</text>
<text x="482" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">6</text>
<text x="586" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">8</text>
<text x="690" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">10</text>
<text x="160" y="82" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PA6 (saturation)</text>
<rect x="170" y="66" width="494" height="22" fill="#1A5FA8" />
<text x="672" y="82" font-family="sans-serif" font-size="11" fill="#222222">~9.5</text>
<text x="160" y="122" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PA12 (saturation)</text>
<rect x="170" y="106" width="78" height="22" fill="#2F7FD0" />
<text x="256" y="122" font-family="sans-serif" font-size="11" fill="#222222">~1.5</text>
<text x="160" y="162" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PEI</text>
<rect x="170" y="146" width="62" height="22" fill="#4C9BE8" />
<text x="240" y="162" font-family="sans-serif" font-size="11" fill="#222222">~1.2</text>
<text x="160" y="202" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">TPU</text>
<rect x="170" y="186" width="42" height="22" fill="#4C9BE8" />
<text x="220" y="202" font-family="sans-serif" font-size="11" fill="#222222">~0.8</text>
<text x="160" y="242" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PLA</text>
<rect x="170" y="226" width="31" height="22" fill="#9AC4F0" />
<text x="209" y="242" font-family="sans-serif" font-size="11" fill="#222222">~0.6</text>
<text x="160" y="282" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PC / PETG / ABS</text>
<rect x="170" y="266" width="16" height="22" fill="#9AC4F0" />
<text x="194" y="282" font-family="sans-serif" font-size="11" fill="#222222">~0.3</text>
<text x="370" y="366" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">Approximate values; PVA and BVOH (several percent, rapid) omitted for scale. Grade dependent.</text>
</svg>

### Absorption Kinetics and Equilibrium

#### Fickian diffusion

For a filament of diameter $d$, water uptake is commonly modeled as Fickian diffusion into a cylinder. A useful characteristic time for uptake (or release) is:

$$t_c \approx \frac{r^{2}}{D}$$

where $r = d/2$ is the filament radius and $D$ is the effective diffusion coefficient of water in the polymer at that temperature.

**Example**

For 1.75 mm filament, $r = 0.875$ mm $= 8.75 \times 10^{-4}$ m. With $D = 1 \times 10^{-12}$ m²/s (a plausible order of magnitude for water in nylon at room temperature [Inference]):

$$t_c \approx \frac{(8.75 \times 10^{-4})^{2}}{1 \times 10^{-12}} \approx 7.7 \times 10^{5}\ \text{s} \approx 8.9\ \text{days}$$

This shows that the filament surface layers pick up water within hours while the core takes days to weeks to equilibrate. A freshly opened spool therefore has a moisture gradient, and a long spool exposed for a day has a wet outer layer on the winding.

**Why 2.85 mm filament dries more slowly:** because $t_c \propto r^2$, the larger-diameter filament takes about $(2.85/1.75)^2 \approx 2.65$ times longer to dry and absorb than 1.75 mm filament under the same conditions.

#### Temperature dependence

Diffusion accelerates with temperature following an Arrhenius relationship:

$$D = D_0 \exp\left(-\frac{E_a}{RT}\right)$$

where $D_0$ is a pre-exponential factor, $E_a$ the activation energy, $R$ the gas constant and $T$ the absolute temperature.

**Example**

With $E_a = 40$ kJ/mol, raising the drying temperature from 25 °C (298 K) to 70 °C (343 K):

$$\frac{D_{70}}{D_{25}} = \exp\left[\frac{E_a}{R}\left(\frac{1}{298} - \frac{1}{343}\right)\right] = \exp\left[\frac{40000}{8.314}(0.003356 - 0.002915)\right] \approx e^{2.12} \approx 8.4$$

Drying at 70 °C removes water roughly 8 times faster than at room temperature under these assumptions, and the characteristic time falls by about the same factor. Activation energies vary by polymer [Inference].

#### Equilibrium moisture content

At equilibrium the moisture content depends on RH. For many polymers the sorption isotherm is roughly linear at low RH and curves upward at high RH. A simplified first-order form is:

$$M_{eq} \approx k_s \cdot \text{RH}$$

where $k_s$ is a polymer-specific sorption coefficient (in wt% per unit RH fraction) and RH is a fraction between 0 and 1. The linear form is only reliable at low to moderate humidity. Lowering RH around the filament lowers the equilibrium moisture content, which is why desiccated storage works and why hot, humid conditions are the worst case [Inference].

**Example**

A nylon with a measured 3% equilibrium uptake at 50% RH gives $k_s \approx 6\%$ per unit RH fraction. At 15% RH, the estimated equilibrium uptake is about $0.15 \times 6\% \approx 0.9\%$, which is still enough to cause visible defects in a sensitive print. Dry storage at very low RH is therefore needed, and drying to a low starting moisture content is not sufficient on its own [Inference].

#### Temperature and relative humidity of air

Air at the same RH holds more water vapor at higher temperature, so a closed printer enclosure at 50 °C and the same absolute humidity as the room has a much lower RH than the room. This is why warm dry boxes keep filament dry and why a warm enclosure alone does not prevent re-absorption if humid air keeps entering.

### Effects of Moisture on Printing and Parts

**During printing (steam and hydrolysis):**

- **Popping and crackling:** water vaporizes in the melt zone and forms steam bubbles, producing audible pops.
- **Foam and bubbles:** gas voids in the extrudate and in the part.
- **Stringing and oozing:** steam and plasticization lower melt viscosity and increase drool.
- **Rough, fuzzy or matte surfaces:** steam bursts disturb the surface.
- **Weak layers:** voids and reduced interlayer bonding.
- **Clogging:** water in PVA or BVOH promotes degradation and carbonization. Wet wood-filled filament may char.
- **Inconsistent extrusion:** variable flow from bubbles.
- **Hydrolytic degradation:** for condensation polymers, chain scission lowers molecular weight, with permanent loss of strength, elongation and impact resistance. The part may look acceptable and still be weak.

**Hydrolysis rate (qualitative):** the rate of hydrolysis rises with temperature and with water concentration. A simple rate expression is:

$$\frac{dM_n^{-1}}{dt} \propto k_h\,[\text{H}_2\text{O}]$$

where $M_n$ is number-average molecular weight and $k_h$ is a temperature-dependent rate constant. Each chain scission raises the count of chain ends, so inverse molecular weight grows with time. This is a qualitative relationship, and actual rates depend strongly on polymer, temperature and catalyst impurities [Inference].

**In finished parts (service moisture):**

- **Plasticization:** water lowers Tg, stiffness and strength in nylon, PVA and TPU-type materials, while raising toughness and elongation in nylon.
- **Swelling:** parts absorb water and change dimensions. Nylons swell on the order of 0.2% to 0.3% linear per 1% absorbed moisture [Inference, grade dependent].
- **Dimensional drift:** tolerances measured dry change as the part equilibrates with ambient humidity.
- **Property drift:** heat deflection and creep behavior change.
- **Hydrolysis in service:** hot, humid service degrades polyester, polyamide and polyurethane parts over time.

### Measuring Moisture

| Method | What it measures | Practicality | Notes |
| --- | --- | --- | --- |
| Spool weighing | Mass change on drying | High for nylon, PVA, BVOH, TPU | Compare mass before and after drying to estimate water lost. Needs a balance with enough resolution |
| Print symptoms | Popping, stringing, surface | Very high | Indirect and lagging, but the most common indicator |
| Hygrometer in the dry box | Air RH | High | Measures air only, not filament |
| Humidity indicator card | Air RH threshold | High | Color change at set RH levels |
| Karl Fischer titration | Water content of a sample | Low (lab) | Standard reference method |
| Loss-on-drying moisture analyzer | Mass loss on heating | Moderate (lab or workshop) | Can overestimate if volatiles other than water are lost |
| Thermogravimetric analysis (TGA) | Mass loss versus temperature | Low (lab) | Separates water from other volatiles by temperature |
| Dielectric or capacitance probes | Electrical response to moisture | Low | Mostly for pellets in industrial settings |

**Estimating water mass in a spool:** with moisture content $u$ relative to dry mass:

$$m_{water} = m_{wet} \cdot \frac{u}{1+u}$$

**Example**

A 1000 g nylon spool at $u = 0.03$ (3%):

$$m_{water} \approx 1000 \cdot \frac{0.03}{1.03} \approx 29.1\ \text{g}$$

After drying, the spool should be about 29 g lighter, which a kitchen scale resolves. For PC at $u = 0.003$ the water mass is about 3 g, which is much harder to detect, so weighing is less useful for low-uptake materials.

**Estimating moisture content from a weight change:** if a spool loses $\Delta m$ on drying from initial mass $m_0$, the moisture content relative to the final dry mass is:

$$u = \frac{\Delta m}{m_0 - \Delta m}$$

**Example**

A spool starts at 1030 g and ends at 1000 g after drying ($\Delta m = 30$ g):

$$u = \frac{30}{1030 - 30} = 0.03 \quad (3\%)$$

This assumes that the only mass lost is water and that the spool and packaging are unchanged. A tared, empty spool reference gives a more accurate result.

### Drying Methods and Equipment

| Method | Typical conditions | Pros | Cons |
| --- | --- | --- | --- |
| Dedicated filament dryer | Fixed or adjustable temperature, often up to ~70 °C, some models up to ~90 °C or higher | Convenient, sealed, many can print directly from the dryer | Limited maximum temperature, slow for nylon and high-temperature polymers |
| Convection oven (household or lab) | Accurate temperature control, circulating air | Can reach higher temperatures, suits PC, PEI, nylon | Household ovens often have poor temperature accuracy, so verify with a thermometer. Food contamination and fire hazards |
| Vacuum oven | Reduced pressure plus heat | Fastest and most effective, lowers boiling point of water | Expensive. Check that the spool can survive vacuum and temperature |
| Desiccant dry box (passive) | Sealed container with desiccant | Cheap, keeps dry filament dry | Slow and weak for removing water from wet filament |
| Heated dry box with desiccant | Warm sealed container with desiccant | Good for printing, maintains low RH around the spool | Heating power and temperature limits vary |
| Food dehydrator | Warm, circulating air, adjustable | Cheap, readily available | Temperature accuracy varies, and a dehydrator used for filament should not be used for food |
| Desiccant-based dry cabinet | Low-RH cabinet, often 5% to 20% RH | Good storage for many spools | Does not actively dry heavily wet filament quickly |
| Hot-air dryers for pellets (industrial) | Dried air with a dew point of about -40 °C | Industry standard for pellets | Not usually used for spooled filament |

**Desiccant types:**

- **Silica gel:** common, regenerates by heating (often around 100 to 120 °C, per the supplier), and many types include color-change indicator beads. Capacity is reasonable at moderate humidity.
- **Molecular sieve (zeolite):** reaches lower RH than silica gel, holds water strongly at low humidity and regenerates at higher temperature (often about 200 to 300 °C, per the supplier). Better for very hygroscopic materials such as nylon, PVA and BVOH.
- **Clay desiccants:** low cost and lower capacity.

Consider desiccant capacity in terms of the water load: a desiccant absorbs a limited percentage of its own mass in water, so saturated desiccant stops working and must be regenerated or replaced.

### Drying Conditions by Material

| Material | Typical drying temperature | Typical drying time | Notes |
| --- | --- | --- | --- |
| PLA | ~40 to 55 °C | ~4 to 8 h | Stay below the point where the spool or filament softens (PLA Tg is ~55 to 65 °C) |
| PETG | ~60 to 65 °C | ~4 to 6 h | Spools can deform near 70 °C |
| ABS and ASA | ~60 to 80 °C | ~4 to 6 h | Check spool rating |
| Nylon (PA6, PA66) | ~70 to 80 °C | ~8 to 12 h or more | Longer for heavily saturated filament. Some grades call for higher temperature or vacuum |
| PA12 and PA11 | ~70 to 80 °C | ~4 to 8 h | Less hygroscopic than PA6 and PA66 |
| Polycarbonate and PC blends | ~70 to 100 °C (filament), higher for pellets | ~6 to 12 h | Follow the TDS and spool rating |
| TPU and TPE | ~50 to 70 °C | ~4 to 8 h | Soft grades and spools deform at higher temperatures |
| PP | Usually not required | Brief if used | Filled and modified grades may benefit |
| PEI and PPSU | ~120 to 150 °C | ~4 to 8 h or more | Requires dryers and spools rated for high temperature |
| PEEK and PEKK | ~120 to 150 °C | ~3 to 6 h | Requires rated equipment |
| PPS | ~100 to 120 °C | ~2 to 4 h | Requires rated equipment |
| PVA and BVOH | ~45 to 60 °C | ~4 to 12 h | Some BVOH grades tolerate higher temperature. Follow the TDS |
| Wood and bio-filled | ~40 to 50 °C | ~4 to 8 h | Heat degrades natural fillers |
| Carbon or glass filled | Match the matrix | Match the matrix | Fibers do not change the matrix requirement |

These are typical starting points, not guarantees. Always follow the manufacturer's TDS and the temperature rating of the spool and the dryer. Longer drying at lower temperature is gentler than shorter drying at higher temperature.

**Temperature ceiling:** keep the drying temperature below the point where the filament softens and fuses to adjacent windings. A common rule of thumb for amorphous polymers is to stay at least about 10 to 20 °C below Tg [Inference]. Semicrystalline polymers can often be dried closer to or above their Tg without fusion, since crystals hold the structure, but the spool itself may still deform.

```mermaid
flowchart TD
    A["New or stored spool"] --> B{"Material moisture sensitivity"}
    B -->|"High: PA, PVA, BVOH, PC, PEI, TPU"| C["Dry per TDS before every critical print"]
    B -->|"Moderate: PETG, PLA, ABS"| D{"Print symptoms or long storage?"}
    B -->|"Low: PP, PE"| E["Print directly, dry only filled grades"]
    D -->|"Yes"| C
    D -->|"No"| F["Print, monitor for popping and stringing"]
    C --> G["Weigh spool before and after, if practical"]
    G --> H["Load into sealed dry box with desiccant"]
    H --> I["Print through short PTFE feed path"]
    I --> J{"Print quality acceptable?"}
    J -->|"No: bubbles, strings"| C
    J -->|"Yes"| K["Return spool to sealed storage"]
```

### Drying Procedure

1. **Check ratings:** confirm the TDS drying temperature and the maximum safe temperature of the spool, the dryer and any PTFE or plastic parts in the path.
2. **Prepare the spool:** remove the filament from sealed packaging. For heavily wet or deformable spools, rewind onto a rated spool or use an open rack.
3. **Set temperature and time:** start at the lower end of the recommended range and extend time for heavily saturated filament.
4. **Maximize airflow:** circulating air improves drying. Standing the spool upright with the winding exposed lets air reach the filament.
5. **Weigh if practical:** record the mass before and after drying to verify water loss.
6. **Cool in a dry environment:** moving hot filament into humid air invites re-absorption. Let the spool cool in the dryer or sealed with desiccant.
7. **Transfer promptly:** move the spool directly to a sealed dry box and print.
8. **Test print:** run a short test, and listen for popping and inspect for strings and bubbles.

**Drying time estimate:** if drying is diffusion-limited and the characteristic time at the drying temperature is $t_c$, the remaining moisture fraction after time $t$ follows approximately an exponential decay for a long cylinder at late times:

$$\frac{M(t)}{M_0} \approx \exp\left(-\frac{t}{\tau}\right), \qquad \tau \approx \frac{r^{2}}{5.78\,D}$$

where $\tau$ is a time constant derived from the first root of the Bessel function for a cylinder (about 2.405, squared as 5.78) and $D$ is the diffusion coefficient at the drying temperature. This is a late-time asymptote for an idealized cylinder and neglects spool geometry, winding density and surface-evaporation limits [Inference].

**Example**

With $r = 8.75 \times 10^{-4}$ m and a drying-temperature diffusion coefficient of $D = 8 \times 10^{-12}$ m²/s (roughly 8 times the room-temperature value used earlier):

$$\tau \approx \frac{(8.75 \times 10^{-4})^{2}}{5.78 \times 8 \times 10^{-12}} \approx 1.66 \times 10^{4}\ \text{s} \approx 4.6\ \text{h}$$

To reduce moisture to 10% of its starting value requires $t = \tau \ln(10) \approx 10.6$ h. This matches the common practice of drying nylon for about 8 to 12 hours, but real spools, with many tightly wound layers, are slower than a single isolated filament because water must escape through the winding [Inference].

### Storage

#### Principles

Storage aims to hold the filament at a low equilibrium moisture content for as long as possible. Three levers exist: lower the RH around the filament, slow the ingress of humid air, and reduce temperature swings that pump humid air in and out of containers (breathing).

#### Storage options

| Option | Typical performance | Notes |
| --- | --- | --- |
| Original resealable bag with desiccant | Good for weeks to months if kept sealed | Reseal immediately after use, and replace desiccant when the indicator changes |
| Vacuum bag | Good if the seal holds | A vacuum alone does not dry filament, so dry it first. Some bags leak slowly |
| Airtight box with desiccant | Good, typical for several spools | Use a gasket seal, and place desiccant in a container away from the filament, so that beads cannot fall into windings |
| Heated dry box (printing) | Excellent during printing | Warm air lowers RH, and many boxes include a hygrometer |
| Dry cabinet | Excellent for many spools | Higher cost, often 5% to 20% RH |
| Open shelf | Poor | Hygroscopic materials degrade within hours to days, depending on humidity |

#### Target humidity

Many users aim for roughly under 15% to 20% RH inside a storage container for sensitive materials, and under about 30% for less sensitive ones. For very hygroscopic materials (nylon, PVA, BVOH), a tighter target and active heated dry boxes are common practice. Because equilibrium uptake scales with RH, halving the RH roughly halves the equilibrium moisture content in the linear regime [Inference].

#### Container leak behavior

A sealed container is never perfectly airtight. Water vapor ingress follows a permeation rate that depends on the seal, the container material and the vapor pressure difference. A simple model for RH inside a sealed container with desiccant is a balance between ingress and desiccant uptake. Desiccant capacity is finite, so a leaky container eventually saturates its desiccant, which is why indicator beads and a hygrometer are useful and why opening and closing containers frequently shortens desiccant life.

**Desiccant sizing (rough):** the water mass that must be absorbed is the ingress over the storage period plus the water in the initial air volume. For a box of volume $V$ at initial absolute humidity $\rho_v$:

$$m_{air} = \rho_v \, V$$

**Example**

A 20 L box filled with room air at 25 °C and 50% RH. The saturation vapor density at 25 °C is about 23 g/m³, so the absolute humidity is about 11.5 g/m³:

$$m_{air} \approx 11.5\ \text{g/m}^3 \times 0.020\ \text{m}^3 \approx 0.23\ \text{g}$$

Just 0.23 g of water vapor is in the air of the box, and a few grams of silica gel can absorb it. The ongoing ingress through seals and the water desorbing from the filament and container walls are what actually saturate the desiccant over weeks. This explains why a box with only a small amount of desiccant works at first and then fails slowly [Inference].

#### Practical storage habits

- Dry hygroscopic filament before sealed storage, since sealing wet filament preserves wet filament.
- Store spools in sealed containers with desiccant and a hygrometer, and check the reading when opening.
- Return spools to storage promptly after printing.
- Label spools with the date opened and the last drying date.
- Replace or regenerate desiccant when indicator beads change color, following the desiccant supplier's regeneration instructions.
- Avoid large temperature swings, since cooling a sealed container increases RH inside.
- Keep desiccant in a separate pouch or perforated container to avoid beads contacting the filament.
- Buy and store hygroscopic materials in smaller spools if you print them infrequently.

### Printing From a Dry Box

For hygroscopic materials, drying before the print is not enough, because a long print exposes the spool to room air for hours.

**Setup:**

- Use a sealed box with a small, low-friction filament exit port, preferably through a PTFE tube fitting that limits air entry.
- Keep the PTFE path from box to extruder short and with large-radius bends.
- Use a heated box for PVA, BVOH, nylon, PC and similar materials.
- Place a hygrometer inside the box and check it before starting.
- Place a desiccant pack inside, away from the filament and spool rotation.
- Use a spool holder with low friction, such as bearings or rollers, to prevent the spool from snapping brittle dry filament.
- For printers that feed from an enclosed chamber, avoid keeping humid air in the printer enclosure.

**Operational notes:**

- A warm dry box softens filament slightly, which lowers breakage for brittle materials but increases friction if the spool softens, so keep the temperature within the TDS limit.
- Printing very long jobs can still saturate desiccant, so monitor humidity.
- Keep the box closed while printing, and avoid opening it unnecessarily.
- AMS-style and multi-material units may lack effective moisture control, so dry hygroscopic materials separately and avoid long residence of sensitive filament in them [Inference].

### Troubleshooting Guide

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Popping or crackling at the nozzle | Water vaporizing in the melt | Dry filament per TDS and print from a dry box |
| Bubbles in extrudate or foamy surface | Wet filament | Dry thoroughly, check dryer temperature accuracy |
| Heavy stringing and oozing | Moisture plasticizing the melt, high temperature | Dry filament, lower temperature, tune retraction |
| Rough, matte or fuzzy surface | Steam bursts | Dry filament |
| Weak or brittle parts despite good settings | Hydrolysis, thermal degradation | Replace degraded filament, lower temperature, avoid long hot-end dwell |
| Filament still wet after drying | Temperature too low, time too short, spool winding too dense, dryer not sealed, re-absorption after drying | Extend drying, raise temperature within limits, improve airflow, cool in a dry environment, print from a dry box |
| Spool deforms or filament fuses in the dryer | Temperature above spool or filament softening point | Lower temperature, use a rated spool, extend time |
| Dry filament goes wet again in hours | Hygroscopic material printed from open air | Use a sealed, heated dry box and a short feed path |
| Filament snaps in the feed path | Dry, brittle nylon, PVA, BVOH or PC and tight bends | Use large-radius guides, shorter path, bearing spool holder |
| Desiccant saturates quickly | Leaky container, frequent opening, undersized desiccant | Improve seals, add more desiccant, regenerate on schedule |
| Hygrometer reads low but prints still show moisture defects | Filament core is still wet while air is dry, or hygrometer is inaccurate | Dry the filament, calibrate or replace the hygrometer |
| Dimensions drift after printing | Part moisture uptake in service (nylon) | Condition parts to service humidity before measuring and installing |
| Clogs with PVA or BVOH | Moisture-driven degradation | Dry thoroughly, lower temperature, avoid long dwell |
| Wood or bio-filled filament chars | Excess temperature or moisture | Dry gently, lower nozzle temperature, avoid long pauses |

Behavior varies with printer, hotend, filament formulation and environment. Use the values in this reference as starting points and verify them with calibration prints.

### Safety Considerations

- Ovens and dryers operate at elevated temperatures, so allow cooling before handling and keep flammable materials away.
- A household oven's thermostat is often inaccurate by 10 °C or more. Verify temperature with an independent thermometer, since overheating can melt spools, ignite filament or release fumes.
- Do not use a food oven or dehydrator for filament if it will later be used for food, because off-gassing and residue can contaminate it. Dedicate equipment to filament drying.
- Do not dry filament in unattended appliances without appropriate safeguards, especially at temperatures above 100 °C.
- Silica gel and molecular sieves can irritate eyes and lungs as dust, and desiccant indicator beads of some types contain regulated chemicals, so follow supplier safety data.
- Regenerating desiccant in an oven releases water vapor and may release other volatiles from used desiccant, so ventilate the area.
- Vacuum chambers and vacuum bags are generally low risk, but vacuum ovens must be rated for the operating pressure and temperature.
- Wet filament can pop and spit molten polymer at the nozzle, so keep hands and face away from a hot extruder when diagnosing moisture symptoms.
- Heat-degraded PVA, nylon and other polymers release irritating fumes. Print in a ventilated area and avoid long hot dwell.
- Keep thermal runaway protection enabled and do not leave heated machines unattended without appropriate safeguards.

### Choosing a Moisture Strategy

| Situation | Suggested Strategy |
| --- | --- |
| Occasional PLA, ABS or PP printing in a dry climate | Store in the original bag or a sealed box with desiccant, dry only if symptoms appear |
| PETG or PLA in a humid climate | Airtight box with desiccant, filament dryer before critical prints |
| Regular nylon, PC, TPU or PVA printing | Dry before use and print from a heated, sealed dry box |
| Very hygroscopic support materials (PVA, BVOH) | Heated dry box with molecular sieve, short feed path, store in sealed containers with desiccant, and consider smaller spools |
| High-temperature polymers (PEI, PEEK, PPSU, PPS) | High-temperature rated oven or dryer, metal or rated spools, and dry feed path |
| Many spools, long-term storage | Dry cabinet or sealed containers with desiccant, with a hygrometer and a regeneration schedule |
| Parts that must hold tight tolerances in humid service (nylon) | Condition parts to service humidity, and design for dimensional change |
| Production runs needing consistent quality | Documented drying procedure, weighed spools, logged humidity, and a test coupon at the start of each batch |

**Conclusion**

Moisture is one of the largest hidden variables in material extrusion. Polar polymers take up water into their amorphous regions by hydrogen bonding, the water turns to steam in the hotend and, for condensation polymers, drives permanent hydrolytic damage. Drying is a diffusion process, so temperature, filament diameter and airflow set how long it takes, while the polymer's softening behavior and the spool's rating cap how hot it can go. Because dry filament re-absorbs water quickly, storage and printing from a sealed, desiccated and ideally heated box are as important as the drying step itself. Reliable practice combines knowledge of each material's sensitivity, drying parameters taken from the TDS, simple verification by weighing and print symptoms, humidity monitoring, and routine desiccant maintenance. Parts also continue to exchange moisture in service, so design and testing for hygroscopic materials should account for the humidity the part will actually see.

**Related Topics**

- Fickian diffusion and sorption isotherms in polymers
- Hydrolysis of polyesters, polyamides, polycarbonates and polyurethanes
- Glass transition temperature and plasticization by water
- Desiccant selection, capacity and regeneration
- Heated dry boxes, filament dryers and dry cabinets
- Nylon, PC and TPU printing and conditioning of finished parts
- Water-soluble support materials and their moisture handling
- High-temperature polymer drying and rated equipment
- Karl Fischer titration, TGA and moisture analysis methods
- Humidity monitoring and process documentation for production printing
- Dimensional stability of hygroscopic printed parts in service
- Multi-material systems and moisture control