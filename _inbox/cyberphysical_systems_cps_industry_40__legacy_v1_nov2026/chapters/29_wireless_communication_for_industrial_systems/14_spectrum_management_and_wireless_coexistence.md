## Spectrum Management and Wireless Coexistence


### Overview

**Spectrum management** is the planning, allocation, monitoring, and governance of radio frequency resources so that every wireless system in a facility meets its performance targets. **Wireless coexistence** is the ability of multiple radio systems that share frequency, time, space, or power resources to operate together without unacceptable mutual degradation. In Industry 4.0 plants, Wi-Fi, IEEE 802.15.4 mesh networks, Bluetooth Low Energy, LPWAN, RFID, private cellular (4G/5G), and industrial emitters often compete in the same bands and the same physical space. Coexistence is therefore a design discipline, not a side effect.

Terms used throughout:

- **ISM band**: Industrial, Scientific, and Medical bands, usable without an individual license under regional rules.
- **SINR**: Signal-to-Interference-plus-Noise Ratio at a receiver.
- **CCA / LBT**: Clear Channel Assessment and Listen-Before-Talk, where a transmitter senses the channel before sending.
- **DFS / TPC**: Dynamic Frequency Selection (vacate channels when radar is detected) and Transmit Power Control.
- **AFH**: Adaptive Frequency Hopping, in which hopping systems exclude channels classified as bad.
- **EIRP**: Effective Isotropic Radiated Power, the transmit power plus antenna gain.

### Spectrum Landscape for Industrial Wireless

| Band | Typical technologies | Regulatory characteristics (examples, verify current national rules) |
| --- | --- | --- |
| Sub-GHz ISM (about 863 to 870 MHz in the EU, 902 to 928 MHz in the US) | LoRaWAN, proprietary sensors, sub-GHz 802.15.4 | EU short-range-device rules use per-sub-band duty-cycle limits or LBT with adaptive frequency agility; US rules rely on hopping or digital-modulation requirements |
| 2.4 GHz ISM (2400 to 2483.5 MHz) | Wi-Fi, Bluetooth/BLE, 802.15.4, Zigbee, WirelessHART, microwave heating | Crowded and globally harmonized; EU rules require adaptive mechanisms (LBT or detect-and-avoid) for wideband modulation and cap EIRP near 20 dBm, while US limits are higher |
| 5 GHz (U-NII) | Wi-Fi, 5G NR-U | DFS on radar-shared sub-bands, TPC in some regions, indoor-only restrictions on some channels |
| 6 GHz (regional) | Wi-Fi 6E and later | Regionally different power classes, indoor-only and very-low-power categories, and in some regimes automated frequency coordination for higher power |
| 3.5 GHz shared (for example US CBRS 3550 to 3700 MHz) | Private LTE and 5G | Three-tier access managed by a Spectrum Access System (SAS) |
| Locally licensed mid-band (for example Germany 3.7 to 3.8 GHz, Japan local 5G, UK shared access) | Private 5G | Site or area licenses, often with interference-coordination obligations toward neighbors |
| 60 GHz | Short-range multi-gigabit links | Large unlicensed bandwidth, strong oxygen absorption, line-of-sight dependence |

Applicable instruments commonly include the ITU Radio Regulations, ETSI harmonized standards (for example EN 300 328 for 2.4 GHz wideband systems, EN 301 893 for 5 GHz, EN 300 220 for sub-GHz short-range devices), US FCC rules (Part 15 for unlicensed devices, Part 96 for CBRS), the EU Radio Equipment Directive, and CISPR 11 limits for industrial, scientific, and medical equipment emissions. [Unverified: standard numbers and editions change. Confirm the current edition for the target market.]

### Interference Taxonomy

| Type | Mechanism | Industrial example |
| --- | --- | --- |
| Co-channel | Same frequency, overlapping time | Two Wi-Fi access points on one channel, Wi-Fi overlapping an 802.15.4 channel |
| Adjacent-channel | Energy leaking from a neighboring channel through transmitter spectral skirts or receiver selectivity limits | A strong transmitter beside a weak-signal receiver |
| Blocking / desensitization | A strong out-of-band signal saturates or desensitizes the receiver front end | Co-located radios sharing a mast or enclosure |
| Intermodulation | Two or more strong signals produce spurious products in the receiver | Dense multi-radio sites |
| Wideband noise | Broadband emissions from non-communication equipment | Variable-frequency drives, arc welding, induction heating, 2.45 GHz microwave heaters |
| Self-interference | A system's own multipath or its own overlapping cells | Poorly planned multi-cell layouts |
| Cross-link interference in TDD | Uplink and downlink slots misaligned between neighboring networks | Two private 5G networks using different TDD patterns in adjacent areas |

