## Fiber Grades OM1 to OM5, OS1, and OS2


Fiber grades classify optical fiber (and the cable built from it) by core geometry, bandwidth, and attenuation so that designers can match a cabling plant to the optics and data rate it must support. The **OM** grades (Optical Multimode) cover multimode fiber, and the **OS** grades (Optical Single-mode) cover single-mode fiber. The designations come from the ISO/IEC 11801 family of cabling standards, which reference the underlying fiber specifications in IEC 60793-2-10 (multimode) and IEC 60793-2-50 (single-mode), and the ITU-T G-series recommendations. TIA-568.3 uses the same OM names and adds TIA-492 fiber specifications.

In industrial networks these grades determine which link lengths are possible at 100 Mb/s, 1 Gb/s, 10 Gb/s, and above, whether an existing plant can be reused when switches are upgraded, and whether a new installation will remain useful for future rates.

### Grade Overview

| Grade | Fiber Type | Core/Cladding (µm) | IEC 60793-2 Category | ITU-T Equivalent | Optimized Source |
| --- | --- | --- | --- | --- | --- |
| OM1 | Multimode | 62.5/125 | A1b | None (legacy) | LED |
| OM2 | Multimode | 50/125 | A1a.1 | G.651.1 (similar) | LED / early VCSEL |
| OM3 | Multimode | 50/125 | A1a.2 | G.651.1 (similar) | 850 nm VCSEL |
| OM4 | Multimode | 50/125 | A1a.3 | G.651.1 (similar) | 850 nm VCSEL |
| OM5 | Multimode (wideband) | 50/125 | A1a.4 | None (TIA-492AAAE) | 850–953 nm VCSEL, SWDM |
| OS1 | Single-mode | about 9/125 | B1.1 (G.652.B-class) | G.652.A/B | 1310/1550 nm laser |
| OS2 | Single-mode | about 9/125 | B1.3 (low water peak) | G.652.C/D | 1310/1550 nm laser, CWDM |

The category and ITU-T mappings are the commonly cited correspondences. Exact mapping varies by standard edition, so confirm against the specific edition in force.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img">
<title>Fiber Grade Family Tree (svg_diagram)</title>
<rect width="900" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Fiber Grade Family Tree (svg_diagram)</text>
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<rect x="355" y="50" width="190" height="36" fill="#d6eaf8" stroke="#5b8db8" />
<text x="450" y="73" font-weight="bold">Optical Fiber (glass)</text>
<line x1="450" y1="86" x2="450" y2="104" stroke="#666666" />
<line x1="215" y1="104" x2="685" y2="104" stroke="#666666" />
<line x1="215" y1="104" x2="215" y2="122" stroke="#666666" />
<line x1="685" y1="104" x2="685" y2="122" stroke="#666666" />
<rect x="95" y="122" width="240" height="36" fill="#d5f5e3" stroke="#58a06f" />
<text x="215" y="145" font-weight="bold">Multimode (OM grades)</text>
<rect x="565" y="122" width="240" height="36" fill="#fcf3cf" stroke="#b9a23a" />
<text x="685" y="145" font-weight="bold">Single-mode (OS grades)</text>
<line x1="215" y1="158" x2="215" y2="176" stroke="#666666" />
<line x1="45" y1="176" x2="385" y2="176" stroke="#666666" />
<line x1="45" y1="176" x2="45" y2="194" stroke="#666666" />
<line x1="385" y1="176" x2="385" y2="194" stroke="#666666" />
<rect x="10" y="194" width="170" height="60" fill="#fdebd0" stroke="#c98a3a" />
<text x="95" y="216" font-weight="bold">62.5/125 µm</text>
<text x="95" y="236">OM1 (legacy, LED)</text>
<rect x="195" y="194" width="380" height="60" fill="#d5f5e3" stroke="#58a06f" />
<text x="385" y="216" font-weight="bold">50/125 µm (laser-optimized family)</text>
<text x="385" y="236">OM2 | OM3 | OM4 | OM5</text>
<line x1="685" y1="158" x2="685" y2="176" stroke="#666666" />
<line x1="610" y1="176" x2="760" y2="176" stroke="#666666" />
<line x1="610" y1="176" x2="610" y2="194" stroke="#666666" />
<line x1="760" y1="176" x2="760" y2="194" stroke="#666666" />
<rect x="540" y="194" width="140" height="60" fill="#fcf3cf" stroke="#b9a23a" />
<text x="610" y="216" font-weight="bold">OS1</text>
<text x="610" y="236">tight-buffer, indoor</text>
<rect x="700" y="194" width="140" height="60" fill="#fcf3cf" stroke="#b9a23a" />
<text x="770" y="216" font-weight="bold">OS2</text>
<text x="770" y="236">loose-tube, outdoor</text>
<text x="450" y="290">Trend: higher OM number means higher modal bandwidth, longer reach at the same data rate</text>
<text x="450" y="312">OS2 supersedes OS1 for most new work: lower attenuation and low water peak</text>
<text x="450" y="344">Illustrative classification, check the standard edition for exact category mapping</text>
</g>
</svg>

