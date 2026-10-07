## LPWAN Technologies (LoRaWAN, NB-IoT, LTE-M, Sigfox)


### Overview

Low-Power Wide-Area Networks (LPWAN) are wireless technologies designed for devices that send small payloads infrequently over long distances (kilometers in urban areas, tens of kilometers in line-of-sight rural areas) while running for years on batteries. They trade throughput and latency for range, link budget, battery life, and low per-device cost. In industrial settings they serve asset tracking, remote metering, condition monitoring, environmental sensing, tank-level monitoring, and utility telemetry. They are generally not suited to deterministic control loops, high-rate streaming, or hard real-time actuation.

**Key Points**

- LPWAN technologies fall into two families: **unlicensed-band, proprietary or open-MAC systems** (LoRaWAN, Sigfox) and **licensed-band, 3GPP cellular systems** (NB-IoT, LTE-M).
- The central design trade-off is **link budget versus data rate**. Higher sensitivity (a larger Maximum Coupling Loss, MCL) buys range and penetration at the cost of airtime, which in turn drives energy use, capacity, and duty-cycle constraints.
- Typical link budgets: LoRa about 150 to 165 dB, NB-IoT up to about 164 dB MCL with repetitions, LTE-M about 156 dB MCL in coverage-enhanced modes, Sigfox about 150 to 160 dB. Figures vary by region, power class, spreading factor or repetition level, and antenna.
- Industrial deployments choose a technology based on payload size, uplink/downlink needs, mobility, latency tolerance, regulatory duty-cycle limits, existing infrastructure, and the ownership model (private network versus operator service).
- Vendor, regional, and release-specific details (frequency plans, power classes, Sigfox service availability) change over time, so confirm against current specifications and operator offerings before design.

### Design Principles

#### Link Budget and Sensitivity

The link budget determines whether a signal can be decoded at the receiver:

$$L_{budget} = P_{tx} + G_{tx} + G_{rx} - S_{rx} - L_{misc}$$

where $P_{tx}$ is transmit power (dBm), $G$ are antenna gains (dBi), $S_{rx}$ is receiver sensitivity (dBm), and $L_{misc}$ covers cable, fading, and body losses. Receiver sensitivity depends on bandwidth and required SNR:

$$S_{rx} = -174 + 10\log_{10}(BW) + NF + SNR_{req}$$

with $-174$ dBm/Hz being the thermal noise density at room temperature, $BW$ in Hz, and $NF$ the noise figure in dB. Narrower bandwidth lowers the noise floor, which is why LPWANs use narrowband (Sigfox about 100 Hz, NB-IoT 180 kHz) or spread-spectrum (LoRa) signals with low or negative required SNR.

#### Energy Model

Battery life is dominated by how often the radio is on and how long each exchange takes:

$$E_{cycle} = P_{tx} T_{air} + P_{rx} T_{rx} + P_{sleep} T_{sleep}$$



$$\text{Life} \approx \frac{C_{batt} \cdot \eta}{I_{avg}}, \qquad I_{avg} = \frac{Q_{cycle}}{T_{interval}}$$

where $C_{batt}$ is capacity and $\eta$ is a derating factor for self-discharge and temperature. Because airtime scales with data rate and repetitions, the longest-range settings consume the most energy per message.

#### Technology Comparison

| Attribute | LoRaWAN | NB-IoT | LTE-M (Cat-M1) | Sigfox |
| --- | --- | --- | --- | --- |
| Spectrum | Unlicensed sub-GHz ISM (868, 915, 433, 923 MHz and others) | Licensed LTE spectrum (in-band, guard-band, standalone) | Licensed LTE spectrum (in-band) | Unlicensed sub-GHz ISM (868 MHz EU, 902 MHz US and others) |
| Modulation | CSS (chirp spread spectrum), FSK option | OFDMA DL, SC-FDMA UL (single or multi-tone) | OFDMA DL, SC-FDMA UL | UNB: DBPSK UL, GFSK DL |
| Channel bandwidth | 125/250/500 kHz | 180 kHz | 1.08 MHz (1.4 MHz carrier) | About 100 Hz UL, 600 Hz DL |
| Peak data rate | About 0.3 to 50 kbit/s (LoRa), up to 62.5 kbit/s with FSK/LR-FHSS variants differ | About 26 to 127 kbit/s UL/DL class dependent (Cat-NB1 versus NB2) | Up to about 1 Mbit/s | 100 or 600 bit/s UL, 600 bit/s DL |
| Payload | Up to about 51 to 242 bytes depending on data rate and region | Up to about 1600 bytes (IP/non-IP) | Up to IP MTU | 12 bytes UL, 8 bytes DL |
| Messages/day | Limited by duty cycle and fair-use policy of the network | Operator dependent, effectively not message-capped | Operator dependent | 140 UL, 4 DL per device (typical service tiers) |
| Latency | Seconds typical (Class A) | About 1.5 to 10 s | About 10 to 100 ms (connected mode) | Seconds |
| Mobility | Limited, no handover | Limited (cell reselection, no connected-mode handover in early releases) | Full mobility with handover | Limited |
| Voice | No | No | VoLTE supported | No |
| Ownership model | Public or private network | Operator network | Operator network | Operator (Sigfox network) |
| Link budget (MCL) | About 150 to 165 dB | Up to about 164 dB | About 156 dB | About 150 to 160 dB |
| Security | AES-128 (network and application session keys) | LTE/3GPP security (AKA, NAS/AS) | LTE/3GPP security | AES-based option, message authentication |

