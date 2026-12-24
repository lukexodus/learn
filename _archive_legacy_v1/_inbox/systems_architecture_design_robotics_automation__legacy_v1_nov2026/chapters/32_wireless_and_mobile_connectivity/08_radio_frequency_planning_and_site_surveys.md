## Radio Frequency Planning and Site Surveys


### Overview

**Radio frequency (RF) planning** is the engineering process of choosing spectrum, radio technology, transmitter locations, antennas, power levels, and channel assignments so that a wireless system meets its coverage, capacity, latency, and reliability requirements. A **site survey** is the measurement and modeling activity that supports it. Surveys happen before design (predictive and baseline), during design (validation of assumptions), and after installation (acceptance and ongoing verification).

For robotics and automation, the stakes differ from office or consumer Wi-Fi. Clients move continuously along fixed or dynamic paths, antennas sit inside or on metal chassis, traffic is dominated by uplink telemetry and sensor data, and a dropped link can mean a stopped vehicle or a lost task. Planning therefore targets the *worst* robot position, the *weakest* client radio, and the *busiest* hour, not average conditions.

**Key Points**

- Wireless planning is a chain of budgets: a link budget (can the signal arrive?), an interference budget (is it clean enough to decode?), a capacity budget (is there airtime for everyone?), and a mobility budget (can clients hand off in time?).
- The weakest link usually determines the design. In most robot deployments this is the **uplink** from a low-power, low-gain robot radio, not the downlink from the access point (AP).
- Predictive models are starting points. Validated measurements from the actual robot radio, at the actual mounting position, in the loaded facility, are the evidence.
- Environments change. Inventory, racking, doors, machinery, and neighboring networks all alter RF behavior, so surveys need a re-survey trigger policy and continuous monitoring.
- Wireless links are probabilistic. Safety functions need safety-rated mechanisms, and every robot needs a defined behavior on link loss.

### RF Planning Fundamentals

#### Decibel Arithmetic

RF budgets add and subtract in logarithmic units.

$$P_{dBm} = 10\log_{10}\!\left(\frac{P_{mW}}{1\,\text{mW}}\right)$$

A gain of 3 dB doubles power, and 10 dB is a factor of ten. **EIRP** (effective isotropic radiated power) is transmit power plus antenna gain minus cable losses. Regulators limit EIRP or conducted power, depending on band and region.

#### Link Budget

The received power over a link is:

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - L_{cable} - L_{path} - L_{misc}$$

where $L_{path}$ is path loss, and $L_{misc}$ covers body, enclosure, polarization mismatch, and orientation losses. Compare $P_{rx}$ with the receiver sensitivity $S_{rx}$ for the required data rate. The surplus is the **fade margin**:

$$FM = P_{rx} - S_{rx}$$

Indoor shadowing is commonly modeled as log-normal with standard deviation $\sigma$ (often 4 to 8 dB, environment dependent). The margin needed to meet a one-sided reliability target is $FM = z\,\sigma$, where $z = 1.645$ for 95% and $z = 2.326$ for 99%.

#### Path Loss Models

| Model | Form | Use |
| --- | --- | --- |
| Free-space (Friis) | $FSPL = 20\log_{10}\!\left(\frac{4\pi d f}{c}\right)$ | Outdoor line of sight, reference loss at 1 m |
| Log-distance | $PL(d) = PL(d_0) + 10\,n\,\log_{10}(d/d_0) + X_\sigma$ | General indoor and outdoor planning, $n$ from measurements |
| Multi-wall (COST 231 style) | Log-distance plus a sum of per-obstruction losses | Indoor predictive modeling with known walls and racking |
| ITU-R P.1238 | Indoor model with distance and floor-penetration terms | Standardized indoor planning (coefficients are tabulated by band and environment, so verify against the current recommendation) |

The path loss exponent $n$ is about 2 in free space, roughly 2.5 to 3.5 in cluttered indoor spaces, and can exceed 4 in dense metal racking [Inference, environment dependent]. Measured fits from the actual site are more reliable than textbook values.

Reference loss at 1 m is $PL(d_0)$. At 5.5 GHz it is about 47.3 dB.

#### Noise, SNR, and SINR

The thermal noise floor of a receiver is:

$$N = -174 + 10\log_{10}(B) + NF \quad \text{[dBm]}$$

with $B$ in Hz and $NF$ the receiver noise figure in dB. Doubling the channel width raises the noise floor by 3 dB.

| Channel width | Noise floor (NF = 6 dB) |
| --- | --- |
| 20 MHz | −95.0 dBm |
| 40 MHz | −92.0 dBm |
| 80 MHz | −89.0 dBm |
| 160 MHz | −86.0 dBm |

When interference is present, the relevant quantity is the signal to interference-plus-noise ratio. In linear power units:

$$SINR = \frac{S}{I + N}$$

**Example**

A robot receives a −60 dBm signal. The noise floor is −95 dBm and a co-channel interferer arrives at −75 dBm:

$$SINR = \frac{10^{-6}\,\text{mW}}{10^{-7.5}\,\text{mW} + 10^{-9.5}\,\text{mW}} \approx 31.3 \;\Rightarrow\; 14.96\;\text{dB}$$

The interference-free SNR would be 35 dB. A single moderate interferer costs 20 dB of margin, which can drop the link several modulation and coding scheme (MCS) levels.

#### Receiver Sensitivity and Data Rate

Higher data rates need higher SNR and therefore higher received power. Representative **minimum receiver sensitivity** values from IEEE 802.11ac for a 20 MHz channel:

| MCS | Minimum sensitivity (20 MHz) |
| --- | --- |
| 0 | −82 dBm |
| 3 | −74 dBm |
| 5 | −66 dBm |
| 7 | −64 dBm |
| 9 | −57 dBm |

These are specification minimums. Real devices typically do better, and each channel width doubling raises the required signal level by about 3 dB. Verify against the standard and the client's datasheet. The practical consequence is that robots operating at the cell edge run at low MCS values, which consumes much more airtime per bit (see Capacity Planning below).

#### Link Budget Example

**Example**

An uplink-limited 5.5 GHz deployment. The AP transmits at 17 dBm with a 4 dBi antenna. The robot transmits at 14 dBm with a 2 dBi antenna. Each side has 1 dB cable and connector loss. The design target is −67 dBm at each receiver, and shadowing has $\sigma = 6$ dB with a 95% margin.