### Quantitative Foundations

Receiver SINR with signal power $P_s$, noise $N$, and $K$ interferers (all in linear units):

$$SINR = \frac{P_s}{N + \sum_{k=1}^{K} I_k}$$

Shannon capacity of an interference-limited channel of bandwidth $B$ is an upper bound that shows why SINR matters more than raw bandwidth:

$$C = B \log_2\left(1 + SINR\right)$$

The combined adjacent-channel interference ratio from transmitter leakage ($ACLR$) and receiver selectivity ($ACS$):

$$\frac{1}{ACIR} = \frac{1}{ACLR} + \frac{1}{ACS}$$

Receiver desensitization from interference-to-noise ratio $I/N$:

$$\Delta_{desense} = 10\log_{10}\left(1 + \frac{I}{N}\right) \ \text{dB}$$

A target of $I/N \le -6$ dB limits desensitization to about 1 dB.

Free-space coupling between co-located antennas separated by $d$ at wavelength $\lambda$ (far-field approximation; near-field coupling at short range can differ):

$$L_{iso} \approx 20\log_{10}\left(\frac{4\pi d}{\lambda}\right)$$

Collision probability for a hopping receiver among $N$ equally likely channels with $k$ independent hopping interferers:

$$P_{hit} = 1 - \left(1 - \frac{1}{N}\right)^{k}$$

Throughput of random-access systems at offered load $G$ (frames per frame time): pure ALOHA $S = G e^{-2G}$ with a maximum near $0.184$ at $G = 0.5$, and slotted ALOHA $S = G e^{-G}$ with a maximum near $0.368$ at $G = 1$.

Duty-cycle regulation: with duty-cycle limit $\delta$ and a transmission of duration $T_{on}$, the required subsequent silence on that sub-band is

$$T_{off} \ge T_{on}\left(\frac{1}{\delta} - 1\right)$$

For example, a 100 ms transmission at a 1% limit requires at least 9.9 s of silence.

TDD guard period for a maximum inter-site propagation distance $d_{max}$ (plus hardware switching time):

$$T_{gp} \ge \frac{2\,d_{max}}{c}$$

Measured spectrum occupancy of frequency $f$ over $M$ sweeps with power $P_f(m)$ and detection threshold $\theta$:

$$\rho_f = \frac{1}{M}\sum_{m=1}^{M}\mathbb{1}\left[P_f(m) > \theta\right]$$

### The 2.4 GHz Band in Detail

