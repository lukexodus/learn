## NB-IoT and LTE-M


### Overview

Narrowband IoT (NB-IoT) and LTE-M (Long Term Evolution for Machines, standardized by 3GPP as LTE enhanced Machine-Type Communication, eMTC) are the two **cellular Low Power Wide Area Network (LPWAN)** technologies defined by the 3rd Generation Partnership Project (3GPP). Both run in **licensed spectrum** on operator-managed networks and reuse the LTE protocol stack, core network, and security model. Both provide:

- Multi-year battery life through deep-sleep modes
- Deep coverage through repeated transmissions (coverage enhancement)
- Low-cost, low-complexity modules compared with mainstream LTE
- Operator-grade authentication through a SIM/eSIM and encrypted radio links

In Cyber-Physical Systems (CPS) and Industry 4.0, they provide wide-area connectivity for assets that are remote, dispersed, mobile, or buried in places where a private wireless network is impractical. Typical examples are utility meters, tank and silo monitors, pipeline and substation telemetry, cold-chain trackers, vending and kiosk systems, and machine-as-a-service telemetry.

Both technologies are designated by 3GPP as part of the 5G massive Machine-Type Communication (mMTC) category and continue to evolve in later releases [verify the latest release status].

**Key Points**

- NB-IoT is a 180 kHz carrier optimized for the lowest cost, deepest coverage, and static devices.
- LTE-M uses a 1.4 MHz narrowband (Cat-M1, and 5 MHz for Cat-M2) and supports mobility, voice, and higher throughput.
- Both are best-effort, operator-dependent services. Neither provides deterministic latency, and neither is suited to closed-loop control or functional-safety signaling.
- Real battery life, latency, and coverage depend on operator configuration (PSM/eDRX grants, supported releases, bands), module firmware, and radio conditions.

### Cellular LPWAN in Context

| Attribute | NB-IoT | LTE-M (Cat-M1) | LTE Cat-1 / Cat-1bis | LoRaWAN |
| --- | --- | --- | --- | --- |
| Spectrum | Licensed | Licensed | Licensed | Unlicensed sub-GHz ISM |
| Channel bandwidth | 180 kHz | 1.4 MHz | up to 20 MHz | 125-500 kHz |
| Typical peak rate | ~26-159 kbps | ~300 kbps-1 Mbps | ~10 Mbps DL / 5 Mbps UL | ~0.3-50 kbps |
| Mobility | Limited | Full handover | Full | Weak |
| Voice (VoLTE) | No | Yes | Yes | No |
| Network ownership | Operator | Operator | Operator | Private or public |
| Per-device connectivity fee | Yes | Yes | Yes | None for private networks |

LoRaWAN is an unlicensed-spectrum LPWAN protocol built on LoRa chirp-spread-spectrum modulation. It is included here as a contrast because it lets the owner run the entire network. Values in the table are typical and vary by release, operator, and implementation.

### 3GPP Standards Evolution

| Release | Approx. timing | Relevant IoT features |
| --- | --- | --- |
| Rel-12 | 2014-2015 | LTE Cat-0, Power Saving Mode (PSM) |
| Rel-13 | 2016 | eMTC (Cat-M1), NB-IoT (Cat-NB1), extended DRX (eDRX), coverage enhancement, CIoT EPS optimizations |
| Rel-14 | 2017 | Cat-M2 (5 MHz), Cat-NB2, positioning improvements, higher TBS, 2 HARQ processes for NB-IoT, additional power classes, non-anchor carrier paging/random access |
| Rel-15 | 2018 | Early Data Transmission (EDT), Wake-Up Signal (WUS), NB-IoT TDD, further latency and power reductions |
| Rel-16 | 2020 | Preconfigured Uplink Resources (PUR), connection to the 5G Core, coexistence with 5G NR, relaxed measurement for stationary devices |
| Rel-17 / Rel-18 | 2022-2024 | NB-IoT/LTE-M over non-terrestrial networks (satellite), NR RedCap (reduced-capability 5G NR devices) and enhanced RedCap (eRedCap) as a bridge from LTE-M and Cat-1 to 5G NR |

Release attribution and the exact feature split vary by source, and operator or module support lags the standard, often by years [verify against 3GPP specifications and module datasheets].

### NB-IoT Radio Fundamentals

#### Carrier and Deployment Modes

An NB-IoT carrier occupies one LTE Physical Resource Block (PRB): 180 kHz, made of 12 subcarriers at 15 kHz spacing. Three deployment modes exist:

- **In-band:** uses a PRB inside a normal LTE carrier.
- **Guard-band:** uses the unused guard band at the edge of an LTE carrier.
- **Standalone:** uses a dedicated 200 kHz channel, for example refarmed GSM spectrum.

The downlink uses OFDMA with 15 kHz subcarriers. The uplink uses SC-FDMA and supports **single-tone** transmission (3.75 kHz or 15 kHz) and **multi-tone** transmission (3, 6, or 12 tones at 15 kHz). Single-tone uplink concentrates transmit power into a narrow bandwidth, which raises the power spectral density and extends range. NB-IoT is FDD half-duplex (Type B), so a device does not transmit and receive at the same time. Support for a single receive antenna keeps modules cheap.

#### Channels and Signals

| Channel / signal | Direction | Purpose |
| --- | --- | --- |
| NPSS / NSSS | DL | Narrowband primary and secondary synchronization, cell identity |
| NPBCH | DL | Master Information Block (MIB-NB) |
| NPDCCH | DL | Downlink control information (scheduling grants) |
| NPDSCH | DL | User data, system information, paging, random-access response |
| NRS | DL | Narrowband reference signal |
| NPRACH | UL | Random access (single-tone, 3.75 kHz spacing, frequency hopping) |
| NPUSCH Format 1 / 2 | UL | Data / HARQ acknowledgment |
| NWUS | DL | Wake-up signal (Rel-15 and later) |