```python
import math
c = 299792458.0

def fspl_db(d_m, f_hz):
    return 20*math.log10(4*math.pi*d_m*f_hz/c)

f = 5.5e9
pl0 = fspl_db(1, f)
sigma = 6.0
fm = 1.645*sigma
ap_tx, ap_g, rob_g, rob_tx, cable, target = 17, 4, 2, 14, 1.0, -67.0
pl_dl = ap_tx+ap_g+rob_g-cable-target-fm
pl_ul = rob_tx+rob_g+ap_g-cable-target-fm
print("PL0 dB", round(pl0,2))
print("fade margin dB", round(fm,2))
print("PLmax DL", round(pl_dl,2), "UL", round(pl_ul,2))
for n in (2.5, 3.0, 3.5):
    for extra in (0.0, 6.0):
        d_dl = 10**((pl_dl-extra-pl0)/(10*n))
        d_ul = 10**((pl_ul-extra-pl0)/(10*n))
        print(f"n={n} extra={extra:>3} dB  DL {d_dl:5.1f} m  UL {d_ul:5.1f} m  limit {min(d_dl,d_ul):5.1f} m")
```

**Output**

```text
PL0 dB 47.26
fade margin dB 9.87
PLmax DL 79.13 UL 76.13
n=2.5 extra=0.0 dB  DL  18.8 m  UL  14.3 m  limit  14.3 m
n=2.5 extra=6.0 dB  DL  10.8 m  UL   8.2 m  limit   8.2 m
n=3.0 extra=0.0 dB  DL  11.5 m  UL   9.2 m  limit   9.2 m
n=3.0 extra=6.0 dB  DL  7.3 m  UL   5.8 m  limit   5.8 m
n=3.5 extra=0.0 dB  DL   8.1 m  UL   6.7 m  limit   6.7 m
n=3.5 extra=6.0 dB  DL   5.5 m  UL   4.5 m  limit   4.5 m
```

The uplink is the limiting direction in every case because the robot radio is 3 dB weaker. These are horizontal ranges for a single link. A ceiling-mounted AP at height adds vertical distance, so the true horizontal radius is somewhat smaller. The results also show how sensitive cell size is to $n$ and to extra obstruction: a 6 dB obstruction (for example, a robot body or a pallet) shrinks the usable radius by 25–40%.

#### Outdoor Links: Fresnel Zones and Earth Bulge

For point-to-point links (yard backhaul, mine pit, port terminal), the signal occupies an ellipsoidal volume around the line of sight. The radius of the $n$-th **Fresnel zone** at a point $d_1$ from one end and $d_2$ from the other is:

$$r_n = \sqrt{\frac{n\,\lambda\,d_1\,d_2}{d_1 + d_2}}$$

A common rule is to keep at least 60% of the first Fresnel zone free of obstructions, and to keep blockage of the first zone below about 40%. Over long links, the earth's curvature raises the horizon at mid-path. With effective earth radius factor $k = 4/3$ and distances in km, the bulge in meters is approximately:

$$h \approx \frac{d_1\,d_2}{12.74\,k}$$

| Link | $r_1$ at midpoint | 60% of $r_1$ | Earth bulge at midpoint |
| --- | --- | --- | --- |
| 5.8 GHz, 1 km | 3.59 m | 2.16 m | 0.015 m |
| 5.8 GHz, 10 km | 11.37 m | 6.82 m | 1.47 m |
| 2.4 GHz, 1 km | 5.59 m | 3.35 m | 0.015 m |

Lower frequencies have wider Fresnel zones, so they need more mast height for the same path. Foliage growth, vehicles, and cranes can intrude into the zone over time.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 310" width="100%" font-family="sans-serif" font-size="12">
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">First Fresnel Zone Clearance (svg_diagram)</text>
<line x1="20" y1="265" x2="680" y2="265" stroke="currentColor" opacity="0.5" />
<line x1="60" y1="150" x2="60" y2="265" stroke="currentColor" stroke-width="3" />
<line x1="640" y1="150" x2="640" y2="265" stroke="currentColor" stroke-width="3" />
<circle cx="60" cy="150" r="6" fill="currentColor" />
<circle cx="640" cy="150" r="6" fill="currentColor" />
<text x="60" y="136" text-anchor="middle" fill="currentColor">Antenna A</text>
<text x="640" y="136" text-anchor="middle" fill="currentColor">Antenna B</text>
<ellipse cx="350" cy="150" rx="290" ry="70" fill="none" stroke="currentColor" />
<ellipse cx="350" cy="150" rx="290" ry="42" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<line x1="60" y1="150" x2="640" y2="150" stroke="currentColor" stroke-dasharray="2 3" />
<polygon points="315,265 350,205 385,265" fill="none" stroke="currentColor" />
<text x="350" y="285" text-anchor="middle" fill="currentColor" font-size="11">Obstruction (outside the inner 60% zone)</text>
<text x="350" y="68" text-anchor="middle" fill="currentColor" font-size="11">First Fresnel zone (radius r1 at midpoint)</text>
<text x="350" y="116" text-anchor="middle" fill="currentColor" font-size="11">60% of r1 should remain clear</text>
<text x="205" y="168" text-anchor="middle" fill="currentColor" font-size="11">d1</text>
<text x="495" y="168" text-anchor="middle" fill="currentColor" font-size="11">d2</text>
</svg>

### Spectrum Planning

#### Bands Relevant to Robotics

Spectrum rules vary by country and change over time. The table summarizes typical allocations and should be verified against current national regulations.

| Band | Typical use | Characteristics |
| --- | --- | --- |
| Sub-GHz ISM (868 MHz EU, 902–928 MHz US) | LoRa, proprietary telemetry, some mesh | Long range and good penetration, low data rates, duty-cycle or dwell limits |
| 2.4 GHz ISM | Wi-Fi, Bluetooth LE, Zigbee, Thread, many proprietary links, microwave ovens | Crowded, only 3 non-overlapping 20 MHz Wi-Fi channels (1, 6, 11) in most regions, long reach |
| 5 GHz (U-NII bands) | Wi-Fi (primary choice for robot fleets), some private links | More channels, parts require **DFS** (radar avoidance), shorter reach than 2.4 GHz |
| 6 GHz | Wi-Fi 6E and Wi-Fi 7 | Large clean bandwidth, rules include low-power indoor, standard-power with coordination (AFC in the US), and WPA3 requirement. Availability differs by region |
| 3.3–4.2 GHz (n77/n78, CBRS in the US, local licenses in some countries) | Private LTE and 5G | Licensed or shared access, operator-grade mobility and QoS, planning resembles cellular |
| 60 GHz | Short-range, high-rate links | Line of sight, oxygen absorption, very small cells |
| 6–8.5 GHz UWB | Ranging and localization | Low power spectral density, covered in a separate topic |