### Multimode Grades

#### Core Concepts Used by the Grades

A **mode** is one allowed light path in the fiber core. **Modal dispersion** is the pulse spreading that occurs because different modes arrive at slightly different times, and it limits multimode bandwidth. Graded-index cores, in which the refractive index falls smoothly from center to edge, equalize the arrival times.

Multimode bandwidth is stated as a **bandwidth-distance product** in MHz·km:

$$B(L) \approx \frac{BW_{MHz\cdot km}}{L_{km}}$$

A fiber rated at 500 MHz·km therefore offers roughly 500 MHz over 1 km or 1000 MHz over 500 m. Two measurement conventions appear in the specifications:

- **Overfilled launch bandwidth (OFL BW):** measured with a source that excites all modes, representative of LEDs.
- **Effective modal bandwidth (EMB):** a figure derived from **differential mode delay (DMD)** measurements for laser (VCSEL) launch, in which a narrow spot scans across the core and the delay of each radial region is recorded.

#### Specification Table

| Grade | OFL BW 850 nm (MHz·km) | EMB 850 nm (MHz·km) | OFL BW 1300 nm (MHz·km) | Max Attenuation 850 nm (dB/km) | Max Attenuation 1300 nm (dB/km) | Typical Jacket Color |
| --- | --- | --- | --- | --- | --- | --- |
| OM1 | 200 | Not specified | 500 | 3.5 | 1.5 | Orange |
| OM2 | 500 | Not specified | 500 | 3.5 | 1.5 | Orange |
| OM3 | 1500 | 2000 | 500 | 3.5 | 1.5 | Aqua |
| OM4 | 3500 | 4700 | 500 | 3.5 | 1.5 | Aqua (violet or "erika violet" also used) |
| OM5 | 3500 | 4700 (850 nm); 2470 (953 nm) | 500 | 3.0 | 1.5 | Lime green |

Attenuation maxima shown are the commonly cited cabled limits from TIA-568.3 and ISO/IEC 11801. OM5 specifies a tighter 3.0 dB/km at 850 nm in TIA-568.3. Verify against the standard edition in use, and note that product datasheets usually guarantee lower typical values.

#### OM1: 62.5/125 µm

OM1 has the largest core and highest numerical aperture (about 0.275) of the OM grades, which makes it forgiving for LED sources and for coupling. Its modal bandwidth is modest, so laser-driven 10 Gb/s optics reach only about 33 m. OM1 is widely found in older campus and factory installations, in 100BASE-FX and 1000BASE-SX plants installed in the 1990s, and in legacy industrial switch uplinks with ST or SC connectors.

**Typical reach examples (IEEE 802.3):**

- 100BASE-FX: 2 km (full duplex, 1300 nm)
- 1000BASE-SX: 275 m
- 10GBASE-SR: 33 m

#### OM2: 50/125 µm

OM2 reduces the core to 50 µm and improves the bandwidth at 850 nm to 500 MHz·km (OFL). It was the standard recommendation for gigabit multimode until laser-optimized fiber arrived.

- 1000BASE-SX: 550 m
- 10GBASE-SR: 82 m
- 100BASE-FX: 2 km

#### OM3: Laser-Optimized 50/125 µm

