## Industrial Identification Interfaces: RFID Readers and Code Readers


### Overview

**Industrial identification** attaches a machine-readable identity to a product, carrier, pallet, tool, or container and reads it automatically as the item moves through a plant. The identity is used for traceability, routing, recipe selection, quality assurance, and inventory. Two technology families dominate:

- **RFID (Radio-Frequency Identification):** a reader communicates by radio with a **transponder (tag)** attached to the object. Tags can be read without line of sight, through dirt and packaging, and many types can also be rewritten.
- **Optical code readers:** a scanner or camera decodes a printed or marked symbol. Examples are **1D barcodes**, **2D codes** (Data Matrix, QR Code), and direct part marks (DPM) that are laser-etched, dot-peened, or chemically etched into metal.

At the sensor and actuator level, both reader types behave like smart sensors. They are connected to a controller or a fieldbus through **serial links, discrete I/O, IO-Link, fieldbus interfaces (PROFINET, EtherNet/IP, EtherCAT), or plain TCP/IP sockets**. The reader performs the decoding locally and delivers a compact identification payload plus status information.

```mermaid
flowchart LR
    subgraph OBJ["Object"]
        TAG["RFID tag"]
        CODE["1D, 2D or DPM code"]
    end
    TAG <-->|"Radio, inductive or backscatter"| RR["RFID reader and antenna"]
    CODE -->|"Optical image"| CR["Code reader (scanner or camera)"]
    RR -->|"IO-Link, serial, fieldbus, TCP/IP"| CTRL["PLC or edge controller"]
    CR -->|"Serial, fieldbus, TCP/IP, discrete I/O"| CTRL
    CTRL --> MES["MES, WMS, traceability database"]
```

**Key Points**

- RFID reads **without line of sight** and can **write** data. Optical readers need a clear view, are cheap per label, and are immune to radio interference.
- Frequency band and coupling method (inductive near-field or far-field backscatter) determine range, speed, and behavior near metal and liquids.
- Optical reading quality depends on **contrast, resolution, lighting, and symbol quality**, not only on the reader.
- Both reader types usually deliver **identification data plus a status or quality indication** that the controller must evaluate.
- Interfaces range from simple serial and discrete I/O to **IO-Link** and **fieldbus function blocks** with handshake-based command interfaces.
- Common application patterns are **read on trigger**, **continuous read with filtering**, and **read/write of process data on the carrier**.

### Identification Technologies at a Glance

| Aspect | RFID | 1D barcode | 2D code (Data Matrix, QR) | Direct part mark (DPM) |
| --- | --- | --- | --- | --- |
| Line of sight | Not required | Required | Required | Required |
| Data capacity | Bytes to kilobytes | Tens of characters | Up to about 2 KB (symbology dependent) | As 2D code |
| Rewritable | Yes (most types) | No | No | No (permanent) |
| Read multiple items | Yes (UHF anti-collision) | Limited | One per image, or several with cameras | One per image |
| Tolerance to dirt | High | Low to medium | Medium (error correction helps) | Medium, depends on mark |
| Metal environment | Needs metal-mount tags | No issue | No issue | Designed for metal parts |
| Cost per item | Higher | Very low | Very low | Marking equipment cost |
| Typical use | Carriers, tools, pallets, logistics | Packaging, labels | Electronics, automotive, pharma | Engine and machine parts |

### RFID Fundamentals

#### System Components

- **Tag (transponder):** an antenna plus a chip with a unique identifier (UID or TID) and user memory. **Passive tags** harvest power from the reader field. **Active** and **battery-assisted passive (BAP)** tags have a battery, which extends range.
- **Antenna:** couples energy and data between reader and tag. It can be integrated into the reader (compact industrial heads) or external on a cable.
- **Reader (interrogator):** generates the field, modulates commands, demodulates tag responses, handles anti-collision, and presents data over its interface.
- **Controller or middleware:** the PLC or edge software that triggers reads and writes and consumes the data.

#### Frequency Bands and Standards

| Band | Typical frequency | Coupling | Representative standards | Typical industrial use |
| --- | --- | --- | --- | --- |
| LF | 125–134 kHz | Inductive near-field | ISO 11784/11785, ISO 14223 | Animals, harsh or metal-rich environments (legacy) |
| HF | 13.56 MHz | Inductive near-field | ISO/IEC 15693, ISO/IEC 14443, ISO/IEC 18000-3 | Tool identification, carriers, machine production lines |
| UHF | 860–960 MHz (regional allocation) | Far-field backscatter | ISO/IEC 18000-63, EPCglobal Gen2 (EPC UHF Gen2v2) | Logistics, pallets, long-range, multi-tag reading |
| NFC | 13.56 MHz | Inductive near-field | ISO/IEC 14443, NFC Forum specifications | Commissioning, short-range configuration |
| Microwave | 2.45 GHz | Far-field | ISO/IEC 18000-4 | Specialized, e.g., vehicle identification |