Channel counts in the US give a sense of scale: about 25 non-overlapping 20 MHz channels in 5 GHz (including DFS), about 6 channels at 80 MHz (only 2 without DFS), and 59 channels at 20 MHz in 6 GHz (14 at 80 MHz, 7 at 160 MHz). Other regions have fewer.

#### Channel and Width Selection

- **Prefer 5 GHz and 6 GHz** for robot traffic. Keep 2.4 GHz for legacy devices, and where possible do not run Wi-Fi on every AP in that band, since 2.4 GHz cells are larger and add co-channel contention.
- **Use 20 MHz or 40 MHz channels in dense deployments.** Wider channels raise peak throughput but cut the number of reusable channels and raise the noise floor by 3 dB per doubling. Use 80 MHz only where the channel plan can still isolate neighboring cells.
- **Treat DFS carefully.** When radar is detected an AP must vacate the channel, and clients lose connectivity until they re-associate. Channel availability checks add delay at startup. For mobility-critical areas, prefer non-DFS channels or validate DFS behavior (including nearby radar sources such as weather radar and marine radar) before committing.
- **Avoid overlapping adjacent channels.** In 2.4 GHz use only 1, 6, and 11 (or the regional equivalent).
- **Plan coexistence** between Wi-Fi and 802.15.4 or Bluetooth devices in the same 2.4 GHz band, which means separating channels and checking the actual noise floor.

#### Channel Reuse Pattern

Adjacent cells must not share a channel, and same-channel cells should be separated by at least one cell diameter. In a regular layout, a three-channel pattern works for 2.4 GHz and a larger set is used in 5 GHz and 6 GHz.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 330" width="100%" font-family="sans-serif" font-size="12">
<text x="260" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Three-Channel Reuse Pattern (svg_diagram)</text>
<circle cx="70" cy="90" r="48" fill="currentColor" fill-opacity="0.06" stroke="currentColor" />
<text x="70" y="94" text-anchor="middle" fill="currentColor">Ch 1</text>
<circle cx="150" cy="90" r="48" fill="currentColor" fill-opacity="0.16" stroke="currentColor" />
<text x="150" y="94" text-anchor="middle" fill="currentColor">Ch 6</text>
<circle cx="230" cy="90" r="48" fill="currentColor" fill-opacity="0.28" stroke="currentColor" />
<text x="230" y="94" text-anchor="middle" fill="currentColor">Ch 11</text>
<circle cx="310" cy="90" r="48" fill="currentColor" fill-opacity="0.06" stroke="currentColor" />
<text x="310" y="94" text-anchor="middle" fill="currentColor">Ch 1</text>
<circle cx="110" cy="160" r="48" fill="currentColor" fill-opacity="0.28" stroke="currentColor" />
<text x="110" y="164" text-anchor="middle" fill="currentColor">Ch 11</text>
<circle cx="190" cy="160" r="48" fill="currentColor" fill-opacity="0.06" stroke="currentColor" />
<text x="190" y="164" text-anchor="middle" fill="currentColor">Ch 1</text>
<circle cx="270" cy="160" r="48" fill="currentColor" fill-opacity="0.16" stroke="currentColor" />
<text x="270" y="164" text-anchor="middle" fill="currentColor">Ch 6</text>
<circle cx="350" cy="160" r="48" fill="currentColor" fill-opacity="0.28" stroke="currentColor" />
<text x="350" y="164" text-anchor="middle" fill="currentColor">Ch 11</text>
<circle cx="150" cy="230" r="48" fill="currentColor" fill-opacity="0.16" stroke="currentColor" />
<text x="150" y="234" text-anchor="middle" fill="currentColor">Ch 6</text>
<circle cx="230" cy="230" r="48" fill="currentColor" fill-opacity="0.28" stroke="currentColor" />
<text x="230" y="234" text-anchor="middle" fill="currentColor">Ch 11</text>
<circle cx="310" cy="230" r="48" fill="currentColor" fill-opacity="0.06" stroke="currentColor" />
<text x="310" y="234" text-anchor="middle" fill="currentColor">Ch 1</text>
<circle cx="390" cy="230" r="48" fill="currentColor" fill-opacity="0.16" stroke="currentColor" />
<text x="390" y="234" text-anchor="middle" fill="currentColor">Ch 6</text>
<rect x="450" y="90" width="18" height="18" fill="currentColor" fill-opacity="0.06" stroke="currentColor" />
<text x="476" y="104" fill="currentColor">Ch 1</text>
<rect x="450" y="120" width="18" height="18" fill="currentColor" fill-opacity="0.16" stroke="currentColor" />
<text x="476" y="134" fill="currentColor">Ch 6</text>
<rect x="450" y="150" width="18" height="18" fill="currentColor" fill-opacity="0.28" stroke="currentColor" />
<text x="476" y="164" fill="currentColor">Ch 11</text>
<text x="260" y="310" text-anchor="middle" fill="currentColor" font-size="11">Neighboring cells never share a channel. Same-channel cells are separated by about one cell diameter.</text>
</svg>

#### Transmit Power and Data Rates

- **Match AP power to client power.** An AP transmitting at 23 dBm to a robot that can reach back at 14 dBm creates a downlink that looks better than the uplink really is. The robot hears the AP, associates, and then cannot be heard. Dense designs often use AP power in the low-to-mid teens of dBm so cell sizes are balanced and co-channel interference is lower [Inference, tune per site].
- **Raise the minimum basic data rate** (for example to 12 or 24 Mbps in 5 GHz). This shrinks the effective cell, reduces beacon and management airtime, and discourages clients from holding weak associations.
- **Control multicast and broadcast.** These frames are sent at a basic rate, and their airtime cost grows with cell size and client count.

### RF Planning Process

```mermaid
flowchart TD
    R[Requirements: coverage, capacity, latency, roaming, devices] --> S[Spectrum and regulatory review]
    S --> B[Baseline survey: spectrum analysis and existing networks]
    B --> P[Predictive model: floor plan, materials, racking, AP candidates]
    P --> D[Design: AP positions, antennas, channels, power, rates]
    D --> V[Validation survey: AP-on-a-stick and robot-in-the-loop]
    V --> Q{Meets targets?}
    Q -- No --> D
    Q -- Yes --> I[Installation and as-built documentation]
    I --> A[Acceptance tests: coverage, throughput, roaming, failover]
    A --> M[Monitoring and re-survey triggers]
    M --> B
```

