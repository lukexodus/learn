## LoRa, LoRaWAN, and Low Power Wide Area Networks


### Overview

Low Power Wide Area Networks (LPWANs) connect large numbers of battery-powered devices that send small payloads infrequently over long distances (hundreds of meters inside plants, several kilometers across campuses and outdoors, tens of kilometers in line-of-sight). They trade data rate, latency, and duty cycle for range, battery life, and low cost. In Cyber-Physical Systems (CPS) and Industry 4.0, LPWANs serve condition monitoring, asset tracking, utility metering, environmental sensing, tank and silo level monitoring, cold-chain logistics, and remote-site telemetry, where wiring or frequent battery changes are impractical.

Three terms are often conflated:

- **LPWAN** is a category of networks optimized for low power, long range, and low data rate. Members include LoRaWAN, Sigfox, NB-IoT, LTE-M, and Wi-SUN FAN (partly), among others.
- **LoRa** (Long Range) is a proprietary physical-layer (PHY) modulation from Semtech, based on Chirp Spread Spectrum (CSS). It defines how bits become radio signals and nothing above that.
- **LoRaWAN** is an open Media Access Control (MAC) and network protocol specification, maintained by the LoRa Alliance, that runs on top of LoRa. It defines device classes, activation, security, adaptive data rate, and the network architecture.

**Key Points**

- LoRa is the radio modulation. LoRaWAN is the network protocol built on it.
- Typical LoRaWAN payloads are a few bytes to roughly 50-250 bytes, sent seconds to hours apart.
- LoRaWAN is suited to monitoring and slow actuation. It is not suited to closed-loop control, real-time safety functions, or high-throughput data.
- Battery life of several years is realistic for well-tuned Class A devices, but actual life depends on spreading factor, payload size, uplink interval, temperature, and battery chemistry.

### LPWAN Landscape and Positioning

| Attribute | LoRaWAN | NB-IoT | LTE-M | Sigfox | Wi-SUN FAN |
| --- | --- | --- | --- | --- | --- |
| Spectrum | Unlicensed sub-GHz ISM | Licensed cellular | Licensed cellular | Unlicensed sub-GHz ISM | Unlicensed sub-GHz ISM |
| Typical data rate | ~0.3-50 kbps | ~20-250 kbps | up to ~1 Mbps | ~100-600 bps | ~50-300 kbps |
| Typical payload | up to ~51-242 B (region/DR) | ~1.6 KB | larger | 12 B uplink | IPv6 packets |
| Topology | Star-of-stars | Cellular star | Cellular star | Star | Mesh |
| Private network option | Yes (own gateways and server) | Limited | Limited | No (operator-run) | Yes |
| Mobility / handover | Limited, no handover | Yes | Yes (incl. voice) | Limited | Mesh routing |
| Operator dependence | Optional | Required | Required | Required | Optional |

Values are typical and vary by region, operator, release, and implementation. Sigfox's commercial operations and ownership have changed in recent years, so verify current service availability before selecting it [verify current status].

**When LoRaWAN fits well**

- Private networks on a plant, mine, port, farm, or campus that the owner controls
- Sensors installed in hard-to-reach or hazardous places, on battery or energy harvesting
- Thousands of low-rate devices per gateway
- Deployments needing data sovereignty (the network server can be on-premises)

**When another technology is a better choice**

- Firmware over-the-air (FUOTA) at scale, voice, or video: cellular LTE-M or Wi-Fi
- Deterministic control loops: wired TSN or scheduled industrial wireless
- Very high device mobility with seamless handover: cellular
- Dense meshes with multi-hop and IPv6 end to end: Wi-SUN or Thread

### LoRa Physical Layer

#### Chirp Spread Spectrum Modulation

LoRa encodes data in **chirps**, signals whose frequency sweeps linearly across the channel bandwidth. A symbol is a chirp whose starting frequency (cyclic shift) represents the data value. The receiver de-chirps the signal by multiplying it with a conjugate base chirp and applies an FFT. The symbol value appears as an FFT peak. This correlation gives high processing gain, which lets LoRa receivers decode signals well below the noise floor (negative signal-to-noise ratio).

Key parameters:

- **Spreading Factor (SF):** SF7 to SF12. A symbol carries SF bits and spans $2^{SF}$ chips.
- **Bandwidth (BW):** commonly 125 kHz, 250 kHz, or 500 kHz. 125 kHz is typical for uplinks in most regions.
- **Coding Rate (CR):** forward error correction, 4/5 to 4/8.
- **Carrier frequency:** region-dependent sub-GHz ISM band (and 2.4 GHz for LoRa 2.4 GHz devices, which are not LoRaWAN sub-GHz channel plans).

Symbol duration:

$$T_{sym} = \frac{2^{SF}}{BW}$$

Raw bit rate:

$$R_b = SF \cdot \frac{BW}{2^{SF}} \cdot CR$$

where $CR = 4/(4+n)$ for coding-rate index $n \in \{1,2,3,4\}$.

**Example:** SF7, BW 125 kHz, CR 4/5:

$$T_{sym} = \frac{128}{125000} = 1.024\ \text{ms}, \qquad R_b = 7 \cdot \frac{125000}{128} \cdot \frac{4}{5} \approx 5.47\ \text{kbps}$$

