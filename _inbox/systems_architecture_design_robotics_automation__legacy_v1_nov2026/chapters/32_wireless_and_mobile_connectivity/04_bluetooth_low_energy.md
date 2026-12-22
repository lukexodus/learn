## Bluetooth Low Energy


### Scope and Definitions

**Bluetooth Low Energy (BLE)** is the low-power operating mode of the Bluetooth Core Specification, designed for short bursts of small data from battery-powered devices. In robotics and automation it appears in commissioning and diagnostics links, tool and end-effector sensors, wearable operator tags, asset and proximity beacons, battery telemetry, firmware updates, and low-rate sensor networks. It is not a hard-real-time control bus and not a safety channel.

| Term | Meaning |
| --- | --- |
| **GFSK** | Gaussian Frequency Shift Keying, the modulation used by the uncoded BLE PHYs |
| **PHY** | Physical layer: the modulation, symbol rate, and (optionally) forward error correction in use |
| **ISM band** | Industrial, Scientific, and Medical unlicensed radio band. BLE uses 2.4 GHz (2400–2483.5 MHz) |
| **Central / Peripheral** | The device that initiates and schedules a connection, and the device that accepts it (formerly master and slave) |
| **Broadcaster / Observer** | A device that only transmits advertising packets, and a device that only listens for them (no connection) |
| **GAP** | Generic Access Profile: roles, advertising, discovery, connection establishment, and security procedures |
| **ATT / GATT** | Attribute Protocol (a table of handles and values) and the Generic Attribute Profile (services and characteristics built on ATT) |
| **L2CAP** | Logical Link Control and Adaptation Protocol: multiplexing, segmentation, and flow control above the link layer |
| **SMP** | Security Manager Protocol: pairing, key generation, and key distribution |
| **HCI** | Host Controller Interface: the standard command and event interface between host and controller |
| **MTU** | Maximum Transmission Unit. For ATT, the largest attribute protocol packet (default 23 bytes) |
| **AFH** | Adaptive Frequency Hopping: excluding poor channels from the hop sequence |
| **T_IFS** | Inter Frame Space, fixed at 150 µs between consecutive packets of a connection event |
| **MIC** | Message Integrity Check: a 4-byte authentication tag appended to encrypted link-layer payloads |
| **CCCD** | Client Characteristic Configuration Descriptor, the attribute a client writes to enable notifications or indications |

**Key Points**

- BLE trades throughput for energy. It is built around duty-cycled radios that sleep between short, scheduled exchanges.
- Latency, throughput, and power are all governed by a few link-layer parameters (connection interval, peripheral latency, PHY, data length). Tune them together.
- BLE operates in the crowded 2.4 GHz band. It tolerates interference through frequency hopping but offers no deterministic delivery.
- Safety functions require a certified protocol with its own end-to-end monitoring, never BLE alone.

### Version Evolution

| Core version | Year | Notable additions relevant to automation |
| --- | --- | --- |
| 4.0 | 2010 | LE introduced: 1 Mb/s GFSK, 27-byte data payload, legacy advertising (31 bytes) |
| 4.1 | 2013 | Coexistence improvements, connection parameter request procedure, L2CAP connection-oriented channels |
| 4.2 | 2014 | Data Length Extension (up to 251-byte payload), LE Secure Connections (ECDH), link-layer privacy |
| 5.0 | 2016 | LE 2M PHY, LE Coded PHY (long range), advertising extensions, Channel Selection Algorithm #2 |
| 5.1 | 2019 | Direction finding (AoA/AoD), GATT caching, randomized advertising channel indexing |
| 5.2 | 2020 | Isochronous channels (foundation of LE Audio), Enhanced ATT (EATT), LE Power Control |
| 5.3 | 2021 | Connection subrating, periodic advertising and channel classification enhancements |
| 5.4 | 2023 | Periodic Advertising with Responses (PAwR), Encrypted Advertising Data |
| 6.0 | 2024 | Channel Sounding (secure distance measurement), decision-based advertising filtering, isochronous enhancements |
| 6.x (later) | 2025 onward | Additional enhancements, for example shorter connection intervals and private-address timing changes [Unverified: confirm the release and exact limits in the current Core Specification] |

Features are mostly **optional** in the specification, so a "Bluetooth 5.x" label does not guarantee that a given chip, module, or phone supports the 2M PHY, Coded PHY, extended advertising, or direction finding. Check the product's declared feature set.

### Protocol Stack

BLE splits into a **Controller** (radio and timing-critical link layer) and a **Host** (higher protocols), joined by HCI. The split lets one host run on a Linux computer while the controller lives on a USB dongle, or both run on one microcontroller.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" role="img" aria-labelledby="st1">
<title id="st1">BLE Protocol Stack (svg_diagram)</title>
<rect x="1" y="1" width="758" height="388" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">BLE Protocol Stack (svg_diagram)</text>
<rect x="60" y="45" width="60" height="190" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="90" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111" transform="rotate(-90 90 145)">Host</text>
<rect x="200" y="45" width="440" height="40" rx="5" fill="#eaf7ea" stroke="#2f855a" />
<text x="420" y="70" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Application and profiles / services</text>
<rect x="200" y="95" width="215" height="40" rx="5" fill="#eaf7ea" stroke="#2f855a" />
<text x="307" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">GAP (roles, advertising, discovery)</text>
<rect x="425" y="95" width="215" height="40" rx="5" fill="#eaf7ea" stroke="#2f855a" />
<text x="532" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">GATT (services, characteristics)</text>
<rect x="200" y="145" width="215" height="40" rx="5" fill="#eaf7ea" stroke="#2f855a" />
<text x="307" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">SMP (pairing, keys)</text>
<rect x="425" y="145" width="215" height="40" rx="5" fill="#eaf7ea" stroke="#2f855a" />
<text x="532" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ATT (handles, values)</text>
<rect x="200" y="195" width="440" height="40" rx="5" fill="#eaf7ea" stroke="#2f855a" />
<text x="420" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">L2CAP (channels, segmentation, credit flow control)</text>
<line x1="150" y1="250" x2="690" y2="250" stroke="#555555" stroke-dasharray="6 4" stroke-width="2" />
<text x="420" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444444">HCI: commands, events, ACL data (UART, USB, SPI, or in-process)</text>
<rect x="60" y="280" width="60" height="95" rx="6" fill="#fdf1e3" stroke="#c05621" />
<text x="90" y="328" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111" transform="rotate(-90 90 328)">Controller</text>
<rect x="200" y="280" width="440" height="40" rx="5" fill="#fff5c2" stroke="#b7791f" />
<text x="420" y="305" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Link Layer (advertising, scanning, connections, encryption, timing)</text>
<rect x="200" y="330" width="440" height="40" rx="5" fill="#fff5c2" stroke="#b7791f" />
<text x="420" y="355" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">PHY: LE 1M, LE 2M, LE Coded (2.4 GHz, 40 channels)</text>
</svg>