Wi-Fi channels are spaced 5 MHz apart, are nominally 22 MHz wide for the older DSSS mask, and are centered at $2412 + 5(ch-1)$ MHz. IEEE 802.15.4 channels 11 to 26 are about 2 MHz wide and centered at $2405 + 5(ch-11)$ MHz. With Wi-Fi on the non-overlapping channels 1, 6, and 11, only four 802.15.4 channels (15, 20, 25, and 26) fall outside the nominal Wi-Fi masks. Bluetooth Low Energy places its three advertising channels at 2402, 2426, and 2480 MHz, which sit in the gaps between those same Wi-Fi channels. Wider Wi-Fi channels (40 MHz and above) and different Wi-Fi channel plans change this picture, so verify against the deployed plan.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" width="800" height="320" role="img">
<title>2.4 GHz band occupancy map (svg_diagram)</title>
<rect x="0" y="0" width="800" height="320" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">2.4 GHz Band Occupancy Map (svg_diagram)</text>
<text x="60" y="42" font-family="sans-serif" font-size="11" fill="#111111">Wi-Fi channels 1, 6, 11 (nominal 22 MHz masks)</text>
<rect x="68" y="50" width="176" height="45" fill="#bfdbfe" stroke="#2563eb" />
<rect x="268" y="50" width="176" height="45" fill="#bfdbfe" stroke="#2563eb" />
<rect x="468" y="50" width="176" height="45" fill="#bfdbfe" stroke="#2563eb" />
<g font-family="sans-serif" font-size="12" fill="#1e3a8a" text-anchor="middle">
<text x="156" y="77">Wi-Fi ch 1</text>
<text x="356" y="77">Wi-Fi ch 6</text>
<text x="556" y="77">Wi-Fi ch 11</text>
</g>
<text x="60" y="118" font-family="sans-serif" font-size="11" fill="#111111">IEEE 802.15.4 channels 11 to 26 (green = outside Wi-Fi 1/6/11 masks)</text>
<g stroke="#4b5563" fill="#d1d5db">
<rect x="92" y="125" width="16" height="30" />
<rect x="132" y="125" width="16" height="30" />
<rect x="172" y="125" width="16" height="30" />
<rect x="212" y="125" width="16" height="30" />
<rect x="292" y="125" width="16" height="30" />
<rect x="332" y="125" width="16" height="30" />
<rect x="372" y="125" width="16" height="30" />
<rect x="412" y="125" width="16" height="30" />
<rect x="492" y="125" width="16" height="30" />
<rect x="532" y="125" width="16" height="30" />
<rect x="572" y="125" width="16" height="30" />
<rect x="612" y="125" width="16" height="30" />
</g>
<g stroke="#15803d" fill="#86efac">
<rect x="252" y="125" width="16" height="30" />
<rect x="452" y="125" width="16" height="30" />
<rect x="652" y="125" width="16" height="30" />
<rect x="692" y="125" width="16" height="30" />
</g>
<g font-family="sans-serif" font-size="10" fill="#111111" text-anchor="middle">
<text x="100" y="172">11</text>
<text x="140" y="172">12</text>
<text x="180" y="172">13</text>
<text x="220" y="172">14</text>
<text x="260" y="172">15</text>
<text x="300" y="172">16</text>
<text x="340" y="172">17</text>
<text x="380" y="172">18</text>
<text x="420" y="172">19</text>
<text x="460" y="172">20</text>
<text x="500" y="172">21</text>
<text x="540" y="172">22</text>
<text x="580" y="172">23</text>
<text x="620" y="172">24</text>
<text x="660" y="172">25</text>
<text x="700" y="172">26</text>
</g>
<g stroke="#dc2626" stroke-width="2">
<line x1="76" y1="188" x2="76" y2="222" />
<line x1="268" y1="188" x2="268" y2="222" />
<line x1="700" y1="188" x2="700" y2="222" />
</g>
<g font-family="sans-serif" font-size="11" fill="#dc2626" text-anchor="middle">
<text x="80" y="238">BLE adv 37</text>
<text x="268" y="238">BLE adv 38</text>
<text x="696" y="238">BLE adv 39</text>
</g>
<line x1="60" y1="258" x2="740" y2="258" stroke="#111111" />
<g stroke="#111111">
<line x1="60" y1="253" x2="60" y2="263" />
<line x1="220" y1="253" x2="220" y2="263" />
<line x1="380" y1="253" x2="380" y2="263" />
<line x1="540" y1="253" x2="540" y2="263" />
<line x1="700" y1="253" x2="700" y2="263" />
</g>
<g font-family="sans-serif" font-size="11" fill="#111111" text-anchor="middle">
<text x="60" y="278">2400</text>
<text x="220" y="278">2420</text>
<text x="380" y="278">2440</text>
<text x="540" y="278">2460</text>
<text x="700" y="278">2480 MHz</text>
<text x="400" y="304">Nominal masks; actual overlap depends on Wi-Fi channel width, power, and receiver selectivity.</text>
</g>
</svg>

### Spectrum Management Lifecycle

```mermaid
flowchart TD
    REQ["Requirements: reliability, latency, density, safety class"] --> REG["Regulatory analysis: bands, power, duty cycle, licensing"]
    REG --> SURVEY["Spectrum survey: occupancy, emitters, noise floor"]
    SURVEY --> PLAN["RF planning: coverage, capacity, frequency and power plan"]
    PLAN --> ASSIGN["Assignment: channels, TDD patterns, hopping maps, blacklists"]
    ASSIGN --> VALIDATE["Validation: acceptance tests under production load"]
    VALIDATE --> MONITOR["Monitoring: per-channel KPIs, alarms, trend analysis"]
    MONITOR -->|"degradation or change"| ADAPT["Adaptation: re-plan, retune, remediate emitters"]
    ADAPT --> PLAN
    MONITOR --> GOV["Governance: spectrum register, change control, audits"]
```

