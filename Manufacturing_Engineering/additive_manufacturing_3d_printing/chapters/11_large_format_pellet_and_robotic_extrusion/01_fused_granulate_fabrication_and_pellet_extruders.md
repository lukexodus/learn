## Fused Granulate Fabrication and Pellet Extruders


Fused Granulate Fabrication (FGF) is a material extrusion process that feeds **thermoplastic pellets or granules** directly into a screw-driven extruder, in place of pre-made filament, and deposits the melt as beads, layer by layer. It is also called Fused Particle Fabrication (FPF), direct pellet extrusion or screw-based material extrusion. In the ISO/ASTM 52900 terminology it belongs to the material extrusion process category. Removing the filament-making step raises throughput, widens material choice and lowers feedstock cost. In exchange, the machine needs a screw, a barrel, a drive and a feeding system, and it responds more slowly to start and stop commands than a filament hotend.

Machine names, throughput figures and parameter ranges differ between vendors, polymer grades and software versions. Treat named examples and numeric ranges as representative starting points and check current manufacturer documentation.

---

### Fundamentals

**Key Points**

- A pellet extruder **conveys, melts, mixes and pressurizes** solid pellets using a rotating screw inside a heated barrel, then forces the melt through a nozzle.
- Throughput is set mainly by screw geometry and rotation speed, and by melt back pressure. Filament hotends are limited instead by how fast heat reaches the filament core.
- Pellets cost less per kilogram than filament, and a much wider range of polymers, filled compounds and recycled streams is available as pellets [Unverified: the cost ratio varies by polymer, grade and supplier].
- Melt volume inside the screw and barrel is large compared with a filament hotend, so **flow response to commanded speed changes lags**. Start/stop and corner behavior need dedicated compensation.
- Bead cross-sections are large, with widths from a few millimeters to tens of millimeters. This gives high deposition rates, coarse resolution and long cooling times.

#### Filament-Fed versus Pellet-Fed Extrusion

| Aspect | Filament-Fed (FFF) | Pellet-Fed (FGF) |
| --- | --- | --- |
| Feedstock | Extruded filament, typically 1.75 or 2.85 mm | Pellets or granules, commonly 2 to 5 mm |
| Melting mechanism | Conduction through a short melt zone | Screw-driven shear plus barrel heating |
| Typical output | Roughly 5 to 30 mm³/s for standard hotends [varies] | From roughly 100 to several thousand mm³/s for larger systems [varies] |
| Nozzle diameters | 0.2 to 1.0 mm common | 0.8 to 25 mm or more |
| Flow control | Fast, almost direct | Delayed by melt compliance and screw volume |
| Material range | Limited by filament manufacture | Wide: engineering polymers, filled grades, regrind and recycled streams |
| Feedstock handling | Spool drying and storage | Pellet drying, hopper conveying and moisture management |
| Typical resolution | Fine | Coarse |

#### Typical Applications

| Application | Why Pellets Fit | Typical Materials |
| --- | --- | --- |
| Molds, layup tools and trim fixtures | High deposition rate, large envelopes, machinable surfaces | ABS/CF, PC/ABS, PETG/CF, PEI or PESU blends for higher temperature |
| Furniture and architectural elements | Large parts, recycled content | PETG, PP, ABS, recycled streams |
| Construction formwork and facades | Scale and low cost per kilogram | PP, PETG, ASA |
| Marine and automotive prototypes | Large single-piece parts | ABS, ASA, glass- or carbon-filled grades |
| Recycled-material products | Direct use of shredded or compounded regrind | rPETG, rPP, rHDPE, rPLA |
| Sculptural and art pieces | Fast large-scale output | PLA, PETG, ABS |

#### Process Chain

```mermaid
flowchart LR
    A["Pellet selection and drying"] --> B["Hopper and feed system"]
    B --> C["Cooled feed throat"]
    C --> D["Screw: feed, compression, metering zones"]
    D --> E["Melt adapter and sensors"]
    E --> F["Nozzle"]
    F --> G["Bead deposition and layer bonding"]
    G --> H["Cooling and part solidification"]
    H --> I["Post-processing: trimming, sealing, annealing"]
```

---

### Machine Architecture

#### Single-Screw Pellet Extruder Schematic (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 360" width="820" height="360" role="img">
<title>Single-Screw Pellet Extruder Schematic (svg_diagram)</title>
<rect x="0" y="0" width="820" height="360" fill="#ffffff" />
<text x="410" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Single-Screw Pellet Extruder Schematic (svg_diagram)</text>

<rect x="20" y="180" width="100" height="50" rx="6" fill="#dddddd" stroke="#555" />
<text x="70" y="202" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Motor +</text>
<text x="70" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">gearbox</text>
<rect x="120" y="198" width="30" height="14" fill="#bbbbbb" stroke="#555" />

<polygon points="190,60 330,60 290,140 230,140" fill="#f2f2f2" stroke="#555" />
<circle cx="225" cy="80" r="5" fill="#8a8a8a" />
<circle cx="255" cy="84" r="5" fill="#8a8a8a" />
<circle cx="285" cy="80" r="5" fill="#8a8a8a" />
<circle cx="240" cy="98" r="5" fill="#8a8a8a" />
<circle cx="270" cy="98" r="5" fill="#8a8a8a" />
<circle cx="245" cy="116" r="5" fill="#8a8a8a" />
<circle cx="268" cy="118" r="5" fill="#8a8a8a" />
<text x="260" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Hopper (pellets)</text>

<rect x="230" y="140" width="60" height="40" fill="#cfe8f7" stroke="#555" />
<text x="298" y="158" font-family="sans-serif" font-size="11" fill="#222">Cooled feed throat</text>

<rect x="150" y="180" width="490" height="50" fill="#eeeeee" stroke="#555" />