**Key Points**

- Timing-critical behavior (anchor points, T_IFS, retransmission, encryption) lives in the controller. The host sees a reliable, ordered byte pipe per connection.
- Application data typically flows GATT → ATT → L2CAP → HCI → link layer. Each layer adds header bytes, which matters for small payloads.

### Physical Layer and Spectrum

BLE uses **40 channels** of 2 MHz spacing, with RF channel $k$ at

$$f_k = 2402 + 2k\ \text{MHz}, \qquad k = 0,\dots,39$$

Three of them are **advertising channels**, placed to sit in the gaps between the most commonly used Wi-Fi channels (1, 6, 11 at 2412, 2437, 2462 MHz). The other 37 are **data channels**.

| Channel type | Indices | RF centers |
| --- | --- | --- |
| Advertising | 37, 38, 39 | 2402, 2426, 2480 MHz |
| Data | 0–10 | 2404–2424 MHz |
| Data | 11–36 | 2428–2478 MHz |

#### PHY Options

| PHY | Symbol rate | Coding | Raw bit rate | Typical use |
| --- | --- | --- | --- | --- |
| **LE 1M** | 1 Msym/s | None | 1 Mb/s | Default, mandatory, best compatibility |
| **LE 2M** (5.0) | 2 Msym/s | None | 2 Mb/s | Throughput, shorter airtime, lower energy per byte |
| **LE Coded S=2** (5.0) | 1 Msym/s | Convolutional FEC rate 1/2 | 500 kb/s | Modest range gain |
| **LE Coded S=8** (5.0) | 1 Msym/s | FEC rate 1/2 plus 4× pattern mapping | 125 kb/s | Maximum range and robustness |

Coded PHYs trade rate for sensitivity. Typical silicon shows sensitivity near -95 to -97 dBm on 1M and near -103 dBm on S=8, roughly 6 to 8 dB better, with marketing claims up to 12 dB [Unverified: implementation dependent, check the datasheet]. A longer airtime per packet raises collision probability and energy per byte.

The specification allows transmit power up to +20 dBm, and many embedded chips offer 0 to +8 dBm. Higher power adds range only if the receiver link is balanced, since the peer's own transmit power and antenna set the return path.

#### Adaptive Frequency Hopping

In a connection, each connection event uses one data channel selected by a hop algorithm. **Channel Selection Algorithm #1** is:

$$\text{unmapped}_{n+1} = (\text{unmapped}_n + \text{hop}) \bmod 37, \qquad \text{hop} \in [5, 16]$$

If the result is a channel marked unused in the channel map, it is remapped to a used one. **Algorithm #2** (5.0) is pseudo-random, derived from the access address and event counter, which hides the hop pattern better and spreads interference more evenly.

The Central maintains a **channel map** and can exclude channels that suffer persistent interference (for example, those overlapping a busy Wi-Fi channel). At least two data channels must remain in use.

### Link Layer Fundamentals

#### Packet Structure (Uncoded PHYs)

| Field | Size | Purpose |
| --- | --- | --- |
| Preamble | 1 byte (1M), 2 bytes (2M) | Receiver synchronization |
| Access Address | 4 bytes | Identifies the connection (advertising uses the fixed value 0x8E89BED6) |
| PDU header | 2 bytes | Type, length, flow bits (SN, NESN, MD) |
| PDU payload | 0–255 bytes in the length field | Up to 251 bytes of data, plus 4 bytes of MIC when encrypted |
| CRC | 3 bytes | 24-bit error detection |

The airtime of an uncoded packet is

$$T_{\text{pkt}} = \frac{8\,\left(N_{\text{pre}} + 4 + 2 + L + N_{\text{MIC}} + 3\right)}{R_{\text{PHY}}}$$

where $N_{\text{pre}}$ is the preamble length, $L$ the payload length, and $R_{\text{PHY}}$ the PHY rate.

**Example**

A 27-byte encrypted payload on LE 1M: $T = 8(1+4+2+27+4+3)/10^{6} = 328\ \mu s$. An empty acknowledgment PDU (no payload, no MIC): $8(1+4+2+3)/10^{6} = 80\ \mu s$.

#### Link-Layer States

```mermaid
stateDiagram-v2
    [*] --> Standby
    Standby --> Advertising: start advertising
    Standby --> Scanning: start scanning
    Standby --> Initiating: create connection
    Advertising --> Standby: stop advertising
    Scanning --> Standby: stop scanning
    Advertising --> Connection_Peripheral: connect request accepted
    Initiating --> Connection_Central: connect request sent
    Connection_Peripheral --> Standby: disconnect or supervision timeout
    Connection_Central --> Standby: disconnect or supervision timeout
    Scanning --> Synchronization: sync to periodic advertising
    Synchronization --> Standby: terminate sync
```

A controller can usually combine several states at once, for example advertising while holding connections. The number of simultaneous roles is implementation-limited.

#### Acknowledgment and Retransmission

Each data PDU carries a sequence number (SN) and next-expected sequence number (NESN). A packet is acknowledged by the peer's next packet. A missing or corrupt packet is retransmitted in the same or the next connection event. Delivery is therefore reliable and in order at the link layer, but with no latency bound: an interference burst simply delays packets until the supervision timeout expires.

### Advertising and Discovery

Advertising is how devices announce presence, carry small payloads without a connection, and accept connection requests.

#### Advertising Types