#### Requirements and Regulatory Analysis

Define for each wireless application the reliability target, latency bound, update rate, device density, mobility, and safety classification. Map each to permitted bands, maximum EIRP, duty-cycle or LBT obligations, DFS and TPC requirements, and any licensing or registration needs in each country of operation.

#### Spectrum Survey

- **Instruments**: a spectrum analyzer or SDR with max-hold and average detectors, a Wi-Fi scanner for beacons, an 802.15.4 sniffer, and protocol-specific analyzers.
- **Coverage in time**: capture across production shifts, maintenance windows, and equipment duty cycles. A survey done during an idle weekend can miss the dominant interferer.
- **Coverage in space**: measure at representative node, gateway, and access-point locations, including mounting height and antenna orientation.
- **Outputs**: per-channel occupancy $\rho_f$, noise floor, identified emitters (technology, location, duty cycle), and a candidate-channel ranking.

#### RF Planning and Frequency Assignment

Channel assignment can be modeled as graph coloring. Nodes are radio cells or access points, edges connect cells whose interference exceeds a threshold, and colors are channels. With channel $c_v$ for vertex $v$ and edge set $E$, minimize the conflicts:

$$\min \sum_{(u,v) \in E} \mathbb{1}\left[c_u = c_v\right]$$

Planning also considers transmit power (lower power shrinks interference range), antenna choice, and cell overlap needed for roaming. For 802.15.4 mesh networks the plan is a hopping sequence with blacklisted channels plus the placement of routers, not a per-device channel.

#### Monitoring and Adaptation

Track per-channel clear-channel-assessment failure rate, retransmission ratio, packet delivery ratio, latency percentiles, Wi-Fi airtime utilization, and noise-floor trends. Use thresholds with hysteresis to avoid oscillating retuning. Automated adaptation (blacklisting, dynamic channel selection) is useful, but changes to hopping maps or channel plans in a running control network should follow change control. Behavior varies by product.

### Coexistence Mechanisms by Domain

| Domain | Mechanisms | Notes |
| --- | --- | --- |
| Frequency | Static channel planning, guard bands, filtering, blacklisting, adaptive frequency hopping | Cheapest first line of defense. Hopping spreads, but does not eliminate, interference |
| Time | TDMA and slotted schedules, duty cycling, listen-before-talk, TDD pattern alignment, packet traffic arbitration between co-located radios | Scheduled access gives bounds, but needs synchronization |
| Power | Transmit power control, receiver sensitivity and CCA-threshold tuning, spatial-reuse features in newer Wi-Fi | Lower power reduces interference range, but also link margin |
| Space | Directional or sectored antennas, beamforming, physical separation, shielding, placement away from emitters | Often the most reliable mitigation for co-sited radios |
| Code / modulation | Direct-sequence spreading, chirp spreading with different spreading factors | Gives processing gain, but orthogonality is imperfect |
| Protocol | LBT with backoff, detect-and-avoid, DFS, spectrum database queries | Often mandated by regulation |

#### Hopping, Sensing, and Backoff

- **Adaptive frequency hopping** (Bluetooth): the channel map excludes channels classified as poor, subject to a minimum used-channel count.
- **TSCH blacklisting** (802.15.4): the hopping sequence omits persistently bad channels. Some products also restrict the usable set for regulatory or band-edge reasons. [Unverified: product- and region-specific.]
- **Listen-before-talk**: a transmitter samples the channel with CCA, and if busy it backs off for a random time before retrying. Regulations such as the EU adaptivity rules specify detection thresholds and timing.
- **Dynamic Frequency Selection**: on radar-shared 5 GHz channels, access points monitor for radar, vacate on detection, and observe non-occupancy periods.

#### Asymmetric Coexistence Between Wi-Fi and 802.15.4

Wi-Fi often transmits at 20 dBm or more across about 20 MHz, while an 802.15.4 radio transmits near 0 dBm in about 2 MHz. Two consequences follow:

- Wi-Fi interference into an 802.15.4 receiver is typically much stronger than the reverse.
- A Wi-Fi device that treats non-Wi-Fi energy using an energy-detect threshold (on the order of tens of dB above the noise floor in a 20 MHz channel) may not defer to a low-power narrowband signal. [Inference: thresholds are implementation dependent.]

