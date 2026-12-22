## Cable Categories: Cat5e, Cat6, Cat6A, Cat7, Cat8


### Overview

A cable category rates the transmission performance of balanced twisted-pair copper cabling across a defined frequency range. Higher categories specify wider bandwidth and tighter limits on attenuation, crosstalk, return loss, and balance. They also add alien crosstalk limits and, at the top end, require shielding.

Industrial networks use these categories in two ways:

- **Component rating:** cable, connectors, and patch cords are each rated by category.
- **Channel rating:** an installed link, including cable, connectors, and patch cords, is certified to a class. The channel class is limited by the weakest component and by workmanship.

Most industrial Ethernet protocols (PROFINET, EtherNet/IP, Modbus TCP, EtherCAT, POWERLINK) run at 100 Mbit/s on two pairs, which Cat5e-level performance covers comfortably. Higher categories matter in these cases:

- Gigabit and multi-gigabit backbones.
- Time-Sensitive Networking (TSN) aggregation links.
- Machine-vision cameras.
- Power over Ethernet (PoE) with high power.
- Cabling that must serve several generations of equipment.

### Standards Landscape

**Category vs Class.** Two families of standards define the same physical performance levels:

- **TIA (ANSI/TIA-568.2 series, North America):** uses *Categories* for components and, in practice, for channels.
- **ISO/IEC 11801 and EN 50173 (international and Europe):** use *Categories* for components and *Classes* for channels.

**Refresher on screening designations.** ISO/IEC 11801 names constructions as XX/YTP, where XX is the overall screen and Y is the per-pair screen. The letters are U (unscreened), F (foil), and S (braid). For example, U/UTP has no screens, F/UTP has an overall foil, and S/FTP has an overall braid plus foil on each pair.

**Permanent link vs channel.** The permanent link is the fixed cabling between two interfaces, excluding patch cords. The channel is the complete end-to-end path including cords. The classic limits are 90 m of permanent link plus up to 10 m of cords, for a 100 m channel.

| TIA Category | ISO/IEC Component Category | ISO/IEC Channel Class | Upper Frequency | Notes |
| --- | --- | --- | --- | --- |
| Cat5e | Cat5e | Class D | 100 MHz | Superseded Cat5 in TIA standards |
| Cat6 | Cat6 | Class E | 250 MHz | Tighter crosstalk than Cat5e |
| Cat6A | Cat6A | Class EA | 500 MHz | Adds alien crosstalk limits |
| Not defined by TIA | Cat7 | Class F | 600 MHz | ISO/IEC only, pair-shielded |
| Not defined by TIA | Cat7A | Class FA | 1000 MHz | ISO/IEC only, pair-shielded |
| Cat8 (8.1 equivalent) | Cat8.1 | Class I | 2000 MHz | RJ45-compatible interface |
| Not defined by TIA | Cat8.2 | Class II | 2000 MHz | Non-RJ45 interface |

**Notes:**

- Cat5e was introduced around 2001, Cat6 around 2002, Cat6A around 2008, and Cat8 around 2016. All are now consolidated in the ANSI/TIA-568.2 series (currently the -D edition, with later revisions possible).
- Cat7/7A and Cat8.2 are ISO/IEC classifications. Cat8 as defined by TIA corresponds to ISO/IEC Cat8.1 and Class I.
- A category rating is a *performance* class. Cat5e, Cat6, and Cat6A may be unscreened or screened. Cat7, Cat7A, and Cat8 require pair-level and/or overall shielding by construction.

