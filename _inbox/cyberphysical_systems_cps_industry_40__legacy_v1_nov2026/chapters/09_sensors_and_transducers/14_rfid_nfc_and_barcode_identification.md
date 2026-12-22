## RFID, NFC, and Barcode Identification


### Role in Cyber-Physical Systems and Industry 4.0

Identification technologies bind a physical object (part, pallet, tool, container, machine, person) to a digital record. A cyber-physical system needs this binding to route work orders, verify that the right material is at the right station, keep genealogy and traceability records, and keep digital twins synchronized with physical assets.

The three technology families covered here are:

- **Barcodes** are optical data carriers, either linear (1D) or matrix (2D), read by laser scanners or camera-based imagers.
- **RFID** (Radio-Frequency Identification) uses a reader that energizes and interrogates tags by radio, over inductive or backscatter links, and needs no line of sight.
- **NFC** (Near Field Communication) is a short-range 13.56 MHz technology built on HF RFID. It adds peer-to-peer and card-emulation modes and a standard data format (NDEF), and it is widely available in smartphones.

Identification is not sensing in the strict sense, but it is the "identity sensor" of the perception layer. It answers "what is this object and where did it just appear?", and a large fraction of factory events are identification events.

**Key Points**

- Separate the **identifier** (a unique key such as a GTIN plus serial number) from the **data carrier** (barcode, RFID tag, NFC tag). Choosing standardized identifiers lets the carrier change over time without breaking back-end systems.
- Barcodes are the cheapest and most universal carrier, but they need line of sight, are read one at a time, and are trivially copyable. 2D symbols (Data Matrix, QR Code) carry error correction and can be marked directly on parts.
- RFID reads without line of sight, can read many tags in one pass, and (for read/write tags) stores data. Reliability depends heavily on RF physics: frequency, antenna geometry, and proximity to metal and liquids.
- HF/NFC (13.56 MHz) uses near-field inductive coupling with short range and good control of the read zone. UHF (860–960 MHz) uses far-field backscatter with meters of range and high read rates, but it is more sensitive to reflections and detuning.
- Passive UHF read range is usually limited by the **forward link** (the power reaching the tag), not by the return link.
- Tag anti-collision protocols (slotted ALOHA for UHF Gen2, binary-tree for ISO/IEC 14443 Type A) make multi-tag reads possible, but no RFID system guarantees a 100% read rate. Treat read rate as a measured, site-specific quantity.
- A missed read is not proof that the object is absent, and a stray read is not proof that it is present. Edge filtering, read-zone design, and event logic are part of the identification system.
- Neither barcodes nor basic RFID tags authenticate the object. Cloning defense needs cryptographic tags, signed payloads, or back-end serialization checks.
- Regulations, standard editions, and product capabilities change. Statements marked [Unverified] should be confirmed against the sources listed at the end.

### Automatic Identification Fundamentals

#### Identifier Versus Data Carrier

An automatic identification and data capture (AIDC) system has four layers:

1. **Identifier scheme:** the key structure (for example, GS1 keys such as GTIN, SSCC, GRAI, GIAI, GLN, or an ISO/IEC 15459 unique identifier).
2. **Data syntax:** how fields are packed (GS1 Application Identifiers, ISO/IEC 15434 envelopes, EPC binary encodings, NDEF records).
3. **Data carrier:** the physical medium and its encoding (Code 128, Data Matrix, UHF Gen2 tag, NFC Forum Type 2 tag).
4. **Reader and middleware:** the device that decodes the carrier and the software that turns raw reads into business events.

| Layer | Barcode example | RFID example | NFC example |
| --- | --- | --- | --- |
| Identifier | GTIN + serial (GS1) | SGTIN, GIAI, SSCC (EPC) | Asset ID or URL |
| Syntax | GS1 element string | EPC binary (SGTIN-96) | NDEF URI or MIME record |
| Carrier | GS1 DataMatrix | EPC Gen2 tag | NFC Forum Type 2 tag |
| Reader | Imager | Fixed UHF reader with antennas | Smartphone or handheld |

#### Technology Landscape

| Property | 1D barcode | 2D barcode | LF RFID | HF RFID / NFC | UHF RFID |
| --- | --- | --- | --- | --- | --- |
| Carrier | Ink, laser mark, label | Ink, laser mark, dot peen, etch | Glass or plastic transponder | Inlay, card, label | Inlay, label, on-metal tag |
| Line of sight | Required | Required | Not required | Not required | Not required |
| Typical range | Cm to a few m (scanner and symbol dependent) | Cm to about 1 m for typical industrial imagers [Unverified] | Cm to tens of cm | Cm (NFC) to about 1 m (ISO/IEC 15693) [Unverified] | Up to several meters, often more than 10 m in favorable conditions [Unverified] |
| Multi-item reading | Usually single | Single, or several in one image with suitable readers | Limited | Yes (anti-collision) | Yes, hundreds per second under good conditions [Unverified] |
| Data capacity | Tens of characters | Up to kilobytes | Tens to hundreds of bits | Tens of bytes to kilobytes | EPC (96 to 496 bits typical) plus optional user memory |
| Rewritable | No (printed) | No (printed) | Yes on many tags | Yes on many tags | Yes on many tags |
| Damage tolerance | Poor | Good (error correction) | Excellent (sealed) | Good | Good, but antenna damage kills the tag |
| Near metal or liquids | Not affected optically | Not affected optically | Tolerant | Needs ferrite spacer or on-metal design | Needs on-metal or spacer design |
| Unit cost | Lowest | Very low (printed) | Moderate | Low to moderate | Low (label) to moderate (rugged) |

### Barcodes

#### Linear (1D) Symbologies

A linear symbol encodes data in the widths of bars and spaces, read along a single scan line. The narrowest element width is the **X-dimension**. The blank margin on each side is the **quiet zone**, which the decoder needs to find the symbol edges.

| Symbology | Character set | Notes |
| --- | --- | --- |
| EAN-13 / UPC-A / EAN-8 | Digits | Retail. EAN-13 is 95 modules wide, made up of a 3-module start guard, 6 digits of 7 modules, a 5-module center guard, 6 more digits, and a 3-module end guard. The final digit is a check digit |
| Code 128 | Full ASCII (subsets A, B, C) | High density. Subset C packs digit pairs. Each symbol character is 11 modules wide (the stop pattern is 13). It has a modulo-103 checksum |
| GS1-128 | Code 128 with FNC1 and GS1 Application Identifiers | Logistics labels carrying GTIN, batch, expiry, and serial |
| Code 39 | Uppercase letters, digits, and a few symbols | Legacy industrial. Wide and low density, with an optional check character |
| Interleaved 2 of 5 (ITF) | Digits, even count | Cartons and outer packaging, tolerant of rough print |

**Code 128 checksum.** Each symbol character has a value (in Subset B, the ASCII code minus 32). The checksum is:

$$c = \left(v_{start} + \sum_{i=1}^{n} i \cdot v_i\right) \bmod 103$$

**GS1 check digit** for GTIN-8, -12, -13, -14 and SSCC: multiply the data digits by alternating weights 3 and 1, starting with weight 3 at the digit next to the check digit and moving left. Then compute:

$$c = \left(10 - \left(\sum w_i d_i \bmod 10\right)\right) \bmod 10$$

A check digit catches single-digit errors and most transpositions, but it is not authentication.

#### Two-Dimensional (Matrix) Symbologies

| Symbology | Structure | Notes |
| --- | --- | --- |
| QR Code (ISO/IEC 18004) | Three finder patterns, alignment patterns, timing patterns, a format region | Versions 1 to 40, with $N = 17 + 4V$ modules per side (21 to 177). Four error-correction levels (L, M, Q, H) recovering roughly 7%, 15%, 25%, and 30% of codewords. Dominant in consumer and mobile use |
| Data Matrix (ISO/IEC 16022) | L-shaped solid finder and alternating clock track | ECC 200 uses Reed-Solomon over $GF(2^8)$. Very compact, and the preferred symbol for direct part marking and small components |
| Aztec Code | Central bull's-eye finder, no quiet zone required | Tickets and transport |
| PDF417 | Stacked linear rows | IDs and boarding passes |
| GS1 DataMatrix / GS1 QR Code | Data Matrix or QR carrying GS1 Application Identifiers | Serialized healthcare, tools, and traceability, with GS1 Digital Link URIs as an option |

Approximate maximum capacities (numeric / alphanumeric / bytes): QR version 40 at level L holds about 7089 / 4296 / 2953. Data Matrix ECC 200 at 144 x 144 holds about 3116 / 2335 / 1556 [Unverified: confirm against ISO/IEC 18004 and ISO/IEC 16022].

**Error correction.** Reed-Solomon codes add $n-k$ parity symbols to $k$ data symbols. Such a code can correct up to $t = \lfloor (n-k)/2 \rfloor$ unknown symbol errors, or up to $n-k$ known erasures. This is why a scuffed 2D symbol often still decodes, whereas a scuffed linear symbol usually does not. Correction capacity is a reliability margin and should not be consumed by design (for example, a logo covering the center of a QR code).

#### GS1 Identification Keys and Application Identifiers

| Key or AI | Meaning | Format |
| --- | --- | --- |
| GTIN (AI 01) | Trade item | 14-digit form with check digit |
| SSCC (AI 00) | Logistic unit (pallet, carton) | 18 digits |
| Batch or lot (AI 10) | Production batch | Variable, up to 20 characters |
| Expiry date (AI 17) | Expiration | YYMMDD, fixed 6 digits |
| Serial number (AI 21) | Item serial | Variable, up to 20 characters |
| GLN (e.g., AI 414) | Physical location | 13 digits |

In a data string, fixed-length fields need no separator. Variable-length fields are followed by a separator (the GS character, ASCII 0x1D, transmitted as FNC1 in the symbol) unless they are last. Parsers must know the AI table. For assets, GS1 provides GIAI (individual asset) and GRAI (returnable asset). A **GS1 Digital Link** encodes the same keys in a web URI, so a single symbol can serve supply-chain scanners and smartphones. GS1 has announced a broad industry migration of retail point-of-sale from 1D to 2D symbols [Unverified: confirm timeline and scope].

#### Optics, Resolution, and Scanning

- **Pixels per module** is the key imaging quantity for a camera-based reader. For a module size $x$, sensor width $N_{px}$ pixels, and field-of-view width $W_{FOV}$:

$$p = \frac{x\,N_{px}}{W_{FOV}}$$

A common rule of thumb is to keep $p$ at or above about 3 to 5 pixels per module for reliable decoding, more for degraded or curved surfaces [Inference: vendor guidance varies].

- **Linear scanners** (laser or imager) need the scan line to cross all bars. Skew, tilt, and pitch limits appear in the datasheet.
- **Camera-based readers** decode 2D symbols at any rotation and can read several symbols per image.
- **Lighting** is decisive for direct part marks. Dome, dark-field, or low-angle illumination changes how a dot-peened or laser-etched mark appears.
- **Motion** blur limits exposure time. Conveyor speed, pixel size, and exposure define whether a symbol can be read on the fly.
- **Interfaces** on industrial readers include RS-232, USB, Ethernet (TCP or fieldbus), and often OPC UA. Handheld devices can act as a keyboard wedge, so barcode data must be validated before use.

#### Symbol Quality and Direct Part Marking

Verification (grading) measures print quality independently of any specific reader.

| Standard | Applies to | Example grading parameters |
| --- | --- | --- |
| ISO/IEC 15416 | Linear symbols | Decode, symbol contrast, minimum reflectance, edge contrast, modulation, defects, decodability |
| ISO/IEC 15415 | 2D matrix symbols | Symbol contrast, modulation, fixed pattern damage, decode, axial and grid nonuniformity, unused error correction |
| ISO/IEC TR 29158 (AIM DPM-1-2006) | Direct part marks | Parameters adapted to marks on metal and other surfaces |

Grades run from 4 (A) down to 0 (F). A grade is only meaningful with its measurement conditions (aperture, illumination, angle). Direct part marking methods include laser etching or annealing, dot peen, inkjet, and electrochemical etching. The mark must survive the part's process (coating, heat, wear), so the verification step is repeated after downstream processes if the mark is expected to be read there.

#### Barcode Strengths and Limits

- **Strengths:** lowest cost, universal support, no power or memory in the label, human-readable backup, print-on-demand.
- **Limits:** line of sight, read distance and angle limits, sensitivity to dirt and abrasion, no rewriting, no inherent security, and one read per aim unless an imager sees several symbols.
- **Security caveat:** a barcode can be copied with a photograph. Anti-counterfeiting requires a serialized identity verified against a database, or a digitally signed payload (which enlarges the symbol).

### RFID

#### System Components and Tag Classes

An RFID system has tags (a chip plus an antenna), readers with one or more antennas, and software that filters and interprets reads.

| Tag type | Power source | Behavior | Typical use |
| --- | --- | --- | --- |
| Passive | Harvested from the reader field | Responds only inside a reader field | Most inventory, logistics, access, and asset tags |
| Semi-passive (battery-assisted passive) | Battery powers chip or sensor, and communication is by backscatter | Better sensitivity, sensing when idle | Temperature loggers, long-range tags |
| Active | Battery powers a transmitter | Beacons on its own schedule, longer range | Real-time location, vehicle and container tracking |

Active tags and RTLS technologies (such as UWB or BLE) are related but use different physical layers and standards.

#### Frequency Bands