The UHF band is regulated regionally. Allowed frequency ranges and power limits differ between the EU (about 865–868 MHz), North America (902–928 MHz), and other regions, so readers are sold in region-specific variants.

#### Near-Field versus Far-Field Coupling

In **near-field (inductive)** systems at LF and HF, the reader coil and tag coil form a loosely coupled transformer. Power and data transfer through the magnetic field. The tag modulates its load, and the reader detects the change. Coupling decays steeply with distance, which gives a well-defined, controllable read zone.

In **far-field (backscatter)** UHF systems, the reader radiates an electromagnetic wave and the tag reflects a modulated portion of it.

Typical near-field region boundary:

$$r_{nf}\approx\frac{\lambda}{2\pi}$$

with the wavelength $\lambda=c/f$.

**Example**

At 13.56 MHz:

$$\lambda=\frac{3\times10^{8}}{13.56\times10^{6}}\approx22.1\ \text{m},\qquad r_{nf}\approx\frac{22.1}{2\pi}\approx3.5\ \text{m}$$

HF tags operate well inside this region, so inductive coupling applies. At 868 MHz:

$$\lambda\approx0.346\ \text{m},\qquad r_{nf}\approx0.055\ \text{m}$$

UHF systems operate mostly beyond this distance, so far-field backscatter applies.

#### Read Range Estimates

For a passive UHF tag, the **forward link** (reader powering the tag) usually limits range. The theoretical range from the Friis equation is:

$$d_{max}=\frac{\lambda}{4\pi}\sqrt{\frac{P_{EIRP}\,G_{tag}\,\tau}{P_{th}}}$$

where $P_{EIRP}$ is the radiated power of the reader (power times antenna gain), $G_{tag}$ is the tag antenna gain, $\tau$ is the power transmission coefficient (impedance match between antenna and chip, between 0 and 1), and $P_{th}$ is the minimum power needed to activate the chip.

**Example**

For $P_{EIRP}=3.28\ \text{W}$ (typical EU limit, 3.28 W EIRP corresponds to 2 W ERP), $G_{tag}=1.64$ (2.15 dBi), $\tau=0.8$, and $P_{th}=10\ \mu\text{W}$ ($-20\ \text{dBm}$) at 868 MHz:

```python
import math

c = 3e8
f = 868e6
lam = c / f
p_eirp = 3.28
g_tag = 1.64
tau = 0.8
p_th = 10e-6

d = lam / (4 * math.pi) * math.sqrt(p_eirp * g_tag * tau / p_th)
print(f"lambda = {lam:.3f} m, d_max = {d:.2f} m")
```

**Output**

```text
lambda = 0.346 m, d_max = 18.04 m
```

**[Inference]** This is an idealized free-space figure. Real installations typically achieve a fraction of it because of tag orientation, nearby metal and liquids, multipath reflections, a mismatch of the antenna, and the lower real-world sensitivity of chips mounted on objects. Treat it as an upper bound and verify the read zone on site.

#### Anti-Collision

When several tags are in the field, the reader must separate their replies.

- **HF (ISO/IEC 15693):** the reader uses slotted inventory with 1 or 16 slots. Tags answer in a slot chosen by the lowest bits of their UID.
- **UHF (EPC Gen2):** the reader uses a **Q-algorithm** (framed slotted ALOHA). It sets a slot counter with $2^{Q}$ slots, and each tag picks a random slot. The reader adapts $Q$ based on collisions and empty slots.

$$N_{slots}=2^{Q}$$

For framed slotted ALOHA, the maximum slot efficiency is about 36.8 % when the number of slots equals the number of tags:

$$\eta_{max}=\frac{1}{e}\approx0.368$$

**Example**

With 100 tags in the field and an ideal $Q$ choice ($2^{Q}\approx100$, so $Q=7$, which gives 128 slots), the reader needs on the order of $100/0.368\approx272$ slots to inventory all tags. If each slot takes about 1 ms, the inventory takes roughly 0.3 s. Actual times depend on the link timing parameters.

#### Tag Memory Organization

A typical **EPC Gen2** tag has four memory banks:

| Bank | Name | Content |
| --- | --- | --- |
| 00 | Reserved | Kill password and access password |
| 01 | EPC | CRC-16, protocol control bits, EPC identifier |
| 10 | TID | Tag identification, manufacturer and model (read-only) |
| 11 | User | Optional application data |

**HF tags (ISO/IEC 15693)** are organized in blocks of typically 4 bytes, with a UID of 8 bytes. Industrial **read/write tags** often use FRAM (ferroelectric memory) or EEPROM with sizes from 128 bytes to 64 KB.