#### Requirements Gathering

Capture requirements as measurable numbers before choosing hardware.

| Category | Questions to answer |
| --- | --- |
| Coverage | Which areas, aisles, floors, outdoor zones, elevators, and docks need service? Are there areas that must have none (restricted)? |
| Clients | How many robots and devices, what radio chipsets, antennas, and transmit power? What is the oldest or weakest client? |
| Traffic | Per-robot uplink and downlink rates, burstiness, protocols (DDS, MQTT, video, SSH), multicast needs |
| Latency and jitter | Worst acceptable round-trip time, jitter, and packet loss for control, telemetry, and teleoperation |
| Mobility | Speeds, paths, density of robots per area, roaming frequency |
| Availability | Required uptime, redundancy (dual radios, overlapping coverage), and behavior on link loss |
| Environment | Materials, racking height and fill level, metal, liquids, moving machinery, outdoor weather |
| Security | Authentication method, segmentation, rogue AP detection, compliance |
| Regulation | Allowed bands, power, DFS, indoor and outdoor restrictions |
| Growth | Future robot count, new areas, and new traffic types |

Convert application data into bandwidth. A sensor stream of messages of size $s$ bytes at rate $f$ Hz needs:

$$B = 8\,f\,s \quad \text{[bit/s]}$$

For example, 10 Hz of 100 KB compressed camera frames needs $8 \times 10 \times 100{,}000 = 8$ Mbps per robot, before protocol overhead.

### Site Survey Types

| Type | What it is | When used | Limitations |
| --- | --- | --- | --- |
| **Predictive survey** | Software model using a floor plan, material attenuation, and simulated APs | Early design, budgeting, option comparison | Accuracy depends on model inputs and calibration |
| **Passive survey** | Walk the site with a survey adapter and record signal, noise, channels, and neighbors without associating | Baseline of existing RF, coverage mapping, rogue and neighbor detection | Does not show actual client throughput or roaming |
| **Active survey** | Associate to the network and measure throughput, latency, loss, and PHY rates while walking | Validating performance on the real network | Needs a working network, results depend on the survey client |
| **AP-on-a-stick (APoS) survey** | Temporary AP on a pole at the planned height and power, measured from the floor | Verifying design assumptions before installation | Labor intensive, tests one AP at a time |
| **Spectrum analysis survey** | Use a spectrum analyzer or SDR to find non-Wi-Fi interference and measure the noise floor | Industrial environments with drives, welders, radars, microwaves | Needs interpretation skills and dwell time |
| **Validation survey** | Post-installation measurement against design targets | Acceptance and commissioning | Reflects conditions on the survey day |
| **Robot-in-the-loop survey** | Log RF metrics on the robot itself while it runs real routes | Robotics deployments | Needs logging software and position tagging |

#### Why the Survey Client Matters

A survey adapter is not the robot. Differences in antenna gain, orientation, chassis shielding, noise figure, and roaming logic can shift readings by 5 to 15 dB or more [Inference, device dependent]. The standard mitigations are:

1. **Calibrate an offset.** Measure the robot radio and the survey adapter at the same positions and orientations, and apply the average difference to the survey data.
2. **Survey with the robot's own radio** where possible, mounted as in production, and log through the operating system (see the logging example below).
3. **Survey in several orientations** (the robot facing different directions), because directional patterns and body shadowing change the result.

### Survey Procedure

1. **Prepare a scaled floor plan** with walls, racking, columns, doors, elevators, and docks marked. Calibrate scale against a known dimension, and mark robot paths and no-go zones.
2. **Record materials and attenuation.** Metal racking, concrete, glass, liquids, and stored goods have very different losses. Measure attenuation on the site rather than relying on defaults.
3. **Survey the spectrum** with a spectrum analyzer. Record the noise floor, persistent interferers, duty cycle, and radar events across the intended bands and over a representative time of day.
4. **Run a baseline passive survey** to identify existing APs, channels, signal levels, and rogue devices.
5. **Build a predictive model** and place candidate APs. Pick antenna types and mounting heights deliberately (see below).
6. **Run APoS validation** at representative locations (open aisle, between racks, near corners, at docks, in elevators). Compare measured signal and SNR to the model and recalibrate it.
7. **Finalize the channel and power plan,** including backup coverage.
8. **Install, then run a full validation survey** with both the survey adapter and the robot, at working load, in both directions.
9. **Perform acceptance tests** (throughput, latency, roaming, failover) along real routes.
10. **Deliver documentation:** AP schedule with locations, heights, orientation, channels, and powers; heatmaps; measurement logs; test results; photos of mounting; and the re-survey triggers.

#### Typical Design Targets

The following are common planning guidelines for real-time applications. Adjust them to the application requirements and vendor guidance.

| Metric | Common target | Why |
| --- | --- | --- |
| Primary AP signal at the client | ≥ −67 dBm everywhere on the robot path | Supports mid-to-high MCS and gives margin for fading |
| Secondary AP signal | ≥ −70 dBm at the same locations | Allows roaming and failover without a coverage hole |
| SNR | ≥ 25 dB (higher for high MCS or 80 MHz) | Keeps usable MCS and low retries |
| Noise floor | Close to the theoretical floor (about −95 dBm for 20 MHz) | A noise floor 10 dB or more above this signals non-Wi-Fi interference |
| Co-channel APs audible | At most 1 or 2 above −82 dBm at any point | Limits contention |
| Channel utilization | Below about 50% at peak | Keeps latency predictable |
| Retry rate | Below about 10% | Retries indicate interference or weak links |
| Packet loss | Below about 1% (application specific) | Control and telemetry reliability |
| Roam time | Tens of milliseconds for latency-critical use | Keeps control loops alive across APs |

#### Logging RF Metrics on the Robot

On a Linux robot, `iw` reports link metrics. The following commands are a minimal starting point (adapter names and permissions vary):

```bash
iw dev wlan0 link              # BSSID, frequency, signal, bitrates
iw dev wlan0 station dump      # per-station statistics including retries and failures
iperf3 -s                      # on a wired server
iperf3 -c <server> -u -b 20M -t 60 --get-server-output   # UDP throughput, loss, jitter
ping -i 0.02 -c 3000 <server>  # latency distribution (intervals under 0.2 s need root)
```