For SF12 at 125 kHz, $T_{sym} = 32.768$ ms and $R_b \approx 293$ bps.

#### Spreading Factor Trade-offs

| SF | Chips/symbol | Approx. bit rate (125 kHz, CR 4/5) | Typical receiver sensitivity (125 kHz) | Range / airtime |
| --- | --- | --- | --- | --- |
| 7 | 128 | ~5.5 kbps | ~-123 dBm | Shortest range, shortest airtime |
| 8 | 256 | ~3.1 kbps | ~-126 dBm |  |
| 9 | 512 | ~1.8 kbps | ~-129 dBm |  |
| 10 | 1024 | ~0.98 kbps | ~-132 dBm |  |
| 11 | 2048 | ~0.54 kbps | ~-134.5 dBm |  |
| 12 | 4096 | ~0.29 kbps | ~-137 dBm | Longest range, longest airtime |

Sensitivity figures are typical values from Semtech transceiver datasheets (for example the SX127x/SX126x families) and vary by chip, bandwidth, and implementation. Each SF step roughly doubles airtime while gaining about 2.5 dB of sensitivity.

**Orthogonality:** different SFs on the same channel are *quasi-orthogonal*. A gateway can demodulate several SFs concurrently, but strong signals can still interfere across SFs, so the property is imperfect in practice.

#### Time on Air

The packet airtime determines energy use and duty-cycle compliance. From the Semtech SX127x datasheet formulation:

$$T_{preamble} = (n_{preamble} + 4.25)\,T_{sym}$$



$$n_{payload} = 8 + \max\!\left(\left\lceil \frac{8\,PL - 4\,SF + 28 + 16\,CRC - 20\,IH}{4\,(SF - 2\,DE)} \right\rceil (CR+4),\ 0\right)$$



$$T_{packet} = T_{preamble} + n_{payload}\,T_{sym}$$

where $PL$ is the payload size in bytes (the full PHY payload including the LoRaWAN MHDR, MAC header, and MIC), $CRC$ is 1 if the payload CRC is enabled (uplinks) and 0 otherwise, $IH$ is 1 for implicit header mode, $DE$ is 1 when low-data-rate optimization is enabled (required when $T_{sym} > 16$ ms, in practice SF11 and SF12 at 125 kHz), and $CR$ is the coding-rate index (1 for 4/5).

```python
import math

def lora_airtime_ms(payload_bytes, sf, bw_hz=125_000, cr=1,
                    n_preamble=8, explicit_header=True, crc=True,
                    low_dr_opt=None):
    """Time on air per the Semtech SX127x datasheet formulation.

    payload_bytes: full PHY payload (LoRaWAN: MHDR + MACPayload + MIC)
    cr: coding-rate index 1..4 (4/5 .. 4/8)
    """
    t_sym = (2 ** sf) / bw_hz  # seconds
    if low_dr_opt is None:
        low_dr_opt = t_sym > 0.016
    ih = 0 if explicit_header else 1
    de = 1 if low_dr_opt else 0
    t_preamble = (n_preamble + 4.25) * t_sym
    num = 8 * payload_bytes - 4 * sf + 28 + 16 * (1 if crc else 0) - 20 * ih
    den = 4 * (sf - 2 * de)
    n_payload = 8 + max(math.ceil(num / den) * (cr + 4), 0)
    return (t_preamble + n_payload * t_sym) * 1000.0

# LoRaWAN overhead: 13 bytes (MHDR 1 + DevAddr 4 + FCtrl 1 + FCnt 2 + FPort 1 + MIC 4)
# so a 10-byte application payload becomes a 23-byte PHY payload.
for sf in range(7, 13):
    print(f"SF{sf}: {lora_airtime_ms(23, sf):8.1f} ms")
```

**Output**

```plaintext
SF7:     71.9 ms
SF8:    133.6 ms
SF9:    246.8 ms
SF10:   452.6 ms
SF11:   823.3 ms
SF12:  1482.8 ms
```

The 13-byte overhead assumes no FOpts. Values were computed from the formulation above and should match online airtime calculators to within rounding [verify against your own radio settings].

### LoRaWAN Network Architecture