Memory choices:

| Memory | Typical endurance | Write speed | Notes |
| --- | --- | --- | --- |
| EEPROM | About $10^{5}$ to $10^{6}$ write cycles (vendor specific) | Slower | Common and inexpensive |
| FRAM | Very high, often quoted as $10^{10}$ or more cycles | Fast | Favored for tags written at every station |

Both figures vary by vendor, so confirm in datasheets.

#### Environmental Effects

- **Metal:** a conductive surface detunes tag antennas and absorbs the field. Use **on-metal tags** (spacer, ferrite backing) or mount with a distance.
- **Liquids and water:** strongly attenuate UHF. LF and HF tolerate them better.
- **Temperature and chemicals:** industrial tags offer high-temperature (for example, paint-shop or autoclave) and chemical-resistant housings.
- **Interference:** nearby readers, motors, and drives can disturb readings. Reader-to-reader interference in UHF is managed with channel hopping, listen-before-talk (in regions that require it), and dense reader mode.

#### Data Transfer Time (HF Read/Write)

Reading $N$ bytes from an HF tag at a net data rate $R$ takes:

$$t_{read}\approx t_{setup}+\frac{8N}{R}$$

**Example**

For a tag read at about 26.5 kbit/s (high data rate setting of ISO 15693, single subcarrier) with a setup time of 15 ms and a request for 256 bytes:

$$t_{read}\approx15\ \text{ms}+\frac{8\times256}{26{,}500}\ \text{s}=15\ \text{ms}+77.3\ \text{ms}\approx92\ \text{ms}$$

On a moving carrier, the **dwell time** in the read zone must exceed this time with margin:

$$t_{dwell}=\frac{L_{zone}}{v}$$

For a 100 mm zone at 0.5 m/s, $t_{dwell}=0.2\ \text{s}$, which exceeds the 92 ms transfer time by about a factor of two. Writes are usually slower than reads, and exact timing depends on tag type and reader settings.

### Code Reader Fundamentals

#### Symbologies

| Symbology | Type | Typical capacity | Notes |
| --- | --- | --- | --- |
| Code 128 | 1D | Variable, full ASCII | Dense, widely used in logistics (GS1-128) |
| Code 39 | 1D | Alphanumeric subset | Older, lower density |
| EAN-13 / UPC-A | 1D | 13 or 12 digits | Retail |
| Interleaved 2 of 5 | 1D | Numeric | Packaging |
| Data Matrix (ECC 200) | 2D | Up to 3116 numeric or 2335 alphanumeric characters (maximum symbol) | Industrial marking, small footprint, strong error correction |
| QR Code | 2D | Up to 7089 numeric characters (maximum symbol) | Fast detection, common outside the strict industrial context |
| PDF417 | Stacked | Up to about 1.1 KB | Documents, labels |

**Data Matrix ECC 200** is the dominant choice for industrial marking because of its small size, error correction through Reed–Solomon codes, and good readability for direct part marking. It is defined in ISO/IEC 16022.

#### Optical Principles

A code reader captures an image of the symbol and decodes it. The key quantities are:

- **Module (X-dimension):** the width of the narrowest bar or the size of one cell.
- **Resolution:** pixels per module. A common rule of thumb is a minimum of about 2 to 3 pixels per module for robust decoding, with more for poor-contrast or DPM codes. **[Inference]** The exact requirement depends on the decoder and image quality.
- **Field of view (FOV):** the area the reader images at the working distance.
- **Depth of field (DOF):** the range of distances over which the code remains in focus.

Pixels per module:

$$p_{mod}=\frac{N_{px}\cdot x}{FOV}$$

where $N_{px}$ is the sensor pixel count along the FOV direction, $x$ is the module size, and $FOV$ is the field of view along the same direction.

**Example**

A camera with 1280 pixels across a 40 mm field of view reads a Data Matrix code whose modules are 0.25 mm:

$$p_{mod}=\frac{1280\times0.25}{40}=8\ \text{pixels per module}$$

This is well above the typical minimum, so the code is comfortably readable. If the FOV is enlarged to 120 mm, the value drops to $1280\times0.25/120\approx2.7$ pixels per module, which is near the practical limit.

Maximum code size that fits the FOV:

$$S_{max}=n\cdot x\ \ \text{(code side length for an }n\times n\text{ symbol)}$$

For a 20 × 20 module symbol with $x=0.25\ \text{mm}$, the side is $5\ \text{mm}$, plus a **quiet zone** of at least one module (Data Matrix) around the symbol.

#### Reader Types

