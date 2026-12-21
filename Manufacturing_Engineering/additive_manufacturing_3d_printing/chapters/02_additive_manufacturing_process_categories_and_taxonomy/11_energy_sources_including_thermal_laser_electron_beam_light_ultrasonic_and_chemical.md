## Energy Sources Including Thermal, Laser, Electron Beam, Light, Ultrasonic and Chemical


### Overview and Scope

An **energy source** in additive manufacturing (AM) is the means by which energy is delivered to feedstock so that it consolidates. Consolidation can be melting and solidification, sintering, photopolymerization, solid-state bonding, reactive binding, or drying and gelation. The energy source largely determines achievable resolution, build rate, feedstock compatibility, residual stress, and safety requirements.

ISO/ASTM 52900 defines seven AM process categories:

- **Material extrusion (MEX):** material is dispensed through a nozzle or orifice.
- **Vat photopolymerization (VPP):** liquid photopolymer in a vat is cured by light.
- **Powder bed fusion (PBF):** thermal energy fuses selected regions of a powder bed.
- **Material jetting (MJ):** droplets of feedstock are selectively deposited.
- **Binder jetting (BJ):** a liquid bonding agent selectively joins powder.
- **Directed energy deposition (DED):** focused thermal energy fuses material as it is deposited.
- **Sheet lamination (SL):** sheets of material are bonded to form a part.

The standard organizes AM by process category. The energy source is a separate descriptor that appears in process names (for example "laser powder bed fusion") and in machine specifications. A complete description of an AM route normally combines process category, feedstock form, and energy source.

### Energy Source as a Classification Axis

Energy sources can be described along three sub-axes.

| Sub-axis | Options | Examples |
| --- | --- | --- |
| Energy carrier | Photons, electrons, conducted or radiated heat, mechanical vibration, chemical reaction enthalpy | Laser, electron beam, heated nozzle, sonotrode, binder cure |
| Delivery geometry | Point (scanned), line, area (projected), volumetric, bulk | Laser spot, print-head lamp, DLP mask, tomographic projection, furnace |
| Consolidation mechanism | Melting, sintering, photopolymerization, solid-state bonding, reactive curing, drying or gelation | Fusing of powder, curing of resin, foil bonding, cement hydration |

The six source families in this topic map onto these sub-axes as follows.

- **Thermal:** heat delivered by conduction, convection, or thermal radiation, including electric arcs and plasmas as electrical-thermal sources.
- **Laser:** coherent photons, scanned as a point or line, absorbed at the material surface or within the volume.
- **Electron beam:** accelerated electrons, magnetically focused and deflected, in vacuum.
- **Light:** in this topic, mainly incoherent or patterned UV and visible exposure (LED, lamp, projector) acting photochemically. A UV laser in stereolithography is a laser by source type and a light-driven process by mechanism.
- **Ultrasonic:** high-frequency mechanical vibration converted to interfacial friction and plastic work.
- **Chemical:** energy released by or controlled through chemical reaction (binder curing, hydration, crosslinking), rather than delivered by an external beam.

### Process Category to Energy Source Map

| Process category | Typical energy sources | Typical feedstock | Consolidation mechanism |
| --- | --- | --- | --- |
| Material extrusion | Heated nozzle (thermal conduction); drying, UV, or chemical cure for pastes and cement | Filament, pellet, paste | Melt and cool; gelation; reaction |
| Vat photopolymerization | UV or visible light (scanned laser, DLP, LCD); femtosecond laser (two-photon); projected volumetric light | Resin, ceramic slurry | Photopolymerization |
| Powder bed fusion | Laser (CO2 for polymers, fiber for metals); electron beam; infrared lamps with absorbing agent | Powder | Melting or sintering |
| Material jetting | UV light after jetting; thermal (hot-melt wax); evaporation and sintering for nanoparticle inks | Ink | Curing, solidification, drying |
| Binder jetting | Chemical binder reaction; oven cure; furnace sintering afterward | Powder plus liquid binder | Adhesive bonding, then sintering in metal and ceramic routes |
| Directed energy deposition | Laser, electron beam, electric arc, plasma arc | Powder, wire | Melting |
| Sheet lamination | Ultrasonic vibration; heat and pressure; adhesive activation | Metal foil, paper, film | Solid-state or adhesive bonding |

Post-process energy inputs belong to the route but sit outside the forming step. Examples are furnace debinding and sintering, stress relief, and hot isostatic pressing. Cold spray (kinetic energy of particles) is a further solid-state deposition mechanism that does not fit the six families cleanly.

### Indicative Power Density by Source

The figure below shows order-of-magnitude intensity ranges at the work surface for radiative and arc sources. Vibrational and chemical sources are not shown because power density is not a meaningful descriptor for them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 424" width="800" height="424" role="img" aria-labelledby="pd-title">
<title id="pd-title">Indicative power density by energy source (svg_diagram)</title>
<rect x="0" y="0" width="800" height="424" fill="#ffffff" />
<text x="400" y="26" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#222222">Indicative power density by energy source (svg_diagram)</text>
<text x="400" y="46" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#555555">Order-of-magnitude ranges from typical power and spot size</text>

<g stroke="#dddddd" stroke-width="1">
<line x1="230" y1="58" x2="230" y2="352" />
<line x1="283" y1="58" x2="283" y2="352" />
<line x1="336" y1="58" x2="336" y2="352" />
<line x1="389" y1="58" x2="389" y2="352" />
<line x1="442" y1="58" x2="442" y2="352" />
<line x1="495" y1="58" x2="495" y2="352" />
<line x1="548" y1="58" x2="548" y2="352" />
<line x1="601" y1="58" x2="601" y2="352" />
<line x1="654" y1="58" x2="654" y2="352" />
<line x1="707" y1="58" x2="707" y2="352" />
<line x1="760" y1="58" x2="760" y2="352" />
</g>

