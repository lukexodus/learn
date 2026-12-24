## Electron Beam Powder Bed Fusion Principles


### Scope and Terminology

**Electron Beam Powder Bed Fusion (PBF-EB/M)** builds metal parts layer by layer inside a high-vacuum chamber. A thin layer of metal powder (typically 50-200 µm) is raked over a build plate, the powder is first **preheated and lightly sintered** by a defocused, rapidly scanned electron beam, and a focused beam then **melts** the cross-section of the part. The build platform lowers by one layer thickness, and the cycle repeats. The standardized term in ISO/ASTM 52900 is **electron beam-based powder bed fusion of metals (PBF-EB/M)**. Common synonyms are Electron Beam Melting (EBM, a trade name of Arcam/GE Additive), E-PBF, and EBAM-type variants for related processes. Wire-fed electron beam directed energy deposition is a different process and is not covered here.

The defining differences from laser-based PBF (PBF-LB/M) come from the energy source and the environment: electrons deposit energy in a shallow volume beneath the surface, the beam is steered by magnetic coils with no mechanical inertia, the chamber is under vacuum, and the whole powder bed is held at high temperature throughout the build.

| Aspect | PBF-EB/M | PBF-LB/M |
| --- | --- | --- |
| Energy source | Electron beam, thermionic emitter (tungsten filament) or LaB₆ cathode | Fiber laser, about 1070 nm |
| Beam deflection | Electromagnetic coils (no moving mirrors) | Galvanometer mirrors |
| Atmosphere | High vacuum (about $10^{-4}$-$10^{-5}$ mbar in the column, about $10^{-3}$-$10^{-2}$ mbar helium partial pressure in the build chamber) | Argon or nitrogen near ambient pressure |
| Bed temperature | About 600-1100 °C depending on alloy | Room temperature to about 200 °C typical |
| Typical layer thickness | 50-200 µm | 20-60 µm |
| Typical powder size | 45-106 µm | 15-45 µm |
| Beam power | Up to several kW (commonly 3-6 kW at the gun) | 200 W to 1 kW per laser |
| Beam spot | About 0.2-1 mm in diameter at the melt | About 50-100 µm |
| Residual stress | Low | High |
| Surface roughness (as-built) | Rougher (Ra roughly 20-40 µm) | Smoother (Ra roughly 5-15 µm) |
| Support needs | Fewer, mainly for heat conduction and anchoring | Many, for stress and overhangs |
| Typical materials | Ti-6Al-4V, Ti-6Al-4V ELI, CoCr, Inconel 718/625, titanium aluminides (γ-TiAl), pure Cu, Nb, Ta, W, tool steels | Steels, Al alloys, Ni alloys, Ti alloys, Cu alloys |

**Key Points**

- PBF-EB/M combines a high-power, magnetically steered beam with a hot (several hundred °C or more), vacuum environment. This lowers thermal gradients and residual stress, protects reactive metals from oxidation, and enables crack-sensitive alloys such as γ-TiAl.
- The powder bed is **sintered** during preheating, which forms a rigid "cake" that suppresses powder scattering, supports overhangs, and conducts heat. The cake must be removed afterward by powder recovery blasting.
- The beam deposits energy by electron–matter interaction in a volume beneath the surface, and electrons also **charge** the powder. Insufficient preheating causes **smoking**, an electrostatic powder explosion that destroys the layer.
- Compared with PBF-LB/M, resolution and surface finish are coarser and productivity per beam is higher at a given layer volume. Values in this reference are representative and vary with machine generation, alloy, and powder lot, so they must be confirmed through qualification.

---

### Process Overview

#### End-to-End Workflow

```mermaid
flowchart TD
    A["Build planning: orientation, nesting, thermal support design"] --> B["Slicing and beam-path generation"]
    B --> C["Machine preparation: start plate, powder hoppers, evacuation, helium bleed"]
    C --> D["Start plate preheating to bed temperature"]
    D --> E["Lower build table by one layer"]
    E --> F["Rake powder layer from hoppers"]
    F --> G["Preheat 1 and 2: defocused high-speed scans sinter the layer"]
    G --> H["Melt: focused beam scans contours and hatch"]
    H --> I["Post-heat: optional defocused scan to control cooling"]
    I --> J{"More layers?"}
    J -->|Yes| E
    J -->|No| K["Controlled cool-down under helium atmosphere"]
    K --> L["Vent chamber and remove sintered powder cake"]
    L --> M["Powder recovery blasting and part cleaning"]
    M --> N["Optional HIP, heat treatment, machining, finishing"]
    N --> O["Inspection and qualification"]
```

#### Layer Cycle

Each layer typically contains the following stages. The names and exact sequence are machine-specific.

| Stage | Beam condition | Purpose |
| --- | --- | --- |
| Table lowering and raking | Beam off | Deposit a uniform powder layer |
| Preheat I (and II) | High power, very fast, defocused, often covering the whole powder area | Raise bed temperature to the target value and sinter particles lightly so they do not charge and scatter |
| Melt | Lower power than preheat, slower, focused | Fuse the cross-section; contour(s) first or last depending on strategy |
| Post-heat (optional) | Defocused scan over part areas | Slow cooling and reduce thermal gradients, tempering α′ or other phases |

Preheating consumes a large share of beam time and can exceed the melting time in dense builds.