#### UE Categories

| Category | Release | Peak DL | Peak UL | Notes |
| --- | --- | --- | --- | --- |
| Cat-NB1 | Rel-13 | ~26 kbps | ~66 kbps | 1 HARQ process, 23/20 dBm power classes |
| Cat-NB2 | Rel-14 | ~127 kbps | ~159 kbps | Larger transport blocks, 2 HARQ processes, a 14 dBm class |

Peak figures are physical-layer headline values. Application goodput is much lower, particularly with repetitions.

#### Coverage Enhancement Through Repetition

NB-IoT meets its 164 dB Maximum Coupling Loss (MCL) target by repeating each transmission. The receiver combines the repeats, which raises the effective signal-to-noise ratio (SNR). Downlink repetitions go up to 2048 and uplink repetitions up to 128. A device is assigned a **Coverage Enhancement (CE) level** (0, 1, or 2) based on measured signal strength, which sets its repetition range for random access and data. A device in CE level 2 may spend ten times more airtime and energy per message than one in CE level 0.

### LTE-M (eMTC) Radio Fundamentals

#### Narrowband Operation and Categories

LTE-M devices operate inside a standard LTE carrier but only decode a **narrowband of 6 PRBs (1.4 MHz)** at a time. They retune between narrowbands and can use frequency hopping for diversity. It supports FDD (half- or full-duplex) and TDD.

| Category | Release | Bandwidth | Peak DL / UL | Notes |
| --- | --- | --- | --- | --- |
| Cat-0 | Rel-12 | 20 MHz (reduced complexity) | ~1 Mbps | Early step, rarely deployed [verify] |
| Cat-M1 | Rel-13 | 1.4 MHz | ~1 Mbps headline; lower in half-duplex FDD | Mainstream LTE-M |
| Cat-M2 | Rel-14 | 5 MHz | ~4 Mbps DL / ~7 Mbps UL | Higher rate, firmware/FOTA friendly |

LTE-M channels are the LTE equivalents (PSS/SSS, PBCH, **MPDCCH** for control, PDSCH, PUSCH, PUCCH, PRACH) restricted to the narrowband.

#### Coverage Enhancement Modes

- **CE Mode A:** few or no repetitions, intended for moderate coverage and higher throughput.
- **CE Mode B:** many repetitions (up to 2048 downlink and 128 uplink for data channels), intended for poor coverage and trading throughput for range.

LTE-M reaches an MCL of roughly 155.7 dB, about 13 dB better than legacy LTE (142.7 dB) but less than NB-IoT's 164 dB.

#### Mobility, Voice, and Positioning

Unlike NB-IoT, LTE-M supports connected-mode handover, so it suits vehicles, containers, and wearables. It also supports Voice over LTE (VoLTE), which suits alarm panels, lone-worker devices, and intercoms. It supports positioning through observed time difference of arrival (OTDOA) and network-assisted GNSS. Operator support for these features varies.

### Side-by-Side Comparison

| Attribute | NB-IoT | LTE-M |
| --- | --- | --- |
| Bandwidth | 180 kHz | 1.4 MHz (Cat-M1), 5 MHz (Cat-M2) |
| Peak rate (headline) | 26-159 kbps | ~1 Mbps (Cat-M1), 4-7 Mbps (Cat-M2) |
| Maximum coupling loss | ~164 dB | ~156 dB |
| Latency | Seconds typical (design target below 10 s at worst-case coverage) | Tens to hundreds of milliseconds when connected [Inference] |
| Connected-mode mobility | Limited (cell reselection and re-establishment) | Full handover |
| Voice (VoLTE) | No | Yes |
| Positioning | OTDOA (Rel-14 and later) | OTDOA, GNSS assistance |
| Module cost and complexity | Lowest | Low to moderate |
| Typical TX peak current | ~100-250 mA at 23 dBm [varies by module] | ~100-300 mA [varies by module] |
| Typical fit | Static, deep-indoor or underground, very low rate | Mobile, moderate rate, voice, frequent FOTA |

Regional ecosystems differ. Some operators and countries have standardized on NB-IoT, others on LTE-M, and some support both. Confirm band and technology support for each country of operation before choosing [verify current operator support].

### Network Architecture