<rect x="230" y="66" width="106" height="24" fill="#9467bd" stroke="#333333" />
<rect x="495" y="108" width="106" height="24" fill="#9467bd" stroke="#333333" />
<rect x="548" y="150" width="106" height="24" fill="#ff7f0e" stroke="#333333" />
<rect x="601" y="192" width="53" height="24" fill="#d62728" stroke="#333333" />
<rect x="601" y="234" width="53" height="24" fill="#d62728" stroke="#333333" />
<rect x="654" y="276" width="53" height="24" fill="#1f77b4" stroke="#333333" />
<rect x="707" y="318" width="53" height="24" fill="#d62728" stroke="#333333" />

<g font-family="sans-serif" font-size="12" fill="#222222">
<text x="20" y="83">Projected UV light (DLP/LCD)</text>
<text x="20" y="125">Scanned UV laser spot (SLA)</text>
<text x="20" y="167">Electric arc (WAAM)</text>
<text x="20" y="209">CO2 laser (polymer PBF)</text>
<text x="20" y="251">Laser beam (DED)</text>
<text x="20" y="293">Electron beam (EB-PBF)</text>
<text x="20" y="335">Fiber laser (metal laser PBF)</text>
</g>

<line x1="230" y1="352" x2="760" y2="352" stroke="#333333" stroke-width="2" />
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="#333333">
<text x="230" y="370">1e-3</text>
<text x="283" y="370">1e-2</text>
<text x="336" y="370">1e-1</text>
<text x="389" y="370">1e0</text>
<text x="442" y="370">1e1</text>
<text x="495" y="370">1e2</text>
<text x="548" y="370">1e3</text>
<text x="601" y="370">1e4</text>
<text x="654" y="370">1e5</text>
<text x="707" y="370">1e6</text>
<text x="760" y="370">1e7</text>
</g>
<text x="495" y="394" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">Power density at the work surface, W/cm2 (log scale)</text>
<text x="495" y="414" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#666666">Indicative only. Actual values depend on power, spot size, and machine design.</text>
</svg>

### Thermal Energy

**Thermal energy** here means heat delivered to feedstock by conduction, convection, or thermal radiation from a heated element, lamp, arc, or furnace.

#### Conduction: Heated Nozzles, Beds, and Chambers

In material extrusion, a resistive heater block warms a liquefier, and heat conducts from the wall into the filament or pellet stream. The power needed to bring a thermoplastic stream to extrusion temperature is:

$$P_{req}=\dot{m}\left[c_p\left(T_p-T_0\right)+\Delta H_m\right]$$

where $\dot{m}$ is mass flow, $c_p$ is specific heat, $T_p$ is the process temperature, $T_0$ is the entry temperature, and $\Delta H_m$ is the melting enthalpy (zero for amorphous polymers that soften rather than melt). Installed heater power is usually far above $P_{req}$ because of losses to the environment and the cooled feed zone.

The limiting factor in filament extrusion is usually heat penetration into the filament core, not heater power. For a cylinder of radius $r$ with constant wall temperature $T_w$, the first-term solution of transient conduction gives the centerline temperature when the Fourier number is above about 0.2:

$$\frac{T_w-T_c}{T_w-T_0}\approx 1.602\,e^{-5.783\,Fo},\qquad Fo=\frac{\alpha t}{r^2}$$

where $\alpha$ is thermal diffusivity and $t$ is residence time in the heated zone. This model assumes constant properties, no contact resistance, and neglects melting enthalpy, so it is an estimate only.

Heated build plates and chambers supply bulk thermal energy to reduce thermal gradients, improve interlayer adhesion, and control crystallization. Polymer powder bed fusion holds the bed just below the melting or crystallization onset so that the laser only has to supply the final temperature increment. Metal PBF plates are typically heated from ambient to a few hundred °C, and electron beam PBF uses much higher powder bed temperatures (see Electron Beam).

**Example**

```python
import math

# Illustrative PLA-like filament and hotend (assumptions)
d_f = 1.75             # filament diameter, mm
Q = 10.0               # volumetric flow, mm^3/s
L = 20.0               # heated liquefier length, mm
rho = 1.24             # g/cm^3
cp = 1.8               # J/(g K)
k = 0.13               # W/(m K)
T0, Tw = 25.0, 200.0   # entry and heated wall temperature, deg C
P_heater = 40.0        # installed heater power, W

A_f = math.pi * d_f**2 / 4                        # mm^2
v_f = Q / A_f                                     # mm/s
t_res = L / v_f                                   # s
alpha = k / (rho * 1000 * cp * 1000) * 1e6        # mm^2/s
r = d_f / 2
Fo = alpha * t_res / r**2
theta_c = 1.602 * math.exp(-5.783 * Fo)
T_c = Tw - theta_c * (Tw - T0)
P_heat = (Q / 1000) * rho * cp * (Tw - T0)        # W, sensible heat only
util = P_heat / P_heater * 100

print(f"Filament feed speed : {v_f:.2f} mm/s")
print(f"Residence time      : {t_res:.2f} s")
print(f"Thermal diffusivity : {alpha:.4f} mm^2/s")
print(f"Fourier number      : {Fo:.3f}")
print(f"Filament core temp. : {T_c:.1f} C")
print(f"Sensible heat power : {P_heat:.2f} W")
print(f"Heater utilisation  : {util:.1f} %")
```

**Output**

```text
Filament feed speed : 4.16 mm/s
Residence time      : 4.81 s
Thermal diffusivity : 0.0582 mm^2/s
Fourier number      : 0.366
Filament core temp. : 166.2 C
Sensible heat power : 3.91 W
Heater utilisation  : 9.8 %
```

The sensible heat demand is small compared with the installed heater power. The core of the filament still exits the heated zone noticeably cooler than the wall, which explains why volumetric flow limits exist in filament hotends. Halving the residence time (doubling the flow) lowers the predicted core temperature to roughly 100 °C, although that result sits near the validity limit of the first-term approximation. Real hotend behavior varies with design, material, and shear heating.

