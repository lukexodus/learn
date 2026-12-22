## GNSS, RTK and Indoor Positioning


### Scope and Conventions

This reference covers absolute and infrastructure-based positioning for robots and automated systems: satellite navigation (GNSS), differential and carrier-phase techniques (DGNSS, RTK, PPK, PPP), and indoor or GNSS-denied positioning (UWB, BLE, Wi-Fi, ultrasonic, optical, magnetic, and fiducial-based systems). It spans signal structure, error budgets, observables, estimation, integer ambiguity resolution, corrections transport, receiver and antenna design, interfaces, integrity, fusion with inertial and odometry sensors, and selection criteria.

Constellation status, signal availability, accuracy figures, and product capabilities are typical class values. Real behavior varies by receiver, firmware, antenna, sky visibility, correction service, and environment, so validate against current datasheets, service specifications, and field tests. Frames: ECEF (Earth-centered, Earth-fixed), geodetic (latitude $\varphi$, longitude $\lambda$, height $h$), and local ENU (East-North-Up). Robotics uses a local tangent frame with $X$ east, $Y$ north, $Z$ up for ENU [ROS REP 103 recommends ENU for global frames and body frames with $X$ forward].

**Key Points**

- GNSS provides absolute position and time by measuring pseudoranges (code) and carrier phase to multiple satellites and solving for position plus receiver clock bias.
- Standalone, single-frequency GNSS typically achieves meter-class horizontal accuracy. Multi-frequency receivers reduce ionospheric error, and SBAS or DGNSS improves further.
- RTK uses carrier-phase observables and a nearby base station or network to reach centimeter-class accuracy, provided integer ambiguities are resolved (fixed solution).
- Fixed versus float status, correction age, and baseline length determine whether RTK accuracy claims are valid at a given moment.
- GNSS degrades or fails under canopy, in urban canyons, indoors, under bridges, and in the presence of jamming or spoofing, so robust systems fuse GNSS with inertial, odometry, LiDAR, or camera data and monitor integrity.
- Indoor positioning is a family of technologies with very different accuracy, infrastructure, and failure characteristics. UWB offers decimeter-class ranging, BLE and Wi-Fi are typically meter-class, and fiducial or map-based methods rely on onboard perception.

### Positioning Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 280" width="100%" role="img" aria-label="Positioning architecture from sensors to fused pose">
<title>Positioning Architecture (svg_diagram)</title>
<g font-family="sans-serif" fill="currentColor" text-anchor="middle">
<text x="450" y="24" font-size="16" font-weight="bold">Positioning Architecture (svg_diagram)</text>
<rect x="15" y="45" width="150" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="90" y="68" font-size="12" font-weight="bold">GNSS receiver</text>
<text x="90" y="86" font-size="11">Code + carrier, multi-band</text>
<rect x="15" y="110" width="150" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="90" y="133" font-size="12" font-weight="bold">Corrections</text>
<text x="90" y="151" font-size="11">NTRIP / SBAS / PPP / L-band</text>
<rect x="15" y="175" width="150" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="90" y="198" font-size="12" font-weight="bold">Indoor radio</text>
<text x="90" y="216" font-size="11">UWB / BLE / Wi-Fi</text>
<rect x="15" y="240" width="150" height="35" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="90" y="263" font-size="12" font-weight="bold">IMU + odometry</text>
<rect x="330" y="95" width="200" height="100" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="430" y="125" font-size="13" font-weight="bold">Fusion estimator</text>
<text x="430" y="146" font-size="11">EKF / ESKF / factor graph</text>
<text x="430" y="164" font-size="11">Outlier gating, integrity</text>
<text x="430" y="182" font-size="11">Time alignment</text>
<rect x="695" y="45" width="190" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="790" y="68" font-size="12" font-weight="bold">Global pose</text>
<text x="790" y="86" font-size="11">ENU / map frame + covariance</text>
<rect x="695" y="110" width="190" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="790" y="133" font-size="12" font-weight="bold">Velocity / heading</text>
<text x="790" y="151" font-size="11">Doppler, dual-antenna, IMU</text>
<rect x="695" y="175" width="190" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="790" y="198" font-size="12" font-weight="bold">Quality flags</text>
<text x="790" y="216" font-size="11">Fix type, HDOP, age, status</text>
</g>
<g stroke="#888" stroke-width="1.5" marker-end="url(#pa)" fill="none">
<line x1="165" y1="72" x2="328" y2="125" />
<line x1="165" y1="137" x2="328" y2="140" />
<line x1="165" y1="202" x2="328" y2="160" />
<line x1="165" y1="257" x2="328" y2="180" />
<line x1="530" y1="125" x2="693" y2="72" />
<line x1="530" y1="145" x2="693" y2="137" />
<line x1="530" y1="165" x2="693" y2="202" />
</g>
</svg>

### Part 1: GNSS Fundamentals

#### Constellations and Signals

| System | Operator | Typical Signals (civil) | Notes |
| --- | --- | --- | --- |
| GPS | United States | L1 C/A (1575.42 MHz), L2C (1227.60 MHz), L5 (1176.45 MHz), L1C | Modernized signals roll out with newer satellite blocks |
| GLONASS | Russia | G1, G2 (FDMA), newer CDMA signals | FDMA introduces inter-channel biases in receivers |
| Galileo | European Union | E1 (1575.42 MHz), E5a (1176.45 MHz), E5b (1207.14 MHz), E6 | Wideband E5 signals offer strong multipath resistance |
| BeiDou | China | B1I, B1C, B2a, B2b, B3I | Includes GEO and IGSO satellites with regional emphasis |
| QZSS, NavIC/IRNSS | Japan, India | Regional augmentation and regional constellation | Regional coverage; QZSS provides centimeter-level augmentation services (CLAS) in Japan |

Multi-constellation, multi-frequency receivers track more satellites with more geometric diversity, and dual-frequency measurements allow first-order removal of ionospheric delay. Satellite counts, signal health, and service status change over time, so confirm current status with the operators' official service documents.

Carrier wavelength is $\lambda=c/f$. For L1 at 1575.42 MHz, $\lambda\approx19.0$ cm. For L2 at 1227.60 MHz, $\lambda\approx24.4$ cm. For L5 at 1176.45 MHz, $\lambda\approx25.5$ cm.

#### Signal Structure

A GNSS signal is a carrier modulated by a pseudo-random noise (PRN) spreading code and a navigation message. The receiver correlates the incoming signal with a local replica to measure code delay (pseudorange) and tracks the carrier with a phase-locked loop (PLL) to obtain carrier phase.

| Component | Role |
| --- | --- |
| PRN code | Provides satellite identification, ranging, and multiple access (CDMA) |
| Navigation message | Carries ephemeris, clock corrections, almanac, ionospheric parameters, health |
| Carrier | Allows precise phase measurements, with wavelength of about 19-26 cm |
| Pilot channels (modern signals) | Data-free components that allow longer coherent integration and better weak-signal tracking |

#### Observables

For satellite $s$ and receiver $r$ at frequency $i$:

$$P_{r,i}^{s}=\rho_r^s+c\,(dt_r-dt^s)+I_{r,i}^s+T_r^s+\varepsilon_P$$



$$\Phi_{r,i}^{s}=\rho_r^s+c\,(dt_r-dt^s)-I_{r,i}^s+T_r^s+\lambda_i N_{r,i}^s+\varepsilon_\Phi$$

where $\rho$ is the geometric range, $dt_r$ and $dt^s$ are receiver and satellite clock offsets, $I$ is ionospheric delay (which advances the carrier phase and delays the code, hence the sign change), $T$ is tropospheric delay, $N$ is the integer carrier-phase ambiguity in cycles, and $\varepsilon$ collects noise and multipath. Carrier-phase noise is on the order of millimeters, and code noise is on the order of decimeters to meters, which is why carrier phase enables centimeter-class positioning once the ambiguity is known.

A third observable is Doppler, which measures the rate of change of pseudorange and provides velocity.