| Band | Frequency | Coupling | Typical passive range | Key standards |
| --- | --- | --- | --- | --- |
| LF | 125–134.2 kHz | Inductive (near field) | Up to tens of cm | ISO 11784/11785 (animal ID), ISO/IEC 18000-2 |
| HF | 13.56 MHz | Inductive (near field) | Roughly cm up to about 1 m depending on standard | ISO/IEC 14443, ISO/IEC 15693, ISO/IEC 18000-3, NFC |
| UHF | About 860–960 MHz (regional sub-bands) | Backscatter (far field) | Meters, sometimes more than 10 m in favorable conditions | ISO/IEC 18000-63, EPC UHF Gen2 |
| Microwave | 2.45 GHz, 5.8 GHz | Backscatter or active | Meters (passive) to longer (active) | ISO/IEC 18000-4 and others |

Regional UHF allocations differ, for example about 865–868 MHz in Europe and about 902–928 MHz in North America, and other regions use other sub-bands. Power limits and channel rules (frequency hopping, listen-before-talk) are set nationally. Confirm the current rules with the national regulator before deployment [Unverified: exact limits].

#### Physics of the Two Coupling Types

**Near-field inductive coupling (LF and HF).** The reader coil produces an alternating magnetic field. A tag coil in that field has an induced voltage, and the tag rectifies it to power its chip. For two coupled coils, mutual inductance $M$ and coupling coefficient $k$ are:

$$k = \frac{M}{\sqrt{L_1 L_2}}, \qquad V_2 \approx \omega M I_1$$

The on-axis magnetic field of a circular loop with $N$ turns, radius $a$, and current $I$ at distance $x$ is:

$$H(x) = \frac{N I a^2}{2\left(a^2 + x^2\right)^{3/2}}$$

For $x \gg a$, the field falls as $1/x^3$, so range grows only with reader coil size and drive current. The tag replies by **load modulation**: it switches an internal load, which slightly changes the impedance the reader sees. ISO/IEC 14443 uses an 847.5 kHz subcarrier (13.56 MHz divided by 16) for this, so the reply sits in sidebands away from the carrier. The transition between near field and far field is commonly placed at about:

$$r_{nf} \approx \frac{\lambda}{2\pi}$$

At 13.56 MHz, $\lambda \approx 22.1$ m gives $r_{nf} \approx 3.5$ m, so HF systems operate in the near field. At about 915 MHz, $\lambda \approx 0.33$ m gives $r_{nf} \approx 5$ cm, so typical UHF read distances lie in the far field.

**Far-field backscatter (UHF).** The reader radiates a continuous carrier and commands. The tag antenna captures part of that power and, to reply, modulates its antenna reflection coefficient, so the reflected wave carries data. The Friis relation gives the power available at the tag:

$$P_{tag} = P_t G_t G_{tag}\left(\frac{\lambda}{4\pi d}\right)^2 \tau\, p$$

Here $P_t G_t$ is the reader's EIRP, $G_{tag}$ is the tag antenna gain, $\tau$ is the power transmission coefficient (impedance match between antenna and chip), and $p$ is the polarization efficiency (a circularly polarized reader antenna reading a linear tag loses about 3 dB, so $p \approx 0.5$). The tag must receive at least its chip sensitivity $P_{th}$ (the minimum power for wake-up). Solving for distance gives the forward-link range:

$$d_{max} = \frac{\lambda}{4\pi}\sqrt{\frac{P_t G_t\, G_{tag}\, \tau\, p}{P_{th}}}$$

The round-trip power received back at the reader falls as $d^{-4}$ and scales with modulation depth and reader and tag gains:

$$P_{rx} \propto \frac{P_t G_t^2 G_{tag}^2 \lambda^4}{(4\pi)^4 d^4}$$

For typical passive tags the forward link limits range, while for semi-passive and active tags the reverse link (reader sensitivity) does. Real installations fall short of free-space predictions because of multipath (reflections create nulls and peaks), absorption, and detuning of the tag antenna by nearby materials.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 340" width="980" height="340" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="980" height="340" fill="#ffffff" />
<text x="490" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Near-Field and Far-Field RFID Coupling (svg_diagram)</text>
<rect x="20" y="45" width="450" height="270" rx="8" fill="#f4f8ec" stroke="#333333" stroke-width="1.5" />
<rect x="510" y="45" width="450" height="270" rx="8" fill="#eaf2fb" stroke="#333333" stroke-width="1.5" />
<text x="245" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Near field (LF, HF): inductive coupling</text>
<text x="735" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Far field (UHF): backscatter</text>
<ellipse cx="110" cy="170" rx="22" ry="55" fill="none" stroke="#333333" stroke-width="2.5" />
<ellipse cx="370" cy="170" rx="14" ry="34" fill="#fff4e0" stroke="#333333" stroke-width="2.5" />
<path d="M110 115 C 190 70, 300 70, 370 136" fill="none" stroke="#b36b00" stroke-width="1.5" stroke-dasharray="6,4" />
<path d="M110 225 C 190 270, 300 270, 370 204" fill="none" stroke="#b36b00" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="134" y1="170" x2="352" y2="170" stroke="#b36b00" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arrRF)" />
<g font-size="12" fill="#111111" text-anchor="middle">
<text x="110" y="248">Reader coil (L1)</text>
<text x="370" y="226">Tag coil (L2) + IC</text>
<text x="240" y="150">magnetic flux, mutual inductance M</text>
<text x="245" y="292">Tag load modulation changes the impedance seen by the reader</text>
</g>
<rect x="540" y="135" width="50" height="70" fill="#d6e6f7" stroke="#333333" stroke-width="2" />
<rect x="870" y="145" width="60" height="50" rx="4" fill="#fff4e0" stroke="#333333" stroke-width="2" />
<line x1="600" y1="155" x2="860" y2="155" stroke="#333333" stroke-width="1.5" marker-end="url(#arrRF)" />
<line x1="860" y1="185" x2="600" y2="185" stroke="#b36b00" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arrRF)" />
<g font-size="12" fill="#111111" text-anchor="middle">
<text x="565" y="225">Reader antenna</text>
<text x="900" y="215">Tag: antenna + IC</text>
<text x="730" y="142">CW carrier + commands (power and data)</text>
<text x="730" y="205">backscattered reflection carries the reply</text>
<text x="735" y="268">Near/far boundary at about lambda / (2 pi)</text>
<text x="735" y="290">Reader receive power falls roughly as 1 / d^4</text>
</g>
</svg>

#### RFID Standards