| Type | Connectable | Scannable | Payload | Notes |
| --- | --- | --- | --- | --- |
| Legacy ADV_IND | Yes | Yes | 31 bytes (+31 scan response) | Default connectable advertising |
| Legacy ADV_NONCONN_IND | No | No | 31 bytes | Beacons, broadcast sensors |
| Legacy ADV_SCAN_IND | No | Yes | 31 bytes (+31 scan response) | Extra data on request |
| Legacy ADV_DIRECT_IND | Yes | No | Target address only | Fast reconnection to a known peer |
| **Extended advertising** (5.0) | Optional | Optional | Up to 255 bytes per PDU, chained to about 1650 bytes | Header on channels 37–39, data on secondary channels, enables 2M and Coded PHY advertising |
| **Periodic advertising** (5.0) | No | No | Same, on a fixed schedule | Receivers synchronize to a timetable and avoid scanning |
| **PAwR** (5.4) | No | No | Same, with response slots | Bidirectional one-to-many on a schedule |

The advertising interval is a multiple of 0.625 ms between 20 ms and 10.24 s. A random delay of 0 to 10 ms is added to each event to avoid persistent collisions between two devices that happen to be synchronized.

Each advertising event transmits on channels 37, 38, and 39 in sequence. A scanner listens on **one channel at a time** during its scan window, so it needs the advertiser's packet on the channel it currently listens to.

#### Advertising Data Format

Payload bytes are a sequence of **AD structures**: a length byte, a type byte, and data.

**Example**

```text
02 01 06                         Flags: LE General Discoverable, BR/EDR not supported
09 09 52 4F 42 4F 54 2D 30 31    Complete Local Name: "ROBOT-01"
03 03 0F 18                      Complete list of 16-bit service UUIDs: 0x180F (Battery)
```

That is 17 of the 31 available bytes. Custom data usually goes in a **Manufacturer Specific Data** structure (type 0xFF) that begins with a 16-bit company identifier assigned by the Bluetooth SIG.

#### Discovery Latency

A scanner is defined by a scan interval $T_s$ and scan window $T_w$, with duty cycle $T_w/T_s$. A rough estimate of the probability that one advertising event lands in a listening window on the right channel is proportional to $T_w/T_s$, so expected discovery time scales as the advertising interval divided by that probability [Inference: simplified model, real discovery depends on phase alignment and channel sequence]. For continuous scanning ($T_w = T_s$) discovery typically takes a few advertising intervals.

For broadcast sensors, redundancy replaces acknowledgment. If each advertising event is received with independent probability $q$, the probability of receiving at least one of $n$ events is

$$P = 1 - (1-q)^{n}$$

#### Collision Estimate for Many Broadcasters

With $N$ nodes advertising on the same channel, packet airtime $t$, and advertising interval $T_a$, a given packet collides with another node's packet with probability approximately

$$P_c \approx 1 - e^{-2(N-1)\,t/T_a}$$

**Example**

$N = 200$ sensors, 31-byte legacy advertising packets ($t = 8(1+4+2+6+31+3)\ \mu s = 376\ \mu s$), and $T_a = 1$ s: exponent $= 2 \times 199 \times 0.000376 = 0.150$, so $P_c \approx 0.14$. About 14 percent of individual packets collide, yet most readings still arrive because each event offers three channels and a node repeats every second [Inference: idealized independent-start model].

### Connections

#### Establishing a Connection

```mermaid
sequenceDiagram
    participant C as Central (gateway or robot)
    participant P as Peripheral (sensor or tool)
    P->>C: Connectable advertising on channels 37, 38, 39
    C->>P: CONNECT_IND (access address, interval, latency, timeout, channel map)
    Note over C,P: Connection events begin at the anchor points
    C->>P: Feature exchange, version exchange
    C->>P: ATT MTU exchange request
    P-->>C: ATT MTU exchange response
    C->>P: Data length update (up to 251 bytes)
    C->>P: PHY update request (LE 2M)
    C->>P: Pairing and encryption start (if the service requires security)
    C->>P: GATT service discovery
    P-->>C: Services, characteristics, descriptors
    C->>P: Write CCCD (enable notifications)
    P-->>C: Notifications at the sensor rate
```

The exact order and which procedures run (MTU, data length, PHY) depend on both stacks. Many peripherals start these procedures and some centrals do not respond to all of them.

#### Connection Parameters

| Parameter | Range | Unit | Effect |
| --- | --- | --- | --- |
| **Connection interval** $T_{ci}$ | 7.5 ms – 4.0 s | 1.25 ms steps | Time between anchor points. Sets latency and baseline power |
| **Peripheral latency** $L$ | 0 – 499 | events | Number of events the peripheral may skip when it has nothing to send |
| **Supervision timeout** $T_{sup}$ | 100 ms – 32 s | 10 ms steps | Time without a valid packet before the link is declared lost |

The three parameters are linked by the rule

$$T_{sup} > (1 + L)\cdot T_{ci}\cdot 2$$

**Example**

$T_{ci} = 50$ ms and $L = 4$: $T_{sup} > 5 \times 50 \times 2 = 500$ ms, so choose 1 s or more to tolerate occasional interference without dropping the link.

Mobile operating systems and some stacks impose their own limits and may accept only a range of parameters [Unverified: platform-specific, test on target devices]. The Peripheral requests parameters, but the **Central decides**.

#### Connection Event Timing

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 240" role="img" aria-labelledby="ce1">
<title id="ce1">Connection Events and Intervals (svg_diagram)</title>
<rect x="1" y="1" width="818" height="238" fill="#ffffff" stroke="#999999" />
<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Connection Events and Intervals (svg_diagram)</text>
<line x1="30" y1="150" x2="790" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#ar2)" />
<text x="790" y="170" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">time</text>
<line x1="60" y1="70" x2="60" y2="150" stroke="#555555" stroke-dasharray="4 3" />
<line x1="460" y1="70" x2="460" y2="150" stroke="#555555" stroke-dasharray="4 3" />
<text x="60" y="64" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">anchor point n</text>
<text x="460" y="64" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">anchor point n+1</text>
<rect x="60" y="100" width="90" height="40" fill="#c9dcf3" stroke="#2b6cb0" />
<text x="105" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Central TX</text>
<rect x="175" y="100" width="55" height="40" fill="#f7d9a8" stroke="#c05621" />
<text x="202" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Periph.</text>
<text x="162" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">150 us</text>
<rect x="460" y="100" width="90" height="40" fill="#c9dcf3" stroke="#2b6cb0" />
<text x="505" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Central TX</text>
<rect x="575" y="100" width="55" height="40" fill="#f7d9a8" stroke="#c05621" />
<text x="602" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Periph.</text>
<text x="562" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">150 us</text>
<line x1="60" y1="190" x2="460" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#ar2)" />
<line x1="460" y1="190" x2="60" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#ar2)" />
<text x="260" y="212" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">connection interval (7.5 ms to 4 s)</text>
<text x="340" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444444">radios sleep</text>
<text x="700" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444444">...</text>
</svg>