NB-IoT and LTE-M devices attach to an operator's **eNodeB** (or ng-eNB when the 5G Core is used) and share the core network with other cellular traffic. The core provides authentication, mobility, session management, and routing to the customer's application.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="100%" role="img">
<title>Cellular LPWAN Architecture for NB-IoT and LTE-M (svg_diagram)</title>
<rect width="900" height="440" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Cellular LPWAN Architecture for NB-IoT and LTE-M (svg_diagram)</text>
<text x="110" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Devices (UE)</text>
<text x="340" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Radio Access</text>
<text x="575" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Core Network</text>
<text x="800" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Application Layer</text>
<rect x="20" y="72" width="180" height="50" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="110" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">NB-IoT water meter</text>
<text x="110" y="111" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Cat-NB1/NB2, PSM</text>
<rect x="20" y="142" width="180" height="50" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="110" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">NB-IoT tank sensor</text>
<text x="110" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Deep coverage, CE level 2</text>
<rect x="20" y="212" width="180" height="50" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="110" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">LTE-M asset tracker</text>
<text x="110" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Cat-M1, eDRX, mobile</text>
<rect x="20" y="282" width="180" height="50" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="110" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">LTE-M industrial gateway</text>
<text x="110" y="321" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Cat-M1/M2, VoLTE</text>
<rect x="260" y="110" width="160" height="170" rx="6" fill="#e9f7ef" stroke="#1e7a4a" />
<text x="340" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">eNodeB / ng-eNB</text>
<text x="340" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">NB-IoT carrier (180 kHz)</text>
<text x="340" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">LTE-M narrowbands (1.4 MHz)</text>
<text x="340" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Repetition-based</text>
<text x="340" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">coverage enhancement</text>
<rect x="470" y="66" width="210" height="300" rx="8" fill="none" stroke="#999999" stroke-dasharray="5,4" />
<text x="575" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#777777">4G EPC or 5G Core (operator)</text>
<rect x="485" y="90" width="180" height="56" rx="6" fill="#f4f4f4" stroke="#555555" />
<text x="575" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">MME / AMF</text>
<text x="575" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">NAS, CIoT optimizations</text>
<rect x="485" y="158" width="180" height="56" rx="6" fill="#f4f4f4" stroke="#555555" />
<text x="575" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SGW + PGW / UPF</text>
<text x="575" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">IP data path</text>
<rect x="485" y="226" width="180" height="56" rx="6" fill="#f4f4f4" stroke="#555555" />
<text x="575" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SCEF / NEF</text>
<text x="575" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Non-IP delivery, exposure</text>
<rect x="485" y="294" width="180" height="56" rx="6" fill="#f4f4f4" stroke="#555555" />
<text x="575" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">HSS / UDM</text>
<text x="575" y="336" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Subscription, PSM/eDRX policy</text>
<rect x="720" y="118" width="160" height="66" rx="6" fill="#fdecec" stroke="#a33a3a" />
<text x="800" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">IoT Platform</text>
<text x="800" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">LwM2M / CoAP / MQTT</text>
<rect x="720" y="214" width="160" height="56" rx="6" fill="#fff6e5" stroke="#b9770e" />
<text x="800" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SCADA / MES / Historian</text>
<text x="800" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">OPC UA, Sparkplug B</text>
<rect x="720" y="300" width="160" height="56" rx="6" fill="#fff6e5" stroke="#b9770e" />
<text x="800" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cloud Analytics</text>
<text x="800" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Digital twin, ML</text>
<line x1="200" y1="97" x2="260" y2="140" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="200" y1="167" x2="260" y2="160" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="200" y1="237" x2="260" y2="200" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="200" y1="307" x2="260" y2="225" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="420" y1="160" x2="485" y2="118" stroke="#555555" stroke-width="2" marker-end="url(#arrc)" />
<line x1="420" y1="200" x2="485" y2="186" stroke="#555555" stroke-width="2" marker-end="url(#arrc)" />
<line x1="665" y1="186" x2="720" y2="150" stroke="#555555" stroke-width="2" marker-end="url(#arrc)" />
<line x1="665" y1="254" x2="720" y2="170" stroke="#555555" stroke-width="2" marker-end="url(#arrc)" />
<line x1="800" y1="184" x2="800" y2="214" stroke="#555555" stroke-width="2" marker-end="url(#arrc)" />
<line x1="800" y1="270" x2="800" y2="300" stroke="#555555" stroke-width="2" marker-end="url(#arrc)" />
<line x1="20" y1="396" x2="50" y2="396" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<text x="58" y="400" font-family="Arial, sans-serif" font-size="11" fill="#333333">Radio link (licensed spectrum)</text>
<line x1="260" y1="396" x2="290" y2="396" stroke="#555555" stroke-width="2" />
<text x="298" y="400" font-family="Arial, sans-serif" font-size="11" fill="#333333">Operator transport / IP</text>
<text x="20" y="424" font-family="Arial, sans-serif" font-size="11" fill="#333333">IP data uses the SGW/PGW or UPF path; non-IP data uses the SCEF/NEF path.</text>
</svg>

**Components**

- **User Equipment (UE):** a module (NB-IoT, LTE-M, or dual-mode) plus a Universal Integrated Circuit Card (UICC) or embedded eUICC (eSIM) holding the subscription credentials.
- **eNodeB / ng-eNB:** the base station, which schedules radio resources and applies repetitions according to the device's CE level.
- **MME / AMF:** Non-Access Stratum (NAS) signaling, registration, tracking-area updates, paging, and security. It also negotiates PSM and eDRX timers with the device.
- **SGW + PGW / UPF:** the IP user-plane path to the internet, a private APN, or a VPN.
- **SCEF / NEF:** the Service Capability Exposure Function (4G) or Network Exposure Function (5G), which carries **non-IP data delivery** and exposes network capabilities through APIs to the application.
- **HSS / UDM:** the subscription database, which holds credentials and policy.
- **IoT platform:** the application endpoint, typically a device-management and ingestion service speaking Lightweight M2M (LwM2M), CoAP, MQTT, or HTTP.

#### Cellular IoT Data Paths

3GPP defines **Cellular IoT (CIoT) EPS optimizations** that shorten signaling for small, infrequent messages:

- **Control Plane optimization:** small data is carried inside NAS messages through the MME, with no radio bearer setup. It is efficient for very small payloads and supports non-IP delivery. Only NAS security protects the data in this mode.
- **User Plane optimization:** the radio connection is *suspended and resumed* (RRC Suspend/Resume) instead of fully released and re-established. This is efficient for repeated or larger exchanges and uses conventional IP bearers.
- **Non-IP Data Delivery (NIDD):** payloads travel without IP headers, either through the SCEF/NEF or a PGW-based option. This saves header overhead but requires operator support and an application interface to the exposure function.

Support for each path is operator-dependent and should be confirmed during onboarding.

### Power Saving Features

Battery life comes from keeping the radio off as much as possible. 3GPP provides several mechanisms.