Figures are typical, vary with region, release, and configuration, and should be confirmed against current specifications.

### LoRa and LoRaWAN

#### Layering

LoRa is the proprietary physical layer (owned by Semtech). **LoRaWAN** is the open MAC and network architecture maintained by the LoRa Alliance that runs on top of it.

#### LoRa Physical Layer

LoRa uses **chirp spread spectrum (CSS)**: each symbol is a linear frequency sweep (chirp) whose starting offset encodes data. The key parameters are:

- **Spreading Factor (SF)**: 7 to 12. Each symbol carries SF bits and spans $2^{SF}$ chips.
- **Bandwidth (BW)**: 125, 250, or 500 kHz.
- **Coding Rate (CR)**: 4/5 to 4/8 forward error correction.

Symbol time and bit rate:

$$T_{sym} = \frac{2^{SF}}{BW}, \qquad R_b = SF \cdot \frac{BW}{2^{SF}} \cdot CR$$

Each SF increase by one roughly doubles symbol time and airtime, improves sensitivity by about 2.5 dB, and halves the data rate. Different SFs on the same channel are quasi-orthogonal, so gateways can receive several transmissions simultaneously.

| SF | Bit rate at 125 kHz, CR 4/5 | Approx. sensitivity at 125 kHz | Relative airtime |
| --- | --- | --- | --- |
| 7 | about 5.5 kbit/s | about -123 dBm | 1x |
| 8 | about 3.1 kbit/s | about -126 dBm | about 1.8x |
| 9 | about 1.8 kbit/s | about -129 dBm | about 3.2x |
| 10 | about 0.98 kbit/s | about -132 dBm | about 6x |
| 11 | about 0.54 kbit/s | about -134.5 dBm | about 11x |
| 12 | about 0.29 kbit/s | about -137 dBm | about 20x |

#### Time on Air

Packet airtime (Semtech formula, summarized):

$$T_{preamble} = (n_{preamble} + 4.25)\,T_{sym}$$



$$n_{payload} = 8 + \max\!\left(\left\lceil \frac{8\,PL - 4\,SF + 28 + 16\,CRC - 20\,IH}{4\,(SF - 2\,DE)} \right\rceil (CR + 4),\ 0\right)$$



$$T_{air} = T_{preamble} + n_{payload}\,T_{sym}$$

where $PL$ is the PHY payload in bytes, $CRC$ is 1 if the payload CRC is enabled, $IH$ is 1 for implicit header mode, $DE$ is 1 if low data rate optimization is enabled (typically SF11/SF12 at 125 kHz), and $CR$ here is the index 1 to 4 for coding rates 4/5 to 4/8.

**Example: airtime and duty-cycle calculator**

```python
import math

def lora_airtime(payload_bytes, sf=7, bw=125_000, cr=1, preamble=8,
                 crc=True, implicit_header=False, ldro=None):
    t_sym = (2 ** sf) / bw
    if ldro is None:
        ldro = t_sym > 0.016            # LDRO recommended when T_sym > 16 ms
    ih = 1 if implicit_header else 0
    de = 1 if ldro else 0
    num = 8 * payload_bytes - 4 * sf + 28 + 16 * (1 if crc else 0) - 20 * ih
    den = 4 * (sf - 2 * de)
    n_payload = 8 + max(math.ceil(num / den) * (cr + 4), 0)
    t_preamble = (preamble + 4.25) * t_sym
    return t_preamble + n_payload * t_sym

def min_interval_for_duty_cycle(t_air_s, duty=0.01):
    return t_air_s / duty

# 13-byte LoRaWAN MAC overhead + 10-byte application payload = 23 bytes PHY payload
for sf in (7, 9, 12):
    t = lora_airtime(23, sf=sf)
    print(f"SF{sf}: airtime = {t*1000:7.1f} ms, "
          f"min interval at 1% duty = {min_interval_for_duty_cycle(t):6.1f} s")
```