The Peripheral opens a receive window around each anchor point. Because both clocks drift, the window must widen with the time since the last successful anchor:

$$w_{\text{widen}} = \frac{SCA_C + SCA_P}{10^{6}}\cdot t_{\text{since anchor}} + 16\ \mu s$$

where $SCA$ is the sleep clock accuracy in ppm.

**Example**

Two devices with ±250 ppm clocks (500 ppm total) and $t_{\text{since anchor}} = 1$ s yield $w \approx 500 + 16 = 516\ \mu s$ of extra listening per event. A 32.768 kHz crystal at ±20 ppm cuts this by an order of magnitude, which is why precise low-frequency crystals pay back in long-interval, low-power designs. Skipped events through peripheral latency also grow the window.

**Key Points**

- A lost anchor point is recoverable. The peripheral listens again at the next anchor with a wider window.
- Peripheral latency saves power but only for traffic from the Peripheral. Commands from the Central may wait up to $(1+L)\,T_{ci}$.

### Throughput and Latency

#### Per-Connection-Event Exchange

Each data packet is followed by a response after $T_{IFS} = 150\ \mu s$. When the Peripheral has nothing to send it replies with an empty PDU. The time for one packet-and-acknowledgment pair is

$$T_{\text{exch}} = T_{\text{data}} + T_{IFS} + T_{\text{ack}} + T_{IFS}$$

and the application payload per exchange for an ATT notification is $L_{LL} - 7$ bytes (4 bytes L2CAP header plus 3 bytes ATT header). The ideal application throughput is

$$\text{Thr}_{\text{app}} = \frac{8\,(L_{LL} - 7)}{T_{\text{exch}}}$$

| Configuration (encrypted, one direction) | $L_{LL}$ | $T_{\text{exch}}$ | App bytes | Ideal throughput |
| --- | --- | --- | --- | --- |
| LE 1M, no data length extension | 27 | 708 µs | 20 | about 226 kb/s |
| LE 1M, data length 251 | 251 | 2500 µs | 244 | about 781 kb/s |
| LE 2M, data length 251 | 251 | 1408 µs | 244 | about 1.39 Mb/s |
| LE Coded S=2, data length 251 | 251 | about 5300 µs | 244 | about 0.37 Mb/s |
| LE Coded S=8, data length 251 | 251 | 18060 µs | 244 | about 108 kb/s |

The 251-byte S=8 packet reaches the specification's maximum packet time of 17.04 ms. These are **ideal ceilings** assuming back-to-back exchanges, no retransmissions, and a connection event long enough to hold the whole burst. Real links often deliver roughly half to most of this, limited by the controller's packets-per-event capacity, host buffers, and the phone or computer on the other end [Inference].

#### Overhead of Small Payloads

A notification carrying 12 bytes of sensor data still pays for the link-layer preamble, access address, header, MIC, CRC, L2CAP and ATT headers, and two interframe spaces. Overhead per notification is about 21 bytes plus 380 µs of fixed spacing and acknowledgment time on LE 1M. **Packing several samples per notification** (for example 5 IMU samples of 12 bytes at 20 notifications per second instead of 100 notifications per second) cuts airtime and wake-ups by a large factor at the cost of added buffering delay.

#### Latency

For a Peripheral-to-Central message, the delay is

$$L_{\text{msg}} \approx t_{\text{wait}} + T_{\text{exch}} + t_{\text{host}}$$

where $t_{\text{wait}}$ is the time until the next anchor point, uniformly distributed over $[0, T_{ci}]$ when data arrives at a random moment. Mean waiting time is then about $T_{ci}/2$. A 30 ms connection interval gives about 15 ms of average added delay and 30 ms worst case before retransmissions, and an interference burst can add several intervals. Host stack processing, operating system scheduling, and mobile-OS batching add more.

**Key Points**

- Latency is bounded below by the connection interval. If the control loop needs a few milliseconds, BLE is the wrong layer.
- Report latency as a distribution (p50, p99, p99.9) and measure on the real devices.

### Power Consumption

BLE devices spend most of their life asleep. Average current is the event charge divided by the period, plus sleep current:

$$I_{\text{avg}} = \frac{Q_{\text{event}}}{T} + I_{\text{sleep}}$$

with $Q_{\text{event}}$ covering wake-up, radio ramp, transmit and receive time, and processing. Battery life is $t = C\cdot\eta/I_{\text{avg}}$ with a derating factor $\eta$ for pulse current, temperature, and self-discharge.

**Example**

```python
def avg_current_ua(q_event_uc, interval_s, sleep_ua):
    return q_event_uc / interval_s + sleep_ua

def battery_life_days(capacity_mah, i_avg_ua, derate=0.7):
    return capacity_mah * 1000 * derate / i_avg_ua / 24

# Illustrative inputs: 12 uC per event, 2 uA sleep, 220 mAh cell
for interval in (0.1, 0.5, 1.0, 4.0):
    i = avg_current_ua(q_event_uc=12.0, interval_s=interval, sleep_ua=2.0)
    life = battery_life_days(220, i)
    print(f"{interval*1000:6.0f} ms  I_avg = {i:6.1f} uA  life = {life:7.0f} days")
```

**Output**

```text
   100 ms  I_avg =  122.0 uA  life =      53 days
   500 ms  I_avg =   26.0 uA  life =     247 days
  1000 ms  I_avg =   14.0 uA  life =     458 days
  4000 ms  I_avg =    5.0 uA  life =    1283 days
```

The charge per event, sleep current, and derating are illustrative placeholders. Measure the real device with a power profiler. Coin cells have high internal resistance, and radio transmit pulses can sag the supply voltage, so a small cell may not support a given peak current [Inference].