OM3 was the first grade designed specifically for 850 nm VCSELs, with tight index-profile control verified by DMD testing, which is why an EMB value is specified. It supports 10 Gb/s over 300 m and became the default for building and data-center backbones.

- 10GBASE-SR: 300 m
- 25GBASE-SR: 70 m
- 40GBASE-SR4 and 100GBASE-SR4: 100 m and 70 m respectively

#### OM4: Enhanced Laser-Optimized 50/125 µm

OM4 further tightens the profile for higher bandwidth, extending reach by roughly 30 to 50 percent over OM3 at the same data rate.

- 10GBASE-SR: 400 m
- 25GBASE-SR: 100 m
- 40GBASE-SR4: 150 m
- 100GBASE-SR4: 100 m

[Unverified] Some vendors advertise extended-reach optics (for example, 10GBASE-SR "SR+" or 40G "eSR4") with longer reach over OM4, but this is proprietary and requires matched optics at both ends.

#### OM5: Wideband Multimode Fiber

OM5 (TIA-492AAAE, also called **WBMMF**, wideband multimode fiber, and standardized by ISO/IEC 11801 and IEC 60793-2-10 A1a.4) is specified for bandwidth across **850 to 953 nm**, so several wavelengths can share one fiber pair via **short wavelength division multiplexing (SWDM)**. At 850 nm it matches OM4 performance and remains backward compatible with all 850 nm VCSEL optics.

SWDM4 transceivers (commonly 850, 880, 910, and 940 nm) carry four wavelengths per fiber, giving a 100 Gb/s duplex link (four 25 Gb/s lanes) over a single fiber pair. Typical vendor-quoted reach is 100 m on OM5 and shorter on OM3 or OM4 for SWDM optics. Because SWDM is defined by a multi-source agreement rather than a mainstream IEEE 802.3 industrial PHY, availability of SWDM optics in ruggedized industrial switches is limited. Compatibility depends on the optics vendor.

**Why choose OM5:** it reduces parallel fiber count (100G over duplex LC instead of 8-fiber MPO), supports future duplex 200G and 400G SWDM, and costs only moderately more than OM4.

#### Reach Summary by Grade (Approximate, IEEE 802.3 Reference Values)

| PHY | OM1 | OM2 | OM3 | OM4 | OM5 |
| --- | --- | --- | --- | --- | --- |
| 100BASE-FX (1300 nm) | 2 km | 2 km | 2 km | 2 km | 2 km |
| 1000BASE-SX (850 nm) | 275 m | 550 m | 550 m | 550 m | 550 m |
| 10GBASE-SR (850 nm) | 33 m | 82 m | 300 m | 400 m | 400 m |
| 25GBASE-SR (850 nm) | Not specified | Not specified | 70 m | 100 m | 100 m |
| 40GBASE-SR4 (850 nm, 4 lanes) | Not specified | Not specified | 100 m | 150 m | 150 m |
| 100GBASE-SR4 (850 nm, 4 lanes) | Not specified | Not specified | 70 m | 100 m | 100 m |
| 100G SWDM4 (multi-source) | Not supported | Not supported | Reduced (vendor-specific) | Reduced (vendor-specific) | 100 m (vendor-quoted) |

Some PHYs have no defined reach on every grade, so "Not specified" means the IEEE standard does not define the combination. Actual module reach depends on the vendor's optics.

### Single-Mode Grades

#### OS1 and OS2

Both OS grades use a single-mode core of about 8–9 µm with a 125 µm cladding and are tested at 1310 nm and 1550 nm. The main differences are the cable construction and the attenuation limit:

| Parameter | OS1 | OS2 |
| --- | --- | --- |
| ISO/IEC 11801 cable class | Tight-buffered, indoor | Loose-tube (can also be tight-buffered), indoor/outdoor |
| Underlying fiber standard | G.652.A/B, IEC B1.1 | G.652.C/D, IEC B1.3 |
| Max cabled attenuation, 1310 nm | 1.0 dB/km | 0.4 dB/km |
| Max cabled attenuation, 1383 nm | Not specified | 0.4 dB/km (low water peak) |
| Max cabled attenuation, 1550 nm | 1.0 dB/km | 0.4 dB/km |
| Typical jacket color | Yellow | Yellow |
| Typical use | Short indoor links, premises | Campus, plant backbone, outside plant, WDM |