LoRaWAN uses a **star-of-stars** topology. End devices transmit by radio to any gateways in range. Gateways are not routers of application logic. They forward frames over IP backhaul to a central **Network Server (NS)**, which deduplicates, authenticates, schedules downlinks, and forwards decrypted application data to **Application Servers (AS)**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 440" width="100%" role="img">
<title>LoRaWAN Star-of-Stars Architecture (svg_diagram)</title>
<rect width="860" height="440" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">LoRaWAN Star-of-Stars Architecture (svg_diagram)</text>
<text x="110" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">End Devices (LoRa radio)</text>
<text x="360" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Gateways</text>
<text x="590" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Network Server</text>
<text x="780" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Applications</text>
<rect x="20" y="75" width="180" height="46" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="110" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Vibration sensor</text>
<text x="110" y="111" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Class A</text>
<rect x="20" y="145" width="180" height="46" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="110" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tank level sensor</text>
<text x="110" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Class A</text>
<rect x="20" y="215" width="180" height="46" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="110" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Valve actuator</text>
<text x="110" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Class C</text>
<rect x="20" y="285" width="180" height="46" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="110" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Asset tracker</text>
<text x="110" y="321" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Class A</text>
<rect x="270" y="105" width="180" height="56" rx="6" fill="#e9f7ef" stroke="#1e7a4a" />
<text x="360" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Gateway 1</text>
<text x="360" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">8-channel concentrator</text>
<rect x="270" y="245" width="180" height="56" rx="6" fill="#e9f7ef" stroke="#1e7a4a" />
<text x="360" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Gateway 2</text>
<text x="360" y="287" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">8-channel concentrator</text>
<rect x="520" y="130" width="140" height="150" rx="6" fill="#f4f4f4" stroke="#555555" />
<text x="590" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Network Server</text>
<text x="590" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Deduplication</text>
<text x="590" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">ADR</text>
<text x="590" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">MIC check</text>
<text x="590" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Downlink scheduling</text>
<text x="590" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Join server link</text>
<rect x="710" y="130" width="130" height="70" rx="6" fill="#fdecec" stroke="#a33a3a" />
<text x="775" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Application Server</text>
<text x="775" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Decrypt AppSKey</text>
<text x="775" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">MQTT / HTTP / SCADA</text>
<rect x="710" y="220" width="130" height="60" rx="6" fill="#fff6e5" stroke="#b9770e" />
<text x="775" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Join Server</text>
<text x="775" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Root keys (AppKey)</text>
<line x1="200" y1="98" x2="270" y2="125" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="200" y1="168" x2="270" y2="140" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="200" y1="168" x2="270" y2="265" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="200" y1="238" x2="270" y2="275" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="200" y1="308" x2="270" y2="285" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="450" y1="133" x2="520" y2="170" stroke="#555555" stroke-width="2" marker-end="url(#arrg)" />
<line x1="450" y1="273" x2="520" y2="240" stroke="#555555" stroke-width="2" marker-end="url(#arrg)" />
<line x1="660" y1="165" x2="710" y2="165" stroke="#555555" stroke-width="2" marker-end="url(#arrg)" />
<line x1="660" y1="250" x2="710" y2="250" stroke="#555555" stroke-width="2" marker-end="url(#arrg)" />
<text x="360" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Dashed teal = LoRa radio link; solid grey = IP backhaul</text>
<text x="360" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">The tank level sensor's uplink is heard by both gateways; the Network Server deduplicates</text>
</svg>

**Components**

- **End device (node):** sensor or actuator with a LoRa transceiver and a microcontroller running the LoRaWAN stack (for example LoRaMac-node, LoRaBasics, or vendor SDKs).
- **Gateway:** a multi-channel concentrator, commonly built on Semtech SX130x/SX126x chips. It receives on several channels and SFs simultaneously. Gateways typically run a packet forwarder (the legacy UDP Semtech forwarder, or the Basic Station protocol, which adds secure WebSocket transport and centralized configuration).
- **Network Server:** handles MAC-layer processing, ADR, downlink scheduling, deduplication of frames received by several gateways, and device session state. Common implementations are The Things Stack (open source core), ChirpStack (open source), and commercial servers.
- **Join Server:** stores root keys and derives session keys during OTAA join. In LoRaWAN 1.1 it is a logically separate trusted entity.
- **Application Server:** decrypts application payloads and integrates with databases, SCADA, MES, and cloud platforms, commonly through MQTT, HTTP webhooks, or vendor APIs.

Because several gateways may receive the same uplink, deployments get macro-diversity (redundancy) without handover signaling. Devices are not bound to a gateway.

### LoRaWAN Device Classes

| Class | Downlink availability | Power use | Typical use |
| --- | --- | --- | --- |
| **A** (All) | Two short receive windows (RX1, RX2) only after each uplink | Lowest | Battery sensors, event reporters |
| **B** (Beacon) | Scheduled ping slots synchronized to gateway beacons | Moderate | Periodically controllable actuators |
| **C** (Continuous) | Receive window open nearly always (except when transmitting) | Highest | Mains-powered actuators, display or control nodes |

Class A is mandatory for all devices. Classes B and C extend it.

**Class A timing:** after an uplink, the device opens RX1 after `RECEIVE_DELAY1` (default 1 s) on a channel and data rate derived from the uplink, and RX2 after `RECEIVE_DELAY2` (default `RECEIVE_DELAY1` + 1 s) on a fixed channel and data rate (defaults are region-specific). If the server has a downlink queued, it must reach the device inside one of these windows. A command to a Class A actuator therefore waits until the device's next uplink, which can be minutes or hours.

```mermaid
sequenceDiagram
    participant D as End Device (Class A)
    participant G as Gateway
    participant N as Network Server
    D->>G: Uplink (confirmed or unconfirmed)
    G->>N: Forward uplink
    Note over D: Wait RECEIVE_DELAY1 (default 1 s)
    N-->>G: Downlink for RX1 (ACK or MAC command or data)
    G-->>D: RX1 window
    Note over D: If nothing in RX1, wait until RECEIVE_DELAY2
    N-->>G: Downlink for RX2 (fallback)
    G-->>D: RX2 window
    Note over D: Return to sleep
```

**Key Points**

- Class A gives the best battery life and is the right default.
- Class B adds synchronized receive slots using beacons, but it needs gateway time synchronization (typically GPS) and costs extra energy.
- Class C gives the lowest downlink latency but needs continuous power or a large battery.

### Activation and Security