Power levers, from most to least effective:

1. **Longer intervals and peripheral latency** reduce the number of wake-ups.
2. **Fewer, larger notifications** (packing) amortize the fixed per-event cost.
3. **LE 2M PHY** halves airtime per byte for the same data.
4. **Lower transmit power**, as far as the link margin allows. LE Power Control (5.2) adapts power per link.
5. **Accurate low-frequency clock** to shrink the receive window.
6. **Non-connectable advertising** for pure broadcast, which avoids connection overhead entirely.

### Range and Link Budget

The maximum tolerable path loss is

$$PL_{\max} = P_{tx} + G_{tx} + G_{rx} - S_{rx} - M$$

with sensitivity $S_{rx}$ and fade margin $M$. At 2.44 GHz, free-space loss at 1 m is about 40.2 dB, and a log-distance model gives

$$PL(d) = 40.2 + 10\,n\,\log_{10}(d)\ \text{dB}$$

with path-loss exponent $n$ near 2 in free space and often 2.5 to 4 in cluttered industrial interiors [Inference: calibrate with measurements].

**Example**

0 dBm transmit power, 0 dBi antennas, 15 dB fade margin, $n = 3$:

- LE 1M with $S_{rx} = -95$ dBm gives $PL_{\max} = 80$ dB and $d = 10^{(80-40.2)/30} \approx 21$ m.
- LE Coded S=8 with $S_{rx} = -103$ dBm gives $PL_{\max} = 88$ dB and $d \approx 39$ m.

Real range depends heavily on antenna placement, metal enclosures, orientation (a tag worn on the body loses 10 dB or more), and interference. Robot chassis and metal racking often dominate.

### GATT and Data Modeling

#### Attribute Model

ATT exposes a flat table of **attributes**, each with a 16-bit handle, a UUID type, a value, and permissions. GATT organizes attributes into a hierarchy:

- A **service** groups related functionality.
- A **characteristic** holds one value with a declaration, value attribute, and optional descriptors.
- A **descriptor** adds metadata, most importantly the **CCCD** (UUID 0x2902) that enables notifications or indications.

#### Characteristic Properties and Operations

| Operation | Direction | Acknowledged | Typical use |
| --- | --- | --- | --- |
| Read | Client → Server | Response | Static or on-demand values |
| Write (with response) | Client → Server | Yes | Configuration, commands needing confirmation |
| Write Without Response | Client → Server | No (link-layer ack only) | High-rate commands, firmware chunks |
| Notify | Server → Client | No (link-layer ack only) | Streaming telemetry |
| Indicate | Server → Client | Yes (ATT confirmation) | Important state changes |

The default ATT MTU is 23 bytes, giving a 20-byte notification payload. A larger MTU is negotiated up to 517 (maximum attribute value 512 bytes). Pair it with the data length extension, otherwise the controller fragments each ATT packet into several link-layer packets. **Enhanced ATT** (5.2) allows several concurrent ATT bearers so that a slow operation does not block others.

UUIDs are 16-bit for Bluetooth SIG assigned numbers and 128-bit for custom services. A 16-bit UUID $u$ expands to `0000uuuu-0000-1000-8000-00805f9b34fb`.

**GATT caching:** a client may cache a server's database. Servers expose a **Database Hash** (5.1) so clients can tell cheaply whether the table changed after a firmware update.

#### Example Service Design for a Robot Tool

| Service | Characteristic | UUID (illustrative) | Properties | Format |
| --- | --- | --- | --- | --- |
| Battery Service (0x180F) | Battery Level | 0x2A19 | Read, Notify | uint8 percent |
| Device Information (0x180A) | Firmware Revision, Serial Number | 0x2A26, 0x2A25 | Read | UTF-8 string |
| Tool Service (custom 128-bit) | State | custom | Read, Notify | uint8 enum plus uint16 error code |
| Tool Service | Command | custom | Write Without Response | struct: opcode, sequence, arguments |
| Tool Service | Sensor Stream | custom | Notify | packed samples with timestamp and sequence number |
| Tool Service | Config | custom | Read, Write | versioned struct |

Design guidelines:

- Prefer **standard services** where they fit, since generic tools and gateways understand them.
- Add a **sequence number and timestamp** to streamed data so the receiver can detect gaps and reorder after a reconnect.
- Version every custom structure and define byte order explicitly (little-endian is common).
- Keep commands **idempotent** and authenticated at the application layer. Link-layer encryption does not stop a legitimate but stale peer from replaying a command.

### Security and Privacy

#### Pairing and Encryption

Pairing exchanges capabilities, authenticates the peers to the degree the association model permits, and generates keys. **Bonding** stores the keys for later reconnection without repeating pairing.

| Pairing method | Authentication | Notes |
| --- | --- | --- |
| **Just Works** | None. Protects against passive eavesdropping only | No protection against an active man-in-the-middle |
| **Passkey Entry** | Authenticated. A 6-digit value typed on one or both sides | Needs a display or keypad |
| **Numeric Comparison** | Authenticated. Both sides show a 6-digit value | Only with Secure Connections and displays on both |
| **Out of Band (OOB)** | Authenticated through a separate channel (NFC, QR code, wire) | Strong, suited to factory provisioning |

- **LE Secure Connections** (4.2) uses Elliptic Curve Diffie-Hellman on P-256. It is far stronger than **LE Legacy Pairing**, whose short-term key can be recovered by a passive eavesdropper who captures the pairing exchange. Require Secure Connections for new designs.
- Link encryption uses AES-CCM with a 128-bit key and a 4-byte MIC.
- The negotiated key size can be as low as 7 bytes in the specification. Configure the stack to require 16 bytes.

LE security levels (Mode 1) are:

| Level | Meaning |
| --- | --- |
| 1 | No security |
| 2 | Unauthenticated pairing with encryption |
| 3 | Authenticated pairing with encryption |
| 4 | Authenticated LE Secure Connections pairing with encryption and a 128-bit key |

#### Privacy

A static device address allows long-term tracking. **Resolvable Private Addresses (RPA)** change periodically (default every 15 minutes) and can be resolved only by peers holding the device's **Identity Resolving Key (IRK)** from bonding. Protect the whole device identity: names, manufacturer data, and service UUIDs in advertising are readable by anyone.

