## LoRa and Narrowband IoT


### Overview

LoRa and Narrowband IoT (NB-IoT) are two of the most widely deployed Low-Power Wide-Area Network (LPWAN) technologies. Both trade throughput and latency for long range, deep indoor penetration, and multi-year battery life. They reach that goal in opposite ways:

- **LoRa** is a proprietary chirp spread spectrum physical layer from Semtech, usually paired with the open **LoRaWAN** MAC and network specification. It runs in unlicensed ISM spectrum, so a user can own the whole network.
- **NB-IoT** is a 3GPP cellular standard (introduced in Release 13) that uses a 180 kHz carrier inside licensed spectrum. It relies on a mobile operator's infrastructure.

In robotics and automation, both suit **low-rate telemetry, remote monitoring, asset tracking, and infrequent command-and-configuration traffic**. Neither suits closed-loop control, real-time teleoperation, or safety-critical signaling.

**Key Points**

- LoRa is a physical-layer modulation. LoRaWAN is a MAC and network architecture that sits on top of it. Other protocols (private point-to-point links, Meshtastic-style meshes) also use the LoRa PHY.
- NB-IoT is a full cellular system with SIM-based authentication, licensed spectrum, and operator-managed quality of service.
- Both are bandwidth-starved by design. Payloads are measured in bytes to hundreds of bytes, and latency is measured in seconds.
- Selection is driven by ownership model, coverage availability, mobility, uplink and downlink needs, and lifecycle cost.

### LPWAN Context

LPWAN technologies target devices that send small, infrequent messages for years on one battery. The design levers are:

1. **Narrow bandwidth or spreading gain** to improve receiver sensitivity (lower noise floor or processing gain).
2. **Simple protocol stacks** to keep devices small and cheap.
3. **Aggressive duty cycling** so the radio is off almost all the time.
4. **Star topology** (no multi-hop routing) so devices do not spend energy forwarding.

The thermal noise floor sets the sensitivity limit:

$$N = -174 + 10\log_{10}(BW) + NF \quad \text{[dBm]}$$

Here $BW$ is the receiver bandwidth in Hz and $NF$ is the receiver noise figure in dB. The receiver sensitivity is then:

$$S = -174 + 10\log_{10}(BW) + NF + SNR_{req}$$

Narrower bandwidth lowers the noise floor, and a lower required SNR (via spreading or repetition) improves sensitivity further. LoRa pushes $SNR_{req}$ negative with spreading. NB-IoT narrows $BW$ to 180 kHz and adds repetition.

### LoRa Physical Layer

#### Chirp Spread Spectrum Modulation

LoRa uses **Chirp Spread Spectrum (CSS)**. A *chirp* is a signal whose instantaneous frequency sweeps linearly across the channel bandwidth. Information is encoded as a **cyclic time shift** of a base up-chirp, so each symbol carries $SF$ bits. The receiver multiplies the incoming signal by a conjugate (down-)chirp ("dechirping") and applies an FFT. The shift then appears as a peak in one FFT bin. This lets the receiver decode signals below the noise floor, down to roughly −20 dB SNR at the highest spreading factor.

Two further properties matter for system design:

- **Quasi-orthogonality across spreading factors.** Packets at different SFs on the same channel interfere only weakly, so a gateway can receive several SFs concurrently.
- **Capture effect.** When two same-SF packets collide, the stronger one (typically a few dB above the other) can still be decoded.

#### Core Parameters

| Parameter | Typical values | Effect |
| --- | --- | --- |
| Spreading Factor (SF) | 5–12 (SF7–SF12 in LoRaWAN) | Higher SF increases sensitivity and range, and lowers data rate and raises airtime |
| Bandwidth (BW) | 125, 250, 500 kHz (sub-GHz) | Wider BW increases data rate and lowers sensitivity |
| Coding Rate (CR) | 4/5, 4/6, 4/7, 4/8 | Forward error correction overhead. Higher redundancy gives more robustness |
| Preamble length | Commonly 8 symbols | Used for detection and synchronization |
| Header mode | Explicit or implicit | Explicit adds a header carrying length, CR, and CRC presence |
| Low Data Rate Optimize (LDRO) | On when symbol time exceeds 16 ms | Improves tolerance to clock drift on long symbols |
| Transmit power | Up to about +14 to +20 dBm (regional limits) | Trades energy for link margin |

**Symbol duration and bit rate**

$$T_{sym} = \frac{2^{SF}}{BW}$$



$$R_b = SF \cdot \frac{BW}{2^{SF}} \cdot \frac{4}{4 + CR}$$

Here $CR \in \{1,2,3,4\}$ corresponds to coding rates 4/5 through 4/8.

Values at $BW = 125$ kHz and $CR = 4/5$:

| SF | $T_{sym}$ (ms) | Bit rate (bps, approx.) | Typical sensitivity (dBm) | Required SNR (dB) |
| --- | --- | --- | --- | --- |
| 7 | 1.024 | 5469 | −123 | −7.5 |
| 8 | 2.048 | 3125 | −126 | −10 |
| 9 | 4.096 | 1758 | −129 | −12.5 |
| 10 | 8.192 | 977 | −132 | −15 |
| 11 | 16.384 | 537 | −134.5 | −17.5 |
| 12 | 32.768 | 293 | −137 | −20 |

Sensitivity figures are typical transceiver datasheet values and vary by chip, front end, and temperature. Treat them as design starting points, not guarantees.

#### Time on Air

Time on air determines energy cost, duty-cycle compliance, and channel capacity. The standard Semtech formulation is:

$$T_{preamble} = (n_{preamble} + 4.25)\,T_{sym}$$



$$n_{payload} = 8 + \max\left(\left\lceil \frac{8\,PL - 4\,SF + 28 + 16\,CRC - 20\,IH}{4\,(SF - 2\,DE)} \right\rceil (CR + 4),\; 0\right)$$



$$T_{packet} = T_{preamble} + n_{payload}\,T_{sym}$$

Variables:

- $PL$ is the PHY payload length in bytes.
- $CRC = 1$ if the payload CRC is enabled.
- $IH = 1$ for implicit header mode, otherwise 0.
- $DE = 1$ when LDRO is enabled.
- $CR \in \{1..4\}$.

**Example**

A Python time-on-air calculator:

```python
import math

def lora_toa_ms(pl, sf, bw_hz=125_000, cr=1, n_preamble=8, crc=1, ih=0):
    t_sym = (2 ** sf) / bw_hz * 1000.0           # ms
    de = 1 if t_sym > 16.0 else 0                # LDRO rule of thumb
    t_pre = (n_preamble + 4.25) * t_sym
    num = 8 * pl - 4 * sf + 28 + 16 * crc - 20 * ih
    den = 4 * (sf - 2 * de)
    n_pay = 8 + max(math.ceil(num / den) * (cr + 4), 0)
    return t_sym, t_pre + n_pay * t_sym

# 25-byte PHY payload (12-byte application payload + 13 bytes LoRaWAN overhead)
for sf in range(7, 13):
    t_sym, toa = lora_toa_ms(25, sf)
    print(f"SF{sf:<2} Tsym={t_sym:6.3f} ms  ToA={toa:8.2f} ms")
```

**Output**

```text
SF7  Tsym= 1.024 ms  ToA=   61.70 ms
SF8  Tsym= 2.048 ms  ToA=  113.15 ms
SF9  Tsym= 4.096 ms  ToA=  205.82 ms
SF10 Tsym= 8.192 ms  ToA=  411.65 ms
SF11 Tsym=16.384 ms  ToA=  823.30 ms
SF12 Tsym=32.768 ms  ToA= 1482.75 ms
```

Moving from SF7 to SF12 multiplies airtime by about 24x for this payload, so energy per message rises by about the same factor.

#### Link Budget

The maximum tolerable path loss is:

$$PL_{max} = P_{tx} + G_{tx} + G_{rx} - S_{rx} - L_{misc}$$

For $P_{tx} = 14$ dBm, SF12/125 kHz sensitivity of −137 dBm, 0 dBi antennas, and no additional losses, $PL_{max} = 151$ dB. A log-distance path loss model relates this to range:

$$PL(d) = PL(d_0) + 10\,n\,\log_{10}\!\left(\frac{d}{d_0}\right) + X_\sigma$$

where $n$ is the path-loss exponent and $X_\sigma$ is log-normal shadowing. Actual range depends heavily on terrain, antenna height, and clutter. Published range figures range from a few hundred meters in dense indoor or urban environments to many kilometers with line of sight. Any specific range number is [Inference] without a site survey.

#### Spectrum and Regulation

LoRa sub-GHz operation uses license-exempt bands whose rules vary by region. Examples:

- **EU 863–870 MHz.** Duty-cycle limits apply per sub-band (commonly 0.1%, 1%, or 10%, depending on sub-band) under ETSI rules, or listen-before-talk with adaptive frequency agility.
- **US 902–928 MHz.** Frequency hopping or digital modulation rules, with dwell time limits (FCC Part 15). There is no duty-cycle cap, but dwell time is constrained.
- **Other regions** (AS923, AU915, IN865, KR920, and others) have their own channel plans and limits.

Regulatory details change. Always verify against the current national rules and the LoRa Alliance Regional Parameters document for the target country.