#### Radiation: Infrared Lamps and Absorbers

Some polymer powder processes replace the scanning laser with a lamp or lamp carriage that floods an area with infrared radiation. Selectivity comes from a printed **absorber (fusing agent)**, for example a carbon-black-containing liquid that raises local absorptance, while a **detailing agent** cools or inhibits fusion at edges. High-speed sintering and multi jet fusion are commercial examples. Area-wise lamp delivery gives high throughput because the energy source does not need to scan the part, but the thermal resolution is limited by agent placement and heat diffusion.

Infrared radiant heating is also used in material extrusion chambers, for preheating wire or substrates in DED, and for drying printed inks.

#### Electric Arc and Plasma

In arc-based DED (wire arc additive manufacturing, WAAM, and plasma arc variants), an electric arc between an electrode and the workpiece is the heat source, and wire is the feedstock. The heat input per unit length is:

$$HI=\frac{\eta_a U I}{v}$$

where $\eta_a$ is arc efficiency (commonly in the range of about 0.6 to 0.9, depending on the arc process), $U$ is arc voltage, $I$ is current, and $v$ is travel speed. Arc sources deliver lower power density than lasers or electron beams (see the figure above), giving wide beads, high deposition rates, and rough as-built surfaces. Controlled short-circuit and pulsed transfer modes are used to reduce heat input per unit of deposited metal. Interpass temperature control is used to manage heat accumulation, and this has a major effect on microstructure and distortion.

#### Furnaces and Post-Deposition Thermal Steps

Binder jetting, bound-metal extrusion, and ceramic routes produce a "green" part that is strengthened by oven cure, debinding, and sintering. Furnace heating is a bulk thermal source with long interaction times (minutes to many hours) and slow heating rates, so the shrinkage, densification, and distortion behavior of the sintering cycle matters as much as the forming step.

#### Emerging Thermal Delivery

Induction preheating of substrates, resistive (Joule) heating of feed wire, and microwave heating of susceptor-containing materials are used or studied to add energy without a laser or arc. Performance claims vary by system, and industrial adoption is narrower than for the sources above.

### Laser

A **laser** provides a coherent, monochromatic beam that can be focused to a small spot and steered rapidly by galvanometer mirrors (in PBF) or moved by a robot or gantry (in DED). Lasers are the dominant energy source for metal PBF, and they are used in polymer PBF, DED, scanned-light VPP, and many auxiliary operations such as cutting sheet.

#### Laser Types in AM

| Laser | Wavelength | Typical AM use | Notes |
| --- | --- | --- | --- |
| CO2 (gas) | 10.6 µm | Polymer PBF (power typically tens of watts) | Strongly absorbed by polymers; metals reflect strongly |
| Fiber (Yb-doped) | about 1.06–1.08 µm | Metal PBF, laser DED, wire DED | Good beam quality, fiber delivery, high wall-plug efficiency |
| Nd:YAG and disk | about 1.03–1.064 µm | Earlier metal PBF, DED | Largely displaced by fiber lasers in PBF |
| Direct diode | About 0.4–1.0 µm bands, including 450 nm blue | DED, cladding, blue for copper | Compact and efficient, lower beam quality |
| Green (frequency doubled) | About 515–532 nm | Copper and precious metals | Higher absorptance in copper than near-infrared |
| UV (frequency tripled or diode) | 355 nm; 365–405 nm diodes | Stereolithography | Photochemical initiation |
| Ultrafast (femtosecond, picosecond) | Near-infrared, for example 780–1040 nm | Two-photon polymerization, micromachining | Nonlinear absorption, minimal heat-affected zone |

#### Beam Properties

For a Gaussian beam with $1/e^2$ radius $w$ and power $P$, the intensity profile and peak intensity are:

$$I(r)=\frac{2P}{\pi w^{2}}\exp\left(-\frac{2r^{2}}{w^{2}}\right),\qquad I_0=\frac{2P}{\pi w^{2}}$$

Non-Gaussian profiles (top-hat, ring, and adjustable multi-mode beams) are used to reduce thermal gradients, spatter, and keyhole instability, and their effect is process-specific.

#### Absorption and Coupling

The fraction of incident power absorbed, $\eta$, depends on wavelength, material, surface state, temperature, and geometry. Indicative values for a flat, bulk metal at room temperature and near-infrared (about 1 µm) wavelengths:

| Material | Indicative absorptivity near 1 µm |
| --- | --- |
| Copper | About 0.03–0.05 |
| Aluminum | About 0.05–0.10 |
| Steels, nickel alloys, titanium alloys | About 0.3–0.4 |

At 10.6 µm, most metals reflect more than 90 percent of incident power, while polymers absorb strongly. This is why CO2 lasers suit polymer powders and fiber lasers suit metals. Powder beds absorb more than flat solids because of multiple reflections, with reported values spanning roughly 0.3 to 0.8 depending on material, particle size distribution, and bed density. Absorptance rises further once a vapor depression (keyhole) forms.

#### Melting Regimes

- **Lack of fusion:** too little energy, leading to incomplete melting and voids.
- **Conduction mode:** a shallow, stable, roughly semicircular melt pool dominated by surface absorption.
- **Keyhole mode:** a vapor depression traps the beam and increases depth and absorptance. It is commonly associated with power densities above roughly $10^{6}$ W/cm², but the threshold depends on material, speed, and spot size. Keyhole instability produces pores.
- **Balling and spatter:** associated with high speed, high power, or unstable melt pools.

#### Energy Density Descriptors

Three common descriptors are linear, areal, and volumetric energy density:

$$E_l=\frac{P}{v},\qquad E_a=\frac{P}{vh},\qquad E_v=\frac{P}{vht}$$