**Encrypted Advertising Data** (5.4) lets bonded peers read protected advertising content.

#### Threats and Mitigations

| Threat | Mitigation |
| --- | --- |
| Passive eavesdropping | Secure Connections, encryption required for all sensitive characteristics |
| Man-in-the-middle during pairing | Authenticated pairing (passkey, numeric comparison, or OOB), not Just Works, for devices that actuate |
| Relay or replay of proximity unlock and commands | Application-layer challenge-response with nonces, short validity, and sequence numbers. Distance bounding with Channel Sounding where supported |
| Device tracking | Private addresses, minimal advertising content |
| Rogue peripheral or central | Allow-list (filter accept list) of bonded peers, certificate or key-based application authentication |
| Firmware tampering | Signed firmware images, secure boot, authenticated DFU |
| Jamming and denial of service | Not preventable at the BLE layer. Use fallback behavior (safe stop, wired link) |

**Safety note:** BLE security protects confidentiality and authenticity, not timely delivery. A wireless emergency stop or other safety function must use a certified safety protocol with a black-channel design and its own monitored timeout, independent of the Bluetooth link.

### Positioning, Direction Finding, and Ranging

#### RSSI Ranging

Received signal strength indicator (RSSI) is available on every BLE link. Distance is estimated with the log-distance model

$$d = 10^{\frac{P_{1m} - \text{RSSI}}{10\,n}}$$

**Example**

$P_{1m} = -59$ dBm, $n = 2.5$, RSSI $= -75$ dBm: $d = 10^{16/25} \approx 4.4$ m. A ±4 dB error (common from multipath, body shadowing, and antenna orientation) moves the estimate across about 3.0 to 6.3 m. RSSI is adequate for coarse zones (near, far) and unreliable for centimeter positioning.

#### Direction Finding (5.1)

A transmitter appends a **Constant Tone Extension (CTE)** of 16 to 160 µs. A receiver with an antenna array switches antennas during the tone and records IQ samples. For two antennas separated by $d_a$, the phase difference is

$$\Delta\phi = \frac{2\pi d_a\cos\theta}{\lambda} \quad\Rightarrow\quad \theta = \arccos\!\left(\frac{\lambda\,\Delta\phi}{2\pi d_a}\right)$$

At 2.44 GHz $\lambda \approx 12.3$ cm, so spacing must stay at or below $\lambda/2 \approx 6.1$ cm to avoid angle ambiguity. **Angle of Arrival (AoA)** puts the array in the fixed locator and a single antenna in the tag. **Angle of Departure (AoD)** puts the array in the tag. Several locators triangulate position. Accuracy is typically sub-meter in clean conditions and degrades in reflective environments [Unverified: depends on array design, calibration, and multipath].

#### Channel Sounding (6.0)

Channel Sounding combines **phase-based ranging** across many channels with **round-trip time** measurements, and the specification builds in security against distance-spoofing attacks. It is aimed at secure proximity and ranging use cases [Unverified: achievable accuracy, supported silicon, and tooling vary widely and are still maturing].

### Topologies

| Topology | Mechanism | Strength | Limitation |
| --- | --- | --- | --- |
| **Broadcast (one-to-many)** | Non-connectable advertising, observers | No connection, scalable listeners, tiny power | Unacknowledged, small payloads, no security by default |
| **Point-to-point connection** | GATT over a connection | Reliable, secure, bidirectional | One link per device, limited connection count |
| **Star (hub with many connections)** | One Central, many Peripherals | Simple, matches gateway designs | Central's radio time and memory limit the count |
| **Periodic advertising with responses** | PAwR (5.4) | Scheduled one-to-many with replies, very low power for thousands of nodes | New, limited silicon and stack support [Unverified] |
| **Bluetooth Mesh** | Managed flooding over advertising | Many-to-many, large area, self-healing | Low throughput, higher latency, no route optimization |
| **Isochronous (LE Audio)** | CIS and BIS streams | Time-bounded audio and data | Mostly audio-oriented ecosystem |

#### Bluetooth Mesh in Brief

Mesh is a separate specification built on BLE advertising. Messages are relayed by nodes with a time-to-live (TTL) counter, so there is no routing table, only **managed flooding**. Nodes expose **models** (for example, on/off or sensor) with publish and subscribe addresses, and keys are layered into a network key, application keys, and per-device keys. An unsegmented message carries only about 11 bytes of access payload, and larger messages are segmented and slower. Mesh suits building lighting, sensor fields, and asset networks, and it does not suit streaming or low-latency control.

#### Number of Simultaneous Connections

A Central must schedule every connection within its interval. As a rough bound

$$N_{\max} \approx \frac{\rho\,T_{ci}}{t_{\text{slot}}}$$

where $\rho$ is the usable fraction of radio time and $t_{\text{slot}}$ the per-connection event length including margin.

**Example**

$T_{ci} = 50$ ms, $t_{\text{slot}} = 1.5$ ms, $\rho = 0.7$: $N_{\max} \approx 23$. In practice controller firmware and memory impose caps (often between 7 and 20 connections for common adapters and microcontrollers) [Unverified: check the specific controller], and scanning and advertising also need airtime.

### Robotics and Automation Integration

#### Suitable and Unsuitable Roles

| Suitable | Not suitable |
| --- | --- |
| Commissioning and diagnostics from a handheld or laptop | Hard-real-time motion control |
| Tool, gripper, and end-effector sensors with relaxed latency | Safety functions (emergency stop, safe torque off) |
| Battery and health telemetry | High-rate video or point clouds |
| Operator proximity and asset tags | Deterministic multi-robot coordination |
| Firmware updates of peripherals | Large-area coverage with mobility at high speed |
| Low-rate environmental and condition sensors | Very dense, high-throughput sensor swarms |

#### Parameter Starting Points

| Use case | Mode | Interval or period | Notes |
| --- | --- | --- | --- |
| Commissioning app | Connection | 15–30 ms | Fast, short-lived, enable 2M PHY and data length extension |
| Tool sensor stream | Connection, notifications | 20–50 ms | Pack samples, encrypted, LE 2M, small peripheral latency |
| Battery telemetry | Connection or broadcast | 1–4 s | Peripheral latency to save power |
| Asset and beacon tags | Non-connectable advertising | 1–2 s | Rotating private address if tracking is a concern |
| Long-range outdoor or metal-rich sites | Coded PHY S=8 | Relaxed | Low rate only, check device support |
| Firmware update | Connection | 7.5–15 ms, 2M, large MTU | Use write-without-response with application flow control |