**Example: duty-cycle arithmetic.** At a 1% duty cycle, the minimum interval between transmissions on the same sub-band is $T_{off} = T_{on}\,(1/0.01 - 1) \approx 99\,T_{on}$. A 1.48 s SF12 packet therefore requires about 147 s of silence on that sub-band. A 62 ms SF7 packet requires about 6.1 s.

### LoRaWAN

#### Architecture

LoRaWAN is a **star-of-stars** topology:

- **End devices** transmit via LoRa to any gateway in range.
- **Gateways** are transparent packet forwarders. They relay LoRa frames to the network server over IP and do not interpret payloads.
- **Network Server (NS)** handles deduplication (a device may be heard by several gateways), MAC commands, adaptive data rate, and downlink scheduling.
- **Join Server (JS)** holds root keys and performs over-the-air activation.
- **Application Server (AS)** decrypts application payloads and integrates with business systems.

Common open-source network servers include ChirpStack and The Things Stack. Gateways typically use multi-channel concentrator chips (the SX130x family, commonly 8 channels in parallel) with a packet forwarder or LoRa Basics Station.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="100%" font-family="sans-serif" font-size="12">
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">LoRaWAN vs NB-IoT Topology (svg_diagram)</text>
<line x1="400" y1="40" x2="400" y2="360" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<text x="205" y="56" text-anchor="middle" font-weight="bold" fill="currentColor">LoRaWAN (star-of-stars, unlicensed ISM)</text>
<circle cx="50" cy="120" r="14" fill="none" stroke="currentColor" />
<circle cx="50" cy="200" r="14" fill="none" stroke="currentColor" />
<circle cx="50" cy="280" r="14" fill="none" stroke="currentColor" />
<text x="50" y="320" text-anchor="middle" fill="currentColor">End devices</text>
<rect x="150" y="100" width="70" height="40" fill="none" stroke="currentColor" />
<rect x="150" y="180" width="70" height="40" fill="none" stroke="currentColor" />
<rect x="150" y="260" width="70" height="40" fill="none" stroke="currentColor" />
<text x="185" y="125" text-anchor="middle" fill="currentColor">Gateway</text>
<text x="185" y="205" text-anchor="middle" fill="currentColor">Gateway</text>
<text x="185" y="285" text-anchor="middle" fill="currentColor">Gateway</text>
<line x1="64" y1="120" x2="150" y2="120" stroke="currentColor" />
<line x1="64" y1="124" x2="150" y2="195" stroke="currentColor" />
<line x1="64" y1="200" x2="150" y2="205" stroke="currentColor" />
<line x1="64" y1="204" x2="150" y2="275" stroke="currentColor" />
<line x1="64" y1="280" x2="150" y2="282" stroke="currentColor" />
<text x="105" y="345" text-anchor="middle" fill="currentColor" font-size="11">LoRa RF</text>
<rect x="290" y="165" width="90" height="60" fill="none" stroke="currentColor" />
<text x="335" y="192" text-anchor="middle" fill="currentColor">Network</text>
<text x="335" y="208" text-anchor="middle" fill="currentColor">Server</text>
<line x1="220" y1="120" x2="290" y2="185" stroke="currentColor" />
<line x1="220" y1="200" x2="290" y2="195" stroke="currentColor" />
<line x1="220" y1="280" x2="290" y2="210" stroke="currentColor" />
<rect x="290" y="270" width="90" height="40" fill="none" stroke="currentColor" />
<text x="335" y="295" text-anchor="middle" fill="currentColor">App Server</text>
<line x1="335" y1="225" x2="335" y2="270" stroke="currentColor" />
<text x="260" y="345" text-anchor="middle" fill="currentColor" font-size="11">IP backhaul</text>
<text x="595" y="56" text-anchor="middle" font-weight="bold" fill="currentColor">NB-IoT (cellular, licensed spectrum)</text>
<circle cx="440" cy="120" r="14" fill="none" stroke="currentColor" />
<circle cx="440" cy="200" r="14" fill="none" stroke="currentColor" />
<circle cx="440" cy="280" r="14" fill="none" stroke="currentColor" />
<text x="440" y="320" text-anchor="middle" fill="currentColor">UEs with SIM</text>
<rect x="520" y="170" width="80" height="60" fill="none" stroke="currentColor" />
<text x="560" y="197" text-anchor="middle" fill="currentColor">eNB / base</text>
<text x="560" y="213" text-anchor="middle" fill="currentColor">station</text>
<line x1="454" y1="120" x2="520" y2="190" stroke="currentColor" />
<line x1="454" y1="200" x2="520" y2="200" stroke="currentColor" />
<line x1="454" y1="280" x2="520" y2="210" stroke="currentColor" />
<text x="487" y="345" text-anchor="middle" fill="currentColor" font-size="11">180 kHz carrier</text>
<rect x="660" y="150" width="115" height="80" fill="none" stroke="currentColor" />
<text x="717" y="180" text-anchor="middle" fill="currentColor">CIoT core</text>
<text x="717" y="196" text-anchor="middle" fill="currentColor">MME, SCEF,</text>
<text x="717" y="212" text-anchor="middle" fill="currentColor">S/PGW, HSS</text>
<line x1="600" y1="200" x2="660" y2="190" stroke="currentColor" />
<rect x="660" y="270" width="115" height="40" fill="none" stroke="currentColor" />
<text x="717" y="295" text-anchor="middle" fill="currentColor">App Server</text>
<line x1="717" y1="230" x2="717" y2="270" stroke="currentColor" />
<text x="700" y="345" text-anchor="middle" fill="currentColor" font-size="11">Operator network</text>
</svg>