### Bandwidth Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 400" width="960" height="400" font-family="Arial, Helvetica, sans-serif" role="img" aria-label="Specified bandwidth by cable category (svg_diagram)">
<title>Specified Bandwidth by Cable Category (svg_diagram)</title>
<rect width="960" height="400" fill="#ffffff" />
<text x="480" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Specified Bandwidth by Cable Category (svg_diagram)</text>
<g stroke="#d0d5dd" stroke-width="1">
<line x1="170" y1="50" x2="170" y2="310" />
<line x1="345" y1="50" x2="345" y2="310" />
<line x1="520" y1="50" x2="520" y2="310" />
<line x1="695" y1="50" x2="695" y2="310" />
<line x1="870" y1="50" x2="870" y2="310" />
</g>
<g font-size="14" fill="#111111" text-anchor="end">
<text x="160" y="79">Cat5e (Class D)</text>
<text x="160" y="121">Cat6 (Class E)</text>
<text x="160" y="163">Cat6A (Class EA)</text>
<text x="160" y="205">Cat7 (Class F)</text>
<text x="160" y="247">Cat7A (Class FA)</text>
<text x="160" y="289">Cat8 (Class I/II)</text>
</g>
<rect x="170" y="60" width="35" height="28" fill="#2b6cb0" />
<rect x="170" y="102" width="87.5" height="28" fill="#2b6cb0" />
<rect x="170" y="144" width="175" height="28" fill="#2b6cb0" />
<rect x="170" y="186" width="210" height="28" fill="#dd6b20" />
<rect x="170" y="228" width="350" height="28" fill="#dd6b20" />
<rect x="170" y="270" width="700" height="28" fill="#2b6cb0" />
<g font-size="13" fill="#111111">
<text x="213" y="79">100 MHz</text>
<text x="265" y="121">250 MHz</text>
<text x="353" y="163">500 MHz</text>
<text x="388" y="205">600 MHz</text>
<text x="528" y="247">1000 MHz</text>
<text x="878" y="289" text-anchor="start">2000 MHz</text>
</g>
<g font-size="12" fill="#333333" text-anchor="middle">
<text x="170" y="328">0</text>
<text x="345" y="328">500</text>
<text x="520" y="328">1000</text>
<text x="695" y="328">1500</text>
<text x="870" y="328">2000 MHz</text>
</g>
<rect x="250" y="350" width="16" height="14" fill="#2b6cb0" />
<text x="272" y="362" font-size="12" fill="#111111">Defined by TIA and ISO/IEC</text>
<rect x="520" y="350" width="16" height="14" fill="#dd6b20" />
<text x="542" y="362" font-size="12" fill="#111111">Defined by ISO/IEC only</text>
</svg>

### Performance Summary

| Parameter | Cat5e | Cat6 | Cat6A | Cat7 / 7A | Cat8 |
| --- | --- | --- | --- | --- | --- |
| Frequency range | 1–100 MHz | 1–250 MHz | 1–500 MHz | 1–600 / 1000 MHz | 1–2000 MHz |
| Typical maximum channel | 100 m | 100 m | 100 m | 100 m | 30 m |
| Typical conductor gauge | AWG 24 | AWG 23–24 | AWG 22–23 | AWG 22–23 | AWG 22–24 |
| Typical construction | U/UTP, F/UTP, SF/UTP | U/UTP, F/UTP, SF/UTP | U/UTP, F/UTP, U/FTP, S/FTP | S/FTP, F/FTP | U/FTP, F/UTP (8.1); F/FTP, S/FTP (8.2) |
| Alien crosstalk spec | None | None | Yes | Inherent in shielding | Inherent in shielding |
| Typical outer diameter | About 5 mm | About 6 mm | About 7–9 mm | About 7–9 mm | About 8–10 mm |
| Typical interface | RJ45 | RJ45 | RJ45 | TERA, GG45, ARJ45 | RJ45 (8.1); TERA, GG45 (8.2) |
| Top-rated Ethernet | 1000BASE-T, 2.5GBASE-T | 5GBASE-T, 10GBASE-T (short) | 10GBASE-T (100 m) | 10GBASE-T | 25/40GBASE-T |

Diameters and gauges are typical, vendor-specific values. Always check the datasheet. All categories share the same maximum DC conductor resistance of roughly 9.38 Ω per 100 m at 20 °C in horizontal cable.

### Category Details

#### Cat5e