These are starting points. Tune with measurements on the real robot and radio environment.

#### Firmware Update Time

Over-the-air updates are limited by throughput and flash write speed. For a 512 KB image ($4.19\times10^{6}$ bits) and an application throughput of 700 kb/s, the transfer takes about 6 s at the ideal rate. Real updates often take several times longer once flash page erase, acknowledgments, signature verification, and reconnects are included, so plan for minutes and design resumable transfers [Inference].

#### Gateway Pattern for ROS 2

ROS 2 is a robotics middleware framework that publishes and subscribes typed messages between nodes. A BLE-to-ROS 2 gateway runs a BLE Central on a computer (using a library such as Bleak), subscribes to notifications, and republishes them as ROS 2 topics. The sketch below omits scanning, bonding, and production error handling.

**Example**

```python
import asyncio
import threading

import rclpy
from rclpy.node import Node
from sensor_msgs.msg import BatteryState
from bleak import BleakClient

BATT_LEVEL = "00002a19-0000-1000-8000-00805f9b34fb"  # Battery Level characteristic


class BleGateway(Node):
    def __init__(self, address: str):
        super().__init__("ble_gateway")
        self.address = address
        self.pub = self.create_publisher(BatteryState, "tool/battery", 10)

    def on_battery(self, _char, data: bytearray):
        msg = BatteryState()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.percentage = data[0] / 100.0
        self.pub.publish(msg)

    async def run_ble(self):
        backoff = 1.0
        while rclpy.ok():
            try:
                async with BleakClient(self.address) as client:
                    await client.start_notify(BATT_LEVEL, self.on_battery)
                    backoff = 1.0
                    while client.is_connected and rclpy.ok():
                        await asyncio.sleep(0.5)
            except Exception as exc:
                self.get_logger().warning(f"BLE link error: {exc}; retry in {backoff:.0f}s")
                await asyncio.sleep(backoff)
                backoff = min(backoff * 2, 30.0)  # exponential backoff, capped


def main():
    rclpy.init()
    node = BleGateway("AA:BB:CC:DD:EE:FF")
    threading.Thread(target=lambda: asyncio.run(node.run_ble()), daemon=True).start()
    rclpy.spin(node)


if __name__ == "__main__":
    main()
```

Library APIs and callback signatures change between versions [Unverified: check the Bleak documentation for the installed version]. Publishing from a thread other than the ROS executor thread is common but should be validated in your distribution.

#### Peripheral-Side Skeleton (Zephyr)

```c
#include <zephyr/kernel.h>
#include <zephyr/bluetooth/bluetooth.h>
#include <zephyr/bluetooth/gap.h>

static const struct bt_data ad[] = {
    BT_DATA_BYTES(BT_DATA_FLAGS, (BT_LE_AD_GENERAL | BT_LE_AD_NO_BREDR)),
    BT_DATA_BYTES(BT_DATA_UUID16_ALL, BT_UUID_16_ENCODE(BT_UUID_BAS_VAL)),
};

int main(void)
{
    int err = bt_enable(NULL);
    if (err) {
        return err;
    }
    /* Connectable advertising with the device name in the scan response */
    err = bt_le_adv_start(BT_LE_ADV_CONN_NAME, ad, ARRAY_SIZE(ad), NULL, 0);
    return err;
}
```

Macro names and header paths vary by Zephyr version [Unverified: consult the version in use]. The Kconfig options for the number of connections, buffer sizes, and the 2M PHY must also be set (`CONFIG_BT_PERIPHERAL`, `CONFIG_BT_MAX_CONN`, and related options).

#### Linux Inspection Commands

```bash
# Interactive control (BlueZ)
bluetoothctl
#   scan on
#   connect AA:BB:CC:DD:EE:FF
#   menu gatt
#   list-attributes
#   select-attribute <characteristic-path>
#   notify on

# Capture all HCI traffic for analysis (also loadable in Wireshark)
sudo btmon -w capture.btsnoop

# Adapter state and supported features
btmgmt info
```

### Coexistence and Reliability

2.4 GHz is shared with Wi-Fi, Zigbee and Thread, microwave ovens, wireless peripherals, and other BLE devices. Practical measures:

- **AFH and channel maps:** let the Central mark channels with sustained errors as unused. Verify that your stack updates the map.
- **Plan Wi-Fi first:** move Wi-Fi traffic to 5 GHz or 6 GHz, and keep 2.4 GHz Wi-Fi on channels 1, 6, and 11 with limited power.
- **Co-located radios:** a device with Wi-Fi and BLE sharing one antenna uses time arbitration (a packet traffic arbitration scheme), which can delay BLE under heavy Wi-Fi load.
- **Antenna and placement:** keep antennas clear of metal, motors, and cable bundles. Verify the radiation pattern in the final enclosure.
- **Application-level resilience:** assume transient loss. Use sequence numbers, timeouts, stale-data rejection, and reconnection with backoff and jitter.
- **Watchdog sizing:** the command watchdog should exceed the measured tail of interruption:

$$T_{\text{watchdog}} \ge T_{\text{gap},\,p99.9} + T_{\text{margin}}$$

**Key Points**

- The BLE link supervision timeout only tells you the link is dead. It does not tell you the data is fresh. Add application-level liveness.
- Test in the real plant with the radios under load, motors running, and Wi-Fi at working traffic levels.

### Development, Test, and Qualification

| Tool or activity | Purpose |
| --- | --- |
| Mobile explorer apps (for example, nRF Connect) | Inspect advertising, GATT tables, and exercise characteristics |
| `bluetoothctl`, `btmon`, `btmgmt` | Linux control, HCI tracing, adapter configuration |
| BLE sniffer with Wireshark (dedicated sniffer dongles or commercial protocol analyzers) | Observe advertising, connection parameters, retransmissions, and channel behavior over the air |
| Power profiler | Measure per-event charge and sleep current |
| Spectrum analyzer or Wi-Fi survey tools | Identify interference |
| GPIO-toggle timing with a logic analyzer or oscilloscope | End-to-end latency from sensor event to actuation |