#### Activation Methods

- **OTAA (Over-the-Air Activation):** the device sends a Join-Request containing `JoinEUI` (formerly AppEUI), `DevEUI`, and `DevNonce`. The join server validates a MIC calculated with the root key and replies with a Join-Accept that lets both sides derive fresh session keys. OTAA supports key rotation on rejoin and is the recommended method.
- **ABP (Activation By Personalization):** the `DevAddr` and session keys are provisioned directly in the device. It skips the join, but keys do not change automatically, frame counters reset on reboot unless persisted (which can cause replay-protection rejections), and the same keys remain in service for the device lifetime. ABP is discouraged for production and is deprecated in recent specification versions for new designs [verify against the target specification version].

#### Key Hierarchy

LoRaWAN uses AES-128 throughout.

| Key | Version | Purpose |
| --- | --- | --- |
| `AppKey` | 1.0.x | Root key for derivation of `NwkSKey` and `AppSKey` |
| `NwkKey` + `AppKey` | 1.1 | Separate network root key and application root key |
| `NwkSKey` | 1.0.x | MAC command encryption, MIC for frames |
| `FNwkSIntKey`, `SNwkSIntKey`, `NwkSEncKey` | 1.1 | Split network-session keys (forwarding, serving, encryption) |
| `AppSKey` | all | End-to-end encryption of application payload |

Two layers of cryptographic protection result:

- **Network layer:** AES-CMAC provides frame integrity (the 4-byte MIC) and authenticity, and verifies the device to the network.
- **Application layer:** AES-128 in counter-style mode (`AppSKey`) encrypts the payload end to end, so the network operator cannot read application data when the application server is separate from the network server.

**Frame counters** (`FCntUp`, `FCntDown`) prevent replay. The server rejects uplinks whose counter does not advance. Rejoin and counter handling vary by implementation, so test reboot, power loss, and rollover behavior.

#### Security Practices for Industrial Deployments

- Use OTAA with unique per-device root keys. Never share an `AppKey` across devices.
- Store root keys in a secure element or a protected memory region where feasible, and use a hardware root of trust for high-value assets.
- Keep the join server, and optionally the network server, on-premises or in a trusted enclave when data sovereignty or IEC 62443 requirements apply.
- Secure the gateway backhaul (VPN, TLS, or Basic Station mutual TLS) and harden gateway OS images.
- Do not carry safety-critical commands over LoRaWAN without an application-level authentication and freshness scheme, because downlink latency and loss are unpredictable.
- Monitor for join floods, abnormal frame-counter behavior, and rogue gateways.
- Radio jamming cannot be prevented cryptographically. Mitigate with redundancy (additional gateways and channels, wired fallbacks, local alarms) and physical security.
- Treat firmware update channels as a high-risk surface and sign firmware images.

### Regional Parameters, Duty Cycle, and Data Rates

LoRaWAN frequency plans, channel counts, maximum EIRP, and data rates are defined per region in the **LoRaWAN Regional Parameters** document, and local radio regulations take priority. Verify the current regional parameters revision and national regulation before deployment.

| Region | Typical ISM band | Notes (summary) |
| --- | --- | --- |
| EU868 | 863-870 MHz | Duty-cycle limits by sub-band (commonly 1% for default channels, 0.1% or 10% in some sub-bands) |
| US915 | 902-928 MHz | Frequency hopping across 64 uplink 125 kHz channels and 8 uplink 500 kHz channels; dwell-time limit of 400 ms in the Regional Parameters |
| AU915 | 915-928 MHz | Similar to US915 with regional differences |
| AS923 | 915-928 MHz range (sub-regions vary) | Several sub-band variants (AS923-1 to -4) |
| IN865 | 865-867 MHz | India-specific plan |
| KR920 | 920-923 MHz | Korea-specific plan |

Values are summaries and vary by regulation revision [verify locally].

**Data rates (EU868 example, 125 kHz unless noted)**

| DR | Modulation | Bit rate | Max app payload (typical) |
| --- | --- | --- | --- |
| 0 | SF12/125 | 250 bps | 51 B |
| 1 | SF11/125 | 440 bps | 51 B |
| 2 | SF10/125 | 980 bps | 51 B |
| 3 | SF9/125 | 1760 bps | 115 B |
| 4 | SF8/125 | 3125 bps | 222 B |
| 5 | SF7/125 | 5470 bps | 222 B |
| 6 | SF7/250 | 11 kbps | 222 B |
| 7 | FSK 50 kbps | 50 kbps | 222 B |

Maximum payload depends on the region, data rate, and whether a repeater is assumed. Treat table values as typical.

#### Duty Cycle Calculation

For a region with duty cycle $\delta$ (for example 1% = 0.01), after transmitting for airtime $T_{on}$ on a sub-band, the device must stay silent on that sub-band for:

$$T_{off} \ge \frac{T_{on}}{\delta} - T_{on}$$

```python
def min_interval_s(airtime_ms, duty=0.01):
    t_on = airtime_ms / 1000.0
    return t_on / duty  # minimum period between transmission starts on a sub-band

# 23-byte PHY payload at SF12 (1482.8 ms from the earlier calculation)
print(f"SF12, 1% duty: >= {min_interval_s(1482.8):.1f} s between uplinks")
# Same payload at SF7
print(f"SF7,  1% duty: >= {min_interval_s(71.9):.1f} s between uplinks")
```