Industrial deployments therefore plan 802.15.4 channels around Wi-Fi activity and keep Wi-Fi channel plans stable and documented.

#### Co-Located Radios

When multiple radios share a device or enclosure, such as Wi-Fi plus Bluetooth, the chip vendor typically provides a packet traffic arbitration interface that grants the shared medium per frame. Without it, the aggressor's out-of-band emissions and the victim's blocking tolerance determine whether both can run concurrently. At a 1 m separation, free-space coupling at 2.44 GHz is only about 40 dB, so a 20 dBm transmitter delivers roughly $-20$ dBm to a neighboring receiver front end. [Inference: this can exceed the blocking tolerance of many low-cost receivers.] Mitigation includes isolation (distance, shielding, orthogonal polarization), filtering, and time-sharing.

### Private Cellular and Shared Spectrum

#### Time-Division Duplex Synchronization

Private LTE and 5G NR networks in TDD bands must align their frame timing and uplink/downlink patterns with neighboring networks in the same or adjacent spectrum. Without alignment, a nearby downlink transmission can overwhelm another network's uplink reception. Requirements include:

- **Phase synchronization** across base stations, commonly on the order of a few microseconds relative to a common reference, delivered by GNSS or a packet-timing profile. [Unverified: exact tolerance depends on the standard and deployment.]
- **A common slot-format agreement** with neighbors, which can limit the achievable uplink/downlink ratio.
- **Guard periods** sized for propagation delay between sites (about 66.7 µs for 10 km one-way delay doubled for round trip).

#### Shared-Access Frameworks

In the US CBRS model, incumbent users have the highest protection, priority access licensees come next, and general authorized access users operate opportunistically. A SAS coordinates grants and orders dynamic protection, with environmental sensing for certain incumbents.

```mermaid
sequenceDiagram
    participant C as CBSD base station
    participant S as SAS
    participant E as ESC sensors
    C->>S: Registration request with location and capabilities
    S-->>C: Registration response with identifier
    C->>S: Spectrum inquiry
    S-->>C: Available channels and power limits
    C->>S: Grant request for chosen channel and power
    S-->>C: Grant response
    loop Heartbeat
        C->>S: Heartbeat request
        S-->>C: Heartbeat response, authorized or suspended
    end
    E->>S: Incumbent activity detected
    S-->>C: Heartbeat response suspends or terminates the grant
    C->>S: Relinquishment request
```

Other regimes (locally licensed spectrum in Germany and Japan, shared access in the UK) differ in who coordinates, how interference is bounded at area edges, and whether a database or the regulator mediates. Confirm the current rules.

#### Unlicensed 5G

5G NR-U operates in 5 GHz and 6 GHz bands using LBT categories defined by 3GPP, so it must contend fairly with Wi-Fi. This allows deployment without a license, but loses the interference protection licensed spectrum provides.

### Industrial Interference Sources and Emission Control

- **Variable-frequency drives and inverters**: broadband conducted and radiated noise, with harmonics at the switching frequency. Mitigation uses filtering, shielded cable, and bonding.
- **Arc welding and plasma equipment**: impulsive broadband noise.
- **Induction heating and RF heaters**: strong narrowband emissions, sometimes near ISM frequencies.
- **Microwave ovens and 2.45 GHz heating**: wide, time-varying emissions in the middle of the 2.4 GHz band.
- **Radar and RFID readers**: pulsed or high-duty emissions near sub-GHz and 5 GHz bands.
- **Mobile equipment**: automated guided vehicles and crane-mounted radios change the interference geometry.

Equipment emission limits are specified by EMC standards (CISPR 11 for industrial, scientific, and medical equipment). Compliant equipment can still be a local interference source for sensitive receivers, so survey results should drive remediation.

### Governance and Operations

A **spectrum register** records, for each emitter: owner, technology, band and channel, bandwidth, EIRP and antenna, location, duty cycle or LBT mode, license or registration reference, coexistence constraints, and change history. Combine it with:

- **Change control**: any new emitter, channel move, or power change is reviewed against the register and survey data.
- **Acceptance criteria**: pre-agreed KPIs under production conditions before go-live.
- **Compliance**: equipment certified for the market, with operation inside its certified configuration. The EU Radio Equipment Directive expects efficient spectrum use and avoidance of harmful interference.
- **Industrial coexistence guidance**: the IEC 62657 series addresses wireless communication requirements, spectrum considerations, and coexistence management in industrial networks. [Unverified: confirm current parts and editions.]