**Output**



```
SF7: airtime =    61.7 ms, min interval at 1% duty =    6.2 s
SF9: airtime =   205.8 ms, min interval at 1% duty =   20.6 s
SF12: airtime =  1319.9 ms, min interval at 1% duty =  132.0 s
```

Values are illustrative and depend on header mode, coding rate, and preamble length. Verify with a LoRa airtime calculator before dimensioning.

#### LoRaWAN Architecture

LoRaWAN uses a star-of-stars topology. End devices transmit to any gateway in range. Gateways forward frames to a central network server over IP backhaul. There is no per-gateway association and no handover.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>LoRaWAN Network Architecture (svg_diagram)</title>
<rect width="900" height="420" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">LoRaWAN Network Architecture (svg_diagram)</text>
<rect x="40" y="70" width="120" height="44" rx="6" fill="#e6f4ea" stroke="#15803d" />
<text x="100" y="97" text-anchor="middle" fill="#111111">End device A</text>
<rect x="40" y="170" width="120" height="44" rx="6" fill="#e6f4ea" stroke="#15803d" />
<text x="100" y="197" text-anchor="middle" fill="#111111">End device B</text>
<rect x="40" y="270" width="120" height="44" rx="6" fill="#e6f4ea" stroke="#15803d" />
<text x="100" y="297" text-anchor="middle" fill="#111111">End device C</text>
<rect x="270" y="110" width="120" height="44" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="330" y="137" text-anchor="middle" fill="#111111">Gateway 1</text>
<rect x="270" y="230" width="120" height="44" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="330" y="257" text-anchor="middle" fill="#111111">Gateway 2</text>
<rect x="500" y="170" width="140" height="60" rx="6" fill="#fff4e5" stroke="#b45309" />
<text x="570" y="196" text-anchor="middle" fill="#111111">Network Server</text>
<text x="570" y="214" text-anchor="middle" font-size="11" fill="#333333">dedupe, ADR, MAC</text>
<rect x="730" y="100" width="130" height="44" rx="6" fill="#f3e8ff" stroke="#7e22ce" />
<text x="795" y="127" text-anchor="middle" fill="#111111">Application Server</text>
<rect x="730" y="190" width="130" height="44" rx="6" fill="#f3e8ff" stroke="#7e22ce" />
<text x="795" y="217" text-anchor="middle" fill="#111111">Join Server</text>
<line x1="160" y1="92" x2="270" y2="132" stroke="#333333" stroke-width="1.5" />
<line x1="160" y1="192" x2="270" y2="140" stroke="#333333" stroke-width="1.5" />
<line x1="160" y1="192" x2="270" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="160" y1="292" x2="270" y2="258" stroke="#333333" stroke-width="1.5" />
<text x="215" y="320" text-anchor="middle" font-size="11" fill="#333333">LoRa RF</text>
<line x1="390" y1="132" x2="500" y2="190" stroke="#333333" stroke-width="1.5" />
<line x1="390" y1="252" x2="500" y2="212" stroke="#333333" stroke-width="1.5" />
<text x="445" y="285" text-anchor="middle" font-size="11" fill="#333333">IP backhaul</text>
<line x1="640" y1="185" x2="730" y2="122" stroke="#333333" stroke-width="1.5" />
<line x1="640" y1="212" x2="730" y2="212" stroke="#333333" stroke-width="1.5" />
<text x="450" y="395" text-anchor="middle" font-size="11" fill="#333333">Gateways are transparent relays. The network server deduplicates and selects the downlink gateway</text>
</svg>

#### Device Classes

| Class | Receive behavior | Downlink latency | Power | Typical use |
| --- | --- | --- | --- | --- |
| **A** | Two short RX windows after each uplink (RX1 at 1 s, RX2 at 2 s default) | Wait for next uplink | Lowest | Sensors |
| **B** | Adds scheduled ping slots synchronized by gateway beacons | Bounded by ping period | Medium | Actuators needing periodic downlink |
| **C** | Continuous receive except while transmitting | Near immediate | Highest (mains power) | Valves, controllers, displays |

#### Activation and Security

- **OTAA (Over-the-Air Activation)**: the device sends a Join Request containing DevEUI, JoinEUI (AppEUI), and DevNonce. The join server derives session keys. This is the preferred method because keys are fresh on every join.
- **ABP (Activation by Personalization)**: session keys and DevAddr are provisioned statically. It is simpler but weaker, and frame counters must be preserved across resets.
- **Keys**: LoRaWAN 1.0.x uses the root key **AppKey**. Session keys are **NwkSKey** (MIC and MAC command encryption) and **AppSKey** (application payload encryption). LoRaWAN 1.1 separates network keys (NwkKey, AppKey) and derives FNwkSIntKey, SNwkSIntKey, NwkSEncKey, and AppSKey.
- **Cryptography**: AES-128 (CMAC for the Message Integrity Code, AES-CTR-style for payload encryption). Frame counters prevent replay.