**Water peak:** standard fiber shows an absorption peak near 1383 nm caused by hydroxyl (OH⁻) ions. Low-water-peak fiber (G.652.C/D) suppresses it, opening the whole 1260–1625 nm range to CWDM channels.

**Dispersion:** G.652 fiber has zero chromatic dispersion near 1310 nm and roughly 17 ps/(nm·km) at 1550 nm. Polarization mode dispersion (PMD) is specified for G.652.B/D at up to 0.2 ps/√km for link design. Chromatic dispersion limits high-rate links at 1550 nm, so those use dispersion-tolerant optics or compensation.

**Bend-insensitive variants:** ITU-T G.657.A1/A2 fiber is backward compatible with G.652.D and tolerates minimum bend radii of about 10 mm (A1) and 7.5 mm (A2). G.657.B3 tolerates down to 5 mm but is intended for in-building and drop use, and compatibility with G.652 splicing and test plans should be checked. These are valuable in tight industrial enclosures.

**Key Points**

- Treat OS1 as a legacy classification. Current practice, including TIA-568.3 and many industrial specifications, designates OS2 (or ITU-T G.652.D/G.657.A) for new single-mode installations.
- Fiber supplied as "OS2" meets the OS2 attenuation maximum, but typical delivered values of 0.30–0.35 dB/km at 1310 nm and 0.18–0.22 dB/km at 1550 nm are normal.
- ISO/IEC 11801 distinguishes OS1/OS1a and OS2 mostly by construction and attenuation, and editions differ slightly in naming, so confirm the edition cited in the project specification.

#### Single-Mode Reach Reference

| PHY | Wavelength | Reach |
| --- | --- | --- |
| 100BASE-LX10 | 1310 nm | 10 km |
| 1000BASE-LX | 1310 nm | 5 km |
| 1000BASE-LX10 | 1310 nm | 10 km |
| 1000BASE-ZX (vendor, non-IEEE) | 1550 nm | About 70–100 km (vendor) |
| 10GBASE-LR | 1310 nm | 10 km |
| 10GBASE-ER | 1550 nm | 40 km |
| 10GBASE-ZR (vendor/MSA) | 1550 nm | About 80 km (vendor) |
| 25GBASE-LR | 1310 nm | 10 km |
| 100GBASE-LR4 | 4 wavelengths near 1310 nm | 10 km |
| 100GBASE-ER4 | 4 wavelengths near 1310 nm | 40 km |

Distances for non-IEEE parts are vendor-defined and depend on optics, link budget, and fiber quality.

### Side-by-Side Comparison

| Attribute | OM1 | OM2 | OM3 | OM4 | OM5 | OS1 | OS2 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Core (µm) | 62.5 | 50 | 50 | 50 | 50 | about 9 | about 9 |
| Source | LED | LED/VCSEL | VCSEL | VCSEL | VCSEL (multi-λ) | Laser | Laser |
| Modal BW at 850 nm (MHz·km) | 200 | 500 | 1500 (2000 EMB) | 3500 (4700 EMB) | 3500 (4700 EMB) | n/a | n/a |
| Max 10G reach | 33 m | 82 m | 300 m | 400 m | 400 m | 10 km+ | 10–40 km+ |
| 100G on duplex pair | No | No | Limited | Limited | SWDM4, about 100 m | Yes (LR4) | Yes (LR4, ER4) |
| New-install suitability | Not recommended | Not recommended | Acceptable for short | Common | Preferred multimode | Legacy | Preferred |
| Relative fiber cost | Low (legacy) | Low | Moderate | Moderate-high | Highest MM | Low | Low |

### Industrial Context

Industrial Ethernet protocols such as PROFINET, EtherNet/IP, Modbus TCP, OPC UA, and IEC 61850 operate on standard IEEE 802.3 optical PHYs, so these fiber grades apply directly. The grade does not change the protocol, but it determines the reach and which optics the managed switches can use.

**Typical deployment patterns:**