<polygon points="160,198 330,198 480,188 630,188 630,222 480,222 330,212 160,212" fill="#b9b9b9" stroke="#444" />

<g stroke="#444" stroke-width="1.5">
<line x1="170" y1="198" x2="182" y2="182" />
<line x1="200" y1="198" x2="212" y2="182" />
<line x1="230" y1="198" x2="242" y2="182" />
<line x1="260" y1="198" x2="272" y2="182" />
<line x1="290" y1="198" x2="302" y2="182" />
<line x1="320" y1="198" x2="332" y2="182" />
<line x1="350" y1="196.7" x2="362" y2="182" />
<line x1="380" y1="194.7" x2="392" y2="182" />
<line x1="410" y1="192.7" x2="422" y2="182" />
<line x1="440" y1="190.7" x2="452" y2="182" />
<line x1="470" y1="188.7" x2="482" y2="182" />
<line x1="500" y1="188" x2="512" y2="182" />
<line x1="530" y1="188" x2="542" y2="182" />
<line x1="560" y1="188" x2="572" y2="182" />
<line x1="590" y1="188" x2="602" y2="182" />
</g>

<g stroke="#444" stroke-width="1.5">
<line x1="170" y1="212" x2="182" y2="228" />
<line x1="200" y1="212" x2="212" y2="228" />
<line x1="230" y1="212" x2="242" y2="228" />
<line x1="260" y1="212" x2="272" y2="228" />
<line x1="290" y1="212" x2="302" y2="228" />
<line x1="320" y1="212" x2="332" y2="228" />
<line x1="350" y1="213.3" x2="362" y2="228" />
<line x1="380" y1="215.3" x2="392" y2="228" />
<line x1="410" y1="217.3" x2="422" y2="228" />
<line x1="440" y1="219.3" x2="452" y2="228" />
<line x1="470" y1="221.3" x2="482" y2="228" />
<line x1="500" y1="222" x2="512" y2="228" />
<line x1="530" y1="222" x2="542" y2="228" />
<line x1="560" y1="222" x2="572" y2="228" />
<line x1="590" y1="222" x2="602" y2="228" />
</g>

<rect x="340" y="176" width="40" height="58" fill="#f0ad4e" fill-opacity="0.55" stroke="#8a6d3b" />
<rect x="410" y="176" width="40" height="58" fill="#f0ad4e" fill-opacity="0.55" stroke="#8a6d3b" />
<rect x="480" y="176" width="40" height="58" fill="#f0ad4e" fill-opacity="0.55" stroke="#8a6d3b" />
<rect x="550" y="176" width="40" height="58" fill="#f0ad4e" fill-opacity="0.55" stroke="#8a6d3b" />
<text x="470" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Heater bands (zoned PID)</text>

<rect x="640" y="180" width="50" height="50" fill="#e0e0e0" stroke="#555" />
<text x="665" y="172" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Melt adapter</text>
<circle cx="665" cy="180" r="5" fill="#d9534f" />
<text x="705" y="196" font-family="sans-serif" font-size="11" fill="#222">Melt pressure sensor</text>

<rect x="655" y="230" width="20" height="22" fill="#cccccc" stroke="#555" />
<polygon points="655,252 675,252 670,268 660,268" fill="#999999" stroke="#555" />
<text x="705" y="250" font-family="sans-serif" font-size="11" fill="#222">Nozzle</text>

<rect x="610" y="270" width="110" height="12" rx="6" fill="#d9534f" />
<rect x="590" y="282" width="150" height="12" rx="6" fill="#c9302c" />
<text x="730" y="279" font-family="sans-serif" font-size="11" fill="#222">Deposited bead</text>
<text x="745" y="292" font-family="sans-serif" font-size="11" fill="#222">Previous layer</text>
<line x1="560" y1="296" x2="780" y2="296" stroke="#555" stroke-width="3" />
<text x="670" y="312" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Build surface</text>

<g stroke="#555" stroke-width="1.5">
<line x1="160" y1="242" x2="330" y2="242" />
<line x1="160" y1="238" x2="160" y2="246" />
<line x1="330" y1="238" x2="330" y2="246" />
<line x1="335" y1="242" x2="480" y2="242" />
<line x1="335" y1="238" x2="335" y2="246" />
<line x1="480" y1="238" x2="480" y2="246" />
<line x1="485" y1="242" x2="630" y2="242" />
<line x1="485" y1="238" x2="485" y2="246" />
<line x1="630" y1="238" x2="630" y2="246" />
</g>
<text x="245" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222">Feed zone</text>
<text x="245" y="276" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Deep, conveys solids</text>
<text x="407" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222">Compression zone</text>
<text x="407" y="276" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Depth shrinks, melts</text>
<text x="557" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222">Metering zone</text>
<text x="557" y="276" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Shallow, pumps melt</text>

<text x="410" y="342" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">Compression ratio CR = h_feed / h_meter (channel depth ratio)</text>

</svg>

#### Subsystems

| Subsystem | Function | Design Considerations |
| --- | --- | --- |
| Hopper | Holds pellets and feeds the throat by gravity or assisted feed | Bridging in the hopper, moisture pickup, agitators, sealed lids |
| Feed throat | Admits pellets to the screw | Water or air cooling prevents pellets softening and sticking above the melt zone |
| Screw | Conveys, melts, mixes and pressurizes | L/D ratio, compression ratio, flight geometry, wear resistance |
| Barrel | Contains the screw and supplies heat | Zoned heater bands, thermocouples, optional grooved feed section |
| Drive | Rotates the screw | Servo or stepper motor plus gearbox, torque margin, thermal limits |
| Melt adapter | Connects the barrel to the nozzle | Sensor ports, flow-path geometry, dead spots that degrade material |
| Nozzle | Shapes the bead and sets the pressure drop | Diameter, land length, wear resistance, thermal mass |
| Sensors | Monitor process state | Barrel and nozzle thermocouples, melt pressure transducer, motor current or torque, hopper level |
| Shut-off device (optional) | Stops flow quickly | Valve, screw reversal or both |
| Mounting structure | Carries the head on the machine | Weight limits for robots, rigidity for gantries |