### Practical Examples

**Example**

The first script computes which 802.15.4 channels avoid Wi-Fi channels 1, 6, and 11, models a co-channel and an adjacent-channel Wi-Fi interferer against an 802.15.4 link, and evaluates several coexistence formulas. The packet error model is the idealized AWGN curve for the 2.4 GHz O-QPSK PHY, so real links will degrade earlier. The 802.15.4 signal is at $-70$ dBm, Wi-Fi transmits at 20 dBm EIRP with a 30% duty cycle, and the path-loss exponent is 3.

```python
import math
from math import comb

F_HZ = 2.4e9


def wifi_center(ch):
    return 2412 + 5 * (ch - 1)


def zb_center(ch):
    return 2405 + 5 * (ch - 11)


def clear_154_channels(wifi_channels, wifi_bw=22.0, zb_bw=2.0):
    clear = []
    for z in range(11, 27):
        lo, hi = zb_center(z) - zb_bw / 2, zb_center(z) + zb_bw / 2
        hit = any(
            not (hi <= wifi_center(w) - wifi_bw / 2 or lo >= wifi_center(w) + wifi_bw / 2)
            for w in wifi_channels
        )
        if not hit:
            clear.append(z)
    return clear


def pl_db(d, n=3.0, f_hz=F_HZ):
    return 20 * math.log10(f_hz) - 147.55 + 10 * n * math.log10(d)


def dbm_sum(*levels):
    return 10 * math.log10(sum(10 ** (x / 10) for x in levels))


def ber_oqpsk_154(sinr_lin):
    s = sum((-1) ** k * comb(16, k) * math.exp(20 * sinr_lin * (1 / k - 1)) for k in range(2, 17))
    return max((8 / 15) * (1 / 16) * s, 0.0)


def per(sinr_db, nbytes=50):
    ber = ber_oqpsk_154(10 ** (sinr_db / 10))
    return 1 - (1 - ber) ** (8 * nbytes)


def wifi_vs_154(sig_dbm=-70.0, eirp_dbm=20.0, duty=0.3, acir_db=35.0):
    noise = -174 + 10 * math.log10(2e6) + 6.0
    bw_factor = 10 * math.log10(2 / 20)  # 2 MHz slice of a flat 20 MHz Wi-Fi signal
    print(f"{'d (m)':>6} {'I co-ch':>9} {'SINR':>7} {'PER act':>9} {'PER eff':>9} {'SINR adj':>9}")
    for d in (2, 5, 10, 20, 25, 30, 40):
        i_co = eirp_dbm - pl_db(d) + bw_factor
        sinr_co = sig_dbm - dbm_sum(noise, i_co)
        i_adj = eirp_dbm - pl_db(d) - acir_db
        sinr_adj = sig_dbm - dbm_sum(noise, i_adj)
        p_act = per(sinr_co)
        p_quiet = per(sig_dbm - noise)
        p_eff = duty * p_act + (1 - duty) * p_quiet
        print(f"{d:>6} {i_co:>9.2f} {sinr_co:>7.2f} {p_act:>9.2e} {p_eff:>9.2e} {sinr_adj:>9.2f}")


def acir_db(aclr_db, acs_db):
    return -10 * math.log10(10 ** (-aclr_db / 10) + 10 ** (-acs_db / 10))


def hop_hit(n_ch, k):
    return 1 - (1 - 1 / n_ch) ** k


def aloha(g, slotted=False):
    return g * math.exp(-g if slotted else -2 * g)


def desense_db(i_over_n_db):
    return 10 * math.log10(1 + 10 ** (i_over_n_db / 10))


def cosite_coupling_db(d_m, f_hz=2.44e9):
    lam = 3e8 / f_hz
    return 20 * math.log10(4 * math.pi * d_m / lam)


if __name__ == "__main__":
    print("clear 802.15.4 channels (Wi-Fi 1/6/11):", clear_154_channels([1, 6, 11]))
    print()
    wifi_vs_154()
    print()
    print(f"ACIR (ACLR 40 dB, ACS 30 dB) = {acir_db(40, 30):.1f} dB")
    print(f"hop collision, 16 channels, 3 interferers = {hop_hit(16, 3):.4f}")
    print(f"pure ALOHA S(G=0.1) = {aloha(0.1):.4f}, S(G=0.5) = {aloha(0.5):.4f}, slotted S(G=1) = {aloha(1.0, True):.4f}")
    print(f"desense at I/N = -6 dB: {desense_db(-6):.2f} dB")
    cp = cosite_coupling_db(1.0)
    print(f"co-site coupling at 1 m = {cp:.1f} dB, 20 dBm Tx -> {20 - cp:.1f} dBm at victim front end")
    print(f"TDD guard for 10 km cross-cell delay = {2 * 10e3 / 3e8 * 1e6:.1f} us")
```