#### Machine Schematic

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 500" width="680" height="500" role="img">
<title>PBF-EB/M Machine Schematic (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">PBF-EB/M Machine Schematic (svg_diagram)</text>
<rect x="290" y="40" width="100" height="30" rx="4" fill="#ff922b" fill-opacity="0.35" stroke="#d9480f" stroke-width="1.5" />
<text x="340" y="60" text-anchor="middle" font-size="12" fill="currentColor">Cathode (filament)</text>
<rect x="300" y="78" width="80" height="16" fill="#adb5bd" fill-opacity="0.5" stroke="#868e96" />
<text x="394" y="90" font-size="11" fill="currentColor">Anode</text>
<line x1="340" y1="70" x2="340" y2="78" stroke="#d9480f" stroke-width="2.5" />
<line x1="340" y1="94" x2="340" y2="118" stroke="#d9480f" stroke-width="2.5" />
<ellipse cx="340" cy="128" rx="30" ry="9" fill="#4c6ef5" fill-opacity="0.3" stroke="#364fc7" stroke-width="1.5" />
<text x="378" y="132" font-size="11" fill="currentColor">Astigmatism / focus coils</text>
<ellipse cx="340" cy="164" rx="30" ry="9" fill="#4c6ef5" fill-opacity="0.3" stroke="#364fc7" stroke-width="1.5" />
<text x="378" y="168" font-size="11" fill="currentColor">Deflection coils</text>
<rect x="262" y="40" width="156" height="148" fill="none" stroke="#868e96" stroke-width="1.5" stroke-dasharray="5 3" />
<text x="270" y="204" font-size="11" fill="currentColor">Electron column (high vacuum)</text>
<line x1="340" y1="138" x2="340" y2="160" stroke="#d9480f" stroke-width="2.5" />
<line x1="340" y1="174" x2="340" y2="262" stroke="#d9480f" stroke-width="2.5" marker-end="url(#ebBeam)" />
<line x1="340" y1="174" x2="270" y2="262" stroke="#d9480f" stroke-width="1" stroke-dasharray="4 3" />
<line x1="340" y1="174" x2="410" y2="262" stroke="#d9480f" stroke-width="1" stroke-dasharray="4 3" />
<text x="260" y="236" text-anchor="end" font-size="11" fill="currentColor">Deflected beam</text>
<rect x="40" y="214" width="600" height="262" fill="none" stroke="#868e96" stroke-width="2" stroke-dasharray="6 4" />
<text x="50" y="232" font-size="11" fill="currentColor">Build chamber (vacuum + He)</text>
<rect x="70" y="262" width="90" height="62" fill="#fcc419" fill-opacity="0.35" stroke="#868e96" />
<text x="115" y="296" text-anchor="middle" font-size="11" fill="currentColor">Powder hopper</text>
<rect x="520" y="262" width="90" height="62" fill="#fcc419" fill-opacity="0.35" stroke="#868e96" />
<text x="565" y="296" text-anchor="middle" font-size="11" fill="currentColor">Powder hopper</text>
<line x1="170" y1="268" x2="520" y2="268" stroke="#868e96" stroke-width="1.5" />
<rect x="240" y="256" width="10" height="26" fill="#2b8a3e" />
<text x="245" y="248" text-anchor="middle" font-size="11" fill="currentColor">Rake</text>
<line x1="258" y1="270" x2="300" y2="270" stroke="#868e96" stroke-width="2" marker-end="url(#ebMove)" />
<rect x="260" y="268" width="160" height="150" fill="#fcc419" fill-opacity="0.35" stroke="#868e96" />
<rect x="312" y="274" width="56" height="144" fill="#4c6ef5" fill-opacity="0.6" stroke="#364fc7" />
<text x="340" y="350" text-anchor="middle" font-size="12" fill="currentColor">Part</text>
<text x="284" y="346" text-anchor="middle" font-size="10" fill="currentColor">Sintered</text>
<text x="284" y="358" text-anchor="middle" font-size="10" fill="currentColor">powder</text>
<rect x="260" y="418" width="160" height="12" fill="#495057" />
<text x="340" y="446" text-anchor="middle" font-size="11" fill="currentColor">Start plate (heated by beam)</text>
<line x1="340" y1="432" x2="340" y2="470" stroke="#868e96" stroke-width="2.5" marker-end="url(#ebMove)" />
<text x="440" y="468" font-size="11" fill="currentColor">Build table (z-axis)</text>
<rect x="440" y="344" width="64" height="86" fill="none" stroke="#adb5bd" stroke-dasharray="3 3" />
<text x="472" y="392" text-anchor="middle" font-size="10" fill="currentColor">Heat shield</text>
<text x="340" y="492" text-anchor="middle" font-size="11" fill="currentColor">Layer cycle: lower table, rake, preheat, melt, post-heat</text>
</svg>

---

### Machine Architecture

| Subsystem | Function | Typical characteristics (vary by machine) |
| --- | --- | --- |
| Electron gun | Generates and accelerates electrons | Tungsten filament or LaB₆ cathode; acceleration voltage about 60 kV; beam current up to roughly 50-100 mA (power up to several kW) |
| Column optics | Shapes and positions the beam | Astigmatism, focus, and deflection coils; scan speeds up to the order of $10^3$-$10^4$ m/s (preheat) with melt scans around 1-10 m/s |
| Vacuum system | Maintains vacuum | Turbomolecular and backing pumps; $\sim10^{-5}$ mbar column, helium bleed to about $10^{-3}$ mbar in chamber |
| Build chamber | Holds powder bed and tooling | Stainless chamber with heat shields; build tank or "build box" with lowering table |
| Raking system | Spreads powder | Metallic rake (often stainless or Ni alloy teeth), powder hoppers on both sides |
| Build table | Provides substrate | Stainless or alloy start plate, heated by the beam, not by a resistance heater |
| Controls and monitoring | Execution and observation | Beam current feedback, thermal imaging or IR camera, layer cameras on some systems, optional electron imaging |
| Powder recovery system (PRS) | Post-build cleaning | Blasting with recycled powder to remove sintered cake |

Newer machine generations vary in beam power, build volume (for example cylindrical volumes of roughly 200-350 mm diameter and up to about 400 mm height), and monitoring capability. Specifications should be checked against current manufacturer documentation.

---

### Electron–Matter Interaction

#### Beam Generation

Electrons are emitted thermionically from a heated cathode. The emission current density follows the **Richardson–Dushman law**:

$$J=A_G\,T^2\exp\left(-\frac{W}{k_BT}\right)$$

where $A_G$ is the material-specific Richardson constant, $T$ the cathode temperature, $W$ the work function, and $k_B$ the Boltzmann constant. Tungsten cathodes operate near 2500-2800 K, and LaB₆ cathodes at lower temperature with higher brightness and longer life [Unverified for any given machine].

Beam power is

$$P=U_a\,I_b$$

with acceleration voltage $U_a$ and beam current $I_b$.

**Example:** $U_a=60$ kV and $I_b=30$ mA give $P=1.8$ kW.

The relativistic electron speed at 60 kV is about $0.45c$, since the kinetic energy $eU_a=60$ keV is about 12% of the rest energy of 511 keV.

#### Energy Deposition and Penetration

Electrons do not heat only the surface. They penetrate and scatter in the powder and solid, depositing energy over a depth that grows with acceleration voltage and decreases with density and atomic number. A widely used empirical estimate of the electron range (Kanaya–Okayama type, SI form of the original) is

$$R_{KO}\approx\frac{0.0276\,A\,E_0^{1.67}}{Z^{0.89}\,\rho}\quad[\mu\text{m}]$$

with $E_0$ the electron energy in keV, $A$ the atomic weight in g/mol, $Z$ the atomic number, and $\rho$ the density in g/cm³. This formula was derived for lower energies, so it is used here as an order-of-magnitude indicator at 60 keV.

**Example (titanium, $A=47.9$, $Z=22$, $\rho=4.5$ g/cm³):**

$$R_{KO}\approx\frac{0.0276\times47.9\times 60^{1.67}}{22^{0.89}\times4.5}\approx\frac{1.32\times 930}{15.6\times4.5}\approx 17\ \mu\text{m}$$

Because powder has an effective density of about 50-60% of bulk, the range in a powder bed is correspondingly larger. The penetration depth is comparable to or smaller than a typical layer thickness, and considerably smaller than the heat-affected zone.

Key consequences:

- Energy coupling is close to **volumetric over a shallow depth**, rather than surface absorption of light, and it does not depend on surface reflectivity. Highly reflective metals (Cu, Al) that couple poorly to near-IR lasers are therefore easier to couple with an electron beam.
- **Backscattering** returns a fraction of electrons without depositing all their energy. The backscatter coefficient grows with atomic number, from about 0.1-0.2 for light elements to above 0.4 for heavy ones such as tungsten. Effective absorbed power is $P_{abs}=\eta P$ with $\eta$ commonly about 0.6-0.9 depending on the material [Unverified; sources vary].
- Backscattered electrons and secondary emission can be used for imaging (for example, electron optical layer imaging) on suitably equipped machines.

#### Charging and Smoking

Powder particles are electrically isolated by thin oxide films. Incident electrons accumulate charge on the particles, and if the electrostatic repulsion exceeds the gravitational and adhesion forces, particles are **ejected from the bed**, forming a cloud ("smoke"). This is a defining failure mode of PBF-EB/M. The condition for lifting a spherical particle of radius $r$ and density $\rho_p$ can be sketched as

$$F_e=qE_{field}>m g+F_{adh},\qquad m=\tfrac{4}{3}\pi r^3\rho_p$$

where $q$ is the accumulated charge, $E_{field}$ the local electric field, and $F_{adh}$ the adhesion force. Smoke formation is therefore sensitive to powder size, oxide thickness, bed temperature, and beam current.

Prevention:

- **Preheating** (defocused, fast scans) sinters necks between particles, providing electrical and thermal conduction paths so charge can drain to the plate.
- Use the beam current and scan speed appropriate for the alloy, and avoid sudden power surges.
- Keep the powder dry and clean, and maintain good electrical contact between the plate and ground.
- Maintain the helium partial pressure, which also helps dissipate charge by gas ionization and cools the bed.

A smoke event typically terminates the build, since powder is scattered over the whole bed and the beam parameters can no longer produce a reliable layer.

#### Vacuum and Helium

High vacuum:

- eliminates oxidation and nitriding of reactive alloys (Ti, Zr, Nb, Ta),
- prevents electron scattering by gas molecules (the **mean free path** at $10^{-5}$ mbar is tens of meters, far above the column length),
- reduces convective heat loss, helping maintain the hot bed.

A small helium bleed (about $10^{-3}$-$10^{-2}$ mbar) in the chamber:

- reduces charge accumulation,
- improves heat transfer to the walls during cooling,
- lowers evaporation losses of volatile elements compared with hard vacuum [Inference].

Vacuum also causes **evaporation of volatile alloying elements** (see Material section) and reduces the effectiveness of conductive heat transfer from loose powder.

---

### Thermal Management and Preheating

#### Why the Bed Is Hot

Holding the entire build at high temperature (for Ti-6Al-4V typically about 600-750 °C) provides several benefits:

- **Sinters the powder** to avoid smoke,
- **reduces thermal gradients** and hence residual stress,
- **keeps the part above the martensite start temperature** or in a temperature range that tempers martensite in situ, reducing α′ fraction,
- **permits crack-sensitive alloys** such as γ-TiAl and some Ni superalloys, and nonweldable tool steels, to be built,
- **relieves stresses in situ** so that no separate stress-relief cycle is usually needed.

#### Typical Bed Temperatures

| Material | Approximate bed temperature (°C) | Remarks |
| --- | --- | --- |
| Ti-6Al-4V / ELI | 600-750 | Well-established; martensite decomposes in situ |
| CoCr (F75) | 800-900 [Unverified] | Carbides and fine microstructure |
| Inconel 718 | About 900-1000 | Supports γ″/γ′ control, reduces cracking |
| Inconel 625 | About 900-1000 | Fewer cracking concerns |
| γ-TiAl (for example 4822/Ti-48Al-2Cr-2Nb) | About 1000-1100 | Needs hot bed to avoid cracking |
| Tool steels (H13) | About 600-800 [Unverified] | Reduced cracking and in situ tempering |
| Pure Cu | About 400-500 [Unverified] | Beam coupling not an issue; evaporation and powder oxidation manage |

Values are representative and depend on build geometry, height, and machine.

#### Thermal Balance and Cooling

At a quasi-steady state, the beam power input balances radiative and conductive losses from the part, bed, and plate. A radiation loss estimate for the powder bed surface is

$$q_{rad}=\varepsilon\,\sigma_{SB}\left(T^4-T_{wall}^4\right)$$

with emissivity $\varepsilon$, Stefan–Boltzmann constant $\sigma_{SB}$, bed temperature $T$, and chamber wall temperature $T_{wall}$ (both in kelvin).

**Example:** $\varepsilon=0.5$, $T=973$ K (700 °C), $T_{wall}=323$ K:

$$q_{rad}=0.5\times5.67\times10^{-8}\times\left(973^4-323^4\right)\approx 25\ \text{kW/m}^2$$

For a bed area of 0.05 m² (roughly 250 mm diameter), the radiative loss is about 1.2 kW. This means that a few kW of beam power is needed just to maintain bed temperature, which explains why preheating takes much of the beam time.

Heat shields and the sintered cake's insulating effect lower real losses. The estimate is for scale only.

**Cooling:** After the build, the chamber is cooled with helium flow, typically for several hours. Large Ti-6Al-4V builds often need on the order of hours, and cooling rate affects microstructure and distortion. Venting too early oxidizes hot titanium, so the build must be cooled below a safe temperature before air exposure (often below about 100 °C, to be set by the manufacturer's procedures).

---

### Process Parameters

#### Primary Parameters

| Parameter | Symbol | Typical range | Main influence |
| --- | --- | --- | --- |
| Acceleration voltage | $U_a$ | About 60 kV (fixed) | Penetration depth |
| Beam current (melt) | $I_b$ | About 5-30 mA | Melt pool size, power |
| Beam current (preheat) |  | Up to 30-50 mA or higher | Heating and sintering rate |
| Scan speed (melt) | $v$ | About 0.5-5 m/s | Melt pool length, build rate |
| Scan speed (preheat) |  | Hundreds to thousands of m/s | Avoid local melting while heating |
| Line offset (hatch spacing) | $h$ | About 0.1-0.25 mm | Track overlap |
| Layer thickness | $t$ | About 50-90 µm for Ti-6Al-4V; up to 100-200 µm possible with some systems | Build rate, surface finish |
| Beam focus offset |  | Controlled in mA of focus coil current | Spot size, energy density |
| Focus/spot diameter | $D$ | About 0.2-0.7 mm | Intensity, resolution |
| Scan strategy |  | Contour + hatch, "Multibeam" spot melting | Microstructure, surface |
| Number of contours |  | 1-3 | Surface finish |
| Bed temperature | $T_b$ | See table above | Residual stress, microstructure |

Machine software often provides **themes** (parameter sets) for different regions, such as net (solid core), contour, wafer or fine feature, and hatch. Parameter sets are alloy- and machine-specific.

#### Energy Density

$$E_l=\frac{P}{v},\qquad E_a=\frac{P}{v\,h},\qquad E_v=\frac{P}{v\,h\,t}$$

These are the same metrics used for laser PBF.

**Example:** Ti-6Al-4V with $P=1500$ W, $v=4000$ mm/s, $h=0.2$ mm, and $t=0.05$ mm:

$$E_v=\frac{1500}{4000\times0.2\times0.05}=37.5\ \text{J/mm}^3$$

and the volumetric build rate is

$$\dot V=v\,h\,t=4000\times0.2\times0.05=40\ \text{mm}^3/\text{s}=144\ \text{cm}^3/\text{h}$$

This is the *melt* rate. The overall build rate is lower once preheating, raking, and table lowering are included. Practical effective rates are often in the range of tens of cm³/h [Unverified; machine-specific].

As in laser PBF, $E_v$ lumps parameters that act through different mechanisms. It is a comparison tool, not a process window, and process development should map power, speed, focus, and line offset as separate variables.

A **focus offset** parameter appears in EB-specific energy-density formulations. A proprietary parameter called the "speed function" (SF) in Arcam systems automatically adjusts beam current with scan speed to keep melt pool size stable across speeds. [Inference based on documented behavior of speed-function–based control; check machine documentation.]

#### Multi-Spot and Rapid Beam Switching

Because the beam has no inertia, it can jump between positions at very high speed. Strategies exploiting this include:

- **Multi-spot (multibeam) melting:** The beam rapidly jumps between several melt locations, giving quasi-simultaneous melting at multiple spots and controlling heat distribution.
- **Dwell-time spot melting:** The beam sits at a point for a set time and then jumps, producing dotted melt patterns for controlled microstructure ("spot melting" for texture control).
- **Defocused preheat sweeps** at several kilometers per second.
- **Beam shaping/pre/post-heat** around the melt zone to flatten thermal gradients.

---

### Powder and Powder Bed

#### Feedstock Requirements

| Property | Typical requirement for PBF-EB/M | Reason |
| --- | --- | --- |
| Particle size | 45-106 µm (Ti-6Al-4V commonly 45-105 µm) | Larger layers, charging and flow considerations |
| Morphology | Highly spherical, few satellites | Flow and raking, packing |
| Production | Gas atomization (EIGA, plasma atomization, PREP) | Spherical, clean powder |
| Chemistry | Alloy specification, low oxygen | Ti-6Al-4V ELI limits $O\le0.13$ wt.% in the part per material specifications |
| Moisture | Very low | Spatter, outgassing, oxidation |
| Flowability | Good rake spreadability | Layer quality |

Larger and coarser particles reduce surface area, which limits oxygen pickup and charge-related issues, and they are easier to rake. Fine particles (below roughly 30 µm) increase charging and smoking risk.

#### Powder Reuse

Unsintered and recovered powder is sieved and reused. Titanium powder picks up oxygen on each cycle, typically in the range of a few hundred ppm total over many reuses. Interstitial content limits (for example oxygen, nitrogen, hydrogen) must be monitored against applicable specifications. Reuse limits should be derived from chemistry and mechanical property data, not from a fixed number of cycles.

Other effects of powder reuse:

- slightly increased particle sphericity loss and satellite formation,
- changes in size distribution (agglomerates removed, fines lost),
- oxide film growth on particles, potentially influencing charging behavior.

#### Sintered Cake

The sintered cake (powder neck-bonded by preheating) has:

- **thermal conduction** much higher than loose powder, supporting heat extraction from parts,
- **mechanical strength** sufficient to support overhangs and keep thin features in place,
- **hard removal requirement:** the cake is removed by blasting with recycled powder in the PRS, and internal channels, lattices, and narrow cavities can retain sintered powder that is hard to remove.

Design implication: internal passages need access ports, and complex lattices are limited by how well the sintered powder can be cleaned out.

---

### Melt Pool and Solidification

#### Melt Pool Physics

The same classes of physics apply as in PBF-LB/M (conduction, convection, Marangoni flow, recoil pressure, and evaporation), but the regime differs:

- larger melt pools (hundreds of µm wide, with depths often exceeding 100-300 µm) and longer lifetimes (milliseconds),
- lower thermal gradients $G$ and lower cooling rates, typically of order $10^3$-$10^5$ K/s [Unverified; depends on geometry and bed temperature],
- melt pool evolution in vacuum with significant evaporation of volatile elements,
- electron absorption nearly independent of reflectivity.

The Rosenthal moving-source solution provides a first-order temperature field for scaling:

$$T-T_b=\frac{\eta P}{2\pi k R}\exp\left[-\frac{v\,(R+\xi)}{2\alpha}\right]$$

where $T_b$ is the bed (initial) temperature, $\eta$ the beam absorption coefficient, $k$ the thermal conductivity, $\alpha$ the thermal diffusivity, and $R$ and $\xi$ the usual distance and moving coordinates. A higher bed temperature $T_b$ directly raises the entire temperature field and reduces the temperature difference to the peak, which lowers the gradient and cooling rate.

The Péclet number $Pe=v\,r_b/\alpha$ is typically larger than in laser PBF because of the higher scan speeds and larger spot sizes, yielding more elongated melt pools.

#### Solidification Microstructure

The relation between thermal gradient $G$, solidification velocity $V_s$, and morphology is the same as in PBF-LB/M (constitutional supercooling criterion), with

$$\dot T=G\,V_s,\qquad V_s=v\cos\theta$$

Because $G$ is lower and the bed is hot:

- **Columnar prior-β grains** in Ti-6Al-4V grow epitaxially through many layers, aligned with the build direction, often reaching millimeters in length,
- grain size and morphology can be modified via **scan strategy** (for example spot melting for equiaxed regions, changing line order, and adjusting thermal gradients) [documented in the literature; effectiveness is alloy- and machine-dependent],
- texture is typically a strong ⟨001⟩ fiber along the build direction.

| Alloy | Typical as-built microstructure |
| --- | --- |
| Ti-6Al-4V | Columnar prior-β grains with fine α+β lamellae (basket-weave); α′ martensite transforms in situ to α+β; α lath width about 0.5-2 µm, depends on position and cooling |
| CoCr (F75) | Fine columnar grains, M₂₃C₆-type carbides at boundaries; hardness near cast-and-wrought levels |
| Inconel 718 | Columnar γ with Laves and NbC; hot bed lowers cracking; precipitates γ″/γ′ can form in situ |
| γ-TiAl | Duplex or near-γ structure with α₂ lamellae; layered banding from aluminum evaporation and reheating |
| Tool steel (H13) | Tempered martensite with carbides |
| Pure Cu | Large columnar grains, high thermal conductivity, near-full density |

**In-situ heat treatment** due to repeated reheating and the hot bed produces:

- coarser α+β lamellae in the lower portion of the build compared with the top,
- hardness and strength gradients along the build height,
- layer bands in Ti-6Al-4V (α-lath thickness variations between layers).

---

### Residual Stress and Distortion

The hot bed greatly reduces thermal gradients and keeps the part near its stress-free state through the build. The stress upper bound is the same as for laser PBF, but with a much lower $\Delta T$ between the bed and the part:

$$\sigma_{res}\le\min\left(\sigma_y(T_b),\ \frac{E(T_b)\,\alpha_{th}\,\Delta T}{1-\nu}\right)$$

Yield strength at 700 °C for Ti-6Al-4V is much lower than at room temperature, so the maximum residual stress during build is limited to low values by yielding and creep relaxation. The stress that does develop arises mainly from cooling after the build, from room temperature to a cold state.

Observed outcomes:

- Distortion and warping are minimal compared with laser PBF.
- Parts can often be built **without stress-relief heat treatment** and with simple anchoring.
- Residual stresses are typically of the order of tens to a few hundred MPa [Unverified; depends on the geometry and the measurement method].
- Cool-down must be gradual to avoid new stress and distortions, particularly in large parts and heavy cross-sections.

---

### Supports and Build Orientation

**Supports in PBF-EB/M** have different roles than in laser PBF:

- The sintered powder bed provides mechanical support, so overhangs need fewer supports.
- Supports mainly serve as **thermal conduits** to avoid local overheating beneath large down-facing areas and to anchor the part to the plate. Excessive local heat input can cause **swelling** (part bulging into powder due to overheating) and rough surfaces.
- Low-angle surfaces beneath roughly 30° from the horizontal may still require supports for thermal reasons rather than mechanical ones; the limit depends on the alloy and the theme.
- Supports are usually thin fins or cones, removed by mechanical breaking, machining, or wire EDM.

**Orientation** influences:

| Factor | Effect |
| --- | --- |
| Build height | Total layer count and cool-down time |
| Cross-section per layer | Beam time per layer and local overheating |
| Down-skin surface | Rougher; critical surfaces should avoid it |
| Anisotropy | Columnar grain direction relates to Z; fatigue and ductility vary with orientation |
| Surface roughness | Vertical walls and up-skins differ from down-skin |
| Powder removal | Internal channels need access paths for cake removal |

Typical design limits (illustrative, machine-dependent): minimum wall thickness about 0.6-1.0 mm, minimum feature size of about 0.3-0.5 mm for lattice struts, and a minimum internal channel diameter that depends on the ability to remove sintered powder.

---

### Material Considerations

#### Materials Well-Suited to PBF-EB/M

- **Ti-6Al-4V and Ti-6Al-4V ELI:** the primary commercial material, used in orthopedic implants (acetabular cups, spinal cages) and aerospace brackets, and widely supported by ASTM F3001 and ASTM F2924.
- **CoCr (F75):** biomedical implants and wear components.
- **Nickel superalloys (718, 625):** high-temperature components, with a lower cracking tendency than laser PBF at a hot bed.
- **γ-TiAl:** low-density, high-temperature turbine blades, enabled by the hot bed and vacuum. Requires aluminum compensation for evaporation.
- **Refractory metals (Nb, Ta, W, Mo) and pure Cu:** the high power and vacuum suit high melting points and reflective metals. These are mostly research-stage or niche.
- **Tool steels and some Fe-based alloys:** under development.

#### Alloying Element Evaporation

At high temperature in vacuum, elements with high vapor pressure evaporate preferentially. The evaporation rate follows the **Hertz–Knudsen–Langmuir** relation:

$$J_i=\frac{\beta\,p_i}{\sqrt{2\pi\,m_i\,k_B\,T}}$$

with evaporation flux $J_i$ (atoms per area per time), evaporation coefficient $\beta$ (≤1), vapor pressure $p_i$ of element $i$, atomic mass $m_i$, and temperature $T$. For alloys, $p_i$ is replaced by the partial pressure $a_i\,p_i^0$ with activity $a_i$.

**Example consequence:** Aluminum in Ti-6Al-4V has a considerably higher vapor pressure than titanium at melt temperatures, so the Al content in an EBM part is typically lowered by roughly 0.2-1.0 wt.% relative to the powder [Unverified; depends on parameters, energy input, and reuse], and in γ-TiAl the loss is more significant. Compensation approaches include:

- using powder with elevated Al content,
- controlling energy input and pool temperature,
- optimizing helium partial pressure,
- accepting a slightly lower Al within the specification range.

The same mechanism affects Mn and Cr in steels, Mg in Al alloys, and Zn in brass.

#### Contamination Control

- Vacuum, low hydrogen, and no ambient oxygen produce low interstitial pickup.
- However, **residual water vapor and oxygen** in the chamber, and surface oxides on the powder, can still raise oxygen content gradually over reuse cycles.
- Interstitial oxygen strongly increases strength and decreases ductility in Ti alloys, so chemistry checks of powder and parts are routine.

---

### Mechanical Properties and Surface

#### Representative Properties

| Alloy / condition | Yield strength (MPa) | Ultimate strength (MPa) | Elongation (%) |
| --- | --- | --- | --- |
| Ti-6Al-4V, as-built | 800-950 | 880-1050 | 10-16 |
| Ti-6Al-4V, HIPed | 830-930 | 900-1000 | 12-18 |
| CoCr F75, as-built | 450-600 | 800-1100 | 8-25 |
| Inconel 718, as-built | 500-700 | 800-1000 | 20-35 |
| Inconel 718, solution + age | 1000-1200 | 1250-1400 | 12-20 |
| γ-TiAl (Ti-48Al-2Cr-2Nb), HIPed and heat treated | 350-500 | 450-600 | 0.5-2 |

These ranges are illustrative only. Specifications are defined in applicable standards and by qualification testing.

#### Surface Roughness and Fatigue

- As-built Ra is typically 20-40 µm (rougher than laser PBF) because of the larger powder, thicker layers, and larger melt pools. Sintered particles adhere to the surface.
- Rough surfaces act as notches, so **fatigue strength** in as-built condition is significantly reduced compared with machined parts. Machining, chemical milling, or polishing of fatigue-critical surfaces is standard.
- Internal porosity (gas pores from powder, lack-of-fusion voids) lowers fatigue life, and HIP closes internal pores but not those open to the surface.
- Hot bed and in situ tempering give a low residual stress state, improving fatigue relative to as-built laser PBF in the same alloy [Inference; strongly dependent on surface finish and post-processing].

#### Anisotropy

Columnar prior-β grains and ⟨001⟩ texture cause modest anisotropy in Ti-6Al-4V (typically ductility and fatigue differ by orientation by a few percent to about 10%), while elastic modulus differs little. Texture control through scan strategy is an active research area. Heat treatment and HIP reduce but may not remove grain-level anisotropy.

---

### Defects and Their Causes

```mermaid
flowchart LR
    A["Beam current, speed, focus, line offset"] --> B["Melt pool size and stability"]
    P["Powder quality, size, oxide state"] --> B
    P --> S["Charging and smoke risk"]
    T["Bed temperature and preheat"] --> S
    T --> R["Thermal gradients and residual stress"]
    B --> C{"Regime"}
    C -->|Too little energy| D["Lack of fusion, porosity"]
    C -->|Balanced| E["Dense track and good overlap"]
    C -->|Too much energy| F["Swelling, evaporation, rough surface"]
    S --> G["Smoke event and build failure"]
    R --> H["Banding, hardness gradients, distortion"]
```

| Defect | Mechanism | Typical signature | Mitigation |
| --- | --- | --- | --- |
| Smoke (powder blow) | Electrostatic repulsion of charged powder | Cloud of powder, aborted layer | Adequate preheating, correct beam current, clean dry powder, good plate grounding |
| Lack of fusion | Insufficient energy or excessive line offset | Irregular voids with unmelted particles | Lower speed or raise current, reduce line offset, verify bed temperature |
| Gas porosity | Argon trapped in atomized powder, dissolved gases | Small spherical pores | Powder from qualified source, HIP |
| Swelling | Local overheating at overhangs and thin sections over sintered powder | Bulging surfaces, rough down-skin | Reduce energy for down-skin, add thermal supports, adjust orientation |
| Evaporation-induced composition change | Preferential loss of Al, Mn, Cr, etc. | Lower Al in Ti-6Al-4V; banding in γ-TiAl | Compensate in powder, control power and pool time |
| Layer banding | Thermal cycling variations between layers | Alternating α-lath thickness | Post-heat, parameter optimization |
| Sintered particle adhesion | Partially sintered particles on surface | High roughness, notch effect | Contour optimization, chemical milling, machining |
| Cake removal difficulty | Over-sintered powder in channels | Blocked internal passages | Design access holes, tune preheat, use PRS |
| Powder contamination | Oxygen, nitrogen, or cross-alloy contamination | Elevated interstitials, brittle behavior | Dedicated tooling, powder tracking, chemical analysis |
| Cracking | Rare in hot beds; seen in certain brittle alloys | Cracks in γ-TiAl or high-Al Ni alloys when bed is too cool | Raise bed temperature, tune scan strategy |
| Beam instability | Cathode wear, vacuum drift, power supply faults | Inconsistent melt, calibration drift | Preventive maintenance, calibration, beam performance checks |

---

### Quantitative Screening Example

The script below computes the quantities used in this reference: beam power, energy density, melt rate, electron range, radiative loss, Rosenthal-based scaling, evaporation flux ratio, and total build time with preheat overhead. All inputs are illustrative assumptions.

**Example**

```python
import math

# 1. Beam power and electron kinetic data
Ua, Ib = 60e3, 30e-3
P = Ua * Ib
c = 2.998e8
me_c2_keV = 511.0
gamma = 1 + (Ua / 1e3) / me_c2_keV
beta = math.sqrt(1 - 1 / gamma ** 2)
print(f"Beam power = {P:.0f} W, electron speed = {beta:.2f} c")

# 2. Energy density and melt rate (Ti-6Al-4V, illustrative)
Pm, v, h, t = 1500.0, 4000.0, 0.20, 0.05     # W, mm/s, mm, mm
Ev = Pm / (v * h * t)
rate = v * h * t * 3.6                       # cm3/h
print(f"Ev = {Ev:.1f} J/mm3, melt rate = {rate:.0f} cm3/h")

# 3. Electron range (Kanaya-Okayama type, order of magnitude)
A_w, Z, rho, E0 = 47.9, 22, 4.5, 60.0
R_ko = 0.0276 * A_w * E0 ** 1.67 / (Z ** 0.89 * rho)
print(f"Electron range in solid Ti ~ {R_ko:.0f} um (powder bed: larger, roughly /0.55)")

# 4. Radiative loss from bed surface
eps, sb = 0.5, 5.670e-8
Tb, Tw, area = 973.0, 323.0, 0.05
q = eps * sb * (Tb ** 4 - Tw ** 4)
print(f"Radiative flux = {q / 1e3:.1f} kW/m2, bed loss = {q * area / 1e3:.2f} kW")

# 5. Effect of bed temperature on a peak temperature estimate
dT_peak_cold = 1900 - 300
dT_peak_hot = 1900 - 973
print(f"Temperature rise needed to reach 1900 K: cold bed {dT_peak_cold} K, "
      f"hot bed {dT_peak_hot} K ({dT_peak_hot / dT_peak_cold * 100:.0f}% of cold-bed case)")

# 6. Relative evaporation flux of Al vs Ti at ~2000 K (illustrative vapor pressures, Pa)
kB, amu = 1.381e-23, 1.661e-27
def flux(p, M, T):
    return p / math.sqrt(2 * math.pi * M * amu * kB * T)
T_melt = 2000.0
p_Al, p_Ti = 60.0, 1.0      # assumed pure-element vapor pressures near 2000 K (order of magnitude)
a_Al, a_Ti = 0.10, 0.90     # assumed activities in alloy
JAl = flux(a_Al * p_Al, 27.0, T_melt)
JTi = flux(a_Ti * p_Ti, 47.9, T_melt)
print(f"Al/Ti evaporation flux ratio = {JAl / JTi:.1f} (at assumed vapor pressures)")

# 7. Build time: 100 mm tall, 3000 mm2 solid area per layer, 50 um layers
H, area_mm2, t_mm = 100.0, 3000.0, 0.05
layers = math.ceil(H / t_mm)
t_melt = area_mm2 / (h * v)                  # s per layer for melting
t_rake, t_preheat = 12.0, 40.0               # assumed s per layer
T_layer = t_rake + t_preheat + t_melt
T_build = layers * T_layer / 3600
t_cool = 6.0                                 # assumed cool-down, h
print(f"Layers = {layers}, melt time/layer = {t_melt:.1f} s, layer time = {T_layer:.1f} s")
print(f"Build time = {T_build:.1f} h, total with cool-down = {T_build + t_cool:.1f} h")
```

**Output**

```plaintext
Beam power = 1800 W, electron speed = 0.45 c
Ev = 37.5 J/mm3, melt rate = 144 cm3/h
Electron range in solid Ti ~ 17 um (powder bed: larger, roughly /0.55)
Radiative flux = 25.2 kW/m2, bed loss = 1.26 kW
Temperature rise needed to reach 1900 K: cold bed 1600 K, hot bed 927 K (58% of cold-bed case)
Al/Ti evaporation flux ratio = 1.0 (at assumed vapor pressures)
Layers = 2000, melt time/layer = 3.8 s, layer time = 55.8 s
Build time = 31.0 h, total with cool-down = 37.0 h
```

Interpretation:

- The relativistic speed is about 0.45c at 60 kV, and the 60 keV electron range in solid titanium is on the order of tens of µm, so energy deposition is shallow but not purely superficial.
- A hot bed reduces the temperature rise the beam must supply by roughly 40% in this example, which is why melt pools remain stable at lower power and why thermal gradients drop.
- Radiative losses of about 1.3 kW show that a substantial fraction of beam power goes to maintaining bed temperature.
- The assumed vapor pressures and activities give an Al/Ti flux ratio near 1 even though Al is the minor constituent (about 10 at.% in Ti-6Al-4V), so Al is depleted far faster than Ti relative to its content. Real vapor pressures at the actual melt temperature must be used for any quantitative prediction.
- In this example, raking and preheating dominate the layer time (about 52 of 56 s), which shows why the melt rate alone overestimates effective throughput.

#### Build Time and Throughput

$$T_{build}\approx N_L\left(t_{rake}+t_{preheat}+\frac{A_{layer}}{h\,v}\right)+T_{cool},\qquad N_L=\frac{H}{t}$$

with number of layers $N_L$, rake time $t_{rake}$, preheat time $t_{preheat}$, layer melt area $A_{layer}$, line offset $h$, melt scan speed $v$, and cool-down time $T_{cool}$. Because rake and preheat times are largely independent of the cross-section area, filling the build volume in XY is the main route to higher productivity. Taller builds increase $N_L$ linearly. Packing multiple parts in a build amortizes the fixed per-layer overhead.

---

### Process Window Development

A standard development sequence parallels PBF-LB/M, with EB-specific elements:

1. **Preheat characterization:** find the beam current and scan speed that reach the target bed temperature without smoke.
2. **Single lines and melt pads:** map melt pool width, depth, and continuity versus current, speed, and focus offset.
3. **Cubes and thin walls:** assess density by Archimedes, metallography, or micro-CT.
4. **Contour and down-skin tuning:** adjust energy, number of contours, and offsets to control swelling and roughness.
5. **Chemistry check:** measure Al (or other volatile elements) and interstitial contents versus parameters.
6. **Mechanical coupons:** tensile and fatigue samples in multiple orientations and heights, recognizing position-dependent microstructure.
7. **Reproducibility across the build:** positions near the edge, center, and different heights.
8. **Qualification:** per the applicable standard and customer requirements.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>Beam Current-Speed Process Map (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Beam Current-Speed Process Map (svg_diagram)</text>
<polygon points="80,50 560,50 560,80 80,257" fill="#ff922b" fill-opacity="0.30" stroke="none" />
<polygon points="80,257 560,80 560,150 80,306" fill="#51cf66" fill-opacity="0.35" stroke="none" />
<polygon points="80,306 560,150 560,320 80,320" fill="#fa5252" fill-opacity="0.25" stroke="none" />
<line x1="80" y1="257" x2="560" y2="80" stroke="#868e96" stroke-width="1.5" />
<line x1="80" y1="306" x2="560" y2="150" stroke="#868e96" stroke-width="1.5" />
<line x1="80" y1="50" x2="80" y2="320" stroke="#868e96" stroke-width="2" />
<line x1="80" y1="320" x2="580" y2="320" stroke="#868e96" stroke-width="2" />

<text x="130" y="110" font-size="13" fill="currentColor">Swelling / evaporation / overheating</text>

<text x="330" y="196" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Process window</text>

<text x="350" y="292" text-anchor="middle" font-size="13" fill="currentColor">Lack of fusion / unmelted powder</text>

<text x="330" y="352" text-anchor="middle" font-size="13" fill="currentColor">Melt scan speed v (low to high)</text>

<text x="30" y="185" text-anchor="middle" font-size="13" fill="currentColor" transform="rotate(-90 30 185)">Beam current / power (low to high)</text>

<text x="320" y="380" text-anchor="middle" font-size="11" fill="currentColor">Qualitative map; boundaries depend on alloy, focus offset, line offset, layer thickness, and bed temperature</text>

</svg>

---

### In-Situ Monitoring

| Technique | What it measures | Typical use |
| --- | --- | --- |
| Near-infrared (NIR) or IR camera | Layer thermal map and hot spots | Detect overheating, porosity-related signatures |
| Optical layer imaging | Powder bed and melted layer images | Raking defects, swelling, missing powder |
| Electron optical imaging (ELO) | Backscattered electron signal during scanning | Surface topography, layer height and defect detection on equipped machines |
| Beam current and voltage logging | Delivered beam parameters | Stability and drift detection |
| Vacuum and pressure sensors | Chamber and column pressure | Leak detection, helium control |
| Thermocouples (plate and chamber) | Plate and wall temperature | Bed temperature control, cooling control |
| Emission and X-ray signals | Process emissions | Research; X-ray emission can indicate beam position and interaction |

Monitoring data support flagging suspect layers and parts and building statistical process control, and correlation with defects must be validated against CT or destructive testing for each machine and alloy.

---

### Post-Processing Chain

| Step | Purpose | Typical notes |
| --- | --- | --- |
| Controlled cool-down | Avoid oxidation and distortion | Helium cooling for several hours; vent only below the safe temperature |
| Powder recovery (PRS blasting) | Remove sintered cake | Blasting with recycled powder; internal cavities may need extra access or manual work |
| Plate and support removal | Separate parts | Wire EDM, band saw, or machining |
| Stress relief | Typically unnecessary | Hot bed produces low stress; may be applied for tight tolerances |
| Hot isostatic pressing (HIP) | Close internal pores | Ti-6Al-4V commonly near 900-920 °C at about 100 MPa for hours [Unverified; follow applicable specification] |
| Heat treatment | Tune microstructure | Alloy-specific, per standards such as ASTM F3301 |
| Machining and chemical milling | Achieve tolerances and remove surface-adhered particles | Critical for fatigue-loaded and sealing surfaces |
| Surface finishing | Reduce roughness | Blasting, tumbling, abrasive flow, electropolishing or chemical polishing |
| Non-destructive testing | Verify integrity | CT, ultrasonic, dye penetrant, dimensional metrology |

---

### Safety Considerations

- **Ionizing radiation (X-rays):** When electrons strike metal, **bremsstrahlung X-rays** are emitted. The machine shielding (lead-lined or steel chamber, interlocked doors) keeps emissions at safe levels in normal operation. Maintenance, shielding modifications, and interlock bypass must be controlled and the machine surveyed per local radiation protection regulations. The accelerating voltage of about 60 kV puts the X-ray energy at tens of keV.
- **High voltage:** The electron gun operates at tens of kilovolts. Only trained personnel should open electrical enclosures, and lockout procedures must be followed.
- **Combustible metal dust:** Titanium, aluminum, and other fine metal powders can form explosible clouds and burn at very high temperatures. Powder handling requires grounding and bonding, inert or controlled handling, spark-free tools, and combustible-metal (Class D) extinguishing agents. The PRS and sieving stations are high-risk locations.
- **Pyrophoric fines and filters:** Vacuum pump filters and chamber residue can contain reactive fine particulate that requires controlled passivation and approved disposal.
- **Vacuum and pressure hazards:** Implosion risk for viewports and chamber components, and gas bleed or venting hazards.
- **Helium handling:** Pressurized cylinders and asphyxiation risk in enclosed spaces (helium displaces oxygen; oxygen monitoring is advised in confined areas).
- **Hot parts and powder:** The build and powder cake remain hot long after the build ends, so cool-down times must be respected.
- **Health:** Respiratory protection, gloves, and exposure monitoring for metal powders (nickel, cobalt, chromium-containing alloys).

References include ISO/ASTM 52931 (environmental, health, and safety general principles), NFPA 484/NFPA 660 where adopted for combustible metals, and local radiation protection regulations. Verify current editions.

---

### Comparison and Selection Guidance

| Criterion | Favors PBF-EB/M | Favors PBF-LB/M |
| --- | --- | --- |
| Residual stress and distortion | Low stress, fewer supports | High stress, needs supports and stress relief |
| Crack-sensitive alloys (γ-TiAl, some Ni alloys, tool steels) | Hot bed prevents cracking | Often cracks |
| Reactive materials (Ti, Zr, Nb, Ta) | Vacuum protection, low contamination | Needs high-purity argon |
| Surface finish and resolution | Coarser | Finer |
| Small features and thin walls | Limited | Better |
| Powder size and cost | Coarser, sometimes cheaper | Finer, tighter specification |
| Materials range | Limited (conductive metals; ferromagnetic material can be difficult because magnetic fields perturb the beam) | Broad |
| Orthopedic porous structures | Strong track record | Also used |
| Machine and operating cost | Vacuum and X-ray shielding complexity | More widespread ecosystem |

Ferromagnetic materials can interact with the beam steering magnetic fields, and processing of strongly magnetic alloys needs special attention [Inference; behavior depends on material and machine].

---

### Standards and Specifications

| Area | Examples (verify current editions) |
| --- | --- |
| Terminology and design | ISO/ASTM 52900 (terminology), ISO/ASTM 52910 (design guidance), ISO/ASTM 52920 (qualification principles) |
| Process practice | ISO/ASTM 52904 (process practice for critical applications) |
| Feedstock | ISO/ASTM 52907 (metal powder characterization), ASTM F3049 (powder characterization guide) |
| Material specifications | ASTM F2924 and ASTM F3001 (Ti-6Al-4V and Ti-6Al-4V ELI by PBF), ASTM F3055 (Inconel 718), ASTM F75-related CoCr documentation |
| Post-processing | ASTM F3301 (thermal post-processing of PBF metal parts) |
| Testing | ASTM F3122 (mechanical property evaluation guide), ASTM E8/E8M (tension), ASTM E466 (fatigue) |
| Safety | ISO/ASTM 52931 and local radiation protection regulations |

---

### Common Pitfalls

- Treating PBF-EB/M parameters as interchangeable with PBF-LB/M. Preheating, focus offset, and bed temperature create a different process window.
- Ignoring preheat overhead when estimating productivity and cost.
- Insufficient preheating or dirty powder, which provokes smoke events.
- Neglecting Al evaporation in Ti-6Al-4V or γ-TiAl, leading to out-of-specification chemistry.
- Reusing titanium powder without tracking oxygen, nitrogen, and hydrogen.
- Designing internal channels or fine lattices with no plan for removing sintered powder.
- Overheating down-skin areas and thin sections, causing swelling.
- Assuming as-built surfaces are acceptable for fatigue-critical features.
- Venting or opening the chamber while titanium is still hot.
- Overlooking X-ray shielding, interlock integrity, and radiation survey requirements.
- Using a single energy density value to define a parameter set.

---

**Conclusion**

Electron Beam Powder Bed Fusion builds metal parts in high vacuum by sintering and then melting powder layers with a magnetically steered electron beam while the entire build is held at elevated temperature. The hot bed, vacuum, and volumetric energy deposition lower residual stress, protect reactive metals, and enable crack-sensitive alloys such as γ-TiAl, while the larger powder, thicker layers, and large beam spot produce rougher surfaces and coarser features than laser PBF. Successful processing depends on preheating to avoid smoke, controlling energy input to manage swelling and evaporation of volatile alloying elements, managing the sintered cake, and applying appropriate post-processing and safety measures including X-ray shielding and combustible-metal controls. All numerical values in this reference are representative and must be confirmed through machine- and material-specific qualification.

**Related Topics**

- Laser powder bed fusion principles and comparison of process windows
- Metal powder feedstock production and characterization
- Melt pool modeling for electron beam processes (thermal-fluid and Monte Carlo electron scattering)
- Microstructure and texture control in PBF-EB/M
- Titanium aluminide processing and alloy compensation
- Vacuum technology and electron optics for additive manufacturing
- Powder recovery, reuse strategies, and chemistry monitoring
- Porous and lattice structures for orthopedic implants
- Heat treatment and HIP of electron beam built parts
- Radiation safety and combustible-metal safety in AM facilities
- Qualification and certification of PBF-EB/M components