#### Extruder Variants

| Variant | Description | Notes |
| --- | --- | --- |
| Single-screw | One rotating screw in a barrel | Most common in AM, simplest and cheapest |
| Twin-screw | Two intermeshing screws | Strong mixing and compounding. Used when mixing in-process is needed, but heavier and more complex [Unverified: adoption in AM is limited] |
| Plunger-assisted or piston | Melt is pushed by a piston, sometimes after pre-melting | Good control of pressure and start/stop, limited continuous output |
| Hybrid pellet-to-filament | Pellets are extruded to filament and fed to a hotend | Separates compounding from deposition |
| Compact desktop pellet head | Small screw driven through a gearbox on a conventional printer | Lower throughput, works within modest gantry payload |
| Industrial large-format head | Large screw, heavy drive, multi-zone heating | Needs a rigid gantry or a robot with sufficient payload |

Examples of large-format systems in the field include Big Area Additive Manufacturing (BAAM), developed from work at Oak Ridge National Laboratory and Cincinnati Incorporated, along with various robot-mounted and gantry-based commercial systems. Product details vary by vendor and generation.

---

### Screw Mechanics and Melting

#### Screw Zones and Geometry

The three standard zones are the **feed zone** (deep channel that conveys solid pellets forward), the **compression (transition) zone** (channel depth decreases, pellets compact and melt) and the **metering zone** (shallow channel that homogenizes and pumps the melt at a stable rate).

| Parameter | Definition | Typical Considerations |
| --- | --- | --- |
| Diameter $D$ | Barrel inner diameter | Sets output scale, a few millimeters in small heads to tens of millimeters in large ones |
| L/D ratio | Screw flight length over diameter | Longer screws melt and mix better but are heavier. Compact AM extruders often use shorter ratios than conventional extrusion lines [Unverified] |
| Compression ratio $CR$ | $h_f / h_m$, feed channel depth over metering channel depth | Commonly in the range of about 2 to 3.5 [varies by polymer] |
| Helix angle $\phi$ | Flight angle relative to the screw axis' perpendicular | Square pitch ($P = D$) gives about 17.66° |
| Channel depth $h$ | Radial depth between screw root and barrel | Deep feed zone, shallow metering zone |
| Flight clearance | Gap between flight tip and barrel | Wear increases clearance and leakage flow |
| Mixing elements | Pins, Maddock or barrier sections | Improve melt temperature uniformity and color or filler dispersion |

Semi-crystalline polymers such as nylon and polypropylene melt over a narrow temperature range and generally suit a more abrupt compression zone. Amorphous polymers such as ABS and polycarbonate soften gradually and suit a longer, gradual transition [Unverified: a general guideline, and specific screw designs vary].

For a screw with pitch $P$, the helix angle follows:

$$\tan\phi = \frac{P}{\pi D}$$

For square pitch, $\tan\phi = 1/\pi$, so $\phi \approx 17.66^\circ$.

#### Simplified Output Model

A standard first-order model treats the metering channel as a Newtonian, isothermal flow with a drag component and a pressure component. Ignoring leakage over the flights, the net volumetric output is:

$$Q = Q_d - Q_p$$



$$Q_d = \frac{1}{2}\pi^{2} D^{2} N h \sin\phi\cos\phi$$



$$Q_p = \frac{\pi D h^{3}\sin^{2}\phi}{12\,\eta\,L_m}\,\Delta P$$

Here $N$ is screw speed in revolutions per second, $h$ is metering channel depth, $\eta$ is melt viscosity, $L_m$ is axial length of the metering section and $\Delta P$ is the pressure rise across the metering section. Drag flow $Q_d$ rises linearly with speed. Pressure flow $Q_p$ opposes it and grows with back pressure, which is set mostly by the nozzle. Real melts are shear-thinning, non-isothermal and leaky, so this model gives a trend and an upper bound, not an accurate prediction [Inference: real output is below the drag-flow value, and actual machines require measured calibration].

**Example**

Take a screw with $D = 25$ mm, square pitch ($\phi \approx 17.66^\circ$, so $\sin\phi\cos\phi \approx 0.289$), metering depth $h = 1.5$ mm and speed $N = 1$ rev/s (60 rpm):

$$Q_d = \tfrac{1}{2}\pi^{2}(25)^{2}(1)(1.5)(0.289) \approx 1.34\times10^{3}\ \text{mm}^3/\text{s}$$

This is about 1.34 cm³/s. For a polymer with solid density near 1.04 g/cm³, that corresponds to roughly 5 kg/h as an **ideal ceiling**. Measured output at operating back pressure is lower.

#### Melting Power Budget

The energy to bring pellets to melt temperature, per unit time, is:

$$P_{melt} = \dot m\left[c_p\,(T_{melt}-T_0) + \Delta H_f\right]$$

where $\dot m$ is mass flow, $c_p$ is specific heat, $T_0$ is feed temperature and $\Delta H_f$ is the latent heat of fusion, which is zero for amorphous polymers and significant for semi-crystalline ones. The energy comes from barrel heaters plus viscous dissipation in the screw channel. At higher screw speeds a larger share comes from shear.

**Example**

For ABS (amorphous) at 2 kg/h ($\dot m = 5.56\times10^{-4}$ kg/s), with $c_p \approx 2000$ J/(kg·K) (approximate), $T_0 = 25$ °C and $T_{melt} = 230$ °C:

$$P_{melt} \approx 5.56\times10^{-4}\times2000\times205 \approx 228\ \text{W}$$

Heater capacity must exceed this value with margin to cover losses to the environment, the feed-throat cooling load and the heating needed to bring the barrel up to temperature.

#### Drive Power and Torque

Mechanical power at the screw is:

$$P_{mech} = 2\pi N T$$

with $T$ as torque in N·m and $N$ in rev/s. For example, 20 N·m at 1 rev/s gives about 126 W. Torque demand rises with back pressure, filler loading, melt viscosity and cold pellets. Motors and gearboxes need torque margin for cold starts and for stiff compounds.

---

### Nozzle and Die Flow

#### Pressure Drop

For a Newtonian fluid through a circular nozzle of diameter $d$ and land length $L$, the Hagen-Poiseuille relation gives:

$$\Delta P = \frac{128\,\eta\,L\,Q}{\pi d^{4}}$$

The wall shear rate for the same case is:

$$\dot\gamma_w = \frac{4Q}{\pi R^{3}}, \qquad R = \frac{d}{2}$$

Polymer melts are shear-thinning. A power-law model $\eta = K\dot\gamma^{\,n-1}$ (with consistency index $K$ and power-law exponent $n < 1$) gives:

$$\Delta P = \frac{2KL}{R}\left(\frac{3n+1}{n}\,\frac{Q}{\pi R^{3}}\right)^{n}$$

The nozzle pressure drop scales steeply with the inverse of diameter. Halving the diameter of a Newtonian nozzle raises $\Delta P$ sixteen-fold at the same $Q$. Entrance losses at the nozzle inlet add further pressure and are ignored in these relations.

**Example**

For a 4 mm nozzle ($R = 2$ mm), 10 mm land length, $Q = 534$ mm³/s and a Newtonian viscosity of 1000 Pa·s (illustrative):

$$\dot\gamma_w = \frac{4\times534}{\pi\times 8}\approx 85\ \text{s}^{-1}$$



$$\Delta P = \frac{128\times1000\times0.010\times5.34\times10^{-7}}{\pi\times(0.004)^{4}}\approx 8.5\times10^{5}\ \text{Pa}\approx 0.85\ \text{MPa}$$

This is a Newtonian estimate. Shear thinning typically lowers the real value, and entrance losses and filler effects change it.

#### Die Swell

The extrudate expands on leaving the nozzle because the polymer chains recover elastically from deformation in the die (die swell, or Barus effect). The deposited bead can therefore be wider than the nozzle diameter before it is pressed by the nozzle against the previous layer. Swell grows with shear rate and shorter land length, and it varies strongly with the polymer [Unverified: magnitude is material and process dependent]. Slicer extrusion width and layer height settings absorb this effect.

#### Nozzle Selection

| Nozzle Aspect | Effect |
| --- | --- |
| Larger diameter | Higher flow at lower back pressure, lower resolution |
| Longer land | Higher back pressure, more consistent flow, more shear heating |
| Conical entry | Lower entrance loss than a flat entry |
| Hardened or coated | Required for abrasive fillers such as carbon or glass fiber |
| Heated mass | Large nozzles have large thermal mass and respond slowly to temperature changes |
| Interchangeable | Allows switching width and resolution per job |

---

### Thermal System

**Key Points**

- Barrels use **multiple zones** (often three to five) with separate thermocouples and PID control. Setpoints usually rise from the feed end to the nozzle, with the final zone close to the target melt temperature.
- The **feed throat** must stay cool. If it gets hot enough to soften pellets, they stick to the screw root and form a plug that blocks the feed (bridging at the throat).
- Barrel thermocouple readings are not melt temperature. Shear heating and screw speed raise real melt temperature above the barrel setting, so use a melt probe or infrared check to verify melt temperature during setup [Inference: the offset depends on screw speed, material and geometry].
- **Thermal degradation** depends on temperature and residence time. Large melt volumes and low throughput increase dwell time, which causes discoloration, loss of molecular weight and gas formation.
- Large nozzles and heavy barrels have long warm-up times, so allow heat-soak before printing (tens of minutes is common [varies]).

#### Residence Time

For a free melt volume $V_{melt}$ in the barrel, adapter and nozzle at flow $Q$:

$$t_{res} = \frac{V_{melt}}{Q}$$

Keep residence time well below the polymer's thermal stability limit at the operating temperature. When pausing for long periods, reduce temperature or purge so material does not sit at full temperature.

#### Heat-Up and Shutdown Practice

1. Heat all zones to setpoint, then allow soak time for thermal equilibrium.
2. Start screw rotation at low speed and purge until the melt looks uniform, with no bubbles, splay or dark specks.
3. Print, watching melt pressure and motor current.
4. For shutdown or material change, purge with the new material or a purge compound, lower temperature in stages and avoid leaving melt idle at full temperature.

---

### Feedstock

#### Pellet Properties That Matter

| Property | Effect |
| --- | --- |
| Size and shape | Cylindrical or lens pellets of uniform size feed consistently. Mixed sizes, fines and flakes cause variable bulk density and feeding pulsation |
| Moisture content | Wet pellets produce steam, bubbles, splay and (for polyesters, polyamides and polycarbonate) hydrolytic degradation that lowers molecular weight and melt strength |
| Melt flow behavior | Often reported as melt flow index (MFI, or melt flow rate): grams extruded in 10 minutes through a standard die at a set temperature and load. Higher MFI means lower viscosity |
| Filler type and loading | Carbon, glass or mineral fillers raise stiffness and reduce warping. They raise viscosity and abrade screws and nozzles |
| Additives | Colorants, stabilizers and flow aids change processing windows |
| Contamination | Foreign polymers, dust or paper reduce quality. In recycled streams, PVC contamination releases corrosive hydrochloric acid when it degrades at melt temperatures |