#### Adaptive Data Rate (ADR)

ADR lets the network server tune SF and transmit power per device based on observed SNR margin:

$$margin = SNR_{max} - SNR_{required}(SF) - margin_{install}$$

Each 3 dB of margin allows either one SF step down or a 2 dB TX power reduction in the common algorithm. Use ADR for static devices. Disable it for mobile devices, because history-based estimation becomes stale.

#### Regional Parameters

Frequency plans, channel counts, duty cycles, maximum EIRP, and data rates differ per region (EU868, US915, AU915, AS923, IN865, KR920, and others). EU868 imposes duty-cycle limits on sub-bands (commonly 1% per sub-band, with some sub-bands allowing 0.1% or 10%). US915 uses frequency hopping across 64 uplink channels with dwell-time limits instead of duty cycle. Check the current LoRaWAN Regional Parameters document and local regulations.

#### Capacity Considerations

LoRaWAN uses an ALOHA-like random access (no listen-before-talk in most regions), so collisions grow with load. Approximate pure-ALOHA throughput per channel and SF is limited to $G e^{-2G}$, with a maximum of about 18% of the channel time. Capacity planning therefore needs to account for:

- Number of devices times messages per hour times airtime.
- SF distribution (far devices at SF11/SF12 consume most of the airtime).
- Gateway density, with a preference for more gateways so devices can use lower SFs.
- Confirmed uplinks, which trigger downlinks and consume gateway downlink duty cycle.

#### Extensions

- **LR-FHSS**: Long Range Frequency Hopping Spread Spectrum, an uplink PHY option that improves capacity and range in newer LoRa hardware and regional parameters.
- **FUOTA**: Firmware Update Over The Air, using multicast, fragmented data block transport, and clock synchronization.
- **Multicast** groups and **Class B** beaconing.
- **Relay** (newer specification) allows devices to hop through relay nodes to reach coverage.
- **Private or public deployment**: open networks (for example community networks) or private gateways with an open-source network server (ChirpStack) or commercial platforms.

**Example: LoRaWAN Class A uplink flow**

```mermaid
sequenceDiagram
    autonumber
    participant ED as End Device
    participant GW as Gateway
    participant NS as Network Server
    participant AS as Application Server
    ED->>GW: Uplink (confirmed or unconfirmed) on a channel
    GW->>NS: Forward frame with RSSI, SNR, timestamp
    NS->>NS: MIC check, dedupe, frame counter check
    NS->>AS: Decrypted application payload via integration
    Note over ED: RX1 opens 1 s after TX end
    NS-->>GW: Downlink (ACK or MAC command) if scheduled
    GW-->>ED: Downlink in RX1 or RX2
    Note over ED: Device sleeps until next uplink
```

### NB-IoT

#### Overview

Narrowband IoT (NB-IoT) is a 3GPP LPWAN radio technology introduced in Release 13 (Cat-NB1) and enhanced in Release 14 (Cat-NB2), Release 15, and later. It occupies a **180 kHz** carrier (one LTE physical resource block) and is deployed in three modes:

- **In-band**: inside an LTE carrier's resource blocks.
- **Guard-band**: in the guard band of an LTE carrier.
- **Standalone**: in refarmed GSM spectrum.

It reuses the LTE core network (EPC) or the 5G core, with optimizations for small data.

#### Physical Layer

- **Downlink**: OFDMA with 15 kHz subcarrier spacing, QPSK only.
- **Uplink**: SC-FDMA with single-tone (3.75 kHz or 15 kHz) or multi-tone (15 kHz, 3, 6, or 12 tones) transmission, BPSK or QPSK.
- **Repetitions**: up to 128 (UL) and 2048 (DL) for coverage enhancement, which increases MCL at the cost of airtime and energy.
- **Coverage enhancement (CE) levels**: 0, 1, 2, selected using RSRP thresholds.
- **Duplex**: half-duplex FDD (HD-FDD), which allows simplified RF and lower cost.

#### Power Saving Features