#### Device Classes

| Class | Downlink availability | Power | Typical use |
| --- | --- | --- | --- |
| **A** | Two short receive windows after each uplink | Lowest | Sensors, trackers, most battery devices |
| **B** | Class A plus scheduled "ping slots" synchronized by gateway beacons | Medium | Devices needing predictable downlink latency |
| **C** | Receiver nearly always open (except while transmitting) | Highest (mains or large battery) | Actuators, controllers, gateways to local equipment |

In Class A, the default RX1 opens about 1 s after the end of the uplink and RX2 about 2 s after (configurable). Downlinks can only be sent in those windows, so a command to a Class A device waits for its next uplink.

(sequence of OTAA join and a Class A exchange)

```mermaid
sequenceDiagram
    participant D as End Device
    participant G as Gateway
    participant N as Network Server
    participant J as Join Server
    participant A as Application Server
    D->>G: Join-request (JoinEUI, DevEUI, DevNonce)
    G->>N: Forward join-request
    N->>J: Validate and derive session keys
    J-->>N: Join-accept material
    N-->>G: Join-accept (RX1 or RX2 after 5 s or 6 s)
    G-->>D: Join-accept
    Note over D: Device derives session keys
    D->>G: Uplink (FCnt, FPort, encrypted payload, MIC)
    G->>N: Forward uplink with RSSI and SNR
    N->>A: Deliver decrypted application payload
    N-->>G: Optional ACK or MAC commands in RX1 or RX2
    G-->>D: Downlink in receive window
```

#### Activation, Security, and Frame Structure

- **OTAA (Over-the-Air Activation).** The device and network derive fresh session keys through a join handshake from a root key (AppKey, plus NwkKey in v1.1). This is the recommended approach.
- **ABP (Activation By Personalization).** Session keys and device address are provisioned statically. It is simpler, but frame counters must be managed carefully across resets.

Security uses AES-128 end to end:

- A **Message Integrity Code (MIC)** computed with AES-CMAC protects the frame at the network layer.
- The **application payload** is encrypted with AES-CTR using an application session key, so gateways and the network server cannot read it.
- LoRaWAN 1.1 separates network-side keys into several keys and adds improved replay protection and roaming support. Version 1.0.x remains widely deployed.

Frame layout: `MHDR | MACPayload (FHDR: DevAddr, FCtrl, FCnt, FOpts | FPort | FRMPayload) | MIC`. The LoRaWAN overhead for an uplink with no MAC options is about 13 bytes.

Maximum application payload depends on region and data rate. For EU868, it ranges from about 51 bytes at DR0 (SF12) to about 222–242 bytes at DR4–DR5, depending on repeater compatibility and spec version.

#### Adaptive Data Rate (ADR)

ADR lets the network server adjust a device's data rate and transmit power based on recent link margins. A device with a strong link moves to a lower SF (shorter airtime, less energy) and reduced power. This improves capacity and battery life. It is intended for **static or slowly moving devices**. Mobile devices (such as vehicles and robots) generally disable ADR or use a conservative fixed data rate, because link quality changes faster than ADR can converge.

#### Capacity Planning with ALOHA

LoRaWAN Class A uses unslotted ALOHA-style random access. With $G$ as the offered load (average number of transmissions overlapping within one packet time), the probability that a given packet suffers no collision on a single channel and SF is:

$$P_{success} = e^{-2G}$$

The throughput peaks at $G = 0.5$ ($S \approx 0.184$) for pure ALOHA.

**Example.** 1000 devices each send one 61.7 ms (SF7) uplink every 15 minutes on a single channel:

$$G = N\,\lambda\,T = 1000 \times \frac{1}{900\,\text{s}} \times 0.0617\,\text{s} \approx 0.0686$$



$$P_{success} = e^{-2(0.0686)} \approx 0.872$$