Injection-molding grades are commonly low in viscosity (high MFI) because molds need fast filling. For AM, a lower MFI (higher viscosity and melt strength) usually helps beads hold shape and stack vertically, while a higher MFI flows more easily but can droop or sag. Many suppliers offer AM-specific or extrusion-grade pellets for this reason [Unverified: availability varies by polymer family].

#### Typical Processing Windows

| Material | Typical Melt Temperature Range | Notes |
| --- | --- | --- |
| PLA | 190 to 230 °C | Low temperature, sensitive to moisture and to degradation if left molten |
| PETG | 220 to 250 °C | Must be dried, tends to string |
| ABS | 220 to 260 °C | Warps and needs warm surroundings for large parts, emits fumes |
| ASA | 230 to 260 °C | Similar to ABS with better outdoor weathering |
| PP | 200 to 240 °C | High shrinkage, poor adhesion to many surfaces |
| PA (nylon) | 220 to 280 °C | Very moisture sensitive, high shrinkage |
| PC and PC blends | 260 to 310 °C | High temperature, needs thorough drying |
| TPU | 200 to 230 °C | Feeding is harder, as soft pellets compress and stick |
| High-temperature polymers (PEI, PESU, PEEK) | 340 °C or more [varies] | Needs a specialized hot-end, barrel and heated chamber |

Values are typical ranges only, so always follow the pellet manufacturer's datasheet.

#### Drying

| Material | Typical Drying Temperature | Typical Time |
| --- | --- | --- |
| PLA | 45 to 60 °C | 4 to 6 h |
| PETG | 60 to 70 °C | 4 to 6 h |
| ABS and ASA | 70 to 85 °C | 2 to 4 h |
| PA | 70 to 90 °C | 4 to 12 h |
| PC | 100 to 120 °C | 3 to 4 h |
| TPU | 50 to 80 °C | 3 to 6 h |

Use a desiccant or dehumidifying hopper dryer for production work, with a low dew point setting. Keep dried pellets sealed, and consider a nitrogen purge or a sealed lid for hygroscopic polymers because pellets reabsorb moisture quickly in a humid environment. Drying values vary by manufacturer and grade, so check the datasheet.

#### Recycled and Filled Feedstock

- Shredded regrind has irregular size and low bulk density, so a force-feed or agitated hopper often helps. Pelletizing or compounding regrind first gives more consistent feeding.
- Mixed or unidentified plastics can degrade, outgas and clog, so sort by polymer type and check contamination.
- Fiber-filled pellets pass through the screw, where shear breaks fibers and shortens them [Inference: the extent depends on screw design and speed]. Retained fiber length drives stiffness, so use gentler screw geometry or lower speeds when length matters.
- Abrasive fillers wear flight tips and barrel walls. Hardened, nitrided or coated screws and barrels extend life. Wear raises clearance, which increases leakage flow and lowers output.

---

### Feeding Systems

| Method | Description | Issues |
| --- | --- | --- |
| Gravity hopper | Pellets fall into the throat | Bridging and rat-holing in the hopper, variable fill |
| Agitated hopper | Stirrer or vibrator keeps pellets flowing | Added mechanism, can break fine pellets |
| Force feeder (crammer) | Auger or screw pushes pellets into the main screw | Higher cost, handles low bulk density or soft pellets |
| Vacuum or pneumatic loader | Conveys pellets from a remote bulk container through a tube to a small head hopper | Allows a light head on a moving gantry or robot, needs a level sensor and clean pellets |
| Hopper dryer | Dries pellets at the point of use | Reduces moisture pickup, adds weight if mounted on the head |

**Key Points**

- Robot-mounted and gantry-mounted heads carry a small hopper and refill from a stationary supply to reduce moving mass.
- A hopper level sensor stops printing before the screw runs starved. Running dry causes voids and pulsing.
- Static buildup, dust and fines can clog filters and disrupt flow, so keep feed paths clean.

---

### Flow Control and Start/Stop Dynamics

A filament hotend stops flow almost immediately after the drive stops, because the compressed volume is small. A screw extruder holds a large volume of pressurized, compressible melt. When the screw slows or stops, the pressure decays gradually and the nozzle keeps oozing. When the screw restarts, pressure has to rebuild before flow resumes at the target rate. This causes bead width variation at starts, stops and corners.

#### Lumped Pressure Model

Treat the melt volume as a compliance $C$ (set by melt volume and compressibility) feeding a hydraulic resistance $R_d = \Delta P / Q$ at the nozzle. A first-order estimate of the pressure response time constant is:

$$\tau \approx R_d\,C$$

where $C \approx V_{melt}\,\beta$ and $\beta$ is melt compressibility [Inference: this lumped, linear model ignores shear thinning and temperature gradients, and real response is more complex]. A larger melt volume or a smaller nozzle (higher $R_d$) increases $\tau$ and worsens lag.

#### Compensation Strategies

| Strategy | Mechanism | Trade-off |
| --- | --- | --- |
| Feed-forward speed boost | Run the screw faster briefly at start to build pressure | Needs per-material tuning |
| Early stop (coasting) | Stop the screw before the end of a segment so residual pressure completes it | Depends on repeatable pressure decay |
| Screw reversal (suck-back) | Reverse rotation briefly to relieve pressure | Can draw air or cold material into the melt, needs tuning |
| Mechanical shut-off valve | Closes the nozzle channel | Adds hardware, dead volume and a place for material to degrade |
| Closed-loop on melt pressure | Controls screw speed to hold target pressure | Needs a reliable pressure sensor, slower with high-viscosity melts |
| Acceleration limits | Reduce speed changes at corners | Longer print time |
| Pressure-advance style compensation | Firmware adds extra extrusion proportional to acceleration of extrusion rate | Models a lumped lag. Fits to melt-path behavior in filament systems, may need adaptation for screw systems [Unverified] |