| Feature | Purpose |
| --- | --- |
| **PSM (Power Saving Mode)** | Device enters deep sleep, unreachable except at timer expiry (T3412 extended TAU timer, T3324 active timer) |
| **eDRX (extended DRX)** | Extends paging cycles (up to about 10.24 s for connected-mode DRX variants and about 43 minutes for idle-mode eDRX in NB-IoT, depending on release and operator) so devices can be reached periodically |
| **Early data transmission (EDT, Rel-15)** | Sends small uplink data during random access (message 3) without a full RRC connection setup |
| **Preconfigured Uplink Resources (PUR, Rel-16)** | Transmit on preconfigured resources without random access |
| **Wake-up Signal (WUS, Rel-15)** | Lets the device skip paging monitoring when no paging is present |

Timers and maximum values depend on the 3GPP release and on the operator's configuration.

#### Data Transport

- **Control-plane CIoT EPS optimization**: small data carried in NAS messages over the signaling plane (no user-plane bearer set up).
- **User-plane CIoT optimization**: RRC suspend/resume avoids repeated connection setup.
- **Non-IP Data Delivery (NIDD)**: data delivered without IP headers, via the SCEF (Service Capability Exposure Function) or NEF in 5G, to an application server.
- **IP-based delivery** through the PGW or UPF.

#### Industrial Considerations

- **Strengths**: deep indoor and underground penetration (basements, meter pits), operator-managed reliability, licensed-spectrum interference control, global operator availability, strong security, and large device density per cell.
- **Limits**: no handover in early releases (cell reselection only), limited downlink latency when using PSM/eDRX, dependence on operator coverage and roaming agreements, and subscription costs.
- **Typical uses**: smart metering, smart city devices, industrial tank monitoring, parking, and low-rate telemetry.

**Example: NB-IoT energy estimate**

```python
def battery_life_years(capacity_mah, derating, tx_ma, tx_s, rx_ma, rx_s,
                       idle_ma, idle_s, psm_ua, interval_s):
    active_s = tx_s + rx_s + idle_s
    sleep_s = interval_s - active_s
    q_mas = tx_ma*tx_s + rx_ma*rx_s + idle_ma*idle_s + (psm_ua/1000)*sleep_s
    i_avg_ma = q_mas / interval_s
    hours = (capacity_mah * derating) / i_avg_ma
    return hours / 8760

# One 50-byte report every 6 hours, 5 Ah battery, 80% usable
years = battery_life_years(
    capacity_mah=5000, derating=0.8,
    tx_ma=120, tx_s=2.0,
    rx_ma=50,  rx_s=3.0,
    idle_ma=3, idle_s=10.0,
    psm_ua=5, interval_s=6*3600)
print(f"Estimated life: {years:.1f} years")
```

**Output**



```
Estimated life: 9.0 years
```

The current values are illustrative. Real consumption depends on coverage level, network timers, retransmissions, modem implementation, and temperature. Measure with the target modem and operator.

### LTE-M (LTE Cat-M1 / eMTC)

#### Overview

LTE-M is the 3GPP LPWAN option introduced in Release 13 (Cat-M1), with enhancements in Release 14 (Cat-M2 with wider bandwidth) and later. It operates within a **1.4 MHz** LTE narrowband (six PRBs) in-band, supports mobility, and offers considerably higher throughput and lower latency than NB-IoT.

#### Key Characteristics

- **Bandwidth**: 1.08 MHz occupied (six resource blocks) in 1.4 MHz allocation.
- **Peak rate**: roughly 1 Mbit/s with HD-FDD, higher in full-duplex or Cat-M2 modes.
- **Latency**: about 10 to 100 ms in connected mode.
- **Mobility**: full connected-mode handover, suitable for moving assets.
- **Voice**: VoLTE support, useful for alarms and wearables with voice features.
- **Coverage enhancement**: repetition modes A and B (up to 32 repetitions UL, 2048 DL in CE mode B), MCL around 156 dB.
- **Power saving**: PSM, eDRX (up to about 43 minutes in idle mode, depending on release), WUS, EDT (Release 15), and PUR (Release 16).
- **Positioning**: supports LTE positioning methods (for example OTDOA), and often combines with GNSS in trackers.

#### NB-IoT versus LTE-M Selection

| Requirement | Prefer NB-IoT | Prefer LTE-M |
| --- | --- | --- |
| Deepest indoor/underground coverage | Yes | Possible but lower margin |
| Mobility and handover | Limited | Yes |
| Latency and responsiveness | Higher latency | Lower latency |
| Firmware over the air (FOTA) | Slower | Faster, larger images feasible |
| Throughput | Low | Higher |
| Voice | No | VoLTE |
| Lowest module cost and power per message | Often | Slightly higher |
| Static meters in basements | Yes | Acceptable |
| Vehicles, trackers, wearables | Poor fit | Yes |

Operator support differs by country, so verify which technology and which bands the target operators actually offer.

### Sigfox

#### Overview