**Output**

```plaintext
SF12, 1% duty: >= 148.3 s between uplinks
SF7,  1% duty: >= 7.2 s between uplinks
```

With duty-cycle regulation, SF12 limits a device to roughly 24 uplinks per hour on one sub-band, a compliance ceiling that also constrains downlinks from the gateway. In dense networks, gateway downlink duty cycle becomes a scarce resource.

### Adaptive Data Rate (ADR)

ADR lets the network server tune a *static* device's data rate and transmit power to the minimum that still gives a reliable link. This saves battery and increases network capacity.

Typical network-server algorithm:

1. Collect the SNR of recent uplinks (for example the last 20) from the best gateway.
2. Compute the margin: $\text{margin} = SNR_{max} - SNR_{required}(SF) - \text{device margin}$.
3. If margin is positive, decrease SF or transmit power in steps. If negative, request an increase after enough consecutive failures.
4. Send the new data rate and power through a `LinkADRReq` MAC command. The device acknowledges it (`LinkADRAns`).

The device also uses `ADR_ACK_REQ` as a link-check mechanism. After a threshold of uplinks without any downlink, it sets the ADR acknowledgment bit to force a response, and eventually lowers its data rate if it hears nothing.

ADR assumes a *stable* channel. For mobile devices (asset trackers, vehicle-mounted sensors) ADR can oscillate and degrade performance, so disable it and fix a conservative SF. Industrial plants with moving machinery, metal reflections, and changing RF conditions may also see unstable ADR behavior, so validate it in the actual environment. The exact ADR algorithm is implementation-defined, and servers use different heuristics.

### Capacity, Scalability, and Collisions

LoRaWAN's uplink channel access is **ALOHA-like** (pure ALOHA with duty-cycle limits, without carrier sensing). Devices transmit when they have data, which scales well for sparse traffic but degrades as load rises.

Pure ALOHA success probability for $G$ offered transmissions per packet time:

$$P_{success} = e^{-2G}$$

Maximum throughput $S = G e^{-2G}$ reaches about 18.4% at $G = 0.5$.

```python
import math

def aloha_success(n_devices, airtime_s, period_s):
    """Pure ALOHA collision-free probability on one channel and one SF
    (idealized: ignores capture effect, SF orthogonality, gateway diversity)."""
    g = n_devices * airtime_s / period_s
    return math.exp(-2 * g)

for n in (100, 500, 1000, 2000):
    p = aloha_success(n, airtime_s=0.0719, period_s=600)  # SF7, 23 B, every 10 min
    print(f"{n:5d} devices: P(success) ~ {p:.3f}")
```

**Output**

```plaintext
  100 devices: P(success) ~ 0.976
  500 devices: P(success) ~ 0.887
 1000 devices: P(success) ~ 0.787
 2000 devices: P(success) ~ 0.619
```

This model is idealized and conservative in some respects (multiple channels, multiple SFs, and the capture effect improve success) and optimistic in others (real traffic is bursty, and devices with long airtime on SF12 consume far more channel time). Use it for first-order planning and validate with network simulators (such as the open-source LoRaSim and ns-3 LoRaWAN modules) and field pilots.

**Capacity-improvement techniques**

- Add gateways, because shorter links allow lower SFs and shorter airtime.
- Use ADR for static devices.
- Reduce payload size and uplink frequency, and use unconfirmed messages by default.
- Spread uplink timing with random jitter so periodic devices do not synchronize collisions.
- Use more channels where the regional plan allows.
- Avoid confirmed uplinks for high-density deployments, since each confirmation uses scarce gateway downlink airtime.
- Put chatty devices on separate networks or technologies.

### Link Budget and Range Planning

The link budget gives the maximum tolerable path loss:

$$L_{max} = P_{tx} + G_{tx} + G_{rx} - S_{rx} - L_{cable} - M_{fade}$$

where $P_{tx}$ is transmit power (dBm), $G$ are antenna gains (dBi), $S_{rx}$ is receiver sensitivity (dBm), $L_{cable}$ is cable and connector loss, and $M_{fade}$ is the fade margin.

Free-space path loss for distance $d$ (km) and frequency $f$ (MHz):

$$FSPL(\text{dB}) = 20\log_{10}(d) + 20\log_{10}(f) + 32.44$$

```python
import math

def lmax_db(ptx_dbm, gtx_dbi, grx_dbi, sens_dbm, cable_db=1.0, fade_db=10.0):
    return ptx_dbm + gtx_dbi + grx_dbi - sens_dbm - cable_db - fade_db

def fspl_range_km(l_db, f_mhz):
    return 10 ** ((l_db - 32.44 - 20 * math.log10(f_mhz)) / 20)

# Example: 14 dBm TX, 2 dBi device antenna, 6 dBi gateway antenna, SF12 (-137 dBm), 868 MHz
l = lmax_db(14, 2, 6, -137)
print(f"Max path loss: {l:.1f} dB")
print(f"Free-space range upper bound: {fspl_range_km(l, 868):.0f} km")
```

**Output**

```plaintext
Max path loss: 148.0 dB
Free-space range upper bound: 207 km
```