**Output**

```text
clear 802.15.4 channels (Wi-Fi 1/6/11): [15, 20, 25, 26]

 d (m)   I co-ch    SINR   PER act   PER eff  SINR adj
     2    -39.09  -30.91  1.00e+00  3.00e-01     -5.92
     5    -51.02  -18.98  1.00e+00  3.00e-01      6.02
    10    -60.05   -9.95  1.00e+00  3.00e-01     15.01
    20    -69.09   -0.92  3.28e-01  9.84e-02     23.75
    25    -71.99    1.99  2.13e-04  6.38e-05     26.35
    30    -74.37    4.36  2.19e-09  6.58e-10     28.32
    40    -78.12    8.11  0.00e+00  0.00e+00     30.94

ACIR (ACLR 40 dB, ACS 30 dB) = 29.6 dB
hop collision, 16 channels, 3 interferers = 0.1760
pure ALOHA S(G=0.1) = 0.0819, S(G=0.5) = 0.1839, slotted S(G=1) = 0.3679
desense at I/N = -6 dB: 0.97 dB
co-site coupling at 1 m = 40.2 dB, 20 dBm Tx -> -20.2 dBm at victim front end
TDD guard for 10 km cross-cell delay = 66.7 us
```

Interpretation:

- An 802.15.4 link in the Wi-Fi band is lost whenever Wi-Fi transmits within about 20 m, so the effective loss approaches the Wi-Fi duty cycle (30%). Beyond about 25 m the idealized model shows almost no loss.
- Channels outside the Wi-Fi mask (the "adj" column, assuming 35 dB of combined adjacent-channel rejection) tolerate Wi-Fi at 5 m and beyond in this model, but not at 2 m. Proximity defeats frequency planning, so separation and placement still matter.
- Combining 40 dB of transmitter leakage suppression with 30 dB of receiver selectivity yields only about 29.6 dB of total rejection, because the weaker element dominates.
- Hopping across 16 channels with three independent hopping interferers still produces about 17.6% of slots with at least one hit, so redundancy and retransmission remain necessary.
- Pure ALOHA peaks at 18.4% channel utilization, which explains the strict duty-cycle and load limits in unscheduled LPWAN deployments.

**Example**

The second script assigns channels to a 3×3 grid of access points spaced 30 m apart using the DSATUR heuristic, which picks the most constrained cell next and gives it the channel with the fewest neighbor conflicts. It compares interference ranges of 35 m (orthogonal neighbors only) and 45 m (orthogonal and diagonal neighbors).

```python
import math


def build_graph(positions, range_m):
    n = len(positions)
    adj = {i: set() for i in range(n)}
    for i in range(n):
        for j in range(i + 1, n):
            if math.dist(positions[i], positions[j]) <= range_m:
                adj[i].add(j)
                adj[j].add(i)
    return adj


def dsatur(adj, k):
    color = {}
    while len(color) < len(adj):
        def sat(v):
            return len({color[u] for u in adj[v] if u in color})
        v = max((u for u in adj if u not in color), key=lambda u: (sat(u), len(adj[u]), -u))
        counts = [sum(1 for u in adj[v] if color.get(u) == c) for c in range(k)]
        color[v] = min(range(k), key=lambda c: (counts[c], c))
    return color


def conflicts(color, adj):
    return sum(1 for v in adj for u in adj[v] if u > v and color[u] == color[v])


if __name__ == "__main__":
    grid = [(30.0 * x, 30.0 * y) for y in range(3) for x in range(3)]
    for range_m, k in ((35, 3), (45, 3), (45, 4)):
        adj = build_graph(grid, range_m)
        color = dsatur(adj, k)
        plan = "".join(str(color[i]) for i in range(len(grid)))
        print(f"range={range_m} m, channels={k}: plan={plan}, conflicts={conflicts(color, adj)}")
```