where $v$ is scan speed, $h$ is hatch spacing, and $t$ is layer thickness. They are convenient for comparing parameter sets, but the same $E_v$ can come from different combinations of $P$ and $v$ that produce very different melt pool shapes and defects. Energy density alone is an incomplete process descriptor.

#### Moving Heat Source Model

The Rosenthal solution for a moving point source on a semi-infinite body gives a quasi-steady temperature field:

$$T(\xi,y,z)-T_0=\frac{\eta P}{2\pi kR}\exp\left(-\frac{v(R+\xi)}{2\alpha}\right),\qquad R=\sqrt{\xi^2+y^2+z^2}$$

where $\xi=x-vt$ is the coordinate in the direction of travel relative to the source, $k$ is thermal conductivity, and $\alpha$ is thermal diffusivity. The model assumes constant properties, a point source, and no latent heat, and it diverges at the source, so it is used qualitatively to explain why melt pools elongate and trail at higher speed.

**Example**

```python
import math

# Illustrative L-PBF parameters (assumptions)
P = 200.0       # laser power, W
v = 1000.0      # scan speed, mm/s
h = 0.10        # hatch spacing, mm
t = 0.03        # layer thickness, mm
eta = 0.35      # effective absorptance
w = 0.0040      # 1/e^2 beam radius, cm (40 um)

# Steel-like properties
rho = 7.9e-3    # g/mm^3
cp = 0.50       # J/(g K)
Lf = 270.0      # J/g
Tm, T0 = 1400.0, 20.0

E_l = P / v
E_a = P / (v * h)
E_v = P / (v * h * t)
Vdot = v * h * t                     # mm^3/s consolidated
mdot = Vdot * rho                    # g/s
q_melt = cp * (Tm - T0) + Lf         # J/g
P_melt = mdot * q_melt               # W
P_abs = eta * P
share = P_melt / P_abs * 100
I0 = 2 * P / (math.pi * w**2)        # W/cm^2

print(f"Linear energy density     : {E_l:.3f} J/mm")
print(f"Areal energy density      : {E_a:.3f} J/mm^2")
print(f"Volumetric energy density : {E_v:.2f} J/mm^3")
print(f"Consolidated volume rate  : {Vdot:.2f} mm^3/s")
print(f"Specific melting energy   : {q_melt:.0f} J/g")
print(f"Power needed to melt      : {P_melt:.2f} W")
print(f"Absorbed power            : {P_abs:.2f} W")
print(f"Melting share of absorbed : {share:.1f} %")
print(f"Peak intensity (Gaussian) : {I0:.3e} W/cm^2")
```

**Output**

```text
Linear energy density     : 0.200 J/mm
Areal energy density      : 2.000 J/mm^2
Volumetric energy density : 66.67 J/mm^3
Consolidated volume rate  : 3.00 mm^3/s
Specific melting energy   : 960 J/g
Power needed to melt      : 22.75 W
Absorbed power            : 70.00 W
Melting share of absorbed : 32.5 %
Peak intensity (Gaussian) : 7.958e+06 W/cm^2
```

Only about a third of the absorbed power is needed to heat and melt the consolidated volume in this idealization. The rest goes into conduction to the substrate, remelting of previous layers, and evaporation losses. The peak intensity is in the keyhole-capable range, which is why parameter selection aims to avoid the unstable keyhole regime. Real values depend on material, powder bed, and process conditions.

### Electron Beam

An **electron beam** is a stream of electrons emitted by a heated cathode (tungsten filament or LaB6), accelerated through a high voltage (commonly tens of kV up to about 150 kV across EB systems, with 60 kV typical in EB-PBF), and focused and deflected by electromagnetic lenses and coils. Electron beams are used in electron beam powder bed fusion (EB-PBF, also called electron beam melting) and in electron beam wire DED.

#### Physical Basis

The beam power is the product of accelerating voltage and beam current:

$$P=UI_b$$

At 60 kV the electrons are mildly relativistic, so speed is computed with the Lorentz factor:

$$\gamma=1+\frac{eU}{m_ec^{2}},\qquad \beta=\sqrt{1-\frac{1}{\gamma^{2}}}$$

Electrons deposit their energy within a shallow volume whose depth scales with accelerating voltage and inversely with density. The empirical Grün range estimate is:

$$R_G\approx\frac{4.57\times10^{-2}\,U_{kV}^{1.75}}{\rho}$$

where $R_G$ is in µm, $U_{kV}$ is the accelerating voltage in kV, and $\rho$ is density in g/cm³. It is an empirical bulk-solid estimate, and a powder bed with lower effective density has a deeper effective range.

#### Characteristics

- **Vacuum environment.** The gun requires high vacuum, and the build chamber is typically held at low pressure with a small helium bleed to reduce charging and cool the part. Vacuum limits oxidation, which suits reactive metals such as titanium alloys and tantalum. Volatile elements (for example aluminum in Ti-6Al-4V) can evaporate, so feedstock chemistry and process parameters account for it.
- **Inertia-free scanning.** Magnetic deflection repositions the beam far faster than mirrors can move, which allows multi-spot and rapid preheat strategies.
- **Coupling.** Energy is deposited by electrons rather than absorbed photons, so coupling is less sensitive to surface reflectivity than with lasers, with some loss to backscattered electrons.
- **Preheating.** The powder bed is typically preheated to several hundred °C (commonly up to about 700 °C for Ti-6Al-4V), which lightly sinters the powder. Sintering suppresses powder "smoke" (charge-driven powder ejection) and reduces residual stress, but it leaves a sintered cake that has to be removed by blasting.
- **Materials.** Electrically conductive materials only, because charge must dissipate through the bed.
- **Resolution.** Larger beam diameters and thicker layers (about 50 to 100 µm is typical) give rougher surfaces and coarser features than laser PBF.
- **X-ray emission.** Electron impact generates X-rays, so chambers require shielding and interlocks.