Sigfox is a proprietary **ultra-narrowband (UNB)** LPWAN that sends very small messages using about 100 Hz channels in the sub-GHz ISM band. Devices transmit without network attachment, and any base station in range may receive the message. Service availability, operator structure, and regional coverage have changed over time, so confirm current network availability and commercial status for the target region before choosing it for a new project.

#### Radio Characteristics

- **Uplink**: DBPSK at 100 bit/s (EU, RC1) or 600 bit/s (other regions), roughly 100 Hz channel width.
- **Downlink**: GFSK at 600 bit/s, in a short window opened after an uplink (device-initiated).
- **Frame**: each uplink message is transmitted three times on different frequencies (and often time-diverse), improving robustness without acknowledgement.
- **Payload**: 0 to 12 bytes uplink, 8 bytes downlink.
- **Message rate**: a common service tier allows 140 uplink and 4 downlink messages per day per device. Regulatory duty cycle (for example 1% in EU RC1) also applies.
- **Sensitivity**: approximately -142 dBm at 100 bit/s (typical figure).

#### Characteristics

| Aspect | Description |
| --- | --- |
| Access method | Random frequency and time (asynchronous), no listen-before-talk |
| Reception | Multiple base stations receive each frame, the cloud deduplicates (spatial diversity) |
| Acknowledgement | Optional downlink request, with a fixed downlink window |
| Security | Message authentication code, sequence numbers, optional payload encryption |
| Positioning | Network-based geolocation using signal-strength data across base stations (coarse accuracy) |
| Device cost | Very low, simple radio |
| Mobility | No handover, frames received wherever in coverage |

#### Industrial Fit

- **Strengths**: simple devices, long battery life, very small payloads, low cost for low-frequency telemetry.
- **Limits**: tiny payloads and message caps, limited downlink, minimal bidirectional control, vendor and ecosystem dependence.
- **Typical uses**: alarms, status beacons, simple tank or door sensors, asset presence signaling.

### Comparative Selection Framework

```mermaid
flowchart TD
    A["Define application requirements"] --> B{"Need private network or no operator dependency?"}
    B -->|Yes| C["LoRaWAN private network"]
    B -->|No| D{"Mobile assets or low latency or voice?"}
    D -->|Yes| E["LTE-M"]
    D -->|No| F{"Deep indoor or underground, static devices?"}
    F -->|Yes| G["NB-IoT"]
    F -->|No| H{"Payload 12 bytes or less, very infrequent, minimal downlink?"}
    H -->|Yes| I["Sigfox where service is available, or LoRaWAN"]
    H -->|No| J{"Large payloads or FOTA required?"}
    J -->|Yes| E
    J -->|No| C
```

#### Decision Criteria

| Criterion | Questions to ask |
| --- | --- |
| Coverage | Is there operator or gateway coverage at the device location (indoor, underground, remote)? |
| Payload and rate | Bytes per message, messages per day, burstiness |
| Downlink | Is command and control, configuration, or FOTA required? |
| Latency | Seconds, minutes, or hours acceptable? |
| Mobility | Static, nomadic, or vehicular? |
| Battery | Target life, battery capacity, replacement policy |
| Cost | Module cost, subscription, gateway CAPEX, network OPEX |
| Ownership | Own the infrastructure or rely on a provider? |
| Security | Requirement for SIM-based identity, certificates, key management |
| Regulation | Duty-cycle limits, EIRP, certification (CE, FCC, and local) |
| Lifecycle | Longevity of the technology and service in the region |

### Industrial Integration Architecture

LPWAN endpoints rarely talk to PLCs directly. A typical pattern is to terminate LPWAN at a network server or cloud platform and integrate data into the OT/IT stack through standard protocols.

```mermaid
flowchart LR
    S["Field sensors"] --> D["LPWAN end devices"]
    D -->|"LoRa RF"| GW["LoRaWAN gateways"]
    D -->|"NB-IoT / LTE-M"| CELL["Cellular network"]
    D -->|"UNB RF"| SFX["Sigfox base stations"]
    GW --> NS["Network server"]
    CELL --> CORE["Operator core or IoT platform"]
    SFX --> SFCLOUD["Sigfox cloud"]
    NS --> BR["Integration layer"]
    CORE --> BR
    SFCLOUD --> BR
    BR -->|"MQTT / AMQP / HTTPS"| BROKER["Message broker"]
    BROKER --> UNS["OPC UA server / Unified namespace"]
    UNS --> SCADA["SCADA / MES / Historian"]
    BROKER --> CLOUD["Analytics / Cloud"]
```

**Example: decoding a LoRaWAN uplink delivered over MQTT**