- **Within a cabinet or machine line (tens of meters):** OM3 or OM4 with 850 nm SFP optics or 1300 nm 100BASE-FX optics, or POF/PCF where very rugged field termination matters.
- **Between production cells or buildings (hundreds of meters):** OM4 or OS2. OS2 is preferred when a later upgrade or longer reach is plausible.
- **Plant backbones, rings, and utility or substation links:** OS2, often with redundant ring topologies.
- **Legacy retrofit:** Existing OM1/OM2 with ST or SC connectors can still run 100BASE-FX and 1000BASE-SX. A 10G upgrade often forces a move to OM3/OM4 or OS2.

For harsh environments, specify the construction as well as the grade. A grade defines optical performance, not the jacket, armor, or temperature rating:

- **Tight-buffered indoor:** cabinets, patching, short runs.
- **Loose-tube, gel-filled or dry:** outdoor, conduit, and wide temperature swings.
- **Armored:** rodent and crush protection (bond and ground armor according to local codes).
- **High-flex:** robots and drag chains.
- **Flame ratings:** OFNR, OFNP, LSZH (IEC 60332 and related).

### Mixing Grades and Interoperability

| Situation | Result |
| --- | --- |
| OM4 patch cord into an OM3 trunk | Link works; overall reach is limited by the lowest grade |
| OM3 or OM4 mixed with OM5 | Works at 850 nm; SWDM links need OM5 end to end for rated reach |
| 62.5 µm and 50 µm in one link | Not recommended: coupling from 62.5 into 50 µm loses power, and the reverse direction has a smaller penalty |
| Multimode and single-mode in one link | Not supported: a single-mode transmitter into multimode usually works at a distance penalty, while multimode into a single-mode core loses a large fraction of the light |
| OS1 with OS2 | Interoperable: both are G.652-class, and the link is limited by the lowest-grade attenuation |
| APC connector mated to UPC connector | Not supported: faces do not make contact correctly, causing high loss and possible damage |

For the 62.5-to-50 µm mismatch, a geometric estimate for a fully overfilled launch is:

$$L_{mismatch} = 10\log_{10}\left[\left(\frac{50}{62.5}\right)^2\left(\frac{0.200}{0.275}\right)^2\right] \approx 4.7\ \text{dB}$$

[Inference] This is an upper-bound estimate for an overfilled launch. A laser launch excites fewer modes, so measured loss is often lower, but the mismatch is never zero. Avoid mixed-core links, and when patching is unavoidable, test the actual loss.

### Link Design with Grades

The grade sets attenuation and bandwidth, which feed into the loss budget and dispersion limits:

$$IL_{link} = \alpha L + N_c\ell_c + N_s\ell_s, \qquad M = (P_{tx,min} - P_{rx,sens}) - IL_{link}$$

where $\alpha$ is the grade's attenuation in dB/km, $L$ is the length in km, $N_c$ and $\ell_c$ are the connector count and loss per mated pair, $N_s$ and $\ell_s$ are the splice count and loss per splice, and $M$ is the margin.

Common standard maximum allowances per component are 0.75 dB per mated connector pair and 0.3 dB per splice. Good factory-terminated connectors typically show 0.2–0.3 dB and fusion splices about 0.05–0.1 dB. Maintain at least about 3 dB of margin for aging, re-termination, and repairs, and check the receiver overload level on short links.

For multimode links at higher rates, the loss budget alone is not sufficient. The standard also limits connector and splice counts and the number of mated pairs allowed, because each interface adds modal noise and reflection penalties. TIA and ISO tables list allowed channel insertion loss for each Ethernet application, for example 1.5 dB for a 10GBASE-SR channel over OM3 and 1.9 dB for OM4 (typically quoted with a 2-connector assumption), and the optics' stated budget governs the final design. [Unverified] Confirm the exact table values in the current edition of the standard.

### Identifying Installed Fiber