$$D_{r}^{s}\approx-\frac{1}{\lambda}\left(\dot\rho_r^s+c\,(\dot{dt}_r-\dot{dt}^s)\right)$$

Sign conventions for Doppler vary among receivers.

#### Position Solution

With $n\ge4$ satellites, the receiver solves for position $(x,y,z)$ and clock bias $b=c\,dt_r$ by linearizing the pseudorange equations around an estimate:

$$\mathbf{y}=H\,\Delta\mathbf{x}+\boldsymbol{\varepsilon},\qquad H=\begin{bmatrix}-\mathbf{u}_1^T&1\\\vdots&\vdots\\-\mathbf{u}_n^T&1\end{bmatrix}$$

where $\mathbf{u}_k$ is the unit line-of-sight vector from receiver to satellite $k$ and $\mathbf{y}$ is the vector of pseudorange residuals. The weighted least-squares solution is:

$$\Delta\hat{\mathbf{x}}=(H^TWH)^{-1}H^TW\,\mathbf{y}$$

Iterate until $\|\Delta\hat{\mathbf{x}}\|$ is small. Multi-constellation solutions add one inter-system clock-bias unknown for each additional constellation.

#### Dilution of Precision

Geometry amplifies measurement error. With $G=(H^TH)^{-1}$ in the local ENU frame (using the position block rotated to ENU):

$$\text{HDOP}=\sqrt{G_{EE}+G_{NN}},\quad \text{VDOP}=\sqrt{G_{UU}},\quad \text{PDOP}=\sqrt{G_{EE}+G_{NN}+G_{UU}},\quad \text{GDOP}=\sqrt{\operatorname{tr}(G)}$$

Position error standard deviation scales as $\sigma_{pos}\approx\text{DOP}\times\sigma_{UERE}$, where UERE is the user equivalent range error. Vertical accuracy is generally worse than horizontal because all satellites are above the horizon.

```python
import numpy as np

def lsq_position(sat_pos, pseudoranges, x0=None, weights=None, iters=10):
    """
    sat_pos: Nx3 ECEF satellite positions (m), pseudoranges: N (m).
    Single-constellation least squares for [x, y, z, clock_bias_m].
    Assumes satellite clock, relativistic, iono, and tropo corrections were already applied.
    """
    n = len(pseudoranges)
    x = np.zeros(4) if x0 is None else x0.copy()
    W = np.eye(n) if weights is None else np.diag(weights)
    for _ in range(iters):
        r = np.linalg.norm(sat_pos - x[:3], axis=1)
        u = (sat_pos - x[:3]) / r[:, None]
        H = np.hstack([-u, np.ones((n, 1))])
        y = pseudoranges - (r + x[3])
        dx = np.linalg.solve(H.T @ W @ H, H.T @ W @ y)
        x += dx
        if np.linalg.norm(dx) < 1e-4:
            break
    return x, H

def dops(H, lat_rad, lon_rad):
    """HDOP/VDOP/PDOP/GDOP from the geometry matrix and receiver geodetic latitude/longitude."""
    G = np.linalg.inv(H.T @ H)
    sl, cl, so, co = np.sin(lat_rad), np.cos(lat_rad), np.sin(lon_rad), np.cos(lon_rad)
    R = np.array([[-so,        co,       0],
                  [-sl * co, -sl * so,  cl],
                  [ cl * co,  cl * so,  sl]])       # ECEF -> ENU
    Genu = R @ G[:3, :3] @ R.T
    hdop = np.sqrt(Genu[0, 0] + Genu[1, 1])
    vdop = np.sqrt(Genu[2, 2])
    return hdop, vdop, np.sqrt(hdop ** 2 + vdop ** 2), np.sqrt(np.trace(G))
```

#### Error Budget (Standalone, Typical)

| Error Source | Typical Magnitude [Inference: order of magnitude] | Notes |
| --- | --- | --- |
| Satellite orbit | about 1-2 m (broadcast ephemeris) | Precise products reduce to centimeters |
| Satellite clock | about 1-2 m (broadcast) | Precise products reduce to sub-decimeter |
| Ionosphere (single frequency) | several meters, up to tens of meters in active conditions | Klobuchar-class or NeQuick models remove part of it; dual-frequency removes the first-order term |
| Troposphere | about 2-2.5 m zenith delay; models remove most | Residual tens of centimeters; scales with elevation angle |
| Multipath | decimeters to meters in code; centimeters in phase | Depends on environment and antenna |
| Receiver noise | decimeters (code), millimeters (phase) | Depends on signal strength and tracking loops |
| Relativity | Corrected in the receiver by standard formulas | Uncorrected, it would be a significant systematic bias |

Typical standalone horizontal accuracy for a modern single-frequency receiver in open sky is a few meters (95%), and multi-band receivers commonly report about 1-1.5 m. Datasheet figures are quoted for specific conditions (open sky, specific constellation set), so field results differ.

**Example**

A receiver has UERE of 3.0 m (1σ) and an HDOP of 1.2 with a VDOP of 1.8:

$$\sigma_H\approx\text{HDOP}\times\sigma_{UERE}=1.2\times3.0=3.6\ \text{m (1}\sigma\text{ radial)},\qquad\sigma_V\approx1.8\times3.0=5.4\ \text{m}$$

**Output**

- This implies roughly 3.6 m 1σ horizontal and 5.4 m 1σ vertical error. Dual-frequency operation lowers UERE (mostly through ionosphere removal), and a better satellite geometry lowers DOP.

#### Ionosphere-Free Combination

For two frequencies $f_1,f_2$, the first-order ionospheric term scales as $1/f^2$, so the combination below cancels it:

$$P_{IF}=\frac{f_1^2P_1-f_2^2P_2}{f_1^2-f_2^2}$$

The coefficients for GPS L1/L2 are approximately 2.546 and −1.546, which amplify noise by about 3×. Carrier-phase ionosphere-free combinations are used in PPP and long-baseline processing. Short-baseline RTK typically uses single-differenced or double-differenced observables where ionosphere largely cancels.

### Part 2: Augmentation, Differential GNSS, and RTK

#### Augmentation Taxonomy

| Technique | Observable Used | Typical Accuracy (open sky) [Inference] | Infrastructure |
| --- | --- | --- | --- |
| Standalone | Code | 1-3 m (95%, multi-band lower) | None |
| SBAS (WAAS, EGNOS, MSAS, GAGAN) | Code with wide-area corrections via geostationary satellites | about 1-2 m, with integrity | None beyond receiver support |
| DGNSS (code differential) | Code corrections from a reference | about 0.3-1 m | Reference station or network |
| RTK | Carrier phase differential | about 1-2 cm + 1 ppm of baseline (fixed) | Base or network RTK (VRS, MAC, FKP) |
| PPK | Carrier phase differential, post-processed | Similar to RTK | Logged raw data from rover and base |
| PPP | Carrier phase with precise orbit/clock products | Decimeter initially; centimeters after convergence | Precise product stream or service |
| PPP-RTK | PPP with atmospheric and bias corrections that enable fast fixing | Centimeters with fast convergence | Regional correction services |

#### Differential Principle

Errors that are common to two receivers near each other (orbit, satellite clock, most of the ionosphere and troposphere) cancel when observations are differenced. Single differencing between receivers $r$ (rover) and $b$ (base) for satellite $s$ cancels the satellite clock:

$$\Delta\Phi_{rb}^{s}=\Phi_r^s-\Phi_b^s=\Delta\rho_{rb}^s+c\,\Delta dt_{rb}+\lambda\,\Delta N_{rb}^s+\Delta\varepsilon$$

Double differencing between satellites $s$ and a reference satellite $q$ cancels the receiver clock and, for common-view hardware, the receiver-dependent biases:

$$\nabla\Delta\Phi_{rb}^{sq}=\nabla\Delta\rho_{rb}^{sq}+\lambda\,\nabla\Delta N_{rb}^{sq}+\nabla\Delta\varepsilon$$

The double-differenced ambiguity $\nabla\Delta N$ preserves integer nature, which makes integer ambiguity resolution possible. For GLONASS FDMA, inter-frequency biases complicate this step and need receiver-specific handling.