- **Role:** the baseline for modern Ethernet. It carries 100BASE-TX over two pairs and 1000BASE-T over four pairs.
- **Construction:** usually four pairs of AWG 24 solid conductors. It is available unscreened, foil-screened, or braid-and-foil screened. Many industrial 2-pair and 4-pair cables are specified to Cat5e-level performance.
- **Limitations:** modest NEXT margin, no alien crosstalk specification, and little headroom beyond 1 Gbit/s. 2.5GBASE-T is defined on Cat5e (Class D) channels up to 100 m.
- **Industrial fit:** sufficient for most 100 Mbit/s industrial Ethernet, which is why industrial "Cat5e" cable is so common on machines.

#### Cat6

- **Role:** adds NEXT and return loss margin and doubles the specified bandwidth to 250 MHz.
- **Construction:** tighter twisting, often a cross-filler (spline) to hold pair spacing, and AWG 23–24 conductors. The cable is slightly larger and stiffer than Cat5e.
- **Applications:** 1000BASE-T with margin, 2.5G/5GBASE-T, and 10GBASE-T over limited distances (commonly cited as 37–55 m, depending on alien crosstalk conditions and testing). [Inference: reach depends on installation and bundling.]
- **Industrial fit:** useful where a Gigabit link needs headroom for noise or aging connectors.

#### Cat6A

- **Role:** supports 10GBASE-T over the full 100 m channel by specifying performance to 500 MHz and including alien crosstalk limits.
- **Construction:** larger diameter and heavier than Cat6. U/UTP versions use a larger geometry to cut alien crosstalk. Screened versions (F/UTP, U/FTP, S/FTP) shrink the diameter and improve bundling.
- **Industrial fit:** the usual choice for 4-pair backbone and gigabit field links where future multi-gigabit capability, PoE heating, or dense bundling matters. M12 X-coded connectors carry Cat6A performance in IP67 form.

#### Cat7 and Cat7A

- **Role:** ISO/IEC-only categories (Class F at 600 MHz and Class FA at 1000 MHz) built around individually screened pairs with an overall screen (S/FTP or F/FTP).
- **Interfaces:** the full Class F/FA channel performance requires non-RJ45 connectors (TERA, GG45, ARJ45). An RJ45-terminated Cat7 cable gives Cat6A-class channel performance at best.
- **Notes:** the pair screens give excellent internal crosstalk and alien crosstalk performance. Cat7/7A are now less commonly deployed than Cat6A and Cat8, and TIA never recognized them.
- **Industrial fit:** niche, in cases where ISO-based specifications require Class F/FA, or where separate services per pair were historically desired.

#### Cat8 (8.1 and 8.2)

- **Role:** supports 25GBASE-T and 40GBASE-T on short channels.
- **Length limit:** the channel is limited to 30 m with at most two connectors. A typical partition is a permanent link of about 24 m plus patch cords, though the exact split varies by standard edition and vendor.
- **Cat8.1 / Class I:** U/FTP or F/UTP cable with a backward-compatible RJ45 interface.
- **Cat8.2 / Class II:** F/FTP or S/FTP cable with non-RJ45 connectors (TERA or GG45-style interfaces).
- **Construction:** the cable is always shielded and usually AWG 22–24 for low insertion loss. Cat8 cable is stiff and has a large bend radius.
- **Industrial fit:** mainly data-center-style top-of-rack links. Industrial use is rare except for very high-bandwidth short links, such as inside a cabinet or between adjacent cabinets.

### Representative Channel Limits

Channel limits are defined as formulas across frequency. The following 100 MHz values are widely cited headline numbers for Cat5e (Class D) and Cat6 (Class E) channels and are given for orientation only. Verify against the current standard edition.

| Parameter at 100 MHz (channel) | Cat5e | Cat6 |
| --- | --- | --- |
| Insertion loss (max) | 24.0 dB | 21.3 dB |
| NEXT (min) | 30.1 dB | 39.9 dB |
| PSNEXT (min) | 27.1 dB | 37.1 dB |
| Return loss (min) | 10.0 dB | 12.0 dB |

The most important derived figure is the attenuation-to-crosstalk ratio (ACR-N), the signal-to-noise headroom at the receiver:

$$\text{ACR-N} = \text{NEXT} - \text{IL}$$

