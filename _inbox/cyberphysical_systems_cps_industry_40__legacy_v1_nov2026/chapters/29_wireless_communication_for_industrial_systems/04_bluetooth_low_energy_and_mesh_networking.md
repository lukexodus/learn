## Bluetooth Low Energy and Mesh Networking


### Introduction and Scope

**Bluetooth Low Energy (BLE, also called Bluetooth LE)** is a short-range, low-power radio technology in the 2.4 GHz ISM band. It is defined in the Bluetooth Core Specification and optimized for devices that sleep most of the time and send small bursts of data. **Bluetooth Mesh** is a separate many-to-many networking layer that runs on top of the BLE radio. It extends coverage by letting nodes relay each other's messages.

In Cyber-Physical Systems (CPS) and Industry 4.0, BLE appears in several roles:

- **Commissioning and maintenance:** a smartphone or tablet configures and diagnoses field devices over a short, secure link.
- **Sensor connectivity:** battery-powered condition-monitoring nodes report through gateways.
- **Location services:** asset and personnel tracking from beacons, signal strength, angle measurements, or secure ranging.
- **Building and lighting automation:** large many-node networks using Bluetooth Mesh.
- **Wireless peripherals:** tools, scanners, and wearables connected to industrial terminals.

BLE does not provide hard real-time guarantees. Scheduled access is limited to specific features such as isochronous channels and periodic advertising with responses. It is best suited to monitoring, configuration, tracking, and non-critical control.

**Key Points**

- The BLE PHY uses 40 channels of 2 MHz. Three are dedicated to advertising and 37 carry connection data, with adaptive frequency hopping to avoid interference.
- Four PHY modes exist: LE 1M (1 Mbps), LE 2M (2 Mbps), and LE Coded (125 or 500 kbps) for range.
- Data exchange uses a connection-oriented model (GATT over ATT) or a connectionless one (advertising, extended and periodic advertising).
- Security is built around LE Secure Connections (ECDH on P-256) and AES-CCM link encryption. Resolvable private addresses protect privacy.
- Bluetooth Mesh uses **managed flooding**, not routing tables. Messages are encrypted with network and application keys, and nodes can take on Relay, Proxy, Friend, or Low Power roles.
- Mesh capacity is bounded by a shared channel, because every relay rebroadcasts. Network design must limit relays, TTL, and message rates.

```mermaid
flowchart TB
    subgraph HOST["Host"]
        APP["Application and profiles"]
        GATT["GATT: services and characteristics"]
        ATT["ATT: attribute protocol"]
        GAP["GAP: roles, advertising, connection procedures"]
        SMP["SMP: pairing and key distribution"]
        L2["L2CAP: channels, credit-based flow control"]
        APP --> GATT --> ATT --> L2
        APP --> GAP
        GAP --> SMP --> L2
    end
    subgraph MESHSTACK["Bluetooth Mesh (on top of the advertising and GATT bearers)"]
        MM["Models and Access layer"]
        MT["Upper and Lower Transport"]
        MN["Network layer: relay, encryption"]
        MB["Bearer layer: advertising bearer, GATT bearer"]
        MM --> MT --> MN --> MB
    end
    HCI["HCI: Host-Controller Interface"]
    subgraph CTRL["Controller"]
        LL["Link Layer: advertising, scanning, connections, isochronous"]
        PHY["PHY: LE 1M, LE 2M, LE Coded at 2.4 GHz"]
        LL --> PHY
    end
    L2 --> HCI --> LL
    MB --> GAP
```

### Specification Landscape

The Bluetooth SIG publishes the Core Specification, which contains both Classic (BR/EDR) and LE. Profiles, services, and Mesh specifications are published separately. Recent facts, checked against current sources:

- The SIG unveiled Core 6.0 on September 3, 2024. It set up the architecture for Channel Sounding and Decision-Based Advertising Filtering. [bluetooth](https://www.bluetooth.com/?p=235705)[ezurio](https://www.ezurio.com/resources/blog/bluetooth-core-6-0-and-onward-what-changes-in-the-bluetooth-specification-really-mean-for-developers)
- Core 6.1 followed on May 6, 2025, adding randomized RPA updates for better privacy and energy efficiency, and began a twice-yearly release cadence. [allpcb](https://www.allpcb.com/allelectrohub/bluetooth-core-specification-61-released-with-enhanced-privacy-and-energy-efficiency)
- The Core 6.2 document carries a version date of November 3, 2025. [bluetooth](https://www.bluetooth.com/wp-content/uploads/Files/Specification/HTML/Core-62/out/en/index-en.html)
- Core 6.3 was released on May 6, 2026, refining Channel Sounding and expanding HCI capacity. [audioxpress](https://audioxpress.com/news/bluetooth-sig-releases-bluetooth-core-6-3)
- The SIG asks members to describe the specific Bluetooth features a product supports rather than citing a core version number. Feature-level descriptions are therefore the right way to specify requirements. [audioxpress](https://audioxpress.com/news/bluetooth-sig-releases-bluetooth-core-6-3)

| Core version | Notable LE capabilities |
| --- | --- |
| 4.0 (2010) | LE introduced: advertising, GATT, connections |
| 4.1 / 4.2 | LE Secure Connections, Data Length Extension (up to 251-byte payload), LE Privacy 1.2, L2CAP connection-oriented channels |
| 5.0 (2016) | LE 2M and LE Coded PHYs, extended advertising, advertising sets, Channel Selection Algorithm #2, +20 dBm TX power |
| 5.1 | Direction finding (AoA/AoD), GATT caching, periodic advertising sync transfer is added later in 5.1/5.2 era |
| 5.2 | LE Isochronous Channels (CIS, BIS), LE Power Control, Enhanced ATT (EATT), LE Audio foundation |
| 5.3 | Connection subrating, channel classification enhancements |
| 5.4 | Periodic Advertising with Responses (PAwR), encrypted advertising data |
| 6.0 to 6.3 | Channel Sounding, decision-based advertising filtering, randomized RPA updates, ongoing refinements |

[Unverified] Exact feature-to-version assignments (especially for 5.1 to 5.3 and for 6.x minor releases) should be confirmed against the SIG's version history and feature tables before being cited.

### Radio Layer

#### Channels and Frequencies

BLE divides the band into 40 RF channels spaced 2 MHz apart:

$$f_{RF}(k) = 2402 + 2k\ \text{MHz}, \quad k = 0,1,\ldots,39$$

The logical channel indices used by the Link Layer differ from the RF channel numbers:

| Logical channel | RF channel $k$ | Frequency |
| --- | --- | --- |
| Advertising 37 | 0 | 2402 MHz |
| Advertising 38 | 12 | 2426 MHz |
| Advertising 39 | 39 | 2480 MHz |
| Data 0 to 10 | $n+1$ (1 to 11) | 2404 to 2424 MHz |
| Data 11 to 36 | $n+2$ (13 to 38) | 2428 to 2478 MHz |

The advertising channels sit at the edges of and between the common non-overlapping Wi-Fi channels (1, 6, 11), which reduces the chance that a single Wi-Fi network blocks all three.

#### PHY Modes

| PHY | Symbol rate | Data rate | Coding | Typical use |
| --- | --- | --- | --- | --- |
| LE 1M | 1 Msym/s | 1 Mbps | None | Default, widest compatibility |
| LE 2M | 2 Msym/s | 2 Mbps | None | Higher throughput, shorter airtime, lower energy per bit |
| LE Coded S=2 | 1 Msym/s | 500 kbps | FEC, 2 symbols per bit | Moderate range extension |
| LE Coded S=8 | 1 Msym/s | 125 kbps | FEC, 8 symbols per bit | Maximum range |

All use Gaussian frequency-shift keying (GFSK). TX power can reach +20 dBm for power class 1 radios, and typical receiver sensitivities are roughly -95 dBm (1M) and -103 dBm (Coded S=8). [Unverified] Sensitivity figures are chip-dependent and typical, not guaranteed by the specification.

**Example**

Coded S=8 gains about 8 dB of link budget over LE 1M at the same TX power. With the log-distance model $d \propto 10^{\Delta/(10n)}$:

- Obstructed industrial environment, $n=3$: range multiplier $10^{8/30} \approx 1.85$.
- Open line of sight, $n=2$: range multiplier $10^{8/20} \approx 2.51$.

The cost is airtime. Coded S=8 sends each user bit as 8 symbols, so packets take roughly 8 times as long, which raises energy per bit, channel occupancy, and collision probability.

#### Uncoded Packet Format

| Field | LE 1M | LE 2M |
| --- | --- | --- |
| Preamble | 1 byte | 2 bytes |
| Access address | 4 bytes | 4 bytes |
| PDU header | 2 bytes | 2 bytes |
| PDU payload | 0 to 255 bytes (advertising up to 255 in extended mode, 37 in legacy) | same |
| CRC | 3 bytes | 3 bytes |

For data channels, the payload is at most 27 bytes by default and up to 251 bytes with **Data Length Extension (DLE)**. Airtime follows from the bit rate. For example, a 251-byte payload on LE 1M is $(1+4+2+251+3)\times 8 = 2088\ \mu\text{s}$, and on LE 2M it is $(2+4+2+251+3)\times 4 = 1048\ \mu\text{s}$.

### Link Layer

#### States

```mermaid
stateDiagram-v2
    [*] --> Standby
    Standby --> Advertising: start advertising
    Standby --> Scanning: start scanning
    Standby --> Initiating: create connection
    Advertising --> Connection: connect request received (becomes Peripheral)
    Scanning --> Standby: stop scanning
    Initiating --> Connection: connect request sent (becomes Central)
    Advertising --> Standby: stop advertising
    Connection --> Standby: disconnect or supervision timeout
```

The Link Layer defines advertiser, scanner, initiator, and the connection roles **Central** (formerly master) and **Peripheral** (formerly slave). A device can hold several roles at once, subject to controller resources.

#### Advertising

An advertiser transmits **advertising events**. Each event sends one packet on each enabled advertising channel (37, 38, 39 for legacy advertising). Between events the advertiser adds a pseudo-random delay of 0 to 10 ms (`advDelay`) so that two advertisers do not collide persistently.

| Legacy PDU | Connectable | Scannable | Purpose |
| --- | --- | --- | --- |
| ADV_IND | Yes | Yes | General connectable advertising |
| ADV_DIRECT_IND | Yes | No | Fast reconnection to a known peer |
| ADV_NONCONN_IND | No | No | Beacons, broadcast sensor data |
| ADV_SCAN_IND | No | Yes | Beacon plus scan response |

- **Advertising interval:** 20 ms to 10.24 s in 0.625 ms steps.
- **Legacy payload:** up to 31 bytes of advertising data (plus the 6-byte advertiser address).
- **Extended advertising (5.0):** the primary packet on channels 37 to 39 points to secondary packets on data channels. A chained set can carry up to 1650 bytes, and multiple independent advertising sets can run simultaneously.
- **Periodic advertising:** a scheduled, synchronizable advertising train that scanners can lock on to and receive without listening continuously. **PAwR** (5.4) adds response slots, enabling large-scale low-power bidirectional star topologies such as electronic shelf labels. [Unverified] The theoretical device count (on the order of tens of thousands) depends on subevent and response-slot configuration.
- **Scanning:** the scanner listens during a scan window repeated each scan interval. Passive scanning only listens, while active scanning requests a scan response.

AD structures inside advertising data are length-type-value records, such as Flags, Complete Local Name, 16-bit Service UUIDs, and Manufacturer Specific Data (0xFF).

**Example**

A broadcast sensor sends legacy ADV_NONCONN_IND events. Assume each event is active about 3 ms (startup plus three packets) at 6 mA average, with 2 µA sleep current:

$$I_{avg} = \frac{6\ \text{mA}\times 3\ \text{ms}}{T_{adv}} + 2\ \mu\text{A}$$

- At $T_{adv}=1$ s: $I_{avg}=18+2=20\ \mu\text{A}$. A 220 mAh coin cell gives $220000/20 = 11000$ h, about 1.26 years in the ideal case.
- At $T_{adv}=100$ ms: $I_{avg}=182\ \mu\text{A}$, or about 50 days.

[Inference] Real coin-cell life is much lower because of high internal resistance under TX current pulses, self-discharge, and temperature.

#### Connections

A Central initiates a connection by sending a connect request containing the access address, CRC initial value, connection interval, peripheral latency, supervision timeout, channel map, and hop increment. The two devices then meet at periodic **connection events**.

| Parameter | Range | Meaning |
| --- | --- | --- |
| Connection interval | 7.5 ms to 4.0 s in 1.25 ms steps | Time between event anchor points |
| Peripheral latency | 0 to 499 events | Events the Peripheral may skip if it has no data |
| Supervision timeout | 100 ms to 32 s (10 ms steps) | Link is dropped if no valid packet arrives in this time |

[Unverified] Newer core releases add shorter connection intervals (below 7.5 ms) for latency-sensitive applications. Confirm the minimum value and feature name against the specific core version.

The standard constraint is

$$T_{supervision} > (1+L_{periph})\times T_{conn}\times 2$$

**Example**

With $T_{conn}=30$ ms and $L_{periph}=4$, the timeout must exceed $(1+4)\times30\times2 = 300$ ms, so 400 to 500 ms is a reasonable choice.

Within an event, the Central sends first, the Peripheral replies after the inter-frame space $T_{IFS}=150\ \mu\text{s}$, and they can continue exchanging packets until either side stops (the "more data" bits) or the event time runs out.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="640" height="270" role="img">
<title>BLE Connection Events (svg_diagram)</title>
<rect x="0" y="0" width="640" height="270" fill="#ffffff" />
<g font-family="sans-serif" font-size="11" fill="#333333">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">BLE Connection Events (svg_diagram)</text>
<text x="20" y="84">Central</text>
<text x="20" y="144">Peripheral</text>
<line x1="90" y1="104" x2="620" y2="104" stroke="#bbbbbb" />
<line x1="90" y1="164" x2="620" y2="164" stroke="#bbbbbb" />
<rect x="100" y="70" width="46" height="26" fill="#cfe3f7" stroke="#1f4e9c" />
<text x="123" y="87" text-anchor="middle">Data</text>
<rect x="152" y="130" width="24" height="26" fill="#fbe1c3" stroke="#b36b00" />
<text x="164" y="147" text-anchor="middle">Ack</text>
<rect x="290" y="70" width="46" height="26" fill="#cfe3f7" stroke="#1f4e9c" />
<text x="313" y="87" text-anchor="middle">Data</text>
<rect x="342" y="130" width="24" height="26" fill="#fbe1c3" stroke="#b36b00" />
<text x="354" y="147" text-anchor="middle">Ack</text>
<rect x="480" y="70" width="46" height="26" fill="#cfe3f7" stroke="#1f4e9c" />
<text x="503" y="87" text-anchor="middle">Data</text>
<rect x="532" y="130" width="24" height="26" fill="#ffffff" stroke="#999999" stroke-dasharray="4,3" />
<text x="544" y="147" text-anchor="middle" fill="#999999">skip</text>
<line x1="100" y1="60" x2="100" y2="190" stroke="#888888" stroke-dasharray="4,3" />
<line x1="290" y1="60" x2="290" y2="190" stroke="#888888" stroke-dasharray="4,3" />
<line x1="480" y1="60" x2="480" y2="190" stroke="#888888" stroke-dasharray="4,3" />
<line x1="100" y1="200" x2="290" y2="200" stroke="#d62728" stroke-width="1.5" />
<line x1="290" y1="200" x2="480" y2="200" stroke="#d62728" stroke-width="1.5" />
<text x="195" y="216" text-anchor="middle" fill="#d62728">Connection interval</text>
<text x="385" y="216" text-anchor="middle" fill="#d62728">Connection interval</text>
<text x="100" y="52" text-anchor="middle">Anchor 1</text>
<text x="290" y="52" text-anchor="middle">Anchor 2</text>
<text x="480" y="52" text-anchor="middle">Anchor 3</text>
<text x="149" y="116" text-anchor="middle" fill="#666666" font-size="10">T_IFS</text>
<text x="544" y="178" text-anchor="middle" fill="#666666" font-size="10">peripheral latency</text>
<text x="320" y="248" text-anchor="middle">Each event: Central transmits first, Peripheral answers after 150 us, and may skip events when peripheral latency is above 0.</text>
</g>
</svg>

#### Channel Selection and Adaptive Frequency Hopping

The two devices agree on a **channel map** of used data channels, which can be updated during the connection to exclude channels with persistent interference (for example, those overlapping a Wi-Fi network).

**Channel Selection Algorithm #1:**

$$\text{unmapped}_{n+1} = (\text{unmapped}_n + \text{hopIncrement}) \bmod 37, \quad \text{hopIncrement}\in[5,16]$$

If the unmapped channel is not in the map, it is remapped to `usedChannels[unmapped mod numUsed]`.

**Channel Selection Algorithm #2 (5.0)** uses a pseudo-random sequence derived from the access address and event counter, which gives better interference-spreading properties than #1.

**Example**

Wi-Fi channel 1 occupies roughly 2401 to 2423 MHz, which covers data channels 0 to 9. Excluding them leaves 27 used channels (10 to 36). With `hopIncrement` 7, the first events use unmapped channels 7, 14, 21, 28, 35, 5, 12. Channels 7 and 5 are not in the map, so they remap to used-list indices 7 and 5 (channels 17 and 15). The resulting sequence is 17, 14, 21, 28, 35, 15, 12.

#### Clock Accuracy and Window Widening

Because each side's sleep clock drifts, the Peripheral opens its receiver early to catch the Central's packet:

$$WW = \frac{SCA_C + SCA_P}{10^6}\times t_{since\ anchor}$$

plus a small fixed jitter allowance [Unverified: the constant depends on the specification text]. With $\pm50$ ppm on each side and a 1 s interval, $WW = 100\ \mu\text{s}$. With a pessimistic 500 ppm on each side and a 4 s interval, $WW = 4$ ms. Long intervals with poor crystals therefore waste receive energy.

#### Throughput and Latency

With DLE, a 2M PHY, and LE data payload 251 bytes, the L2CAP header (4 bytes) and ATT notification header (3 bytes) leave **244 bytes** of application data per packet when the ATT MTU is 247.

**Example**

Per packet exchange (data packet, $T_{IFS}$, empty acknowledgment, $T_{IFS}$):

| PHY | Data packet | Empty packet | Exchange time | Application throughput (upper bound) |
| --- | --- | --- | --- | --- |
| LE 1M | 2088 µs | 80 µs | 2468 µs | about 791 kbps |
| LE 2M | 1048 µs | 44 µs | 1392 µs | about 1402 kbps |

[Inference] Real-world throughput is lower because of controller buffering, event-closing overheads, retransmissions, and the host stack. Many phones and chips reach several hundred kbps to roughly 1.4 Mbps depending on configuration.

Latency is governed by the connection interval. A Peripheral with data to send waits on average half an interval, and at most one interval, for the next event. With peripheral latency $L$, the Central's data may wait up to $(L+1)\times T_{conn}$ before the Peripheral listens. For $T_{conn}=30$ ms and $L=4$, that is 150 ms.

Connected-mode energy follows the same arithmetic as advertising. A sensor with a 1 ms, 6 mA event every 1 s plus 2 µA sleep averages about 8 µA.

### Host Layer

#### L2CAP

L2CAP multiplexes channels over the Link Layer. For LE it provides fixed channels (ATT on CID 0x0004, Signaling on 0x0005, SMP on 0x0006), **LE Credit-Based Connection-Oriented Channels** with credit-based flow control, and **Enhanced Credit-Based channels** (with EATT, 5.2). BLE can also carry IPv6 using the Internet Protocol Support Profile and 6LoWPAN header compression (RFC 7668). 6LoWPAN is an adaptation layer that squeezes IPv6 onto small low-power radio frames.

#### ATT and GATT

The **Attribute Protocol (ATT)** exposes a server's data as a table of attributes. Each attribute has a 16-bit handle, a UUID type, permissions, and a value. The **Generic Attribute Profile (GATT)** organizes attributes into a hierarchy:

- **Service:** a collection of related characteristics, identified by a UUID.
- **Characteristic:** a data value with properties (read, write, write without response, notify, indicate), plus a declaration and value attribute.
- **Descriptor:** metadata, most importantly the **Client Characteristic Configuration Descriptor (CCCD, UUID 0x2902)**.

UUIDs can be 16-bit (assigned by the SIG) or 128-bit. A 16-bit UUID $xxxx$ expands to `0000xxxx-0000-1000-8000-00805F9B34FB`.

| Operation | Direction | Acknowledged | Notes |
| --- | --- | --- | --- |
| Read | Client to server | Response | Single attribute value, long reads use offsets |
| Write | Client to server | Response | Reliable write |
| Write Without Response | Client to server | No | Highest throughput |
| Notification | Server to client | No | Enabled by writing 0x0001 to the CCCD |
| Indication | Server to client | Confirmation | Enabled by writing 0x0002 to the CCCD |

ATT_MTU defaults to 23 bytes, which leaves 20 bytes of payload for a notification (23 minus the 3-byte header). It can be negotiated up to 517 bytes. GATT caching (5.1) lets clients skip repeated service discovery when the database has not changed.

**Example**

The Environmental Sensing Service (0x181A) exposes Temperature (0x2A6E), a signed 16-bit value in units of 0.01 °C. A notification carrying the little-endian bytes `2E 09` is the integer $0\text{x}092\text{E} = 2350$, so the temperature is 23.50 °C.

```mermaid
sequenceDiagram
    participant C as Client (Central)
    participant S as Server (Peripheral)
    C->>S: ATT Exchange MTU Request (247)
    S-->>C: ATT Exchange MTU Response (247)
    C->>S: Discover primary services (0x181A)
    S-->>C: Service handle range
    C->>S: Discover characteristics and descriptors
    S-->>C: Temperature (0x2A6E) value handle and CCCD handle
    C->>S: Write CCCD = 0x0001 (enable notifications)
    S-->>C: Write Response
    S-->>C: Handle Value Notification (2E 09)
    S-->>C: Handle Value Notification (next sample)
```

#### GAP

The **Generic Access Profile** defines roles and procedures:

| GAP role | Behavior |
| --- | --- |
| Broadcaster | Advertises only, no connections (beacons) |
| Observer | Scans only |
| Peripheral | Connectable advertiser, becomes Peripheral in a connection |
| Central | Scans and initiates connections |

It also defines discoverability modes (limited, general), connection modes, and bonding behavior.

### Security and Privacy

#### Pairing and Key Generation

**LE Secure Connections** (4.2 and later) uses Elliptic Curve Diffie-Hellman on the P-256 curve, so a passive eavesdropper cannot derive the key from the pairing exchange. The older **LE Legacy Pairing** derives its key from a short temporary key and is vulnerable to offline brute force if the pairing exchange is captured. [Inference] New designs should require Secure Connections, and some stacks offer a "Secure Connections only" mode.

| Association model | Mechanism | MITM protection |
| --- | --- | --- |
| Just Works | No user input, zero or fixed temporary value in legacy, unauthenticated ECDH in SC | No |
| Passkey Entry | 6-digit code entered or displayed | Yes |
| Numeric Comparison | Both devices show a 6-digit value to confirm | Yes (Secure Connections only) |
| Out of Band | Secret exchanged over another channel such as NFC | Depends on OOB channel |

For Numeric Comparison, an active attacker succeeds in a single attempt with probability about $10^{-6}$, because the displayed value is six decimal digits.

Pairing results in keys: the **Long Term Key (LTK)** for link encryption, the **Identity Resolving Key (IRK)** for private address resolution, and optionally the **Connection Signature Resolving Key (CSRK)**. Stored keys form a **bond**, which lets the devices re-encrypt on later connections without pairing again.

#### Link Encryption

After pairing, the link is encrypted with **AES-CCM** using a 128-bit key. Each encrypted packet carries a 4-byte message integrity check, so a random forgery succeeds with probability $2^{-32}$ per attempt. The nonce incorporates a packet counter, so replayed packets are rejected.

#### Privacy

A device that always advertises one fixed address can be tracked. **LE Privacy** uses **Resolvable Private Addresses (RPAs)**: a 24-bit random part (`prand`) combined with a 24-bit hash computed from the IRK, so only peers holding the IRK can resolve the address to an identity. The address rotates periodically (default 15 minutes). Core 6.1 introduced randomized RPA update timing, which improves privacy and energy efficiency (see the specification landscape above).

**Common Weaknesses**

- Just Works pairing is unauthenticated, so an active attacker can sit in the middle.
- Devices with static keys, default PINs, or unauthenticated GATT writes expose control functions to anyone in radio range.
- Relay attacks can forward a legitimate signal to extend apparent proximity. [Inference] Secure ranging such as Channel Sounding can help detect distance spoofing, but it must be combined with application-layer authentication.
- Fixed advertising identifiers allow long-term tracking.

### Location and Ranging

#### RSSI-Based Distance

Received signal strength follows the log-distance model $P(d)=P_0-10n\log_{10}(d/d_0)+X_\sigma$. Inverting gives $d=d_0\cdot10^{(P_0-P)/(10n)}$.

**Example**

With $P_0=-59$ dBm at 1 m, $n=3$, and a measurement of -80 dBm:

$$d = 10^{(−59+80)/30} = 10^{0.7} \approx 5.0\ \text{m}$$

Shadowing with $\sigma=6$ dB changes the estimate by a factor of $10^{6/30}\approx1.58$ at one standard deviation, so the result is anywhere from roughly 3.2 to 7.9 m. RSSI is acceptable for coarse zones (near, far, room-level) but unreliable for precise distance in metal-rich factories.

#### Direction Finding (5.1)

A transmitter appends a **Constant Tone Extension (CTE)** to a packet. A receiver with an antenna array samples the tone's phase across antennas.

- **AoA (Angle of Arrival):** the tag transmits with one antenna and a fixed anchor with an array computes the angle.
- **AoD (Angle of Departure):** the anchor transmits while switching antennas and the tag computes the angle.

For two antennas spaced $d_a$ apart, the phase difference is $\Delta\phi=2\pi d_a\sin\theta/\lambda$. Spacing is typically $\le\lambda/2$ (about 6 cm at 2.4 GHz) to avoid ambiguity.

#### Channel Sounding (6.0 and Later)

**Channel Sounding (CS)** measures distance between two devices using two techniques, which can be combined:

- **Phase-Based Ranging (PBR):** the devices exchange tones at many frequencies. The round-trip phase at frequency $f$ is $\phi(f)\approx-4\pi fd/c$ plus a constant offset, so the distance follows from the phase slope: $d=-\frac{c}{4\pi}\frac{\Delta\phi}{\Delta f}$.
- **Round-Trip Time (RTT):** timing exchanges give a coarse distance that helps resolve phase ambiguity and resists some attacks.

**Example**

With tone spacing $\Delta f=1$ MHz, phase wraps beyond $c/(2\Delta f)\approx150$ m, so the unambiguous range is far larger than typical indoor links. The delay resolution from the swept bandwidth is $c/(2B)$, which is about 1.87 m for $B=80$ MHz. Phase-based processing then refines the estimate well below that. The SIG describes centimeter-level accuracy for refined Channel Sounding. [Unverified] Achievable accuracy in a reflective factory depends on multipath, antenna design, and algorithms, and must be validated on site.

### Bluetooth Mesh

#### Concept and Standards

Bluetooth Mesh targets networks of tens to thousands of nodes, such as lighting, sensors, and building controls. It was first specified in 2017 (Mesh Profile, Mesh Model, and Device Properties specifications). **Mesh 1.1** (2023) added directed forwarding, remote provisioning, device firmware update support, subnet bridging, and privacy improvements. [Unverified] Confirm the exact feature list and the latest published mesh version with the SIG.

The design principles are:

- **Managed flooding:** every message is broadcast, relays rebroadcast it (bounded by TTL and a message cache), and there are no routing tables or route discovery in the baseline design.
- **Publish/subscribe:** models publish to addresses and subscribe to addresses, so application logic is not tied to a topology.
- **Security by design:** all messages are encrypted and authenticated, and keys are layered by function.
- **Any BLE phone can join** through the Proxy feature, which bridges a GATT connection to the mesh.

#### Layered Architecture

| Layer | Function |
| --- | --- |
| Models | Define behavior and state: Generic OnOff, Level, Sensor, Light Lightness, Scenes, Scheduler, Time, vendor models |
| Foundation models | Configuration Server/Client (keys, publication, subscriptions, features) and Health Server/Client |
| Access | Defines message format, opcodes, application-level encryption/decryption |
| Upper Transport | Encrypts and authenticates application payloads with AppKey or DevKey, plus control messages (friendship, heartbeat) |
| Lower Transport | Segmentation and reassembly, segmented acknowledgments |
| Network | Addressing, relay, network encryption and obfuscation, replay protection |
| Bearers | Advertising bearer (AD types for mesh message, beacon, provisioning PDU) and GATT bearer (Mesh Provisioning Service 0x1827, Mesh Proxy Service 0x1828) |

#### Addressing

| Address type | Range | Use |
| --- | --- | --- |
| Unassigned | 0x0000 | Not assigned |
| Unicast | 0x0001 to 0x7FFF | One element of one node |
| Virtual | 0x8000 to 0xBFFF | Hash of a 128-bit label UUID, avoids collisions in large systems |
| Group | 0xC000 to 0xFEFF | User-defined multicast |
| Fixed groups | 0xFFFC to 0xFFFF | All-proxies, all-friends, all-relays, all-nodes |

Each node has one or more **elements**, and each element has its own unicast address and sequence counter. A **model** is hosted on an element.

#### Message Format and Size

A network PDU is at most 29 bytes, so it fits inside a legacy advertising packet's 31-byte AD structure budget (one length byte plus one type byte plus 29 bytes):

| Network PDU field | Size |
| --- | --- |
| IVI (1 bit) + NID (7 bits) | 1 byte |
| CTL (1 bit) + TTL (7 bits) | 1 byte |
| SEQ (sequence number) | 3 bytes |
| SRC (source address) | 2 bytes |
| DST (destination address) | 2 bytes |
| Transport PDU | up to 16 bytes |
| NetMIC | 4 bytes (8 bytes for control messages) |

[Unverified] The 4-byte NetMIC applies to access messages and the 8-byte MIC to network control messages. Confirm in the Mesh Protocol specification.

- **Unsegmented access message:** 1 transport header byte plus up to 15 bytes of upper transport PDU, which includes a 4-byte TransMIC, leaving **11 bytes** of access payload.
- **Segmented access message:** each segment carries 12 bytes, up to 32 segments, for a maximum of 384 bytes of upper transport PDU, which is **380 bytes** of access payload after the 4-byte TransMIC.

Access opcodes are 1, 2, or 3 bytes. For example, Generic OnOff Set is `0x8202` and Generic OnOff Status is `0x8204`. A Generic OnOff Set carries opcode (2 bytes), OnOff (1 byte), and a transaction identifier TID (1 byte), a 4-byte payload that fits in a single unsegmented message.

#### Security Model

| Key | Scope | Protects |
| --- | --- | --- |
| NetKey | A network or subnet, shared by member nodes | Network layer encryption, authentication, and header obfuscation |
| AppKey | A group of nodes sharing an application (for example, lighting) | Application payload, bound to models |
| DevKey | One device and the provisioner or configuration client | Configuration and key distribution |

- Network and transport encryption use AES-CCM with 128-bit keys. Derived keys come from the key derivation functions s1, k1, k2, k3, and k4.
- A 32-bit **IV Index** and a 24-bit **sequence number** (per element) prevent replay. The sequence number is a counter that must never repeat for a given IV Index.
- Separating NetKey from AppKey lets a relay node forward a message without being able to read it, because it holds only the NetKey.

**Example**

A 24-bit sequence number allows $2^{24}=16{,}777{,}216$ messages per element per IV Index. At 10 messages per second from one element, exhaustion occurs after $16{,}777{,}216/10\approx1.68\times10^6$ s, which is 19.4 days. The network must therefore run the IV Update procedure (a coordinated rollover of the IV Index with a minimum duration of several days) before exhaustion. [Unverified] Verify the exact minimum IV update interval in the specification.

#### Provisioning

An **unprovisioned device** advertises an Unprovisioned Device beacon. A **provisioner** (typically a phone app or gateway) invites it, exchanges public keys, authenticates the device, and distributes the network credentials.

```mermaid
sequenceDiagram
    participant D as Unprovisioned device
    participant P as Provisioner
    D-->>P: Unprovisioned Device beacon (UUID, OOB info)
    P->>D: Provisioning Invite
    D-->>P: Provisioning Capabilities
    P->>D: Provisioning Start (algorithm, authentication method)
    P->>D: Public Key (ECDH P-256)
    D-->>P: Public Key
    P->>D: Authentication (Confirmation and Random exchange)
    D-->>P: Confirmation and Random
    P->>D: Provisioning Data (NetKey, key index, flags, IV Index, unicast address)
    D-->>P: Provisioning Complete
    P->>D: Configuration: add AppKey, bind to models, set publication and subscription
```

Provisioning runs over the **PB-ADV** bearer (advertising) or **PB-GATT** (a GATT connection). Mesh 1.1 adds **remote provisioning**, where an already-provisioned node relays the provisioning exchange so a provisioner does not need to be in direct radio range, and certificate-based provisioning for stronger device authentication. [Unverified] Confirm the supported authentication methods per mesh version.

After provisioning, a Configuration Client uses the DevKey to add AppKeys, bind them to models, and set each model's **publication** (target address, TTL, period, retransmit settings) and **subscription list**.

#### Node Features

| Feature | Behavior | Power implication |
| --- | --- | --- |
| Relay | Rebroadcasts received network PDUs with TTL decremented | Must scan continuously, so mains power is needed |
| Proxy | Bridges the GATT bearer to the advertising bearer, supporting smartphones and filters | Needs a BLE connection slot |
| Friend | Stores messages for Low Power Nodes and delivers them on request | Needs memory and continuous scanning |
| Low Power Node (LPN) | Sleeps and polls a Friend periodically | Battery-friendly |

A **friendship** is negotiated by the LPN. The LPN sends a Friend Poll, the Friend returns the queued message (if any) after the configured receive delay inside the receive window, and the Friend drops the friendship if no poll arrives within the poll timeout. This lets a battery sensor sleep most of the time while still receiving commands. [Inference] LPN lifetime then depends mostly on the poll period, receive window, and how often it publishes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img">
<title>Bluetooth Mesh Managed Flooding (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<g font-family="sans-serif" font-size="11" fill="#333333">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Bluetooth Mesh Managed Flooding (svg_diagram)</text>
<line x1="70" y1="170" x2="190" y2="90" stroke="#1f4e9c" stroke-width="2" />
<line x1="70" y1="170" x2="190" y2="250" stroke="#1f4e9c" stroke-width="2" />
<line x1="190" y1="90" x2="320" y2="170" stroke="#1f4e9c" stroke-width="2" />
<line x1="190" y1="250" x2="320" y2="170" stroke="#1f4e9c" stroke-width="2" />
<line x1="190" y1="90" x2="190" y2="250" stroke="#1f4e9c" stroke-width="1" stroke-dasharray="3,3" />
<line x1="320" y1="170" x2="440" y2="90" stroke="#1f4e9c" stroke-width="2" />
<line x1="320" y1="170" x2="440" y2="250" stroke="#1f4e9c" stroke-width="2" />
<line x1="440" y1="90" x2="440" y2="250" stroke="#1f4e9c" stroke-width="1" stroke-dasharray="3,3" />
<line x1="440" y1="90" x2="560" y2="90" stroke="#1f4e9c" stroke-width="2" />
<line x1="440" y1="250" x2="560" y2="290" stroke="#d9822b" stroke-width="2" stroke-dasharray="6,4" />
<line x1="560" y1="90" x2="600" y2="170" stroke="#2a7a3f" stroke-width="2" stroke-dasharray="6,4" />
<circle cx="70" cy="170" r="20" fill="#cfe3f7" stroke="#1f4e9c" stroke-width="2" />
<text x="70" y="174" text-anchor="middle">Src</text>
<circle cx="190" cy="90" r="20" fill="#ffffff" stroke="#1f4e9c" stroke-width="2" />
<text x="190" y="94" text-anchor="middle">R1</text>
<circle cx="190" cy="250" r="20" fill="#ffffff" stroke="#1f4e9c" stroke-width="2" />
<text x="190" y="254" text-anchor="middle">R2</text>
<circle cx="320" cy="170" r="20" fill="#ffffff" stroke="#1f4e9c" stroke-width="2" />
<text x="320" y="174" text-anchor="middle">R3</text>
<circle cx="440" cy="90" r="20" fill="#ffffff" stroke="#1f4e9c" stroke-width="2" />
<text x="440" y="94" text-anchor="middle">R4</text>
<circle cx="440" cy="250" r="20" fill="#fbe1c3" stroke="#b36b00" stroke-width="2" />
<text x="440" y="254" text-anchor="middle">Friend</text>
<circle cx="560" cy="90" r="20" fill="#d7f0dc" stroke="#2a7a3f" stroke-width="2" />
<text x="560" y="94" text-anchor="middle">Proxy</text>
<circle cx="560" cy="290" r="16" fill="#eeeeee" stroke="#666666" stroke-width="2" />
<text x="560" y="294" text-anchor="middle">LPN</text>
<rect x="580" y="150" width="50" height="40" fill="#eeeeee" stroke="#666666" />
<text x="605" y="174" text-anchor="middle">Phone</text>
<line x1="20" y1="316" x2="60" y2="316" stroke="#1f4e9c" stroke-width="2" />
<text x="66" y="320">Advertising bearer (relayed)</text>
<line x1="230" y1="316" x2="270" y2="316" stroke="#d9822b" stroke-width="2" stroke-dasharray="6,4" />
<text x="276" y="320">Friendship</text>
<line x1="360" y1="316" x2="400" y2="316" stroke="#2a7a3f" stroke-width="2" stroke-dasharray="6,4" />
<text x="406" y="320">GATT bearer</text>
<text x="620" y="40" text-anchor="end">Each relay rebroadcasts a message once (TTL decremented, cache suppresses duplicates)</text>
</g>
</svg>

#### Flooding Capacity

A single message is transmitted by the source and then once per relay (ideal case). With $R$ relays, $T$ network transmissions per node, three advertising channels per transmission, and per-packet airtime $t_{pkt}$, the channel time consumed in a single collision domain is

$$t_{msg}\approx(R+1)\times T\times3\times t_{pkt}$$

**Example**

A legacy mesh packet has a 6-byte advertiser address, 31 bytes of AD data, and the usual overhead, so a packet is $(1+4+2+37+3)=47$ bytes, or 376 µs on LE 1M. With $R=50$ relays and $T=2$:

$$t_{msg}\approx51\times2\times3\times376\ \mu\text{s}\approx115\ \text{ms}$$

A ceiling of $1/0.115\approx8.7$ messages per second applies if every node hears every other. A practical target is 20% channel utilization, or about 1.7 messages per second. [Inference] Spatial reuse in large buildings increases this, but dense deployments saturate quickly, and a broadcast storm results when too many nodes are relays, TTL is high, or publishers send periodically at high rates.

**Mitigations**

- Enable relay only on nodes that are needed for coverage, not on every node.
- Keep TTL just above the network diameter.
- Lower publish rates and use randomized period offsets.
- Use unacknowledged messages and group addresses instead of per-node unicast polling.
- Use **directed forwarding** (Mesh 1.1), which sets up forwarding paths for selected flows instead of flooding them. [Unverified] Confirm discovery and path-maintenance behavior against the Mesh Protocol specification.

#### Latency

Each hop adds the advertising delay, the relay retransmit interval (configured in multiples of 10 ms), and the scan duty. [Inference] Per-hop delays of tens of milliseconds are typical, so a 5-hop path commonly takes on the order of 100 ms, with higher worst cases under load. Mesh is therefore suited to lighting, status, and monitoring, not tight control loops.

### Comparison with Other Industrial Wireless Options

| Aspect | BLE (connections) | Bluetooth Mesh | IEEE 802.15.4 mesh stacks (such as Zigbee) | TSCH-based industrial networks |
| --- | --- | --- | --- | --- |
| Typical data rate | 125 kbps to 2 Mbps | Low, shared channel | 250 kbps PHY | 250 kbps PHY |
| Topology | Star (central with peripherals) | Flooded mesh | Routed mesh | Scheduled mesh |
| Determinism | Limited (connection intervals) | None | None in CSMA mode | Scheduled slots, bounded latency |
| Smartphone access | Native | Via Proxy | Rare | Rare |
| Best fit | Commissioning, sensors, tracking | Large many-to-many control | Building and utility meshes | Process monitoring with strict delivery goals |

IEEE 802.15.4 is a low-rate radio standard (250 kbps at 2.4 GHz) used by Zigbee, Thread, and industrial TSCH stacks such as WirelessHART, which add slot scheduling and channel hopping for deterministic delivery.

### Deployment Guidance

| Goal | Recommendation |
| --- | --- |
| Field commissioning | Use BLE with LE Secure Connections and authenticated pairing (Passkey or Numeric Comparison, or OOB). Disable Just Works for configuration with write access |
| Battery sensor | Use non-connectable advertising or long connection intervals with peripheral latency. Keep payloads small |
| Longer range through obstructions | Consider LE Coded, but account for the airtime cost |
| Higher throughput | Negotiate DLE, large ATT MTU, and LE 2M, and write without response or notifications |
| Coexistence with Wi-Fi | Use adaptive frequency hopping with a channel map excluding the busiest Wi-Fi channels, and place gateways away from high-power access points |
| Location | Use RSSI only for zone-level presence, and AoA or Channel Sounding where meter-level or better accuracy is needed |
| Large control network | Use Mesh with a bounded relay set, plan TTL and publish rates, and connect to the plant network through a Proxy or gateway |
| Battery nodes in a mesh | Use the Low Power Node feature with a nearby Friend |
| Gateway integration | Bridge BLE or mesh data to IP using a gateway that terminates GATT or mesh and republishes over a protocol such as MQTT or OPC UA |
| Security operations | Use unique keys per device, rotate NetKey and AppKey on staff or device changes, and keep a provisioning inventory |

#### Practical Code Examples

The Python script below reproduces the calculations in this reference (airtime, throughput, advertising battery life, mesh flooding load, mesh PDU sizes, channel selection, window widening, and ranging).

```python
C = 299_792_458
T_IFS_US = 150

def airtime_us(payload, phy="1M"):
    preamble = 1 if phy == "1M" else 2
    nbytes = preamble + 4 + 2 + payload + 3
    return nbytes * (8 if phy == "1M" else 4)

def throughput_kbps(phy, ll_payload=251, app_bytes=244):
    t = airtime_us(ll_payload, phy) + T_IFS_US + airtime_us(0, phy) + T_IFS_US
    return app_bytes * 8 / t * 1000, t

def adv_avg_uA(interval_s, active_ms=3.0, i_active_mA=6.0, i_sleep_uA=2.0):
    return i_active_mA * 1000 * (active_ms / 1000) / interval_s + i_sleep_uA

def flood_channel_time_ms(relays, tx_per_node=2, adv_payload=37):
    pkt_us = airtime_us(adv_payload, "1M")
    return (relays + 1) * tx_per_node * 3 * pkt_us / 1000

def csa1(hop, used, n):
    unmapped, seq = 0, []
    for _ in range(n):
        unmapped = (unmapped + hop) % 37
        seq.append(unmapped if unmapped in used else used[unmapped % len(used)])
    return seq

def window_widening_us(sca_c_ppm, sca_p_ppm, interval_s):
    return (sca_c_ppm + sca_p_ppm) / 1e6 * interval_s * 1e6

for phy in ("1M", "2M"):
    kbps, t = throughput_kbps(phy)
    print(f"{phy}: exchange {t} us, {kbps:.1f} kbps")

for iv in (1.0, 0.1):
    i = adv_avg_uA(iv)
    h = 220_000 / i
    print(f"advertising {iv} s: {i:.1f} uA, {h:.0f} h ({h / 8760:.2f} years)")

t = flood_channel_time_ms(50)
print(f"mesh flood: {t:.1f} ms of channel time per message; "
      f"ceiling {1000 / t:.2f} msg/s, practical (20%) {200 / t:.2f} msg/s")

net_pdu = 9 + 16 + 4
print(f"network PDU = {net_pdu} bytes; unsegmented access payload = {16 - 1 - 4} bytes; "
      f"max segmented access payload = {32 * 12 - 4} bytes")
print(f"SEQ exhaustion at 10 msg/s: {2**24 / 10 / 86400:.1f} days")
print("CSA#1 sequence:", csa1(7, list(range(10, 37)), 7))
print(f"window widening: {window_widening_us(50, 50, 1.0):.1f} us (50+50 ppm, 1 s); "
      f"{window_widening_us(500, 500, 4.0):.1f} us (500+500 ppm, 4 s)")
print(f"CS unambiguous range (1 MHz step) = {C / (2 * 1e6):.1f} m; "
      f"delay resolution (80 MHz) = {C / (2 * 80e6):.2f} m")
print(f"coded S=8 vs 1M: +8 dB -> range x{10 ** (8 / 30):.2f} (n=3), x{10 ** (8 / 20):.2f} (n=2)")
```

**Output**

These values are deterministic for the stated inputs:

```text
1M: exchange 2468 us, 790.9 kbps
2M: exchange 1392 us, 1402.3 kbps
advertising 1.0 s: 20.0 uA, 11000 h (1.26 years)
advertising 0.1 s: 182.0 uA, 1209 h (0.14 years)
mesh flood: 115.1 ms of channel time per message; ceiling 8.69 msg/s, practical (20%) 1.74 msg/s
network PDU = 29 bytes; unsegmented access payload = 11 bytes; max segmented access payload = 380 bytes
SEQ exhaustion at 10 msg/s: 19.4 days
CSA#1 sequence: [17, 14, 21, 28, 35, 15, 12]
window widening: 100.0 us (50+50 ppm, 1 s); 4000.0 us (500+500 ppm, 4 s)
CS unambiguous range (1 MHz step) = 149.9 m; delay resolution (80 MHz) = 1.87 m
coded S=8 vs 1M: +8 dB -> range x1.85 (n=3), x2.51 (n=2)
```

The next script is a minimal GATT client using the third-party `bleak` library. It subscribes to temperature notifications from a device advertising the name `PlantSensor-01` (an illustrative name).

```python
import asyncio
from bleak import BleakScanner, BleakClient

TEMP_CHAR = "00002a6e-0000-1000-8000-00805f9b34fb"  # Temperature, sint16, 0.01 C

def on_temp(_sender, data: bytearray):
    raw = int.from_bytes(data[:2], "little", signed=True)
    print(f"{raw / 100:.2f} C")

async def main():
    dev = await BleakScanner.find_device_by_name("PlantSensor-01", timeout=10.0)
    if dev is None:
        print("device not found")
        return
    async with BleakClient(dev) as client:
        await client.start_notify(TEMP_CHAR, on_temp)  # writes the CCCD
        await asyncio.sleep(30)
        await client.stop_notify(TEMP_CHAR)

asyncio.run(main())
```

**Output**

A representative line for the example payload `2E 09`. Actual output depends on the device and platform stack:

```text
23.50 C
```

A Zephyr RTOS `prj.conf` fragment for a battery-powered mesh sensor node (Low Power Node) looks like this. [Unverified] Option names and defaults vary by Zephyr version, so check the current Kconfig reference.

```text
CONFIG_BT=y
CONFIG_BT_MESH=y
CONFIG_BT_MESH_PB_ADV=y
CONFIG_BT_MESH_PB_GATT=y
CONFIG_BT_MESH_GATT_PROXY=y
CONFIG_BT_MESH_LOW_POWER=y
# Mains-powered nodes would instead enable relay and friend:
# CONFIG_BT_MESH_RELAY=y
# CONFIG_BT_MESH_FRIEND=y
```

### Common Pitfalls

- Treating advertised connection parameters as guaranteed. Phones and stacks may override requested intervals and latency, so test on target platforms.
- Using Just Works pairing for devices that accept control writes.
- Quoting the 1 Mbps or 2 Mbps rate as throughput. Headers, interframe spacing, acknowledgments, and buffering reduce it substantially.
- Using RSSI for fine-grained distance in metal-rich environments.
- Making every mesh node a relay, which causes broadcast storms.
- Running mesh nodes on batteries without the Low Power Node and Friend mechanism, since relays and ordinary nodes scan continuously.
- Letting the mesh sequence number or IV Index run out without a rollover plan.
- Ignoring Wi-Fi coexistence, especially for advertising-only systems that cannot use adaptive hopping.
- Assuming BLE offers deterministic latency. Connection intervals, retransmissions, and phone scheduling add jitter.
- Skipping firmware update planning. Mesh and BLE over-the-air updates are slow on shared low-rate links and need budgeting.

**Conclusion**

Bluetooth Low Energy gives industrial and CPS systems a widely supported, low-power radio with strong smartphone and gateway ecosystems. Its mix of advertising, connections, isochronous channels, and ranging features covers commissioning, sensing, tracking, and streaming. Bluetooth Mesh extends that radio to large many-to-many networks through managed flooding, layered security, and publish/subscribe models, but its shared-channel design requires careful control of relays, TTL, and message rates. For tight timing guarantees or very high reliability targets, scheduled technologies are a better fit. Parameter values and feature availability vary by core version, chip, and stack, so validate them against the relevant specification and test on the target hardware and site.

**Related Topics**

- LE Audio, isochronous channels (CIS and BIS), and Auracast broadcast
- Periodic Advertising with Responses and electronic shelf label systems
- Channel Sounding algorithms and secure ranging deployment
- Bluetooth Mesh 1.1: directed forwarding, remote provisioning, and device firmware update
- BLE gateways and protocol bridging to MQTT and OPC UA
- BLE security assessment, privacy, and relay-attack countermeasures
- Coexistence of BLE with Wi-Fi and IEEE 802.15.4 in the 2.4 GHz band
- Thread and Matter over Thread compared with Bluetooth Mesh
- Real-time location systems with AoA and ultra-wideband
- Energy harvesting and ultra-low-power BLE sensor design