```mermaid
sequenceDiagram
    participant S as Slicer G-code
    participant C as Controller
    participant D as Screw drive
    participant M as Melt volume
    participant N as Nozzle
    S->>C: Move segment with extrusion rate
    C->>D: Ramp screw speed with feed-forward boost
    D->>M: Pressure builds over time constant
    M->>N: Flow reaches target rate
    S->>C: End of segment, travel move
    C->>D: Early stop or reverse
    M->>N: Residual pressure decays, oozing risk
    C->>N: Optional shut-off valve closes
```

Because of these dynamics, large-format prints favor **continuous paths** (spiral or long unbroken perimeters), few travel moves and gentle corners.

---

### Machine Integration

| Platform | Strengths | Limits |
| --- | --- | --- |
| Cartesian gantry | Rigid, large flat envelopes, simple kinematics | Fixed orientation, limited by gantry stiffness |
| Industrial robot arm | Flexible orientation, non-planar and multi-axis paths | Payload limit for a heavy drive and barrel, lower stiffness, kinematics and reach constraints |
| Hybrid additive and CNC machine | Prints near-net shape and trims on the same machine | Machining allowance needed, dust and chips contaminate the printing process if not managed |
| Mobile or gantry-on-rails systems | Very large parts, in-situ fabrication | Calibration drift, environmental exposure |

**Key Points**

- Head weight drives structural design. A robot's payload limit constrains screw size, gearbox and hopper volume. Remote feeding and compact drives help.
- A heavy head adds inertia, which limits acceleration and corner quality.
- A build surface must hold large, warping parts. Common solutions are sacrificial plywood or MDF sheets, polymer sheets, heated beds or vacuum tables. Adhesion needs to survive the shrinkage forces without damaging the machine bed.
- Hybrid machines that trim the printed part leave a machining allowance on surfaces. The allowance depends on bead width, accuracy and warping [varies, commonly several millimeters].

#### Firmware Mapping (Virtual Filament)

Most motion firmwares expect filament. A common approach is to define a **virtual filament diameter** and calibrate the extruder axis so that one millimeter of commanded filament equals the volume of melt that the screw actually delivers. Volume per screw revolution is measured by weighing output at a set speed:

$$V_{rev} = \frac{m_{out}}{\rho\,N_{rev}}, \qquad \text{rotation distance} = \frac{V_{rev}}{A_f}, \qquad A_f = \frac{\pi d_f^{2}}{4}$$

Here $d_f$ is the chosen virtual filament diameter, $m_{out}$ is collected mass and $N_{rev}$ is the number of screw revolutions during collection.

**Example**

Suppose a 60-second purge collected at constant speed corresponded to 2.0 kg/h at 30 rpm (1800 rev/h). Mass per revolution is $2000/1800 = 1.11$ g. With density 1.04 g/cm³, $V_{rev} = 1.068$ cm³ $= 1068$ mm³. Choosing a virtual diameter $d_f = 10$ mm gives $A_f = 78.5$ mm², so the rotation distance is $1068/78.5 \approx 13.6$ mm per screw revolution.

```ini
# Klipper-style extruder section (illustrative values, parameter names vary by firmware version)
[extruder]
step_pin: PB0
dir_pin: PB1
enable_pin: !PB2
microsteps: 16
full_steps_per_rotation: 200
gear_ratio: 20:1                 # gearbox reduction, so rotation_distance refers to the screw shaft
rotation_distance: 13.6          # from calibration (mm of virtual filament per screw revolution)
nozzle_diameter: 4.0
filament_diameter: 10.0          # virtual filament diameter, must match slicer setting
min_extrude_temp: 170
max_extrude_only_distance: 500   # raise for large-volume moves
max_extrude_cross_section: 50    # default limit is based on nozzle size, raise for wide beads
```

```gcode
; Marlin-style equivalents (names and limits depend on firmware build)
M92 E<steps_per_mm>   ; set extruder steps per virtual mm after calibration
; EXTRUDE_MAXLENGTH and cold-extrusion limits are compile-time settings, increase for large-volume moves
```

Verify the linear mapping at several screw speeds. Back pressure makes output per revolution drift at high speeds, so calibrate across the working speed range.

---

### Toolpath, Bead Geometry and Slicing

#### Bead Cross-Section

A common model approximates a bead pressed against the previous layer as a rectangle with semicircular ends (a stadium shape) of width $w$ and height $h$ (layer height):

$$A_{bead} \approx h\,(w - h) + \frac{\pi h^{2}}{4}$$

The deposited volumetric flow is then:

$$Q = A_{bead}\,v$$

so travel speed for a given extruder output is:

$$v = \frac{Q}{A_{bead}}$$

and mass flow is $\dot m = \rho\,Q$ using the density of the deposited material. A pure rectangle $w\times h$ overestimates area and underestimates required speed.

**Example**

Take 2.0 kg/h of ABS with solid density 1.04 g/cm³:

$$Q = \frac{2000}{1.04}\ \text{cm}^3/\text{h}\approx 1923\ \text{cm}^3/\text{h}\approx 534\ \text{mm}^3/\text{s}$$

For a bead 5 mm wide and 2 mm high:

$$A_{bead}\approx 2\times3 + \pi\times1 \approx 9.14\ \text{mm}^2, \qquad v\approx \frac{534}{9.14}\approx 58\ \text{mm/s}$$

Under a rectangular approximation ($A = 10$ mm²), the result would be 53 mm/s. The volumetric flow of 534 mm³/s is roughly 35 times the 15 mm³/s that a standard filament hotend can sustain with PLA [varies].

