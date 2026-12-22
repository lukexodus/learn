## CAN XL


### Overview

CAN XL (Controller Area Network eXtended Large) is the third generation of the CAN data link layer, after Classical CAN and CAN FD. It keeps the multi-master broadcast model and bitwise priority arbitration of earlier CAN generations. It extends the frame, the bit rate range, and the transceiver technology so that CAN can act as a backbone or sub-backbone network. CAN XL supports payloads of up to 2048 bytes and is fully backward compatible with CAN FD. It is intended for backbone and sub-backbone applications and is designed for easy integration into TCP/IP network systems. The CiA Special Interest Group on CAN XL has specified the protocol since December 2018. [CAN XL and 10BASE-T1S——Dataline Performance of Two New Actors in The Networking Arena +2](https://en.sekorm.com/news/54711857.html)

The main architectural changes relative to CAN FD are:

1. **Priority and addressing are separated.** An 11-bit priority ID carries only the arbitration priority, and a separate 32-bit acceptance field (AF) carries addressing or content information. [can-cia](https://www.can-cia.org/can-knowledge/can-xl)
2. **The frame carries upper-layer metadata.** These are an 8-bit Service Data Unit Type (SDT), a Simple Extended Content (SEC) flag, and an 8-bit Virtual CAN network ID (VCID).
3. **The error protection is stronger.** A 13-bit Preface CRC (PCRC) in the control field and a 32-bit Frame CRC (FCRC) are cascaded, so the FCRC protects the whole frame including the PCRC. [can-cia](https://www2.can-cia.org/can-knowledge/can/can-xl)[can-cia](https://old.can-cia.org/can-knowledge/can/can-xl)
4. **The data phase is faster and uses new transceivers.** The CAN SIC XL transceiver has a SIC mode for the arbitration phase and a FAST mode with a push-pull transmitter for the data phase, reaching up to 20 Mbit/s. [can-cia](https://can-cia.org/fileadmin/cia/documents/publications/cnlm/september_2024/cnlm_24-3_p30_physical_layer_options_in_can_xl_networks_magnus_maria_hell_infineon.pdf)

**Key Points**

- The data field is 1 to 2048 bytes in 1-byte steps. The 11-bit DLC field holds the length minus 1.
- Only 11-bit priority IDs exist. There are no 29-bit extended identifiers and no remote frames.
- Arbitration is bitwise on the priority ID, so the lowest numeric value wins. A priority ID must be unique per transmitting node.
- The acceptance field (AF), SDT, and VCID are not part of arbitration. Receivers use them for acceptance filtering and upper-layer dispatch.
- The frame switches from the nominal to the XL data bit rate inside the Arbitration-to-Data Sequence (ADS). It switches back in the Data-to-Arbitration Sequence (DAS).
- Dynamic bit stuffing is used in the arbitration phase. Fixed bit stuffing is used in the XL data phase.
- Fault confinement (TEC and REC counters, error active, error passive, bus off) follows the CAN model.
- The optional PWM coding and transceiver mode switching are what enable data rates above what a SIC-only transceiver supports.
- CAN XL relies on higher-layer specifications (CiA 611-1 SDT definitions, CiA 612 guidelines, CiA 613 add-on services) for practical use.

### Prerequisite Refresher

- **Dominant and recessive levels:** A CAN bus bit is dominant (logical 0) when at least one node drives it, and recessive (logical 1) otherwise. The bus behaves as a wired-AND.
- **Bitwise arbitration:** Contending nodes send their identifier MSB first and read the bus back. A node that sends recessive but reads dominant loses and becomes a receiver. The lowest identifier wins without corrupting the frame.
- **Bit stuffing:** Dynamic stuffing inserts a complementary bit after five equal bits, so six equal bits indicate a stuff error. Fixed stuffing inserts a stuff bit at predetermined positions regardless of content.
- **CRC:** The transmitter appends a cyclic redundancy check over the frame content. Receivers recompute it and flag mismatches as CRC errors.
- **CAN FD:** CAN FD uses a nominal-rate arbitration phase and a faster data phase of up to 64 bytes. The BRS bit selects the rate switch, and the ESI bit reports the transmitter's error state.
- **Error confinement:** The Transmit Error Counter (TEC) and Receive Error Counter (REC) move a node between error active (below 128), error passive (128 or above), and bus off (TEC of 256 or above).

### Positioning Among CAN Generations

| Property | Classical CAN | CAN FD | CAN XL |
| --- | --- | --- | --- |
| Maximum payload | 8 bytes | 64 bytes | 2048 bytes |
| Identifier | 11-bit or 29-bit, priority and content | 11-bit or 29-bit, priority and content | 11-bit priority ID, plus 32-bit AF and 8-bit VCID |
| Length coding | 4-bit DLC, linear 0 to 8 | 4-bit DLC, non-linear above 8 | 11-bit DLC, length = DLC + 1 |
| Remote frames | Yes | No | No |
| Arbitration rate | Up to 1 Mbit/s | Up to 1 Mbit/s | Up to 1 Mbit/s (typically 500 kbit/s or lower) |
| Data-phase rate | Same as arbitration | Typically 2 to 8 Mbit/s | Up to about 8 to 10 Mbit/s with SIC mode, up to 20 Mbit/s with FAST mode (varies by source and topology) |
| CRC | 15-bit | 17-bit or 21-bit | 13-bit PCRC plus 32-bit FCRC |
| Stuffing | Dynamic | Dynamic, fixed in CRC field | Dynamic in arbitration phase, fixed in data phase |
| Transceiver | High-speed CAN | High-speed CAN, CAN SIC | CAN SIC, CAN SIC XL (SIC and FAST modes) |
| Upper-layer metadata | None | None | SDT, SEC, VCID |

Vendor material lists CAN SIC with CAN XL at up to 8 Mbit/s and CAN SIC XL with CAN XL at up to 20 Mbit/s, both with 2048-byte frames. Other descriptions give a 1 Mbit/s arbitration ceiling and a 10 Mbit/s data-phase target. The ceiling in a real network depends on the transceiver, topology, and stub lengths. [can-cia](https://www.can-cia.org/fileadmin/cia/media/images/Service/events/china_roadshow_presentations/5.nxp_can_xl_use_cases_and_technology_strengths.pdf)[renesas](https://www.renesas.com/blogs/art-networking-series-4-can-xl-and-10base-t1s-dataline-performance-two-new-actors-networking-arena)

#### Standards and Document Series

| Document | Scope |
| --- | --- |
| ISO 11898-1 (2024 edition) | Data link layer including CAN XL [verify the edition number for your project] |
| ISO 11898-2 (2024 edition) | High-speed physical layer including CAN SIC |
| CiA 610-1 | CAN XL data link layer (DLL) and physical coding sub-layer (PCS) |
| CiA 610-3 | Physical medium attachment (PMA), CAN SIC XL transceiver |
| CiA 611-1 | Higher-layer functions: SDT definitions |
| CiA 612 | Guidelines and application notes |
| CiA 613 | Add-on services |

The CiA series are 610 for the specification and test plans, 611 for higher-layer services, 612 for guidelines and application notes, and 613 for add-on services. [can-cia](https://www2.can-cia.org/can-knowledge/can/can-xl)

### Protocol Architecture

| Layer | Function in CAN XL |
| --- | --- |
| Higher layers | Use SDT to tell what the payload is (for example Ethernet frame, CAN frame, or content-addressed message) |
| LLC (logical link control) | Acceptance filtering, overload notification, recovery management. The LLC frame holds the contents for all CAN frame formats |
| MAC (medium access control) | Framing, arbitration, error detection and signaling, fault confinement |
| PCS (physical coding sub-layer) | Bit timing, bit stuffing, bit-rate switching, optional PWM coding |
| PMA (physical medium attachment) | Transceiver: SIC mode and FAST mode |

The LLC frame fields are the frame type (FTYP), BRS, ESI, SDT, SEC, DLC, VCID, AF, and the LLC data. The LLC frame supports all three CAN generations, with only some of the fields used by CAN XL. CAN XL nodes can transmit and receive all frame formats specified in ISO 11898-1:2015. [CAN XL (extended data-field length) +2](https://www.can-cia.org/can-knowledge/can-xl)

### Frame Format

CAN XL has a single data frame format, the XL frame format (XLFF). It carries 1 to 2048 bytes of data and the length can change in 1-byte steps. [can-cia](https://www2.can-cia.org/can-knowledge/can/can-xl)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 330" width="740" height="330" font-family="monospace" font-size="10">
<title>CAN XL Frame Layout (svg_diagram)</title>
<text x="10" y="20" font-size="14" font-weight="bold" fill="currentColor">CAN XL Frame Layout (svg_diagram)</text>
<rect x="10" y="40" width="40" height="40" fill="none" stroke="currentColor" />
<text x="30" y="64" text-anchor="middle" fill="currentColor">SOF</text>
<rect x="50" y="40" width="130" height="40" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="115" y="64" text-anchor="middle" fill="currentColor">Priority ID (11)</text>
<rect x="180" y="40" width="40" height="40" fill="none" stroke="currentColor" />
<text x="200" y="64" text-anchor="middle" fill="currentColor">RRS</text>
<rect x="220" y="40" width="40" height="40" fill="none" stroke="currentColor" />
<text x="240" y="64" text-anchor="middle" fill="currentColor">IDE</text>
<rect x="260" y="40" width="40" height="40" fill="none" stroke="currentColor" />
<text x="280" y="64" text-anchor="middle" fill="currentColor">FDF</text>
<rect x="300" y="40" width="40" height="40" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="320" y="64" text-anchor="middle" fill="currentColor">XLF</text>
<rect x="340" y="40" width="50" height="40" fill="none" stroke="currentColor" />
<text x="365" y="64" text-anchor="middle" fill="currentColor">resXL</text>
<rect x="390" y="40" width="80" height="40" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="430" y="64" text-anchor="middle" fill="currentColor">ADS (4)</text>
<text x="10" y="100" fill="currentColor">Row 1: arbitration phase at nominal rate. The rate switch happens inside ADS (ADH to DH1 boundary).</text>
<rect x="10" y="120" width="70" height="40" fill="none" stroke="currentColor" />
<text x="45" y="144" text-anchor="middle" fill="currentColor">SDT (8)</text>
<rect x="80" y="120" width="40" height="40" fill="none" stroke="currentColor" />
<text x="100" y="144" text-anchor="middle" fill="currentColor">SEC</text>
<rect x="120" y="120" width="100" height="40" fill="none" stroke="currentColor" />
<text x="170" y="144" text-anchor="middle" fill="currentColor">DLC (11)</text>
<rect x="220" y="120" width="50" height="40" fill="none" stroke="currentColor" />
<text x="245" y="144" text-anchor="middle" fill="currentColor">SBC (3)</text>
<rect x="270" y="120" width="110" height="40" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="325" y="144" text-anchor="middle" fill="currentColor">PCRC (13)</text>
<rect x="380" y="120" width="70" height="40" fill="none" stroke="currentColor" />
<text x="415" y="144" text-anchor="middle" fill="currentColor">VCID (8)</text>
<rect x="450" y="120" width="180" height="40" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="540" y="144" text-anchor="middle" fill="currentColor">Acceptance Field AF (32)</text>
<text x="10" y="180" fill="currentColor">Row 2: control phase at XL data rate. PCRC covers the fields from SOF up to, but not including, itself.</text>
<rect x="10" y="200" width="300" height="40" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="160" y="224" text-anchor="middle" fill="currentColor">Data field (1 to 2048 bytes)</text>
<rect x="310" y="200" width="130" height="40" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="375" y="224" text-anchor="middle" fill="currentColor">FCRC (32)</text>
<rect x="440" y="200" width="60" height="40" fill="none" stroke="currentColor" />
<text x="470" y="224" text-anchor="middle" fill="currentColor">FCP (4)</text>
<rect x="500" y="200" width="60" height="40" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="530" y="224" text-anchor="middle" fill="currentColor">DAS (4)</text>
<rect x="560" y="200" width="40" height="40" fill="none" stroke="currentColor" />
<text x="580" y="224" text-anchor="middle" fill="currentColor">ACK</text>
<rect x="600" y="200" width="40" height="40" fill="none" stroke="currentColor" />
<text x="620" y="224" text-anchor="middle" fill="currentColor">ACKd</text>
<rect x="640" y="200" width="70" height="40" fill="none" stroke="currentColor" />
<text x="675" y="224" text-anchor="middle" fill="currentColor">EOF (7)</text>
<text x="10" y="260" fill="currentColor">Row 3: data, FCRC and FCP at XL data rate. DAS switches back to nominal rate. ACK, ACKd and EOF at nominal rate.</text>
<text x="10" y="286" fill="currentColor">Legend: ADS = arbitration to data sequence, DAS = data to arbitration sequence, SBC = stuff bit count,</text>
<text x="10" y="302" fill="currentColor">FCP = format check pattern, ACKd = ACK delimiter. Darker boxes mark fields specific to CAN XL.</text>
<text x="10" y="318" fill="currentColor">Transmission order is left to right, row 1 first. Intermission (3 bits) follows EOF.</text>
</svg>

#### Field Reference

| Field | Length (bits) | Content and purpose |
| --- | --- | --- |
| SOF | 1 | Dominant start of frame, hard synchronization |
| Priority ID | 11 | Arbitration priority. Upper 11 bits position shared with the base identifier of other formats |
| RRS | 1 | Remote request substitution, sent dominant. XL has no remote frames |
| IDE | 1 | Dominant, selects the base format |
| FDF | 1 | Recessive, marks a non-Classical frame |
| XLF | 1 | Recessive, marks a CAN XL frame. It occupies the position of the reserved bit of a CAN FD frame |
| resXL | 1 | Reserved, sent dominant |
| ADS | 4 | Fixed-form sequence in which the bit rate (and optionally the transceiver mode) changes. Includes ADH, DH1, and DL1 |
| SDT | 8 | Service data unit type, describes the payload and the next-layer protocol |
| SEC | 1 | Simple extended content flag, its meaning depends on the SDT |
| DLC | 11 | Data length code, 0 to 2047. Data length = DLC + 1 |
| SBC | 3 | Stuff bit count of the arbitration phase, with parity |
| PCRC | 13 | Preface CRC over the earlier fields |
| VCID | 8 | Virtual CAN network ID |
| AF | 32 | Acceptance field, node address or content label |
| Data | 8 to 16384 | Payload, 1 to 2048 bytes |
| FCRC | 32 | Frame CRC over the whole frame, including the PCRC |
| FCP | 4 | Format check pattern, confirms synchronization and marks the end of the data phase |
| DAS | 4 | Fixed-form sequence for the return to the nominal bit rate (includes DAH) |
| ACK slot and delimiter | 1 + 1 | Receivers drive the ACK slot dominant |
| EOF | 7 | Recessive end of frame |
| Intermission | 3 | Recessive interframe space |

The DLC is 11 bits wide with values 0 to 2047, so the payload length is DLC plus 1, giving 1 to 2048 bytes. The SBC reports the number of dynamic stuff bits inserted during the arbitration phase. It is Gray coded with an even parity bit, with valid counts of 0 to 3. The PCRC is a 13-bit CRC computed over the arbitration and control phase fields up to the PCRC itself. The FCRC is a 32-bit CRC computed over the entire frame. [can xl serial protocol decoding +3](https://www.picotech.com/library/oscilloscopes/can-xl-serial-protocol-decoding)

Field order in this table follows decoder and vendor documentation. Confirm bit positions and any fields not shown here against CiA 610-1 before implementing a decoder.

Compared with a CAN FD frame, the XL frame has no BRS or ESI bit. The switch to the XL data phase is part of the frame format, and the data-phase bit timing may or may not differ from the nominal timing depending on configuration [verify against CiA 610-1]. [can-cia](https://www.can-cia.org/fileadmin/cia/media/images/Service/events/china_roadshow_presentations/5.nxp_can_xl_use_cases_and_technology_strengths.pdf)

### Priority, Addressing, and Upper-Layer Fields

#### Priority ID

The priority ID is the 11-bit field that earlier generations called the base identifier, and CAN XL supports only 11 bits in this first arbitration field. Two nodes must never send frames with the same priority ID at the same time. Identical IDs would not be resolved by arbitration, and the frames would collide in later fields and produce bit errors. Because there are only 2048 values, the priority ID space is usually allocated per node or per traffic class. Many different messages from one node can share a priority value, since content is identified by the AF. [renesas](https://www.renesas.com/blogs/art-networking-series-4-can-xl-and-10base-t1s-dataline-performance-two-new-actors-networking-arena)

#### Acceptance Field (AF)

The 32-bit AF is part of the 64-bit hardware acceptance filter of the CAN XL controller and may hold a node address or content-indicating information. The AF does not take part in arbitration. This is the practical effect of separating priority from addressing: the ID that decides bus access no longer has to double as the full message name. [can-cia](https://old.can-cia.org/can-knowledge/can/can-xl)

#### Service Data Unit Type (SDT)

The SDT is similar to the EtherType in Ethernet, because it indicates which higher-layer protocol is used. The first version of CiA 611-1 defines SDT values for content-based addressing, node addressing, tunneling of Ethernet frames, and mapped Classical CAN and CAN FD frames. The numeric SDT assignments are in CiA 611-1 and are not repeated here. [can-cia](https://www.can-cia.org/can-knowledge/can-xl)[can-cia](https://old.can-cia.org/fileadmin/resources/documents/publications/cnlm_issues/december_2020/20-4_p4_third_generation_of_the_can_data_link_layer_protocol_yao_yao_cia.pdf)

#### Simple Extended Content (SEC)

The meaning of the SEC flag is determined by the SDT value. Consult CiA 611-1 and the CiA 613 add-on documents for SDT-specific meanings, such as extended header or secured-payload signaling [verify]. [picotech](https://www.picotech.com/library/oscilloscopes/can-xl-serial-protocol-decoding)

#### Virtual CAN Network ID (VCID)

The 8-bit VCID allows up to 256 logical networks on one physical CAN XL network segment. It is comparable to the VLAN concept in Ethernet. It also lets several logical networks that use the same SDT run on the same cable. [CAN XL (extended data-field length) +2](https://www.can-cia.org/can-knowledge/can-xl)

| Field | Role | Takes part in arbitration | Typical use |
| --- | --- | --- | --- |
| Priority ID (11) | Bus access priority | Yes | Latency control |
| AF (32) | Node address or message label | No | Acceptance filtering, routing |
| SDT (8) | Payload type | No | Dispatch to the right protocol handler |
| VCID (8) | Logical network | No | Traffic separation, virtualization |
| SEC (1) | SDT-dependent flag | No | Protocol extension |

### Arbitration and Coexistence

#### Arbitration Rules

CAN XL arbitration works exactly as in earlier generations: the 11 priority ID bits are sent MSB first and compared with the bus level at the nominal bit rate. The lowest value wins. When two frames have the same leading 11 bits, the bits that follow decide. The XLF bit sits where a CAN FD frame carries its reserved bit, so the following ranking results (lower position wins):

| Rank | Frame type (same leading 11 ID bits) | Bits sent after the ID (RTR/RRS, IDE, then format bits) |
| --- | --- | --- |
| 1 | Classical data frame | 0, 0, 0 (r0 dominant) |
| 2 | CAN FD frame | 0, 0, 1 (FDF), 0 (reserved) |
| 3 | CAN XL frame | 0, 0, 1 (FDF), 1 (XLF) |
| 4 | Classical remote frame | 1 (RTR recessive) |
| 5 | Extended-format frame (CAN or CAN FD) | 1 (SRR recessive), 1 (IDE recessive) |

Sharing an ID across formats is an anti-pattern. This ranking is a worst-case reference for gateways and mixed networks.

**Example**

```python
# Bits sent AFTER the 11 common ID bits, for frames with identical leading IDs.
# 0 = dominant, 1 = recessive. Lower sequence wins arbitration.
frames = {
    "Classic data":   [0, 0, 0],        # RTR, IDE, r0
    "Classic remote": [1, 0, 0],        # RTR recessive
    "CAN FD":         [0, 0, 1, 0],     # RRS, IDE, FDF, reserved bit dominant
    "CAN XL":         [0, 0, 1, 1, 0],  # RRS, IDE, FDF, XLF, resXL
    "Extended frame": [1, 1],           # SRR, IDE recessive
}

ranking = sorted(frames.items(), key=lambda kv: kv[1])
for i, (name, bits) in enumerate(ranking, 1):
    print(f"{i}. {name:<16}{''.join(map(str, bits))}")
```

**Output**

```text
1. Classic data    000
2. CAN FD          0010
3. CAN XL          00110
4. Classic remote  100
5. Extended frame  11
```

#### Mixed Networks

- CAN XL can still be used with typical CAN, high-speed CAN, or CAN SIC transceivers on mixed-mode buses when a high bit rate is not required. [picotech](https://www.picotech.com/library/?p=1372)
- The CAN SIC XL transceiver can carry Classical CAN, CAN FD, CAN FD Light, and CAN XL traffic. The FAST mode is used only during the XL data phase of XL frames. [can-cia](https://can-cia.org/fileadmin/cia/documents/publications/cnlm/september_2024/cnlm_24-3_p30_physical_layer_options_in_can_xl_networks_magnus_maria_hell_infineon.pdf)
- A CAN FD controller that implements ISO 11898-1:2015 protocol exception handling sees the recessive XLF bit in its reserved-bit position and ignores the frame until it observes 11 consecutive recessive bits. Controllers without this behavior flag errors on XL traffic, so check the datasheet. Fixed stuff bits at every 11th position keep long recessive runs out of the XL data phase, which probably helps such controllers stay silent for the whole frame [Inference].
- FAST mode needs CAN SIC XL transceivers on all nodes of the segment. Nodes with standard transceivers can only take part where the bus stays in SIC mode.
- Gateways between XL and FD or Classical segments must split, repack, or tunnel payloads larger than 64 or 8 bytes, and they must map the priority ID, AF, SDT, and VCID.

### Bit Rate Switching, Sequences, and Stuffing

#### Phases of a Frame

```mermaid
flowchart TD
    A["Arbitration phase at nominal rate: SOF, priority ID, RRS, IDE, FDF, XLF, resXL"] --> B["ADS: 4 fixed-form bits, switch at ADH to DH1 boundary"]
    B --> C{"Transceiver mode switching enabled?"}
    C -- "Yes" --> D["ADH duration signals transceiver: SIC mode to FAST mode"]
    C -- "No" --> E["Transceiver stays in SIC mode"]
    D --> F["XL data phase at XL bit rate: SDT, SEC, DLC, SBC, PCRC, VCID, AF, data, FCRC, FCP"]
    E --> F
    F --> G["DAS: switch back to nominal rate, DAH signals FAST to SIC"]
    G --> H["Nominal rate: ACK slot, ACK delimiter, EOF, intermission"]
```

The bit rate switches from the nominal rate to the XL data-phase rate at the boundary between the ADH bit and the DH1 bit in the ADS field. In CAN FD the change is done in a single bit, whereas the transition takes longer in CAN XL to make this sensitive step more robust. In the DAS, the bit rate is switched from the XL data bit time back to the nominal bit time. No bit stuffing is used during the final nominal-rate phase that follows. [Controller Area Network extended data-field length (CAN XL) +3](https://www2.can-cia.org/can-knowledge/can/can-xl)

#### Stuffing

| Region | Stuffing rule |
| --- | --- |
| SOF to resXL (arbitration phase) | Dynamic: complementary bit after five equal bits. The count is reported in the SBC field |
| ADS | Fixed-form bits |
| From DL1 to the end of the FCRC | Fixed: a stuff bit at every 11th bit position, independent of content |
| FCP, DAS, ACK, EOF | Fixed-form fields, no stuffing |

Fixed stuffing begins at the DL1 bit of the ADS and inserts a stuff bit at every 11th bit position regardless of the preceding pattern. The stuff bit has the opposite polarity of the preceding bit [verify against CiA 610-1]. Fixed stuffing gives a frame length that depends only on the payload, apart from the few dynamic stuff bits in the arbitration phase, and it avoids the weakness of dynamic stuffing in long frames, where a corrupted stuff bit can shift the following bits. [picotech](https://www.picotech.com/library/oscilloscopes/can-xl-serial-protocol-decoding)

#### Bit Timing

A CAN XL controller has independent bit timing configurations for the nominal phase and the XL data phase, each with its own prescaler, time segments, and synchronization jump width.

$$t_{bit} = (1 + N_{Seg1} + N_{Seg2}) \cdot t_q, \qquad t_q = \frac{BRP}{f_{clk}}, \qquad SP = \frac{1 + N_{Seg1}}{1 + N_{Seg1} + N_{Seg2}}$$

Typical sample points and register encodings differ between controllers. As in CAN FD, a transmitter delay compensation mechanism sets a secondary sample point for the transmitter's own read-back at high data rates [verify the exact mechanism in the controller reference manual].

### Error Detection and Fault Confinement

#### Detection Mechanisms

| Error type | Detected by | Condition |
| --- | --- | --- |
| Bit error | Transmitter | Monitored level differs from sent level (except in arbitration and the ACK slot) |
| Stuff error | All nodes | Six equal bits in the dynamically stuffed region, or a violated fixed stuff bit in the data phase |
| Form error | All nodes | A fixed-form bit has the wrong value (for example in ADS, FCP, DAS, delimiters, EOF) |
| SBC error | Receivers | Received stuff bit count or its parity does not match the receiver's own count |
| PCRC error | Receivers | The preface CRC does not match |
| FCRC error | Receivers | The frame CRC does not match |
| ACK error | Transmitter | No dominant bit in the ACK slot |

The two cascaded CRCs consist of the 13-bit PCRC in the control field and the 32-bit FCRC in the CRC field. A plausible reason for the early PCRC is that a receiver can trust the DLC and other header fields before it has seen the whole frame [Inference]. CiA describes the scheme as giving a true Hamming distance of 6. The CRC polynomials were proposed by the University of Stuttgart. The polynomials and exact coverage are in CiA 610-1. [Controller Area Network extended data-field length (CAN XL) +2](https://www2.can-cia.org/can-knowledge/can/can-xl)

The format check pattern (FCP) lets a receiver confirm that it is still synchronized with the transmitter and announces the end of the data phase. [renesas](https://www.renesas.com/blogs/art-networking-series-4-can-xl-and-10base-t1s-dataline-performance-two-new-actors-networking-arena)

#### Fault Confinement

The TEC and REC counters, the error active, error passive, and bus-off states, and the recovery rule of 128 occurrences of 11 consecutive recessive bits follow the CAN model [verify details in ISO 11898-1]. Error signaling uses error flags and delimiters at the nominal bit rate, and the handling of errors detected inside the fast XL data phase is specified in the standard and implemented in the controller. Check the controller documentation for how error frames start after a data-phase error.

#### Residual Risks

- As in all CAN generations, the ACK confirms only that at least one node received the frame.
- Rare inconsistent duplicates or omissions at the end of a frame remain possible, so safety-relevant data still needs end-to-end protection (sequence counter, CRC, timeout).
- A 2048-byte frame makes each retransmission and each blocking event longer.

### Physical Layer: CAN SIC XL

The CAN SIC XL transceiver provides fast signal edges, low ringing, and the symmetry needed for high-speed data transfer. It operates in two main modes: [picotech](https://www.picotech.com/library/?p=1372)

| PMA mode (CiA 610-3) | Protocol phase | Behavior |
| --- | --- | --- |
| Arbitration mode (SIC mode) | Arbitration phase, ACK, EOF | Dominant and recessive signaling with active suppression of ringing, compatible with CAN SIC transceivers |
| Data TX mode (FAST TX) | XL data phase, transmitting node | Push-pull drive of the bus |
| Data RX mode (FAST RX) | XL data phase, receiving node | Receiver threshold at 0 V differential |

In FAST mode the dominant and recessive states are replaced by level_0 and level_1 states, and the data is carried by PWM encoding in which the duty cycle of each symbol represents the bus state. The PWM symbol length can vary between 50 ns and 200 ns. A transceiver that detects a PWM symbol changes from SIC to FAST mode, and in FAST mode the receiver threshold is 0 V instead of 700 mV in SIC mode. The same material also notes that glitches of 20 ns can be ignored. [can xl serial protocol decoding +2](https://www.picotech.com/library/oscilloscopes/can-xl-serial-protocol-decoding)

Whether transceiver mode switching is used is a local configuration choice, enabled when a suitable transceiver is connected. When enabled, the durations of the ADH and DAH bits signal the transceiver to switch modes. This avoids a separate control pin: the controller encodes the mode request into the bit durations on the TX line. [can-cia](https://www.can-cia.org/can-knowledge/can-xl)

Practical guidance:

- Use CAN SIC XL transceivers on every node of a segment that operates in FAST mode.
- Keep a linear or short-stub topology with 120 Ω termination at both ends. Interoperability events (CiA PlugFests) show that achievable data rates fall as topology complexity grows, with point-to-point and short linear buses supporting the highest rates [typical, varies with cable and stubs].
- Validate signal integrity at the actual data rate, including the SIC to FAST transitions. Reference measurements in vendor papers check that short bits reach a minimum fraction of the nominal level [verify the criteria in the transceiver datasheet].
- Evaluate EMC: higher edge rates raise emissions, so chokes and filters must be chosen for both signal integrity and emission limits.

### Performance Model

Let $L$ be the payload in bytes. The following approximation counts about 33 bits at the nominal rate and, in the data phase, about $116 + 8L$ bits plus one fixed stuff bit per 10 bits. It ignores dynamic stuff bits in the arbitration phase (a few bits at the nominal rate).

$$N_{raw} = 116 + 8L, \qquad N_{xl} = N_{raw} + \left\lfloor \frac{N_{raw}}{10} \right\rfloor$$



$$T_{frame} \approx \frac{33}{f_{nom}} + \frac{N_{xl}}{f_{xl}}, \qquad R_{eff} = \frac{8L}{T_{frame}}$$

The assumed split of the ADS and DAS (two bits of each at the nominal rate and two at the data rate) is an approximation [Inference]. It is suitable for planning, not a replacement for a bus analyzer.

**Example**

```python
def xl_time_us(payload, nom_bps, xl_bps):
    nom_bits = 33                       # nominal-rate bits (approximation)
    raw = 116 + 8 * payload             # data-phase bits before fixed stuffing
    xl_bits = raw + raw // 10           # one fixed stuff bit per 10 bits
    return nom_bits / nom_bps * 1e6, xl_bits / xl_bps * 1e6


cases = [
    ("8 B @ 10M", 8, 10e6),
    ("64 B @ 10M", 64, 10e6),
    ("256 B @ 10M", 256, 10e6),
    ("2048 B @ 10M", 2048, 10e6),
    ("2048 B @ 20M", 2048, 20e6),
]

print(f"{'case':<14}{'nom us':>8}{'data us':>9}{'total us':>10}{'Mbit/s':>8}")
for name, n, f_xl in cases:
    t_nom, t_xl = xl_time_us(n, 500_000, f_xl)
    total = t_nom + t_xl
    print(f"{name:<14}{t_nom:>8.1f}{t_xl:>9.1f}{total:>10.1f}{n * 8 / total:>8.3f}")
```

**Output**

```text
case            nom us  data us  total us  Mbit/s
8 B @ 10M         66.0     19.8      85.8   0.746
64 B @ 10M        66.0     69.0     135.0   3.793
256 B @ 10M       66.0    238.0     304.0   6.737
2048 B @ 10M      66.0   1815.0    1881.0   8.710
2048 B @ 20M      66.0    907.5     973.5  16.830
```

Observations:

- At a 500 kbit/s nominal rate, the roughly 33 nominal-rate bits cost 66 µs per frame regardless of payload. Short frames therefore gain little from a faster data phase, and large frames approach the data rate.
- The effective payload throughput stays below the data bit rate because of the header (SDT, DLC, SBC, PCRC, VCID, AF), the CRC, and the stuff bits.
- Arbitration is non-preemptive, so a 2048-byte frame blocks higher-priority traffic for about 1 to 2 ms at these rates. In a response-time analysis, the blocking term is the longest lower-priority frame. Limit large payloads to low-priority traffic or segment them.

### Higher-Layer Use

| Use | How CAN XL supports it |
| --- | --- |
| Content-based addressing | SDT selects content-based addressing and the AF carries a message ID |
| Node addressing | SDT selects node addressing and the AF carries a node address |
| Ethernet tunneling | Mapped tunneling of Ethernet frames is supported. A maximum standard Ethernet frame (1518 bytes without preamble, 1522 with a VLAN tag) fits into the 2048-byte data field |
| Classical CAN and CAN FD tunneling | Classical CAN and CAN FD frames can be mapped into XL frames. This helps gateways and consolidation of legacy networks |
| Network virtualization | VCID separates up to 256 logical networks on one cable |
| Security and add-on services | The CiA 613 series covers add-on services, including a security layer (CANsec) [verify document numbers and status] [can-cia](https://www2.can-cia.org/can-knowledge/can/can-xl)[can-cia](https://www2.can-cia.org/can-knowledge/can/can-xl) |

The VCID and SDT fields make CAN XL a transport for different protocols on one bus. Segmentation protocols that exist to cope with 8-byte or 64-byte payloads are not needed for payloads up to 2048 bytes.

### Programming

#### Header Layout Example

The Linux SocketCAN API defines a CAN XL frame structure. A model of its in-memory layout (priority and VCID in one 32-bit word, flags, SDT, length in bytes, AF, then data) can be built and decoded in Python. This models a little-endian host. The capture format for CAN XL packs the priority in the lower 11 bits of the first word and the VCID in the 8 bits above five reserved bits. [tcpdump](https://www.tcpdump.org/linktypes/LINKTYPE_CAN_SOCKETCAN.html)

**Example**

```python
import struct

CANXL_PRIO_MASK = 0x7FF
CANXL_VCID_OFFSET = 16
CANXL_VCID_MASK = 0xFF
CANXL_XLF = 0x80
CANXL_SEC = 0x01
HDR = struct.Struct("<IBBHI")   # prio/vcid, flags, sdt, len, af (12 bytes)


def pack_xl(prio, vcid, sdt, af, data, sec=False):
    assert 1 <= len(data) <= 2048
    prio_vcid = (prio & CANXL_PRIO_MASK) | ((vcid & CANXL_VCID_MASK) \<\< CANXL_VCID_OFFSET)
    flags = CANXL_XLF | (CANXL_SEC if sec else 0)
    return HDR.pack(prio_vcid, flags, sdt, len(data), af) + data


def unpack_xl(raw):
    prio_vcid, flags, sdt, length, af = HDR.unpack_from(raw)
    return {
        "prio": prio_vcid & CANXL_PRIO_MASK,
        "vcid": (prio_vcid \>\> CANXL_VCID_OFFSET) & CANXL_VCID_MASK,
        "sdt": sdt, "af": af, "len": length,
        "sec": bool(flags & CANXL_SEC), "xlf": bool(flags & CANXL_XLF),
        "data": raw[HDR.size:HDR.size + length],
    }


raw = pack_xl(prio=0x123, vcid=5, sdt=0x42, af=0xDEADBEEF, data=bytes(range(4)))
print("header:", raw[:HDR.size].hex())
print("total bytes:", len(raw))
f = unpack_xl(raw)
print(f"prio=0x{f['prio']:03X} vcid={f['vcid']} sdt=0x{f['sdt']:02X} "
      f"af=0x{f['af']:08X} len={f['len']} sec={f['sec']}")
```

**Output**

```text
header: 2301050080420400efbeadde
total bytes: 16
prio=0x123 vcid=5 sdt=0x42 af=0xDEADBEEF len=4 sec=False
```

The SDT value 0x42 is arbitrary and used only for illustration.

#### Sending a CAN XL Frame on Linux

**Example**

```c
#include <linux/can.h>
#include <linux/can/raw.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

/* Requires a kernel and headers with CAN XL support, and an interface
 * configured for CAN XL. Option and constant names should be verified
 * against the installed headers. */
int send_xl(int s)
{
    int enable = 1;
    setsockopt(s, SOL_CAN_RAW, CAN_RAW_XL_FRAMES, &enable, sizeof(enable));

    struct canxl_frame xl;
    memset(&xl, 0, sizeof(xl));
    xl.prio  = 0x123 | (5u << CANXL_VCID_OFFSET);  /* priority 0x123, VCID 5 */
    xl.flags = CANXL_XLF;                           /* mark as CAN XL frame */
    xl.sdt   = 0x42;                                /* illustrative SDT */
    xl.af    = 0x01020304;                          /* acceptance field */
    xl.len   = 16;                                  /* 1..2048 bytes */
    for (int i = 0; i < xl.len; i++)
        xl.data[i] = (unsigned char)i;

    ssize_t n = write(s, &xl, CANXL_HDR_SIZE + xl.len);
    return n == (ssize_t)(CANXL_HDR_SIZE + xl.len) ? 0 : -1;
}
```

Controller and driver support for CAN XL on Linux, and tools such as `ip link` options and `can-utils` support, vary with kernel and tool versions. A virtual interface does not model arbitration or bit timing.

#### Analysis Tools

Oscilloscope protocol decoders exist for CAN XL, and some decode both NRZ and PWM sub-coding. A physical-layer measurement should capture the SIC to FAST transitions at ADS and the return at DAS, not only the decoded data. [picotech](https://www.picotech.com/library/oscilloscopes/can-xl-serial-protocol-decoding)

### Design Guidelines

1. **Plan the priority ID space.** Assign priority IDs per node and traffic class so that no two nodes ever share a priority ID. Use the AF for message identity.
2. **Use SDT and VCID deliberately.** Reserve VCIDs for separated traffic domains (for example diagnostics, vehicle data, tunneled Ethernet) and document SDT usage.
3. **Choose rates by topology.** Choose the nominal rate for the longest bus and the data rate for the topology and transceivers. Use FAST mode only where all nodes have SIC XL transceivers.
4. **Budget frame length.** Limit large payloads on tight-deadline segments, because arbitration is non-preemptive.
5. **Plan gateways.** Define the mapping between XL, FD, and Classical frames, including payload splitting, ID mapping, and timing impact.
6. **Protect safety data end to end.** Do not rely on link-layer error detection alone.
7. **Verify with real hardware.** Measure sample points, SIC and FAST transitions, and error counters on the final harness.

### Failure Modes and Pitfalls

| Problem | Likely cause | Mitigation |
| --- | --- | --- |
| Errors only during the data phase | Wrong XL bit timing, reflections, long stubs, transceiver not in FAST mode | Verify data-phase timing and transceiver mode switching, shorten stubs, check termination |
| FD or Classical nodes raise error frames on XL traffic | Controller has no protocol exception handling for the XLF bit | Use compliant controllers or segment the network |
| Nodes miss frames after a rate increase | FAST mode enabled but some nodes use standard transceivers | Use SIC XL transceivers on all nodes of the segment, or stay in SIC mode |
| Priority collisions | Two nodes use the same priority ID | Central ID database, automated uniqueness checks |
| High-priority latency spikes | Long low-priority XL frames block the bus | Cap payloads, include blocking in response-time analysis |
| Wrong filtering | AF or SDT filter misconfigured | Test filters against the full AF and SDT plan |
| Unexpected rate with different tools | Sources quote 8, 10, or 20 Mbit/s for different transceiver types and topologies | Take limits from the transceiver datasheet and your own measurements |

### Best Practices

- Document the nominal and data bit timing, sample points, and transceiver mode switching setting for every node.
- Keep the priority ID separate from message identity and track both in a single authoritative database.
- Use fixed, documented SDT and VCID assignments in line with CiA 611-1.
- Keep deadline-critical frames short and place long XL frames at lower priority.
- Add application-level end-to-end protection for safety-relevant payloads.
- Test coexistence behavior explicitly: protocol exception handling, error counters, bus-off recovery, and gateway mapping.
- Consult the controller and transceiver documentation for implementation-specific behavior. Silicon and tool support vary between vendors and versions.

**Conclusion**

CAN XL keeps what makes CAN robust: bitwise arbitration, broadcast messaging, and fault confinement. It removes the limits of Classical CAN and CAN FD with payloads up to 2048 bytes and data rates that reach 20 Mbit/s with CAN SIC XL transceivers in FAST mode. Separating the 11-bit priority ID from the 32-bit acceptance field, and adding the SDT and VCID fields, lets one network carry content-addressed messages, node-addressed messages, virtual networks, and tunneled Ethernet or CAN frames. The 13-bit PCRC, 32-bit FCRC, SBC, fixed stuffing, and format check pattern strengthen error detection for the larger frames. Successful use depends on matching transceiver capabilities to the topology, planning the priority space, bounding blocking from large frames, and verifying coexistence with CAN FD and Classical CAN nodes.

**Related Topics**

- CAN identifiers, arbitration, and message priority
- CAN error detection, fault confinement, and bus-off recovery
- CAN FD frame format, bit rate switching, and transmitter delay compensation
- CAN SIC and CAN SIC XL transceivers (ISO 11898-2, CiA 610-3)
- CAN XL higher-layer services and SDT definitions (CiA 611-1)
- CAN XL add-on services and CANsec security (CiA 613 series)
- Ethernet tunneling over CAN XL and gateway design
- 10BASE-T1S and automotive Ethernet compared with CAN XL
- Response-time analysis with long non-preemptive frames
- CAN XL conformance and interoperability testing (CiA PlugFests)
- PWM coding and transceiver mode switching