Spreading the same load over 3 channels gives $G \approx 0.0229$ per channel and $P_{success} \approx 0.955$. These figures ignore the capture effect, SF diversity, gateway demodulator limits, and downlink contention. They are an optimistic first-order estimate and should be validated by simulation or field measurement.

### Narrowband IoT

#### Standards and Positioning

NB-IoT was specified in 3GPP Release 13 (device category **Cat-NB1**) and extended in later releases:

- **Release 14:** Cat-NB2 (larger transport blocks and higher peak rates), positioning enhancements, multicast groundwork, and lower power class options.
- **Release 15/16:** Early Data Transmission (EDT), wake-up signal (WUS), preconfigured uplink resources (PUR), and a connection to 5G core integration.

NB-IoT is one member of the cellular IoT family. A sibling technology, **LTE-M (Cat-M1)**, offers higher throughput, mobility support, and voice (VoLTE) at wider bandwidth. NB-IoT targets the lowest cost, deepest coverage, and lowest data rates.

#### Radio Interface

| Aspect | NB-IoT characteristic |
| --- | --- |
| Carrier bandwidth | 180 kHz (one LTE Physical Resource Block) |
| Deployment modes | **In-band** (inside an LTE carrier), **guard-band** (LTE guard band), **standalone** (refarmed GSM spectrum) |
| Downlink | OFDMA, 15 kHz subcarrier spacing, 12 subcarriers, QPSK |
| Uplink | SC-FDMA. Single-tone (3.75 kHz or 15 kHz spacing) or multi-tone (3, 6, or 12 tones at 15 kHz) |
| Duplex | Half-duplex FDD |
| Peak rates | On the order of tens of kbps (Cat-NB1 roughly 25 kbps DL and 60 kbps UL). Cat-NB2 up to roughly 127 kbps DL and 159 kbps UL |
| Target MCL | 164 dB (about 20 dB better than legacy LTE) |
| Coverage enhancement | Repetitions: up to 2048 on downlink and 128 on uplink, grouped into coverage enhancement levels (CE0–CE2) |
| Latency | Seconds. 3GPP targets 10 s or less for exception reports at the MCL |

Peak rates are theoretical. Actual throughput depends on coverage level, repetition count, and scheduling, and is often far lower.

Physical channels and signals:

- **NPSS / NSSS:** narrowband primary and secondary synchronization signals.
- **NPBCH:** narrowband broadcast channel (master information block).
- **NPDCCH / NPDSCH:** downlink control and shared data channels.
- **NPRACH:** random-access channel using single-tone frequency-hopping preambles.
- **NPUSCH:** uplink shared channel (data, plus HARQ acknowledgments).

The link budget at maximum coverage is expressed as Maximum Coupling Loss: $MCL = P_{tx} - S_{rx}$. With a 23 dBm UE (power class 3) and a 164 dB target, the implied receiver sensitivity is about −141 dBm. This is derived arithmetic from the target, not a measured value.

#### Power-Saving Mechanisms

Long battery life depends on how long the device can stay in deep sleep while remaining registered with the network.

- **Power Saving Mode (PSM).** After a connection ends, the device stays reachable for a short **active timer (T3324)**, then enters deep sleep. It remains registered but unreachable until the **periodic tracking-area-update timer (T3412)** expires or the device has data to send. T3324 has a maximum around 186 minutes. Extended T3412 can reach about 413 days. The network may grant different values than requested.
- **Extended DRX (eDRX).** The device wakes at configured intervals to check for paging, with cycle lengths up to 10485.76 s (about 2.91 hours) for NB-IoT. This gives bounded downlink latency at a higher energy cost than PSM.
- **Release Assistance Indicator (RAI)** (Release 14). The device tells the network no more data is expected, so the connection can be released early.
- **Early Data Transmission (EDT)** (Release 15). Small uplink payloads are sent during random access, skipping full RRC connection setup.
- **Wake-Up Signal (WUS)** (Release 15). A low-power wake-up receiver avoids decoding paging when none is addressed to the device.
- **Preconfigured Uplink Resources (PUR)** (Release 16). Pre-allocated uplink resources allow transmission without random access.

```mermaid
stateDiagram-v2
    [*] --> RRC_Connected : attach and data transfer
    RRC_Connected --> RRC_Idle : inactivity timer expires
    RRC_Idle --> RRC_Idle : eDRX paging occasion
    RRC_Idle --> PSM : T3324 active timer expires
    PSM --> RRC_Connected : mobile originated data
    PSM --> RRC_Idle : T3412 TAU timer expires
    RRC_Idle --> RRC_Connected : paging or uplink data
```

Downlink data to a device in PSM waits until the device next wakes. Application designs must tolerate this latency.

#### Core Network Optimizations for Cellular IoT

NB-IoT uses the Cellular IoT (CIoT) EPS optimizations to avoid heavy signaling for tiny payloads:

- **Control Plane optimization.** Small user data is carried inside NAS signaling messages (Data over NAS) through the MME, with no per-device data radio bearer set up.
- **User Plane optimization.** The RRC connection is suspended and resumed rather than torn down and rebuilt, which lowers signaling for repeated reconnects.
- **SCEF and Non-IP Data Delivery (NIDD).** The Service Capability Exposure Function offers an API for delivering non-IP payloads to applications.
- **SMS over NAS** is also supported by some deployments.

Authentication uses the SIM or eSIM with standard LTE authentication and key agreement. Radio-layer encryption and integrity protection apply between the device and the network. Application-layer security (for example DTLS with CoAP, or TLS with MQTT) is still recommended for end-to-end protection, since the operator core can see unencrypted IP traffic.

Common application protocols are **CoAP** over UDP, **LwM2M** for device management and firmware update, and **MQTT**. Frameworks such as MQTT-SN reduce overhead further.

#### Configuring a Module with AT Commands

NB-IoT modules (from vendors such as Quectel, u-blox, Nordic, and Sequans) expose 3GPP-standard AT commands for network registration and power saving. Socket and TLS commands are vendor-specific. Behavior varies by module, firmware, and operator, so consult the module's AT command manual.

**Example**

```text
AT+CFUN=1                              ; full functionality
AT+CGDCONT=1,"IP","<operator.apn>"     ; define the PDP context / APN
AT+CEREG=5                             ; enable verbose EPS registration URCs
AT+CPSMS=1,,,"00111000","00001010"     ; request PSM: T3412_ext = 24 h, T3324 = 20 s
AT+CEDRXS=1,5,"0101"                   ; request eDRX (NB-S1 mode), cycle 81.92 s
AT+CEREG?                              ; check registration and granted timers
```

The timer strings encode a 3-bit unit and a 5-bit value. For `"00111000"`, unit `001` is 1 hour and value `11000` is 24, giving 24 hours. For `"00001010"`, unit `000` is 2 seconds and value `01010` is 10, giving 20 seconds. The network may reject or modify the request, so always read back the granted values.

### Comparison

| Dimension | LoRa / LoRaWAN | NB-IoT |
| --- | --- | --- |
| Spectrum | Unlicensed sub-GHz ISM (regional rules, duty cycle or dwell limits) | Licensed (in-band, guard-band, or standalone) |
| Network ownership | Private, community, or commercial operator | Mobile network operator |
| Modulation | CSS (chirp spread spectrum) | OFDMA downlink, SC-FDMA uplink |
| Channel bandwidth | 125/250/500 kHz | 180 kHz |
| Typical data rate | About 0.3–5.5 kbps (125 kHz), up to about 50 kbps at wider BW or FSK | Tens of kbps peak, much lower in deep coverage |
| Payload size | Tens to a couple hundred bytes per frame | Larger packets possible (IP-based) |
| Latency | Class A downlink only after uplink, seconds to minutes | Seconds, longer with PSM or eDRX |
| Mobility | Fine for slow movement, no handover (stateless uplinks) | Limited mobility, no connected-mode handover in Cat-NB1 |
| Downlink capacity | Limited (gateway duty cycle, Class A windows) | Better, scheduled by the operator |
| Quality of service | Best-effort, unacknowledged or confirmed | Operator-managed, more predictable |
| Device cost and complexity | Very low | Low, but requires cellular module and SIM |
| Recurring cost | Often none for private networks | Subscription per device |
| Coverage control | Deploy additional gateways where needed | Dependent on operator rollout |
| Roaming | Possible via LoRaWAN roaming and backends | Native via operator agreements |
| Firmware updates | Possible via FUOTA (multicast, fragmentation), slow | Possible via LwM2M or vendor FOTA, faster |
| Security | AES-128 (MIC and payload encryption), application-level keys | SIM-based authentication, radio-layer protection, plus optional DTLS or TLS |

### Architecture Patterns for Robotics and Automation

#### Where LPWAN Fits

LoRaWAN and NB-IoT fit the **telemetry and supervision plane** of a robotic or automated system:

- Fleet health beacons (battery state, fault codes, odometer, temperature)
- Asset and equipment tracking (carts, tools, outdoor robots, remote machinery)
- Environmental and infrastructure sensing in large sites (agriculture, utilities, mines, ports)
- Infrequent configuration changes, mode switches, or "return to base" style commands
- Backup telemetry channel when a primary Wi-Fi, 5G, or mesh link is down

They do **not** fit:

- Closed-loop motion control or servo-level feedback
- Real-time teleoperation or video
- Safety functions such as emergency stop (use dedicated safety-rated wired or wireless protocols)
- High-rate sensor streaming (lidar, camera, IMU)

#### Reference Architecture