| Standard | Scope |
| --- | --- |
| ISO/IEC 18000 series | Air interface for item management: -2 (below 135 kHz), -3 (13.56 MHz), -4 (2.45 GHz), -63 (860–960 MHz, Type C, aligned with EPC Gen2), -7 (433 MHz active) |
| EPC UHF Class-1 Generation-2 (GS1, aligned with ISO/IEC 18000-63) | The dominant UHF passive air protocol; v2 adds optional security features |
| ISO/IEC 14443 | Proximity cards (Type A and B), about 10 cm, basis of contactless payment, transit, and NFC |
| ISO/IEC 15693 | Vicinity cards at 13.56 MHz, longer read range and slower than 14443 |
| ISO 11784 / 11785 | Animal identification (134.2 kHz) |
| ISO/IEC 29167 series | Cryptographic suites for RFID air interfaces |
| ISO/IEC 15961 / 15962 | RFID data protocol and data encoding rules |
| GS1 EPC Tag Data Standard (TDS) | EPC binary and URI encodings (SGTIN, SSCC, GIAI, and others) |
| GS1 LLRP | Low Level Reader Protocol between reader and client |
| GS1 EPCIS and CBV | Event data model and vocabulary for sharing supply-chain events |

Edition status varies [Unverified: confirm current editions and numbers].

#### UHF Gen2 Air Interface

**Memory banks.**

| Bank | Content |
| --- | --- |
| Reserved | Kill password and access password (32 bits each) |
| EPC | CRC-16, protocol control (PC) bits, the EPC itself |
| TID | Tag identification: manufacturer and model identifiers, optionally a serialized TID |
| User | Optional application data (size depends on chip) |

**Link parameters.** Reader-to-tag uses pulse-interval encoding (PIE) with a reference interval called Tari (in the range of about 6.25 to 25 µs). Tag-to-reader uses FM0 or Miller-modulated subcarrier encoding (M = 2, 4, 8), with a backscatter link frequency (BLF) in the range of about 40 to 640 kHz [Unverified: confirm in the current specification]. Miller subcarriers with higher $M$ improve robustness in noisy or dense-reader environments at the cost of data rate.

**Inventory with slotted ALOHA.** The reader opens an inventory round by sending a `Query` with parameter $Q$. Each tag picks a random slot counter in $[0, 2^Q - 1]$. A tag whose counter reaches zero replies with a 16-bit random number (RN16). The reader acknowledges, and the tag returns its PC, EPC, and CRC. Collisions occur when two tags choose the same slot.

```mermaid
sequenceDiagram
    participant R as Reader
    participant T as Tags in field
    R->>T: Select - mask on EPC or TID, session flag
    R->>T: Query - Q, session, target, sel
    Note over T: Each tag loads a slot counter in 0 to 2^Q minus 1
    T-->>R: RN16 from the tag whose counter reaches zero
    R->>T: ACK carrying the RN16
    T-->>R: PC, EPC, CRC-16
    R->>T: QueryRep - advance to the next slot
    Note over R,T: Collisions or empty slots lead to QueryAdjust and a new Q
    R->>T: Req_RN then Read, Write, or Lock on a selected tag
```

For $n$ tags and a frame of $L = 2^Q$ slots, if each tag picks a slot uniformly, the expected number of slots containing exactly one tag is:

$$E_1 = n\left(1 - \frac{1}{L}\right)^{n-1}, \qquad \eta = \frac{E_1}{L}$$

Slot efficiency $\eta$ peaks near $L \approx n$ at about $1/e \approx 0.368$. Readers adapt $Q$ dynamically. The informative Gen2 approach keeps a floating value $Q_{fp}$: collisions increase it by a step $C$, empty slots decrease it by $C$, and the slot count uses $Q = \operatorname{round}(Q_{fp})$. This is an idealization. Real reads also involve capture effects, tags with different sensitivities, and sessions.

**Sessions and flags.** Gen2 tags keep an inventoried flag (A or B) in each of four sessions (S0 to S3) with different persistence. A tag already inventoried in a session can be kept quiet, which prevents repeated replies in dense-reader or portal settings. It also means that the choice of session changes whether a tag stays visible to repeated reads. Persistence times differ by session and power state [Unverified: confirm in the specification].

**Tag states (simplified).** Ready, Arbitrate, Reply, Acknowledged, Open, Secured, Killed. Access commands (`Read`, `Write`, `Lock`) require the tag to be in Open or Secured. The `Kill` command permanently disables a tag and needs a non-zero kill password. Lock states protect memory banks, but the passwords are sent over the air and are not encrypted in basic Gen2 [Unverified: v2 adds optional cryptographic features].

#### HF Anti-Collision (ISO/IEC 14443 and 15693)

- **ISO/IEC 14443 Type A** uses a bitwise binary-tree search over the tag's unique identifier (UID). UIDs are 4, 7, or 10 bytes, resolved in up to three cascade levels. The reader uses the SELECT command after resolving a UID. Type B uses a slotted approach with an application family identifier.
- **ISO/IEC 15693** uses inventory commands with slot markers (16 slots or 1 slot) and an optional mask value. It has slower data rates than 14443 but longer read range.
- A UID alone is not a secret. Access control that trusts only the UID is easy to clone on many low-cost tags.

#### Electronic Product Code (EPC) Encoding

The EPC is a globally unique identifier. Its binary form is a fixed structure per scheme. The SGTIN-96 scheme (serialized GTIN) has 96 bits.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 260" width="980" height="260" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="980" height="260" fill="#ffffff" />
<text x="490" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">SGTIN-96 EPC Bit Layout (svg_diagram)</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="20" y="60" width="100" height="80" fill="#e8e8e8" />
<rect x="120" y="60" width="90" height="80" fill="#fff4e0" />
<rect x="210" y="60" width="100" height="80" fill="#fff4e0" />
<rect x="310" y="60" width="240" height="80" fill="#eaf2fb" />
<rect x="550" y="60" width="200" height="80" fill="#d6e6f7" />
<rect x="750" y="60" width="190" height="80" fill="#f4f8ec" />
</g>
<g font-size="12" fill="#111111" text-anchor="middle">
<text x="70" y="94" font-weight="bold">Header</text>
<text x="70" y="112">8 bits</text>
<text x="165" y="94" font-weight="bold">Filter</text>
<text x="165" y="112">3 bits</text>
<text x="260" y="94" font-weight="bold">Partition</text>
<text x="260" y="112">3 bits</text>
<text x="430" y="94" font-weight="bold">Company Prefix</text>
<text x="430" y="112">20 to 40 bits</text>
<text x="650" y="94" font-weight="bold">Item Reference</text>
<text x="650" y="112">24 to 4 bits</text>
<text x="845" y="94" font-weight="bold">Serial Number</text>
<text x="845" y="112">38 bits</text>
</g>
<g font-size="12" fill="#111111" text-anchor="middle">
<text x="70" y="162">0x30</text>
<text x="165" y="162">3</text>
<text x="260" y="162">5</text>
<text x="430" y="162">0614141 (24 bits)</text>
<text x="650" y="162">812345 (20 bits)</text>
<text x="845" y="162">6789</text>
</g>
<path d="M310 180 L310 190 L750 190 L750 180" fill="none" stroke="#333333" stroke-width="1.5" />
<g font-size="12" fill="#111111" text-anchor="middle">
<text x="530" y="210">Company Prefix + Item Reference = 44 bits; the partition value selects the split</text>
<text x="20" y="245" text-anchor="start">MSB (bit 95)</text>
<text x="940" y="245" text-anchor="end">LSB (bit 0)</text>
<text x="490" y="245">Box widths are not to scale; example values are for illustration</text>
</g>
</svg>