| Method | What It Reveals |
| --- | --- |
| Cable marking (printed legend) | Usually shows grade (OM3, OS2), core/cladding (50/125), and the standard |
| Jacket color | Orange suggests OM1/OM2, aqua suggests OM3/OM4, lime green OM5, yellow single-mode. Colors are conventions rather than guarantees, so use them as a hint only |
| Connector body color | Often indicates polish (beige or blue for UPC, green for APC) or the multimode grade, depending on manufacturer; not a fiber-type indicator on its own |
| Documentation and test reports | Authoritative: includes the OLTS and OTDR results |
| OTDR trace | Single-mode traces show about 1 dB/km at 850 nm for multimode; single-mode is measured at 1310/1550 nm and shows lower slope |
| Light-source test with known optics | If a 850 nm VCSEL link works over 300 m at 10G, the fiber is likely OM3 or better. This is circumstantial evidence only |
| Fiber core measurement (laboratory) | Confirms core diameter and NA |

[Inference] If markings and documentation are missing, treat the plant as OM1 or OM2 until tested. Bandwidth cannot be proven with an OLTS or OTDR alone, because standard field tests verify loss and length, not modal bandwidth.

### Testing for Grade Compliance

| Test | Standard | Notes |
| --- | --- | --- |
| Tier 1 insertion loss | IEC 61280-4-1 (MM), IEC 61280-4-2 (SM), TIA-526-14 / TIA-526-7 | Source plus power meter; multimode needs encircled-flux (EF) launch conditions for repeatable results |
| Tier 2 OTDR | IEC 61280-4-1 / -2, TIA-526 | Event-level loss, reflectance, length; use launch and tail cables |
| End-face inspection | IEC 61300-3-35 | Pass/fail criteria for connector contamination and damage |
| Optical return loss (ORL) | IEC 61300-3-6 | Important for APC and high-speed single-mode links |
| Factory fiber bandwidth (DMD) | IEC 60793-1-49 | Performed by the fiber manufacturer, not in the field |

**Link test wavelengths:** multimode at 850 and 1300 nm, single-mode at 1310 and 1550 nm (1383 nm for OS2 when CWDM channels are planned).

The **encircled flux** requirement controls how light is launched into a multimode fiber so that test loss results are comparable between instruments. Using a non-compliant overfilled launch tends to overstate the loss, which can fail a good link.

### Worked Calculation Script

**Example**