- Cat5e at 100 MHz: $30.1 - 24.0 = 6.1\ \text{dB}$
- Cat6 at 100 MHz: $39.9 - 21.3 = 18.6\ \text{dB}$

Cat6 therefore offers roughly 12 dB more crosstalk headroom than Cat5e at 100 MHz, which is why it tolerates marginal connectors and noisier installations better.

Return loss relates to the reflection coefficient $\Gamma$ at an impedance discontinuity:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}, \qquad RL = -20\log_{10}\left|\Gamma\right|$$

For a 100 Ω line meeting a 120 Ω discontinuity, $\Gamma = 20/220 \approx 0.091$, so $RL \approx 20.8\ \text{dB}$. Each category sets a return loss floor, so connectors, untwisted lengths, and crushed cable each consume part of the budget.

Cat6A, Cat7/7A, and Cat8 extend these limits to 500, 600/1000, and 2000 MHz respectively, with correspondingly tighter formulas. Consult the standard for the exact values.

### Signaling and Application Matrix

| Ethernet Standard | Pairs Used | Symbol Rate per Pair | Modulation | Minimum Cabling (IEEE 802.3 clause) | Reach |
| --- | --- | --- | --- | --- | --- |
| 100BASE-TX | 2 | 125 MBd | MLT-3 with 4B5B | Cat5e (Cat5 originally) | 100 m |
| 1000BASE-T | 4 | 125 MBd | PAM-5, full duplex | Cat5e | 100 m |
| 2.5GBASE-T | 4 | 200 MBd | PAM-16 | Cat5e | 100 m |
| 5GBASE-T | 4 | 400 MBd | PAM-16 | Cat6 | 100 m |
| 10GBASE-T | 4 | 800 MBd | PAM-16 | Cat6A | 100 m |
| 25GBASE-T | 4 | 2000 MBd | PAM-16 | Cat8 | 30 m |
| 40GBASE-T | 4 | 3200 MBd | PAM-16 | Cat8 | 30 m |

The Nyquist frequency of a baud rate $R_s$ gives the fundamental bandwidth the channel must carry:

$$f_N = \frac{R_s}{2}$$

For 10GBASE-T, $f_N = 800/2 = 400\ \text{MHz}$, and the standard requires channel characterization out to 500 MHz, which is why Cat6A is the minimum. For 40GBASE-T, $f_N = 3200/2 = 1600\ \text{MHz}$, within Cat8's 2000 MHz specification.

The theoretical capacity per pair and per direction follows the Shannon-Hartley relation:

$$C = B\log_2\left(1 + \text{SNR}\right)$$

With $B = 500\ \text{MHz}$ and an SNR of 30 dB (a linear ratio of 1000), $C \approx 500\times10^{6}\times 9.97 \approx 4.98\ \text{Gbit/s}$ per pair, or roughly 19.9 Gbit/s across four pairs. This idealized figure shows why wider bandwidth and better SNR (lower crosstalk and loss) directly raise the achievable data rate. Real systems operate well below this bound.

### Connectors and Interfaces

| Interface | Typical Category | Notes |
| --- | --- | --- |
| RJ45 (8P8C), IEC 60603-7 family | Cat5e, Cat6, Cat6A, Cat8.1 | Backward compatible between ratings. Channel performance equals the weakest component |
| TERA | Cat7, Cat7A, Cat8.2 | Not RJ45 compatible. Allows separate services per pair |
| GG45 / ARJ45 | Cat7, Cat7A, Cat8.2 | Backward compatible with RJ45 plugs at lower category in the GG45 family |
| M12 D-coded (4-pin) | Cat5e performance, 2 pairs | 100 Mbit/s industrial Ethernet |
| M12 X-coded (8-pin) | Cat6A performance, 4 pairs | Up to 10 Gbit/s in IP65/67 housings |
| M8, push-pull RJ45, IP67 RJ45 | Typically Cat5e or Cat6 | Common on machine devices and sensors |

**Key interoperability rule:** an RJ45 plug on a Cat7 cable, or a Cat6A jack in a Cat5e path, does not raise the channel's class. Each component in the path determines the achievable class, and the channel is certified only after testing.