| Attribute | Electron beam PBF | Laser PBF (metal) |
| --- | --- | --- |
| Environment | High vacuum with helium bleed | Inert gas (argon or nitrogen) |
| Energy coupling | Electron deposition, largely independent of reflectivity | Depends on absorptivity at the laser wavelength |
| Beam steering | Magnetic deflection | Galvanometer mirrors |
| Typical layer thickness | About 50–100 µm | About 20–60 µm |
| Preheat | Several hundred °C, up to about 700 °C for Ti-6Al-4V | Plate heating, typically up to about 200 °C |
| Residual stress | Lower | Higher |
| Surface finish and feature size | Coarser | Finer |
| Materials | Conductive metals | Metals, plus polymers with CO2 lasers |
| Powder state after build | Lightly sintered cake | Loose powder |

**Example**

```python
import math

U = 60e3              # accelerating voltage, V
P = 3000.0            # beam power, W
m_e_c2 = 510.999e3    # electron rest energy, eV
c = 2.99792458e8      # m/s
e = 1.602177e-19      # C
rho = 4.43            # g/cm^3 (Ti-6Al-4V-like)

I_b = P / U
gamma = 1 + U / m_e_c2
beta = math.sqrt(1 - 1 / gamma**2)
v_e = beta * c
n_dot = I_b / e
R_g = 4.57e-2 * (U / 1e3) ** 1.75 / rho

print(f"Beam current      : {I_b*1e3:.1f} mA")
print(f"Lorentz factor    : {gamma:.4f}")
print(f"Speed ratio beta  : {beta:.4f}")
print(f"Electron speed    : {v_e:.3e} m/s")
print(f"Electrons per s   : {n_dot:.3e}")
print(f"Gruen range       : {R_g:.1f} um")
```

**Output**

```text
Beam current      : 50.0 mA
Lorentz factor    : 1.1174
Speed ratio beta  : 0.4462
Electron speed    : 1.338e+08 m/s
Electrons per s   : 3.121e+17
Gruen range       : 13.3 um
```

The electrons travel at about 45 percent of the speed of light and stop within roughly 13 µm of a dense titanium alloy surface, so the energy is deposited in a thin surface layer, comparable to the thickness of a powder particle.

### Light

**Light** as an AM energy source refers mainly to UV and visible radiation from LEDs, lamps, projectors, or lasers that initiates photochemical reactions. The energy is not used to heat the material. Photon energy is used to break bonds in a photoinitiator, which then starts polymerization. Photon energy is:

$$E_{ph}=\frac{hc}{\lambda}$$

#### Light Delivery Methods

| Method | Delivery | Typical wavelength | Characteristics |
| --- | --- | --- | --- |
| Scanned laser (SLA) | Point, galvanometer scanning | 355 nm or 405 nm class | Flexible, high local intensity, slower for large filled areas |
| DLP | Area exposure through a digital micromirror device (DMD) | About 385–405 nm LED | Fast per layer, resolution set by pixel pitch and build area |
| LCD (masked SLA) | Area exposure through a monochrome LCD mask | About 405 nm LED array | Low cost, lower optical transmission, mask lifetime limits |
| Two-photon polymerization | Femtosecond laser focused in volume | Near-infrared | Sub-micrometer voxels, small build volume, slow |
| Volumetric (tomographic) | Patterns projected from many angles into a rotating resin volume | Visible or UV | No layers, needs low-scatter, transparent resin, emerging technology |
| Post-jet UV cure | LED or lamp carriage | UV | Used in material jetting and some extrusion |
| Photonic sintering | Flash lamps or intense pulsed light | Broadband | Sinters nanoparticle inks on temperature-sensitive substrates |

#### Photochemical Fundamentals

- **Beer–Lambert attenuation:** intensity decays with depth as $I(z)=I_0e^{-z/D_p}$, where $D_p$ is the resin penetration depth.
- **Working curve:** cure depth is related to exposure (energy per unit area) by:

$$C_d=D_p\ln\left(\frac{E}{E_c}\right)$$

where $E_c$ is the critical exposure below which the resin does not gel. The layer thickness must be smaller than the cure depth for layers to bond, and the excess is called overcure.

- **Oxygen inhibition:** dissolved oxygen scavenges radicals, and a thin oxygen-rich "dead zone" near an oxygen-permeable window prevents adhesion to the window, which continuous processes exploit.
- **Two-photon absorption:** the absorption rate scales with the square of intensity, $R_{2p}\propto\sigma_2 I^2$, so polymerization occurs only near the focus. This yields a threshold-like response and sub-wavelength features.
- **Resolution limits:** pixel pitch, optical scatter, light bleed, and cure-depth overshoot set XY and Z resolution.

**Example**

```python
import math

h_c = 1239.84198       # eV nm
ev_to_kj_mol = 96.4853

for lam in (355, 365, 405, 1070, 10600):
    E_ev = h_c / lam
    print(f"{lam:7.0f} nm  {E_ev:5.3f} eV  {E_ev*ev_to_kj_mol:6.1f} kJ/mol")

# Working-curve exposure for an illustrative resin (assumptions)
Dp = 100.0    # penetration depth, um
Ec = 8.0      # critical exposure, mJ/cm^2
Cd = 100.0    # target cure depth, um
I = 10.0      # projected irradiance, mW/cm^2

E_req = Ec * math.exp(Cd / Dp)
t = E_req / I
E_ph = (h_c / 405) * 1.602177e-19      # J per 405 nm photon
flux = (I / 1000) / E_ph

print(f"Required exposure     : {E_req:.2f} mJ/cm^2")
print(f"Exposure time         : {t:.2f} s")
print(f"Photon flux at 405 nm : {flux:.3e} photons/(s cm^2)")
```

**Output**