Residual differential error grows with baseline length $L$ because the base and rover see different atmosphere. A typical rule of thumb is 1 ppm of baseline length (1 mm per km) for the atmospheric term [Inference: depends on atmospheric activity], so a 20 km baseline adds about 2 cm of expected error.

#### Integer Ambiguity Resolution

The RTK estimator first solves a float solution (real-valued ambiguities) via a Kalman filter or least squares. It then searches for the integer vector that best explains the float estimate, weighted by the ambiguity covariance:

$$\check{\mathbf{N}}=\arg\min_{\mathbf{N}\in\mathbb{Z}^n}\ (\hat{\mathbf{N}}-\mathbf{N})^T\,Q_{\hat N}^{-1}\,(\hat{\mathbf{N}}-\mathbf{N})$$

The LAMBDA method decorrelates the ambiguities with an integer-preserving transformation and then performs an efficient search. A validation step (ratio test) compares the best and second-best candidates:

$$\text{ratio}=\frac{\|\hat{\mathbf{N}}-\check{\mathbf{N}}_2\|^2_{Q}}{\|\hat{\mathbf{N}}-\check{\mathbf{N}}_1\|^2_{Q}}\ \ge\ \text{threshold (commonly 2-3)}$$

If the ratio test passes, the integers are fixed and the position is recomputed with the ambiguities held, giving centimeter-class accuracy. Otherwise the solution remains float, with typically decimeter to sub-meter error.

| Solution Type | Meaning | Typical Horizontal Error [Inference] |
| --- | --- | --- |
| Single / autonomous | Code-only | 1-3 m |
| DGNSS | Code differential | 0.3-1 m |
| RTK float | Carrier phase, ambiguities unresolved | 0.1-1 m (varies as it converges) |
| RTK fixed | Integer ambiguities resolved and validated | 1-3 cm |

A wrong fix (an integer set that passes validation but is incorrect) can produce confident, centimeter-scale errors of several tens of centimeters or more. This risk grows with poor geometry, multipath, cycle slips, and weak validation thresholds, so robotics systems should consume the fix status and covariance and apply additional gating.

**Example**

An RTK system uses a baseline of 12 km and nominal receiver-limited accuracy of 1 cm + 1 ppm horizontally:

$$\sigma_{H}\approx0.01+12{,}000\times10^{-6}=0.01+0.012=0.022\ \text{m}$$

**Output**

- Expected horizontal accuracy is about 2.2 cm under fixed solutions with good conditions. A network RTK (VRS or MAC) modeling the atmosphere across the region reduces the baseline-length dependency.

#### Network RTK and Corrections

| Mode | Description | Notes |
| --- | --- | --- |
| Single-base RTK | Rover receives raw observations from one reference station | Accuracy degrades with baseline; simplest to deploy |
| VRS (virtual reference station) | Network synthesizes a nearby virtual base | Requires the rover to send an approximate position (NMEA GGA) to the caster |
| MAC / FKP | Network sends master-auxiliary or area-correction parameters | Rover interpolates; needs a receiver supporting the format |
| Private base station | User-operated base on a known or surveyed point | Full control; needs a surveyed coordinate, a sky view, and a communication link |
| PPP-RTK / SSR | State-space corrections from an L-band or IP service | Wide-area coverage; subscription needed |

Reference station coordinates must be in the same reference frame and epoch as the intended output frame (for example, ITRF realizations versus a national datum), or position biases of decimeters can arise, particularly in tectonically active regions where plate motion changes coordinates by centimeters per year.

#### Corrections Transport

| Item | Details |
| --- | --- |
| RTCM 3.x | Standard binary message format for differential corrections; common types include MSM (Multiple Signal Messages) such as 1074/1084/1094/1124 for GPS, GLONASS, Galileo, BeiDou, plus station position messages (1005/1006) and antenna descriptors (1007/1008) |
| NTRIP | Networked Transport of RTCM via Internet Protocol; HTTP-based protocol with client, caster, and server roles; client connects to a caster by mountpoint with credentials |
| Radio link | UHF/VHF or LoRa-style radio modems for local base stations; independent from cellular coverage |
| L-band / SSR | Satellite-delivered correction streams from commercial services |
| Latency | Correction age matters; age beyond a few seconds (for RTK) degrades or ends the fixed status |

The rover also reports `age of differential corrections` in NMEA GGA and in proprietary messages. Systems should drop to a lower accuracy tier if the age exceeds a defined threshold.

```python
import base64
import socket
import time

def ntrip_stream(host, port, mountpoint, user, password, gga_sentence, out_fn, rtk_timeout_s=30):
    """
    Minimal NTRIP v1/v2 client reading RTCM bytes and passing them to out_fn(bytes), e.g. a serial write
    to the receiver. For VRS caster mountpoints, send an NMEA GGA sentence periodically.
    Reconnection, TLS, and robust error handling are required for production use.
    """
    auth = base64.b64encode(f"{user}:{password}".encode()).decode()
    req = (f"GET /{mountpoint} HTTP/1.1\r\n"
           f"Host: {host}:{port}\r\n"
           "Ntrip-Version: Ntrip/2.0\r\n"
           "User-Agent: NTRIP python-client/1.0\r\n"
           f"Authorization: Basic {auth}\r\n"
           "Connection: close\r\n\r\n")
    with socket.create_connection((host, port), timeout=10) as s:
        s.sendall(req.encode())
        header = s.recv(4096)
        if b"200" not in header.split(b"\r\n", 1)[0]:
            raise RuntimeError(f"NTRIP caster refused: {header[:80]!r}")
        s.settimeout(5)
        last_gga = 0.0
        while True:
            if gga_sentence and time.time() - last_gga > 10:
                s.sendall((gga_sentence + "\r\n").encode())
                last_gga = time.time()
            try:
                data = s.recv(4096)
            except socket.timeout:
                continue
            if not data:
                break
            out_fn(data)
```

This is a minimal illustration. Casters differ in handshake details (ICY 200 OK responses, chunked encoding, TLS requirements), so verify against the target service and prefer a maintained client library or the receiver's built-in NTRIP client.

#### PPK and Base-Rover Offline Processing

PPK logs raw observations (and optionally events) on the rover and base, and post-processes them with forward and backward filtering. It avoids the real-time link and can fix more epochs after the fact. It suits surveying and mapping drones where the corrections link is unreliable. Raw logging requires receivers that output raw measurement messages (for example, RINEX-convertible formats), and RTKLIB-class tools or vendor software can process them.

#### PPP

Precise Point Positioning uses precise satellite orbit and clock products (for example, from IGS analysis centers or commercial real-time services) with an ionosphere-free carrier-phase model and estimates tropospheric delay and ambiguities in a long-running filter. Convergence to centimeter-level typically takes tens of minutes for classic PPP, and faster with PPP-RTK or regional augmentation [Inference: convergence time depends on constellation, signals, and conditions]. Without a nearby base station, PPP suits remote operations and wide-area coverage.

### Part 3: Receiver and Antenna Design

#### Receiver Capabilities

| Feature | Why It Matters |
| --- | --- |
| Multi-constellation (GPS, Galileo, BeiDou, GLONASS) | More satellites, better geometry, faster fixes |
| Multi-frequency (L1/L2/L5, E1/E5, B1/B2) | Ionosphere removal, faster ambiguity resolution, improved multipath mitigation |
| Update rate | 1-20 Hz typical; higher rates (up to 100 Hz in some models) for fast dynamics |
| Raw data output | Needed for PPK, custom RTK, and research |
| Dual-antenna heading | Heading from a baseline between two antennas, independent of motion |
| Built-in IMU (GNSS/INS) | Dead reckoning through short outages and orientation estimates |
| Anti-jamming/anti-spoofing | Resilience in contested RF environments |
| Time-to-first-fix and reacquisition | Matters for recovering from tunnels and canopy |
| Interface | UART/USB/Ethernet/CAN; NMEA, UBX-class binary, RTCM, vendor binary |
| 1PPS output | Precise time alignment with other sensors |

#### Antennas