```python
import json
import struct
import paho.mqtt.client as mqtt

def decode_payload(b: bytes) -> dict:
    # Application format (illustrative): int16 temperature x100, uint16 pressure kPa x10, uint8 battery %
    temp_c, press_kpa, batt = struct.unpack(">hHB", b[:5])
    return {"temperature_c": temp_c / 100.0,
            "pressure_kpa": press_kpa / 10.0,
            "battery_pct": batt}

def on_message(client, userdata, msg):
    uplink = json.loads(msg.payload)
    raw = bytes.fromhex(uplink["payload_hex"])
    data = decode_payload(raw)
    data["rssi"] = uplink.get("rssi")
    data["snr"] = uplink.get("snr")
    print(msg.topic, data)

client = mqtt.Client()
client.on_message = on_message
client.connect("broker.plant.local", 1883, 60)
client.subscribe("lorawan/+/uplink")
client.loop_forever()
```

**Output (example)**



```
lorawan/tank-07/uplink {'temperature_c': 21.5, 'pressure_kpa': 101.3, 'battery_pct': 87, 'rssi': -112, 'snr': 6.5}
```

Payload layouts, topic names, and field names depend on the network server and the device profile.

### Planning and Deployment

#### Radio Planning

1. Define coverage targets and indoor/outdoor mix.
2. Compute link budgets, including fade margin and building penetration loss (commonly 10 to 25 dB for indoors, more for basements).
3. Place gateways or verify operator coverage maps and, where possible, conduct drive/walk tests with real devices.
4. Plan backhaul (Ethernet, cellular, or fiber), power backup, and surge protection for outdoor gateways.
5. Model capacity per SF/channel and per gateway for LoRaWAN, or per cell and CE level for cellular LPWAN.

Path loss estimate with a log-distance model:

$$PL(d) = PL(d_0) + 10\,n\,\log_{10}\!\left(\frac{d}{d_0}\right) + X_\sigma$$

where $n$ is the path loss exponent (about 2 in free space, 2.7 to 4 in urban or industrial environments) and $X_\sigma$ is shadowing in dB.

#### Device Design

- Minimize message size using compact binary encodings, deltas, and scaling instead of text formats.
- Use event-triggered reporting plus periodic heartbeats.
- Add jitter to timers to avoid synchronized transmissions that cause collisions.
- Implement exponential backoff on failures to avoid congestion and battery drain.
- Store-and-forward important data when connectivity is lost.
- For cellular modules, tune PSM/eDRX timers with the operator and avoid unnecessary attach cycles.
- Include a watchdog and a secure bootloader with signed firmware.

#### Antenna and RF

- Match the antenna to the band and enclosure. Detuning from nearby metal is common in industrial settings.
- Keep gateway antennas high and clear, and use low-loss cables.
- Account for the 868/915 MHz band's coexistence with other ISM users.

### Security

| Layer | LoRaWAN | NB-IoT / LTE-M | Sigfox |
| --- | --- | --- | --- |
| Device identity | DevEUI plus root keys (AppKey/NwkKey) | SIM/eSIM (IMSI, USIM keys) | Device ID plus device key (PAC for registration) |
| Authentication | Join procedure (OTAA), MIC on each frame | 3GPP AKA | Per-message authentication code |
| Confidentiality | AES-128 payload encryption (AppSKey), network-level encryption | NAS/AS ciphering | Optional payload encryption |
| Replay protection | Frame counters | Sequence numbers, 3GPP mechanisms | Sequence numbers |
| Key storage | Secure element recommended | UICC/eUICC | Secure element recommended |

**Best practices**

- Use OTAA and a unique root key per device (never reuse keys across a fleet).
- Store keys in a secure element or protected storage.
- Isolate the LPWAN network server and brokers in a network segment with controlled access from the OT network.
- Use TLS for backhaul and integrations (gateway to network server, network server to application).
- Plan key rotation, device revocation, and secure FOTA.
- For cellular devices, use private APNs and IP allow lists where available.
- Monitor for rogue gateways, replay attempts, and abnormal frame counter behavior.

### Standards and Governance

| Technology | Governing body or reference |
| --- | --- |
| LoRaWAN | LoRa Alliance (LoRaWAN specification, Regional Parameters, certification), ITU-T Y.4480 recognition |
| NB-IoT, LTE-M | 3GPP (Releases 13 and later, TS 36.xxx, TS 23.682 for NIDD, TS 24.301 NAS), GSMA for deployment guidance |
| Sigfox | Sigfox technology (proprietary), ETSI TR 103 435 describes the UNB system |
| Spectrum rules | ETSI EN 300 220 (sub-GHz SRD, EU), FCC Part 15.247 (US), regional regulators |