| Type | Principle | Strengths | Limits |
| --- | --- | --- | --- |
| Laser line scanner | Moving laser beam across 1D code | Long range, fast, inexpensive | 1D codes only, moving parts (some designs) |
| Linear imager | Line sensor | Robust, no moving parts | 1D only |
| Area-imager camera reader | 2D image sensor and decoding algorithm | Reads 1D and 2D, multiple codes, any orientation | More processing, depends on lighting |
| Vision-system based reader | Smart camera with configurable tools | Image quality checks, verification, combined tasks | Cost, setup effort |
| Fixed-mount industrial reader | Housing with integrated illumination and optics | Production lines, trigger input | Needs correct mounting |
| Handheld scanner | Operator-aimed imager | Flexible, maintenance, picking | Operator dependent |

#### Illumination

Lighting often decides the success of a read.

- **Bright-field (diffuse or on-axis):** good for printed labels on matte surfaces.
- **Dark-field (low-angle):** enhances raised or dot-peened marks on metal.
- **Dome or diffuse light:** reduces glare on curved or shiny surfaces.
- **Polarized light:** suppresses specular reflections from glossy labels or films.
- **Color selection:** red light often gives high contrast on paper. Matching or complementary colors can improve contrast on colored backgrounds.

#### Image Capture on a Moving Object

The object moves during the exposure time, which blurs the image. The blur in pixels is:

$$b_{px}=\frac{v\cdot t_{exp}}{FOV/N_{px}}$$

For a safe read, keep $b_{px}\lesssim0.5$ to 1 pixel, or less than about a third of a module **[Inference]**.

**Example**

For $v=1\ \text{m/s}$, $FOV=60\ \text{mm}$ across $N_{px}=1280$ pixels (pixel size on the object $=0.0469\ \text{mm}$):

```python
v = 1.0              # m/s
fov = 0.060          # m
n_px = 1280
pixel_m = fov / n_px # object-space pixel size

for t_exp in (1e-3, 200e-6, 50e-6):
    blur_px = v * t_exp / pixel_m
    print(f"exposure {t_exp*1e6:6.0f} us -> blur {blur_px:5.2f} px")
```

**Output**

```text
exposure   1000 us -> blur 21.33 px
exposure    200 us -> blur  4.27 px
exposure     50 us -> blur  1.07 px
```

A 1 ms exposure smears the code across more than 20 pixels, so short exposures from strobed LED illumination (tens of microseconds) are used on fast lines. Short exposures require strong light, which is why integrated pulsed illumination is common.

#### Direct Part Marking (DPM) and Code Quality

DPM codes are produced by **laser marking, dot peening, electrochemical etching, or inkjet** directly on the part. Their contrast depends on the surface, the marking method, and the lighting, so decoding is harder than for printed labels.

Print quality is graded against standards:

- **ISO/IEC 15416** for linear barcodes.
- **ISO/IEC 15415** for 2D print quality (two-dimensional symbols).
- **ISO/IEC TR 29158 (AIM DPM-1-2006)** for direct part marking quality. **[Unverified]** Check the current edition of the standard for the grading parameters.

Grades are commonly expressed as 4 (A) down to 0 (F). Typical grading parameters include symbol contrast, modulation, fixed pattern damage, axial non-uniformity, grid non-uniformity, unused error correction, and decode.

#### Error Correction

Data Matrix ECC 200 and QR Code use **Reed–Solomon** codes, so a damaged symbol can still be decoded. For Reed–Solomon codes with $n_{ec}$ error-correction codewords, up to $\lfloor n_{ec}/2\rfloor$ unknown codeword errors can be corrected, or up to $n_{ec}$ erasures at known positions. **Unused error correction (UEC)** is a quality parameter: the larger the share of unused correction capacity after a successful decode, the more reserve the code has against wear and soiling.

QR Code offers four error-correction levels:

| Level | Approximate recoverable codewords |
| --- | --- |
| L | 7 % |
| M | 15 % |
| Q | 25 % |
| H | 30 % |

**Example**

A Data Matrix symbol with $n_{ec}=10$ error-correction codewords can correct up to 5 damaged codewords (unknown positions). One damaged codeword is one data module group that holds 8 bits, so a single scratch may corrupt several codewords at once.

### Reader Interfaces

#### Interface Overview

| Interface | RFID readers | Code readers | Typical use |
| --- | --- | --- | --- |
| RS-232 / RS-422 / RS-485 serial | Yes | Yes | Legacy, simple point-to-point, ASCII or binary frames |
| USB (HID keyboard or virtual COM) | Some | Yes (handheld) | PC and operator stations |
| Discrete I/O (trigger, good/bad outputs) | Yes | Yes | Simple triggering and result signaling |
| IO-Link | Yes (compact readers and RFID heads) | Yes (compact code readers) | Cabled to an IO-Link master, parameter handling by the master |
| PROFINET / EtherNet/IP / EtherCAT / Modbus TCP | Yes | Yes | Direct fieldbus integration |
| TCP/IP socket, REST, MQTT, OPC UA | Yes | Yes | IT integration and edge gateways |
| Wireless (Bluetooth, Wi-Fi) | Some | Handheld | Mobile use |