The header identifies the scheme. The filter value is a coarse hint (for example, to distinguish item, case, or pallet). The partition sets the digit split between company prefix and item reference. The pure-identity URI form of the example is `urn:epc:id:sgtin:0614141.812345.6789`, and the tag-encoding URI is `urn:epc:tag:sgtin-96:3.0614141.812345.6789`. Other EPC schemes cover shipments (SSCC), assets (GIAI, GRAI), locations (SGLN), and others.

#### Practical Performance Factors

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Metal near tag | Detuning, reflections, image currents | On-metal tags, foam or ferrite spacer, test on the real object |
| Liquids and human bodies | Absorption, detuning | Spacer, tag placement away from liquid, HF or LF for liquid-filled items |
| Orientation and polarization | Nulls, 3 dB loss with linear tag on circular antenna | Multiple antennas, dual-dipole tags, circular polarization for random orientation |
| Tag density and stacking | Shadowing, mutual coupling between tags | Spacing, tag placement rules, tests with full loads |
| Multipath | Fading and dead spots | Site survey, absorber material, antenna placement |
| Reader interference | Reader-to-reader collisions | Channel planning, dense-reader mode, session settings, time division |
| Read zone leakage | Stray reads from adjacent lanes | Power reduction, antenna aiming, shielding, filtering by RSSI or antenna |
| Chip sensitivity | Sets the forward-link range | Select chip and antenna together, and test a sample lot |
| Tag lifetime | Mechanical damage, temperature, chemical exposure | Choose an inlay and encapsulation for the environment; log tag failure rates |

Use a **read-zone characterization** in the real environment: identical tags at defined positions, varying power and antenna angle, and recording read counts, RSSI, and phase. Datasheet ranges are measured under ideal conditions.

#### Sensor-Augmented and Localization Uses

- Some UHF and HF chips integrate temperature or other sensors, and battery-assisted variants log data. Accuracy and calibration are chip and vendor specific [Unverified].
- Reader outputs can include RSSI and carrier phase. Location or direction-of-movement inference from these values (for example, with two antennas on a portal) is possible but sensitive to multipath, so treat position results as estimates that need calibration [Inference].

#### RFID Security and Privacy

- **Threats:** unauthorized reading (skimming), eavesdropping, cloning of UID- or EPC-only tags, relay attacks on contactless credentials, tracking of individuals via persistent identifiers, and denial of service by jamming or by killing tags.
- **Basic Gen2:** the EPC is readable by any compliant reader, and the access and kill passwords are transmitted in the clear. Optional Gen2 v2 and ISO/IEC 29167 cryptographic suites add authentication and privacy features, but support depends on tag and reader [Unverified].
- **HF credentials:** some legacy chip families use a proprietary cipher that has been publicly broken (MIFARE Classic and its Crypto1 cipher is a well-known case). Modern secure-element families use AES-based authentication [Unverified: confirm per product].
- **Defenses:** use cryptographic authentication for access credentials, serialize identifiers and check them against a back end (for example, matching EPC and TID), lock memory banks, minimize personal data on tags, and disable tags at end of life where privacy requires it.

### NFC

#### Principles, Modes, and Standards

NFC operates at 13.56 MHz with a typical working distance of a few centimeters. It builds on ISO/IEC 14443 (NFC-A, NFC-B) and on the FeliCa system (NFC-F, JIS X 6319-4), and it defines its own peer-to-peer protocol (NFCIP-1, ISO/IEC 18092). NFC Forum specifications define data formats, tag types, and testing.

| Mode | Description | Typical use |
| --- | --- | --- |
| Reader/writer | A device (smartphone, handheld) reads or writes passive NFC tags | Asset tags, product information, commissioning |
| Card emulation | A device behaves like a contactless card, often backed by a secure element or by host card emulation | Payments, access badges, transit |
| Peer-to-peer | Two active devices exchange data (LLCP, SNEP) | Pairing handover; consumer support has declined [Inference] |

NFCIP-1 defines data rates of 106, 212, and 424 kbit/s. In **passive** communication the initiator generates the field and the target answers by load modulation. In **active** communication both sides generate a field in turn. Coupling is inductive, so the near-field relations shown earlier (coupling coefficient, coil size, $1/x^3$ field decay) apply. Larger, well-aligned coils and ferrite shielding behind the antenna near metal improve reliability.

#### NFC Forum Tag Types

| Type | Underlying technology | Typical example |
| --- | --- | --- |
| Type 1 | ISO/IEC 14443 Type A (Topaz-style) | Simple, low-cost tags |
| Type 2 | ISO/IEC 14443 Type A | MIFARE Ultralight- and NTAG-class tags |
| Type 3 | FeliCa | Common in Japanese systems |
| Type 4 | ISO/IEC 14443 with ISO-DEP (14443-4) | DESFire-class tags, secure applications |
| Type 5 | ISO/IEC 15693 | Longer-range HF tags |

Memory sizes, security features, and lock mechanisms depend on the chip [Unverified: confirm per product]. Dynamic NFC tags add an I²C or SPI port so a microcontroller can read and write the same memory the phone sees, and some are energy-harvesting, which allows configuration of an unpowered device [Unverified: confirm per product].

#### NDEF Data Format

The NFC Data Exchange Format (NDEF) is a message container made of one or more records. Each record has a header byte with flags, a type length, a payload length, an optional ID length, a type, an optional ID, and the payload.

| Header bit | Name | Meaning |
| --- | --- | --- |
| bit 7 | MB | Message Begin |
| bit 6 | ME | Message End |
| bit 5 | CF | Chunk Flag |
| bit 4 | SR | Short Record (1-byte payload length) |
| bit 3 | IL | ID Length field present |
| bits 2..0 | TNF | Type Name Format (for example, 0x01 for NFC Forum well-known types) |

Common record types include URI (`U`), Text (`T`), Smart Poster (`Sp`), MIME media, and external types for application-specific data. URI records use a one-byte prefix code (for example, 0x04 for `https://`) followed by the rest of the URI. On a Type 2 tag, the NDEF message is stored inside a TLV structure: tag `0x03`, length, the message, and a terminator `0xFE`.

#### NFC in Industrial Settings

- **Tool-free commissioning:** tap a phone or handheld to read or write parameters of a sensor or drive, including while the device is unpowered when the tag supports energy harvesting.
- **Digital nameplate:** the tag stores an asset identifier or URL that resolves to documentation, calibration data, or an Asset Administration Shell (a standardized digital-twin description of an asset).
- **Maintenance logging:** technicians tap to record inspection events at the asset (tag memory or a linked back-end).
- **Connection handover:** tap to start Bluetooth Low Energy or Wi-Fi pairing.
- **Authentication:** some tags support a cryptographic signature or a rolling authenticated message so a back end can distinguish a genuine tag from a copied one (for example, the "secure unique NFC message" feature of some NTAG-class chips [Unverified: confirm product features]).
- **Access control and operator login** with credentials on cards or phones.