| Feature | Purpose | Notes |
| --- | --- | --- |
| **PSM** (Power Saving Mode) | Device sleeps and is unreachable except at its wake events | Controlled by timers T3324 (active) and T3412 (extended periodic TAU) |
| **eDRX** (extended Discontinuous Reception) | Longer paging cycles so the device is reachable at defined times | Trades downlink latency for battery life |
| **EDT** (Early Data Transmission) | Carries data in random-access messages and skips full RRC setup | Release 15 and later, network-dependent |
| **WUS** (Wake-Up Signal) | Lets a device skip decoding paging occasions unless signaled | Release 15 and later |
| **PUR** (Preconfigured Uplink Resources) | Uplink transmission without random access, for static devices with valid timing advance | Release 16 and later |
| **RAI** (Release Assistance Indication) | Device tells the network no more data is expected so the connection can be released early | Reduces tail energy |

#### PSM and eDRX Parameters

| Parameter | NB-IoT | LTE-M |
| --- | --- | --- |
| PSM active timer T3324 | 2 s to 186 min | 2 s to 186 min |
| Extended periodic TAU timer T3412 | Up to ~413 days | Up to ~413 days |
| eDRX cycle (idle mode) | 20.48 s to 10485.76 s (~2.9 h) | 5.12 s to 2621.44 s (~43.7 min) |

The network may grant values different from those the device requests. The granted values are returned to the device and can be read with the `+CEREG` status report. Some networks restrict or disable PSM or eDRX.

#### Device Power States

```mermaid
stateDiagram-v2
    [*] --> Attach
    Attach --> Connected : registration complete
    Connected --> IdleEDRX : RRC release
    IdleEDRX --> Connected : paging or uplink data
    IdleEDRX --> PSM : T3324 expires
    PSM --> Connected : uplink data or T3412 expires
```

While in PSM, the device remains registered but is **unreachable** for downlink. Commands to a sleeping device wait until the next wake event. Idle eDRX reduces this delay at the cost of more energy.

#### Typical Reporting Cycle

```mermaid
sequenceDiagram
    participant D as Device
    participant E as eNodeB
    participant C as Core Network
    participant A as IoT Platform
    Note over D: Wakes from PSM on timer or sensor event
    D->>E: Random access preamble
    E-->>D: Random access response
    D->>E: RRC connection request or resume
    E-->>D: RRC setup
    D->>C: Uplink data over user plane or NAS
    C->>A: Forward payload as IP or non-IP
    A-->>C: Optional downlink command or ack
    C-->>D: Downlink delivery
    E-->>D: RRC release after inactivity
    Note over D: Active timer T3324 runs in idle
    Note over D: T3324 expires and PSM begins
```

#### Timer Encoding Example

PSM timers use the 8-bit GPRS timer formats of 3GPP TS 24.008: three unit bits followed by a five-bit multiplier. The following helper selects the smallest unit that fits the request.

```python
import math

T3324_UNITS = [(0b000, 2), (0b001, 60), (0b010, 360)]           # 2 s, 1 min, 6 min
T3412X_UNITS = [(0b011, 2), (0b100, 30), (0b101, 60), (0b000, 600),
                (0b001, 3600), (0b010, 36000), (0b110, 1_152_000)]

def encode_timer(seconds, units):
    for bits, unit_s in units:
        value = math.ceil(seconds / unit_s)
        if 1 <= value <= 31:
            return format((bits << 5) | value, "08b"), value * unit_s
    raise ValueError("value out of range")

for req in (20, 180):
    bits, actual = encode_timer(req, T3324_UNITS)
    print(f"T3324 {req} s -> {bits} ({actual} s)")
for req in (86400, 604800):
    bits, actual = encode_timer(req, T3412X_UNITS)
    print(f"T3412 {req} s -> {bits} ({actual} s)")
```

**Output**

```plaintext
T3324 20 s -> 00001010 (20 s)
T3324 180 s -> 00100011 (180 s)
T3412 86400 s -> 00111000 (86400 s)
T3412 604800 s -> 01010001 (612000 s)
```

A one-week request is rounded up to 170 hours because the encoding offers only 10-hour steps at that scale.

### Link Budget and Coverage

**Maximum Coupling Loss (MCL)** is the largest path loss at which a link still meets its performance target:

$$MCL = P_{tx} - S_{min}, \qquad S_{min} = N + SNR_{req}$$

where $P_{tx}$ is the transmit power, $S_{min}$ is the minimum detectable signal, and $N$ is the receiver noise floor:

$$N = -174 + 10\log_{10}(B) + NF$$

with bandwidth $B$ in Hz and noise figure $NF$ in dB. Repetitions raise the effective SNR. With ideal combining the gain is bounded by:

$$G_{rep} \le 10\log_{10}(N_{rep})$$

Real combining gain is lower than this because of channel estimation loss and fading [Inference. Validate with field measurements].

```python
import math

def noise_floor_dbm(bw_hz, nf_db=3.0):
    return -174 + 10 * math.log10(bw_hz) + nf_db

for label, bw in (("3.75 kHz", 3_750), ("15 kHz", 15_000),
                  ("180 kHz", 180_000), ("1.08 MHz", 1_080_000)):
    print(f"{label}: {noise_floor_dbm(bw):.1f} dBm")

p_tx_dbm, mcl_db = 23, 164
s_min = p_tx_dbm - mcl_db
print(f"Required SNR: {s_min - noise_floor_dbm(3_750):.1f} dB")

for r in (1, 8, 32, 128, 2048):
    print(f"repetitions={r:4d}: ideal combining gain <= {10 * math.log10(r):5.2f} dB")
```

**Output**

```plaintext
3.75 kHz: -135.3 dBm
15 kHz: -129.2 dBm
180 kHz: -118.4 dBm
1.08 MHz: -110.7 dBm
Required SNR: -5.7 dB
repetitions=   1: ideal combining gain <=  0.00 dB
repetitions=   8: ideal combining gain <=  9.03 dB
repetitions=  32: ideal combining gain <= 15.05 dB
repetitions= 128: ideal combining gain <= 21.07 dB
repetitions=2048: ideal combining gain <= 33.11 dB
```