A parser turns `iw dev wlan0 link` output into fields that can be logged alongside the robot pose:

```python
import re

SAMPLE = """Connected to 3c:84:6a:12:34:56 (on wlan0)
\tSSID: RoboNet
\tfreq: 5500
\tsignal: -63 dBm
\trx bitrate: 433.3 MBit/s VHT-MCS 4 80MHz VHT-NSS 2
\ttx bitrate: 390.0 MBit/s VHT-MCS 7 80MHz short GI VHT-NSS 1
"""

def parse_iw_link(text):
    out = {}
    m = re.search(r"Connected to ([0-9a-f:]{17})", text)
    if m: out["bssid"] = m.group(1)
    m = re.search(r"freq:\s*(\d+)", text)
    if m: out["freq_mhz"] = int(m.group(1))
    m = re.search(r"signal:\s*(-?\d+)\s*dBm", text)
    if m: out["rssi_dbm"] = int(m.group(1))
    m = re.search(r"tx bitrate:\s*([\d.]+)\s*MBit/s", text)
    if m: out["tx_mbps"] = float(m.group(1))
    return out

print(parse_iw_link(SAMPLE))
```

**Output**

```text
{'bssid': '3c:84:6a:12:34:56', 'freq_mhz': 5500, 'rssi_dbm': -63, 'tx_mbps': 390.0}
```

Sampling at 1 to 5 Hz while the robot drives its routes, and tagging each record with the localization pose and a timestamp, produces a heatmap from the robot's own point of view. BSSID changes in the log mark roaming events. The output format of tools differs across drivers and versions, so adapt the parser.

### Coverage Modeling

#### Predictive Coverage Example

A simple multi-wall model shows how coverage gaps appear and how an extra AP fixes them. The area is 60 m by 20 m. A racking block at x = 30 m spans y = 0 to 14 m and adds 12 dB of loss to any path crossing it. The model is uplink-limited (robot EIRP 16 dBm, AP receive gain 4 dBi), with a path loss exponent of 3.5 at 5.5 GHz. Each character is a 2 m by 2 m cell: `#` is −55 dBm or better, `+` is −67 to −55 dBm, `-` is −75 to −67 dBm, `.` is below −75 dBm, and `A` marks an AP.

```python
import math
c = 299792458.0
pl0 = 20*math.log10(4*math.pi*5.5e9/c)
n = 3.5
eirp = 14 + 2          # robot transmit power plus antenna gain
rx_g = 4               # AP receive antenna gain
walls = [((30, 0), (30, 14), 12.0)]    # (end 1, end 2, loss in dB)

def ccw(a, b, c_):
    return (c_[1]-a[1])*(b[0]-a[0]) - (b[1]-a[1])*(c_[0]-a[0])

def inter(p1, p2, q1, q2):
    d1 = ccw(p1, p2, q1); d2 = ccw(p1, p2, q2)
    d3 = ccw(q1, q2, p1); d4 = ccw(q1, q2, p2)
    return d1*d2 < 0 and d3*d4 < 0

def rssi(ap, pt):
    d = max(math.dist(ap, pt), 1.0)
    pl = pl0 + 10*n*math.log10(d)
    for w1, w2, loss in walls:
        if inter(ap, pt, w1, w2):
            pl += loss
    return eirp + rx_g - pl

def show(aps, label):
    print(label)
    xs = list(range(0, 61, 2)); ys = list(range(20, -1, -2))
    tot = g67 = g75 = 0
    for y in ys:
        row = ""
        for x in xs:
            r = max(rssi(a, (x, y)) for a in aps)
            ch = "#" if r >= -55 else "+" if r >= -67 else "-" if r >= -75 else "."
            if (x, y) in aps: ch = "A"
            row += ch
            tot += 1; g67 += r >= -67; g75 += r >= -75
        print(f"y={y:2d} {row}")
    print("cells", tot, " >=-67:", round(100*g67/tot, 1), "%  >=-75:", round(100*g75/tot, 1), "%")

show([(10, 10), (50, 10)], "TWO APs")
show([(10, 10), (50, 10), (30, 17), (30, 3)], "FOUR APs")
```

**Output**

```text
TWO APs
y=20 -+++++++++-----------+++++++++-
y=18 +++++++++++---------+++++++++++
y=16 +++++#++++++-------++++++#+++++
y=14 +++#####++++-------++++#####+++
y=12 +++#####++++-------++++#####+++
y=10 ++###A###+++-------+++###A###++
y= 8 +++#####++++-------++++#####+++
y= 6 +++#####++++-------++++#####+++
y= 4 +++++#++++++-------++++++#+++++
y= 2 +++++++++++---------+++++++++++
y= 0 -+++++++++-----------+++++++++-
cells 341  >=-67: 72.7 %  >=-75: 100.0 %
FOUR APs
y=20 -++++++++++++#####++++++++++++-
y=18 ++++++++++++#######++++++++++++
y=16 +++++#++++++#######++++++#+++++
y=14 +++#####+++++#####+++++#####+++
y=12 +++#####++++++###++++++#####+++
y=10 ++###A###+++++++++++++###A###++
y=8 +++#####++++++###++++++#####+++
y=6 +++#####+++++#####+++++#####+++
y=4 +++++#++++++#######++++++#+++++
y=2 ++++++++++++#######++++++++++++
y=0 -++++++++++++#####++++++++++++-
cells 341  >=-67: 98.8 %  >=-75: 100.0 %
```

With two APs, the area behind the racking falls into the −67 to −75 dBm band (`-`), and only 72.7% of cells meet the −67 dBm target. Adding two APs above and below the obstruction raises that to 98.8%. This is a toy model (no multipath, a single wall, no AP antenna pattern, no 3D geometry), and it shows the workflow: model, find the holes, add or move APs, and then confirm with measurements.

#### Antenna and Mounting Choices