#### NFC Security

- **Threats:** eavesdropping (possible at greater distances than the nominal working range), relay attacks, tag cloning, and NDEF tampering.
- **Controls:** set tags to read-only or password-protect writes, use cryptographic authentication rather than UID checks, validate URIs and payload lengths in the reading app, and treat any NDEF content as untrusted input. Untrusted URIs on public tags are a phishing vector.

### Comparison and Selection

| Criterion | Barcode (1D/2D) | HF RFID / NFC | UHF RFID |
| --- | --- | --- | --- |
| Best fit | Low-cost labeling, part marking, retail | Controlled short-range, tool and asset ID, configuration, access | Pallet, tote, and item tracking, portals, long-range inventory |
| Weak spot | Line of sight, damage, single reads | Short range, small reading volume | Metal and liquid effects, stray reads |
| Environmental durability | Depends on mark and surface | Good | Good, depends on inlay and encapsulation |
| Data on carrier | Static | Read/write | Read/write (limited) |
| Security options | Signed payload, back-end check | Cryptographic tags available | Optional crypto, back-end checks |
| Infrastructure cost | Low | Low to moderate | Moderate to high (readers, antennas, tuning) |

```mermaid
flowchart TD
    A["Need to identify an object"] --> B{"Rewrite data or store history on the object?"}
    B -->|"Yes"| C{"Read distance?"}
    B -->|"No"| D{"Line of sight and controlled presentation?"}
    C -->|"Up to about 10 cm, phone or handheld"| E["HF RFID or NFC tag"]
    C -->|"Meters, many items at once"| F["UHF RFID tag"]
    D -->|"Yes, low cost per item"| G["1D or 2D barcode"]
    D -->|"No, or damaged or hidden marks"| H{"Metal or liquid environment?"}
    H -->|"Yes"| I["On-metal UHF tag or HF or LF tag, verified by site test"]
    H -->|"No"| F
    G --> J{"Small part or harsh process?"}
    J -->|"Yes"| K["Data Matrix, direct part mark, verified per ISO/IEC 15415 or TR 29158"]
    J -->|"No"| L["GS1 label with 1D or 2D symbol"]
```

Dual carriers are common: a 2D barcode (fallback and human-friendly) together with an RFID tag on the same label, both encoding the same identifier.

### Industry 4.0 Integration Architecture

```mermaid
flowchart LR
    subgraph FIELD["Identification layer"]
        BC["Barcode imagers and scanners"]
        HF["HF RFID and NFC readers"]
        UHF["UHF RFID readers and antennas"]
    end
    subgraph EDGE["Edge layer"]
        MW["Middleware: filtering, dedupe, presence and direction logic, local rules"]
    end
    subgraph PLATFORM["Platform layer"]
        BUS["OPC UA or MQTT with defined payload schema"]
        EV["Event repository, for example EPCIS"]
        MES["MES, WMS, ERP"]
        DT["Digital twin and asset registry"]
    end
    BC --> MW
    HF --> MW
    UHF --> MW
    MW --> BUS
    BUS --> EV
    EV --> MES
    EV --> DT
    MES -.->|"work orders and expected tags"| MW
```

Design principles:

- **Identity binding:** each identifier maps to one asset record in the twin or registry. The mapping (identifier to asset, tag to identifier) is a managed data item with an owner.
- **Events, not raw reads:** a UHF reader may report the same tag hundreds of times per second. Middleware should collapse raw reads into ENTER and EXIT (or first-seen and last-seen) events, using timeouts, antenna and RSSI thresholds, and expected-tag lists from the MES.
- **Absence of a read is not absence of the tag.** Use timeouts and portals with a defined read zone, and record read confidence.
- **Reader protocols:** fixed readers commonly support LLRP (a standard reader control protocol), vendor APIs, or OPC UA companion specifications for identification devices [Unverified: confirm the current OPC UA specification for auto-ID devices and its vendor support]. Industrial readers also connect through fieldbuses or IO-Link (a point-to-point sensor and actuator interface, IEC 61131-9).
- **Time stamping:** decide where the time stamp is set (reader or middleware) and document accuracy. Readers with synchronized clocks improve event ordering.
- **Standard event model:** GS1 EPCIS records events with what (identifiers), when, where, and why (business step and disposition), which supports sharing traceability data across companies. EPCIS 2.0 adds a JSON/JSON-LD binding.
- **Local safety first:** identification results that gate safety functions (for example, tool identification before machine enable) must be processed by local logic and not depend on cloud connectivity.
- **Data hygiene:** validate check digits, normalize identifiers (leading zeros, case), reject duplicates, and log rejected reads.

**Example: EPCIS-Style ObjectEvent (illustrative JSON fragment)**

```json
{
  "type": "ObjectEvent",
  "eventTime": "2026-09-30T08:15:30Z",
  "eventTimeZoneOffset": "+00:00",
  "epcList": ["urn:epc:id:sgtin:0614141.812345.6789"],
  "action": "OBSERVE",
  "bizStep": "urn:epcglobal:cbv:bizstep:receiving",
  "readPoint": {"id": "urn:epc:id:sgln:0614141.07346.1234"}
}
```

This is a fragment and not a complete EPCIS document. Required envelope fields, contexts, and vocabulary identifier styles (EPCIS 2.0 also supports web-URI vocabulary identifiers) must be taken from the current EPCIS and CBV specifications [Unverified].

### Regulation, Safety, and Deployment Notes

- **Radio regulation:** UHF RFID must follow national rules on band, power (limits are commonly stated as EIRP or ERP, where EIRP ≈ ERP × 1.64), channel plan, and hopping or listen-before-talk. For example, the US band is often quoted at up to 4 W EIRP with frequency hopping, and the European 865–868 MHz band at up to 2 W ERP on certain channels [Unverified: confirm current regulations, such as FCC Part 15 and ETSI EN 302 208, and national variants]. HF RFID and NFC operate under short-range-device rules at 13.56 MHz.
- **Human exposure:** RF exposure limits (for example, ICNIRP guidelines) apply to reader antenna placement near workstations.
- **Hazardous areas:** readers and tags used in explosive atmospheres need suitable certification (ATEX or IECEx marking). Laser scanners also fall under laser safety classification.
- **Medical and electronics interference:** verify compatibility of high-power readers with sensitive equipment in the deployment area.
- **Privacy and data protection:** identifiers linked to people (badges) fall under data protection law. Minimize data on tags and define retention periods.

### Worked Examples

**Example: Barcode Utilities (GS1 check digit, Code 128 checksum, element-string parsing, pixel sampling)**

