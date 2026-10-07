## RFID and NFC in Industrial Systems


### Overview and Scope

Radio-Frequency Identification (RFID) is a family of wireless technologies in which a **reader** (interrogator) uses radio waves to identify, and optionally read or write data on, a **tag** (transponder) without line of sight. Near Field Communication (NFC) is a short-range subset of 13.56 MHz HF RFID. It is standardized so that one device can act as a reader/writer, a card, or a peer.

In industrial networks these technologies serve as the **identification and mobile-data layer** of the plant. They bind physical objects (workpieces, carriers, pallets, tools, containers, people, devices) to digital records in PLCs, MES, WMS and ERP systems.

Typical roles:

- **Traceability:** genealogy of products and lots, serialization, track-and-trace.
- **Process control:** the tag acts as a mobile database on a workpiece carrier, holding recipe, variant and process status.
- **Error-proofing (poka-yoke):** verifying that the correct part, tool or fixture is at the correct station.
- **Intralogistics:** dock-door verification, pallet and container identification, returnable transport item management.
- **Asset and maintenance management:** tools, molds, gas cylinders, valves, calibration status.
- **Commissioning and service:** NFC parameterization of field devices, digital nameplates, battery-free configuration.
- **Access control and safety:** personnel badges, coded safety interlock actuators.

### Comparison with Other Identification Technologies

| Attribute | 1D/2D Barcode, Data Matrix | Passive RFID (LF/HF/UHF) | NFC | Active RFID / RTLS (BLE, UWB, 2.4 GHz) |
| --- | --- | --- | --- | --- |
| Line of sight | Required (optical) | Not required | Not required | Not required |
| Writable | No (printed or marked) | Yes (typically) | Yes | Yes |
| Multi-tag reading | Limited (imager-based) | Yes (anti-collision) | Limited, usually one at a time | Yes |
| Typical range | cm to several m | cm to about 10+ m | up to about 4 cm (practical up to about 10 cm) | 10 m to 100+ m |
| Power at tag | None | Harvested from reader field | Harvested from reader field | Battery |
| Sensitivity | Dirt, abrasion, coatings | Metal, liquids, EMI (varies by band) | Metal, close coupling needed | Battery life, infrastructure cost |
| Typical use | Cheap item marking | Logistics, WIP, assets | Commissioning, authentication | Continuous location, yards, large assets |

RFID is generally a **zone or choke-point identification** technology (the tag is known to be in a read zone). A Real-Time Locating System (RTLS) provides **continuous position estimates**. Many plants combine both.

### RFID Fundamentals

#### System Components

- **Tag:** an antenna plus a chip (IC) with memory, or a chipless/printed variant. It may include a sensor, a battery, or an I2C/SPI interface (dual-interface NFC tags).
- **Reader antenna:** a loop or coil for LF/HF, or a patch, dipole or panel antenna for UHF.
- **Reader/interrogator:** RF front end, modulator/demodulator, protocol engine, and a network interface (fieldbus, Ethernet, serial, IO-Link).
- **Controller or edge gateway:** a PLC, industrial PC or edge node that triggers reads and consumes results.
- **Middleware:** filtering, de-duplication, aggregation and event generation.
- **Enterprise systems:** MES, WMS, ERP, EPCIS repositories.