#### Validation Procedure

1. Capture the connection parameters actually in effect (not only the requested ones), PHY, MTU, and data length.
2. Run a long soak test at the target interval and measure message loss, sequence gaps, and latency percentiles.
3. Test mobility, orientation, and occlusion along real robot paths.
4. Inject interference (heavy Wi-Fi traffic on overlapping channels) and observe channel map adaptation.
5. Fault test: power cycle the peripheral, drive out of range, and kill the host stack. Confirm safe behavior and clean reconnection.
6. Measure battery life over representative duty cycles.

#### Qualification and Regulation

Products that use the Bluetooth name or logo must complete the **Bluetooth Qualification Process** through the Bluetooth SIG (listing with a Qualified Design ID). Radio regulations apply independently, for example FCC Part 15 in the United States and the Radio Equipment Directive with ETSI EN 300 328 in Europe, and other regions have their own rules. Pre-certified modules reduce this effort [Unverified: confirm the current requirements for your target markets].

### Selection Guide

```mermaid
flowchart TD
    A["Need a wireless link for a robotic or automation device"] --> B{"Safety function or hard real-time control?"}
    B -- Yes --> C["Use a wired or certified safety channel, not BLE"]
    B -- No --> D{"Payload rate above about 1 Mb/s or video?"}
    D -- Yes --> E["Wi-Fi or private cellular"]
    D -- No --> F{"Battery-powered with years of life needed?"}
    F -- Yes --> G{"Many nodes, large area, no phone interaction?"}
    F -- No --> H{"Existing phone or laptop tooling required?"}
    G -- Yes --> I["Thread, Zigbee, or Bluetooth Mesh, or LoRa for kilometers"]
    G -- No --> J["BLE: advertising for broadcast, connection for configuration and telemetry"]
    H -- Yes --> J
    H -- No --> K["Compare BLE with 802.15.4 or Wi-Fi based on ecosystem and range"]
```

| Technology | Typical rate | Typical range | Strength | Weakness |
| --- | --- | --- | --- | --- |
| **BLE** | 125 kb/s – 2 Mb/s | Tens of meters (hundreds with Coded PHY, line of sight) | Phone and laptop support, low power, huge silicon choice | Non-deterministic, 2.4 GHz crowding |
| **IEEE 802.15.4 (Thread, Zigbee)** | 250 kb/s | Tens of meters, mesh | Native IP mesh (Thread), many-node networks | No direct phone support |
| **Wi-Fi** | Tens to hundreds of Mb/s | Tens of meters | High throughput, IP everywhere | Higher power, contention |
| **LoRa** | A few hundred b/s to tens of kb/s | Kilometers | Very long range, very low power | Very low rate, duty-cycle limits |
| **UWB** | Several Mb/s with centimeter-level ranging | Tens of meters | Precise ranging | Cost, ecosystem, regulation |

Combinations are common: BLE for local configuration and tags, Wi-Fi or Ethernet for the gateway uplink, and a wired fieldbus for control.

### Common Pitfalls

- **Treating BLE as real-time:** connection intervals and interference add milliseconds to hundreds of milliseconds of delay with a heavy tail.
- **Quoting throughput from the PHY rate:** per-packet overhead, interframe spacing, and host limits bring real throughput far below 1 or 2 Mb/s.
- **Skipping the MTU and data length exchange:** a 23-byte MTU and 27-byte link payload caps throughput near a few hundred kb/s.
- **Assuming every Bluetooth 5.x device has 2M PHY, Coded PHY, or extended advertising:** these are optional, so verify per device.
- **Relying on Just Works for actuation:** it offers no protection against an active attacker.
- **Trusting advertising data:** it is unauthenticated unless encrypted or signed at the application layer.
- **Ignoring the Central's connection limit:** gateways and adapters support only a limited number of simultaneous links.
- **Aggressive peripheral latency with command traffic:** commands from the Central may then wait many intervals.
- **Wi-Fi coexistence blind spots:** a 2.4 GHz Wi-Fi network on a busy channel can dominate retransmissions.
- **Using RSSI as a precise distance:** it fluctuates by several dB with orientation and multipath.
- **No reconnection strategy:** devices drop out. Handle it with backoff, jitter, and resubscription to CCCDs.
- **Cached GATT databases after firmware changes:** clients show stale tables unless the Database Hash or Service Changed is honored.
- **Putting a safety function on BLE:** use a certified safety protocol on a purpose-built channel.

**Conclusion**

Bluetooth Low Energy is a mature, ubiquitous, low-power radio with a layered architecture: a duty-cycled link layer with hopping across 40 channels, reliable connections with negotiated intervals, and a simple attribute model for data. Its strengths for robotics and automation are broad device and phone support, tiny energy budgets, and flexible topologies from broadcast beacons to connected sensors. Its limits are equally clear: non-deterministic latency, a few hundred kilobits to about a megabit per second of usable throughput, crowded spectrum, and no safety role. Good designs quantify requirements, choose the PHY, interval, and data packing from airtime arithmetic, require Secure Connections with authenticated pairing, add application-level sequence numbers, authentication, and watchdogs, and validate the design on real hardware in the real RF environment.

**Next Steps**

- Write down the data flows (rate, payload, latency tolerance, security need) and map each to broadcast, connection, or another technology.
- Calculate the airtime and throughput budget for the chosen PHY and parameters, then verify it with a sniffer on real devices.
- Prototype a gateway with reconnection logic, sequence-number checks, and a stale-data policy, and run a multi-hour soak test in the target environment.
- Define the security model: pairing method, bonding policy, allow-lists, signed firmware updates, and application-level command authentication.

**Related Topics**

- Wi-Fi standards and fast roaming for mobile robots
- IEEE 802.15.4, Thread, and Zigbee for low-power meshes
- Bluetooth Mesh provisioning and model design
- Periodic Advertising with Responses for large sensor populations
- Channel Sounding and secure ranging
- LE Audio isochronous channels and broadcast
- Secure firmware update (DFU) design with signed images
- Wireless safety communication and black-channel protocols
- Coexistence of 2.4 GHz radios in industrial plants
- Low-power design and battery life modeling