```text
    355 nm  3.493 eV   337.0 kJ/mol
    365 nm  3.397 eV   327.7 kJ/mol
    405 nm  3.061 eV   295.4 kJ/mol
   1070 nm  1.159 eV   111.8 kJ/mol
  10600 nm  0.117 eV    11.3 kJ/mol
Required exposure     : 21.75 mJ/cm^2
Exposure time         : 2.17 s
Photon flux at 405 nm : 2.039e+16 photons/(s cm^2)
```

UV and violet photons carry roughly three electron-volts each, enough to cleave the weak bonds of photoinitiators, while infrared photons carry far less energy and act through heating. The exposure needed for a 100 µm cure depth is small in energy terms, which is why irradiance and uniformity matter more than total energy.

### Ultrasonic

**Ultrasonic energy** is high-frequency mechanical vibration, generated by a piezoelectric transducer, transmitted through a booster to a **sonotrode (horn)**, and applied to the workpiece under a normal force. Ultrasonic additive manufacturing (UAM), a sheet lamination process, is the main AM use.

#### Ultrasonic Additive Manufacturing

A rotating cylindrical sonotrode presses a metal foil onto the previous layer and oscillates it at about 20 kHz (typical), transverse to the travel direction. The mechanism is solid-state bonding:

1. Oscillatory shear at the interface disrupts surface oxides and contaminants.
2. Surface asperities deform plastically, creating intimate metal-to-metal contact.
3. Atomic-scale bonding and some diffusion follow, with the bulk temperature staying at a fraction of the absolute melting temperature (commonly reported as below about half).

Key parameters are vibration amplitude, normal force, travel speed, foil surface roughness, and optional substrate preheat. Because the material is not melted, dissimilar metals (for example aluminum to stainless steel or copper) can be joined without brittle solidification microstructures, and fibers, sensors, and electronics can be embedded between foils. Machines trim each layer or group of layers with an integrated CNC mill, which makes UAM inherently a hybrid process. Bond quality varies with surface preparation and parameters, and linear weld density is the standard quality metric.

The vibration kinematics at the sonotrode face for sinusoidal motion with frequency $f$ and amplitude $A$ are:

$$v_{peak}=2\pi fA,\qquad a_{peak}=\left(2\pi f\right)^{2}A$$

#### Other Ultrasonic Roles

- **Polymer ultrasonic welding** of films or sheets is an ultrasonic bonding mechanism for some sheet lamination variants.
- **Ultrasonic atomization** produces fine powders, which are feedstock rather than forming energy.
- **Ultrasonic cleaning** is used for depowdering and resin washing.
- **Ultrasonic-assisted DED, WAAM, and extrusion** are active research areas, for example for microstructure refinement through cavitation and acoustic streaming, or for viscosity reduction in extrusion. Reported benefits vary widely between studies, and industrial adoption remains limited [Unverified].
- **Acoustophoretic and acoustic-holographic manipulation** of particles and droplets is at the research stage.

**Example**

```python
import math

f = 20e3          # Hz
A = 25e-6         # m, peak amplitude at the sonotrode face (assumption)

omega = 2 * math.pi * f
v_peak = omega * A
a_peak = omega**2 * A

print(f"Peak velocity     : {v_peak:.2f} m/s")
print(f"Peak acceleration : {a_peak:.3e} m/s^2 ({a_peak/9.80665:.0f} g)")
```

**Output**

```text
Peak velocity     : 3.14 m/s
Peak acceleration : 3.948e+05 m/s^2 (40257 g)
```

The interface experiences relative sliding at meters per second with accelerations of tens of thousands of g, which is what disrupts oxide films. The actual relative motion at the bond line depends on coupling between the sonotrode, foil, and substrate.

### Chemical

**Chemical energy** in AM is consolidation driven by chemical reaction instead of an external energy beam. The reaction may be triggered or controlled by heat, light, mixing, or environmental exposure, but the bonding or solidification energy is supplied by reactants.

#### Mechanisms and Examples

| Mechanism | Description | AM context |
| --- | --- | --- |
| Reactive binder cure | A jetted liquid binder wets powder and cures, by room-temperature catalysis, heat, or drying | Binder jetting of sand (furan resin with acid catalyst), phenolic binders, gypsum and water-based binders, polymer binders for metal |
| Hydration | Water reacts with cement or geopolymer precursors, releasing heat and building strength | Extrusion-based construction printing, where accelerators are often added at the nozzle |
| Multi-component thermoset cure | Two-part resins are mixed at the nozzle and cure by reaction | Epoxy, polyurethane, and silicone extrusion |
| Ionic or enzymatic crosslinking | Gelation triggered by ions or enzymes | Alginate with calcium ions, thrombin with fibrinogen, used in bioprinting |
| Frontal polymerization | A brief thermal or light trigger starts an exothermic reaction front that propagates through the resin | Research-stage extrusion of thermosets with low external energy input |
| Solvent or adhesive bonding | Solvent softening or adhesive activation joins layers or smooths surfaces | Sheet lamination adhesives, solvent vapor smoothing |
| Reaction bonding and infiltration | Exothermic or reactive phase formation consolidates a preform | Ceramic and cermet post-processing routes |
| Chemically modulated photocure | Chemistry (oxygen inhibition, dual-cure systems) controls where light-initiated cure occurs | Continuous VPP, dual-cure resins |

The energy released by a reacting resin is the product of reactive group concentration, reaction enthalpy, and conversion. If the heat stays in the material, the adiabatic temperature rise is:

$$\Delta T_{ad}=\frac{c_r\,\Delta H_r\,X}{c_p}$$

where $c_r$ is the concentration of reactive groups (mol/kg), $\Delta H_r$ is the enthalpy per mole reacted, $X$ is fractional conversion, and $c_p$ is the specific heat. This exotherm drives distortion and cracking in thick sections of photopolymers and cement. Cement hydration heat is on the order of several hundred J/g of cement depending on cement type and age, and it sets the open time during which a mix remains printable.