#### Slicing Practices for Large Beads

| Parameter | Guidance |
| --- | --- |
| Layer height | Commonly about 25% to 60% of nozzle diameter for good bead compression and bonding [Unverified: guideline, varies by material and machine] |
| Extrusion width | Typically wider than the nozzle diameter, depending on swell and compression |
| Perimeters | Often one or two wide perimeters instead of many narrow ones, with sparse or cellular internal structures |
| Continuous paths | Spiral (vase mode) or long closed loops reduce starts and stops |
| Seams | Place in non-visible or machined regions. Start/stop zones are the least consistent |
| Overhangs | Stepping beads outward by a limited fraction of bead width per layer keeps them supported. Beyond that, add support or reorient [Unverified: limit depends on material and cooling] |
| Non-planar slicing | Possible with robot or multi-axis systems, helps reduce stair-stepping and improve strength direction |
| Minimum layer time | Slow down or add dwell on small layers so the previous layer has cooled enough to hold shape |

---

### Thermal History and Layer Bonding

Strength between layers depends on how long the interface stays hot enough for polymer chains to diffuse across it. If the previous layer cools too much, bonding is weak. If it stays too hot, the part sags or distorts.

#### Cooling Model

A lumped estimate for a bead cooling in ambient air:

$$T(t) = T_\infty + (T_0 - T_\infty)\,e^{-t/\tau_c}, \qquad \tau_c = \frac{\rho\,c_p\,V}{h_c\,A_s}$$

where $h_c$ is the convection coefficient, $V$ is bead volume per unit length and $A_s$ is the exposed surface per unit length. The model is valid only when the Biot number is small:

$$Bi = \frac{h_c L_c}{k} \ll 1, \qquad L_c = \frac{V}{A_s}$$

with $k$ as thermal conductivity. Thick beads and low-conductivity polymers can approach or exceed $Bi \approx 0.1$, in which case internal temperature gradients matter and the lumped model underestimates interior heat [Inference: treat these equations as order-of-magnitude guidance].

#### Layer Time

$$t_{layer} = \frac{L_{path}}{v}$$

For example, a 2 m perimeter at 58 mm/s gives a layer time of about 34 s. Short layers on small parts may be too hot, while long layers on large parts may cool enough to weaken bonding. Control interlayer temperature with speed changes, active cooling or, for hot-sensitive polymers, local heating.

#### Bond Development

Polymer interface healing is often described with a reptation model, in which bond strength relative to the fully healed value grows roughly as $t^{1/4}$ with contact time at temperature $t$, up to a reptation time:

$$\frac{\sigma(t)}{\sigma_\infty}\propto t^{1/4}$$

[Inference: this applies to isothermal healing above the glass transition. In AM the interface temperature is transient, so it is only a qualitative guide.] For amorphous polymers the interface must remain above the glass transition temperature (the temperature at which an amorphous polymer changes from rigid to rubbery). For semi-crystalline polymers, crystallization at the interface also limits chain diffusion.

#### Warping and Shrinkage

Large parts accumulate thermal contraction stress. A simple fully constrained estimate is:

$$\sigma \approx E\,\alpha\,\Delta T$$

with elastic modulus $E$, coefficient of thermal expansion $\alpha$ and temperature drop $\Delta T$. This overestimates real stress because of viscoelastic relaxation [Inference]. High-shrinkage semi-crystalline polymers (PP, PA) and unfilled grades warp most. Carbon or glass fiber fillers lower effective $\alpha$ along the bead direction and reduce warping, at the cost of anisotropy.

---

### Part Quality and Properties

**Key Points**

- **Anisotropy:** Properties are strongest along the bead direction and weakest across layers. The interlayer-to-in-plane strength ratio depends strongly on material and thermal history.
- **Fiber orientation:** Short fibers align along the bead during extrusion, raising stiffness along the path.
- **Porosity:** Gaps between large beads and trapped gas or moisture produce voids. Vacuum-tight applications such as composite layup tools usually need sealing or coating.
- **Surface finish:** Beads leave visible stair-stepping, so many applications machine or coat the surface.
- **Dimensional accuracy:** Large parts shrink and warp measurably. Plan machining allowances and compensation.
- **Testing:** Report orientation and process settings with mechanical results. Standard methods include ASTM D638 or ISO 527 (tensile), ASTM D790 (flexural) and ASTM D1238 or ISO 1133 (melt flow of feedstock).

#### Post-Processing

| Step | Purpose |
| --- | --- |
| Trimming and machining | Remove stair-stepping, achieve tolerances, create datum surfaces |
| Sealing or coating | Close porosity, improve surface and vacuum integrity |
| Annealing | Relieves stress and can improve crystallinity, with risk of distortion on large parts [varies] |
| Bonding and assembly | Join segments of parts larger than the machine envelope |
| Painting or lamination | Surface finish, weather resistance |

---

### Troubleshooting

```mermaid
flowchart TD
    A["Bead width varies"] --> B{"Variation periodic with screw rotation?"}
    B -->|"Yes"| C["Check screw wear, feed pulsation, pellet bridging at the throat"]
    B -->|"No"| D{"Variation tied to corners, starts or stops?"}
    D -->|"Yes"| E["Tune flow compensation, lower acceleration, consider a shut-off valve"]
    D -->|"No"| F{"Output drops over time?"}
    F -->|"Yes"| G["Check throat overheating, hopper bridging, moisture, partial nozzle clog"]
    F -->|"No"| H["Check temperature stability, pellet size mix, nozzle wear"]
```

