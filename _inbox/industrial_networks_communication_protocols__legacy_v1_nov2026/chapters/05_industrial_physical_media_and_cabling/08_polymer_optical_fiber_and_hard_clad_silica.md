## Polymer Optical Fiber and Hard Clad Silica


**Polymer optical fiber (POF)** is optical fiber whose core is made of transparent plastic, most commonly polymethyl methacrylate (PMMA), clad with a lower-index fluorinated polymer. **Hard clad silica (HCS)** is a fiber with a fused-silica core and a thin, hard polymer cladding. HCS is a trademark of OFS, and the generic term is **polymer clad silica (PCS)**. Industry usage also says **PCF (polymer cladding fiber)** for the same 200/230 µm construction. This reference uses HCS/PCF interchangeably.

Both are **large-core, high-numerical-aperture, multimode** fibers. Their cores are 200 µm to 1 mm, against 50 µm for glass multimode and about 9 µm for single-mode. That geometry trades reach and bandwidth for easy termination, tolerance to misalignment and dirt, and mechanical ruggedness. These traits suit short machine-level and cell-level industrial links, sensor light guides, and legacy optical fieldbus segments.

### Why Large-Core Fibers Are Used in Industrial Networks

| Characteristic | Industrial Benefit |
| --- | --- |
| Dielectric medium | Immunity to EMI/RFI from drives, welders, and switchgear, and galvanic isolation between cabinets |
| Large core (200 µm to 1 mm) | Loose alignment tolerance, so low-precision connectors and cut-and-crimp assembly work |
| Visible-wavelength operation (POF, 650 nm red) | Simple fault finding, since light leaks visibly at breaks and sharp bends |
| Simple field termination | Terminating a link takes minutes with a cutter and crimp tool, and no fusion splicer or polishing is needed for POF |
| Flexible, tough fiber | Routing in tight cabinets and tolerance of repeated handling |
| Low-cost optics | Red LEDs and plastic connectors are inexpensive |

The limitations are higher attenuation, lower bandwidth, shorter reach, restricted temperature range (especially for PMMA), flammability of the polymer, and a smaller range of standard transceiver and switch options than glass fiber has.