In binder jetting, binder saturation describes how much of the powder pore volume is filled:

$$S=\frac{V_b}{\left(1-\phi\right)V_{bed}}$$

where $V_b$ is the binder volume delivered to a bed volume $V_{bed}$ and $\phi$ is the powder packing fraction. Too little binder gives weak green parts, and too much causes bleeding and loss of dimensional accuracy.

**Example**

```python
# Illustrative acrylate photopolymer resin (assumptions)
c_db = 4.0     # mol of C=C per kg resin
dH = 78.0      # kJ per mol C=C reacted (approximate for acrylates)
cp = 1.8       # kJ/(kg K)

for conv in (0.5, 0.7, 0.9):
    q = c_db * dH * conv
    dT_ad = q / cp
    print(f"Conversion {conv:.0%}: heat {q:6.1f} kJ/kg, adiabatic rise {dT_ad:5.1f} K")
```

**Output**

```text
Conversion 50%: heat  156.0 kJ/kg, adiabatic rise  86.7 K
Conversion 70%: heat  218.4 kJ/kg, adiabatic rise 121.3 K
Conversion 90%: heat  280.8 kJ/kg, adiabatic rise 156.0 K
```

The adiabatic rise is an upper bound. Thin layers lose heat quickly, while large cured volumes, fast processes, and poorly conducting resins can approach it, which is why exotherm management matters for dimensional accuracy and cracking.

### Cross-Source Comparison

| Source | Carrier and delivery | Typical interaction time | Main process categories | Main limitation |
| --- | --- | --- | --- | --- |
| Thermal conduction | Heat from a heated wall or bed | Seconds (extrusion residence), minutes to hours (furnace) | MEX, post-process sintering | Slow heat penetration limits flow rate |
| Thermal radiation (IR) | Area lamp with absorber | Seconds per layer | PBF (polymer) | Resolution set by agent placement and heat diffusion |
| Electric arc | Plasma column, point | Continuous | DED (wire) | Low power density, rough surfaces |
| Laser | Photons, scanned point | Tens to hundreds of µs dwell in PBF | PBF, DED, VPP | Reflectivity mismatch, cost, safety |
| Electron beam | Electrons, scanned point in vacuum | Tens to hundreds of µs dwell | PBF, DED (wire) | Vacuum, conductive materials only, coarser resolution |
| Light (projected) | Photons, area | Seconds per layer | VPP, MJ | Resin-only, cure depth and shrinkage |
| Ultrasonic | Vibration, line contact | Tens of mm/s travel | SL | Metals with suitable ductility, limited geometry |
| Chemical | Reaction, bulk or voxel | Seconds to hours | BJ, MEX (paste, cement), MJ | Rate and exotherm control |

The dwell time for a scanned beam is $\tau_d=d/v$. For an 80 µm spot moving at 1 m/s, $\tau_d$ is 80 µs.

### Energy Coupling and Efficiency

An energy balance for any beam- or arc-based process follows a chain of conversions and losses:

$$P_{wall}\rightarrow P_{source}\rightarrow P_{abs}=\eta P_{source}\rightarrow P_{melt}$$

Losses include source conversion (wall-plug efficiency), optical or electron transport losses, reflection, conduction into the substrate and powder, radiation, convection, evaporation, and spatter. A useful metric is the melting efficiency:

$$\eta_{melt}=\frac{\dot{m}\left[c_p\left(T_m-T_0\right)+L_f\right]}{\eta P}$$

Indicative wall-plug efficiencies (vendor- and generation-dependent):

| Source | Indicative wall-plug efficiency |
| --- | --- |
| Fiber laser | About 30–45 % |
| CO2 laser | About 10–20 % |
| Direct diode laser | Often above 40 % |
| Electron beam generator | Quoted as high, often 70 % or more, depending on system [Unverified] |
| UV LED | About 20–40 %, wavelength-dependent |

Specific energy consumption of PBF machines is often reported in the range of tens to hundreds of MJ per kg of part, dominated by auxiliary systems such as gas handling, chilling, and heating, rather than by the beam itself [Unverified: varies strongly with machine utilization and reporting method].

### Selection Workflow

```mermaid
flowchart TD
    A["Feedstock form and material class"] --> B{"Feedstock form"}
    B -->|"Photocurable liquid"| C{"Resolution target"}
    C -->|"Sub-micron features"| C1["Two-photon absorption, femtosecond laser"]
    C -->|"Fast layer-wise parts"| C2["Projected UV or visible light, DLP or LCD"]
    C -->|"Flexible single-point scanning"| C3["Scanned UV laser"]
    B -->|"Polymer powder"| D{"Fusion approach"}
    D -->|"Direct beam"| D1["CO2 laser"]
    D -->|"Absorber plus lamp"| D2["Infrared radiation with fusing agent"]
    B -->|"Metal powder"| E{"Material and feature needs"}
    E -->|"Fine features, general alloys"| E1["Fiber laser"]
    E -->|"Reactive alloy, high preheat, stress control"| E2["Electron beam in vacuum"]
    E -->|"High reflectivity such as copper"| E3["Green or blue laser"]
    B -->|"Metal wire or powder, large build"| F["Laser, electron beam or electric arc DED"]
    B -->|"Thermoplastic filament or pellet"| G["Heated nozzle, thermal conduction"]
    B -->|"Metal foil"| H["Ultrasonic vibration"]
    B -->|"Powder plus liquid binder, paste, cement"| I["Chemical reaction and curing"]
```

The workflow is a simplification. Final selection also depends on required properties, certification, production volume, post-processing capability, and cost.

### Monitoring and Control