#### Trigger Modes

| Mode | Description | Typical application |
| --- | --- | --- |
| Hardware trigger | An external sensor (photoelectric) pulses a trigger input | Single object passing a station |
| Software trigger | A command over the network or serial link | Controller-managed timing |
| Continuous or free run | The reader reads constantly and filters repeated results | Unknown timing, handheld, multi-object |
| Presentation mode | The reader detects an object in front of it and triggers itself | Hand-presented items |
| Encoder trigger | Pulses from an encoder trigger reads at specific positions | Conveyor tracking |

To avoid reading the same code repeatedly in continuous modes, readers apply a **same-code timeout** or a duplicate filter. The timeout must be longer than the time the object stays in the read zone.

#### Serial Interfaces and Frame Handling

Classic serial readers output ASCII data with prefix and suffix characters (for example STX and ETX or CR and LF). The receiver must parse the frame, remove framing characters, and validate length.

**Example**

Parsing a code reader frame in Python: the frame is `STX | data | ETX`, with a trailing XOR checksum byte over the data (illustrative format):

```python
STX, ETX = 0x02, 0x03

def parse_frame(buf: bytes):
    if len(buf) < 4 or buf[0] != STX or buf[-2] != ETX:
        raise ValueError("bad framing")
    data = buf[1:-2]
    chk = 0
    for b in data:
        chk ^= b
    if chk != buf[-1]:
        raise ValueError("checksum mismatch")
    return data.decode("ascii")

payload = b"ABC123"
chk = 0
for b in payload:
    chk ^= b
frame = bytes([STX]) + payload + bytes([ETX, chk])
print(parse_frame(frame))
```

**Output**

```text
ABC123
```

**Note:** The frame layout above is illustrative. Real readers define their own prefix, suffix, and checksum rules in the configuration.

#### IO-Link Identification Devices

An **IO-Link** RFID or code reader connects as a smart device to an IO-Link master. The IO-Link master exposes the reader's process data in the cyclic I/O image and offers acyclic parameter access (ISDU). IO-Link process data is limited (up to 32 bytes per direction), so the reader typically uses a **command-and-status handshake** to transfer larger payloads in chunks. The exact process data layout, handshake bits, and parameters are defined in the manufacturer's IODD and documentation, and they differ between vendors. There is also an **IO-Link RFID** profile approach in the community. **[Unverified]** Check whether a given device conforms to a standardized profile or uses vendor-specific mapping.

#### Fieldbus Command Interface

Industrial identification readers on PROFINET, EtherNet/IP, or EtherCAT commonly use a **command-based cyclic interface** with these elements:

- **Control (output) data:** command code (for example read, write, reset), start address, length, and a **toggle or handshake bit** to start the command.
- **Status (input) data:** command acknowledgment, **busy**, **done**, and **error** bits, a result length, and a data buffer.
- **Function blocks:** PLC vendors or reader manufacturers provide function blocks that wrap this handshake.

To use such an interface, the PLC program follows this sequence:

```mermaid
sequenceDiagram
    participant PLC as PLC program
    participant R as Reader (fieldbus device)
    PLC->>R: Write command, address and length, set execute (toggle) bit
    R-->>PLC: Busy = 1, command accepted
    R->>R: Execute (RF transaction or image decode)
    alt Success
        R-->>PLC: Done = 1, result length, data buffer
    else Failure
        R-->>PLC: Error = 1, error code
    end
    PLC->>R: Clear execute bit
    R-->>PLC: Busy = 0, Done = 0 (ready for next command)
```

**Example**

A command-and-status handshake modeled as a state machine in Python (illustrative, vendor interfaces differ):

```python
from enum import Enum

class State(Enum):
    IDLE = 0
    BUSY = 1
    DONE = 2
    ERROR = 3

def step(state, execute, result):
    # result: None while running, ("ok", data) or ("err", code) when finished
    if state == State.IDLE:
        return State.BUSY if execute else State.IDLE
    if state == State.BUSY:
        if result is None:
            return State.BUSY
        return State.DONE if result[0] == "ok" else State.ERROR
    # DONE or ERROR persist until the PLC drops execute
    return State.IDLE if not execute else state

s = State.IDLE
trace = []
for execute, result in [(1, None), (1, None), (1, ("ok", b"\x12\x34")), (1, None), (0, None)]:
    s = step(s, execute, result)
    trace.append(s.name)
print(trace)
```

**Output**

```text
['BUSY', 'BUSY', 'DONE', 'DONE', 'IDLE']
```

Handshake rules to observe:

- Keep the execute bit set until **done or error** is reported, then clear it.
- Treat **busy** as a lock. Do not issue a new command while it is set.
- Always evaluate the **error code** and handle retries explicitly.
- Respect the reader's **maximum payload per transfer** and split larger reads or writes into chunks.

#### Data Encoding Between PLC and Reader

- **Byte order:** fieldbus I/O data may be big-endian or little-endian depending on the PLC and fieldbus. Siemens controllers typically use big-endian, and many Ethernet-based systems default to little-endian for some devices. Check the device description file.
- **Strings:** ASCII strings in fixed-length buffers need handling of padding and trailing characters.
- **UID presentation:** some readers deliver the UID most-significant byte first, others least-significant first. Confirm in the documentation, especially when comparing against a database of stored IDs.
- **Binary data on tags:** define a record layout (for example product ID, batch, step counter, flags) and keep it versioned.

**Example**

Decoding a tag payload with a defined layout: a 4-byte product ID, a 2-byte step counter, and a 1-byte flag field, in big-endian order:

```python
import struct

def decode_tag(payload: bytes):
    product_id, step, flags = struct.unpack(">IHB", payload)
    return {
        "product_id": product_id,
        "step": step,
        "ok": bool(flags & 0x01),
        "rework": bool(flags & 0x02),
    }

print(decode_tag(bytes([0x00, 0x01, 0xE2, 0x40, 0x00, 0x07, 0x01])))
```

**Output**

```text
{'product_id': 123456, 'step': 7, 'ok': True, 'rework': False}
```

#### Integration with IT Systems

Readers and edge gateways can publish identification events to higher-level systems:

- **TCP/IP socket or REST/JSON:** simple event delivery to custom software.
- **MQTT:** lightweight publish/subscribe with a broker, suitable for IIoT patterns.
- **OPC UA:** with companion specifications for identification devices. The **OPC UA for Automatic Identification (AutoID) companion specification** (OPC 30140) provides a model for RFID readers, code readers, and optical character recognition devices. **[Unverified]** Confirm the support level and version in each device's documentation.

Each event should carry at least an **identifier, timestamp, reader ID, read quality or status**, and, where relevant, **antenna or position** information.

### Industrial Interface Standards for Identification

| Standard or specification | Scope |
| --- | --- |
| **ISO/IEC 15693** | HF vicinity-coupling RFID (13.56 MHz), commonly used in industrial HF systems |
| **ISO/IEC 14443** | Proximity-coupling HF cards (NFC-related) |
| **ISO/IEC 18000 series** | Air interface parameters for various frequencies |
| **EPCglobal UHF Class 1 Gen 2 / ISO/IEC 18000-63** | UHF air interface |
| **ISO/IEC 15961 / 15962** | RFID data protocol and encoding rules |
| **ISO/IEC 15434, 15418, 15459** | Data formats and identifiers for AIDC (including GS1 application identifiers) |
| **GS1 General Specifications** | Identifier syntax (GTIN, SSCC, application identifiers) |
| **ISO/IEC 16022** | Data Matrix |
| **ISO/IEC 18004** | QR Code |
| **OPC UA AutoID (OPC 30140)** | Information model for identification devices |
| **IEC 61131-9 (IO-Link)** | Device-level link used by many compact readers |

Vendor interfaces such as Siemens RF and SIMATIC Ident function blocks, and Rockwell, Omron, Balluff, Pepperl+Fuchs, Turck, Sick, and Cognex reader interfaces, follow these standards for the radio or optical side but typically use **proprietary command sets** on the fieldbus and serial side. Always consult the device-specific documentation.

### Application Patterns

#### Station Gate with Hardware Trigger (Code Reader)

1. A photoelectric sensor detects the product and pulses the reader's trigger input.
2. The reader illuminates, captures an image, and decodes the code.
3. The reader sets a **good-read** output and sends the string to the PLC over the fieldbus.
4. The PLC compares the code against the expected recipe or order, releases the stopper or diverts the product on a mismatch.
5. On a no-read, the PLC retries once, then routes the product to a manual inspection lane.

Use the **read rate** to monitor quality:

$$\text{read rate}=\frac{N_{good}}{N_{total}}\times100\ \%$$

**Example**

If 9970 of 10{,}000 products are read successfully, the read rate is 99.7 %. For a production target of 99.9 %, investigate lighting, mark quality, and trigger timing.

#### Carrier-Based Production with Read/Write RFID Tags

A workpiece carrier holds an HF RFID tag with the product's process data.

1. At the **entry station**, the PLC writes order number, variant, and a step counter to the tag.
2. At each **work station**, a read head reads the tag, the PLC selects the matching program, and after processing writes back the result and increments the step counter.
3. At the **exit station**, the final data is read, uploaded to the MES, and the tag is cleared or reused.

Design points:

- Keep **critical data on the tag** (so the line works even if the network is down) and **detailed data in a database**, linked by a unique ID.
- Protect against **partial writes** during carrier movement. Use a **write-then-verify** step, or write a sequence number last, so a half-written record is detectable.
- Confirm that the **dwell time** exceeds the write time with margin.

**Example**

Integrity check for a record with a CRC-16/CCITT-FALSE checksum, so that a partially written record is detected:

```python
def crc16_ccitt(data: bytes, crc=0xFFFF):
    for byte in data:
        crc ^= byte << 8
        for _ in range(8):
            crc = ((crc << 1) ^ 0x1021) & 0xFFFF if crc & 0x8000 else (crc << 1) & 0xFFFF
    return crc

record = bytes([0x00, 0x01, 0xE2, 0x40, 0x00, 0x07, 0x01])
crc = crc16_ccitt(record)
stored = record + crc.to_bytes(2, "big")

# Verification after reading back
body, rx_crc = stored[:-2], int.from_bytes(stored[-2:], "big")
print(hex(crc), crc16_ccitt(body) == rx_crc)

# A corrupted record is detected
corrupted = bytes([0x00, 0x01, 0xE2, 0x40, 0x00, 0x08, 0x01]) + stored[-2:]
print(crc16_ccitt(corrupted[:-2]) == int.from_bytes(corrupted[-2:], "big"))
```

**Output**

```text
0xe0a9 True
False
```

The checksum value shown is for the byte sequence in this example, and other records produce other values.

#### Multi-Tag Reading in Logistics (UHF)

1. A portal with several antennas reads all tags on a pallet as it passes.
2. The reader performs repeated **inventory rounds**, applies **filters** (by EPC prefix or TID), and de-duplicates tags.
3. A **tag list** with RSSI, antenna number, and timestamps is delivered to the controller or edge gateway.
4. Software compares the list against the expected load and reports missing or extra items.

Practical tuning steps:

- Adjust **reader power, antenna angle, and polarization** (linear or circular).
- Use **session and target settings** (Gen2 sessions S0–S3) to control how often tags respond again.
- Shield the zone or reduce power to avoid **cross-reads** of tags on adjacent lanes.

#### Combining RFID and Code Reading

A common strategy is to use **both** technologies on the same item. The printed code provides a human-and-machine-readable fallback and a quality check, and the RFID tag provides fast, non-line-of-sight identification. A mismatch between the two identifiers can be flagged as a labeling error.

### Selection Guidance

```mermaid
flowchart TD
    A["Need to identify items automatically"] --> B{"Need to rewrite data on the item?"}
    B -->|Yes| C["RFID read/write tags (HF with FRAM, or UHF user memory)"]
    B -->|No| D{"Line of sight and clean marking available?"}
    D -->|Yes| E{"Code on metal part or very small?"}
    E -->|Yes| F["DPM Data Matrix with camera-based reader"]
    E -->|No| G["Printed 1D or 2D label with scanner or camera"]
    D -->|No| H{"Read distance above about 1 m or many tags at once?"}
    H -->|Yes| I["UHF RFID"]
    H -->|No| J["HF RFID"]
```

| Criterion | Guidance |
| --- | --- |
| Rewrite capability | Needed for decentralized data storage, so choose read/write RFID |
| Read distance | HF: centimeters to about 1 m. UHF: up to several meters. Optical: depends on optics and code size |
| Number of items at once | UHF RFID handles bulk reading, optical readers handle one or a few |
| Environment | Metal, liquids, heat, or paint favor specialized RFID tags or DPM |
| Cost per item | Printed codes are cheapest, RFID tags cost more but may be reusable |
| Existing infrastructure | Reuse fieldbus and reader families already in the plant |
| Traceability needs | Pharma and automotive often require 2D codes with quality grading |
| Regulation | UHF power and frequency limits are regional |

### Safety, Security, and Privacy

- **Radio emission:** RFID readers must comply with regional regulations on frequency and power, and equipment is certified for specific regions.
- **Cloning and tampering:** basic tags with only a UID can be copied. Use tags with **cryptographic authentication** (for example ISO/IEC 29167 air-interface security options or secure HF families) where counterfeiting matters. **[Unverified]** Support differs between tag chips, so check the datasheet.
- **Reader access:** disable unused services, change default credentials, and restrict network access to the reader's configuration interface.
- **Data protection:** if personal data is stored on tags or linked in databases, apply the applicable privacy rules.
- **Network segmentation:** place readers in the plant network segment with controlled routing to IT systems, following the IEC 62443 series for zones and conduits.
- **Functional safety:** standard identification readers are not safety devices. Do not use them for safety functions (for example, operator authentication for hazardous modes) without a safety-certified solution.

### Commissioning Workflow