The narrow 3.75 kHz uplink tone lowers the noise floor by about 17 dB relative to a 180 kHz carrier, which is why single-tone transmission underpins NB-IoT's deep-coverage figures. Repetition counts are limited by the standard (uplink 128, downlink 2048).

**Practical coverage notes**

- Basements, meter pits, and metal enclosures can add 20-40 dB of penetration loss, so the achieved coverage is limited by antenna efficiency and enclosure design as much as by the module.
- Antenna placement and tuning often matter more than modem choice. Test the final enclosure, not just the module on a bench.
- Coverage depends on operator site density and band. 700-900 MHz bands penetrate better than 1800-2100 MHz bands.

### Throughput, Airtime, and Latency

#### Airtime and Repetitions

NB-IoT uplink data (NPUSCH Format 1) is scheduled in **Resource Units (RUs)**. The duration of one RU depends on the tone configuration:

| Tones | Subcarrier spacing | RU duration |
| --- | --- | --- |
| 1 | 3.75 kHz | 32 ms |
| 1 | 15 kHz | 8 ms |
| 3 | 15 kHz | 4 ms |
| 6 | 15 kHz | 2 ms |
| 12 | 15 kHz | 1 ms |

The transmission time for a transport block is:

$$T_{UL} = N_{RU} \cdot N_{rep} \cdot T_{RU}$$

The number of RUs $N_{RU}$ follows from the transport block size and modulation and coding scheme in the 3GPP tables. The following code uses illustrative values.

```python
RU_MS = {(1, 3.75): 32, (1, 15): 8, (3, 15): 4, (6, 15): 2, (12, 15): 1}

def ul_time_ms(tones, scs_khz, n_ru, n_rep):
    return n_ru * n_rep * RU_MS[(tones, scs_khz)]

for tones, scs, n_ru, rep in ((12, 15, 4, 1), (1, 15, 4, 1),
                              (1, 15, 4, 16), (1, 3.75, 4, 16)):
    t = ul_time_ms(tones, scs, n_ru, rep)
    print(f"{tones} tone(s) @ {scs} kHz, N_RU={n_ru}, N_rep={rep}: {t:.0f} ms")
```

**Output**

```plaintext
12 tone(s) @ 15 kHz, N_RU=4, N_rep=1: 4 ms
1 tone(s) @ 15 kHz, N_RU=4, N_rep=1: 32 ms
1 tone(s) @ 15 kHz, N_RU=4, N_rep=16: 512 ms
1 tone(s) @ 3.75 kHz, N_RU=4, N_rep=16: 2048 ms
```

The same payload can take 4 ms or 2 s of airtime depending on coverage conditions, and transmit energy scales with airtime. The calculation ignores scheduling delays, control-channel time, and HARQ retransmissions.

#### Latency

- **Uplink from deep sleep:** a device waking from PSM must perform random access and RRC setup (or resume) before sending, which typically takes from hundreds of milliseconds to several seconds, depending on coverage and release features.
- **Downlink to a sleeping device:** the message waits for the next wake event (T3412 expiry, an uplink, or an eDRX paging window). This can be minutes to hours.
- **Connected mode:** LTE-M typically responds in tens to a few hundred milliseconds [Inference. Varies by operator]. NB-IoT responses commonly take seconds.

A design that needs an immediate command to a battery device must use eDRX with an acceptable paging window, accept higher energy use, or move to a different technology.

#### FOTA Planning Example

Firmware-over-the-air (FOTA) cost depends strongly on coverage. The following assumes illustrative goodput values and a 40 mA receive current, and ignores protocol overhead, retransmissions, and power management.

```python
image_bytes = 256 * 1024
bits = image_bytes * 8
rx_ma = 40

cases = {"NB-IoT, good coverage (20 kbps)": 20_000,
         "NB-IoT, deep coverage (1 kbps)": 1_000,
         "LTE-M (200 kbps)": 200_000}
for name, bps in cases.items():
    t = bits / bps
    mah = rx_ma * t / 3600
    print(f"{name}: {t:.1f} s ({t / 60:.1f} min), {mah:.2f} mAh")
```

**Output**

```plaintext
NB-IoT, good coverage (20 kbps): 104.9 s (1.7 min), 1.17 mAh
NB-IoT, deep coverage (1 kbps): 2097.2 s (35.0 min), 23.30 mAh
LTE-M (200 kbps): 10.5 s (0.2 min), 0.12 mAh
```

Goodput values here are assumptions [Inference]. Real transfers are longer, and the cost of a firmware update in deep coverage can equal months of normal telemetry energy. Use delta updates, compression, signed images, and resumable downloads.

### Battery Life Estimation

Average current over a reporting cycle is:

$$\bar{I} = \frac{I_{tx}T_{tx} + I_{rx}T_{rx} + I_{idle}T_{idle} + I_{sleep}T_{sleep}}{T_{period}}$$



$$\text{Life (years)} = \frac{C_{batt} \cdot \eta}{\bar{I} \cdot 8766}$$

where $C_{batt}$ is the capacity in mAh and $\eta$ is a derating factor for temperature, self-discharge, and pulse-current effects.