| Source | Common monitoring approach |
| --- | --- |
| Laser | Coaxial photodiodes, melt pool cameras, pyrometers, layer-wise imaging, laser power meters |
| Electron beam | Beam current and focus monitoring, backscattered electron imaging, infrared imaging of the layer |
| Arc | Current and voltage logging, wire feed monitoring, interpass temperature sensing, vision |
| Thermal extrusion | Thermistor or thermocouple feedback, flow and pressure sensing, filament diameter sensors |
| Light | Radiometer irradiance checks, DMD or LCD uniformity mapping, resin temperature control |
| Ultrasonic | Power and amplitude logging, normal force, linear weld density by sectioning or ultrasonic testing |
| Chemical | Rheology and cure monitoring, binder saturation and humidity control, mix ratio verification |

### Safety and Hazards

| Source | Principal hazards | Typical controls |
| --- | --- | --- |
| Laser | Class 4 beam exposure (eye and skin), invisible near-infrared, fume, reflections | Interlocked enclosures, wavelength-rated eyewear where open beam access exists, extraction |
| Electron beam | High voltage, X-ray emission, vacuum system hazards, reactive metal powder | Shielded chambers, interlocks, lockout procedures, powder handling controls |
| Arc and plasma | Arc flash (UV), metal fume, hot surfaces, electrical shock | Screening, fume extraction, protective equipment |
| Thermal | Burns, fumes and particles from heated polymers | Enclosures, ventilation, cooldown procedures |
| Light (UV, blue) | Eye and skin UV exposure, blue-light hazard, resin sensitization | Filtered enclosures, gloves, SDS-guided handling |
| Ultrasonic | High noise (including audible sub-harmonics), pinch points, hot sonotrode contact | Hearing protection, guarding |
| Chemical | Skin sensitizers, acids and catalysts, solvents, exothermic runaway, alkaline cement | SDS-guided handling, ventilation, batch size and temperature control |

Fine metal and polymer powders used with laser, electron beam, and arc processes can also form combustible dust clouds, and reactive metals add ignition hazards. Site hazard assessments and the SDS for each material govern handling.

### Standards and Guidance

Verify current editions before relying on any of these.

- ISO/ASTM 52900: AM general principles and terminology, including the seven process categories.
- ISO/ASTM 52904: metal powder bed fusion process practice for critical applications.
- IEC 60825-1 and ANSI Z136.1: laser product and laser use safety.
- NFPA 652 and NFPA 484: combustible dust and combustible metals.

### Common Misconceptions

- **Energy density fully describes a laser process.** Different power and speed combinations with the same $E_v$ can give different melt pool regimes and defects.
- **More power always increases build rate.** Higher power increases the risk of keyhole instability, spatter, and distortion, and it does not help if the scan strategy or powder recoating is the limit.
- **Any laser can process any metal.** Wavelength-dependent absorptivity matters, and high-reflectivity metals such as copper are a known difficulty for near-infrared lasers.
- **Electron beam PBF is a laser alternative with the same process window.** Vacuum, preheating, charging behavior, and resolution differ, so parameters and outcomes are not interchangeable.
- **Light-based processes are free of thermal effects.** Photopolymerization is exothermic, and exotherm and shrinkage still drive distortion and residual stress.
- **Ultrasonic bonding is a low-temperature weld with no process sensitivity.** Bond quality depends strongly on amplitude, force, speed, and foil surface state.
- **Chemical curing needs no process control.** Reaction rate, exotherm, and mixing or saturation uniformity control strength and accuracy.

**Key Points**

- The energy source delivers the energy that consolidates feedstock, and it sets resolution, rate, feedstock compatibility, residual stress, and safety requirements. It is a descriptor separate from the seven ISO/ASTM 52900 process categories.
- Sources can be compared by carrier, delivery geometry, and consolidation mechanism.
- Thermal sources include heated nozzles, infrared lamps with absorbers, arcs, and furnaces. Conduction into filament is limited by thermal diffusion, not by heater power.
- Lasers dominate metal PBF, with wavelength matched to material: CO2 for polymers and near-infrared fiber lasers for most metals. Green or blue lasers improve coupling in copper.
- Electron beams operate in vacuum with inertia-free magnetic deflection and high preheat, which lowers residual stress but gives coarser features and requires conductive materials.
- Light sources trigger photochemical reactions, and exposure is governed by the working curve linking exposure to cure depth.
- Ultrasonic vibration bonds metal foils in the solid state, enabling dissimilar metal joining and embedded components.
- Chemical sources supply energy through reaction enthalpy. Exotherm, conversion, and binder saturation determine part quality.
- Energy density is a convenient but incomplete parameter, and melting efficiency reveals how much absorbed energy actually melts material.
- Each source has its own safety, monitoring, and control requirements.

**Conclusion**

Energy sources in additive manufacturing span heat, photons, electrons, vibration, and chemical reaction. Each determines how feedstock consolidates and therefore what resolution, build rate, materials, and residual stress a process can deliver. Laser and electron beam sources dominate metal fusion, arcs suit high-rate deposition, light drives photopolymers, ultrasonic vibration supports solid-state foil bonding, and chemical reactions bind powders, pastes, and cements. Source selection should be made together with feedstock and process category, based on material, geometry, scale, quality, safety, and cost requirements.

**Related Topics**

- Laser powder bed fusion process parameters and melt pool regimes
- Laser absorptivity, beam shaping, and multi-laser strategies
- Electron beam melting preheating, vacuum, and powder sintering
- Wire arc additive manufacturing heat input and interpass control
- Infrared-based polymer fusion with fusing and detailing agents
- Photopolymerization kinetics, photoinitiators, and working curve calibration
- Two-photon polymerization and volumetric additive manufacturing
- Ultrasonic additive manufacturing bond mechanisms and process windows
- Binder jetting chemistry, binder saturation, and debinding
- Cementitious printing, hydration kinetics, and accelerators
- Exotherm, shrinkage, and residual stress management
- Process monitoring and closed-loop control by energy source
- Laser, electron beam, and UV safety practice
- Specific energy consumption and sustainability of AM processes