### Construction and Materials

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img">
<title>Large-Core Fiber Cross-Sections to Scale (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Large-Core Fiber Cross-Sections to Scale (svg_diagram)</text>
<circle cx="150" cy="200" r="3.1" fill="#bfe0f5" stroke="#4a90c2" stroke-width="0.5" />
<circle cx="150" cy="200" r="31.25" fill="none" stroke="#8a9099" stroke-width="1" />
<circle cx="150" cy="200" r="1.5" fill="#bfe0f5" stroke="#4a90c2" stroke-width="0.5" />
<circle cx="450" cy="200" r="57.5" fill="#fcf3cf" stroke="#b9a23a" stroke-width="1.5" />
<circle cx="450" cy="200" r="50" fill="#e8f1f8" stroke="#4a90c2" stroke-width="1.5" />
<circle cx="750" cy="200" r="125" fill="#e0e0e0" stroke="#7f7f7f" stroke-width="1.5" />
<circle cx="750" cy="200" r="122.5" fill="#f5b041" fill-opacity="0.5" stroke="#b9a23a" stroke-width="1" />
<circle cx="750" cy="200" r="122.5" fill="#fff3d6" stroke="#c98a3a" stroke-width="1" />
<circle cx="750" cy="200" r="122.5" fill="#fdebd0" stroke="#c98a3a" stroke-width="1" opacity="0" />
<circle cx="750" cy="200" r="122.5" fill="#fdebd0" stroke="none" opacity="0" />
<circle cx="750" cy="200" r="122.5" fill="#fff3d6" stroke="#c98a3a" stroke-width="1" />
<circle cx="750" cy="200" r="122.5" fill="none" stroke="#c98a3a" stroke-width="1" />
<circle cx="750" cy="200" r="122.5" fill="#f9e0b3" stroke="#c98a3a" stroke-width="1" />
<circle cx="750" cy="200" r="122.5" fill="#fff3d6" stroke="#c98a3a" stroke-width="1" />
<circle cx="750" cy="200" r="122.5" fill="#fff3d6" stroke="#c98a3a" stroke-width="1" />
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="150" y="130" font-weight="bold">Glass MM 50/125 µm</text>
<text x="150" y="272">Core 50 µm, cladding 125 µm</text>
<text x="150" y="290">(drawn at 1 px = 2 µm)</text>
<text x="450" y="115" font-weight="bold">PCF / HCS 200/230 µm</text>
<text x="450" y="290">Silica core 200 µm</text>
<text x="450" y="308">Hard polymer cladding 230 µm</text>
<text x="750" y="48" font-weight="bold">SI-POF 980/1000 µm</text>
<text x="750" y="200">PMMA core 980 µm</text>
<text x="750" y="218">fluoropolymer cladding 1000 µm</text>
<text x="750" y="340">(not to the same scale as the left</text>
<text x="750" y="358">and center fibers for legibility)</text>
<text x="450" y="382">Typical NA: glass MM 0.20, PCF/HCS about 0.37, SI-POF about 0.50</text>
</g>
</svg>

#### Polymer Optical Fiber

| Layer | Typical Material | Function |
| --- | --- | --- |
| Core | PMMA, refractive index about 1.49 (perfluorinated polymers such as CYTOP are used in low-loss types, index about 1.34) | Guides the light |
| Cladding | Fluorinated polymer, index about 1.40, only about 10 µm thick on a 1 mm fiber | Lower index, confines light by total internal reflection |
| Jacket (simplex) | PE, PVC, or PA (for example 2.2 mm OD) | Mechanical and environmental protection |
| Cable constructions | Duplex zipcord, PUR or LSZH jacketed, armored, drag-chain, and hybrid copper/POF | Industrial environments |

#### Hard Clad Silica / PCF

| Layer | Typical Material | Function |
| --- | --- | --- |
| Core | Fused silica, 200 µm | Guides the light at low attenuation |
| Cladding | Hard fluorinated polymer, about 230 µm OD | Lower index; because it adheres firmly to the glass, connectors can grip it directly |
| Buffer / coating | Tefzel (ETFE), nylon, or acrylate to about 500 or 600 µm | Protection and strength |
| Cable | Tight-buffered or loose-tube with aramid strength member | Industrial installations |

**Key Points**

- Soft-clad silica fibers, whose cladding can slide or compress, are not suitable for crimped connectors. The hard cladding of HCS/PCF is what allows crimp-style termination.
- Fibers share the same optical principle as glass fiber (total internal reflection), with an index step much larger than in telecom fiber, hence high NA.
- Both POF and PCF behave as **step-index multimode** fibers, so modal dispersion limits bandwidth.

### Optical Principles of Large-Core Step-Index Fiber

**Numerical aperture (NA)** and the acceptance half-angle in air follow:

$$NA = \sqrt{n_1^2 - n_2^2}, \qquad \theta_a = \arcsin(NA)$$

For a PMMA core ($n_1 = 1.492$) and fluoropolymer cladding ($n_2 = 1.402$), $NA \approx 0.51$ and $\theta_a \approx 30.7°$, so the fiber captures light over a wide cone. Commercial SI-POF is specified at NA 0.50 for standard types and NA 0.30 for the low-NA types discussed below.

**Modal delay spread** for a step-index fiber, taking the longest to shortest ray path:

$$\frac{\Delta\tau}{L} = \frac{n_1}{c}\left(\frac{n_1}{n_2} - 1\right) \approx \frac{n_1\Delta}{c}, \qquad \Delta = \frac{n_1 - n_2}{n_1}$$

For the indices above, the worst-case spread is about 0.32 ns/m. Real POF and PCF perform better than this ray-optics bound because of **mode coupling** (scattering that mixes modes along the length) and **differential mode attenuation** (high-order modes lose more power). Measured bandwidth is therefore specified empirically, not derived from this bound.

**Bandwidth-length behavior:** a fiber's bandwidth is conventionally scaled with length. For POF it decreases roughly in proportion to $1/L$ at short lengths and falls faster beyond a coupling length. Indicative figures are about 40 MHz over 100 m for 1 mm SI-POF and tens of MHz·km for HCS/PCF [Unverified, vendor datasheets and the standard govern].

**Low-NA variants:** reducing the NA (for example to 0.30) cuts the angular spread, so modal delay and bandwidth improve markedly. Gigabit POF work relies on these fibers, at the cost of tighter bend sensitivity and coupling requirements.

### Types of Polymer Optical Fiber

| Type | Core / Total OD | Profile | Typical Wavelength | Typical Attenuation | Typical Use |
| --- | --- | --- | --- | --- | --- |
| SI-POF, PMMA (standard NA 0.50) | 980 / 1000 µm | Step-index | 650 nm (also 520 and 570 nm windows) | About 130–200 dB/km at 650 nm | Industrial fieldbus, sensors, Fast Ethernet to 50 m |
| SI-POF, low-NA (about 0.30) | 980 / 1000 µm | Step-index | 650 nm | Similar to standard, about 160–200 dB/km | Gigabit POF (IEEE 802.3bv) |
| Multi-core (MC) POF | 19 to 37 cores within about 1 mm | Step-index per core | 650 nm | Higher than SI-POF, about 200+ dB/km | Tight bends, flexible cords |
| GI-POF, PMMA | About 500 µm core (varies) | Graded-index | 650–850 nm | About 150–200 dB/km at 650 nm [Unverified] | Medium bandwidth research and niche products |
| PF-GI-POF (perfluorinated, CYTOP-type) | Roughly 50–120 µm core, about 490–750 µm OD | Graded-index | 850–1300 nm | About 10–50 dB/km [Unverified] | 1–10 Gb/s over 100 m, building and data-center research |

All attenuation and size figures above are representative. Product datasheets govern.

#### PMMA Attenuation Windows

PMMA absorbs light because of molecular vibration overtones of the carbon–hydrogen bond. This produces a spectrum with several low-loss windows in the visible range and rapidly rising loss in the near-infrared. Representative PMMA SI-POF windows are:

| Window | Color | Typical Attenuation | Notes |
| --- | --- | --- | --- |
| About 520 nm | Green | About 80–100 dB/km | Lowest-loss window, used in gigabit research and some products |
| About 570 nm | Yellow | About 80–110 dB/km | Used in some specialty links |
| About 650 nm | Red | About 130–200 dB/km | The industrial default, with inexpensive LEDs and VCSELs, and a visible beam |

Since PMMA has no practical low-loss window beyond about 700 nm, 850 nm LEDs cannot be used on PMMA POF over useful lengths. Perfluorinated polymers shift the C–H absorption out of the way, which opens low-loss windows at 850 and 1300 nm.

```mermaid
flowchart TD
    A["Large-core optical fibers"] --> B["Polymer optical fiber (POF)"]
    A --> C["Hard clad silica (HCS / PCF)"]
    B --> B1["PMMA SI-POF, 980/1000 um, 650 nm"]
    B --> B2["Multi-core MC-POF"]
    B --> B3["PMMA GI-POF"]
    B --> B4["PF-GI-POF, perfluorinated, 850 to 1300 nm"]
    C --> C1["Silica core 200 um, hard polymer cladding 230 um"]
    C --> C2["650 or 850 nm, LED sources"]
```

### Hard Clad Silica and PCF Characteristics

| Parameter | Typical Value | Remarks |
| --- | --- | --- |
| Core / cladding | 200 / 230 µm | Other sizes (for example 100/140 µm, 400/430 µm) exist |
| Numerical aperture | About 0.37 (some 0.48 types) | Half-angle in air about 21.7° at NA 0.37 |
| Attenuation | About 6–10 dB/km at 650–850 nm | Lower than POF by roughly 15 to 25 times |
| Bandwidth | Tens of MHz·km | [Unverified] varies by NA and manufacturer |
| Wavelengths | 650, 850 nm (also 1300 nm for some types) | Sources include red LEDs and 850 nm LEDs |
| Operating temperature | About −40 °C to +85 °C or higher in special constructions | Datasheet governs |
| Typical reach at 100 Mb/s | 100 m (PROFINET practice) up to a few hundred meters | [Unverified] depends on optics and standard |
| Connector types | F-SMA, ST, SC-RJ, SMI, and similar | Crimp-and-cleave or crimp-and-polish |

Because HCS/PCF has a glass core, it avoids PMMA's moisture sensitivity and ages better at higher temperatures. It carries a larger bend-radius requirement than bend-insensitive single-mode, so the cable datasheet's minimum bend radius should be followed for static and dynamic conditions.

### POF vs HCS/PCF vs Glass Multimode

| Attribute | SI-POF (PMMA) | HCS / PCF | Glass MM (OM2–OM4) |
| --- | --- | --- | --- |
| Core diameter | 980 µm | 200 µm | 50 µm |
| NA | 0.50 (or 0.30) | About 0.37 | 0.20 |
| Wavelength | 650 nm | 650, 850 nm | 850, 1300 nm |
| Attenuation | About 130–200 dB/km | About 6–10 dB/km | About 1.5–3.5 dB/km |
| Bandwidth | About 40 MHz at 100 m | Tens of MHz·km | 500–4700 MHz·km |
| Typical industrial reach | Up to about 50 m at 100 Mb/s | About 100 m to a few hundred meters at 100 Mb/s | 2 km at 100 Mb/s, 300–550 m at 1G/10G |
| Termination | Cut and crimp, no polish | Strip, crimp, cleave or polish | Fusion splice, epoxy-polish, or pre-terminated |
| Alignment tolerance | Very high | High | Low |
| Temperature (typical) | About −40 to +85 °C (up to +105 °C special types) | About −40 to +85 °C or higher | About −40 to +85 °C or higher |
| Cost of cable | Lowest per meter at short length | Moderate | Low to moderate |
| Cost of installation labor | Lowest | Low | Higher |
| Standard transceiver ecosystem | Limited (media converters, special modules) | Limited | Very broad (SFP, QSFP, etc.) |

### Light Sources and Detectors

| Component | Typical Choice | Notes |
| --- | --- | --- |
| POF source (red) | 650 nm LED or resonant-cavity LED (RCLED), or a red VCSEL for gigabit work | LED spectral width about 20–25 nm; a high-NA source couples efficiently into a 1 mm core |
| POF source (green) | 520 nm LED or laser diode | Research and specialty links, lower attenuation |
| PCF source | 650 or 850 nm LED | Larger core allows low-cost LEDs |
| PF-GI-POF source | 850 nm VCSEL, 1300 nm laser | Used for higher data rates |
| Detector | Silicon PIN photodiode with a large active area, matched to the core size | Large-area detectors have higher capacitance, which limits bandwidth |

A large photodiode area makes alignment easy but adds junction capacitance, which restricts receiver bandwidth. This is one reason the first POF links ran at tens of Mb/s. Modern Fast Ethernet POF modules combine a transmitter and receiver in one housing and use signal processing to reach 100 Mb/s.

### Ethernet and Fieldbus on POF and PCF

| Application | Medium and Typical Use |
| --- | --- |
| PROFINET (100 Mb/s) | POF and PCF links defined in the PROFINET cabling guidelines. Commonly cited reaches are about 50 m (POF) and about 100 m (PCF), with SC-RJ connectors [Unverified] confirm in the current guideline |
| PROFIBUS optical link modules | POF and PCF for isolated or EMI-prone segments with transmission rates up to 12 Mb/s, with shorter reach as the rate rises |
| Sercos II / optical ring | 650 nm POF rings at 2–16 Mb/s |
| Interbus | Optical segments on POF, PCF, or glass |
| IEEE 802.3bv (Gigabit POF) | Defines 1000BASE-RHA, 1000BASE-RHB, and 1000BASE-RHC for Gigabit Ethernet over POF, with reaches on the order of 40–50 m on SI-POF and longer on other POF types [Unverified] confirm in the standard |
| Fast Ethernet over POF (100 Mb/s) | Used in building, machine, and automotive networks (including Ethernet-over-POF and MOST at 25 and 150 Mb/s in vehicles) |
| Sensors and light guides | Photoelectric sensor heads, fiber-optic amplifiers, illumination, and position sensors, using bare POF or PCF with simple cutters |
| Audio (Toslink S/PDIF) | 1 mm POF at 650 nm for digital audio |

Note that a medium type does not change the protocol: PROFINET, EtherNet/IP, and Modbus TCP all run over a POF Ethernet link provided the transceiver presents a standard Ethernet interface. Because POF Ethernet ports are usually integrated into field devices or media converters, compatibility depends on the manufacturer.

### Connectors

| Connector | Used With | Notes |
| --- | --- | --- |
| Versatile Link (simplex or duplex) | POF | Snap-in plastic connector, common for HFBR-series components, usually crimp and cut |
| Toslink (F05) | POF | Audio and low-speed links |
| SC-RJ | POF and PCF | Duplex SC-style connector in an RJ45-sized housing, common in PROFINET modules |
| SMI (Small Media Interface) | POF and PCF | Plastic duplex connector used in some industrial products |
| F-SMA (SMA 905/906) | PCF and POF | Threaded metal connector, rugged, common on sensors and test equipment |
| ST | PCF | Bayonet, common on 200/230 µm PCF |
| Sealed industrial variants | POF and PCF | IP67 housings, screw or bayonet couplers |

Connector types vary by vendor and product family, so the device manual determines which connector and fiber pair is supported.

### Termination Methods

#### POF Termination (Typical Procedure)

1. Cut the cable to length and strip the jacket with the supplied tool.
2. Cut the fiber end square with a razor-blade POF cutter. A clean, perpendicular cut is critical.
3. Insert the fiber into the connector and secure it with the crimp or clamp.
4. Optionally polish with fine lapping film or use a hot-plate process, depending on the manufacturer's procedure. Many modern assemblies are cut-only.
5. Inspect the end face and verify with a light source or power meter.

#### HCS/PCF Termination (Typical Procedure)

1. Strip the jacket and buffer, then strip the hard cladding with the manufacturer's tool, or leave it on if the connector grips the cladding.
2. Crimp the connector onto the cladding or buffer according to the connector style.
3. Cleave the fiber and polish if required by the connector type, or use a crimp-and-cleave connector that yields a controlled end face.
4. Inspect and clean the end face.
5. Verify insertion loss with a source and power meter at the working wavelength.

Because each connector family specifies its own tools and process, follow the manufacturer's instructions. Poor cuts or contamination typically cause excess loss and intermittent errors.

### Environmental and Mechanical Considerations

- **Temperature:** Standard PMMA POF is rated to about 70–85 °C, and special high-temperature types reach about 105 °C. Operation near upper limits accelerates aging and increases attenuation. Cabinets with hot components or machine zones near ovens require high-temperature POF or PCF. [Unverified] Exact limits vary by product.
- **Humidity and water:** PMMA absorbs moisture slowly, which can raise attenuation over time, especially in the visible range, though the effect is typically small in properly jacketed cable. Sealed jacket and connector choices matter for washdown and outdoor use.
- **Chemicals:** PMMA is attacked by many solvents (such as acetone and some alcohols and cleaning agents). The jacket protects the fiber in most settings, but cut ends and connectors are exposed.
- **Flammability and smoke:** POF and polymer jackets are combustible. Specify flame-retardant, low-smoke, halogen-free (LSZH) cable where building rules require it, and consult the local code for permitted use in plenum and riser spaces.
- **Bend radius:** A common minimum for 1 mm POF is about 25 mm in a static install, but the cable datasheet governs. Because of the high NA, macrobend loss rises sharply below the stated limit. HCS/PCF cable usually requires a larger minimum radius, because it contains a glass core.
- **Pulling tension and crush:** POF is easily stretched and crushed. Use manufacturer-limited tension, and avoid tight cable ties that distort the fiber.
- **Ambient light:** Visible-light systems can see stray light through a thin jacket or unterminated connectors. Keep unused ports capped and keep jackets opaque.
- **Eye safety:** Red LED outputs in POF systems are generally low-hazard, but follow the product classification under IEC 60825-1. Do not look into LED or laser output with magnification.
- **Intrinsic safety:** POF and PCF are dielectric and are used in hazardous areas as optical links, but optical-power limits under IEC 60079-28 must be met where applicable.

### Link Design

The link loss budget applies as for other fibers:

$$IL = \alpha L + N_c\ell_c + N_s\ell_s, \qquad M = (P_{tx,min} - P_{rx,sens}) - IL$$

where $\alpha$ is attenuation in dB/km, $L$ is the length in km, $N_c$ and $\ell_c$ are the connector count and loss per mated pair, $N_s$ and $\ell_s$ are the splice count and splice loss, and $M$ is the margin.

Design points specific to large-core fibers:

- **Attenuation dominates POF links.** At 160 dB/km, a 50 m link loses 8 dB, about 84% of the power, in the fiber alone.
- **Dynamic range matters.** A POF receiver's usable range must handle both the minimum and the maximum received power. Short links can saturate the receiver, so check the maximum input power.
- **Coupling loss depends on launch.** A wide-angle LED fills the whole core and NA, so the actual coupled power is a function of both source and fiber, and datasheet figures are specified for a particular fiber type.
- **Connector loss is typically higher** for POF and PCF than for precision glass connectors. Planning values of about 1–2 dB per mated pair are common for POF connectors [Unverified], so use the vendor's number.
- **Bandwidth limits reach together with loss.** Check both the power budget and the modal bandwidth. A low-loss link can still fail if it exceeds the bandwidth the transceiver was designed for.
- **Keep margin.** A margin of 3 dB or more accounts for aging, temperature, connector re-mating, and repairs.
- **Match the fiber to the optics.** A transceiver designed for 1 mm SI-POF does not necessarily work on 200/230 µm PCF, because the larger core and different NA change the coupling.

### Testing

| Test | Tool | Notes |
| --- | --- | --- |
| Continuity and fault location | Visible red light source (POF) or visual fault locator | The 650 nm beam shows as visible light at the far end and at breaks or tight bends |
| Insertion loss | Power meter and light source at the working wavelength | Calibrate the power meter for 650 nm for POF; use the same connector type on both reference and test cords |
| End-face inspection | Magnifier or microscope | Look for clean, square cuts without gouges, melt, or contamination |
| Active link diagnostics | Device LEDs, signal-quality or link-quality indicators, and Ethernet error counters | Many industrial POF devices display a received-signal quality indicator |
| OTDR | Specialized POF or large-core OTDR | Rare and limited by dead zones, since conventional OTDRs are designed for glass fiber; the insertion loss test is the primary method |

Use the reference method recommended by the connector or system standard. Some tests assume the fiber is overfilled, and results for large-core fibers depend on launch conditions.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| No link | Rx and Tx swapped, wrong fiber type, wrong connector seating | Check polarity, confirm POF vs PCF, reseat connectors |
| Link flaps or errors | Dirty or poorly cut end face, excessive bend, loose connector | Re-cut and re-terminate, inspect bend radius, check seating |
| Reach shorter than expected | Higher attenuation than assumed, aging, heat | Measure insertion loss, check temperature, shorten the link or switch to PCF |
| Receiver overload on short link | Transmit power too high for the span | Use attenuating adapters if the vendor allows, or longer patch cords |
| Light visible at an unexpected point | Sharp bend or damaged jacket | Re-route and replace damaged cable |
| Loss rising over time | Humidity, heat, or chemical exposure | Replace cable, specify a better jacket |
| Works at one end only | One fiber broken or one connector unmated | Test each fiber separately with a visible source |

### Worked Calculation Script

**Example**

```python
import math

C0 = 299_792_458.0

def na(n1, n2):
    return math.sqrt(n1**2 - n2**2)

def half_angle_deg(na_val):
    return math.degrees(math.asin(na_val))

def delta(n1, n2):
    return (n1 - n2) / n1

def modal_delay_ns_per_m(n1, n2):
    return (n1 / C0) * (n1 / n2 - 1) * 1e9

def nrz_limit_mbps(delay_ns):
    return 1e3 / (2 * delay_ns)

def fiber_loss_db(att_db_km, length_m):
    return att_db_km * length_m / 1000.0

def fraction_remaining(loss_db):
    return 10 ** (-loss_db / 10.0)

def fresnel(n, n0=1.0):
    return ((n - n0) / (n + n0)) ** 2

def margin_db(tx_min_dbm, rx_sens_dbm, loss_db):
    return (tx_min_dbm - rx_sens_dbm) - loss_db

def max_length_m(budget_db, fixed_db, att_db_km):
    return (budget_db - fixed_db) / att_db_km * 1000.0

n_core, n_clad = 1.492, 1.402
na_si = na(n_core, n_clad)
print(f"SI-POF (PMMA core 1.492, fluoropolymer clad 1.402): NA = {na_si:.3f}, "
      f"half-angle in air = {half_angle_deg(na_si):.1f} deg, delta = {delta(n_core, n_clad):.4f}")
print(f"PCF/HCS (NA 0.37): half-angle in air = {half_angle_deg(0.37):.1f} deg")
print(f"Glass 50/125 MM (NA 0.20): half-angle in air = {half_angle_deg(0.20):.1f} deg")

d = modal_delay_ns_per_m(n_core, n_clad)
print(f"\nSI-POF worst-case modal delay spread: {d:.3f} ns/m, {d * 50:.1f} ns over 50 m")
print(f"Ray-optics NRZ limit over 50 m (no mode coupling): {nrz_limit_mbps(d * 50):.0f} Mb/s")

print("\nAttenuation (representative values):")
poff = fiber_loss_db(160, 50)
print(f"  SI-POF, 160 dB/km, 50 m: {poff:.1f} dB ({fraction_remaining(poff) * 100:.1f}% of power remains)")
pcf = fiber_loss_db(10, 200)
print(f"  PCF/HCS, 10 dB/km, 200 m: {pcf:.1f} dB ({fraction_remaining(pcf) * 100:.1f}% of power remains)")
mm = fiber_loss_db(3.5, 200)
print(f"  Glass MM 850 nm, 3.5 dB/km, 200 m: {mm:.1f} dB")

r = fresnel(1.492)
print(f"\nPMMA-air Fresnel reflection: {r * 100:.2f}% per surface, "
      f"air-gap loss {-10 * math.log10((1 - r) ** 2):.2f} dB")

tx, rx = -7.0, -24.0
budget = tx - rx
loss50 = fiber_loss_db(160, 50) + 2 * 1.0
print(f"\nSI-POF link (illustrative optics, Tx min {tx} dBm, Rx sens {rx} dBm): budget {budget:.1f} dB")
print(f"  50 m with 2 connectors at 1.0 dB: loss {loss50:.1f} dB, margin {margin_db(tx, rx, loss50):.1f} dB")
print(f"  Max length keeping 3 dB margin: {max_length_m(budget - 3.0, 2.0, 160):.0f} m (attenuation-limited only)")

loss_pcf = fiber_loss_db(10, 100) + 2 * 1.0
print(f"PCF link, 100 m, 2 connectors at 1.0 dB: loss {loss_pcf:.1f} dB, margin {margin_db(tx, rx, loss_pcf):.1f} dB")
```

**Output**



```
SI-POF (PMMA core 1.492, fluoropolymer clad 1.402): NA = 0.510, half-angle in air = 30.7 deg, delta = 0.0603

PCF/HCS (NA 0.37): half-angle in air = 21.7 deg
Glass 50/125 MM (NA 0.20): half-angle in air = 11.5 deg

SI-POF worst-case modal delay spread: 0.319 ns/m, 16.0 ns over 50 m
Ray-optics NRZ limit over 50 m (no mode coupling): 31 Mb/s

Attenuation (representative values):
  SI-POF, 160 dB/km, 50 m: 8.0 dB (15.8% of power remains)
  PCF/HCS, 10 dB/km, 200 m: 2.0 dB (63.1% of power remains)
  Glass MM 850 nm, 3.5 dB/km, 200 m: 0.7 dB

PMMA-air Fresnel reflection: 3.90% per surface, air-gap loss 0.35 dB

SI-POF link (illustrative optics, Tx min -7.0 dBm, Rx sens -24.0 dBm): budget 17.0 dB
  50 m with 2 connectors at 1.0 dB: loss 10.0 dB, margin 7.0 dB
  Max length keeping 3 dB margin: 75 m (attenuation-limited only)
PCF link, 100 m, 2 connectors at 1.0 dB: loss 3.0 dB, margin 14.0 dB
```

The 31 Mb/s figure is the worst-case ray-optics bound with no mode coupling. Real SI-POF links carry 100 Mb/s over 50 m because mode coupling and differential mode attenuation shrink the effective delay spread, and because transceivers use equalization and line coding. The 75 m result is an attenuation-only limit and ignores bandwidth, which usually caps real POF reach below it. The transmitter power, receiver sensitivity, and connector loss are illustrative and not tied to a product.

### Selection Guidance

```mermaid
flowchart TD
    A["Define distance, data rate, environment"] --> B{"Link longer than about 100 to 300 m, or 1G and above beyond 50 m?"}
    B -- Yes --> G["Use glass: OM3/OM4 multimode or OS2 single-mode"]
    B -- No --> C{"Device or sensor supports only POF or PCF ports?"}
    C -- Yes --> D{"Distance up to about 50 m and 100 Mb/s or less?"}
    D -- Yes --> E["SI-POF with the vendor connector"]
    D -- No --> F["PCF/HCS 200/230 um"]
    C -- No --> H{"High temperature, humidity, or chemical exposure?"}
    H -- Yes --> F
    H -- No --> I{"Need very easy field termination with no special tools?"}
    I -- Yes --> E
    I -- No --> G
```

**Guidelines:**

- Choose **SI-POF** for short links (up to about 50 m), when the device only offers POF ports, when fast field termination matters, or for sensor light guides.
- Choose **HCS/PCF** when the link needs more length (up to a few hundred meters at 100 Mb/s), better temperature and aging performance, or lower attenuation, and the devices support the connector.
- Choose **glass multimode or single-mode** for longer runs, higher data rates, standard SFP ecosystems, backbones, and future upgrade paths.
- Choose **PF-GI-POF** only when a product or standard explicitly specifies it, since the ecosystem is small.
- **Do not mix fiber types** in a link unless the transceiver vendor allows it. Coupling a 1 mm POF transmitter into a smaller core loses most of the light, and changing NA also changes loss and bandwidth.
- **Specify the cable construction** (jacket material, flame rating, temperature class, flexibility class) in addition to fiber type.
- **Document** fiber type, connector type, length, and measured loss for each link.

### Standards and References

- **IEC 60793-2-40:** optical fibers, sectional specification for category A4 multimode fibers (polymer optical fiber), including SI-POF, GI-POF, and PF-GI-POF categories
- **IEC 60793-2-30:** category A3 multimode fibers (polymer or hard clad silica) [Unverified] confirm the category mapping in the current edition
- **IEC 60794 series:** optical fiber cables
- **IEC 61754 series and IEC 61300 series:** connector interfaces and tests
- **ISO/IEC 11801 series and IEC 61918:** premises and industrial cabling, which include optical media classes
- **IEEE 802.3bv:** Gigabit Ethernet over plastic optical fiber (1000BASE-RHA, -RHB, -RHC)
- **PROFINET cabling and interconnection guidelines (PI):** POF and PCF reach and connector practice
- **IEC 61158 and IEC 61784:** fieldbus physical layers and profiles, including PROFINET and Sercos
- **IEC 60825-1:** laser and LED product safety
- **IEC 60079-28:** optical radiation in explosive atmospheres

**Conclusion**

POF and HCS/PCF are large-core, high-NA, step-index multimode fibers that trade reach and bandwidth for rugged, easy-to-terminate, EMI-immune optical links. PMMA POF runs at 650 nm over short distances, with attenuation of about 130–200 dB/km that limits practical links to about 50 m at 100 Mb/s, while HCS/PCF uses a glass core to reach roughly 100 to a few hundred meters with far lower attenuation and better temperature performance. Perfluorinated graded-index POF and gigabit POF standards extend the family, but the ecosystem remains narrower than glass fiber. Design depends on both the optical power budget and the bandwidth limit, on matching the fiber to the transceiver, and on specifying the cable for temperature, chemical, and flame-rating needs. Reach and loss figures vary with the product, the standard edition, and installation quality, so vendor datasheets and current standards govern.

**Related Topics**

- Fiber Optic Fundamentals: Multimode and Single Mode
- Fiber Grades OM1 to OM5, OS1, and OS2
- Fiber Optic Connectors, Polish Types, and Termination
- Media Converters and Optical Link Modules for Industrial Ethernet
- PROFINET and PROFIBUS Physical Layer Options
- Sercos and Optical Ring Topologies
- Fiber Optic Sensors and Light Guides
- Optical Link Budgets and Loss Testing
- Industrial Cable Constructions and Environmental Ratings
- Optical Fiber in Hazardous Areas and Intrinsic Safety