A typical layered design:

1. **Device layer.** Microcontroller with a LoRa transceiver or NB-IoT module, a local buffer, and a sensor interface to the robot controller.
2. **Radio access.** LoRaWAN gateways (private or public) or the operator's NB-IoT cells.
3. **Network and join layer.** LoRaWAN network and join servers, or the operator core with SCEF or an IP gateway.
4. **Integration layer.** MQTT broker, HTTP webhooks, or a message queue that decodes payloads.
5. **Application layer.** Fleet management, digital twin, alerting, dashboards, and bridges into robotics middleware such as ROS 2.

#### Design Practices

- **Report by exception plus heartbeat.** Send on state change or threshold crossing, with a periodic keep-alive, instead of fixed high-rate polling.
- **Compact binary encoding.** Use bit-packed structs, CBOR, or Protocol Buffers instead of JSON on the radio link. Decode into JSON in the integration layer.
- **Idempotent and versioned messages.** Include a message type and schema version byte, and tolerate duplicate or out-of-order delivery.
- **Store and forward.** Buffer on the device during coverage gaps and send in batches when payload limits allow.
- **Duty-cycle and airtime budgeting.** Compute worst-case airtime per hour per device, then verify regulatory limits (LoRa) or data-plan caps (NB-IoT).
- **Confirmed messages sparingly.** Acknowledgments consume downlink capacity, which is scarce in LoRaWAN.
- **Command semantics.** Treat downlink commands as asynchronous requests with application-level acknowledgments and expiry times, because delivery depends on the next uplink (LoRaWAN Class A) or the next wake-up (PSM).
- **Mobile robots.** Disable ADR, choose a conservative fixed SF, and expect packet loss. Use NB-IoT only where the operator supports the needed mobility behavior.
- **Redundancy.** Where availability matters, pair LPWAN with a second path or a local fallback behavior (safe stop, return to dock).

#### Battery Life Estimation

The average current over a reporting period $T$ is:

$$I_{avg} = \frac{I_{tx}\,t_{tx} + I_{rx}\,t_{rx} + I_{sleep}\,t_{sleep}}{T}$$



$$\text{Lifetime} \approx \frac{C_{usable}}{I_{avg}}$$

**Example.** A LoRaWAN Class A sensor sends a 12-byte payload (25 bytes on air) every 15 minutes at SF10:

- $t_{tx} = 0.41$ s at $I_{tx} = 40$ mA gives 16.4 mC
- Two receive windows totaling about 0.1 s at 12 mA give 1.2 mC
- Sleep at 2 µA for about 900 s gives 1.8 mC
- Total charge per cycle is about 19.4 mC, so $I_{avg} \approx 21.6$ µA

With a 2400 mAh usable battery the theoretical lifetime is about 111,000 h, or roughly 12.7 years. [Inference] Practical lifetime is considerably shorter because of battery self-discharge, temperature extremes, joins and retries, and MAC-command traffic. Treat this as an upper bound for design comparison.

For NB-IoT, the equivalent budget must also include attach and registration energy, RRC setup, repetitions at poor coverage levels, and timer-driven wake-ups. Energy per message can vary by orders of magnitude between good and deep coverage.

### Implementation Examples

#### Payload Encoding and Decoding

A compact 6-byte robot status frame:

| Byte(s) | Field | Encoding |
| --- | --- | --- |
| 0 | Message type | uint8 |
| 1–2 | Battery voltage | uint16, big-endian, millivolts |
| 3–4 | Temperature | int16, big-endian, 0.01 °C |
| 5 | Status flags | bit0 e-stop, bit1 fault, bit2 charging |

Encoder (device-side or test tooling):

```python
import struct

def encode_status(batt_mv: int, temp_c: float, estop=False, fault=False, charging=False) -> bytes:
    flags = (estop << 0) | (fault << 1) | (charging << 2)
    return struct.pack(">BHhB", 0x01, batt_mv, round(temp_c * 100), flags)

print(encode_status(3987, 24.75, fault=True).hex())   # 010f93 09ab 02
```

Decoder in the style used by LoRaWAN network servers (The Things Stack uplink formatter). The exact function signature varies by platform and version:

```javascript
function decodeUplink(input) {
  const b = input.bytes;
  if (b.length < 6) {
    return { data: {}, errors: ["payload too short"] };
  }
  const batteryMv = (b[1] << 8) | b[2];
  let temp = (b[3] << 8) | b[4];
  if (temp & 0x8000) temp -= 0x10000;           // sign-extend int16
  return {
    data: {
      type: b[0],
      battery_v: batteryMv / 1000,
      temperature_c: temp / 100,
      estop: !!(b[5] & 0x01),
      fault: !!(b[5] & 0x02),
      charging: !!(b[5] & 0x04)
    },
    warnings: [],
    errors: []
  };
}
```