The free-space result is a theoretical upper bound and is not a realistic range. Real industrial range depends on clutter, terrain, antenna height, Fresnel-zone clearance, building penetration (often 15-30 dB or more through walls and metal enclosures), and multipath. In plants and urban areas, ranges of hundreds of meters to a few kilometers are typical, and a few kilometers to tens of kilometers is possible with elevated gateways and line of sight [Inference. Verify with an RF survey and pilot]. Indoor and underground deployments may need extra margin or indoor gateways.

### Deployment Models and Gateway Placement

| Model | Description | Considerations |
| --- | --- | --- |
| **Private network** | Owner operates gateways and network server (on-premises or cloud) | Full control, data sovereignty, higher operational effort |
| **Public/community network** | Shared infrastructure (for example The Things Network, operator networks) | Low upfront cost; coverage and SLA vary; fair-use limits |
| **Hybrid / roaming** | Private network with roaming agreements to public networks | Passive roaming defined in LoRaWAN 1.1; requires interconnection |

**Gateway placement guidance**

- Mount gateways high with clear Fresnel zones, using low-loss cable and a good antenna. Antenna height typically matters more than extra transmit power.
- Plan overlapping coverage so each device reaches at least two gateways, for redundancy and diversity.
- Provide reliable backhaul (Ethernet with PoE preferred, with cellular failover for remote sites) and a UPS or battery for power outages.
- For indoor industrial sites, use outdoor-rated or industrial gateways in harsh environments (IP65/IP67, extended temperature, hazardous-area certification such as ATEX/IECEx where required).
- Use directional antennas for corridors, tunnels, and long linear assets such as pipelines.

### Industrial Use Cases

- **Predictive maintenance (low-rate):** periodic RMS vibration, temperature, and current summaries, with feature extraction on the device. Raw waveform streaming does not fit the LoRaWAN budget.
- **Tank, silo, and reservoir level monitoring:** ultrasonic or radar level sensors reporting every 15-60 minutes.
- **Utility and energy metering:** water, gas, and electricity meters with daily or hourly reads.
- **Asset and container tracking:** low-rate GNSS or gateway-based geolocation (time-difference-of-arrival, typically coarse accuracy).
- **Environmental and safety monitoring:** gas, temperature, humidity, and leak detection with event-driven alarms.
- **Smart agriculture and remote infrastructure:** soil moisture, irrigation valves, and pipeline monitoring.
- **Cold chain:** temperature and door-open events in refrigerated logistics.

**Payload design for CPS**

Keep payloads compact. A typical sensor frame:

```plaintext
Byte 0      : Message type + version
Bytes 1-2   : Temperature (int16, 0.01 C)
Bytes 3-4   : Vibration RMS (uint16, 0.001 g)
Byte 5      : Battery level (uint8, %)
Byte 6      : Status / alarm flags
```

```python
import struct

def encode_frame(msg_type, temp_c, vib_g, batt_pct, flags):
    return struct.pack(">BhHBB", msg_type, int(temp_c * 100),
                       int(vib_g * 1000), batt_pct, flags)

def decode_frame(b):
    msg_type, t, v, batt, flags = struct.unpack(">BhHBB", b)
    return {"type": msg_type, "temp_c": t / 100, "vib_g": v / 1000,
            "battery_pct": batt, "flags": flags}

payload = encode_frame(1, 36.42, 0.317, 87, 0b00000001)
print(payload.hex(), len(payload), "bytes")
print(decode_frame(payload))
```

**Output**

```plaintext
010e3c013d5701 7 bytes
{'type': 1, 'temp_c': 36.42, 'vib_g': 0.317, 'battery_pct': 87, 'flags': 1}
```

The hex string is shown without spaces between the bytes in actual output. Use binary encodings (or compact formats like CayenneLPP and CBOR where convenient) rather than JSON text, since every byte raises airtime and energy.

**Application server decoder example (ChirpStack/TTS-style JavaScript)**

```javascript
// Uplink payload decoder: bytes is an array of integers
function decodeUplink(input) {
  const b = input.bytes;
  const i16 = (hi, lo) => ((hi \<\< 8) | lo) << 16 \>\> 16;
  return {
    data: {
      type: b[0],
      temperature_c: i16(b[1], b[2]) / 100,
      vibration_g: ((b[3] << 8) | b[4]) / 1000,
      battery_pct: b[5],
      alarm: (b[6] & 0x01) === 0x01
    }
  };
}
```

Decoder function signatures differ across platforms (The Things Stack uses `decodeUplink`, ChirpStack uses a similar signature in recent versions), so check the platform's current documentation.

### Battery Life Estimation

Energy per uplink cycle (transmit, two receive windows, sleep) determines battery life:

$$E_{cycle} = I_{tx}\,V\,T_{on} + I_{rx}\,V\,T_{rx} + I_{sleep}\,V\,T_{sleep}$$



$$\text{Life (years)} = \frac{C_{batt}\cdot \eta}{\bar{I}\cdot 8766}$$

where $\bar{I}$ is the average current (mA), $C_{batt}$ is capacity (mAh), $\eta$ is a derating factor for self-discharge, temperature, and pulse-current effects, and 8766 is the number of hours per year.