### Alien Crosstalk and Bundling

- **Alien crosstalk (AXT)** is coupling between adjacent cables in a bundle or tray. Unlike internal crosstalk, digital signal processing in transceivers cannot cancel it, so it must be controlled by cable construction.
- **Cat6A** adds explicit alien crosstalk limits (PSANEXT and PSAACRF). Unscreened Cat6A achieves compliance with a larger diameter and increased pair separation.
- **Screened Cat6A, Cat7/7A, and Cat8** reduce alien crosstalk through foil and braid. The screen only works if its termination provides continuous shield contact at every connector.
- Dense industrial cable trays and cabinet bundles benefit from screened cable, because alien crosstalk and external EMI both shrink.

### Temperature, Length, and Derating

Insertion loss rises with temperature because conductor resistance and dielectric loss increase. A commonly used approximation is:

$$IL_T = IL_{20}\left(1 + k\,\Delta T\right)$$

with $k \approx 0.004$ per °C for unscreened cable (and a smaller value, around 0.002 per °C, for screened cable) in the 20–40 °C range. [Inference: coefficients vary by standard edition and construction.]

**Worked example.** For a Cat6 channel with 21.3 dB at 100 MHz and 20 °C, operating at 40 °C unscreened ($\Delta T = 20$):

$$IL_{40} \approx 21.3 \times (1 + 0.004 \times 20) = 21.3 \times 1.08 \approx 23.0\ \text{dB}$$

The ACR-N headroom falls from 18.6 dB to roughly $39.9 - 23.0 = 16.9\ \text{dB}$.

Practical consequences in industrial settings:

- Hot control cabinets, sun-exposed runs, and bundles with PoE heating reduce the maximum usable length. Datasheets specify derating curves.
- Flexible, stranded patch cords have higher attenuation than solid horizontal cable. Keep the total cord length within the standard's allowance, or derate the permanent link accordingly.
- Cat8 is restricted to 30 m because its bandwidth requires low-loss construction that cannot be extended further.

### Power over Ethernet

PoE sends DC power over the same pairs that carry data. Conductor gauge, temperature, and bundling matter because current heats the cable and increases insertion loss.

| IEEE Standard | Type | Typical PSE Power | Typical PD Power |
| --- | --- | --- | --- |
| 802.3af | Type 1 | 15.4 W | 12.95 W |
| 802.3at | Type 2 | 30 W | 25.5 W |
| 802.3bt | Type 3 | 60 W | 51 W |
| 802.3bt | Type 4 | 90 W | 71.3 W |

The power lost in the cable is the I²R loss across the conductor loop:

$$P_{loss} = I^2 R_{loop}$$

and the power available at the powered device is $P_{PD} = P_{PSE} - P_{loss}$.

Guidance:

- Cat5e is acceptable for lower-power PoE.
- Cat6A and larger gauges (AWG 22–23) are preferred for Type 3 and Type 4 power, especially in large bundles. TIA TSB-184-A provides bundle-size and temperature-rise guidance.
- Avoid copper-clad aluminium (CCA) cable. Its resistance is higher, it is not accepted by structured-cabling standards, and it overheats under PoE.

### Industrial Ethernet Considerations

- **Two-pair vs four-pair:** 100 Mbit/s protocols need two pairs (M12 D-coded, star-quad cable). Gigabit and above need all four pairs (M12 X-coded or RJ45).
- **Mechanical classes:** industrial cable is also classified by mechanical load (fixed, flexible, continuous motion). A cable rated Cat6A may still fail in a drag chain unless it uses fine-stranded conductors, a flex-rated jacket, and a suitable braid.
- **Environmental classification:** the MICE scheme (Mechanical, Ingress, Climatic/chemical, Electromagnetic; each graded 1 to 3) guides the choice of jacket, screening, and connector rating.
- **Protocol guidance:** PROFINET installation guidelines specify Cat5 or better cable by mechanical type. ODVA media guidelines for EtherNet/IP require Cat5e or better and recommend shielded cable in industrial environments. Always consult the current protocol-organization guidelines.
- **Category is not immunity:** a Cat6A U/UTP cable has more crosstalk margin than Cat5e F/UTP, but it offers less protection against external EMI such as variable-frequency drives. In harsh EMI zones, choose the screening construction first, then the category.