Antenna selection often determines achievable accuracy more than the receiver does.

| Aspect | Guidance |
| --- | --- |
| Frequency coverage | Match the bands tracked (L1/L2/L5/E6, etc.); a single-band antenna cannot support multi-band tracking |
| Phase center stability | Geodetic or survey-grade antennas have calibrated phase-center variation; low-cost patch antennas have larger variation (millimeters to centimeters) |
| Ground plane | Patch antennas need an adequate ground plane (typically tens of millimeters minimum, more for L2/L5 bands) to maintain gain pattern and multipath rejection |
| Choke ring/multipath-limiting | Reduce low-elevation multipath for reference stations |
| Polarization | Right-hand circular polarization (RHCP); reflected signals flip to left-hand, so good axial-ratio antennas reject them |
| LNA gain and noise figure | Typical active antenna gain 20-40 dB; match the cable loss and receiver input range |
| Cable/connectors | Low-loss coax; a long cable run before the LNA reduces C/N0 |
| Bias tee and supply | Active antennas draw current from the receiver through the coax; verify voltage and current limits |
| Placement | Highest point with a clear sky view, away from metal masts, motors, radio transmitters, and other noise sources |

Multipath is a dominant error source for robots because they operate near buildings, vehicles, and ground reflections. Mount antennas high on a mast, use ground planes, and avoid mounting directly on a large reflective surface unless the antenna is designed for it.

#### Signal Quality Indicators

| Indicator | Typical Values | Interpretation |
| --- | --- | --- |
| C/N0 (carrier-to-noise density) | 40-50 dB-Hz strong, 25-35 weak | Low C/N0 indicates obstruction, cable loss, interference, or low elevation |
| Elevation angle | Low-elevation satellites have larger errors | Elevation masks (10-15°) trade geometry against noise |
| Number of satellites used | At least 4; more is better | Check per-constellation counts |
| HDOP/PDOP | Lower is better; under about 2 is good [Inference: heuristic] | Combined with satellite count |
| Fix type and carrier solution status | Single, DGNSS, RTK float, RTK fixed | Consume this field, not just position |
| Correction age | Seconds | Reject or degrade beyond a threshold |
| Position covariance / accuracy estimates | Receiver-reported σ | Use for fusion weights; confirm the receiver's estimate is credible |
| Jamming/spoofing flags | Vendor-specific | Use as a health input |

#### NMEA Parsing Example

```python
import re

def nmea_checksum_ok(sentence: str) -> bool:
    if not sentence.startswith("$") or "*" not in sentence:
        return False
    body, chk = sentence[1:].split("*", 1)
    calc = 0
    for ch in body:
        calc ^= ord(ch)
    return f"{calc:02X}" == chk.strip()[:2].upper()

def parse_gga(sentence: str):
    """Parse $xxGGA. Returns dict or None. Quality: 0 none, 1 GPS, 2 DGPS, 4 RTK fixed, 5 RTK float."""
    if not nmea_checksum_ok(sentence):
        return None
    f = sentence.split("*")[0].split(",")
    if len(f) < 15 or not f[0].endswith("GGA"):
        return None

    def ddm_to_deg(v, hemi):
        if not v:
            return None
        deg = int(float(v) / 100)
        minutes = float(v) - deg * 100
        val = deg + minutes / 60.0
        return -val if hemi in ("S", "W") else val

    return {
        "utc": f[1],
        "lat": ddm_to_deg(f[2], f[3]),
        "lon": ddm_to_deg(f[4], f[5]),
        "quality": int(f[6] or 0),
        "num_sats": int(f[7] or 0),
        "hdop": float(f[8]) if f[8] else None,
        "alt_msl": float(f[9]) if f[9] else None,
        "geoid_sep": float(f[11]) if f[11] else None,
        "diff_age_s": float(f[13]) if f[13] else None,
        "ref_station": f[14] if len(f) > 14 else "",
    }

QUALITY = {0: "invalid", 1: "single", 2: "DGNSS", 4: "RTK fixed", 5: "RTK float"}
```

