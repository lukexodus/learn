## Bluetooth and Bluetooth Low Energy


### Introduction and Scope

Bluetooth is a short-range wireless standard in the 2.4 GHz ISM band, maintained by the Bluetooth Special Interest Group (SIG). It originated as the basis of IEEE 802.15.1, but the SIG's Core Specification is now the authoritative document. A "Bluetooth device" can implement one or both of two radio technologies:

- **Bluetooth Classic (BR/EDR):** Basic Rate / Enhanced Data Rate, a connection-oriented, continuous-link radio for streaming and serial-cable replacement.
- **Bluetooth Low Energy (BLE, "LE"):** Introduced in Core 4.0, a separate radio and protocol stack optimized for sparse, small, low-power data exchange.

The two are **not** interoperable at the radio level. A **dual-mode** device implements both, and a **single-mode** (LE-only) device implements only BLE. Most industrial sensor and tag designs are LE-only. Smartphones, tablets, and many gateways are dual-mode.

In an industrial context, Bluetooth is used mainly for:

- Wireless sensor telemetry (vibration, temperature, humidity, pressure, battery-powered condition monitoring).
- Commissioning, configuration, and diagnostics of field devices from a phone or tablet.
- Asset tracking and real-time location systems (RTLS).
- Building and plant automation through Bluetooth Mesh.
- Legacy serial-cable replacement through Classic's Serial Port Profile.
- Wearables and worker-tracking applications.

### Role in Industrial Wireless Communication

Bluetooth is a general-purpose, license-free, ubiquitous radio. It is not an industrial fieldbus. It offers no deterministic scheduling, no built-in redundancy, and no functional-safety layer.

| Property | Bluetooth LE | WirelessHART / ISA100.11a | Wi-Fi (802.11) | IEEE 802.15.4 (Zigbee/Thread) | LoRaWAN |
| --- | --- | --- | --- | --- | --- |
| Band | 2.4 GHz | 2.4 GHz | 2.4 / 5 / 6 GHz | 2.4 GHz (also sub-GHz) | Sub-GHz |
| Typical PHY rate | 125 kb/s – 2 Mb/s | 250 kb/s | tens of Mb/s – Gb/s | 250 kb/s | 0.3 – 50 kb/s |
| Medium access | Hopping, connection events (TDMA-like) | TDMA + channel hopping, time-synchronized mesh | CSMA/CA (plus scheduled modes) | CSMA/CA or TSCH | ALOHA-like |
| Determinism | Limited (scheduled per connection) | Strong (TSCH) | Weak by default | Moderate (TSCH optional) | None |
| Smartphone native support | Yes | No | Yes | No | No |
| Typical range | 10–50 m indoor industrial | 50–250 m | 30–100 m | 10–100 m | km-class |
| Battery sensor suitability | Excellent | Good | Poor | Good | Excellent |

**Key Points**

- Bluetooth is generally well suited to non-time-critical monitoring, configuration, and tracking, where phone and tablet connectivity is a major advantage. [Inference]
- It is generally not suited to hard real-time closed-loop control or safety-rated functions such as wireless emergency stops. [Inference]
- Behavior, throughput, and connection limits vary by chipset, controller firmware, host stack, and operating system. Always validate on target hardware.

### Technology Variants

| Variant | Introduced | Topology | Primary Use |
| --- | --- | --- | --- |
| BR/EDR (Classic) | 1.0 / 2.0 | Piconet: 1 central + up to 7 active peripherals | Audio streaming, serial replacement, file transfer |
| BLE | 4.0 | Point-to-point connections, broadcast, periodic sync | Sensors, beacons, commissioning |
| BLE Coded PHY | 5.0 | Same as BLE | Long range, robust links |
| Bluetooth Mesh | Mesh 1.0 (2017), 1.1 | Many-to-many managed flooding over BLE advertising | Lighting, building and plant sensor networks |
| LE Audio / Auracast | 5.2+ | Isochronous unicast and broadcast | Audio, announcements, hearing |
| Direction Finding / Channel Sounding | 5.1 / 6.0 | Specialized measurement links | Location and distance |

### Specification Evolution

| Core Version | Approx. Year | Notable Additions |
| --- | --- | --- |
| 2.0 + EDR | 2004 | 2 and 3 Mb/s modulation |
| 2.1 | 2007 | Secure Simple Pairing |
| 4.0 | 2010 | Bluetooth Low Energy |
| 4.1 | 2013 | LE credit-based L2CAP channels, simultaneous central/peripheral roles |
| 4.2 | 2014 | LE Secure Connections, Data Length Extension, LE Privacy 1.2 |
| 5.0 | 2016 | LE 2M PHY, LE Coded PHY, Advertising Extensions, Channel Selection Algorithm #2 |
| 5.1 | 2019 | Direction finding (AoA/AoD), GATT caching, Periodic Advertising Sync Transfer |
| 5.2 | 2019 | LE Isochronous Channels, Enhanced ATT, LE Power Control |
| 5.3 | 2021 | Connection Subrating, Periodic Advertising enhancements, Channel Classification enhancements |
| 5.4 | 2023 | Periodic Advertising with Responses (PAwR), Encrypted Advertising Data |
| 6.0 | 2024 | Channel Sounding, Decision-Based Advertising Filtering, Shorter Connection Intervals, Frame Space Update |
| 6.1 | 2025 | Randomized RPA updates |
| 6.2 | 2025 | Continued biannual cadence; consult release notes for details |
| 6.3 | 2026 | Channel Sounding refinements, HCI capacity, RF limit alignment |