| Symptom | Likely Causes | Corrective Actions |
| --- | --- | --- |
| Pulsing or surging output | Feed variation, uneven pellets, throat bridging, worn screw, temperature fluctuation | Use uniform pellets, improve hopper flow, check throat cooling, inspect screw, re-tune PID |
| Output decays then stops | Pellets softening in the throat, hopper bridging, nozzle clog | Increase throat cooling, add agitation, clear the nozzle |
| Bubbles, splay or popping | Wet pellets, trapped air, over-temperature | Dry pellets, reduce temperature, check feed seal |
| Voids inside beads | Moisture, gas from degradation, insufficient back pressure | Dry feedstock, tune temperature and nozzle choice |
| Bead too narrow or gappy | Under-extrusion, wrong calibration, worn screw | Recalibrate rotation distance, inspect screw and barrel wear |
| Bead too wide or blobby | Over-extrusion, speed mismatch, die swell | Recalibrate, adjust speed and extrusion width |
| Blobs at starts and stops | Pressure lag and residual flow | Feed-forward boost, early stop, screw reversal or shut-off valve |
| Oozing during travel | Residual pressure, high temperature | Lower temperature, use reversal or valve, shorten travel |
| Delamination | Layer too cool, long layer time, too little compression | Raise temperature, shorten layer time, lower layer height, add local heat |
| Sagging or slumping | Melt too fluid, layer too hot, small-layer heat buildup | Lower temperature, slow down, add cooling, use higher-viscosity grade |
| Warping or lifting | High shrinkage, poor adhesion, large flat footprint | Improve bed adhesion and temperature, change material or filler, adjust geometry |
| Dark specks or discoloration | Thermal degradation, long residence time, dead spots | Lower temperature, purge more often, clean adapter and nozzle |
| Motor stalls or overheats | High back pressure, cold start, overly high filler load | Increase heat-soak, reduce speed, check torque margin and nozzle size |
| Rapid output decline over months | Screw or barrel wear from abrasive filler | Measure clearance, replace or recoat components |
| Fiber breakage | Aggressive shear or compression | Gentler screw geometry, lower speed |
| Inconsistent color or filler dispersion | Poor mixing | Add mixing section, increase back pressure, use compounded pellets |

---

### Calibration and Commissioning

| Test | Purpose |
| --- | --- |
| Thermal soak and PID tuning per zone | Stable barrel temperature |
| Melt temperature check | Confirms real melt temperature against setpoint |
| Screw output curve | Measures mass per minute at several speeds to build the speed-to-flow map |
| Single-bead width and height test | Measures extrusion width and layer height behavior |
| Start/stop test | Evaluates pressure lag and compensation |
| Corner and spiral test | Checks flow at direction changes |
| Interlayer adhesion coupon | Measures bonding under different layer times and temperatures |
| Overhang and bridge test | Finds geometric limits for the material and cooling |
| Wear check | Measures output at a fixed speed over time to detect screw wear |

**Recommended Order**

1. Inspect mechanics, drive, screw and barrel condition.
2. Dry and prepare pellets.
3. Heat-soak and tune temperature zones.
4. Purge and check melt quality.
5. Measure the screw output curve and calibrate virtual filament mapping.
6. Calibrate bead width and layer height.
7. Tune start/stop and corner compensation.
8. Tune layer time and cooling.
9. Print validation parts and test properties.

---

### Safety

- **Rotating screw and drive:** Never reach into a hopper or feed throat while the screw is powered. Guard the feed opening, use lockout procedures for maintenance and keep loose clothing away from moving parts.
- **Hot surfaces and melt:** Barrels, nozzles and purged melt can cause severe burns. Wear heat-resistant gloves and allow cool-down before servicing.
- **Pressurized melt:** Releasing a nozzle or adapter under pressure can eject hot polymer. Relieve pressure and drop temperature before disassembly.
- **Thermal runaway and over-temperature protection:** Keep independent over-temperature cutoffs on every heating zone, and do not leave heated systems unattended without safeguards.
- **Fumes and degradation products:** Ventilate or extract, especially for ABS, ASA, PA and PC. Overheated or contaminated polymers can release hazardous gases, and PVC contamination can produce corrosive hydrochloric acid.
- **Dust:** Fine pellets, fillers and machining dust from hybrid trimming are inhalation and combustible-dust hazards. Use dust collection and grounding.
- **Robot and gantry hazards:** Large moving machines need safety zones, interlocks and emergency stops.
- **Electrical:** High-power heaters and drives need correct wiring, grounding and protective devices.
- **Handling heavy heads:** Use appropriate lifting equipment when changing or servicing heads.

---

### Conclusion

**Conclusion**

Pellet extrusion trades the simplicity of filament for scale, speed, lower feedstock cost and a very broad material range. Its performance rests on four connected areas. Screw geometry and speed set the delivered volume. Barrel and throat thermal control set melt quality. Feeding quality sets stability. Flow compensation handles the large melt volume's slow response. Large beads also change the process physics: layer time, cooling and interlayer bonding replace fine-resolution concerns as the dominant quality factors. Commission each machine by measuring its own output curve, calibrating a virtual filament mapping, tuning start/stop behavior, and validating bonding and warping on test geometry before committing to large builds.

**Related Topics**

- Screw design for AM: compression ratio, mixing sections and wear-resistant coatings
- Melt rheology: viscosity, shear thinning and MFI selection for printability
- Pressure-based closed-loop flow control and melt pressure sensing
- Robot-mounted extrusion: kinematics, payload and path planning
- Non-planar and multi-axis slicing for large beads
- Interlayer temperature monitoring with infrared thermography
- Hybrid additive-subtractive manufacturing and machining allowances
- Fiber-reinforced pellets: orientation, length attrition and anisotropy
- Recycled feedstock processing and contamination control
- Large-format warping, shrinkage and build surface strategies
- Tooling applications: vacuum integrity, sealing and autoclave-compatible materials
- Pellet drying, conveying and moisture management systems