- **Omnidirectional ceiling antennas** radiate in a donut pattern with a null directly below. In a high bay (8–12 m), the cell near the floor beneath the AP can be weaker than at a distance, and the effective radius is small.
- **Directional antennas** (patch or sector) mounted on columns or racking and aimed down aisles concentrate energy where robots drive. They also reduce co-channel interference between aisles.
- **Mount height** trades line of sight over obstructions against distance to the floor. Very high mounting reduces the horizontal reach at floor level.
- **Polarization and orientation.** Use consistent polarization where possible, and test robots in multiple orientations because chassis-mounted antennas change pattern with direction.
- **Cabling and connectors** add loss (about 1 dB for short runs at 5 GHz, much more for long coax). Include them in the budget.
- **Outdoor equipment** needs weatherproof enclosures, lightning protection, grounding, and mast stability. Wind-induced sway can misalign narrow-beam antennas.

### Capacity Planning

Coverage tells you whether a link exists. **Capacity** tells you whether there is airtime. Wi-Fi is a shared medium: every transmission, including management frames, retries, and slow-rate frames, occupies the channel for everyone in range.

For a client $i$ with application rate $R_i$ and effective MAC-layer throughput $T_i$ on its current link, the airtime fraction it consumes is $R_i/T_i$. The cell is within budget when:

$$\sum_i \frac{R_i}{T_i} \le u$$

where $u$ is the target utilization (for example 0.5 for a design that needs low latency). A low-rate client consumes far more airtime per bit than a high-rate one (the "multi-rate" or "slow client" effect).

**Example**

One AP serves 8 robots, each offering 3 Mbps. Four are near the AP (effective 150 Mbps), three are mid-cell (60 Mbps), and one is at the cell edge (20 Mbps).

```python
clients = [("near", 4, 150, 3.0), ("mid", 3, 60, 3.0), ("edge", 1, 20, 3.0)]
# (name, count, effective Mbps, offered Mbps each)
tot_air = 0; tot_load = 0
for name, cnt, eff, load in clients:
    air = cnt*load/eff; tot_air += air; tot_load += cnt*load
    print(f"{name:5s} n={cnt} eff={eff:>3} Mbps load={cnt*load:5.1f} Mbps airtime={air*100:5.1f}%")
print("total airtime %", round(tot_air*100, 1), " total load", tot_load)
for name, cnt, eff, load in clients:
    air = cnt*load/eff
    print(f"{name:5s} share of airtime {100*air/tot_air:4.1f}%  share of traffic {100*cnt*load/tot_load:4.1f}%")
```

**Output**

```text
near  n=4 eff=150 Mbps load= 12.0 Mbps airtime=  8.0%
mid   n=3 eff= 60 Mbps load=  9.0 Mbps airtime= 15.0%
edge  n=1 eff= 20 Mbps load=  3.0 Mbps airtime= 15.0%
total airtime % 38.0  total load 24.0
near  share of airtime 21.1%  share of traffic 50.0%
mid   share of airtime 39.5%  share of traffic 37.5%
edge  share of airtime 39.5%  share of traffic 12.5%
```

The single edge robot carries 12.5% of the traffic and uses 39.5% of the airtime. Fixing the edge coverage frees more capacity than adding bandwidth. This calculation ignores management frames, beacons, retries, contention overhead, and co-channel neighbors, so treat the 38% as a lower bound and validate with measurements of channel utilization.

#### Capacity Design Practices

- Size cells by **airtime**, not by client count alone.
- Keep traffic off the radio link that does not need to be there. Run perception on the robot, compress images and point clouds, and subscribe only to the topics a remote consumer needs.
- Use **QoS** (WMM access categories with DSCP mapping) to protect control and telemetry traffic from bulk transfers such as logs and map uploads.
- Schedule **large transfers** (firmware, map and log upload) to docking stations on wired links or to off-peak windows.
- Separate high-priority robot traffic from guest and enterprise devices by SSID and VLAN, and consider a dedicated radio or band for robots.

### Mobility and Roaming Design

Robots cross cell boundaries repeatedly. The client decides when to roam, so the infrastructure and client configuration must make the decision early, reliably, and fast.

#### Roaming Mechanisms in Wi-Fi

| Mechanism | Standard | What it does |
| --- | --- | --- |
| Neighbor reports | 802.11k | AP tells the client which nearby APs and channels to scan, shortening the scan |
| BSS transition management | 802.11v | AP suggests that a client move to a better AP |
| Fast BSS Transition | 802.11r | Pre-derived keys allow reassociation with a shortened handshake |
| Opportunistic key caching and PMK caching | Vendor and standard variants | Avoids a full authentication on return to a previously used AP |

Typical roams without fast-transition support can take hundreds of milliseconds to seconds with enterprise authentication, while fast transition usually brings that to tens of milliseconds. Results vary with client drivers, security mode, and the infrastructure [Inference, validate on the actual client].

```mermaid
sequenceDiagram
    participant R as Robot (client)
    participant A1 as AP 1 (current)
    participant A2 as AP 2 (target)
    R->>A1: Traffic continues, signal falls below roam threshold
    R->>A1: Neighbor report request (802.11k)
    A1-->>R: Neighbor list with channels
    R->>R: Scan only the listed channels
    A1-->>R: BSS transition management request (802.11v, optional)
    R->>A2: FT authentication request (802.11r)
    A2-->>R: FT authentication response
    R->>A2: Reassociation request
    A2-->>R: Reassociation response
    R->>A2: Traffic resumes
    Note over R,A2: Gap in traffic equals roam time
```

#### Design Rules for Roaming

- **Provide overlap.** At the point where the current AP drops to the roam threshold, a second AP should already be at about −70 dBm or better. A common guideline is 15–20% overlap between adjacent cells [Inference].
- **Verify the roam threshold on the robot.** Client drivers use different triggers. Some hold the weak AP long after a better one is available (a "sticky client"). Configure the client's roaming aggressiveness if it exposes this setting, and test on real routes.
- **Keep one Layer 2 domain** (or use a controller-based tunnel) across the roaming area so the robot keeps its IP address. A change of subnet breaks DDS, TCP, and SSH sessions unless the architecture handles it.
- **Disable features that stall clients,** such as aggressive power saving and background scans on the robot during critical motion.
- **Check the overlap time.** If a robot moves at speed $v$ through an overlap region of length $\ell$, it has $t = \ell/v$ to complete a roam.

**Example**

With 6 m of overlap and a robot at 2 m/s, the available time is $6/2 = 3$ s. A 160 ms roam fits comfortably, but a multi-second roam with full re-authentication does not.

#### Measuring Roam Gaps

A continuous ping or application heartbeat at a fixed interval makes roams visible as gaps. The following script finds gaps in a synthetic reply log (replies every 20 ms with two simulated roam events):