NMEA position resolution is limited by the number of decimals in the sentence. Binary protocols and high-precision modes provide full resolution. The GGA altitude is relative to mean sea level, so ellipsoidal height equals `alt_msl + geoid_sep` (check each receiver's sign convention).

### Part 4: Coordinate Frames and Conversions

#### Geodetic to ECEF and ENU

For WGS84, with semi-major axis $a=6378137.0$ m and flattening $f=1/298.257223563$, eccentricity $e^2=f(2-f)$:

$$N(\varphi)=\frac{a}{\sqrt{1-e^2\sin^2\varphi}}$$



$$x=(N+h)\cos\varphi\cos\lambda,\quad y=(N+h)\cos\varphi\sin\lambda,\quad z=\left(N(1-e^2)+h\right)\sin\varphi$$

Convert a point to local ENU about a reference $(\varphi_0,\lambda_0,h_0)$ with ECEF $\mathbf{p}_0$:

$$\begin{bmatrix}E\\N\\U\end{bmatrix}=\begin{bmatrix}-\sin\lambda_0&\cos\lambda_0&0\\-\sin\varphi_0\cos\lambda_0&-\sin\varphi_0\sin\lambda_0&\cos\varphi_0\\\cos\varphi_0\cos\lambda_0&\cos\varphi_0\sin\lambda_0&\sin\varphi_0\end{bmatrix}(\mathbf{p}-\mathbf{p}_0)$$

```python
import numpy as np

A = 6378137.0
F = 1.0 / 298.257223563
E2 = F * (2.0 - F)

def geodetic_to_ecef(lat_deg, lon_deg, h):
    lat, lon = np.radians(lat_deg), np.radians(lon_deg)
    n = A / np.sqrt(1.0 - E2 * np.sin(lat) ** 2)
    return np.array([(n + h) * np.cos(lat) * np.cos(lon),
                     (n + h) * np.cos(lat) * np.sin(lon),
                     (n * (1.0 - E2) + h) * np.sin(lat)])

def ecef_to_enu(p_ecef, lat0_deg, lon0_deg, h0):
    lat0, lon0 = np.radians(lat0_deg), np.radians(lon0_deg)
    p0 = geodetic_to_ecef(lat0_deg, lon0_deg, h0)
    R = np.array([[-np.sin(lon0),                np.cos(lon0),               0.0],
                  [-np.sin(lat0) * np.cos(lon0), -np.sin(lat0) * np.sin(lon0), np.cos(lat0)],
                  [ np.cos(lat0) * np.cos(lon0),  np.cos(lat0) * np.sin(lon0), np.sin(lat0)]])
    return R @ (np.asarray(p_ecef) - p0)

def geodetic_to_enu(lat_deg, lon_deg, h, lat0_deg, lon0_deg, h0):
    return ecef_to_enu(geodetic_to_ecef(lat_deg, lon_deg, h), lat0_deg, lon0_deg, h0)
```

ENU is a flat tangent-plane approximation. Over tens of kilometers, earth curvature introduces meter-class deviations from a true surface-following map, which is acceptable for most local robot work but matters for large-area surveys.

#### Datums, Epochs, and Heights

| Topic | Practical Impact |
| --- | --- |
| WGS84 vs ITRF vs national datums (for example NAD83, ETRS89, GDA2020) | Differences range from centimeters to a couple of meters; align the base station, rover, and map coordinates |
| Reference epoch | Plate motion shifts coordinates by centimeters per year; high-precision work states the epoch |
| Ellipsoidal vs orthometric height | GNSS gives ellipsoidal height $h$; orthometric (mean sea level) height $H=h-N_{geoid}$ needs a geoid model, and geoid undulation can be tens of meters |
| Map projection (UTM, local grids) | UTM introduces scale distortion up to about 0.04% from the central meridian's scale factor of 0.9996 across the zone; local engineering grids minimize this |
| Magnetic vs true vs grid north | Dual-antenna GNSS gives true heading; compass gives magnetic heading with declination and local disturbances |

#### Heading from Dual-Antenna GNSS

With two antennas separated by baseline $\mathbf{b}$ (known length $L$) mounted along the robot's body axis, the RTK baseline vector in ENU gives:

$$\psi=\operatorname{atan2}(b_E,\,b_N)\quad\text{(heading clockwise from north)}$$

Heading precision scales inversely with baseline length. Error in the baseline vector of $\sigma_b$ gives a heading error of roughly $\sigma_\psi\approx\sigma_b/L$ rad. For $\sigma_b=0.5$ cm and $L=1$ m, $\sigma_\psi\approx0.005$ rad $\approx0.29^\circ$. Doubling the baseline halves this error, and constraining the baseline length (known) improves integer ambiguity resolution.

### Part 5: Fusion with Inertial and Odometry Sensors

#### Why Fusion

GNSS provides absolute but noisy, low-rate, and outage-prone position. IMUs provide high-rate relative motion but drift. Fusion gives high-rate, smooth, drift-bounded pose and bridges outages. Wheel odometry, visual odometry, and LiDAR odometry add further constraints.

#### Loosely vs Tightly Coupled

| Architecture | Inputs to the Fusion Filter | Strengths | Limitations |
| --- | --- | --- | --- |
| Loosely coupled | GNSS position/velocity solution | Simple; works with any receiver | Fails when fewer than four satellites; hides measurement-level information |
| Tightly coupled | Raw pseudoranges, Doppler, carrier phase | Uses even one or two satellites; better in urban canyons | Needs raw data and modeling of per-satellite errors |
| Deeply coupled (ultra-tight) | Correlator-level signals | Best jamming resilience | Requires receiver-level access; rare outside specialized systems |

#### Error-State Kalman Filter Structure

A common design is an error-state EKF (ESKF) with nominal state $\mathbf{x}=[\mathbf{p},\mathbf{v},\mathbf{q},\mathbf{b}_a,\mathbf{b}_g]$. IMU data propagate the state at high rate, and GNSS updates correct it at 1-20 Hz. For a GNSS position measurement $\mathbf{z}$ with antenna lever arm $\mathbf{l}_b$ in the body frame:

$$\mathbf{z}=\mathbf{p}+R(\mathbf{q})\,\mathbf{l}_b+\mathbf{n}_z,\qquad \mathbf{n}_z\sim\mathcal{N}(0,R_{gnss})$$

Innovation and gating via Mahalanobis distance reject outliers:

$$d^2=\boldsymbol{\nu}^T\,S^{-1}\boldsymbol{\nu},\qquad S=HPH^T+R,\qquad \text{reject if } d^2>\chi^2_{k,\,\alpha}$$

For a 3D position update with $\alpha=0.99$, the threshold is $\chi^2_{3,0.99}=11.34$.

```python
import numpy as np
from scipy.stats import chi2

class GnssUpdate:
    """Position update for an error-state filter. State layout assumed: dp(0:3), dv(3:6), dtheta(6:9), dba(9:12), dbg(12:15)."""
    def __init__(self, lever_arm_b, gate_prob=0.99):
        self.l_b = np.asarray(lever_arm_b, float)
        self.gate_prob = gate_prob

    def apply(self, p_nom, R_wb, P, z_enu, R_meas):
        """
        p_nom: nominal position (3,), R_wb: nominal body-to-world rotation (3x3),
        P: error covariance (15x15), z_enu: GNSS antenna position (3,), R_meas: measurement covariance (3x3).
        Returns (dx, P_new, accepted). Injection of dx into the nominal state and reset happen outside.
        """
        z_pred = p_nom + R_wb @ self.l_b
        nu = z_enu - z_pred
        H = np.zeros((3, 15))
        H[:, 0:3] = np.eye(3)
        H[:, 6:9] = -R_wb @ self._skew(self.l_b)
        S = H @ P @ H.T + R_meas
        d2 = float(nu @ np.linalg.solve(S, nu))
        if d2 > chi2.ppf(self.gate_prob, df=3):
            return np.zeros(15), P, False
        K = P @ H.T @ np.linalg.inv(S)
        dx = K @ nu
        I_KH = np.eye(15) - K @ H
        P_new = I_KH @ P @ I_KH.T + K @ R_meas @ K.T        # Joseph form
        return dx, P_new, True

    @staticmethod
    def _skew(v):
        return np.array([[0, -v[2], v[1]], [v[2], 0, -v[0]], [-v[1], v[0], 0]])
```

Practical notes: use the receiver's reported covariance scaled by fix type (RTK fixed small, float larger, single much larger), account for time delay between measurement epoch and message arrival (use the 1PPS-aligned time or measurement time-of-week), and apply the lever-arm correction. Treat GNSS Doppler velocity as an additional measurement when available, since it constrains velocity with low noise (centimeters per second class in many receivers).

#### Time Alignment

| Method | Notes |
| --- | --- |
| 1PPS plus NMEA/UBX time | Aligns the receiver epoch to UTC; use hardware capture of the pulse on the compute side |
| Hardware-timestamped messages | Prefer message stamps from the receiver's measurement time over arrival time |
| PTP/NTP | System-level synchronization; may not give the precision needed for sensor-level fusion on its own |
| Latency compensation | Receivers output position tens of ms after the measurement epoch; compensate by propagating the state back or buffering IMU data |

At a platform velocity of 5 m/s, a 100 ms timing error translates to 0.5 m position error, which defeats centimeter-class RTK. Use measurement time, not arrival time.

#### Outage Handling

Dead reckoning drift depends on IMU grade. For a consumer-grade MEMS IMU with accelerometer bias uncertainty $\delta b_a$, position error grows approximately as:

$$\delta p(t)\approx\tfrac12\,\delta b_a\,t^2$$

For $\delta b_a=0.02$ m/s² and $t=10$ s: $\delta p\approx0.5\times0.02\times100=1.0$ m. After 30 s, the error is 9 m without other aiding. Wheel odometry, zero-velocity updates, visual odometry, or LiDAR odometry greatly reduce drift over such outages, and the exact growth varies with calibration and motion.

### Part 6: Integrity, Jamming, Spoofing, and Multipath

#### Failure Modes

| Failure Mode | Symptoms | Mitigation |
| --- | --- | --- |
| Multipath | Position jumps near structures; noisy carrier phase; unexpected float status | High-quality antenna, mounting height, elevation mask, multi-frequency, tightly coupled gating |
| Obstruction and urban canyon | Low satellite count; poor DOP; non-line-of-sight (NLOS) reflections | Fusion with inertial and LiDAR/visual odometry; 3D-map-aided GNSS [Inference: research-grade technique] |
| Canopy attenuation | Low C/N0; RTK fixes rare | Antenna on mast above canopy; multi-band; PPP-RTK; lower accuracy expectations |
| Ionospheric disturbance | Scintillation, loss of lock, extended float | Multi-frequency, geomagnetic activity monitoring, fallback behavior |
| Cycle slips | Sudden jumps in carrier phase | Cycle-slip detection (Melbourne-Wübbena, geometry-free combinations), ambiguity reset |
| Correction link loss | Correction age growing, fix lost | Radio fallback, bounded dead reckoning, mode downgrade |
| Wrong ambiguity fix | Confident but biased position | Stricter ratio test, fix-hold with validation, consistency checks with IMU or odometry |
| Jamming | C/N0 drops across all satellites; loss of fix | Anti-jam antennas (CRPA) or filters, inertial bridging, jamming indicators |
| Spoofing | Sudden position/time jumps; implausible signal power; satellites at inconsistent geometry | Receiver authentication features (for example OSNMA on Galileo is rolling out [Inference: status changes], where supported), consistency checks with IMU and other sensors |
| Reference frame mismatch | Constant offset of decimeters to meters | Verify the datum and epoch of base and map |

#### Integrity Concepts

Aviation-style integrity metrics (protection levels such as HPL/VPL) provide bounds on position error with a defined probability. SBAS and RAIM (Receiver Autonomous Integrity Monitoring) provide such bounds in specific contexts. Commodity robotics receivers usually provide accuracy estimates (1σ or 2σ) instead of certified integrity. For safety-relevant systems, treat reported accuracy as advisory, add independent plausibility checks (inertial consistency, speed limits, map matching), and define a degraded-mode policy. Safety standards relevant to localization in vehicles and machinery include ISO 26262, ISO 21448 (SOTIF), ISO 13849, and IEC 61508. Consult the applicable standard and a qualified assessor.

#### Plausibility Checks

| Check | Method |
| --- | --- |
| Velocity consistency | Compare GNSS Doppler velocity to IMU/odometry-derived velocity |
| Jump detection | Reject position changes exceeding the physical maximum for the platform |
| Satellite-level residuals | Post-fit residuals and RAIM-style fault detection in tightly coupled filters |
| Cross-receiver agreement | Dual receivers or antennas with independent processing |
| Covariance sanity | Receiver-reported σ versus empirical residual statistics |
| Fix-state transitions | Rapid fixed-to-float toggling indicates a marginal environment |

### Part 7: Indoor and GNSS-Denied Positioning

#### Technology Comparison

| Technology | Measurement | Typical Accuracy [Inference: class values] | Infrastructure | Strengths | Weaknesses |
| --- | --- | --- | --- | --- | --- |
| UWB (IEEE 802.15.4z) | Time of flight (two-way ranging, TDoA) | 10-30 cm | Anchors with known positions | Good accuracy, multipath-resistant at the pulse level, low latency | Anchor deployment and calibration; NLOS bias; regulatory limits |
| BLE RSSI | Signal strength | 2-5 m | Beacons or phones | Cheap, ubiquitous | Noisy; environment-dependent |
| BLE Angle of Arrival/Departure (Bluetooth 5.1+) | Phase difference across an antenna array | 0.5-1 m (class) | Antenna-array locators | Better than RSSI | Array hardware, calibration |
| BLE channel sounding (Bluetooth 6.0) | Phase-based and round-trip-time ranging | Sub-meter class (device-dependent) [Inference: emerging, availability varies] | Compatible chips | Standardized secure ranging | Limited product availability |
| Wi-Fi RSSI fingerprinting | Signal strength maps | 2-5 m | Existing access points plus a survey | Reuses infrastructure | Survey effort, drift when APs change |
| Wi-Fi RTT (802.11mc/az) | Round-trip time | 1-2 m [Inference] | Compatible access points | Better than RSSI | Hardware support varies |
| Ultrasonic beacons | Time of flight with RF sync | cm-level in open areas | Beacons in the ceiling or walls | High precision, short range | Line of sight; limited coverage; acoustic noise |
| Optical (motion capture, IR) | Camera-based marker tracking | Sub-millimeter to mm | Fixed camera arrays | Highest accuracy in lab | Cost, line of sight, limited volume |
| Fiducial markers (AprilTag, ArUco) | Camera pose estimation | cm-level close up | Printed tags with surveyed positions | Cheap, accurate near tags | Needs tags in view; sparse coverage |
| LiDAR/visual map-based localization | Scan or feature matching against a prior map | cm-level | Prior map | No infrastructure besides the map | Map maintenance; dynamic environments |
| Magnetic field mapping | Local field anomalies | 1-3 m [Inference] | Survey | No transmitters | Sensitive to changes in metal; weak at the building scale |
| Pseudolites/5G positioning | Time-of-arrival from ground transmitters | Varies widely | Dedicated transmitters or network | Wide area | Specialized deployments |
| Inertial dead reckoning | Integrated IMU/odometry | Drifts | None | Always available | Unbounded drift |

#### UWB Ranging

**Two-way ranging (TWR)** measures round-trip time without clock synchronization. In single-sided TWR, the initiator sends a poll, the responder replies after a known reply delay $T_{reply}$, and the initiator measures the round-trip $T_{round}$:

$$\text{ToF}=\frac{T_{round}-T_{reply}}{2},\qquad d=c\,\text{ToF}$$

Clock offsets introduce error proportional to the reply delay: a clock drift of $e$ (ppm) produces ToF error of about $e\,T_{reply}/2$. With $T_{reply}=300\ \mu\text{s}$ and 10 ppm relative drift, the ToF error is about 1.5 ns, or 0.45 m. **Double-sided TWR (DS-TWR)** uses two round trips and cancels first-order clock error:

$$\text{ToF}=\frac{T_{round1}\,T_{round2}-T_{reply1}\,T_{reply2}}{T_{round1}+T_{round2}+T_{reply1}+T_{reply2}}$$

**Example**

Measured values (ns) in a DS-TWR exchange: $T_{round1}=1{,}000{,}100$, $T_{reply1}=1{,}000{,}000$, $T_{round2}=1{,}000{,}100$, $T_{reply2}=1{,}000{,}000$:

$$\text{ToF}=\frac{1{,}000{,}100^2-1{,}000{,}000^2}{4{,}000{,}200}\ \text{ns}=\frac{(1{,}000{,}100-1{,}000{,}000)(1{,}000{,}100+1{,}000{,}000)}{4{,}000{,}200}=\frac{100\times2{,}000{,}100}{4{,}000{,}200}\approx50.0\ \text{ns}$$



$$d=3\times10^8\times50\times10^{-9}\approx15.0\ \text{m}$$

**Output**

- The two exchanges give a 50 ns time of flight, corresponding to a 15 m range. The result is insensitive to a common clock-rate error between the two devices.

**TDoA** (uplink or downlink) uses synchronized anchors. A tag transmits once and multiple anchors timestamp the arrival, then the system solves position from time differences. TDoA supports many tags with low airtime, but requires anchor synchronization (wired or wireless) at sub-nanosecond-class accuracy for decimeter results.

**NLOS bias:** When the direct path is blocked, the first detected path may be a reflection, adding positive bias (often decimeters to meters). Mitigation includes channel impulse response (CIR) analysis (first-path power versus total power), robust estimators (Huber or Cauchy loss), multi-anchor redundancy, and fusion with IMU.

**Trilateration:** With anchor positions $\mathbf{a}_i$ and measured ranges $d_i$, solve for tag position $\mathbf{x}$ by minimizing:

$$\min_{\mathbf{x}}\sum_i\rho\!\left(\frac{\|\mathbf{x}-\mathbf{a}_i\|-d_i}{\sigma_i}\right)$$

with $\rho$ a robust loss.

```python
import numpy as np
from scipy.optimize import least_squares

def uwb_position(anchors, ranges, x0=None, loss="huber", f_scale=0.15):
    """
    anchors: Nx3 (or Nx2) known positions (m), ranges: N measured distances (m).
    Returns (position, result). Needs N >= 3 for 2D, N >= 4 for 3D; geometry matters,
    and coplanar anchors leave the out-of-plane sign ambiguous.
    """
    anchors = np.asarray(anchors, float)
    ranges = np.asarray(ranges, float)
    x0 = anchors.mean(axis=0) if x0 is None else np.asarray(x0, float)

    def resid(x):
        return np.linalg.norm(anchors - x, axis=1) - ranges

    sol = least_squares(resid, x0, loss=loss, f_scale=f_scale)
    return sol.x, sol

def uwb_gdop(anchors, x):
    """Geometry-based dilution of precision at x (position block only)."""
    anchors = np.asarray(anchors, float)
    u = (x - anchors) / np.linalg.norm(anchors - x, axis=1, keepdims=True)
    return float(np.sqrt(np.trace(np.linalg.inv(u.T @ u))))
```

**Anchor deployment:** Place anchors to surround the operating area, avoid coplanar layouts if 3D height matters (vary anchor heights), keep line of sight, and survey anchor coordinates to better than the target accuracy using a total station or laser tracker. Anchor position error maps directly into tag position error. UWB antenna delay calibration (per device) removes a fixed range bias, typically on the order of tens of centimeters if uncalibrated.

#### BLE and Wi-Fi Signal-Strength Methods

Received signal strength follows a log-distance path-loss model:

$$\text{RSSI}(d)=\text{RSSI}(d_0)-10\,n\,\log_{10}\!\left(\frac{d}{d_0}\right)+X_\sigma$$

where $n$ is the path-loss exponent (about 2 in free space, 2.5-4 indoors) and $X_\sigma$ is shadowing (Gaussian, standard deviation several dB). A shadowing deviation of 6 dB at $n=3$ corresponds to a range uncertainty factor of about $10^{6/(10\times3)}=1.58$ (a +58% or −37% ratio), which makes pure RSSI trilateration coarse.

**Fingerprinting** records RSSI vectors at surveyed points (offline), then matches a live vector against the database (online) using k-nearest neighbors or learned models. Accuracy depends on survey density, and environmental changes (moved furniture, access point replacement, human body shadowing) degrade performance. Maintenance cost is the main practical drawback.

#### Fiducial Marker Localization

Markers with known world poses provide absolute pose when seen. The camera pose follows from PnP on the marker's corners with known size. Accuracy declines with distance and oblique viewing angle. For robots, place markers at decision points (docks, intersections, shelf endpoints) to reset drift.

```python
import numpy as np
import cv2

def camera_pose_from_marker(corners_px, marker_size_m, K, dist, T_world_marker):
    """
    corners_px: 4x2 detected corners (TL, TR, BR, BL). T_world_marker: 4x4 marker pose in world.
    Returns the 4x4 camera pose in the world frame, or None on failure.
    """
    s = marker_size_m / 2.0
    obj = np.array([[-s,  s, 0], [ s,  s, 0], [ s, -s, 0], [-s, -s, 0]], np.float32)
    ok, rvec, tvec = cv2.solvePnP(obj, corners_px.astype(np.float32), K, dist,
                                  flags=cv2.SOLVEPNP_IPPE_SQUARE)
    if not ok:
        return None
    R, _ = cv2.Rodrigues(rvec)
    T_cam_marker = np.eye(4)
    T_cam_marker[:3, :3], T_cam_marker[:3, 3] = R, tvec.ravel()
    return T_world_marker @ np.linalg.inv(T_cam_marker)
```

Planar-marker pose has a known ambiguity (two valid solutions) at small apparent sizes or near-frontal views, so use the reprojection-error comparison and temporal consistency checks.

#### Map-Based Localization (LiDAR/Visual)

A prior map of the environment (occupancy grid, point cloud, or visual landmarks) allows absolute localization without external infrastructure. Typical methods include Monte Carlo localization (particle filter) for 2D, NDT or ICP-based scan-to-map matching in 3D, and visual place recognition plus pose refinement. Map-based localization needs maintenance when the environment changes and can fail in featureless or repetitive layouts (long corridors). Particle-filter-based systems recover from the kidnapped-robot problem when particles are spread across the map, whereas pure scan matching needs a good initial guess.

#### Ultrasonic and Optical Positioning Systems

Ultrasonic beacon systems use one-way time of flight with an RF or infrared synchronization pulse at the start of each ranging burst. The distance is $d=c_s(t_{ultrasound}-t_{sync})$ with the sync arrival treated as the emission time, and the speed of sound must be temperature compensated ($c_s\approx331.3+0.606\,T_C$ m/s). Optical motion-capture systems track retroreflective markers with infrared cameras and give sub-millimeter accuracy in a calibrated volume, so they are standard as ground truth in robotics labs rather than as production localization.

### Part 8: Indoor-Outdoor Transitions and Hybrid Architectures

#### Seamless Positioning Strategy

```mermaid
flowchart TD
    A["Sensors: GNSS, IMU, odometry, LiDAR/camera, UWB/fiducials"] --> B["Per-source health: C/N0, fix type, DOP, age, residuals, NLOS flags"]
    B --> C{"GNSS healthy and RTK fixed?"}
    C -- Yes --> D["Fusion: GNSS-dominant with IMU/odometry; global ENU frame"]
    C -- No --> E{"Indoor infrastructure available (UWB, tags, map)?"}
    E -- Yes --> F["Fusion: map/UWB/fiducial-dominant with IMU/odometry"]
    E -- No --> G["Dead reckoning with odometry + LiDAR/visual odometry; grow covariance"]
    D --> H["Frame alignment: global ENU to local map frame transform"]
    F --> H
    G --> H
    H --> I["Output: pose + covariance + source flags"]
    I --> J{"Covariance or health below thresholds?"}
    J -- Yes --> K["Degrade: slow, stop, or switch to safe behavior"]
    J -- No --> L["Normal operation"]
```

#### Frame Management

| Frame | Description |
| --- | --- |
| `earth` / `ecef` | Global Earth-fixed frame |
| `map` | Locally consistent, drift-free frame (global in a ROS sense); fed by absolute sources (GNSS, UWB, map localization) |
| `odom` | Smooth, continuous, but drifting frame fed by relative sources (wheel odometry, IMU, VO/LO) |
| `base_link` | Robot body frame |

In the standard two-stage ROS arrangement, a local filter fuses continuous sensors into `odom`, a global filter fuses absolute sources into `map`, and the `map→odom` transform absorbs discrete jumps from absolute corrections. This keeps local control smooth while still anchoring the robot globally. The transform between the GNSS-derived ENU frame and the indoor `map` frame must be calibrated, which requires at least two (preferably several) common points measured in both systems, or a joint optimization during a drive that passes through both domains.

#### ROS 2 GNSS Subscriber Example

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import NavSatFix, NavSatStatus


class GnssMonitor(Node):
    FIX_NAMES = {
        NavSatStatus.STATUS_NO_FIX: "no fix",
        NavSatStatus.STATUS_FIX: "single",
        NavSatStatus.STATUS_SBAS_FIX: "SBAS/DGNSS",
        NavSatStatus.STATUS_GBAS_FIX: "GBAS/RTK",
    }

    def __init__(self):
        super().__init__("gnss_monitor")
        # Topic name depends on the driver; RTK fixed vs float is often reported on separate vendor topics.
        self.sub = self.create_subscription(NavSatFix, "/gps/fix", self.on_fix, qos_profile_sensor_data)

    def on_fix(self, msg: NavSatFix):
        status = self.FIX_NAMES.get(msg.status.status, str(msg.status.status))
        cov = msg.position_covariance
        sigma_e = cov[0] ** 0.5 if cov[0] > 0 else float("nan")
        sigma_n = cov[4] ** 0.5 if cov[4] > 0 else float("nan")
        stamp = msg.header.stamp.sec + msg.header.stamp.nanosec * 1e-9
        self.get_logger().info(
            f"t={stamp:.3f} {status} lat={msg.latitude:.8f} lon={msg.longitude:.8f} "
            f"h={msg.altitude:.2f} sigmaE={sigma_e:.3f} sigmaN={sigma_n:.3f}")


def main():
    rclpy.init()
    rclpy.spin(GnssMonitor())
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

The `NavSatStatus` enumeration does not distinguish RTK fixed from RTK float. Many drivers publish this in vendor-specific messages, covariance values, or diagnostics. Inspect the driver's documentation and consume the carrier-solution field when the application depends on fixed status. Covariance types (`position_covariance_type`) indicate whether the values are known, approximated, or unknown.

### Part 9: Selection and System Design

#### Technology Selection Matrix

| Requirement | Suitable Choice | Rationale |
| --- | --- | --- |
| Outdoor robot, open sky, 2-3 cm precision | Multi-band RTK GNSS with network or local base, plus IMU | Fixed carrier-phase accuracy and fast re-acquisition |
| Outdoor, no base or network available | PPP-RTK / L-band service or PPP, plus IMU | Wide-area correction without a nearby base |
| Agricultural/construction, heading needed at standstill | Dual-antenna RTK | Heading independent of motion |
| Survey-grade mapping from a drone | PPK with raw logging | Robust to link outages; high precision |
| Mixed urban operation | Tightly coupled GNSS/INS plus LiDAR or visual odometry | Bridges obstruction and NLOS |
| Indoor warehouse, decimeter accuracy, many tags | UWB TDoA or TWR, fused with odometry | Infrastructure-based, scalable |
| Indoor navigation with an existing map | LiDAR map-based localization (MCL/NDT) | No added infrastructure; high accuracy |
| Docking and checkpoint corrections | Fiducial markers or reflectors | Low cost, high local accuracy |
| Room-level or asset tracking | BLE beacons or Wi-Fi | Coarse accuracy, low cost |
| Laboratory ground truth | Optical motion capture | Sub-millimeter accuracy in a small volume |
| Contested RF environment | Anti-jam GNSS plus inertial and map-based localization | Resilience through diversity |

#### RTK Budget and Site Planning

| Item | Considerations |
| --- | --- |
| Sky view | Obstruction masks, canopy, building geometry, mounting height |
| Baseline length | Short baselines (under 10-20 km) fix faster and are more accurate; network RTK extends coverage |
| Correction link | Cellular coverage, radio range and licensing, redundancy (dual links) |
| Base station site | Stable monument, low multipath, clear horizon, known coordinates in the target datum |
| Antenna calibration | Use antenna models (PCV) in the base and rover configuration for best accuracy |
| Receiver configuration | Elevation mask, dynamic model (pedestrian, automotive, airborne), signals enabled, output rate |
| Acceptance testing | Static occupation at a surveyed point; kinematic loop with a reference; record fix ratio, time to first fix, and error statistics |
| Time and latency | Hardware time sync, latency budget, fusion update strategy |

#### Key Specification Interpretation

| Specification | What to Check |
| --- | --- |
| Horizontal accuracy (RTK) | Conditions: baseline, open sky, 1σ or 95%, "1 cm + 1 ppm" form |
| Time to first fix / reacquisition | Cold, warm, and hot start; and RTK fix initialization time |
| Convergence time (PPP) | Reported to what accuracy threshold and under which conditions |
| Update rate and latency | Output rate versus measurement rate; latency of the solution relative to the measurement epoch |
| Constellations and bands simultaneously tracked | Some receivers limit concurrent signals |
| Dynamic limits | Maximum velocity and acceleration while maintaining a fix |
| Protection features | Jamming/spoofing detection, authentication |
| Interfaces and protocols | NMEA, vendor binary, RTCM in/out, CAN, Ethernet, 1PPS |
| Power and environmental ratings | Supply voltage, peak current (the LNA bias), IP rating, temperature range |
| Regulatory | Radio and export approvals for the intended market; some high-dynamics receivers have export restrictions |

### Part 10: Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| RTK never reaches fixed | Poor sky view, multipath, correction age, antenna issues, insufficient satellites, wrong correction mountpoint | Improve antenna placement, verify RTCM messages and station coordinates, check signal levels, enable more constellations |
| Fixed solution but position off by decimeters | Wrong fix, datum/epoch mismatch, wrong base coordinates, antenna model mismatch | Verify base coordinate datum, apply antenna calibration, validate with a surveyed point |
| Position jumps when passing buildings | Multipath, NLOS, satellite geometry changes | Use fusion with gating, elevation mask, tightly coupled processing |
| Heading unstable at standstill (dual antenna) | Baseline too short, poor mounting, multipath | Lengthen the baseline, calibrate offsets, check antenna alignment |
| Fix lost every few minutes | Correction link drops, cellular handoffs, radio interference | Check link logs, add redundant link, increase radio power or move the radio antenna |
| High latency in position | Receiver filtering, message queuing, USB buffering | Reduce the buffer, use the hardware timestamps, compensate in fusion |
| Sudden time/position jump with a normal appearance | Possible spoofing or receiver glitch | Compare to inertial/odometry, enable monitoring features, cross-check with another receiver |
| Low C/N0 on all satellites | Antenna cable fault, LNA failure, interference or jamming | Inspect the cable and connectors, check the bias supply, spectrum survey |
| Good GNSS but fusion drifts | Wrong lever arm, time offset, covariance mis-tuning, frame error | Verify the antenna offset, align time stamps, retune measurement noise |
| UWB ranges biased high | NLOS conditions, uncalibrated antenna delay | Calibrate delay, add CIR-based NLOS rejection, add anchors |
| UWB position noisy near anchor plane | Coplanar anchor geometry | Vary anchor heights, check DOP |
| BLE/Wi-Fi accuracy degrades over time | Changed environment or access points | Resurvey or use adaptive fingerprinting |
| Map-based localization diverges in corridors | Geometric degeneracy | Add fiducials, UWB, or other absolute cues; use the odometry |
| Transform jumps in the `map` frame | Absolute source corrections absorbed abruptly | Filter and gate; keep control on the `odom` frame |

#### Diagnostic Practices

- Log raw receiver messages (observations, ephemerides, corrections) along with the fused output so problems can be reprocessed offline.
- Occupy a surveyed static point for an extended period and compute the horizontal and vertical error distribution, the fix ratio, and the time to first fix.
- Record C/N0 per satellite, elevation and azimuth masks, and a sky-plot to correlate degradation with obstructions.
- For indoor systems, log per-anchor ranges, CIR quality indicators, and residuals after the fit.
- Validate extrinsics and lever arms with a deliberate maneuver (a figure-eight or rotations in place) and check filter consistency (NEES/NIS statistics).

#### Redundancy and Safety Considerations

No single positioning source is reliable in all environments. Safety-relevant systems combine sources with independent failure mechanisms (GNSS plus inertial plus map-based or odometry-based localization), report accuracy with calibrated uncertainty, and define degraded behavior (reduced speed, geofence tightening, controlled stop) when uncertainty exceeds limits. Geofencing and keep-out zones rely on position integrity, so treat their enforcement as a safety function that requires validation against applicable standards (such as ISO 13849, IEC 61508, ISO 26262, ISO 21448) and an assessor's review.

**Key Points**

- GNSS solves position and clock from pseudoranges, with error scaling as DOP times UERE. Multi-band and multi-constellation reception reduce ionosphere and geometry errors.
- RTK achieves centimeter-class accuracy only when integer ambiguities are fixed and validated. Consume the fix status, correction age, and covariance, because float and wrong fixes degrade accuracy while appearing similar in position output.
- Baseline length, antenna quality, multipath, datum and epoch consistency, and time alignment frequently dominate real-world error more than receiver choice.
- Fusion with an IMU and odometry bridges outages, and tightly coupled processing extracts information from poor sky views. Gating and covariance modeling are essential.
- Indoor positioning spans UWB, BLE, Wi-Fi, ultrasonic, optical, fiducial, and map-based methods, each with its own accuracy, infrastructure cost, and failure modes. UWB gives decimeter-class accuracy but needs anchor surveys and NLOS handling.
- Hybrid architectures use a continuous `odom` frame and a drift-free `map` frame, with absolute sources applied through the `map→odom` transform.
- Safety-relevant positioning requires redundancy, plausibility checks, and defined degraded modes.

**Conclusion**

Absolute positioning for robots is a layered problem: satellite navigation provides global reference outdoors, differential and carrier-phase techniques raise accuracy from meters to centimeters under good conditions, and indoor or GNSS-denied environments depend on infrastructure-based ranging, fiducials, or prior maps combined with inertial and odometry sensing. Reliable systems pair appropriate hardware with careful antenna placement, consistent datums and frames, accurate time alignment, uncertainty-aware fusion, integrity monitoring, and explicit handling of every transition between positioning regimes.

**Related Topics**

- GNSS signal processing: acquisition, tracking loops, and multipath mitigation
- Integer ambiguity resolution: LAMBDA, partial fixing, and multi-frequency strategies
- PPP-RTK and state-space representation (SSR) corrections
- GNSS/INS integration: error-state Kalman filters, tightly coupled and ultra-tight coupling
- Integrity monitoring: RAIM, protection levels, and fault detection and exclusion
- GNSS jamming and spoofing: detection, authentication (OSNMA), and countermeasures
- UWB system design: anchor placement, calibration, TDoA synchronization, and NLOS mitigation
- Bluetooth direction finding and channel sounding
- Map-based localization: Monte Carlo localization, NDT, and visual place recognition
- Factor-graph state estimation for multi-sensor localization
- Geodesy for robotics: datums, epochs, geoid models, and map projections
- Sensor time synchronization: PTP, 1PPS, and hardware timestamping