```python
GS = "\x1d"
FIXED = {"00": 18, "01": 14, "11": 6, "17": 6}
VARIABLE = {"10": 20, "21": 20}  # maximum lengths (not enforced below)


def gs1_check_digit(data):
    """GTIN-8/12/13/14 and SSCC: weights 3,1,3,... from the right."""
    total = sum(int(d) * (3 if i % 2 == 0 else 1)
                for i, d in enumerate(reversed(data)))
    return (10 - total % 10) % 10


def valid_gtin(code):
    return code.isdigit() and gs1_check_digit(code[:-1]) == int(code[-1])


def code128b_checksum(text):
    values = [ord(c) - 32 for c in text]
    return (104 + sum(i * v for i, v in enumerate(values, start=1))) % 103


def parse_gs1(data):
    out, i = {}, 0
    while i < len(data):
        ai = data[i:i + 2]
        i += 2
        if ai in FIXED:
            out[ai] = data[i:i + FIXED[ai]]
            i += FIXED[ai]
        elif ai in VARIABLE:
            end = data.find(GS, i)
            end = len(data) if end == -1 else end
            out[ai] = data[i:end]
            i = end + 1
        else:
            raise ValueError(f"unsupported AI {ai}")
    return out


def pixels_per_module(module_mm, fov_mm, sensor_px):
    return module_mm / (fov_mm / sensor_px)


print(gs1_check_digit("400638133393"))
print(valid_gtin("4006381333931"), valid_gtin("4006381333932"))
print(gs1_check_digit("0950600013435"))
print(code128b_checksum("ABC"))
print(parse_gs1("01095060001343521727093010AB12" + GS + "21XYZ789"))
print(pixels_per_module(0.25, 40, 1280))
```

**Output**

```plaintext
1
True False
2
1
{'01': '09506000134352', '17': '270930', '10': 'AB12', '21': 'XYZ789'}
8.0
```

The parser handles only the AIs listed in its tables. A production parser needs the full GS1 AI table, length checks, and date validation.

**Example: SGTIN-96 Encoding and Decoding**

```python
PARTITION = {  # partition: (company_bits, company_digits, item_bits, item_digits)
    0: (40, 12, 4, 1), 1: (37, 11, 7, 2), 2: (34, 10, 10, 3), 3: (30, 9, 14, 4),
    4: (27, 8, 17, 5), 5: (24, 7, 20, 6), 6: (20, 6, 24, 7),
}


def gs1_check_digit(data):
    total = sum(int(d) * (3 if i % 2 == 0 else 1)
                for i, d in enumerate(reversed(data)))
    return (10 - total % 10) % 10


def encode_sgtin96(filter_value, company, item, serial):
    partition = next(p for p, v in PARTITION.items() if v[1] == len(company))
    cb, _, ib, idg = PARTITION[partition]
    if len(item) != idg:
        raise ValueError("item reference length does not match the partition")
    bits = 0x30
    for value, width in ((filter_value, 3), (partition, 3), (int(company), cb),
                         (int(item), ib), (serial, 38)):
        if value >= 1 \<\< width:
            raise ValueError("field overflow")
        bits = (bits << width) | value
    return f"{bits:024X}"


def decode_sgtin96(hex_epc):
    bits = int(hex_epc, 16)
    if bits \>\> 88 != 0x30:
        raise ValueError("not an SGTIN-96 EPC")
    partition = (bits >> 82) & 0x7
    cb, cd, ib, idg = PARTITION[partition]
    serial = bits & ((1 \<\< 38) - 1)
    item = (bits \>\> 38) & ((1 \<\< ib) - 1)
    company = (bits \>\> (38 + ib)) & ((1 \<\< cb) - 1)
    return (bits \>\> 85) & 0x7, str(company).zfill(cd), str(item).zfill(idg), serial


epc = encode_sgtin96(3, "0614141", "812345", 6789)
print(epc)
f, c, i, s = decode_sgtin96(epc)
print(f, c, i, s)
print(f"urn:epc:tag:sgtin-96:{f}.{c}.{i}.{s}")
data = i[0] + c + i[1:]
print(data + str(gs1_check_digit(data)))
```

**Output**

```plaintext
3074257BF7194E4000001A85
3 0614141 812345 6789
urn:epc:tag:sgtin-96:3.0614141.812345.6789
80614141123458
```

The last line rebuilds the GTIN-14: the first digit of the item reference is the indicator digit, and a check digit is appended.

**Example: UHF Link Budget and Slotted-ALOHA Efficiency**

```python
import math

C = 299_792_458.0


def read_range_m(freq_hz, eirp_w, tag_gain_dbi, tag_sens_dbm, tau=0.8, pol=0.5):
    lam = C / freq_hz
    g_tag = 10 ** (tag_gain_dbi / 10)
    p_th = 1e-3 * 10 ** (tag_sens_dbm / 10)
    return lam / (4 * math.pi) * math.sqrt(eirp_w * g_tag * tau * pol / p_th)


def aloha(n_tags, q):
    slots = 2 ** q
    singles = n_tags * (1 - 1 / slots) ** (n_tags - 1)
    return slots, singles, singles / slots


print(f"{read_range_m(915e6, 4.0, 2.0, -20.0):.1f} m")
print(f"{read_range_m(915e6, 4.0, -4.0, -20.0):.1f} m")
for q in range(4, 9):
    slots, singles, eff = aloha(100, q)
    print(f"Q={q} L={slots} singles={singles:.2f} eff={eff:.3f}")
```

**Output**

```plaintext
13.1 m
6.6 m
Q=4 L=16 singles=0.17 eff=0.011
Q=5 L=32 singles=4.31 eff=0.135
Q=6 L=64 singles=21.03 eff=0.329
Q=7 L=128 singles=46.00 eff=0.359
Q=8 L=256 singles=67.88 eff=0.265
```

The inputs are illustrative: a 4 W EIRP reader at 915 MHz, a tag with 2 dBi gain and –20 dBm chip sensitivity, a 0.8 power transmission coefficient, and a 0.5 polarization efficiency. Free-space results are upper bounds. The second line shows that a 6 dB drop in effective tag gain (for example, from detuning near metal) halves the range. The ALOHA results are for a single idealized frame with 100 tags. Efficiency per slot is highest near $L \approx n$ (Q = 7), while a larger frame reads more tags in the first round but wastes slots.

**Example: Building an NDEF URI Record and Type 2 TLV**

```python
def ndef_uri_record(uri):
    prefixes = {"https://www.": 0x02, "http://www.": 0x01,
                "https://": 0x04, "http://": 0x03}
    code, rest = 0x00, uri
    for prefix, value in prefixes.items():
        if uri.startswith(prefix):
            code, rest = value, uri[len(prefix):]
            break
    payload = bytes([code]) + rest.encode("utf-8")
    if len(payload) > 255:
        raise ValueError("payload needs a long (non-SR) record")
    header = 0xD1  # MB=1 ME=1 CF=0 SR=1 IL=0 TNF=0x01 (well-known)
    return bytes([header, 0x01, len(payload), 0x55]) + payload


def type2_tlv(message):
    return bytes([0x03, len(message)]) + message + b"\xFE"


record = ndef_uri_record("https://example.com")
print(record.hex().upper())
print(type2_tlv(record).hex().upper())
print(f"{record[0]:08b}")
```