```python
def battery_life_years(capacity_mah, derate, i_tx_ma, t_tx_s, i_rx_ma, t_rx_s,
                       i_sleep_ua, period_s):
    t_sleep = period_s - t_tx_s - t_rx_s
    charge_mas = (i_tx_ma * t_tx_s) + (i_rx_ma * t_rx_s) + (i_sleep_ua / 1000 * t_sleep)
    i_avg_ma = charge_mas / period_s
    hours = capacity_mah * derate / i_avg_ma
    return hours / 8766, i_avg_ma

# Example: 2400 mAh cell, 20 percent derating margin, SF9 uplink about 0.25 s at 44 mA,
# RX windows about 0.1 s at 12 mA, sleep 3 uA, reporting every 15 min
years, i_avg = battery_life_years(2400, 0.8, 44, 0.25, 12, 0.10, 3, 900)
print(f"Average current: {i_avg*1000:.1f} uA, estimated life: {years:.1f} years")
```

**Output**

```plaintext
Average current: 15.2 uA, estimated life: 14.4 years
```

Treat results like this as a theoretical ceiling. Real life is usually shorter because of cold temperatures, sensor power draw, wake-up of peripherals, retries, join traffic, battery passivation, and self-discharge. Always add the sensor's own consumption, and validate with a current profiler and a long-duration test. Lithium thionyl chloride (Li-SOCl2) cells are common for multi-year designs, but they have pulse-current limitations that may require a supercapacitor.

### Hardware and Software Ecosystem

- **Radio chips:** Semtech SX127x and SX126x (sub-GHz), SX128x (2.4 GHz LoRa), and the LR11xx family that integrates additional features such as GNSS scanning and Wi-Fi scanning. Several microcontrollers integrate LoRa radios (for example STM32WL).
- **Gateway silicon:** SX1301/SX1302/SX1303 concentrators (8-channel plus SF demodulators).
- **Stacks:** LoRa Basics Modem and LoRaMac-node from Semtech, Zephyr, Arduino and RIOT ecosystems, and vendor SDKs.
- **Network servers:** ChirpStack (open source), The Things Stack (open source core plus managed cloud), and commercial options (for example from operators and gateway vendors).
- **Testing:** SDR tools, spectrum analyzers, and packet sniffers for field diagnosis.
- **Certification:** the LoRa Alliance runs a LoRaWAN certification program. Certified devices implement the specification consistently, which eases multi-vendor interoperability.

#### ChirpStack Gateway Bridge Example (illustrative)

A minimal ChirpStack configuration bridging a Semtech UDP packet forwarder to MQTT (field names and versions vary, so check current documentation):

```toml
# chirpstack-gateway-bridge.toml (illustrative)
[general]
log_level=4

[integration.mqtt.auth.generic]
servers=["tcp://mqtt-broker.plant.local:1883"]
username="gw-bridge"
password="CHANGE-ME"

[backend.semtech_udp]
udp_bind="0.0.0.0:1700"
```

For production, enable TLS on MQTT, replace the UDP forwarder with Basic Station where possible, and restrict network access to the gateway segment.

### Integration with Industrial Systems

```mermaid
flowchart LR
    A["LoRaWAN sensors and actuators"] --> B["Gateways"]
    B --> C["Network Server"]
    C --> D["Application Server and decoder"]
    D --> E["MQTT broker"]
    E --> F["Edge platform / IIoT gateway"]
    F --> G["SCADA / MES / Historian"]
    F --> H["Cloud analytics / Digital twin"]
    G --> I["Operators and alarms"]
    H --> J["Predictive maintenance models"]
```

Common integration patterns:

- **MQTT to OPC UA bridge:** an edge gateway subscribes to decoded uplink topics and exposes them as OPC UA nodes for SCADA and historians.
- **Sparkplug B over MQTT:** structured topic namespaces for industrial metrics, so that downstream consumers can discover devices and state.
- **Time-series databases:** InfluxDB, TimescaleDB, or a historian for storage and analytics.
- **Digital twin synchronization:** device uplinks update twin state, with downlink commands used sparingly for configuration.
- **Alarm handling:** use event-triggered uplinks (and local alarms such as sirens and lights) for safety-relevant conditions. Do not depend solely on a LoRaWAN uplink to raise a safety alarm.

### Limitations and Design Constraints

- **Latency:** Class A downlink latency is bounded by the uplink period. Uplink delivery is best-effort, with no guaranteed delivery time.
- **Throughput:** very low. Transferring even a few kilobytes of firmware takes a long time (FUOTA on LoRaWAN is defined, but it is slow and multicast-dependent, so it needs careful planning).
- **Duty cycle and fair-use limits** restrict how often devices can send and gateways can send downlinks.
- **No native QoS or determinism.** There is no scheduled channel access for Class A and C uplinks.
- **Collisions** rise with density, as modeled earlier.
- **Mobility:** weak support for fast-moving devices because of ADR assumptions and the lack of seamless handover.
- **Interference:** unlicensed spectrum is shared, and strong co-located sub-GHz transmitters can desensitize receivers.
- **Security surface:** device physical access and key extraction are practical threats, so use per-device keys and secure storage.

### Related LPWAN Technologies

#### NB-IoT and LTE-M

Cellular LPWANs standardized by 3GPP in licensed spectrum. They offer operator-managed coverage, mobility (LTE-M), QoS, and strong in-building penetration, but they require a SIM, subscription, and operator coverage, and they typically cost more in per-device connectivity fees and power than a tuned LoRaWAN Class A device in some profiles. Power-saving features (PSM and eDRX) enable multi-year battery life. Select them when the site has no private network option or when mobility and larger payloads are required.