```python
stamps = []
t = 0
while t <= 20000:
    if (5000 < t < 5160) or (12400 < t < 12450):
        t += 20; continue
    stamps.append(t); t += 20
gaps = [(a, b-a) for a, b in zip(stamps, stamps[1:]) if b-a > 40]
for a, g in gaps: print(f"gap after t={a} ms: {g} ms")
print("max gap", max(b-a for a, b in zip(stamps, stamps[1:])), "ms; replies", len(stamps))
```

**Output**

```text
gap after t=5000 ms: 160 ms
gap after t=12400 ms: 60 ms
max gap 160 ms; replies 992
```

In real tests, correlate each gap with the BSSID change in the robot's RF log to separate roaming gaps from interference-induced loss. Compare the maximum gap against the control timeout so you know the margin.

### Robotics-Specific Considerations

#### Client Radio and Antennas

- Robot radios are often **laptop-class or embedded modules** inside metal enclosures with short, low-gain antennas. Specify external antennas, mount them on the top of the robot clear of metal, and test the final mounting.
- **Antenna orientation** changes as a robot turns. Two antennas with spatial diversity reduce nulls, and a survey must include rotation.
- Verify **radio capabilities:** supported bands, channel widths, DFS support, 6 GHz support, 802.11k/v/r support, and WPA3 support.
- **Transmit power on clients is lower than on APs** and cannot be raised arbitrarily. Design to the uplink.

#### Traffic Patterns and Middleware

- Robot data is **uplink-heavy** (cameras, lidar, maps, logs) and bursty.
- **Discovery traffic over Wi-Fi.** ROS 2 with DDS uses multicast for automatic discovery by default. Multicast on Wi-Fi is delivered at a basic data rate and, for sleeping clients, after the DTIM beacon, so it is slow and airtime-expensive in large cells. Options include unicast peer lists, a discovery server (for example Fast DDS Discovery Server), restricting the discovery range (recent ROS 2 distributions provide environment variables for this), or middleware designed for lossy links such as Zenoh-based bridges. Verify the options supported by the ROS 2 distribution and middleware in use.
- **Bandwidth shaping.** Throttle or compress high-rate topics at the source, and use QoS policies (best effort versus reliable) deliberately, since reliable retransmission amplifies the cost of a weak link.
- **Time-sensitive control.** Keep real-time control loops on the robot. Use wireless for supervision, task assignment, and telemetry, with explicit timeouts.

#### Environment and Dynamics

- **Inventory changes attenuation.** Racking full of liquids, metal goods, or packaged product absorbs far more than empty racks. Survey at representative load, and plan margin for seasonal peaks.
- **People, forklifts, and other robots** are moving obstructions, so plan margin and overlapping coverage.
- **Elevators and metal-lined rooms** behave as shielded boxes. Provide an AP in or at the elevator, and plan handoffs at floor transitions.
- **Doors and dock areas** often have very different RF conditions from the aisles.
- **Outdoor yards** add weather, foliage growth, and long-range links. Use directional antennas, keep Fresnel clearance, and re-verify after construction or vegetation growth.

#### Safety and Failure Behavior

- Wi-Fi delivery is probabilistic and its latency is variable. **Do not use standard Wi-Fi for emergency stop or other safety functions.** Where wireless safety is required, use a safety-rated protocol and hardware designed and certified for that purpose.
- Define **link-loss behavior:** timeouts on commands, heartbeat monitoring, a safe stop or hold, and a return-to-dock or wait-for-reconnect policy.
- Design **redundancy** for availability-critical areas: overlapping AP coverage, dual-radio or multi-link clients, and a wired fallback at docks.

### Interference Analysis

Interference can be **co-channel** (another Wi-Fi network on the same channel), **adjacent-channel** (a nearby channel with strong signals), or **non-Wi-Fi** (any other emitter). Wi-Fi interference is visible to a Wi-Fi survey tool, while non-Wi-Fi sources need a spectrum analyzer or software-defined radio.

| Source | Typical effect |
| --- | --- |
| Neighboring Wi-Fi networks | Co-channel contention, raised channel utilization |
| Microwave ovens | Bursts in 2.4 GHz around the oven duty cycle |
| Bluetooth and 802.15.4 devices | Raised noise in 2.4 GHz |
| Video senders and legacy wireless cameras | Wide, persistent noise in 2.4 GHz or 5 GHz |
| Variable-frequency drives, arc welders, motors | Broadband noise, often bursty, mainly at lower frequencies but can reach higher |
| Radar (weather, marine, airport) | DFS events in 5 GHz |
| Other UWB or high-power transmitters | Receiver desensitization or blocking in nearby bands |
| Poorly shielded equipment | Narrowband spurs |

#### Spectrum Survey Practice

- **Measure over time,** not once. Intermittent sources appear only when the equipment runs. Use a waterfall or persistence display and log duty cycle.
- **Check the noise floor** in each band. A noise floor well above the thermal value indicates a non-Wi-Fi source and reduces SNR everywhere.
- **Locate the source** by moving the analyzer with a directional antenna while watching signal strength.
- **Mitigate:** change channel or band, move the AP, use directional antennas, shield or relocate the source, add filtering or ferrites, or in some cases replace non-compliant equipment.
- **Record findings** in the survey report so that a later change in noise can be traced.

### Other Technologies

#### Private Cellular (LTE and 5G)

Private cellular offers licensed or managed spectrum, stronger mobility handling, and predictable QoS, at the cost of planning that resembles a mobile operator network.

- Coverage is planned with **RSRP** (reference signal received power), **RSRQ** (quality), and **SINR**. As a rough planning guide, an RSRP of about −100 dBm and SINR of about 0 to 5 dB are often cited as cell-edge thresholds for basic service, and much higher values are needed for high-throughput uplink [Inference, vendor and band dependent].
- Robot traffic is uplink-heavy, so the **TDD uplink/downlink ratio** and the UE's limited transmit power (typically 23 dBm for power class 3) are central to the design.
- **Spectrum** depends on national rules (shared access, local licenses, or operator-provided slices).
- Planning tools model cell sites, antenna tilt, handover regions, and neighbor interference. Handover parameters matter as much as Wi-Fi roaming thresholds.

#### Low-Power and Mesh Networks

For LoRa, Zigbee, Thread, and similar technologies, planning rests on the same link budget and fade margin concepts, together with **packet reception ratio (PRR)** measurements:

- Keep at least two good router neighbors per node, and design for a fade margin of at least 10 dB on every hop [Inference, link dependent].
- Test with real devices at their final mounting positions and measure PRR over hours, not minutes.
- Check coexistence with Wi-Fi in 2.4 GHz and choose channels deliberately.
- Keep gateway and router placement stationary and powered.

#### Ranging and Localization Systems

UWB and similar systems need anchors with line of sight and good geometry rather than uniform coverage. Their survey emphasizes anchor placement, calibration, and NLOS analysis, and the radio plan must avoid interference between neighboring cells.

### Tools and Equipment

| Category | Examples | Notes |
| --- | --- | --- |
| Survey software | Ekahau, NetAlly AirMagnet, Hamina, TamoGraph, iBwave | Predictive modeling, measurement, heatmaps, reporting. Features and licensing vary |
| Survey adapters | Vendor-certified USB or integrated adapters | Calibrated, but different from the production client |
| Spectrum analyzers | Dedicated Wi-Fi spectrum analyzers, general benchtop or handheld analyzers, software-defined radios | Needed for non-Wi-Fi interference |
| Packet capture | Monitor-mode adapters with Wireshark, Kismet | Frame-level view of retries, rates, roaming, and management frames |
| Throughput tools | iperf3, application-level tests | Measure TCP and UDP rate, loss, and jitter |
| AP-on-a-stick kit | Pole or tripod, battery power, calibrated AP | Mimics the planned installation |
| Measuring equipment | Laser measure, floor plan scale references | Accurate positions and heights |
| Robot logging | `iw`, `nl80211` tools, ROS 2 bag recording with pose | Robot-in-the-loop heatmaps |

Treat vendor claims about tool accuracy skeptically, and cross-check a few measurement points with a second device.

### Validation and Acceptance Testing

Acceptance testing checks the installed system against the numeric targets defined in requirements.

| Test | Method | Pass criteria (examples, set per project) |
| --- | --- | --- |
| Coverage | Walk or drive all robot paths and log RSSI, SNR, BSSID | ≥ −67 dBm primary, ≥ −70 dBm secondary, no gaps |
| Throughput | iperf3 TCP and UDP uplink and downlink at sampled points | Meets per-robot demand with margin |
| Latency and jitter | Fixed-interval ping or application heartbeat along routes | 95th and 99th percentile under the control threshold |
| Packet loss | UDP stream at the application rate | Below target loss |
| Roaming | Repeat robot routes across cell boundaries, log gaps and BSSID changes | Max gap below control timeout with margin |
| Load | Run the full robot fleet and background traffic | Channel utilization and latency within targets |
| Failover | Disable an AP or uplink | Clients reconnect within the required time |
| Interference | Repeat spectrum scan with equipment running | Noise floor and utilization within limits |
| Security | Verify authentication, segmentation, and rogue AP detection | Meets policy |
| Environmental | Repeat key tests at representative inventory and traffic levels | Same pass criteria |

Report distributions (median, 95th, and 99th percentile) in addition to averages, because average values hide the rare failures that stop robots.

### Operations and Maintenance

- **Monitor continuously.** Track per-AP and per-client RSSI, SNR, retry rate, channel utilization, roam counts, and noise floor. Alert on trends before robots fail.
- **Define re-survey triggers:** layout or racking changes, new machinery, new tenants or neighboring networks, a change in robot hardware or antennas, firmware or driver updates that alter roaming, and repeated roaming or retry alarms.
- **Version-control the configuration:** channel plan, powers, SSIDs, minimum rates, and AP locations.
- **Manage firmware** on APs, controllers, and robot radios with staged rollouts and a rollback path, and retest roaming after any change.
- **Plan spares and replacement procedures** so a failed AP can be replaced with identical configuration quickly.
- **Maintain security hygiene:** certificate and key rotation, rogue AP detection, and segmented networks.

### Common Pitfalls

- **Surveying with a different device than the robot's radio** and assuming the readings transfer.
- **Designing for the downlink.** AP power can be much higher than client power, which hides an uplink-limited cell.
- **Setting AP power too high.** Large cells increase co-channel interference and reduce reuse, and robots hold weak associations.
- **Ignoring airtime.** A design based only on coverage can be saturated by a few slow clients.
- **Surveying an empty facility.** Stored goods, machinery, and people change attenuation.
- **Using wide channels everywhere.** This leaves too few channels for reuse in dense areas.
- **Using DFS channels without testing,** resulting in unexpected channel changes and disconnects.
- **Assuming roaming works.** Client drivers differ, and roams that take seconds break control sessions.
- **Leaving multicast discovery unmanaged** on a large Wi-Fi cell.
- **Treating predictive heatmaps as proof.** Models are only as good as their inputs and need measurement validation.
- **Neglecting non-Wi-Fi interference** because the Wi-Fi tool shows clean channels.
- **Skipping documentation and re-survey policy,** so the design degrades unnoticed.
- **Relying on Wi-Fi for safety functions.** Use safety-rated mechanisms and defined link-loss behavior.

**Conclusion**

RF planning and site surveying turn wireless connectivity from an assumption into an engineered property. The core workflow is to define measurable requirements, model the environment, validate with measurements taken by the actual robot radio, and then verify coverage, capacity, interference, and roaming against explicit acceptance criteria. Link budgets show where range is limited, usually on the weaker uplink. Airtime calculations show where capacity is limited, often by slow edge clients. Roaming design and measured gaps show whether mobile robots keep their sessions alive. Because facilities, inventory, and neighboring networks change, the survey is never finished: monitoring, re-survey triggers, and a safe response to link loss keep the system dependable over its lifetime.

**Related Topics**

- Wi-Fi 6, 6E, and 7 features for industrial deployments (OFDMA, TWT, multi-link operation)
- Private 5G and LTE network planning, spectrum licensing, and network slicing
- Time-Sensitive Networking and deterministic wireless
- DDS discovery tuning, Zenoh, and ROS 2 over lossy networks
- Antenna theory and pattern measurement for mobile platforms
- Spectrum analysis techniques and software-defined radio for interference hunting
- Fast roaming internals: 802.11r key hierarchies and controller architectures
- Outdoor point-to-point link engineering, mast design, and lightning protection
- Mesh network planning for Zigbee, Thread, and LoRa
- UWB anchor placement, geometry, and calibration
- Wireless security architecture: WPA3, 802.1X, segmentation, rogue detection
- Wireless network monitoring and telemetry pipelines
- Functional safety and safety-rated wireless protocols