**Output**

```plaintext
D1010C55046578616D706C652E636F6D
0310D1010C55046578616D706C652E636F6DFE
11010001
```

A Type 2 tag also needs a capability container and lock and memory configuration bytes, which depend on the chip. This example shows only the message and TLV wrapping.

**Example: Turning Raw Reads into Presence Events**

```python
def presence_events(reads, timeout_s):
    """reads: list of (time_s, epc, antenna). Emits ENTER and EXIT events."""
    last_seen, events = {}, []
    for t, epc, _ant in sorted(reads):
        for tag in [k for k, v in last_seen.items() if t - v > timeout_s]:
            events.append(("EXIT", tag, last_seen.pop(tag)))
        if epc not in last_seen:
            events.append(("ENTER", epc, t))
        last_seen[epc] = t
    for tag, t in last_seen.items():
        events.append(("EXIT", tag, t))
    return events


reads = [(0.0, "A", 1), (0.4, "A", 1), (0.5, "B", 2),
         (0.9, "A", 1), (5.0, "B", 2), (5.2, "B", 2)]
for event in presence_events(reads, timeout_s=2.0):
    print(event)
```

**Output**

```plaintext
('ENTER', 'A', 0.0)
('ENTER', 'B', 0.5)
('EXIT', 'A', 0.9)
('EXIT', 'B', 0.5)
('ENTER', 'B', 5.0)
('EXIT', 'B', 5.2)
```

EXIT events are emitted only after the timeout passes, so they arrive late relative to their time stamp (the last-seen time). Timeout length trades off false exits (a tag momentarily missed) against detection latency. A production version should also use antenna and RSSI logic and an expected-tag list.

### Common Pitfalls

- Testing tags in the lab on a bench and deploying them on metal cans, liquid containers, or dense pallets without a site trial.
- Assuming the datasheet read range applies in the installation.
- Treating each raw RFID read as a business event, which floods systems and creates false movements.
- Reading adjacent-lane tags at a portal because power is too high or antennas are aimed poorly, and not filtering by antenna or RSSI.
- Using a UID or EPC alone as proof of authenticity.
- Encoding identifiers without check digits or validation, so one mistyped digit propagates.
- Printing 2D symbols too small for the reader's pixel density, or covering error-correction capacity with decorations.
- Skipping symbol verification after direct part marking, or after downstream coating and machining processes.
- Ignoring quiet zones and contrast requirements when designing labels.
- Writing to tags without a plan for write endurance, locking, and concurrent access by multiple readers.
- Storing personal data on tags without a retention or privacy plan.
- Treating an NFC tag as a trusted source of commands or URLs, without validating content.
- Failing to record reader configuration (power, session, Q, filters), so behavior cannot be reproduced after a firmware update.
- Neglecting a fallback (human-readable text or barcode) when the tag or reader fails.

### Design Checklist

1. Define what must be identified (part, container, tool, person), at what granularity (type, batch, serial), and where in the process.
2. Choose the identifier scheme (GS1 keys, ISO/IEC 15459, or internal) and the data syntax before choosing the carrier.
3. Use the selection flow: rewrite need, read distance, line of sight, environment (metal, liquid, heat, chemicals), and volume.
4. For barcodes, set symbology, X-dimension, quiet zone, and print or mark method. Plan verification to ISO/IEC 15415, 15416, or TR 29158.
5. For RFID, select frequency band and regulatory profile, then chip, inlay, and encapsulation matched to the object material.
6. Run a site survey and read-zone tests with real objects, real fill levels, and real speed. Record read rate, RSSI, and false reads.
7. Define reader settings (power, session, Q, filters, Miller mode) and store them under configuration control.
8. Design middleware logic for presence, direction, and duplicate suppression, tied to expected data from MES or WMS.
9. Define the event schema (identifier, reader, antenna, time stamp, confidence, status) and the interface (OPC UA, MQTT, EPCIS).
10. Plan security: cryptographic tags where authenticity matters, back-end serialization checks, locked memory, controlled access to readers, and network segmentation.
11. Plan for lifecycle: tag replacement, label reprint, data migration when identifiers change, and firmware updates.
12. Confirm regulatory, safety, and privacy compliance for each deployment site.

**Conclusion**

Barcodes, RFID, and NFC form the identity layer of cyber-physical systems, each optimized for a different point on the cost, range, data capacity, and robustness curve. Barcodes give a universal, low-cost carrier and, in 2D form, a robust one for direct part marking. HF RFID and NFC give controlled short-range communication that suits configuration, access, and asset data. UHF RFID gives long-range, high-volume reading, at the price of RF engineering effort. Across all three, reliable Industry 4.0 identification depends on standardized identifiers, verified marks and measured read zones, edge logic that turns raw reads into trustworthy events, and security that does not rely on the identifier being secret.

**Verification Sources**

| Topic | Primary source to consult |
| --- | --- |
| Barcode symbologies and quality | ISO/IEC 15420 (EAN/UPC), 15417 (Code 128), 16388 (Code 39), 18004 (QR Code), 16022 (Data Matrix), 15415, 15416, TR 29158 |
| GS1 keys, AIs, check digits, Digital Link | GS1 General Specifications |
| EPC encodings and memory | GS1 EPC Tag Data Standard; EPC UHF Gen2 Air Interface Protocol |
| RFID air interfaces | ISO/IEC 18000 series, ISO/IEC 14443, ISO/IEC 15693, ISO 11784/11785, ISO/IEC 29167 |
| Reader protocol and events | GS1 LLRP, EPCIS and CBV standards |
| NFC modes and tag types | NFC Forum specifications; ISO/IEC 18092 |
| UHF regulation | National regulator rules (for example FCC Part 15, ETSI EN 302 208) and GS1 regulatory summaries |
| Unique identifiers and data syntax | ISO/IEC 15459, 15418, 15434 |

**Related Topics**

- GS1 Digital Link and serialization for traceability
- Machine vision for code reading and optical character recognition
- Direct part marking processes and verification
- Antenna design for RFID tags and readers
- RFID site surveys and read-zone tuning
- EPCIS 2.0 event modeling and supply-chain traceability
- OPC UA information models for identification devices
- Asset Administration Shell digital nameplates
- NFC-based commissioning and energy-harvesting tags
- Cryptographic authentication for tags (ISO/IEC 29167)
- Real-time location systems (UWB, BLE, active RFID)
- Data privacy and industrial cybersecurity for identification systems (IEC 62443)