```python
import math

# Grade tables (standard-style maxima, illustrative)
GRADES = {
    "OM1": {"core": 62.5, "ofl850": 200,  "emb850": None, "att850": 3.5, "att1300": 1.5},
    "OM2": {"core": 50.0, "ofl850": 500,  "emb850": None, "att850": 3.5, "att1300": 1.5},
    "OM3": {"core": 50.0, "ofl850": 1500, "emb850": 2000, "att850": 3.5, "att1300": 1.5},
    "OM4": {"core": 50.0, "ofl850": 3500, "emb850": 4700, "att850": 3.5, "att1300": 1.5},
    "OM5": {"core": 50.0, "ofl850": 3500, "emb850": 4700, "att850": 3.0, "att1300": 1.5},
}
OS = {
    "OS1": {"att1310": 1.0, "att1550": 1.0},
    "OS2": {"att1310": 0.4, "att1550": 0.4},
}

# Standard 10GBASE-SR reach (m) by grade
SR10_REACH = {"OM1": 33, "OM2": 82, "OM3": 300, "OM4": 400, "OM5": 400}

C0 = 299_792_458.0

def bandwidth_at_length_mhz(bw_mhz_km, length_m):
    return bw_mhz_km / (length_m / 1000.0)

def core_mismatch_loss_db(core_tx_um, core_rx_um, na_tx, na_rx):
    # Overfilled-launch geometric estimate, only counts penalty when Tx > Rx
    area = min(1.0, (core_rx_um / core_tx_um) ** 2)
    ang = min(1.0, (na_rx / na_tx) ** 2)
    return -10 * math.log10(area * ang)

def link_loss_db(att_db_km, length_km, n_conn, conn_db, n_splice, splice_db):
    return att_db_km * length_km + n_conn * conn_db + n_splice * splice_db

def margin_db(tx_min_dbm, rx_sens_dbm, loss_db):
    return (tx_min_dbm - rx_sens_dbm) - loss_db

def pick_grade(required_m):
    for g in ("OM1", "OM2", "OM3", "OM4", "OM5"):
        if SR10_REACH[g] >= required_m:
            return g
    return "OS2"

print("Bandwidth at 300 m (MHz) from the OFL bandwidth-distance product:")
for g, p in GRADES.items():
    print(f"  {g}: {bandwidth_at_length_mhz(p['ofl850'], 300):.0f} MHz")

print("\n62.5 -> 50 um overfilled mismatch estimate (NA 0.275 -> 0.200): "
      f"{core_mismatch_loss_db(62.5, 50.0, 0.275, 0.200):.1f} dB")
print("50 -> 62.5 um mismatch estimate: "
      f"{core_mismatch_loss_db(50.0, 62.5, 0.200, 0.275):.1f} dB")

print("\nGrade selection for 10GBASE-SR:")
for req in (30, 80, 250, 380, 600):
    print(f"  {req} m -> {pick_grade(req)}")

# Multimode link: 250 m OM3, 1 patch (2 mated pairs), no splices, 10GBASE-SR
loss_mm = link_loss_db(GRADES["OM3"]["att850"], 0.25, 2, 0.3, 0, 0.1)
print(f"\nOM3 250 m link loss at 850 nm (2 pairs, 0.3 dB each): {loss_mm:.2f} dB")

# Single-mode link: 9 km OS2 with 4 connectors (2 mated pairs... 4 pairs) and 3 splices
loss_os2 = link_loss_db(OS["OS2"]["att1310"], 9.0, 4, 0.3, 3, 0.1)
print(f"OS2 9 km link loss at 1310 nm (4 pairs, 3 splices): {loss_os2:.2f} dB")

# Margin example (10GBASE-LR-like illustrative optics: Tx min -8.2 dBm, Rx sens -14.4 dBm)
print(f"OS2 9 km 10GBASE-LR margin: {margin_db(-8.2, -14.4, loss_os2):.2f} dB")

# Typical vs maximum attenuation comparison at 10 km
typ_1310 = 0.34 * 10
max_1310 = OS["OS2"]["att1310"] * 10
print(f"\nOS2 10 km fiber-only loss: typical {typ_1310:.1f} dB vs standard maximum {max_1310:.1f} dB")

# OTDR distance
def otdr_distance_m(t_s, group_index=1.468):
    return C0 * t_s / (2 * group_index)

print(f"OTDR echo 40 us: {otdr_distance_m(40e-6):.0f} m")
```

**Output**



```
Bandwidth at 300 m (MHz) from the OFL bandwidth-distance product:
  OM1: 667 MHz
  OM2: 1667 MHz
  OM3: 5000 MHz
  OM4: 11667 MHz
  OM5: 11667 MHz

62.5 -> 50 um overfilled mismatch estimate (NA 0.275 -> 0.200): 4.7 dB
50 -> 62.5 um mismatch estimate: 0.0 dB

Grade selection for 10GBASE-SR:
  30 m -> OM1
  80 m -> OM2
  250 m -> OM3
  380 m -> OM4
  600 m -> OS2

OM3 250 m link loss at 850 nm (2 pairs, 0.3 dB each): 1.48 dB
OS2 9 km link loss at 1310 nm (4 pairs, 3 splices): 5.10 dB
OS2 9 km 10GBASE-LR margin: 1.10 dB

OS2 10 km fiber-only loss: typical 3.4 dB vs standard maximum 4.0 dB
OTDR echo 40 us: 4084 m
```

The OFL bandwidth figures illustrate the bandwidth-distance relationship only. Laser links depend on EMB and the full link-model penalty, so the calculated bandwidth does not by itself predict achievable reach. The mismatch estimate is a geometric upper bound for an overfilled launch, and real loss depends on the source and launch conditions. The 10GBASE-LR optics values in the margin example are illustrative and must be replaced with the actual module datasheet figures. Note that the 1.10 dB margin in the last example falls below the commonly recommended 3 dB design margin, so such a link would need shorter length, fewer splices or connectors, or lower-loss components.

### Selection Guidance