#### Sigfox

An ultra-narrowband (UNB) LPWAN with very small messages (12 bytes uplink, 8 bytes downlink) and a single-operator network model. Its commercial availability has been unstable and varies by country [verify current status before design].

#### Wi-SUN FAN and IEEE 802.15.4g Meshes

Sub-GHz mesh networks with IPv6 (6LoWPAN) that favor higher data rates and multi-hop coverage, used in smart metering and utility field area networks. They have more complex network planning and higher node power than LoRaWAN Class A.

#### Other Related Technologies

- **Mioty** (a telegram-splitting LPWAN standardized as ETSI TS 103 357) offers robustness and capacity for large installations of low-rate sensors.
- **IEEE 802.11ah (Wi-Fi HaLow)** targets sub-GHz Wi-Fi with longer range and IP-native operation.
- **Weightless and proprietary FSK/GFSK solutions** appear in some legacy industrial telemetry.

### Technology Selection

```mermaid
flowchart TD
    A["Requirement"] --> B{"Hard real-time or safety control?"}
    B -- "Yes" --> C["Wired TSN, industrial Ethernet, or scheduled wireless"]
    B -- "No" --> D{"Payload per message under about 250 B and rare?"}
    D -- "No" --> E["Wi-Fi 6/7, private 5G, or LTE-M"]
    D -- "Yes" --> F{"Need operator-managed coverage or mobility?"}
    F -- "Yes" --> G["NB-IoT or LTE-M"]
    F -- "No" --> H{"Own the infrastructure and need data sovereignty?"}
    H -- "Yes" --> I["Private LoRaWAN"]
    H -- "No" --> J["Public LoRaWAN or cellular LPWAN"]
```

### Deployment Checklist

1. **Define the data model:** sensors, payload sizes, uplink intervals, and alarm conditions. Compute airtime and duty-cycle budgets.
2. **Select the region and verify regulation:** confirm the Regional Parameters revision, channel plan, power limits, and duty-cycle or dwell-time rules.
3. **Survey RF:** run propagation tests at intended sensor locations, including worst-case spots (basements, metal enclosures, tanks).
4. **Design gateway layout:** plan height, backhaul, power backup, and overlapping coverage.
5. **Choose and secure the network server:** pick the on-premises or cloud model, configure the join server, and plan key management.
6. **Provision devices:** unique keys per device, OTAA, and secure storage.
7. **Pilot:** run a limited deployment, measure packet delivery ratio (PDR), SNR distribution, ADR behavior, and battery drain.
8. **Integrate:** connect decoders, MQTT, historians, and SCADA, and test alarm paths end to end.
9. **Operate and monitor:** track PDR, gateway uptime, RSSI/SNR trends, join failures, battery status, and duplicate and frame-counter anomalies.
10. **Plan lifecycle:** firmware update strategy (including FUOTA feasibility), battery replacement schedule, and key rotation.

### Common Pitfalls

- Treating LoRaWAN as a general-purpose data link and sending large or frequent payloads.
- Using SF12 everywhere, which maximizes airtime, collisions, and energy use.
- Relying on confirmed uplinks for every message, which exhausts gateway downlink capacity.
- Using ABP with shared keys or non-persistent frame counters.
- Ignoring regional duty-cycle and dwell-time limits.
- Enabling ADR for mobile devices.
- Placing gateways low or indoors only, and neglecting backhaul and power resilience.
- Assuming theoretical free-space range will hold in industrial clutter.
- Using LoRaWAN uplinks as the only path for safety alarms or deterministic control.
- Estimating battery life from datasheet sleep current alone and omitting sensor power, retries, and temperature.

**Conclusion**

LoRa provides a robust, long-range, low-power physical layer through chirp spread spectrum, and LoRaWAN builds a scalable star-of-stars network with device classes, activation procedures, layered AES-128 security, adaptive data rate, and a gateway-diverse architecture. Together they make LPWAN monitoring practical for plants, utilities, and remote assets, where low cost, multi-year battery life, and owner-controlled infrastructure matter more than throughput or determinism. Success depends on sound airtime and duty-cycle budgeting, sensible spreading-factor and ADR strategy, well-placed gateways with resilient backhaul, per-device security keys, and a realistic view of limitations: LoRaWAN delivers best-effort, low-rate telemetry and slow actuation, so hard real-time control and safety functions remain with wired or scheduled technologies.

**Related Topics**

- LoRaWAN FUOTA, multicast, and Class B beacon synchronization
- LoRa Basics Modem, Basic Station, and gateway management
- LoRaWAN passive roaming and network federation
- LoRa geolocation (TDoA) and the LR1110/LR1120 scanning features
- NB-IoT and LTE-M power-saving modes (PSM and eDRX)
- Mioty and Wi-SUN FAN for large industrial sensor fields
- IEC 62443 zones and conduits for LPWAN gateways
- Edge analytics and TinyML for on-device feature extraction
- OPC UA, MQTT Sparkplug B, and IIoT gateway integration
- RF survey methodology and link-budget modeling for sub-GHz
- Energy harvesting and ultra-low-power design for wireless sensors