- The SIG moved to a twice-yearly Core release cycle, with Core 6.1 (May 2025) as the first release under it. [allpcb](https://www.allpcb.com/allelectrohub/bluetooth-core-specification-61-released-with-enhanced-privacy-and-energy-efficiency)
- Core 6.1 added Randomized RPA Updates, which vary the timing of resolvable private address rotation that was previously fixed at roughly 15-minute intervals, for better privacy and power efficiency. [lansitec](https://www.lansitec.com/de/wp-json/wp/v2/posts/18190)
- Core 6.3, released in May 2026, refines Channel Sounding, increases HCI capacity, and aligns certain RF limits (ACP and C/I) between Classic and LE. [audioxpress](https://audioxpress.com/news/bluetooth-sig-releases-bluetooth-core-6-3)
- The SIG advises vendors to describe the specific Bluetooth features a product supports rather than the Core version it was qualified against. Product documentation should therefore state features such as "LE Coded PHY" or "Channel Sounding", not "Bluetooth 6.x". [audioxpress](https://audioxpress.com/news/bluetooth-sig-releases-bluetooth-core-6-3)

### Protocol Architecture

Bluetooth separates a **Host** (software, runs on an application processor or MCU) from a **Controller** (radio, link layer, usually firmware on the radio SoC). They communicate through the **Host Controller Interface (HCI)**, a standardized command/event/data interface over UART, USB, SPI, or an in-process queue. Single-chip BLE SoCs commonly run both on one core with a virtual HCI.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" role="img" font-family="Arial, Helvetica, sans-serif" font-size="14">
<title>BLE Protocol Stack (svg_diagram)</title>
<rect width="700" height="420" fill="#ffffff" />
<text x="330" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">BLE Protocol Stack (svg_diagram)</text>
<rect x="20" y="40" width="600" height="40" fill="#e8f0fe" stroke="#555555" />
<text x="320" y="65" text-anchor="middle" fill="#111111">Application / Profiles / GATT-based Services</text>
<rect x="20" y="90" width="290" height="40" fill="#e8f0fe" stroke="#555555" />
<text x="165" y="115" text-anchor="middle" fill="#111111">GATT (roles, services, characteristics)</text>
<rect x="330" y="90" width="290" height="40" fill="#e8f0fe" stroke="#555555" />
<text x="475" y="115" text-anchor="middle" fill="#111111">GAP (discovery, connection, privacy)</text>
<rect x="20" y="140" width="290" height="40" fill="#e8f0fe" stroke="#555555" />
<text x="165" y="165" text-anchor="middle" fill="#111111">ATT (attribute protocol)</text>
<rect x="330" y="140" width="290" height="40" fill="#e8f0fe" stroke="#555555" />
<text x="475" y="165" text-anchor="middle" fill="#111111">SMP (pairing, key distribution)</text>
<rect x="20" y="190" width="600" height="40" fill="#e8f0fe" stroke="#555555" />
<text x="320" y="215" text-anchor="middle" fill="#111111">L2CAP (fixed channels, LE credit-based channels)</text>
<rect x="20" y="245" width="600" height="30" fill="#fff4d6" stroke="#555555" stroke-dasharray="6,3" />
<text x="320" y="265" text-anchor="middle" fill="#111111">HCI (UART / USB / SPI / virtual)</text>
<rect x="20" y="290" width="600" height="40" fill="#e6f4ea" stroke="#555555" />
<text x="320" y="315" text-anchor="middle" fill="#111111">Link Layer (advertising, scanning, connections, encryption, isochronous)</text>
<rect x="20" y="340" width="600" height="40" fill="#e6f4ea" stroke="#555555" />
<text x="320" y="365" text-anchor="middle" fill="#111111">PHY: LE 1M / LE 2M / LE Coded (S=2, S=8), 2.4 GHz</text>
<text transform="translate(660,135) rotate(90)" text-anchor="middle" font-weight="bold" fill="#111111">HOST</text>
<text transform="translate(660,335) rotate(90)" text-anchor="middle" font-weight="bold" fill="#111111">CONTROLLER</text>
</svg>

**Bluetooth Classic stack (for comparison):** Radio → Baseband → Link Manager Protocol (LMP) → HCI → L2CAP → SDP / RFCOMM / AVDTP, with profiles such as SPP, HFP, A2DP, HID, and PAN above.

### Physical Layer

#### Classic (BR/EDR) Radio

- 79 channels, 1 MHz spacing, 2402–2480 MHz.
- Frequency hopping at 1600 hops/s (625 µs slot), using **Adaptive Frequency Hopping (AFH)** to avoid interfered channels.
- Modulation: GFSK at 1 Mb/s (BR); π/4-DQPSK at 2 Mb/s and 8DPSK at 3 Mb/s (EDR).
- Power classes: Class 1 (up to 100 mW / 20 dBm), Class 2 (2.5 mW / 4 dBm), Class 3 (1 mW / 0 dBm).

#### LE Radio

- 40 channels, 2 MHz spacing, 2402–2480 MHz.
- **3 advertising channels:** index 37 (2402 MHz), 38 (2426 MHz), 39 (2480 MHz). They sit largely in the gaps between commonly used Wi-Fi channels 1, 6, and 11.
- **37 data channels:** indices 0–36, selected by an adaptive hopping algorithm.
- TX power range: roughly −20 dBm to +20 dBm (the upper end since Core 5.0). Actual limits depend on the device and regulation.

| PHY | Symbol Rate | Bit Rate | Coding | Typical Use |
| --- | --- | --- | --- | --- |
| LE 1M | 1 Msym/s | 1 Mb/s | None | Default, compatible with all LE devices |
| LE 2M | 2 Msym/s | 2 Mb/s | None | Higher throughput, shorter airtime, DFU |
| LE Coded S=2 | 1 Msym/s | 500 kb/s | FEC, 2 symbols/bit | Moderate range extension |
| LE Coded S=8 | 1 Msym/s | 125 kb/s | FEC, 8 symbols/bit | Maximum range and robustness |

Receiver sensitivity values are chip-dependent. Typical datasheet figures are around −95 dBm for LE 1M and around −103 dBm for LE Coded S=8. [Inference: representative, not universal.]

#### Link Budget and Range Estimation

Free-space path loss (FSPL), with $d$ in meters and $f$ in Hz:

$$FSPL(dB) = 20\log_{10}(d) + 20\log_{10}(f) - 147.55$$

At $f = 2.44\ \text{GHz}$ and $d = 1\ \text{m}$, $FSPL \approx 40.2\ \text{dB}$. Industrial indoor environments with metal and machinery are better modeled with a log-distance model:

$$PL(d) = PL(d_0) + 10\,n\,\log_{10}\left(\frac{d}{d_0}\right)$$

where $n$ is the path-loss exponent (about 2 in free space; commonly 2.5–4 in cluttered industrial spaces. [Inference]).

**Example**

- Assume TX = 0 dBm, RX sensitivity = −95 dBm (LE 1M), and a 20 dB fade margin.
- Allowed path loss: $0 - (-95) - 20 = 75\ \text{dB}$.
- Free space: $20\log_{10}(d) = 75 - 40.2 = 34.8$, so $d \approx 55\ \text{m}$.
- With $n=3.0$: $30\log_{10}(d) = 34.8$, so $d \approx 14.5\ \text{m}$.
- With LE Coded S=8 (about 8 dB better sensitivity): $30\log_{10}(d) = 42.8$, so $d \approx 27\ \text{m}$, about 1.85× the range.

### BLE Link Layer

#### Link Layer States

```mermaid
stateDiagram-v2
    [*] --> Standby
    Standby --> Advertising: Enable advertising
    Standby --> Scanning: Enable scanning
    Standby --> Initiating: Create connection
    Standby --> Isochronous_Broadcasting: Start BIG
    Advertising --> Connection_Peripheral: CONNECT_IND received
    Initiating --> Connection_Central: CONNECT_IND sent
    Scanning --> Synchronization: Sync to periodic advertising
    Synchronization --> Standby: Sync lost or cancelled
    Advertising --> Standby: Disable advertising
    Scanning --> Standby: Disable scanning
    Initiating --> Standby: Cancel
    Connection_Peripheral --> Standby: Disconnect or supervision timeout
    Connection_Central --> Standby: Disconnect or supervision timeout
    Isochronous_Broadcasting --> Standby: Stop
```

A controller may support several states concurrently (for example, being Central on multiple links while also advertising). The number of simultaneous connections and roles is implementation-dependent.

#### Advertising

Advertising lets a device announce its presence or broadcast data without a connection.

| Mechanism | Core | Max Payload | Notes |
| --- | --- | --- | --- |
| Legacy advertising | 4.0 | 31 bytes (+31 scan response) | Primary channels 37/38/39 only |
| Extended advertising | 5.0 | up to 1650 bytes (chained) | Primary (legacy channels) + secondary (data channels) |
| Periodic advertising | 5.0 | up to 1650 bytes | Synchronizable, scheduled broadcast, no connection |
| PAwR | 5.4 | per subevent | Periodic Advertising with Responses: bidirectional, scheduled many-device groups (basis of Electronic Shelf Labels) |

**Legacy PDU types:** `ADV_IND` (connectable, scannable), `ADV_DIRECT_IND` (directed connectable), `ADV_NONCONN_IND` (broadcast only), `ADV_SCAN_IND` (scannable, non-connectable), plus `SCAN_REQ`, `SCAN_RSP`, and `CONNECT_IND`.

**Timing:**

- Advertising interval: 20 ms to 10.24 s, in 0.625 ms units. Legacy non-connectable advertising was limited to 100 ms minimum before Core 5.0.
- A random `advDelay` of 0–10 ms is added to each interval to reduce persistent collisions.
- Scanning is configured with a **scan interval** and **scan window** (both in 0.625 ms units). Window ≤ interval, and window = interval gives continuous scanning.

#### Connections

A connection is established when an Initiator receives a connectable advertisement and responds with `CONNECT_IND`. The Central then defines the timing. Data is exchanged in periodic **connection events** starting at every **connection interval** $T_{CI}$. Within an event, the Central transmits first, and the Peripheral replies after the 150 µs inter-frame space ($T_{IFS}$).

| Parameter | Range | Unit |
| --- | --- | --- |
| Connection interval | 7.5 ms – 4 s | 1.25 ms |
| Peripheral latency ($L$) | 0 – 499 events | events |
| Supervision timeout ($t_{sup}$) | 100 ms – 32 s | 10 ms |

Core 6.0 adds **Shorter Connection Intervals**, which allow intervals below 7.5 ms (down to 375 µs in 125 µs steps) when both sides support the feature. Core 5.3 added **Connection Subrating**, which lets a connection switch between a fast "base" cadence and a lower-duty subrated cadence without renegotiating the interval.

The supervision timeout must be large enough to tolerate the allowed skipped events:

$$t_{sup} > (1 + L)\cdot T_{CI}\cdot 2$$

**Example**

A request for interval 30–50 ms, latency 4, timeout 4 s (parameters 24, 40, 4, 400 in protocol units):

- Worst case: $(1+4)\times 50\ \text{ms}\times 2 = 500\ \text{ms}$.
- $4000\ \text{ms} > 500\ \text{ms}$, so the request is valid.

**Channel hopping:** Data channels use hopping algorithm #1 ($\text{channel}_{next} = (\text{channel}_{curr} + \text{hop}) \bmod 37$ with remapping to the *used* channel map) or algorithm #2 (Core 5.0, a pseudo-random, more interference-diverse algorithm). The Central can update the **channel map** to exclude noisy channels (`LL_CHANNEL_MAP_IND`).

**Link-layer control procedures:** connection parameter update, channel map update, feature exchange, version exchange, PHY update (`LL_PHY_REQ`), data length update (`LL_LENGTH_REQ`), encryption start (`LL_ENC_REQ`), and LE Power Control.

#### Link Layer Packet (Uncoded PHYs)

| Field | Size | Notes |
| --- | --- | --- |
| Preamble | 1 byte (1M) / 2 bytes (2M) | Synchronization |
| Access Address | 4 bytes | Fixed 0x8E89BED6 for advertising; random per connection |
| PDU header | 2 bytes | LLID, NESN, SN, MD, Length |
| Payload | 0–251 bytes | With Data Length Extension (default 27) |
| MIC | 4 bytes | Present if link is encrypted (AES-CCM) |
| CRC | 3 bytes | 24-bit |

Reliable delivery is implemented by the **SN/NESN** (sequence number / next expected sequence number) bits. Unacknowledged packets are retransmitted until acknowledged or the link times out. Link-layer delivery is reliable but **not time-bounded**.

#### Throughput Estimation

For a notification carrying 244 bytes of application data (251-byte LL payload minus 4 bytes of L2CAP header and 3 bytes of ATT header), unencrypted, with an empty acknowledgment:

**LE 1M:**

- Data packet: $(1 + 4 + 2 + 251 + 3) = 261\ \text{bytes} \times 8\ \mu\text{s} = 2088\ \mu\text{s}$.
- Empty ack: $(1 + 4 + 2 + 0 + 3) = 10\ \text{bytes} = 80\ \mu\text{s}$.
- Plus $2 \times T_{IFS} = 300\ \mu\text{s}$. Total: $2468\ \mu\text{s}$.

$$\text{Throughput} \approx \frac{244 \times 8}{2468\ \mu\text{s}} \approx 0.79\ \text{Mb/s}$$

**LE 2M:**

- $(2+4+2+251+3) \times 4\ \mu\text{s} = 1048\ \mu\text{s}$.
- Ack: $11 \times 4 = 44\ \mu\text{s}$.
- Total: $1048 + 44 + 300 = 1392\ \mu\text{s}$.

$$\text{Throughput} \approx \frac{244 \times 8}{1392\ \mu\text{s}} \approx 1.40\ \text{Mb/s}$$

These are idealized upper bounds. Real throughput is lower due to retransmissions, controller packet-per-event limits, host stack overhead, encryption MIC (+4 bytes), and the connection interval. Many real systems measure a few hundred kb/s.

#### Latency and Determinism

- Worst-case latency is roughly the connection interval times (1 + peripheral latency), plus retransmission delay.
- There is no guaranteed delivery deadline for standard ACL data. Interference, retransmissions, and OS scheduling all add jitter.
- **Isochronous Channels** (Core 5.2) provide time-bounded delivery with a defined number of retransmission opportunities (CIS for unicast, BIS for broadcast). They are designed for audio but can carry other timed data. Their use for industrial data is stack-dependent. [Inference]

### L2CAP, ATT, and GATT

#### L2CAP

- Multiplexes protocols over one link.
- LE **fixed channels:** CID 0x0004 (ATT), 0x0005 (LE signaling), 0x0006 (Security Manager).
- **LE Credit-Based Flow Control Channels (CoC):** dynamically opened by PSM, with credit-based flow control. Useful for streaming and bulk transfer (for example, firmware images) without GATT overhead.
- **Enhanced ATT (EATT)** (Core 5.2) allows multiple concurrent ATT bearers over L2CAP.

#### Attribute Protocol (ATT)

A server exposes a table of attributes. Each has a **handle** (16-bit), a **type** (UUID), a **value**, and **permissions**. ATT operations include Read, Write, Write Without Response, Prepared/Execute Write, Notification, and Indication. `ATT_MTU` defaults to 23 bytes and may be negotiated up to 517 bytes. The usable payload of a notification is `ATT_MTU − 3`.

#### Generic Attribute Profile (GATT)

GATT structures attributes into a hierarchy:

- **Service:** a collection of related data and behavior (for example, Battery Service).
- **Characteristic:** a value plus its properties (read, write, notify, indicate) and a UUID.
- **Descriptor:** metadata, for example the **Client Characteristic Configuration Descriptor (CCCD, 0x2902)**, which a client writes to enable notifications (`0x0001`) or indications (`0x0002`).

| UUID (16-bit) | Name | Common Use |
| --- | --- | --- |
| 0x1800 | Generic Access | Device name, appearance |
| 0x1801 | Generic Attribute | Service Changed |
| 0x180A | Device Information | Manufacturer, model, firmware revision |
| 0x180F | Battery Service | Battery Level (0x2A19) |
| 0x181A | Environmental Sensing (ESS) | Temperature (0x2A6E), Humidity (0x2A6F), Pressure (0x2A6D) |
| 0x1815 | Automation IO (AIOS) | Digital, Analog, and Aggregate I/O characteristics for automation devices |
| 0x1821 | Indoor Positioning | Positioning-related data |

Many standard characteristics define fixed formats. For example, Temperature (0x2A6E) is a signed 16-bit integer with 0.01 °C resolution, little-endian, so a raw value of `0x09A4` (2468) represents 24.68 °C.

**Vendor-specific services** use 128-bit UUIDs. Many industrial products define custom services for parameters, diagnostics, and firmware update. A widely used de facto example is the Nordic UART Service, which tunnels a serial byte stream over GATT.

**GATT caching** (Core 5.1) lets clients cache a server's attribute table and be notified through *Database Hash* and *Service Changed* when it changes. This reduces discovery time on reconnection.

### GAP and Advertising Data

**GAP roles:** Broadcaster (advertises only), Observer (scans only), Peripheral (advertises, accepts connections), Central (scans, initiates connections).

Advertising data is a sequence of **AD structures** (`Length`, `AD Type`, `Data`), where Length counts the type byte plus data.

| AD Type | Name |
| --- | --- |
| 0x01 | Flags |
| 0x03 | Complete List of 16-bit Service UUIDs |
| 0x08 / 0x09 | Shortened / Complete Local Name |
| 0x16 | Service Data (16-bit UUID) |
| 0xFF | Manufacturer Specific Data (2-byte company ID, little-endian, then payload) |

**Example**

A legacy advertising payload for a temperature node named `TEMP01` that carries an Environmental Sensing service-data temperature of 24.68 °C:

```text
02 01 06                    Flags: LE General Discoverable, BR/EDR not supported
07 09 54 45 4D 50 30 31     Complete Local Name: "TEMP01"
05 16 1A 18 A4 09           Service Data, UUID 0x181A, value 0x09A4 (little-endian) = 24.68 °C
```

Total: 3 + 8 + 6 = 17 of 31 available bytes.

Core 6.0 added **Decision-Based Advertising Filtering**, which lets the controller apply filtering decisions on advertising data to reduce host wake-ups, and **Monitoring Advertisers**, which supports presence detection with lower host involvement.

### Security

#### Pairing and Encryption

BLE security is built on the **Security Manager Protocol (SMP)**:

- **LE Secure Connections (LESC, Core 4.2):** Elliptic-curve Diffie-Hellman on the P-256 curve; the recommended mode.
- **LE Legacy Pairing:** A weaker scheme with a short-lived key derived from a temporary key. It does not protect against passive eavesdropping during pairing. Avoid it for new designs.

| Association Model | Authenticated (MITM-protected) | Notes |
| --- | --- | --- |
| Just Works | No | No user interaction; vulnerable to active MITM |
| Numeric Comparison | Yes (LESC only) | Both devices display a 6-digit number; needs displays and confirmation input |
| Passkey Entry | Yes | 6-digit code, entered on one or both sides; low entropy per attempt |
| Out of Band (OOB) | Yes if the OOB channel is secure | For example NFC tap or QR code; the best fit for headless industrial devices [Inference] |

```mermaid
sequenceDiagram
    participant C as Central
    participant P as Peripheral
    C->>P: Pairing Request (IO capabilities, AuthReq, key size)
    P->>C: Pairing Response
    C->>P: Public Key (P-256)
    P->>C: Public Key (P-256)
    Note over C,P: Authentication stage (Just Works / Numeric Comparison / Passkey / OOB)
    C->>P: DHKey Check Ea
    P->>C: DHKey Check Eb
    Note over C,P: LTK derived, link encrypted (LL_ENC_REQ / LL_ENC_RSP)
    Note over C,P: Key distribution (IRK, identity address, signing key)
```

- Link-layer encryption uses **AES-CCM** (128-bit key) with a 4-byte message integrity check.
- Bonding stores the **Long-Term Key (LTK)** so that later reconnections re-encrypt without re-pairing.
- Applications request **security levels** per attribute (LE Security Mode 1): Level 1 (none), Level 2 (unauthenticated pairing with encryption), Level 3 (authenticated pairing with encryption), Level 4 (authenticated LESC with a 128-bit key).
- Core 5.4 added **Encrypted Advertising Data**, so broadcast payloads can be encrypted for authorized receivers.

#### Privacy

Devices can use **Resolvable Private Addresses (RPA)**, which are periodically changing random addresses generated from an **Identity Resolving Key (IRK)** so that only bonded peers can resolve and track the device. Rotation timing has historically been a fixed interval (default about 15 minutes), and Core 6.1 introduced randomized update timing.

#### Known Weakness Classes (Defensive Awareness)

Publicly documented issue families include Classic key-negotiation downgrade (KNOB), authentication and role-switch weaknesses (BIAS), cross-transport key derivation issues (BLURtooth), implementation bugs in vendor BLE stacks (SweynTooth), reconnection spoofing (BLESA), and Just Works/passkey method-confusion attacks. Mitigation is largely about firmware updates, strong association models, and enforcing minimum key sizes.

#### Industrial Hardening Checklist

- Use LE Secure Connections only; reject legacy pairing and enforce a 16-byte minimum encryption key size.
- Avoid Just Works for devices that can change configuration or process-relevant parameters; prefer OOB (for example NFC) or numeric comparison.
- Assign per-attribute permissions so that write access to configuration characteristics requires an authenticated, encrypted link.
- Use a Filter Accept List (formerly whitelist) and limit simultaneous bonds; provide an authenticated procedure to clear bonds.
- Sign and verify firmware (secure boot plus signed DFU images); disable debug interfaces in production.
- Keep identifying information out of advertising data, and use RPA privacy where tracking is a concern.
- Store keys in protected memory or a secure element where the hardware allows.
- Treat the wireless interface as an entry point in the plant's security model (for example, assessed against IEC 62443 requirements; mapping is organization-specific. [Inference]).

### Bluetooth Classic Specifics

**Link types:**

- **ACL (Asynchronous Connection-Less):** data, packet-oriented.
- **SCO / eSCO (Synchronous):** reserved-slot voice links.

**Discovery and connection:** Inquiry (discoverable devices answer inquiry scans) followed by paging (connection setup). Connected devices can use low-power modes such as **sniff**.

**Common profiles and protocols:**

| Item | Purpose |
| --- | --- |
| SDP | Service discovery |
| RFCOMM | RS-232 serial port emulation over L2CAP |
| SPP (UUID 0x1101) | Serial Port Profile over RFCOMM |
| HFP / A2DP / AVRCP | Hands-free, audio streaming, remote control |
| HID | Keyboards, scanners, human-interface devices |
| PAN | IP networking over Bluetooth |

**Industrial relevance:** Classic SPP is still found in legacy equipment (handheld barcode scanners, serial-adapter dongles, test instruments). A common pattern is a Bluetooth-to-RS-232/RS-485 adapter that carries Modbus RTU frames transparently over RFCOMM.

**Example:** A tablet runs a Modbus RTU master application over an SPP virtual COM port to a Bluetooth-to-RS-485 adapter on a field bus.

- Modbus RTU relies on inter-frame silent intervals of 3.5 character times. Bluetooth packetization and latency can break this timing, so the adapter must buffer and re-time frames.
- Throughput and latency are variable, so use generous timeouts and retries.
- Treat the link as maintenance access, not as a control path. [Inference]

Classic is mature but declining in new industrial designs. LE has displaced it in most low-power and sensor roles. Alternate MAC/PHY (High Speed) features from Core 3.0 are deprecated.

### Bluetooth Mesh

Bluetooth Mesh is a many-to-many network layered on BLE advertising (and optionally GATT through proxy nodes). Its core mechanism is **managed flooding**: messages are rebroadcast by relay nodes, limited by a TTL (0–127) and a message cache.

**Concepts:**

- **Nodes:** provisioned devices. Optional roles are **Relay**, **Proxy** (bridges GATT clients such as phones into the mesh), **Friend**, and **Low Power Node** (sleeps, polls its Friend).
- **Addressing:** unicast, group, and virtual addresses (up to 32,767 unicast addresses).
- **Models:** standardized behaviors (Generic OnOff, Sensor, Light Lightness, and others). Messages have opcodes and typed payloads.
- **Publish/Subscribe:** nodes publish to an address, and subscribers listen to it.
- **Provisioning:** an authenticated procedure (PB-ADV or PB-GATT) that gives a device a unicast address, a network key, and a device key.
- **Security layers:** network key (NetKey), application key (AppKey) per application domain, and a unique device key per node. All messages are encrypted and authenticated, with sequence numbers and an IV Index to counter replay.
- **Message size:** a single advertising PDU carries about 11 bytes of access payload unsegmented. Segmentation and reassembly extend this to 384 bytes.

**Mesh 1.1** added Directed Forwarding (more efficient path-based forwarding), Remote Provisioning, Device Firmware Update with BLOB Transfer models, Private Beacons, Subnet Bridge, and Large Composition Data.

**Industrial considerations:**

- Mesh suits lighting control, environmental monitoring, and presence sensing.
- Latency and delivery depend on hop count, relay density, and RF conditions, and are not deterministic. Flooding adds channel load as the node count rises.
- Plan relay placement and validate with site testing rather than assuming vendor capacity numbers. [Inference]

### Location and Ranging

#### RSSI-Based Methods

Received signal strength indication (RSSI) trilateration or fingerprinting is simple but unreliable in industrial environments, because metal reflection, shadowing, and antenna orientation cause large variation. Typical accuracy is on the order of meters. [Inference]

#### Direction Finding (Core 5.1)

A **Constant Tone Extension (CTE)**, an unmodulated tone appended to a packet (16–160 µs), lets a receiver with an antenna array sample IQ data while switching antennas.

- **Angle of Arrival (AoA):** the receiver has the antenna array.
- **Angle of Departure (AoD):** the transmitter has the array.

For two antennas separated by $d$, with wavelength $\lambda$ and measured phase difference $\Delta\phi$:

$$\theta = \arcsin\left(\frac{\Delta\phi\,\lambda}{2\pi d}\right)$$

Spacing is typically limited to $d \le \lambda/2$ to avoid ambiguity. At 2.44 GHz, $\lambda \approx 12.3\ \text{cm}$, so $d \le 6.1\ \text{cm}$.

#### Channel Sounding (Core 6.0 and Later)

Channel Sounding measures distance between two devices (an **Initiator** and a **Reflector**) using two complementary techniques over many channels:

- **Phase-Based Ranging (PBR):** measures how round-trip phase varies with frequency. The slope of phase versus frequency gives distance:

$$d = \frac{c\,\Delta\phi}{4\pi\,\Delta f}$$

where $\Delta\phi$ is the phase change over a frequency step $\Delta f$. With 1 MHz steps, the unambiguous range is $c/(2\Delta f) = 150\ \text{m}$.

- **Round-Trip Time (RTT):** measures time of flight, used as a coarse or validating estimate, and helps resist relay and distance-spoofing attacks. [Inference: security benefit depends on implementation.]

The SIG describes later releases as refining Channel Sounding toward centimeter-level accuracy. Real-world accuracy still depends on multipath, antenna design, calibration, and the number of channels measured.

**Industrial use cases:** secure proximity (door and vehicle-style access), tool and asset localization, and worker-to-machine proximity logic. Do not treat this as a certified safety function. [Inference]

### LE Audio and Isochronous Channels

LE Audio is built on **LE Isochronous Channels** (Core 5.2), using the **LC3** codec.

- **CIS (Connected Isochronous Stream):** unicast streams within a connection.
- **BIS (Broadcast Isochronous Stream):** connectionless broadcast to unlimited receivers, marketed as **Auracast**.
- Channel selection for broadcast groups uses Channel Selection Algorithm #3.

Industrial relevance is mostly plant announcements, multilingual or shared audio in facilities, and hearing assistance. Isochronous data paths are also of interest where bounded-latency delivery matters. [Inference]

### Coexistence and RF Planning in Industrial Environments

The 2.4 GHz band is shared with Wi-Fi, Zigbee/Thread, proprietary radios, wireless peripherals, and microwave-type industrial equipment.

- **Frequency diversity:** Classic uses AFH. LE uses channel-map-based hopping, and the Central can update the used-channel map. Core 5.3 channel classification enhancements allow a Peripheral to report channel quality to the Central.
- **Co-located radios:** when Bluetooth and Wi-Fi share a chip or board, a packet-traffic-arbitration scheme (1, 2, or 3-wire coexistence) arbitrates the antenna and spectrum. Expect throughput trade-offs.
- **Environment:** metallic enclosures, racks, machinery, and moving vehicles create fading and shadowing. Antenna placement, orientation, and enclosure materials matter as much as TX power.
- **Planning steps:** survey the 2.4 GHz spectrum, define Wi-Fi channel plans that leave room for LE, mount gateways with line-of-sight where possible, and add margin (at least 15–20 dB, per the earlier link budget example).
- **Range extension options:** LE Coded PHY, higher TX power, better antennas, additional gateways, or mesh relays.

### Power Consumption and Battery Life

Average current over a cycle of period $T$:

$$I_{avg} = \frac{\sum_k I_k\,t_k}{T}$$

**Example (illustrative assumptions, not measured data)**

A node advertises once per second.

- Charge per advertising event (radio wake-up, sensor read, TX on 3 channels): 20 µC, which averages 20 µA at a 1 s interval.
- Sleep current: 2 µA.
- $I_{avg} \approx 22\ \mu\text{A}$.
- A CR2032 cell of 220 mAh derated to 70% gives 154 mAh = 154,000 µAh.
- $\text{Life} \approx 154000 / 22 \approx 7000\ \text{h} \approx 290\ \text{days}$.

**Levers to extend life:**

- Lengthen advertising and connection intervals.
- Use peripheral latency or Connection Subrating on connections.
- Use LE 2M to shorten airtime.
- Reduce TX power where link margin permits.
- Send data only on change (event-driven notifications).
- Use non-connectable advertising with embedded service data instead of connections.
- Use PAwR for scheduled many-node downlink and uplink.

Actual cell capacity falls with temperature, pulse load, and self-discharge, which matters in industrial environments.

### Industrial Architecture Patterns

```mermaid
flowchart LR
    S1["BLE Sensor Node"] -->|"Advertising / GATT notify"| GW["BLE Gateway"]
    S2["BLE Sensor Node"] -->|"Advertising / GATT notify"| GW
    M1["Mesh Node"] -->|"Mesh messages via Proxy"| GW
    TAB["Maintenance Tablet"] -->|"GATT commissioning, LESC"| S1
    GW -->|"MQTT / OPC UA"| EDGE["Edge Server / Broker"]
    EDGE --> HIST["Historian / Analytics"]
    EDGE --> SCADA["SCADA / MES"]
```

1. **Sensor-to-gateway telemetry:** BLE nodes advertise (or are polled) and gateways forward the data to an MQTT broker or OPC UA server over Ethernet or Wi-Fi. The gateway is the OT/IT boundary and should be hardened and segmented.
2. **Mobile commissioning and maintenance:** a phone or tablet connects over GATT with an authenticated, encrypted link to read diagnostics and set parameters. This is a strength of Bluetooth versus most other industrial radios.
3. **Beacon-based asset tracking and RTLS:** fixed receivers listen to tag advertisements. Accuracy depends on the technique (RSSI, AoA, or Channel Sounding).
4. **Mesh lighting and sensing networks:** relay and friend/low-power nodes with a provisioner and an optional proxy gateway.
5. **Serial cable replacement:** Classic SPP or a GATT UART-style service bridging legacy equipment.

**Gateway data-model example:** a BLE gateway publishes decoded telemetry as JSON:

```json
{
  "gateway": "bleGw01",
  "device": "TEMP01",
  "mac": "AA:BB:CC:DD:EE:FF",
  "rssi": -71,
  "timestamp": "2026-10-01T08:15:30Z",
  "temperature_c": 24.68,
  "battery_pct": 87
}
```

Published to a topic such as `plant1/area2/line3/bleGw01/TEMP01/telemetry`. In an MQTT Sparkplug B deployment, the same data would be encoded as a protobuf payload under Sparkplug's namespace and birth/death conventions.

### Practical Implementation Examples

#### Gateway Client (Python, `bleak`)

```python
import asyncio
from bleak import BleakScanner, BleakClient

TEMP_CHAR = "00002a6e-0000-1000-8000-00805f9b34fb"  # Temperature (ESS)

def on_temp(_, data: bytearray):
    raw = int.from_bytes(data, "little", signed=True)
    print(f"Temperature: {raw / 100:.2f} °C")

async def main():
    dev = await BleakScanner.find_device_by_name("TEMP01", timeout=10.0)
    if dev is None:
        print("Device not found")
        return
    async with BleakClient(dev) as client:
        await client.start_notify(TEMP_CHAR, on_temp)
        await asyncio.sleep(30)          # receive notifications for 30 s
        await client.stop_notify(TEMP_CHAR)

asyncio.run(main())
```

**Output** (illustrative)

```text
Temperature: 24.68 °C
Temperature: 24.70 °C
```

#### Peripheral Firmware (Zephyr RTOS, C)

API names and macros vary across Zephyr releases, so check the documentation for your version.

```c
#include <zephyr/bluetooth/bluetooth.h>
#include <zephyr/bluetooth/gatt.h>
#include <zephyr/bluetooth/uuid.h>

static int16_t temperature = 2468;   /* 0.01 degC units */

static ssize_t read_temp(struct bt_conn *conn, const struct bt_gatt_attr *attr,
                         void *buf, uint16_t len, uint16_t offset)
{
    return bt_gatt_attr_read(conn, attr, buf, len, offset,
                             &temperature, sizeof(temperature));
}

static void ccc_changed(const struct bt_gatt_attr *attr, uint16_t value) { }

BT_GATT_SERVICE_DEFINE(ess_svc,
    BT_GATT_PRIMARY_SERVICE(BT_UUID_ESS),
    BT_GATT_CHARACTERISTIC(BT_UUID_TEMPERATURE,
                           BT_GATT_CHRC_READ | BT_GATT_CHRC_NOTIFY,
                           BT_GATT_PERM_READ_ENCRYPT,   /* require encrypted link */
                           read_temp, NULL, &temperature),
    BT_GATT_CCC(ccc_changed, BT_GATT_PERM_READ | BT_GATT_PERM_WRITE),
);

static const struct bt_data ad[] = {
    BT_DATA_BYTES(BT_DATA_FLAGS, (BT_LE_AD_GENERAL | BT_LE_AD_NO_BREDR)),
    BT_DATA(BT_DATA_NAME_COMPLETE, CONFIG_BT_DEVICE_NAME,
            sizeof(CONFIG_BT_DEVICE_NAME) - 1),
};

int main(void)
{
    bt_enable(NULL);
    bt_le_adv_start(BT_LE_ADV_PARAM(BT_LE_ADV_OPT_CONN,
                                    BT_GAP_ADV_FAST_INT_MIN_1,
                                    BT_GAP_ADV_FAST_INT_MAX_1, NULL),
                    ad, ARRAY_SIZE(ad), NULL, 0);
    for (;;) {
        k_sleep(K_SECONDS(1));
        /* attrs[2] is the characteristic value attribute */
        bt_gatt_notify(NULL, &ess_svc.attrs[2], &temperature, sizeof(temperature));
    }
}
```

Matching `prj.conf`:

```text
CONFIG_BT=y
CONFIG_BT_PERIPHERAL=y
CONFIG_BT_DEVICE_NAME="TEMP01"
```

#### Linux Gateway Debugging (BlueZ)

```text
$ bluetoothctl
[bluetoothctl]# scan on
[bluetoothctl]# connect AA:BB:CC:DD:EE:FF
[bluetoothctl]# menu gatt
[bluetoothctl]# list-attributes
[bluetoothctl]# select-attribute 00002a6e-0000-1000-8000-00805f9b34fb
[bluetoothctl]# read
```

`btmon` captures HCI traffic for protocol-level analysis.

### Qualification, Regulatory, and Hazardous Areas

- **Bluetooth qualification:** products using the Bluetooth mark must go through the SIG's qualification process (a Qualified Design Listing and Declaration ID, handled through SIG membership and the Launch Studio tooling). Using a pre-qualified module can reduce the effort.
- **Radio regulation:** 2.4 GHz ISM rules apply by region, for example FCC Part 15 (US), ETSI EN 300 328 (EU), and ARIB STD-T66 (Japan). TX power, duty cycle, and hopping requirements differ, so modules need regional certification.
- **Hazardous areas (ATEX/IECEx):** any radio device placed in an explosive atmosphere must be certified for the zone, and RF power can be an ignition-source consideration. A Bluetooth chip inside an uncertified enclosure does not make a device suitable. Follow the certified product's conditions of use.
- **Functional safety:** Bluetooth carries no safety integrity level. Layering a safety protocol over it (a black-channel approach) is conceptually possible, but latency, availability, and certification considerations make this uncommon in practice. [Inference]

### Diagnostics and Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Device not discovered | Wrong advertising interval, filtered by scan parameters, 2.4 GHz congestion | Verify advertising enable and PHY, check scan window, test with a phone scanner app |
| Frequent disconnects (supervision timeout) | Interference, weak link, timeout too small for the latency setting | Increase timeout, reduce peripheral latency, improve antenna placement, update channel map |
| Low throughput | Small ATT MTU, default 27-byte data length, 1M PHY, long connection interval | Negotiate MTU and data length, switch to 2M PHY, shorten interval, use write-without-response or notifications |
| Connection parameter request ignored | Central policy (some mobile operating systems restrict accepted ranges) | Check platform guidelines; design for the central's chosen values |
| Generic GATT error (for example Android status 133) | Stale cache, connection race, controller resource limits | Retry with backoff, clear or refresh GATT cache, limit concurrent operations |
| Pairing fails or is repeated | Bond mismatch after one side cleared keys | Remove the bond on both sides, then re-pair |
| Gateway cannot hold many links | Controller limits on concurrent connections | Check controller capability, use broadcast or PAwR, add gateways |

**Tools:** nRF Connect (mobile and desktop), Wireshark with a BLE sniffer (for example nRF Sniffer), commercial protocol analyzers (Ellisys, Frontline), BlueZ `btmon`, HCI logs on Android, and a spectrum analyzer for RF surveys. Encrypted links require capturing the pairing exchange or having the key to decode in a sniffer.

### Limitations and Selection Guidance

**Choose Bluetooth when:**

- Phones or tablets must interact directly with equipment.
- Nodes are battery-powered and send small, infrequent data.
- Range is tens of meters and deployment cost matters.
- You can tolerate best-effort latency.

**Consider alternatives when:**

- Deterministic latency and redundancy are required, which points to WirelessHART, ISA100.11a, TSCH-based 802.15.4, industrial Wi-Fi, or private 5G. [Inference]
- Very long range or very low data rates over kilometers suit LoRaWAN or cellular IoT.
- High-bandwidth streaming suits Wi-Fi.
- Large, dense mesh networks need careful capacity planning, and flooding may not scale for traffic-heavy sensor fields.

**Key Points**

- Bluetooth is two radios (Classic and LE), not one. LE dominates industrial sensing and commissioning, while Classic persists in legacy serial replacement.
- BLE connections are scheduled per connection interval, with reliable but not time-bounded delivery.
- Throughput, range, and latency depend heavily on PHY, MTU, data length, connection parameters, antennas, and stack behavior. Validate on real hardware.
- Use LE Secure Connections with authenticated pairing for anything that can alter configuration, and plan secure DFU from the start.
- Document product features by capability, not by Core version number.

**Conclusion**

Bluetooth and Bluetooth Low Energy give industrial systems a low-cost, low-power, smartphone-native wireless layer for monitoring, configuration, tracking, and building automation. Their limits are the shared 2.4 GHz band, the absence of hard determinism, and the lack of a safety layer. Treat them as a complement to deterministic industrial radios and wired fieldbuses, not as a replacement.

**Related Topics**

- Bluetooth Mesh provisioning, model design, and Directed Forwarding in depth
- LE Secure Connections cryptography and Security Manager internals
- Periodic Advertising with Responses (PAwR) and Electronic Shelf Label architectures
- Channel Sounding implementation, calibration, and security
- Bluetooth firmware update (DFU) mechanisms and secure boot
- BLE-to-OPC UA and BLE-to-MQTT Sparkplug gateway design
- 2.4 GHz coexistence planning with Wi-Fi and IEEE 802.15.4
- WirelessHART and ISA100.11a compared with BLE
- IEC 62443 security requirements for wireless components
- Hazardous-area (ATEX/IECEx) wireless device selection