```python
def battery_life_years(capacity_mah, derate, period_s, tx, rx, idle, sleep_ua):
    # tx, rx, idle are (current_mA, duration_s)
    active_s = tx[1] + rx[1] + idle[1]
    charge_mas = (tx[0] * tx[1] + rx[0] * rx[1] + idle[0] * idle[1]
                  + (sleep_ua / 1000) * (period_s - active_s))
    i_avg_ma = charge_mas / period_s
    return capacity_mah * derate / i_avg_ma / 8766, i_avg_ma

scenarios = {
    "A: daily, good coverage":  (86400, (180, 0.5), (40, 2.5), (3, 10)),
    "B: hourly, good coverage": (3600,  (180, 0.5), (40, 2.5), (3, 10)),
    "C: hourly, deep coverage": (3600,  (200, 4.0), (45, 10.0), (3, 10)),
}
SHELF_LIFE_CAP_Y = 15
for name, (period, tx, rx, idle) in scenarios.items():
    years, i_avg = battery_life_years(5000, 0.8, period, tx, rx, idle, 3)
    print(f"{name}: avg {i_avg * 1000:.1f} uA, calculated {years:.1f} y, "
          f"practical <= {min(years, SHELF_LIFE_CAP_Y):.1f} y")
```

**Output**

```plaintext
A: daily, good coverage: avg 5.5 uA, calculated 82.3 y, practical <= 15.0 y
B: hourly, good coverage: avg 64.1 uA, calculated 7.1 y, practical <= 7.1 y
C: hourly, deep coverage: avg 358.5 uA, calculated 1.3 y, practical <= 1.3 y
```

All three scenarios assume a 5000 mAh cell derated by 0.8 and a 3 µA module sleep current. The calculated figure for scenario A is a mathematical result, not a prediction, because battery self-discharge and shelf life dominate. The same device that lasts years at one report per day lasts about a year if it reports hourly from deep coverage.

**Factors that shorten real battery life**

- Sensor and microcontroller current during measurement and wake-up (excluded above)
- Cold temperatures and battery passivation, especially with lithium thionyl chloride cells under pulse load
- Registration retries, network reselection, and signaling storms after outages
- Operators that refuse PSM or grant short timers, which forces frequent TAU
- Application keep-alives and TCP or TLS handshakes that wake the radio unnecessarily

Validate with a power profiler across the full temperature range and a long-duration test.

### Application Protocols and Payload Design

#### Protocol Choices

| Protocol | Fit | Notes |
| --- | --- | --- |
| **UDP + CoAP** | Excellent | Lightweight binary request/response, designed for constrained devices (RFC 7252) |
| **LwM2M** | Excellent | Open Mobile Alliance device-management and data-model standard built on CoAP; supports queue mode for sleeping devices and FOTA objects |
| **MQTT / MQTT-SN** | Good with care | Persistent TCP sessions conflict with PSM and NAT timeouts; MQTT-SN over UDP is lighter |
| **HTTP/HTTPS** | Poor | Verbose headers and TLS handshakes cost airtime and energy |
| **Non-IP (NIDD)** | Efficient | Needs operator and application-interface support |

Operator NAT bindings for idle UDP flows commonly expire after tens of seconds to hours depending on the operator [varies]. A device that sleeps for hours will therefore often use a new source port on its next uplink. Design for stateless or resumable sessions: DTLS Connection ID (RFC 9146) or session resumption, and LwM2M registration updates.

#### Header Overhead

Every byte costs airtime, especially at high repetition levels. The following compares overhead for a 20-byte application payload under assumed header sizes (IPv4 20 B, UDP 8 B, CoAP about 12 B including header, token, and options, and DTLS 1.2 record overhead of 29 B with AES-128-CCM-8).

```python
payload = 20
stacks = {
    "UDP/IPv4": 20 + 8,
    "CoAP/UDP/IPv4": 20 + 8 + 12,
    "CoAP/DTLS 1.2/UDP/IPv4": 20 + 8 + 29 + 12,
}
for name, overhead in stacks.items():
    total = payload + overhead
    print(f"{name}: {total} B on the wire, efficiency {payload / total * 100:.1f}%")
```

**Output**

```plaintext
UDP/IPv4: 48 B on the wire, efficiency 41.7%
CoAP/UDP/IPv4: 60 B on the wire, efficiency 33.3%
CoAP/DTLS 1.2/UDP/IPv4: 89 B on the wire, efficiency 22.5%
```

Overheads are assumptions [Inference]. DTLS handshakes add several kilobytes unless sessions are resumed. Header compression (ROHC) may be available depending on release and network [verify], and the radio layers add their own small headers. Where payloads are tiny, non-IP delivery or compact binary encodings (CBOR, packed structs) reduce airtime.

#### Compact Payload Example

```python
import struct

def encode(msg_type, temp_c, level_pct, batt_mv, flags):
    return struct.pack(">BhBHB", msg_type, int(temp_c * 100), level_pct, batt_mv, flags)

def decode(b):
    t, temp, lvl, batt, flags = struct.unpack(">BhBHB", b)
    return {"type": t, "temp_c": temp / 100, "level_pct": lvl,
            "battery_mv": batt, "flags": flags}

frame = encode(1, 21.37, 64, 3580, 0)
print(len(frame), "bytes")
print(decode(frame))
```

**Output**

```plaintext
7 bytes
{'type': 1, 'temp_c': 21.37, 'level_pct': 64, 'battery_mv': 3580, 'flags': 0}
```

### Security

**Network layer**

- **SIM-based authentication:** devices authenticate to the network with keys held in the UICC or eUICC (EPS-AKA in 4G, 5G-AKA in 5G), and the network authenticates to the device.
- **Encryption and integrity:** NAS signaling is always protected. With User Plane optimization, Access Stratum security protects the radio link. With Control Plane optimization, only NAS security protects the data [verify against the configured mode].
- **eSIM management:** GSMA eSIM IoT specifications (SGP.31/SGP.32) define remote subscription profile management for IoT devices. Adoption varies by vendor and operator [verify].

**Application layer**