(svg_diagram) The diagram below shows the layered architecture and the typical interfaces between layers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="100%" role="img" aria-label="RFID system architecture (svg_diagram)">
<title>RFID System Architecture (svg_diagram)</title>
<rect x="0" y="0" width="820" height="300" fill="#ffffff" stroke="#b0bec5" />
<text x="410" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">RFID System Architecture (svg_diagram)</text>
<rect x="20" y="70" width="150" height="100" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="95" y="102" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Tag</text>
<text x="95" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Chip + antenna</text>
<text x="95" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">EPC / TID / user memory</text>
<rect x="230" y="70" width="150" height="100" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="305" y="102" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Antenna + Reader</text>
<text x="305" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">RF front end</text>
<text x="305" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Protocol engine</text>
<rect x="440" y="70" width="150" height="100" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="515" y="102" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">PLC / Edge</text>
<text x="515" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Handshake logic</text>
<text x="515" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Local filtering</text>
<rect x="650" y="70" width="150" height="100" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="725" y="102" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Middleware / MES</text>
<text x="725" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">EPCIS, WMS, ERP</text>
<text x="725" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Business events</text>
<line x1="170" y1="120" x2="228" y2="120" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="380" y1="120" x2="438" y2="120" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="590" y1="120" x2="648" y2="120" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" marker-start="url(#arr)" />
<text x="199" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">RF air interface</text>
<text x="199" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">ISO 14443 / 15693 / 18000-63</text>
<text x="409" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Fieldbus / Ethernet / IO-Link</text>
<text x="409" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">PROFINET, EtherNet/IP, LLRP</text>
<text x="619" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">TCP/IP, OPC UA, MQTT, REST</text>
<text x="619" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">EPCIS 2.0</text>
<rect x="20" y="245" width="780" height="36" rx="6" fill="#eceff1" stroke="#90a4ae" />
<text x="410" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Near-field (LF/HF): inductive coupling | Far-field (UHF): backscatter modulation</text>
</svg>

#### Operating Principles: Near-Field and Far-Field

RFID systems couple energy and data between reader and tag in one of two physical regimes. The boundary between them is approximately:

$$r_{nf} \approx \frac{\lambda}{2\pi}$$

| Band | Wavelength $\lambda$ | Boundary $r_{nf}$ | Regime in practice |
| --- | --- | --- | --- |
| 125 kHz | about 2400 m | about 382 m | Always near-field |
| 13.56 MHz | about 22.1 m | about 3.5 m | Always near-field (reads are well inside the boundary) |
| 866 MHz | about 0.346 m | about 5.5 cm | Far-field for practical distances |

**Near-field (inductive coupling, LF and HF).** The reader coil creates an alternating magnetic field. The tag coil forms a loosely coupled transformer with the reader coil. The on-axis field of a circular loop with $N$ turns, radius $R$ and current $I$ at distance $x$ is:

$$H(x) = \frac{N I R^2}{2\left(R^2 + x^2\right)^{3/2}}$$

The voltage induced in the tag coil is:

$$V_2 = \omega M I_1, \qquad M = k\sqrt{L_1 L_2}$$

Here $M$ is the mutual inductance and $k$ the coupling coefficient. The field falls off steeply beyond about one antenna radius, so HF read range is of the order of the reader antenna dimension.

The tag returns data by **load modulation**: it switches an internal load on and off, which modulates the reader's coil current. ISO/IEC 14443 uses an 847.5 kHz subcarrier ($13.56\,\text{MHz}/16$).

The tag resonant circuit is tuned to the carrier:

$$f_0 = \frac{1}{2\pi\sqrt{LC}}, \qquad B = \frac{f_0}{Q}$$

For example, a tag coil of $L = 2\,\mu\text{H}$ needs $C \approx 69\,\text{pF}$ for resonance at 13.56 MHz. A loaded quality factor of about 16 gives a bandwidth near 0.85 MHz, which is the same order as the subcarrier sidebands. A higher $Q$ extends range but constrains modulation bandwidth.

**Far-field (backscatter, UHF and microwave).** The reader radiates an electromagnetic wave. The tag antenna harvests a small portion of it to power the chip, and the chip changes its antenna impedance to modulate the reflected wave (backscatter). Free-space propagation follows the Friis equation:

$$P_r = P_t G_t G_r \left(\frac{\lambda}{4\pi d}\right)^2$$

The round trip (reader to tag to reader) behaves like a radar link, so received backscatter power scales as $d^{-4}$.

#### Frequency Bands

| Band | Frequency | Key standards | Typical passive range | Typical strengths | Typical weaknesses |
| --- | --- | --- | --- | --- | --- |
| LF | 125–134.2 kHz | ISO/IEC 18000-2, ISO 11784/11785 | up to about 0.1–0.5 m | Tolerates metal and liquids better than HF/UHF, mature | Low data rate, large coils |
| HF | 13.56 MHz | ISO/IEC 14443, 15693, 18000-3, NFC Forum | about 0.1–1 m | Well-defined read zone, good read/write, NFC compatibility | Metal detunes antennas, limited range |
| UHF | 860–960 MHz (865–868 MHz EU, 902–928 MHz US) | ISO/IEC 18000-63, EPC Gen2 | about 1–10+ m | Long range, fast bulk reading | Reflections, absorption by water, orientation sensitivity |
| Microwave | 2.45 / 5.8 GHz | ISO/IEC 18000-4 | about 1–10 m (vendor dependent) | Small antennas | Strong absorption, niche use |
| Active (433 MHz, 2.4 GHz) | various | ISO/IEC 18000-7 (433 MHz) | tens of meters to 100+ m (vendor dependent) [Unverified] | Long range, sensing | Battery maintenance, cost |

Range values are indicative. Actual performance varies with tag design, antenna geometry, mounting surface, reader power, and environment.

#### Tag Classes

- **Passive:** no battery, powered by the reader field. This is the dominant industrial class.
- **Battery-assisted passive (BAP, semi-passive):** a battery powers the chip or sensors, but communication still uses backscatter. It gives better sensitivity and enables data logging such as temperature.
- **Active:** the tag has its own transmitter (beacon or transceiver). It offers long range and RTLS capability at the cost of battery management.

**Key Points**

- LF and HF use inductive coupling and are always near-field; UHF uses backscatter in the far-field.
- Range for HF is of the order of the antenna size; range for UHF is governed by the link budget.
- Frequency selection is dominated by the environment (metal, liquids), required range, and read-rate needs.

### Link Budget Engineering

#### UHF Forward-Link Limited Range

For a passive UHF tag, the **forward link** (reader to tag, powering the chip) typically limits range. [Inference: this holds for most modern reader and tag combinations because reader receivers are very sensitive.] The maximum free-space distance at which the tag receives enough power is:

$$d_{max} = \frac{\lambda}{4\pi}\sqrt{\frac{P_{EIRP}\, G_{tag}\, \tau}{P_{th}}}$$

where $P_{EIRP}$ is the effective isotropic radiated power, $G_{tag}$ the tag antenna gain (linear), $\tau$ the power transmission coefficient (impedance match between antenna and chip), and $P_{th}$ the chip's turn-on power threshold. ERP and EIRP relate by $P_{EIRP} = 1.64\,P_{ERP}$ (a 2.15 dB difference).

**Example**

Reader operating at 866 MHz with 2 W ERP, tag antenna gain 1.5 (linear), $\tau = 0.8$, chip sensitivity of $-18\,\text{dBm}$ ($15.85\,\mu\text{W}$):

- $\lambda = c/f \approx 0.346\,\text{m}$, so $\lambda/4\pi \approx 0.02755\,\text{m}$
- $P_{EIRP} = 2 \times 1.64 = 3.28\,\text{W}$
- Inside the square root: $\dfrac{3.28 \times 1.5 \times 0.8}{15.85\times10^{-6}} \approx 2.48\times10^{5}$, whose square root is about 498

**Output**

$$d_{max} \approx 0.02755 \times 498 \approx 13.7\ \text{m}$$

This is a theoretical free-space figure. Real installations typically see much shorter and less uniform ranges because of multipath, detuning by the mounting material, polarization mismatch, and tag orientation. Chip sensitivity values are vendor dependent [Unverified for any specific product].

#### HF Link Considerations

- Coupling coefficient $k$ falls rapidly with distance and with lateral or angular misalignment between coils.
- A tag at the edge of the reader antenna's field sees mainly the tangential component of $H$, which can create read **null zones** in the center plane of a coil. Multi-antenna layouts or larger loops compensate.
- Nearby conductive materials produce eddy currents that detune the coil and reduce $Q$. Ferrite shielding layers behind the antenna or tag restore performance on metal surfaces.

#### Polarization, Multipath and Detuning (UHF)

- **Polarization loss** between two linearly polarized antennas rotated by $\theta$ is $PLF = \cos^2\theta$.
- A **circularly polarized** reader antenna talking to a **linearly polarized** tag loses a fixed 3 dB ($PLF = 0.5$) but is insensitive to tag rotation. This is the common choice for random tag orientation.
- **Multipath** (reflections from metal structures, floors, racks) creates constructive and destructive interference, producing read nulls at specific distances. Small repositioning of the tag or antenna can change read results significantly.
- **Detuning:** metal, water-containing materials, and plastics with high permittivity shift the tag antenna resonance. Choose tags designed for the substrate (on-metal tags, spacers, foam-backed tags, liquid-container tags).

#### Regulatory Frameworks

- **UHF Europe:** ETSI EN 302 208 (865–868 MHz), power limits expressed in ERP, listen-before-talk and channelization rules.
- **UHF US:** FCC Part 15 (902–928 MHz), frequency hopping, up to 4 W EIRP (36 dBm).
- **HF:** 13.56 MHz ISM band, FCC Part 15.225, ETSI EN 300 330 (short-range devices below 30 MHz).
- **LF:** ETSI EN 300 330 and national rules.
- Other regions (for example Japan, China, Korea) use different UHF channel plans. Verify the current national regulation before deployment [Unverified for any specific jurisdiction].
- **Coexistence:** EU 865–868 MHz sits next to the EU868 sub-GHz IoT band (for example LoRaWAN channels). Strong adjacent transmitters can desensitize readers. [Inference: coexistence issues depend on antenna separation, filtering, and duty cycles.]

### Air Interface Standards and Protocol Stack

| Standard | Scope |
| --- | --- |
| ISO/IEC 18000 series | Air interface families: -2 (LF), -3 (HF), -4 (2.45 GHz), -6 and -63 (UHF), -7 (433 MHz active) |
| ISO/IEC 18000-63 / EPCglobal UHF Gen2 (v2) | Passive UHF air interface, including optional security features |
| ISO/IEC 14443 (Types A and B) | Proximity cards, about 10 cm, 106–848 kbps |
| ISO/IEC 15693 | Vicinity cards, up to about 1 m with suitable readers, about 26.48 kbps (high data rate mode) |
| ISO/IEC 11784/11785 | LF animal identification, 134.2 kHz |
| ISO/IEC 18092 / 21481 | NFCIP-1 and NFCIP-2 (NFC) |
| NFC Forum specifications | NDEF, Digital Protocol, Activity, LLCP, SNEP, tag types, Record Type Definitions |
| ISO/IEC 29167 series | Air-interface cryptographic suites (for example AES-128 in part 10) |
| ISO/IEC 15961, 15962, 15963 | Data protocol, data encoding rules, unique tag identification |
| ISO 17363–17367 | RFID for supply chain applications (freight containers, returnable transport items, transport units, product packaging, product tagging) |
| EPC Tag Data Standard (TDS) | EPC encodings (SGTIN, SSCC, GRAI, GIAI, GID) |
| LLRP (Low Level Reader Protocol) | Reader control and tag report interface (commonly TCP port 5084) |
| EPCIS (ISO/IEC 19987), CBV (ISO/IEC 19988) | Business event capture and sharing |
| OPC UA Companion Specification for AutoID (OPC 30140) | Information model for identification devices |

#### UHF EPC Gen2 (ISO/IEC 18000-63)

**Forward link (reader to tag).** Pulse-Interval Encoding (PIE) with amplitude shift keying (DSB-ASK, SSB-ASK, or PR-ASK). The reference time interval **Tari** ranges from 6.25 to 25 µs.

**Reverse link (tag to reader).** Backscatter with FM0 or Miller-modulated subcarrier (M = 2, 4, 8). The backscatter link frequency is:

$$BLF = \frac{DR}{TRcal}, \qquad R_{tag} = \frac{BLF}{M}$$

where $DR$ is the divide ratio (8 or 64/3) and $TRcal$ the tag-to-reader calibration interval. BLF ranges from 40 kHz to 640 kHz.

**Example:** $DR = 64/3$, $TRcal = 66.7\,\mu\text{s}$ gives $BLF \approx 320\,\text{kHz}$. With Miller $M = 4$ the tag data rate is $R_{tag} \approx 80\,\text{kbps}$.

Higher $M$ improves noise robustness (useful in dense, noisy environments) at the cost of data rate.

**Memory banks.**

| Bank | Content |
| --- | --- |
| Reserved | Kill password and access password (32 bits each) |
| EPC | CRC-16, Protocol Control (PC) bits, EPC identifier |
| TID | Manufacturer and model identifier; the first byte is the allocation class identifier (E2h for ISO/IEC 15963-style identification) |
| User | Optional user data, size varies with chip |

**Core commands.** Select, Query, QueryRep, QueryAdjust, ACK, NAK, Req_RN, Read, Write, Kill, Lock, Access, BlockWrite, BlockErase.

**Sessions and flags.** Gen2 defines four sessions (S0–S3) and an inventoried flag (A or B) per session. Sessions let multiple readers inventory the same tag population without disturbing each other. Choosing session and target determines whether a tag is re-read repeatedly or once per population pass.

**Lock states.** Memory can be unlocked, locked (password required), permalocked, or permanently locked. Permanent locks are irreversible, so verify before commissioning production tags.

**Dense Reader Mode (DRM).** Channelizes readers and tag backscatter so that many readers can operate close together without drowning out tag replies.

#### HF Protocols

- **ISO/IEC 14443 Type A:** bit-oriented collision resolution with UID cascade levels (single 4-byte, double 7-byte, triple 10-byte UID). Used by many NFC and smartcard-class tags.
- **ISO/IEC 14443 Type B:** slotted-ALOHA style anti-collision.
- **ISO/IEC 15693:** vicinity tags, 64-bit UID beginning with E0, followed by a manufacturer code. Anti-collision with 1-slot or 16-slot inventory. Common for industrial read/write heads and tool identification because of larger read distance compared with 14443.

#### LF Protocols

Simple half-duplex (HDX) or full-duplex (FDX) protocols such as FDX-B for animal ID, with small fixed-ID tags or low-capacity read/write tags. Many LF identifiers are read-only IDs with no cryptographic protection and are therefore trivially cloneable.

### Anti-Collision

When several tags are in the field, they must not all reply at once. The principal approaches are:

- **Framed Slotted ALOHA (Gen2 Q-algorithm):** the reader announces $2^Q$ slots. Each tag picks a random slot. The reader adapts $Q$ on the basis of empty slots and collisions.
- **Binary tree and bitwise arbitration:** used in ISO/IEC 14443-A and some LF/HF systems. The reader narrows the UID space bit by bit.
- **Slotted ALOHA (ISO/IEC 15693, ISO/IEC 14443-B):** slot markers organize replies.

For a frame with $L$ slots and $N$ tags, the expected fraction of slots with exactly one reply (successful singulations) is:

$$S = \frac{N}{L}\, e^{-N/L}$$

This is maximized at $L = N$, giving $S = 1/e \approx 0.368$. In Gen2 terms the optimum is $Q \approx \log_2 N$. Real throughput is lower because of reader/tag command overhead and timing.

```mermaid
sequenceDiagram
    participant R as Reader
    participant A as Tag A
    participant B as Tag B
    R->>A: Select (optional mask on EPC or TID)
    R->>B: Select (optional mask on EPC or TID)
    R->>A: Query (Q=1, session S1, target A)
    R->>B: Query (Q=1, session S1, target A)
    Note over A,B: Each tag draws a random slot counter
    A-->>R: RN16 (slot counter reached zero)
    R->>A: ACK with RN16
    A-->>R: PC + EPC + CRC-16
    Note over A: Inventoried flag flips from A to B
    R->>B: QueryRep
    B-->>R: RN16
    R->>B: ACK with RN16
    B-->>R: PC + EPC + CRC-16
```

Behavior of session persistence and flag timing varies by chip and reader firmware. Verify against the datasheets of the specific products.

### Tag Memory and Data Models

#### Memory Technologies

| Technology | Typical write endurance | Typical retention | Notes |
| --- | --- | --- | --- |
| EEPROM | about $10^5$–$10^6$ cycles | about 10–50 years | Dominant; slower writes, higher write power |
| FRAM | about $10^{10}$ cycles or more | about 10+ years | Fast writes, low write energy, suited for frequent updates in WIP tracking |

Figures are indicative and vary by vendor [Unverified]. Check the datasheet for the chip in use.

#### Data-on-Tag versus ID-Only

- **ID-only:** the tag stores a unique identifier. All data lives in a backend database. This reduces tag cost and memory needs but requires reliable network connectivity at the point of read.
- **Data-on-tag (mobile data carrier):** the tag stores process data (variant, recipe, quality status, step history). This enables autonomous, decentralized production cells and robustness against network outages, but requires write reliability and a data-consistency strategy.

#### Write Integrity

A tag leaving the field mid-write can leave memory partially updated ("tearing"). Common mitigations:

- Write a record with a **CRC** (for example CRC-16) and a version or sequence counter.
- Use **double buffering**: write the new record to a spare block, verify, then flip a small commit flag.
- Read back and verify after every write in critical processes.
- Write at lower conveyor speeds or with stop-and-write stations. Writing generally needs more RF energy and time than reading.

Example data layout for a workpiece carrier on a 1 KB user memory:

| Offset | Field | Size |
| --- | --- | --- |
| 0x00 | Format version | 1 byte |
| 0x01 | Sequence counter | 2 bytes |
| 0x03 | Product variant ID | 2 bytes |
| 0x05 | Process step bitmask | 4 bytes |
| 0x09 | Quality flags | 1 byte |
| 0x0A | Lot or serial reference | 12 bytes |
| 0x16 | CRC-16 over bytes 0x00–0x15 | 2 bytes |

#### EPC Identifier Encodings

For UHF supply-chain and asset applications, the EPC bank holds standardized encodings:

| Scheme | Header (hex) | Use |
| --- | --- | --- |
| SGTIN-96 | 0x30 | Serialized trade item |
| SSCC-96 | 0x31 | Logistic unit (pallet, container) |
| GRAI-96 | 0x33 | Returnable asset |
| GIAI-96 | 0x34 | Individual asset (equipment, tools) |
| GID-96 | 0x35 | General identifier (manager number, object class, serial) |

An SGTIN-96 is laid out as: header (8 bits), filter (3 bits), partition (3 bits), company prefix and item reference (44 bits combined, split by the partition value), serial number (38 bits).

| Partition | Company prefix bits (digits) | Item reference bits (digits) |
| --- | --- | --- |
| 0 | 40 (12) | 4 (1) |
| 1 | 37 (11) | 7 (2) |
| 2 | 34 (10) | 10 (3) |
| 3 | 30 (9) | 14 (4) |
| 4 | 27 (8) | 17 (5) |
| 5 | 24 (7) | 20 (6) |
| 6 | 20 (6) | 24 (7) |

### NFC in Industrial Systems

#### Technology Basis

NFC operates at 13.56 MHz and builds on ISO/IEC 14443 (NFC-A and NFC-B), FeliCa (NFC-F), and ISO/IEC 15693 (NFC-V). Typical operating distance is up to about 4 cm. Data rates are 106, 212 and 424 kbps in NFC Forum specifications.

**Operating modes.**

- **Reader/writer:** a device (smartphone, handheld, fixed reader) reads and writes tags.
- **Peer-to-peer:** two NFC devices exchange data (via LLCP and SNEP).
- **Card emulation:** a device presents itself as a contactless card, for example for access control or payment.

**NFC Forum tag types.**

| Type | Basis | Example chip families |
| --- | --- | --- |
| 1 | Topaz | Legacy |
| 2 | ISO/IEC 14443-A, simple memory | MIFARE Ultralight, NTAG |
| 3 | FeliCa | FeliCa chips |
| 4 | ISO-DEP (ISO/IEC 14443-4) | DESFire-class, secure elements |
| 5 | ISO/IEC 15693 | Vicinity-class chips with NFC-V support |

#### NDEF Data Format

The NFC Data Exchange Format (NDEF) structures data into messages made of records. Each record has a header with flag bits (MB message begin, ME message end, CF chunk flag, SR short record, IL ID length present) and a Type Name Format (TNF) field.

| TNF | Meaning |
| --- | --- |
| 0 | Empty |
| 1 | Well-known (NFC Forum RTD) |
| 2 | MIME media type |
| 3 | Absolute URI |
| 4 | External type |
| 5 | Unknown |
| 6 | Unchanged (chunked) |
| 7 | Reserved |

For well-known URI records, a one-byte prefix code abbreviates common URI beginnings (0x01 `http://www.`, 0x02 `https://www.`, 0x03 `http://`, 0x04 `https://`).

#### Industrial NFC Use Cases

- **Device commissioning and parameterization:** sensors, drives, power supplies and lighting controllers with a dual-interface NFC tag can be configured wirelessly from a smartphone or handheld, sometimes without powering the main device. The NFC chip's I2C/SPI interface exposes a mailbox or shared memory to the host microcontroller.
- **Digital nameplate and documentation links:** an NDEF URI record points to manuals, spare-parts lists, or a device passport.
- **Service and maintenance:** technicians tap a device to read its serial number, firmware version and diagnostics log.
- **Authentication and anti-counterfeiting:** secure NFC tags provide cryptographic proof that a consumable, filter, cartridge or spare part is genuine.
- **Energy harvesting:** the field can power small sensors or a microcontroller. Available harvested power is on the order of a few mW up to roughly 15 mW depending on chip and field strength [Unverified; vendor dependent].

#### NFC Security Features

- Secure NFC tags provide a **Secure Unique NFC (SUN)** message: the tag generates a dynamic, cryptographically authenticated URL (for example AES-128 CMAC over a counter and UID) each time it is read, resisting simple cloning and replay.
- Originality signatures using elliptic-curve digital signatures allow verification that a tag is genuine.
- Legacy systems based on proprietary stream ciphers (for example MIFARE Classic Crypto1) are considered broken and should not be used for new security-relevant deployments.

**Key Points**

- NFC is HF RFID with standardized data formats (NDEF), tag types and device roles.
- In industry, NFC is primarily a **configuration, service and authentication** technology rather than a conveyor-speed identification technology.
- Dual-interface NFC tags make wireless parameterization of unpowered devices possible.

### Integration with Industrial Automation

#### Interfaces Between Reader and Controller

| Interface | Typical use | Notes |
| --- | --- | --- |
| PROFINET (PI Ident Profile) | Siemens and other PROFINET ecosystems | Standardized function blocks for reader commands and status |
| EtherNet/IP | Rockwell and CIP ecosystems | Typically implicit (cyclic) I/O plus explicit messaging |
| EtherCAT | High-speed motion and machine control | Vendor-specific mapping (for example mailbox/CoE) |
| Modbus TCP | Simple PLC and SCADA integration | Register-map based |
| IO-Link | Short-range sensor-level connection of HF read/write heads | Command exchange via cyclic process data and/or ISDU depending on the device [Unverified; device dependent] |
| Serial (RS-232/485) | Legacy | ASCII or binary protocol |
| LLRP / REST / MQTT | UHF readers to edge or middleware | Event streaming, configuration |
| OPC UA with AutoID Companion Specification | Vendor-neutral information model | Defines device types, scan methods, and scan-result events for identification devices |

Command semantics, process data layout, and handshake bits differ per manufacturer. Always use the vendor's function block library or device description file as the authoritative source.

#### Cyclic Handshake Pattern

Most fieldbus RFID read/write heads use a **command and status handshake** within the cyclic process image. The controller sets a command bit and parameters, the reader reports busy, then done or error, and the controller clears the command to return to idle.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Executing: Execute rising edge and reader not busy
    Executing --> Done: Reader reports Done
    Executing --> Error: Reader reports Error or timeout
    Done --> Idle: Execute cleared
    Error --> Idle: Execute cleared
```

**Example** (IEC 61131-3 Structured Text, generic handshake; adapt names and bit mappings to the vendor's process data definition):

```st
FUNCTION_BLOCK FB_RfidRead
VAR_INPUT
    Execute     : BOOL;
    Timeout     : TIME := T#500ms;
    Rdr_Busy    : BOOL;   (* status bits from the reader process image *)
    Rdr_Done    : BOOL;
    Rdr_Error   : BOOL;
END_VAR
VAR_OUTPUT
    Rdr_CmdRead : BOOL;   (* command bit to the reader *)
    Done        : BOOL;
    Error       : BOOL;
END_VAR
VAR
    state : INT := 0;     (* 0 idle, 1 waiting, 2 done, 3 error *)
    tmo   : TON;
END_VAR

CASE state OF
    0:  Done := FALSE;
        Error := FALSE;
        Rdr_CmdRead := FALSE;
        IF Execute AND NOT Rdr_Busy THEN
            Rdr_CmdRead := TRUE;
            state := 1;
        END_IF;
    1:  Rdr_CmdRead := TRUE;
        IF Rdr_Done THEN
            Rdr_CmdRead := FALSE;
            Done := TRUE;
            state := 2;
        ELSIF Rdr_Error OR tmo.Q THEN
            Rdr_CmdRead := FALSE;
            Error := TRUE;
            state := 3;
        END_IF;
    2, 3:
        IF NOT Execute THEN
            state := 0;
        END_IF;
END_CASE;

tmo(IN := (state = 1), PT := Timeout);
```

#### Dynamic Read Timing on Conveyors

When tags move through a read zone, the available dwell time must exceed the total transaction time:

$$t_{dwell} = \frac{L_{zone}}{v}, \qquad t_{total} = t_{setup} + \frac{8\,N_{bytes}}{R_{eff}} + t_{overhead}$$

**Example:** an HF read zone with effective length $L_{zone} = 60\,\text{mm}$ and a transaction needing about 50 ms (singulation, a 64-byte read at 26.48 kbit/s, which is roughly 19 ms of payload time, plus protocol overhead and controller latency). The maximum conveyor speed is:

$$v_{max} = \frac{L_{zone}}{t_{total}} = \frac{0.060}{0.050} = 1.2\ \text{m/s}$$

[Inference: timing overhead is reader dependent and must be measured in the actual installation.] Writing requires additional margin because it is slower than reading.

### Middleware and Data Processing

Raw reader output is noisy: duplicate reads, stray reads from neighboring zones, and intermittent drops. A middleware or edge layer typically performs:

1. **Filtering:** RSSI threshold, antenna or reader-zone filtering, EPC pattern filtering.
2. **De-duplication and smoothing:** time-window suppression and minimum-hit counts.
3. **Aggregation:** grouping tags into pallets, cases, and tool kits (parent/child relationships).
4. **Event generation:** converting reads into business events (for example "object X observed at location Y at time T").
5. **Publication:** pushing events to MES/WMS via REST, MQTT, OPC UA, or EPCIS capture interfaces.

EPCIS defines event types (object, aggregation, transaction, transformation, association) with "what, when, where, why" dimensions. EPCIS 2.0 adds JSON/JSON-LD and a REST-style API.

**Example** (Python, read-event debouncer with RSSI floor and minimum-hit confirmation):

```python
import time
from collections import OrderedDict

class ReadDebouncer:
    """Emit an EPC only after min_hits reads within window_s, then hold off repeats."""
    def __init__(self, holdoff_s=2.0, min_hits=2, window_s=0.5, max_entries=50_000):
        self.holdoff_s = holdoff_s
        self.min_hits = min_hits
        self.window_s = window_s
        self.max_entries = max_entries
        self.pending = {}               # epc -> (first_seen, hits)
        self.emitted = OrderedDict()    # epc -> last_emit_time

    def purge(self, now):
        stale = [e for e, (first, _) in self.pending.items() if now - first > self.window_s]
        for e in stale:
            del self.pending[e]

    def feed(self, epc, rssi_dbm, now=None, rssi_floor_dbm=-70):
        now = time.monotonic() if now is None else now
        if rssi_dbm < rssi_floor_dbm:
            return False
        last = self.emitted.get(epc)
        if last is not None and now - last < self.holdoff_s:
            return False
        first, hits = self.pending.get(epc, (now, 0))
        if now - first > self.window_s:
            first, hits = now, 0
        hits += 1
        if hits >= self.min_hits:
            self.pending.pop(epc, None)
            self.emitted[epc] = now
            self.emitted.move_to_end(epc)
            while len(self.emitted) > self.max_entries:
                self.emitted.popitem(last=False)
            return True
        self.pending[epc] = (first, hits)
        return False

d = ReadDebouncer(holdoff_s=2.0, min_hits=2)
events = [(0.00, "E1", -55), (0.10, "E1", -54), (0.20, "E1", -56),
          (0.30, "E2", -80), (2.50, "E1", -55), (2.60, "E1", -57)]
for t, epc, rssi in events:
    print(t, epc, d.feed(epc, rssi, now=t))
```

**Output**

```plaintext
0.0 E1 False
0.1 E1 True
0.2 E1 False
0.3 E2 False
2.5 E1 False
2.6 E1 True
```

**Example** (Python, SGTIN-96 decoder):

```python
PARTITION = {  # partition: (company_bits, item_bits, company_digits, item_digits)
    0: (40, 4, 12, 1), 1: (37, 7, 11, 2), 2: (34, 10, 10, 3), 3: (30, 14, 9, 4),
    4: (27, 17, 8, 5), 5: (24, 20, 7, 6), 6: (20, 24, 6, 7),
}

def decode_sgtin96(hex_epc: str) -> dict:
    v = int(hex_epc, 16)
    if v >> 88 != 0x30:
        raise ValueError("not an SGTIN-96 EPC")
    filter_value = (v >> 85) & 0x7
    partition = (v >> 82) & 0x7
    cp_bits, ir_bits, cp_digits, ir_digits = PARTITION[partition]
    company = (v >> (82 - cp_bits)) & ((1 \<\< cp_bits) - 1)
    item = (v \>\> 38) & ((1 << ir_bits) - 1)
    serial = v & ((1 << 38) - 1)
    cp_s, ir_s = str(company).zfill(cp_digits), str(item).zfill(ir_digits)
    return {"filter": filter_value, "company_prefix": cp_s, "item_ref": ir_s,
            "serial": serial, "uri": f"urn:epc:id:sgtin:{cp_s}.{ir_s}.{serial}"}

print(decode_sgtin96("3074257BF7194E4000001A85"))
```

**Output**

```plaintext
{'filter': 3, 'company_prefix': '0614141', 'item_ref': '812345', 'serial': 6789, 'uri': 'urn:epc:id:sgtin:0614141.812345.6789'}
```

**Example** (Python, NDEF URI record and Type 2 tag TLV wrapper):

```python
def ndef_uri_record(uri: str) -> bytes:
    prefixes = {"https://www.": 0x02, "http://www.": 0x01, "https://": 0x04, "http://": 0x03}
    code, rest = 0x00, uri
    for p, c in prefixes.items():       # longest prefixes are listed first
        if uri.startswith(p):
            code, rest = c, uri[len(p):]
            break
    payload = bytes([code]) + rest.encode("utf-8")
    if len(payload) > 255:
        raise ValueError("long records (SR=0) not implemented")
    # 0xD1 = MB | ME | SR | TNF=1 (well-known); type length 1; type 'U' (0x55)
    return bytes([0xD1, 0x01, len(payload), 0x55]) + payload

def type2_tlv(ndef: bytes) -> bytes:
    if len(ndef) >= 0xFF:
        raise ValueError("3-byte length form not implemented")
    return b"\x03" + bytes([len(ndef)]) + ndef + b"\xFE"

print(type2_tlv(ndef_uri_record("https://example.com/dev/123")).hex())
```

**Output**

```plaintext
0318d1011455046578616d706c652e636f6d2f6465762f313233fe
```

### Industrial Application Patterns

**Manufacturing and assembly**

- HF read/write heads at workpiece carriers (skids, pallets, fixtures) in automotive and electronics lines, storing variant and status for station-by-station processing.
- Error-proofing: verifying that the right component, tool or fixture is present before a process step is released.
- Rugged tags with high-temperature housings (for example for paint shops or curing ovens) rated by the vendor for the temperature profile [Unverified; confirm per product].

**Intralogistics and warehousing**

- UHF dock-door portals and forklift-mounted readers for goods-in and goods-out verification.
- Pallet, case and returnable transport item identification using SSCC, GRAI and GIAI encodings.
- Conveyor tunnels with multiple antennas for bulk verification.

**Tool, mold and asset management**

- Tags embedded in or mounted on tools, molds, dies and fixtures to track usage counts, maintenance intervals, and calibration status.
- On-metal tags and ferrite-backed HF tags for metallic assets.

**Process industry and hazardous areas**

- Tagging of valves, gas cylinders, instruments and sample containers, with chemical-resistant housings.
- In potentially explosive atmospheres, use readers and tags with the appropriate ATEX/IECEx certification for the zone. RF power and the ignition risk of the whole system must be assessed.

**Safety interlocks**

- RFID-coded safety switches monitor guard doors with coded actuators. They are certified as safety components (for example per ISO 14119 for interlocking devices and with a stated performance level). Generic identification RFID is **not** safety-rated and must never replace a certified safety function.

**Mobile equipment and AGVs**

- Floor-embedded or wall-mounted tags give stations, intersections, and docking points an identity or a position correction reference. [Inference: this complements rather than replaces primary navigation sensors.]

**Cold chain and condition monitoring**

- Sensor-enabled tags (battery-assisted or NFC-based) log temperature or shock and can be read at checkpoints.

### Technology Selection and Design Methodology

```mermaid
flowchart TD
    A["Define object, read zone, speed, data need"] --> B{"Need long range or bulk reads above 1 m?"}
    B -- Yes --> C{"Metal or liquids dominate the zone?"}
    C -- Yes --> D["UHF with on-metal or liquid-rated tags; site survey required"]
    C -- No --> E["Passive UHF, ISO/IEC 18000-63"]
    B -- No --> F{"Need frequent writes or large user memory?"}
    F -- Yes --> G["HF ISO/IEC 15693 with FRAM-based tags"]
    F -- No --> H{"Service, configuration, or authentication by handheld?"}
    H -- Yes --> I["NFC with dual-interface or secure tags"]
    H -- No --> J{"Harsh environment with metal or water?"}
    J -- Yes --> K["LF or HF with ferrite-backed tags"]
    J -- No --> L["HF 13.56 MHz ISO/IEC 14443 or 15693"]
```

**Design workflow**

1. **Requirements:** objects and materials, read distance, conveyor speed, number of tags in the zone, required data (ID only or data-on-tag), read-only or read/write, environmental ratings (temperature, IP, chemicals), hazardous-area class.
2. **Band and standard selection:** use the decision flow above, then confirm regional regulation.
3. **Tag selection:** match tag construction to the substrate (on-metal, in-mold, liquid containers), mounting method, and lifecycle.
4. **Antenna and reader selection:** loop size and shape for HF, polarization and beamwidth for UHF, reader network interface and supported profiles.
5. **Site survey and prototype:** measure read-rate versus position matrices with real objects. Do not rely on datasheet range.
6. **Tuning:** RF power, session and target flags, Q value, Miller encoding, antenna dwell times, RSSI thresholds.
7. **Integration:** map reader process data into PLC tags, implement handshake and timeout logic, define error handling and operator messages.
8. **Middleware logic:** filtering, aggregation, and event model aligned with the MES/WMS data model.
9. **Validation:** statistical read-rate test over a representative run (for example thousands of cycles), including worst-case orientation and speed.
10. **Operations:** monitor read-rate KPIs, reader health, firmware management, and spare-tag strategy.

### Security, Safety and Privacy

#### Threat Model

| Threat | Description | Typical countermeasure |
| --- | --- | --- |
| Eavesdropping | The reader-to-tag forward link can be intercepted from much farther than the tag backscatter | Do not put sensitive data in cleartext on tags; use secure channels or authenticated tags |
| Skimming and unauthorized reads | An attacker reads tags without the owner's knowledge | Lock memory banks, require passwords, use shielding, limit stored data |
| Cloning | Copying a fixed ID onto another tag | Use cryptographic authentication (for example AES-based challenge-response, SUN messages) |
| Relay and replay | Forwarding or replaying a legitimate exchange | Challenge-response with nonces, counters, timing bounds |
| Tampering | Overwriting or erasing tag data | Lock bits, signatures, back-end cross-check |
| Denial of service | Jamming or flooding the field, or the Gen2 kill command misuse | Protect kill password, monitor RF environment, physical access control |
| Reader and middleware compromise | Attack via the management interface or network | Segmentation, TLS, strong authentication, patching |

#### Gen2v2 and Cryptographic Features

Gen2 version 2 adds optional security commands (such as Authenticate, Challenge, AuthComm, SecureComm, KeyUpdate) and an **Untraceable** feature that hides parts of the identifier or reduces read range on command. Cryptographic suites are defined in ISO/IEC 29167 (for example AES-128). Availability depends on the specific chip and reader, so confirm support on both sides before relying on it [Unverified for specific products].

Memory protection basics:

- Set non-default access and kill passwords. Default or all-zero passwords leave tags open to unauthorized commands.
- Use lock states deliberately. Permalock only after validating the data.

#### Network and Reader Security

- Treat readers as industrial IoT endpoints. Under the IEC 62443 model (an industrial cybersecurity standards family that organizes assets into zones connected by conduits), place readers in a defined zone and control traffic through conduits (firewalls, whitelisting).
- Disable unused services (HTTP, SNMP v1/v2, Telnet) and change default credentials.
- Use encrypted transports (TLS for REST and MQTT, OPC UA security policies). LLRP commonly runs over unencrypted TCP port 5084, so protect it with network controls or tunneling unless the reader documents TLS support [Unverified; vendor dependent].
- Manage firmware updates and configuration backups as part of the plant's asset management.

#### Safety and Compliance

- Observe human RF exposure limits, especially around UHF portals with high EIRP.
- In explosive atmospheres, follow the IEC 60079 series and the product certificates for the zone.
- Do not use identification RFID in a safety function unless the component carries the applicable safety certification.

#### Privacy

- Personnel badges and tool-to-person associations can fall under employee-data regulations (for example GDPR in the EU). Define purpose, retention, and access rules, and involve works councils where applicable.
- Minimize data on tags and avoid storing personal data directly on them.

### Commissioning, Testing and Troubleshooting

| Symptom | Likely causes | Typical remedies |
| --- | --- | --- |
| No reads on metallic carrier | Tag detuned by metal, wrong tag type | Use on-metal or ferrite-backed tags; add a spacer; re-tune the antenna |
| Intermittent reads at certain positions | UHF multipath nulls, HF coil null zones, orientation mismatch | Reposition antenna or tag, use circular polarization, add a second antenna, adjust power |
| Reads of tags in neighboring lane (ghost reads) | Excess RF power, wide beamwidth | Reduce power, use directional antennas, shielding, RSSI filtering, antenna gating |
| Writes fail while reads succeed | Insufficient energy or dwell time (writes generally need more) | Raise power at write stations, slow down or stop the carrier, verify after write |
| Corrupted data on tag | Tearing during write, EMI | Use CRC and double buffering, shorten write size, relocate away from noise sources |
| Reader-to-reader interference | Overlapping channels, high power | Dense Reader Mode, channel planning, time slicing, separation |
| Reduced range over time | Tag damage, dirt, antenna detuning, cable degradation | Inspect and clean, check VSWR and cabling, replace tags |
| HF read errors near drives | EMI from variable-frequency drives and motors | Shielded cabling, ferrites, grounding review, physical separation |
| Fieldbus timeouts | Reader busy, wrong handshake logic, network load | Review handshake timing, increase timeout, check cyclic update time |

Reader and tag behavior varies by manufacturer and firmware. Use the vendor's diagnostic tools (RSSI reports, read-rate counters, spectrum analysis) as the primary evidence in tuning.

### Conclusion

RFID and NFC form the identification and mobile-data layer of industrial automation, bridging physical objects and digital systems. LF and HF rely on inductive near-field coupling, UHF relies on far-field backscatter, and NFC adds standardized data formats and device roles for service, configuration and authentication. Successful deployments depend less on nominal datasheet range than on correct frequency selection, tag-to-substrate matching, careful antenna placement, a robust PLC handshake, middleware filtering, and a security model that covers tags, readers and networks.

**Related Topics**

- ISO/IEC 18000-63 and EPC Gen2 v2 command set in depth
- ISO/IEC 15693 and ISO/IEC 14443 anti-collision procedures
- IO-Link and IO-Link Wireless for sensor-level integration
- PROFINET Ident Profile function blocks and OPC UA AutoID Companion Specification
- EPCIS 2.0 and Core Business Vocabulary event modeling
- RTLS technologies (UWB, BLE, Wi-Fi) compared with RFID
- IEC 62443 zone and conduit design for identification infrastructure
- Antenna design and RF measurement (VSWR, return loss, read-rate matrices)
- ATEX/IECEx considerations for RF devices
- Digital product passports and digital nameplates
- Industrial wireless coexistence planning (sub-GHz and 2.4 GHz bands)