### Testing and Certification

Field certification verifies that an installed link meets the target class. Testers are graded by accuracy level, commonly mapped to ISO/IEC 61935-1 levels:

| Tester Level | Typical Range |
| --- | --- |
| Level III | Up to 100 MHz (Class D) |
| Level IIIe | Up to 250 MHz (Class E / Cat6) |
| Level IV | Up to 500–600 MHz (Class EA, F) |
| Level V | Up to 1000 MHz (Class FA) |
| Level VI | Up to 2000 MHz (Class I/II) |

This mapping is a simplified orientation. Verify the exact level required by the standard edition being used.

Typical measurements: wire map, length, propagation delay and delay skew, insertion loss, NEXT, PSNEXT, ACR-F, PSACR-F, ACR-N, return loss, DC loop resistance, and, for screened systems, shield continuity and balance (TCL, ELTCTL). Cat6A systems may also need alien crosstalk sampling.

### Selection Guide

```mermaid
flowchart TD
    A["Define required data rate, reach, PoE level, and environment"] --> B{"Data rate"}
    B -- "100 Mbit/s on 2 pairs: PROFINET, EtherNet/IP, EtherCAT" --> C["Cat5e performance is sufficient. Choose screening by EMI level"]
    B -- "1 Gbit/s" --> D["Cat5e minimum. Cat6 for headroom"]
    B -- "2.5 or 5 Gbit/s" --> E["Cat6 or Cat6A. Check alien crosstalk and bundle size"]
    B -- "10 Gbit/s over up to 100 m" --> F["Cat6A or better"]
    B -- "25 or 40 Gbit/s up to 30 m" --> G["Cat8"]
    C --> H{"High PoE, hot bundles, or future upgrade?"}
    D --> H
    H -- "Yes" --> F
    H -- "No" --> I["Keep selected category"]
    E --> J["Confirm connectors, bonding, and certification"]
    F --> J
    G --> J
    I --> J
```

### Common Pitfalls

- **Mixing component ratings:** a single Cat5e jack or cord in a Cat6A channel limits the whole channel to Cat5e performance.
- **Marketing labels:** "Cat7 RJ45" cabling is commonly Cat6A-class in channel performance. Confirm the channel class from certification results.
- **Unrated or counterfeit cable:** copper-clad aluminium and thin conductors pass casual checks but fail attenuation and PoE tests.
- **Excess untwist at terminations:** it degrades NEXT and return loss and wastes the category's margin.
- **Crushed or tightly cinched cable:** geometry deformation breaks the controlled impedance.
- **Ignoring shield termination:** screened categories only deliver their immunity when the shield is bonded through every connector and coupler.
- **Using fixed-installation cable in motion:** solid-conductor horizontal cable fatigues and breaks. Use flexible industrial cable for movement.
- **Overlooking length derating:** stranded cords and high ambient temperatures reduce usable channel length.

**Example**

The following Python script computes the Nyquist frequency of several Ethernet physical layers and compares it with the specified bandwidth of the cabling category the corresponding IEEE 802.3 clause requires. It also computes the ACR-N headroom for the Cat5e and Cat6 channels at 100 MHz. All values are the representative numbers quoted above.

```python
CAT_BW_MHZ = {"Cat5e": 100, "Cat6": 250, "Cat6A": 500, "Cat7": 600,
              "Cat7A": 1000, "Cat8": 2000}

# name, symbol rate (MBd per pair), minimum category per IEEE 802.3
LINKS = [
    ("100BASE-TX", 125, "Cat5e"),
    ("1000BASE-T", 125, "Cat5e"),
    ("2.5GBASE-T", 200, "Cat5e"),
    ("5GBASE-T", 400, "Cat6"),
    ("10GBASE-T", 800, "Cat6A"),
    ("25GBASE-T", 2000, "Cat8"),
    ("40GBASE-T", 3200, "Cat8"),
]

for name, rs, cat in LINKS:
    nyq = rs / 2.0                    # Nyquist frequency in MHz
    bw = CAT_BW_MHZ[cat]
    pct = 100.0 * nyq / bw
    print(f"{name:<11}{rs:>5} MBd {nyq:>8.1f} MHz  {cat:<6}{bw:>5} MHz {pct:>6.1f} %")

# ACR-N headroom at 100 MHz (channel): NEXT - IL
CHANNEL_100MHZ = {"Cat5e": (30.1, 24.0), "Cat6": (39.9, 21.3)}
for cat, (next_db, il_db) in CHANNEL_100MHZ.items():
    print(f"{cat} ACR-N @100 MHz = {next_db - il_db:.1f} dB")
```