### Limitations and Challenges

| Challenge | Impact | Mitigation |
| --- | --- | --- |
| Duty-cycle limits (unlicensed) | Restricts messages per hour and downlink capacity | Efficient payloads, ADR, additional gateways |
| Collisions (ALOHA access) | Capacity drops with node density | Gateway densification, SF distribution, randomized transmission times |
| High latency, class A downlink | Commands wait for next uplink | Class C for powered devices, or cellular LTE-M |
| Coverage gaps | Missing data, battery drain from retries | Site surveys, repeaters/relays, additional gateways |
| Operator dependence (cellular) | Roaming, coverage, price, sunset risk | Multi-operator SIMs, eSIM, contract SLAs |
| Interference | Unlicensed band congestion | Channel planning, monitoring |
| No determinism | Unsuitable for control loops or safety functions | Use wired or deterministic wireless for control |
| Firmware update difficulty | Slow, energy-hungry | FUOTA with multicast, LTE-M for large images |
| Technology lifecycle | Network or service changes | Choose standards-based options, plan migration paths |
| Battery estimation error | Early field failures | Measure real consumption, include margin and temperature derating |

Behavior and performance depend on the region, hardware, release, deployment density, and environment, so validate with field trials.

### Validation and Troubleshooting

- **LoRaWAN**: inspect gateway packet forwarder logs and network server frame logs. Check RSSI and SNR distributions, SF usage, ADR responses, frame counter gaps, join failure patterns, and duplicate receptions across gateways. Use a spectrum analyzer or packet sniffer to find interference.
- **NB-IoT / LTE-M**: use modem AT commands to read the signal and attach state (for example `AT+CEREG?`, `AT+CSQ`, `AT+CPSMS?`, `AT+CEDRXS?`, and vendor extensions). Review RSRP, RSRQ, SINR, coverage enhancement level, attach and TAU timing, and PSM timer grants.
- **Sigfox**: review callbacks and message metadata (link quality, base station count, duplicates) on the backend.
- **Common issues**: a device left in the wrong activation mode, misconfigured regional parameters or sub-band, antenna problems, overloaded gateway downlink duty cycle, wrong PSM timers causing unreachable devices, SIM or APN misconfiguration, and clock drift affecting Class B or eDRX alignment.
- **Field testing**: log battery current with a power profiler under real network conditions, test at the edge of coverage, and test across temperature extremes.

**Example: AT command sequence for an NB-IoT modem (vendor-dependent)**

```bash
AT+CFUN=1                     # Full functionality
AT+CGDCONT=1,"IP","iot.apn"   # Define PDP context (APN is operator-specific)
AT+CPSMS=1,,,"00111000","00000101"   # Request PSM: TAU timer and active timer
AT+CEDRXS=2,5,"0101"          # Request eDRX for NB-IoT (mode and cycle encoded)
AT+CEREG?                     # Check registration state
AT+CSQ                        # Signal quality
AT+NSOCR="DGRAM",17,5000,1    # Open UDP socket (vendor-specific, for example Quectel/u-blox syntax differs)
```

Command syntax and encodings differ by module vendor and firmware. Consult the module's AT command manual.

**Conclusion**

LPWAN technologies cover the low-rate, long-range, battery-powered corner of industrial wireless communication. LoRaWAN offers flexible, privately ownable infrastructure in unlicensed spectrum. NB-IoT provides operator-managed, deep-coverage connectivity for static devices. LTE-M adds mobility, lower latency, and higher throughput. Sigfox serves ultra-low-volume messaging where its service is available. The right choice follows from payload, latency, mobility, ownership, regulation, and lifecycle needs, validated by field measurements. None of them provide the determinism needed for real-time control, so they complement rather than replace wired industrial networks, Wi-Fi, or 5G-based URLLC.

**Related Topics**

- LoRaWAN network server deployment (ChirpStack, The Things Stack) and gateway configuration
- LoRaWAN Class B beaconing and FUOTA implementation details
- LR-FHSS and LoRa relay specifications
- 3GPP Release 13 to 17 IoT enhancements (EDT, PUR, WUS, RedCap)
- NB-IoT and LTE-M PSM/eDRX tuning and battery modeling
- NIDD, SCEF/NEF, and CoAP/LwM2M for constrained devices
- eSIM/eUICC provisioning for industrial IoT fleets
- Satellite IoT (NTN NB-IoT) for remote assets
- Wi-SUN, Zigbee, Thread, and WirelessHART as alternative low-power industrial wireless options
- 5G RedCap and mMTC as the evolution path for massive IoT
- OPC UA and MQTT Sparkplug integration for LPWAN data
- Link budget and propagation modeling for industrial sites