```mermaid
flowchart TD
    A["Define distance, data rate, and growth horizon"] --> B{"Link longer than about 400 m, or 40 km class, or WDM, or inter-building?"}
    B -- Yes --> OS2["OS2 single-mode (G.652.D or G.657.A)"]
    B -- No --> C{"Existing installed plant?"}
    C -- Yes --> D["Identify grade and core size; match optics; test loss; never mix 50 and 62.5 um"]
    C -- No --> E{"Need duplex 100G or more over multimode, or want maximum multimode headroom?"}
    E -- Yes --> OM5["OM5 wideband multimode"]
    E -- No --> F{"10G with 300 to 400 m, or 25/40/100G short reach?"}
    F -- Yes --> OM4["OM4 multimode"]
    F -- No --> G{"10G and 300 m or less, or 1G and 550 m or less?"}
    G -- Yes --> OM3["OM3 multimode"]
    G -- No --> OS2B["OS2 single-mode"]
```

**Guidelines:**

- **Default for new backbones, rings, and inter-building links:** OS2. The fiber is inexpensive, and long-term headroom is essentially independent of data rate.
- **New in-building and in-plant links under about 100–150 m at 10G and above:** OM4 is the common multimode choice. Choose OM5 when SWDM duplex 100G is planned.
- **Short, low-speed machine and cabinet links:** OM3 or OM4 with 850 nm optics, or OM2 where the existing plant is still sound.
- **Do not install new OM1 or OM2** except to extend an existing plant that must match.
- **Match optics to the fiber:** a single-mode transceiver needs single-mode fiber, and an 850 nm multimode transceiver needs multimode fiber of sufficient bandwidth.
- **Plan connectors and polish:** use APC single-mode connectors where optics are return-loss sensitive, and keep polish types consistent end to end.
- **Specify construction for the environment,** and document the grade, polarity, connector types, and test results for every link.

### Standards and References

- **ISO/IEC 11801 series:** generic premises cabling, defines OM1–OM5 and OS1/OS1a/OS2 channel classes
- **IEC 60793-2-10:** multimode fiber product specification (A1a.1–A1a.4, A1b)
- **IEC 60793-2-50:** single-mode fiber product specification (B1.1, B1.3, B6)
- **IEC 60793-1-49:** differential mode delay measurement
- **ITU-T G.651.1, G.652, G.657:** fiber recommendations
- **TIA-568.3:** optical fiber cabling components
- **TIA-492AAAx series:** fiber performance specifications, including TIA-492AAAE for OM5
- **TIA-598:** fiber color coding
- **IEEE 802.3:** Ethernet optical PHYs and their reach by fiber grade
- **IEC 61280-4-1, -4-2 and TIA-526-14, -7:** installed plant loss testing
- **IEC 61300-3-35:** fiber end-face inspection criteria
- **IEC 61918 and ISO/IEC 11801-3:** industrial premises cabling

**Conclusion**

Fiber grades condense the key optical properties of a cabling plant into labels that map directly to achievable Ethernet reach. OM1 through OM5 describe multimode fiber with progressively higher modal bandwidth: OM1 and OM2 for legacy and low-speed links, OM3 and OM4 for laser-optimized 850 nm optics, and OM5 for wideband SWDM. OS1 and OS2 describe single-mode fiber, with OS2 offering lower attenuation and low water peak for long-term backbone use. In industrial networks the grade decides which optics, speeds, and distances a plant can support, and it shapes whether an upgrade is a transceiver swap or a recabling project. Grades set optical performance only, so cable construction, connectors, loss budget, and testing must all be specified and verified. Reach and loss values vary with the optics vendor, standard edition, and installation quality, so current datasheets and standards govern final designs.

**Related Topics**

- Fiber Optic Fundamentals: Multimode and Single Mode
- Fiber Optic Connectors, Polish Types, and Termination
- Fusion and Mechanical Splicing
- Optical Link Loss Budgets and OTDR Testing
- SFP, SFP+, and QSFP Transceivers for Industrial Switches
- CWDM, DWDM, SWDM, and BiDi Wavelength Multiplexing
- Plastic Optical Fiber and PCF for Machine-Level Links
- Industrial Fiber Cable Constructions and Environmental Ratings
- Structured Cabling Standards for Industrial Premises
- Ethernet Ring Redundancy over Fiber