**Output**



```
100BASE-TX   125 MBd     62.5 MHz  Cat5e   100 MHz   62.5 %
1000BASE-T   125 MBd     62.5 MHz  Cat5e   100 MHz   62.5 %
2.5GBASE-T   200 MBd    100.0 MHz  Cat5e   100 MHz  100.0 %
5GBASE-T     400 MBd    200.0 MHz  Cat6    250 MHz   80.0 %
10GBASE-T    800 MBd    400.0 MHz  Cat6A   500 MHz   80.0 %
25GBASE-T   2000 MBd   1000.0 MHz  Cat8   2000 MHz   50.0 %
40GBASE-T   3200 MBd   1600.0 MHz  Cat8   2000 MHz   80.0 %
Cat5e ACR-N @100 MHz = 6.1 dB
Cat6 ACR-N @100 MHz = 18.6 dB
```

The output shows that each Ethernet generation consumes most of its category's specified bandwidth. For 25GBASE-T, the standard requires characterization well beyond the Nyquist frequency, which is why a Cat7A-class bandwidth alone is not the requirement. The ACR-N figures confirm that Cat6 has about 12 dB more headroom than Cat5e at 100 MHz.

**Key Points**

- A **category** rates component performance, and a **class** rates an installed channel. The channel is limited by its weakest component and by workmanship.
- Bandwidth steps: Cat5e 100 MHz, Cat6 250 MHz, Cat6A 500 MHz, Cat7 600 MHz, Cat7A 1000 MHz, and Cat8 2000 MHz.
- Cat7/7A are ISO/IEC-only, and full performance needs non-RJ45 connectors. Cat8 is limited to a 30 m channel.
- Cat6A is the first category with alien crosstalk limits, and it supports 10GBASE-T over 100 m.
- Cat8 and Cat7 are always shielded. Lower categories may be unscreened or screened, and category does not equal EMI immunity.
- Most industrial Ethernet at 100 Mbit/s needs only Cat5e-level performance on two pairs. Higher categories matter for gigabit and above, PoE, and future-proofing.
- Temperature, stranding, and bundling reduce usable length and margin. Always verify datasheets and certify installed links.
- Behavior and reach limits vary by cable, connector, and installation, so confirm against test results.

**Conclusion**

Cable categories form a ladder of increasing bandwidth and tighter electrical limits, from Cat5e through Cat8. In industrial networks, the best choice combines the category required by the data rate and PoE load with the screening, mechanical, and environmental construction needed on the plant floor. Selecting matched components, terminating shields correctly, and certifying the installed channel determines the real-world performance.

**Related Topics**

- Twisted pair construction and shielding (U/UTP, F/UTP, S/FTP, SF/UTP)
- M12 D-coded and X-coded connectors and IP67 RJ45 interfaces
- Shield termination, grounding, and equipotential bonding
- Cable certification and testing (TIA-1152-A, IEC 61935-1)
- Power over Ethernet (IEEE 802.3af/at/bt) heating and bundle derating
- Multi-gigabit Ethernet (2.5G/5G/10GBASE-T) in industrial networks
- Fiber optic cabling for long distances and EMI immunity
- Single Pair Ethernet (10BASE-T1L, 100BASE-T1, 1000BASE-T1) and Ethernet-APL
- Cable segregation, tray design, and routing in control cabinets
- Flexible and drag-chain cable selection for machinery