1. **Select tag and reader type** based on environment, range, and data needs.
2. **Mount for the read zone:** keep metal clearance as specified, and align antenna or optics. For optical readers, set working distance, tilt angle (a slight tilt of about 10° to 15° reduces glare on shiny surfaces), and lighting.
3. **Connect and power** the reader (check supply voltage and shielding). Configure the interface (IP address, serial settings, or IO-Link port).
4. **Teach or configure** the reader: trigger mode, symbologies or tag protocol, output format, timeouts, and filters.
5. **Create a read-zone map:** move test tags or sample codes through the zone at the maximum production speed and record where reads succeed.
6. **Integrate into the PLC:** import the device description (GSD, EDS, or IODD), map I/O data, and implement the command handshake and error handling.
7. **Run a validation batch:** measure read rate and read time over a representative sample, including worst-case labels or tags.
8. **Document:** record configuration, firmware version, mounting geometry, lighting settings, and acceptance results.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| RFID: no read | Tag outside read zone, wrong frequency band, tag orientation | Distance, orientation, band and protocol, tag type |
| RFID: reads near metal fail | Antenna detuning by metal | Use on-metal tags, add spacer, reposition |
| RFID: intermittent reads | Dwell time too short, interference, power too low | Speed versus transfer time, reader power, nearby readers |
| RFID: reads of unwanted tags | Power too high, wide beam | Reduce power, narrow antenna pattern, filter by EPC |
| RFID: write fails | Write needs more time or power than read | Dwell time, reader write power, tag lock status |
| Code: no read | Insufficient contrast, blur, wrong focus | Lighting, exposure time, focus, pixel per module |
| Code: reads shiny labels poorly | Specular reflection | Tilt reader, use polarization or diffuse lighting |
| Code: DPM unreadable | Wrong lighting for the mark | Try dark-field or dome lighting, check mark quality grade |
| Code: wrong data format | Symbology settings or prefix/suffix mismatch | Enabled symbologies, character set, framing |
| Duplicate reads | Continuous mode without duplicate filter | Same-code timeout, trigger logic |
| PLC receives garbled strings | Byte order or padding mismatch | Endianness, string buffer handling, length field |
| Command never completes | Handshake not reset, busy stuck | Execute bit logic, error code, reader reset |
| Occasional no-read at high speed | Exposure blur, trigger delay | Strobe, trigger timing, encoder triggering |

### Best Practices

- Select the technology from **requirements** (rewrite, distance, environment, cost), not from habit.
- For RFID, **test with real tags on real carriers** in the actual installation, since range figures from datasheets are laboratory values.
- Use **on-metal tags** or a spacer on metal objects, and verify the orientation of tags relative to the antenna.
- For code readers, invest in **marking quality and lighting**, and monitor the **ISO print quality grade** over time.
- Make the **dwell time** and **exposure time** consistent with line speed, and trigger with sensors or encoders for reliability.
- Implement the command **handshake completely**, including error handling, retries, and timeouts in the PLC.
- Protect tag data with **CRC or sequence numbers**, and keep a **unique ID on the tag** as a key to the database.
- Plan **fallbacks** such as manual entry or secondary readers for no-reads.
- Track **read rate, read time, and error codes** as KPIs and expose them for maintenance.
- Segment and secure reader network access, and keep firmware and configuration backups.
- Behavior and limits vary by reader, tag, and firmware, so confirm parameters against the product documentation.

**Conclusion**

RFID readers and code readers are identification sensors that convert a physical item's identity into digital data for the controller. RFID uses radio coupling that works without line of sight and supports writing data to the item, with HF suited to short-range, controlled zones and UHF suited to long-range, multi-tag reading. Optical code readers decode 1D, 2D, and direct part marks and depend on contrast, resolution, illumination, and exposure. Both device classes connect through serial links, discrete I/O, IO-Link, fieldbus command interfaces, or IT protocols such as MQTT and OPC UA, and reliable systems depend on correct trigger timing, handshake implementation, data integrity checks, and read-quality monitoring.

**Related Topics**

- IO-Link integration of RFID and code readers, including IODD and process data handshakes
- Fieldbus function blocks for identification (PROFINET, EtherNet/IP, EtherCAT)
- OPC UA AutoID companion specification and edge-to-IT data modeling
- UHF Gen2 inventory parameters: sessions, targets, Q algorithm, dense reader mode
- ISO/IEC 15416 and ISO/IEC 15415 symbol quality grading, and DPM verification
- Machine vision illumination, optics selection, and strobed imaging
- GS1 identifiers (GTIN, SSCC) and traceability data models
- RFID tag security and ISO/IEC 29167 air-interface cryptography
- Wireless sensor networks and IO-Link Wireless for mobile identification
- IEC 62443 network segmentation for identification and sensor infrastructure
- Digital product passports and asset administration shell identification