**Output**

```text
range=35 m, channels=3: plan=010101010, conflicts=0
range=45 m, channels=3: plan=010202010, conflicts=4
range=45 m, channels=4: plan=313202313, conflicts=0
```

The plan string lists the channel index of access points 0 to 8 in row-major order. When the interference range reaches the diagonal neighbors, three non-overlapping channels are not enough for this layout, and any three-channel plan retains conflicts. Options are reducing transmit power so the range falls below the diagonal spacing, adding a fourth channel (for example by using a different band), or accepting controlled co-channel overlap with airtime management.

### Design Guidelines and Pitfalls

- **Survey over time, not at one moment.** Intermittent emitters are a leading cause of "random" field failures.
- **Do not rely on channel selection alone.** Co-located and nearby transmitters defeat frequency planning through blocking and adjacent-channel leakage.
- **Design for asymmetry.** High-power wideband systems degrade low-power narrowband ones more than the reverse. Put critical low-power links in the cleanest channels.
- **Keep a stable, documented Wi-Fi plan.** Automatic channel or width changes can shift interference into a hopping network without notice.
- **Leave margin.** Plan link budgets and SINR targets with room for fading and interference growth. Do not size to the nominal sensitivity.
- **Synchronize neighboring TDD networks.** Misaligned patterns cause cross-link interference that power control cannot fix.
- **Control change.** One unregistered emitter can invalidate an entire plan.
- **Verify regulatory assumptions per country.** Rules for power, duty cycle, DFS, and indoor-only operation differ and change.
- **Plan for the worst-case operating state.** Include moving equipment, maintenance modes, and temporary radios.
- **Remediate sources, not only victims.** Filtering a noisy drive or relocating a heater is often more effective than hardening every receiver.

**Key Points**

- Spectrum management is a lifecycle: requirements, regulatory analysis, survey, planning, assignment, validation, monitoring, and governance.
- Interference is characterized by SINR, and the dominant mechanisms are co-channel overlap, adjacent-channel leakage, receiver blocking, and wideband industrial noise.
- Coexistence mechanisms act in the frequency, time, power, space, code, and protocol domains. Combining several is more robust than relying on one.
- In the 2.4 GHz band, only four 802.15.4 channels (15, 20, 25, and 26) sit outside Wi-Fi channels 1, 6, and 11, and Wi-Fi to 802.15.4 interference is highly asymmetric.
- Regulations impose duty-cycle limits, listen-before-talk, DFS, and power caps that shape what coexistence methods are available.
- Private cellular needs TDD synchronization and, in shared bands, database-mediated access (for example a SAS in CBRS).
- Channel assignment can be treated as graph coloring. Interference range relative to cell spacing determines how many channels a layout needs.
- Governance (spectrum register, change control, monitoring) preserves the plan after commissioning.

**Conclusion**

Reliable industrial wireless depends on treating spectrum as a managed, shared resource. A sound approach starts from regulatory limits, measures the actual radio environment, plans frequency, power, space, and timing together, and validates the result under production conditions. Continuous monitoring and change control keep the plan valid as equipment, layouts, and neighboring networks evolve. The calculations above are simplified models, and field measurement should confirm them for each deployment.

**Related Topics**

- Private 5G network planning, slice design, and TDD pattern coordination
- Wi-Fi 6, 6E, and 7 for industrial use (OFDMA, BSS coloring, multi-link operation, target wake time)
- IEEE 802.15.4 TSCH channel hopping, blacklisting, and network health metrics
- Bluetooth Low Energy channel maps, Bluetooth Mesh, and coexistence with Wi-Fi
- LoRaWAN regional parameters, duty-cycle compliance, and capacity planning
- Cognitive radio and dynamic spectrum access, including spectrum databases
- IEC 62657 wireless coexistence management and related industrial wireless standards
- EMC for industrial equipment (CISPR 11, filtering, shielding, grounding)
- RF site survey methodology, SDR-based spectrum monitoring, and automated anomaly detection
- Ultra-wideband and 60 GHz links in industrial environments
- Time synchronization for TDD networks (GNSS, IEEE 1588, IEEE 802.1AS)
- Radio equipment regulation and compliance (EU RED, FCC equipment authorization)