- Do not rely on the cellular link alone. Use DTLS or OSCORE (Object Security for Constrained RESTful Environments, RFC 8613) for end-to-end protection between the device and the application server, especially when traffic crosses the operator core.
- Use per-device credentials, hardware key storage (secure element) where feasible, and signed firmware with rollback protection.

**Network isolation**

- Use a **private APN** with a VPN or private connectivity (IPsec, leased line) between the operator and the plant network, and avoid public IP addresses on devices.
- Map the cellular zone into IEC 62443 zones and conduits, and keep cellular devices outside control networks unless a firewall or data diode mediates the traffic.
- Restrict SIMs to approved IMEIs where the operator offers it, and set data caps and alerts to catch stolen-SIM abuse.

**Threats to plan for**

- Radio jamming and rogue base stations cannot be prevented cryptographically, so provide redundancy and local alarms.
- Battery-drain attacks (forcing a device to wake repeatedly) and signaling floods are DoS vectors.
- Physical SIM theft is mitigated by eSIM soldered form factors and IMEI locking.

Security properties vary by implementation and operator configuration.

### Deployment Models

| Model | Description | Considerations |
| --- | --- | --- |
| **Public operator service** | SIM and data plan from a mobile operator | Fast to deploy, global roaming possible, per-device fees, operator-controlled features |
| **Private APN / dedicated core** | Operator provides an isolated APN, static IPs, and VPN | Better security and routing control |
| **Multi-operator connectivity platform** | An IoT connectivity provider aggregates several networks | Improves coverage and resilience; one SIM management plane |
| **Private cellular with licensed or local spectrum** | Enterprise-operated LTE/5G network that may support LTE-M or NB-IoT | Rare for LPWAN specifically. Depends on regulation, spectrum availability, and equipment support [verify] |

**Regulatory and certification notes**

- Modules need regional certification (for example FCC, CE/RED) and often GCF or PTCRB plus operator-specific approval. Pre-certified modules reduce effort but not entirely.
- Roaming for NB-IoT and LTE-M is less uniformly available than for standard LTE, and PSM or eDRX behavior while roaming may differ [verify with the connectivity provider].
- Band support is fragmented, so choose a module that covers the bands of every target country.

### Module Bring-Up Example

The following AT command sequence follows the generic 3GPP TS 27.007 command set. Annotations after `//` are explanatory and are not part of the commands. Many modules need vendor-specific commands for technology selection and band configuration, and exact syntax varies.

```plaintext
AT+CFUN=0                              // minimum functionality while configuring
AT+CGDCONT=1,"IP","iot.example.apn"    // PDP context and APN (use "Non-IP" if supported)
AT+CPSMS=1,,,"00111000","00001010"     // request T3412 ext = 24 h, T3324 = 20 s
AT+CEDRXS=1,5,"0010"                   // request eDRX, 5 = NB-IoT (use 4 for LTE-M), 20.48 s cycle
AT+CEREG=4                             // registration reports including granted PSM timers
AT+CFUN=1                              // full functionality; attach begins
AT+CEREG?                              // check registration status and granted timers
AT+CSQ                                 // coarse signal quality
```

Always compare the **granted** timers in the registration report with the requested ones. If the network ignores the PSM request, the device will never enter deep sleep and battery life will be far shorter than designed.

### Industrial Use Cases

| Use case | Typical technology | Reason |
| --- | --- | --- |
| Water, gas, and heat metering | NB-IoT | Static devices, basements and pits, tiny payloads |
| Tank, silo, and reservoir level | NB-IoT | Remote, low rate, long battery life |
| Pipeline and substation telemetry | NB-IoT or LTE-M | Remote infrastructure, event-driven alarms |
| Asset and container tracking | LTE-M | Mobility, handover, positioning |
| Cold-chain temperature and door events | LTE-M | Moving vehicles, roaming between networks |
| Predictive-maintenance summaries | NB-IoT or LTE-M | Feature-level data (RMS, peaks) rather than raw waveforms |
| Machine-as-a-service usage telemetry | LTE-M | Frequent small reports, remote configuration |
| Alarm panels, lone-worker devices, elevators | LTE-M | VoLTE and reliable mobility |
| Remote gateway uplink for local sensor networks | LTE-M (Cat-M1/M2) | More throughput and FOTA for the gateway |

**Integration pattern for CPS**

An IoT platform terminates CoAP, LwM2M, or MQTT traffic, decodes payloads, and forwards values to an edge or cloud layer. From there, OPC UA servers, Sparkplug B topics, historians, and digital twins consume the data. Event-driven alarms should use immediate uplinks and local indication. Do not rely on a cellular LPWAN uplink as the sole path for safety-relevant alarms.

### Technology Selection

```mermaid
flowchart TD
    A["Connectivity requirement"] --> B{"Hard real-time, deterministic latency, or functional safety?"}
    B -- "Yes" --> C["Wired TSN, industrial Ethernet, or scheduled private 5G URLLC"]
    B -- "No" --> D{"Payload under about 1 KB and infrequent?"}
    D -- "No" --> E["LTE Cat-1, Cat-1bis, Cat-4, 5G RedCap, or Wi-Fi"]
    D -- "Yes" --> F{"Mobile asset, voice, or handover needed?"}
    F -- "Yes" --> G["LTE-M"]
    F -- "No" --> H{"Deep indoor or underground static device, lowest module cost?"}
    H -- "Yes" --> I["NB-IoT if an operator supports it"]
    H -- "No" --> J{"Over about 100 kbps or frequent FOTA?"}
    J -- "Yes" --> G
    J -- "No" --> K["NB-IoT or LTE-M by operator support and band"]
```

Time-Sensitive Networking (TSN) is the set of IEEE 802.1 standards for bounded-latency Ethernet, and URLLC (Ultra-Reliable Low-Latency Communication) is the 5G NR service category for deterministic low-latency traffic. Both are outside the capability of NB-IoT and LTE-M.