**Output** (for the bytes `01 0F 93 09 AB 02`):

```json
{ "type": 1, "battery_v": 3.987, "temperature_c": 24.75,
  "estop": false, "fault": true, "charging": false }
```

#### Bridging LPWAN Telemetry into ROS 2

A bridge node subscribes to the network server's MQTT uplink topic and republishes decoded data as a ROS 2 message. Topic names and JSON field names differ between network servers and versions, so the paths below are placeholders to adapt.

```python
import json
import threading
import paho.mqtt.client as mqtt
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import BatteryState

class LpwanBridge(Node):
    def __init__(self):
        super().__init__("lpwan_bridge")
        self.pub = self.create_publisher(BatteryState, "robot/battery", 10)
        # paho-mqtt 2.x requires the callback API version argument
        self.client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
        self.client.on_message = self.on_message
        self.client.connect("mqtt.example.local", 1883)
        self.client.subscribe("application/+/device/+/event/up")  # adapt to your NS
        self.client.loop_start()

    def on_message(self, client, userdata, msg):
        uplink = json.loads(msg.payload)
        decoded = uplink.get("object", {})            # decoded payload field varies by NS
        out = BatteryState()
        out.voltage = float(decoded.get("battery_v", float("nan")))
        out.header.stamp = self.get_clock().now().to_msg()
        self.pub.publish(out)

def main():
    rclpy.init()
    node = LpwanBridge()
    try:
        rclpy.spin(node)
    finally:
        node.client.loop_stop()
        rclpy.shutdown()
```

Because LPWAN uplinks arrive at minute-scale intervals, downstream consumers should treat this topic as a low-rate, possibly stale state estimate. Include the original uplink timestamp rather than only the bridge's receive time.

#### Firmware Updates over LPWAN

- **LoRaWAN FUOTA** uses LoRa Alliance application-layer specifications for clock synchronization, remote multicast setup, and fragmented data block transport. Updates are delivered over multicast with forward error correction and can take hours for small images, so keep images small and updates differential.
- **NB-IoT FOTA** commonly uses LwM2M firmware objects over CoAP, or vendor and operator FOTA services. Rates are higher but data plan costs and radio energy still matter.

In both cases, require signed images, a rollback-capable bootloader, and a staged rollout.

### Common Pitfalls

- **Treating LoRa and LoRaWAN as the same thing.** The PHY is proprietary, while LoRaWAN is an open specification with its own security and regional limits.
- **Ignoring duty-cycle and dwell-time rules** during design. Airtime at high SF quickly exhausts a 1% budget.
- **Relying on downlink for control.** Class A downlink is opportunistic, and NB-IoT devices in PSM are unreachable.
- **Using ADR on moving robots**, which causes unstable data-rate selection.
- **Assuming NB-IoT is available everywhere.** Coverage, supported bands, PSM and eDRX policies, and roaming agreements vary by operator and country. Verify with the specific operator.
- **Underestimating NB-IoT attach and reconnection energy** in poor coverage, where repetitions multiply airtime.
- **Skipping end-to-end application security.** Network-layer protection does not protect payloads from the operator core (NB-IoT) or a compromised network server (LoRaWAN, unless application keys are kept separate).
- **Sizing from datasheet maximums.** Range, battery life, and capacity figures are strongly deployment-dependent and should be validated in the field.

**Conclusion**

LoRa/LoRaWAN and NB-IoT occupy the same low-rate, long-range, long-life niche with different trade-offs. LoRaWAN offers private network ownership, flexible deployment, and no per-device subscription, at the cost of regulatory duty-cycle limits and constrained downlink. NB-IoT offers licensed-spectrum reliability, operator-managed coverage, and better downlink and update paths, at the cost of subscriptions and dependence on operator rollout. In robotics and automation systems, both belong on the supervision and telemetry plane, with real-time control and safety functions handled by other links.

**Related Topics**

- LoRaWAN Regional Parameters and channel plans
- LoRaWAN FUOTA (multicast, clock sync, fragmented data transport)
- LoRa Basics Station and gateway design
- LoRa-based relays and satellite LoRa
- LTE-M (Cat-M1) and comparison with NB-IoT
- 3GPP RedCap (NR-Light) and 5G massive machine-type communications
- LwM2M, CoAP, and MQTT-SN for constrained devices
- Private LoRaWAN network deployment with ChirpStack or The Things Stack
- Energy profiling and battery modeling for IoT devices
- Wi-Fi HaLow (802.11ah) and Sigfox as alternative LPWAN options
- Integrating LPWAN telemetry with ROS 2 and fleet management platforms
- Security hardening: secure elements, key provisioning, and zero-touch onboarding