### Operations and Troubleshooting

| Metric | Why it matters |
| --- | --- |
| RSRP, RSRQ, SINR | Link quality and coverage trend |
| CE level and repetition counts | Predicts airtime and energy per message |
| Granted vs. requested PSM/eDRX timers | Confirms the network honored the power design |
| Registration success and failure causes | Detects provisioning, band, and congestion problems |
| Message success rate and end-to-end delay | Application-level reliability |
| Data volume per SIM | Cost control and anomaly detection |
| Battery voltage trend | Early warning before failure |
| Firmware version distribution | Update campaign tracking |

**Common problems and checks**

- **Device attaches but battery drains fast:** check that PSM and eDRX were granted, look for repeated reattach or poor coverage (CE level 2), and check for application keep-alives.
- **Downlink commands never arrive:** the device is probably in PSM. Use queue-mode semantics or a defined eDRX paging window.
- **Intermittent uplink success on UDP:** check NAT binding timeouts and DTLS session state. Use Connection ID or resumption.
- **Cannot attach in a new country:** check module bands, roaming agreement for LTE-M or NB-IoT, and APN settings.
- **Mass reconnect after outage:** randomize reconnect timers with exponential backoff so thousands of devices do not signal simultaneously. Networks may use access barring and back-off timers to protect themselves.

### Limitations and Design Constraints

- **No deterministic latency:** radio access, repetitions, and PSM wake delays make timing statistical.
- **Downlink reachability:** sleeping devices cannot receive on demand.
- **Operator dependence:** coverage, feature support (PSM, eDRX, EDT, non-IP), roaming, pricing, and long-term service continuity are outside the device owner's control.
- **Throughput limits:** NB-IoT in particular is unsuited to continuous streams, frequent large uploads, or large firmware images in poor coverage.
- **Limited mobility for NB-IoT:** it lacks connected-mode handover, so it fits static assets.
- **Module and certification lead time:** regional certification adds cost and schedule risk.
- **Lifecycle:** devices may live 10 to 15 years, while radio technologies and operator plans evolve, so confirm roadmap commitments and plan for field-replaceable or remotely updatable devices.
- **Signaling load:** large synchronized fleets can stress the network. Use jitter.

### Deployment Checklist

1. **Define requirements:** payload size, reporting interval, downlink latency tolerance, mobility, device lifetime, and alarm criticality.
2. **Choose the technology:** use the selection flow, then confirm that target operators support the chosen technology in every target country.
3. **Verify bands and certification:** match module bands to operators and confirm operator approvals.
4. **Engineer the antenna and enclosure:** test in the final housing and installation location, including worst-case spots.
5. **Design the power budget:** model TX/RX energy, CE levels, and PSM/eDRX timers, and add sensor and MCU current.
6. **Select connectivity management:** eSIM or multi-operator SIM, private APN, VPN, static IPs, and usage alerts.
7. **Design the protocol stack:** CoAP/LwM2M with DTLS or OSCORE, compact payloads, and session resumption.
8. **Plan lifecycle:** FOTA strategy with signed delta updates, key rotation, and SIM replacement.
9. **Pilot:** measure coverage, CE-level distribution, granted timers, message success, and real battery drain.
10. **Operate:** monitor KPIs, set alarms for silent devices, and rehearse outage recovery.

### Common Pitfalls

- Assuming the operator granted the requested PSM and eDRX values without checking.
- Designing for peak throughput instead of airtime, repetitions, and CE level.
- Using TCP, TLS, or MQTT keep-alives that defeat deep sleep.
- Expecting immediate downlink commands to sleeping devices.
- Testing coverage on the bench rather than in the installed enclosure.
- Ignoring NAT timeouts and re-handshaking on every wake-up.
- Sending large firmware images in deep coverage without delta updates or resumable transfers.
- Choosing NB-IoT for a moving asset, or LTE-M where the operator offers only NB-IoT.
- Relying on cellular LPWAN as the only path for safety alarms or deterministic control.
- Skipping fleet-scale reconnect jitter, which can cause signaling storms after an outage.

**Conclusion**

NB-IoT and LTE-M extend the licensed-spectrum cellular network to devices that need years of battery life, small payloads, and coverage in difficult locations. NB-IoT's 180 kHz carrier and heavy repetition give the lowest cost and deepest reach for static devices, while LTE-M's 1.4 MHz (and 5 MHz Cat-M2) channel adds mobility, voice, positioning, and higher throughput. Power-saving features (PSM, eDRX, EDT, WUS, PUR) determine whether a design reaches its battery target, and the operator must actually grant them. Airtime and energy scale with coverage level, so the same device can last years or months depending on where it is installed. Both technologies are best-effort, operator-dependent, and unsuitable for hard real-time control or safety signaling, so they belong in CPS architectures as wide-area telemetry and slow-actuation links, with deterministic functions kept on wired TSN or scheduled industrial networks.

**Related Topics**

- Power Saving Mode, eDRX, and Paging Time Windows in depth
- Early Data Transmission and Preconfigured Uplink Resources
- Cellular IoT Control Plane and User Plane optimizations
- Non-IP Data Delivery and the SCEF/NEF exposure APIs
- LwM2M object models, queue mode, and firmware update objects
- CoAP, DTLS Connection ID, and OSCORE for constrained devices
- eSIM IoT (GSMA SGP.31/SGP.32) and connectivity management platforms
- NB-IoT and LTE-M over satellite (non-terrestrial networks)
- 5G NR RedCap and LTE Cat-1bis as migration paths
- Private APN design, VPN integration, and IEC 62443 zones for cellular devices
- Module certification (GCF, PTCRB, operator approval) and regulatory compliance
- Battery chemistry and energy harvesting for long-life IoT devices