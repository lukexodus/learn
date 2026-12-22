## Ultra-Wideband and Indoor Localization


### Overview

Ultra-Wideband (UWB) is a short-range radio technology that spreads very low-power signals over a bandwidth of 500 MHz or more. The large bandwidth gives it fine time resolution, so it can measure signal time-of-flight with sub-nanosecond precision. In Cyber-Physical Systems (CPS) and Industry 4.0 this makes UWB a leading technology for centimeter-to-decimeter indoor localization, where GNSS is unavailable and Wi-Fi or Bluetooth signal-strength methods are too coarse.

**Key Points**

- UWB localization is based on measuring time, not signal strength. Bandwidth directly sets the achievable ranging precision.
- Typical indoor accuracy in well-engineered deployments is on the order of 10–30 cm. This varies with anchor geometry, line-of-sight (LOS) conditions, calibration, and hardware.
- The two dominant ranging architectures are Two-Way Ranging (TWR, no anchor synchronization) and Time Difference of Arrival (TDoA, scalable but needing anchor synchronization).
- Non-line-of-sight (NLOS) propagation, anchor geometry, antenna-delay calibration, and clock drift are the main error sources in practice.
- IEEE 802.15.4z added secure ranging (the Scrambled Timestamp Sequence, STS), which matters for access control and safety-adjacent use.
- A location engine (least squares plus filtering) converts raw ranges into positions, and publishes them to digital twins, MES/WMS systems, and analytics.

### Role in CPS and Industry 4.0

A CPS couples computation with physical processes, so it needs to know where physical entities are. A Real-Time Locating System (RTLS) supplies that spatial context.

| Industrial need | How UWB contributes |
| --- | --- |
| Digital twin synchronization | Continuous position streams for forklifts, AGVs/AMRs, tools, and workers |
| Intralogistics | Asset and pallet tracking, yard and warehouse visibility |
| Worker and vehicle safety | Proximity warnings, geofenced zones, people-vehicle collision avoidance |
| Process assurance | Verifying a tool (for example, a torque wrench) was at the correct workstation or bolt position |
| Mobile robot navigation | Absolute position fixes that bound drift from odometry or SLAM |
| Secure access | Distance-bounded authentication (digital keys, hands-free access) |

### UWB Radio Fundamentals

#### Definition and Regulation

The FCC defines a UWB signal as one with a fractional bandwidth of at least 0.20, or an absolute -10 dB bandwidth of at least 500 MHz.

$$B_f = \frac{2(f_H - f_L)}{f_H + f_L} \ge 0.20 \quad \text{or} \quad B \ge 500\ \text{MHz}$$

- **United States (FCC Part 15, Subpart F):** the indoor emission mask permits an average EIRP of -41.3 dBm/MHz in the 3.1–10.6 GHz band.
- **Europe (ETSI EN 302 065 family):** operation is permitted with comparable power limits in roughly the 6–8.5 GHz range, with additional constraints (such as mitigation techniques) in other sub-bands.
- **Other regions** (Japan, Korea, China, India, and so on) have their own masks and band allocations. Always verify the current regulation for the deployment country, because rules change.

Total radiated power is very small. Integrating -41.3 dBm/MHz over 500 MHz gives:

$$P_{total} = -41.3 + 10\log_{10}(500) \approx -14.3\ \text{dBm} \approx 37\ \mu\text{W}$$

This low power spectral density lets UWB coexist with narrowband systems, which see it as a slight rise in the noise floor.

#### Signal Characteristics

- **Impulse-radio (IR-UWB):** information is carried by very short pulses (about 2 ns wide for a 500 MHz channel). The resulting spectrum is wide, with a flat-ish envelope.
- **Time resolution:** two multipath components are separable if their delay difference exceeds about $1/B$. For $B = 499.2$ MHz that is about 2 ns, or roughly 0.6 m of path-length difference.
- **Shannon capacity** shows why wide bandwidth can still carry data at low power density:

$$C = B\log_2\left(1 + \frac{S}{N}\right)$$

#### Standards and Ecosystem

| Standard / Body | Role |
| --- | --- |
| IEEE 802.15.4a (2007) | First standardized UWB PHY with ranging support (IR-UWB and chirp spread spectrum) |
| IEEE 802.15.4z (2020) | Enhanced UWB PHYs, secure ranging via the STS, and improved ranging protocols (the High Rate Pulse (HRP) PHY is the one in common use) |
| IEEE 802.15.4ab | Next-generation UWB amendment (under development at the time of writing; check current status) |
| FiRa Consortium | Interoperability and certification for secure ranging in consumer and enterprise use cases |
| Car Connectivity Consortium (CCC) | Digital Key specifications that use UWB |
| ISO/IEC 24730 family | General RTLS standards (not UWB-specific) |

The HRP PHY typically uses 499.2 MHz channels. Channels 5 (center 6489.6 MHz) and 9 (center 7987.2 MHz) are the most widely deployed. Common data rates are 110 kb/s, 850 kb/s, and 6.8 Mb/s. Higher-PRF modes in 802.15.4z support higher rates.

#### Frame Structure (HRP)

A UWB frame consists of:

1. **Synchronization Header (SHR):** the preamble (repeated ternary sequences, for example length 31 or 127) followed by the Start-of-Frame Delimiter (SFD). The receiver correlates against the preamble to detect the frame, estimate the channel impulse response (CIR), and time-stamp the frame at the first path.
2. **STS (optional, 802.15.4z):** a cryptographically generated sequence used for secure timestamping.
3. **PHY Header (PHR)** and **payload (PSDU)**.

The receiver's timestamping unit has very fine resolution. For example, the widely used Decawave DW1000 has a documented timestamp resolution of about 15.65 ps.

### Why Bandwidth Gives Ranging Precision

For a signal in additive white Gaussian noise, the Cramér–Rao lower bound (CRLB) on time-of-arrival estimation variance is:

$$\mathrm{var}(\hat{\tau}) \ge \frac{1}{8\pi^2\beta^2\,\mathrm{SNR}}, \qquad \mathrm{SNR}=\frac{E}{N_0}$$

where $E$ is the signal energy, $N_0$ the noise power spectral density, and $\beta$ the effective (RMS) bandwidth:

$$\beta^2 = \frac{\int f^2 |S(f)|^2 df}{\int |S(f)|^2 df}$$

The ranging standard deviation is $\sigma_d = c\,\sigma_\tau$.

**Example (idealized lower bound, no multipath):** for a flat spectrum of width $B$, $\beta \approx B/\sqrt{12}$.

- UWB, $B = 500$ MHz, so $\beta \approx 144$ MHz. At $\mathrm{SNR} = 10$ (10 dB): $\sigma_\tau \approx 0.25$ ns, so $\sigma_d \approx 7$ cm.
- Wi-Fi, $B = 20$ MHz, so $\beta \approx 5.8$ MHz. At the same SNR: $\sigma_\tau \approx 6.2$ ns, so $\sigma_d \approx 1.9$ m.

Real systems do not reach these bounds, since multipath, NLOS, hardware non-idealities, and clock errors add to the error. The ratio between the two cases still shows why bandwidth dominates timing-based ranging.

### Multipath and NLOS

Indoor industrial environments (metal racks, machinery, concrete) produce dense multipath. UWB handles this better than narrowband systems because:

- Pulses are short, so reflected copies rarely overlap the first (direct) path. The receiver can separate and time-stamp the **first path**.
- Small-scale fading is much weaker, because the many resolvable paths average out.

Channel models such as the Saleh–Valenzuela cluster model, used in the IEEE 802.15.4a channel-model set, describe the CIR as clusters of exponentially decaying rays.

NLOS conditions cause a positive range bias because the first detectable path is delayed (or attenuated below detection). Common sources are human bodies, metal machinery, pallets, and walls. Typical mitigation techniques:

- **CIR-based diagnostics:** compare first-path power to total received power, or check the CIR shape, to classify LOS versus NLOS.
- **Redundancy and robust estimation:** use more anchors than the minimum, and apply robust losses (for example soft-L1, Huber) or RANSAC-style outlier rejection.
- **Innovation gating** in the tracking filter (see below).
- **Anchor placement** that raises the probability of LOS to at least several anchors, for example ceiling or elevated mounting.

### Ranging Techniques

#### Two-Way Ranging (TWR)

In **Single-Sided TWR (SS-TWR)**, the initiator sends a poll and the responder replies after a known reply delay.

$$\widehat{\mathrm{ToF}} = \frac{T_{round} - T_{reply}}{2}, \qquad d = c\cdot\widehat{\mathrm{ToF}}$$

Because the two devices use independent clocks, clock-frequency offsets enter the estimate. If the fractional clock errors are $e_A$ and $e_B$, the error is approximately:

$$\epsilon_{ToF} \approx \frac{T_{reply}\,(e_A - e_B)}{2}$$

**Example:** with $T_{reply} = 300\ \mu$s and a 20 ppm relative offset, the error is about 3 ns, or about 0.9 m. Reducing the offset to 2 ppm (via crystal-offset estimation and correction) reduces it to about 9 cm. This motivates both drift compensation and the double-sided variant.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-labelledby="twrTitle">
<title id="twrTitle">Single-Sided Two-Way Ranging timing (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">SS-TWR Timing (svg_diagram)</text>
<text x="120" y="48" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#222222">Initiator (tag)</text>
<text x="520" y="48" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#222222">Responder (anchor)</text>
<line x1="120" y1="58" x2="120" y2="280" stroke="#555555" stroke-width="2" />
<line x1="520" y1="58" x2="520" y2="280" stroke="#555555" stroke-width="2" />
<line x1="120" y1="85" x2="520" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="520" y1="175" x2="120" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<text x="300" y="92" font-family="sans-serif" font-size="12" fill="#222222" transform="rotate(5.7 300 92)">Poll</text>
<text x="300" y="200" font-family="sans-serif" font-size="12" fill="#222222" transform="rotate(5.7 300 200)">Response</text>
<text x="108" y="89" font-family="sans-serif" font-size="12" text-anchor="end" fill="#222222">t1 (tx)</text>
<text x="108" y="219" font-family="sans-serif" font-size="12" text-anchor="end" fill="#222222">t4 (rx)</text>
<text x="532" y="129" font-family="sans-serif" font-size="12" fill="#222222">t2 (rx)</text>
<text x="532" y="179" font-family="sans-serif" font-size="12" fill="#222222">t3 (tx)</text>
<line x1="40" y1="85" x2="40" y2="215" stroke="#1f6feb" stroke-width="2" />
<text x="34" y="150" font-family="sans-serif" font-size="12" fill="#1f6feb" text-anchor="end">T_round = t4 - t1</text>
<line x1="600" y1="125" x2="600" y2="175" stroke="#d1242f" stroke-width="2" />
<text x="594" y="154" font-family="sans-serif" font-size="12" fill="#d1242f" text-anchor="end">T_reply = t3 - t2</text>
<text x="320" y="262" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">ToF = (T_round - T_reply) / 2</text>
</svg>

In **Double-Sided TWR (DS-TWR)**, there are two round trips. Define $R_1$ and $D_1$ as the round and reply times of the first exchange, and $R_2$ and $D_2$ for the second:

$$\widehat{\mathrm{ToF}} = \frac{R_1 R_2 - D_1 D_2}{R_1 + R_2 + D_1 + D_2}$$

The first-order clock-offset error largely cancels in this formulation, at the cost of one extra frame per range.

```mermaid
sequenceDiagram
    participant A as Initiator tag
    participant B as Responder anchor
    A->>B: Poll (tx at tA1)
    B->>A: Response (rx at tB1, tx at tB2)
    A->>B: Final (rx at tA2, tx at tA3)
    B-->>A: Report with timestamps (optional)
```

#### Time Difference of Arrival (TDoA)

In **uplink TDoA**, a tag transmits a single blink. Several anchors timestamp its arrival. Anchors must share a common time base, via wired synchronization (for example, a distributed clock) or wireless clock-sync frames exchanged between anchors.

$$\Delta d_{ij} = c\,(t_i - t_j) = \lVert \mathbf{x} - \mathbf{a}_i \rVert - \lVert \mathbf{x} - \mathbf{a}_j \rVert$$

Each anchor pair defines a hyperbolic surface. The tag lies on the intersection of at least three such surfaces in 2D (four in 3D, given the extra unknown dimension).

**TWR versus TDoA trade-offs:**

| Aspect | TWR | Uplink TDoA |
| --- | --- | --- |
| Anchor synchronization | Not required | Required |
| Airtime per position update | Multiple frames per anchor pair | One blink per tag |
| Tag power consumption | Higher | Lower |
| Tag capacity (scalability) | Lower | Higher |
| Tag knows its own position | Yes (tag computes) | Typically no (infrastructure computes), unless downlink TDoA is used |
| Privacy of tag data | Can stay on the tag | Position computed centrally |

**[Inference]** A rough capacity estimate illustrates the scaling difference. If a blink occupies about 200 µs of airtime, the ceiling is about 5,000 blinks per second. Under pure ALOHA, maximum channel throughput is $1/(2e) \approx 18\%$, so roughly 900 collision-free blinks per second. Actual numbers depend on the PHY configuration, scheduling (TDMA versus random access), and receiver behavior.

#### Angle-Based Methods (AoA and PDoA)

With two or more antennas on an anchor, the phase difference of arrival gives the angle:

$$\Delta\varphi = \frac{2\pi d \sin\theta}{\lambda}, \qquad \theta = \arcsin\left(\frac{\lambda\,\Delta\varphi}{2\pi d}\right)$$

At 6.5 GHz, $\lambda \approx 4.6$ cm, so half-wavelength antenna spacing is about 2.3 cm. A single anchor with PDoA plus a range can provide a 2D fix. PDoA is sensitive to antenna calibration, polarization, and multipath.

#### RSSI

Received signal strength is available, but it is much less accurate than time-based methods for UWB. In practice, RSSI and CIR power metrics are mostly used for LOS/NLOS classification and quality weighting, not for the position itself.

### Position Estimation

#### Range-Based Multilateration

Given anchors $\mathbf{a}_i$ and measured ranges $r_i$ with $i = 1, \dots, N$, solve the nonlinear weighted least-squares problem:

$$\hat{\mathbf{x}} = \arg\min_{\mathbf{x}} \sum_{i=1}^{N} w_i\,\bigl(\lVert \mathbf{x} - \mathbf{a}_i \rVert - r_i\bigr)^2$$

Weights are commonly set as $w_i = 1/\sigma_i^2$, with $\sigma_i$ derived from signal-quality metrics.

**Linearized closed-form initialization:** subtracting the equation for anchor 1 from the others eliminates the quadratic term in $\mathbf{x}$:

$$2(\mathbf{a}_i - \mathbf{a}_1)^{T}\mathbf{x} = \lVert\mathbf{a}_i\rVert^2 - \lVert\mathbf{a}_1\rVert^2 - r_i^2 + r_1^2$$

This yields a linear system $A\mathbf{x} = \mathbf{b}$ whose solution seeds the Gauss–Newton or Levenberg–Marquardt refinement.

**Geometry and DOP:** let $\mathbf{u}_i = (\mathbf{x} - \mathbf{a}_i)/\lVert\mathbf{x}-\mathbf{a}_i\rVert$ be the unit line-of-sight vectors and $U$ the matrix stacking them as rows. Then

$$Q = (U^T U)^{-1}, \qquad \mathrm{HDOP} = \sqrt{Q_{xx}+Q_{yy}}, \quad \mathrm{VDOP}=\sqrt{Q_{zz}}$$

Position error is approximately the DOP times the ranging standard deviation. If all anchors are mounted at roughly the same height (for example, a ceiling grid), the vertical component is poorly conditioned (high VDOP). Mix anchor heights, or constrain the tag's height when it is known.

**Pitfall:** with few anchors and a bad range, a 3D solver can converge to a mirrored solution on the wrong side of the anchor plane. Use a sensible initial guess (for example, a height inside the building), more anchors than the minimum, or a height prior.

#### Filtering and Sensor Fusion

Raw per-epoch fixes are noisy and contain NLOS outliers. A tracking filter exploits motion continuity. For a 2D constant-velocity model with state $\mathbf{x} = [p_x, p_y, v_x, v_y]^T$:

$$\mathbf{x}_{k|k-1} = F\mathbf{x}_{k-1}, \qquad P_{k|k-1} = F P_{k-1} F^T + Q$$

For each range measurement $z$, with $h(\mathbf{x})$ the predicted range to the anchor and $H$ its Jacobian:

$$\nu = z - h(\mathbf{x}), \quad S = H P H^T + R, \quad K = P H^T S^{-1}$$



$$\mathbf{x} \leftarrow \mathbf{x} + K\nu, \qquad P \leftarrow (I - KH)P$$

**Innovation gating:** reject a measurement if $\nu^2/S$ exceeds a threshold (a chi-square bound, for example 9 for roughly a 3-sigma gate). This removes many NLOS outliers. Gates that are too tight combined with a process model that is too stiff can cause the filter to reject all measurements and diverge after an abrupt maneuver. Tune $Q$ so the filter can follow real motion.

Common fusion extensions:

- **UWB + IMU:** the inertial sensor bridges gaps and constrains short-term motion. UWB bounds long-term drift. Loosely coupled (fuse positions) or tightly coupled (fuse ranges) are both used.
- **UWB + wheel odometry / LiDAR / visual SLAM** on mobile robots, often in factor-graph or EKF back-ends.
- **Map constraints** (for example, vehicles confined to lanes) to reduce error.

### System Architecture

```mermaid
flowchart LR
    T["UWB tags: workers, AGVs, forklifts, tools"] -- "UWB frames" --> A["UWB anchors (fixed infrastructure)"]
    A -- "Timestamps and CIR metrics over PoE Ethernet" --> L["Location engine: solver and EKF"]
    L --> B["MQTT or OPC UA broker"]
    B --> D["Digital twin"]
    B --> M["MES / WMS / fleet manager"]
    B --> S["Safety supervisor and geofencing"]
    B --> N["Analytics and historian"]
```

**Typical components:**

- **Tags:** battery-powered, or vehicle-powered for forklifts and AGVs. Update rate and battery life trade off against each other.
- **Anchors:** mains- or PoE-powered, wall- or ceiling-mounted, surveyed to known positions. Wired backhaul is preferred for time synchronization and reliability.
- **Location engine:** a server or edge node that runs the solver and filter, and applies zone logic.
- **Integration layer:** location events and streams are published through MQTT, OPC UA, REST, or similar, for consumption by digital twins and enterprise systems.
- **Time:** use a consistent time base (for example PTP or NTP) so locations can be correlated with machine and sensor data.

### Implementation Example

The script below demonstrates three ideas using simulated data: the SS-TWR clock-drift error, multilateration with and without a robust loss (with an NLOS outlier injected on one anchor), and an EKF with innovation gating on a smoothly moving tag.

```python
import numpy as np
from scipy.optimize import least_squares

C = 299_792_458.0
sigma = 0.10  # 10 cm range noise (1-sigma)

# ---------- 1) SS-TWR clock-drift error ----------
def sstwr_error_m(t_reply, ppm_diff):
    return C * t_reply * (ppm_diff * 1e-6) / 2

print("SS-TWR error (T_reply=300us, 20ppm):", round(sstwr_error_m(300e-6, 20), 3), "m")
print("SS-TWR error (T_reply=300us, 2ppm): ", round(sstwr_error_m(300e-6, 2), 3), "m")

# ---------- 2) Multilateration ----------
anchors = np.array([[0.0, 0.0, 2.5], [20.0, 0.0, 3.0], [20.0, 12.0, 2.0],
                    [0.0, 12.0, 3.5], [10.0, 0.0, 2.8], [10.0, 12.0, 2.2]])
true_pos = np.array([7.3, 4.1, 1.2])
rng = np.random.default_rng(42)

def residuals(x, A, r):
    return np.linalg.norm(A - x, axis=1) - r

def solve(A, r, loss="linear", x0=(10.0, 6.0, 1.0)):
    return least_squares(residuals, np.array(x0), args=(A, r),
                         loss=loss, f_scale=0.15).x

clean = np.linalg.norm(anchors - true_pos, axis=1)
r = clean + rng.normal(0, sigma, len(anchors))
x = solve(anchors, r)
print("LOS-only:", np.round(x, 3), round(np.linalg.norm(x - true_pos), 3))

r2 = r.copy()
r2[2] += 1.5  # NLOS bias on anchor 3
xl = solve(anchors, r2)
xr = solve(anchors, r2, "soft_l1")
print("NLOS LS:", np.round(xl, 3), round(np.linalg.norm(xl - true_pos), 3))
print("NLOS soft_l1:", np.round(xr, 3), round(np.linalg.norm(xr - true_pos), 3))

u = (true_pos - anchors) / np.linalg.norm(anchors - true_pos, axis=1, keepdims=True)
Q = np.linalg.inv(u.T @ u)
print("GDOP %.2f HDOP %.2f VDOP %.2f" %
      (np.sqrt(np.trace(Q)), np.sqrt(Q[0, 0] + Q[1, 1]), np.sqrt(Q[2, 2])))

# ---------- 3) EKF (2D constant velocity, range updates, gating) ----------
dt = 0.1
F = np.array([[1, 0, dt, 0], [0, 1, 0, dt], [0, 0, 1, 0], [0, 0, 0, 1]], float)
qa = 1.0
G = np.array([[dt**2 / 2, 0], [0, dt**2 / 2], [dt, 0], [0, dt]])
Qm = G @ G.T * qa**2
a2 = anchors[:, :2]
ht = 1.2  # known tag height

def hh(x, i):
    return np.sqrt((x[0] - a2[i, 0])**2 + (x[1] - a2[i, 1])**2 + (anchors[i, 2] - ht)**2)

def HH(x, i):
    rr = hh(x, i)
    return np.array([[(x[0] - a2[i, 0]) / rr, (x[1] - a2[i, 1]) / rr, 0, 0]])

rng = np.random.default_rng(7)
T = 300
t = np.arange(T) * dt
px = 10 + 7 * np.sin(2 * np.pi * t / 20)
py = 6 + 3.5 * np.sin(2 * np.pi * t / 13)
truth = np.column_stack([px, py, np.gradient(px, dt), np.gradient(py, dt)])

x = np.array([10.0, 6.0, 0.0, 0.0])
P = np.diag([25.0, 25.0, 4.0, 4.0])
R = sigma**2
er_raw, er_ekf = [], []
for k in range(T):
    x = F @ x
    P = F @ P @ F.T + Qm
    meas = []
    for i in range(len(anchors)):
        z = np.sqrt(np.sum((truth[k, :2] - a2[i])**2) + (anchors[i, 2] - ht)**2) \
            + rng.normal(0, sigma)
        if rng.random() < 0.1:
            z += rng.uniform(0.5, 2.0)  # random NLOS bias on ~10% of ranges
        meas.append(z)
        Hi = HH(x, i)
        S = (Hi @ P @ Hi.T)[0, 0] + R
        nu = z - hh(x, i)
        if k < 5 or nu * nu / S < 9.0:  # gate (skipped during start-up)
            K = (P @ Hi.T) / S
            x = x + (K * nu).ravel()
            P = (np.eye(4) - K @ Hi) @ P
    if k >= 20:
        raw = solve(anchors, np.array(meas), "soft_l1", x0=(10, 6, 1.2))
        er_raw.append(np.linalg.norm(raw[:2] - truth[k, :2]))
        er_ekf.append(np.linalg.norm(x[:2] - truth[k, :2]))

er_raw, er_ekf = np.array(er_raw), np.array(er_ekf)
print("Raw robust-LS RMSE %.3f P95 %.3f" % (np.sqrt(np.mean(er_raw**2)), np.percentile(er_raw, 95)))
print("EKF           RMSE %.3f P95 %.3f" % (np.sqrt(np.mean(er_ekf**2)), np.percentile(er_ekf, 95)))
```

**Output**

```plaintext
SS-TWR error (T_reply=300us, 20ppm): 0.899 m
SS-TWR error (T_reply=300us, 2ppm):  0.09 m
LOS-only: [7.376 4.048 1.471] 0.286
NLOS LS: [6.995 3.73  1.147] 0.482
NLOS soft_l1: [7.352 4.011 1.415] 0.238
GDOP 2.43 HDOP 0.84 VDOP 2.28
Raw robust-LS RMSE 0.310 P95 0.680
EKF           RMSE 0.061 P95 0.108
```

**Reading the results**

- The SS-TWR lines reproduce the hand calculation: 20 ppm of relative clock error costs about 0.9 m.
- In the single-epoch case, the robust loss (soft-L1) limited the damage of the 1.5 m NLOS bias better than plain least squares (0.238 m versus 0.482 m error).
- HDOP (0.84) is much better than VDOP (2.28), as expected when anchors sit in a narrow height band above the tag.
- The EKF result looks much better than the raw solver. Part of that gap is not a fair comparison. The EKF uses temporal smoothing on a smooth synthetic trajectory and is given the true tag height, whereas the per-epoch solver estimates all three coordinates with no prior. Treat the numbers as an illustration of the technique, not as a performance claim. Exact values depend on random seeds and library versions, and real deployments typically show larger errors.

### Deployment Engineering

#### Anchor Placement and Survey

- Mount anchors high enough to maintain LOS to tags across the working area, and spread them to surround the coverage zone. Placing anchors only along one edge yields poor geometry (large DOP) away from that edge.
- Vary anchor heights if 3D position matters.
- Survey anchor coordinates accurately, for example with a total station or laser tool, since anchor position error maps directly into tag position error. Some systems also support self-calibration using anchor-to-anchor ranging combined with least-squares or multidimensional scaling.
- Verify with ground-truth reference points, and repeat after any infrastructure change.

#### Device Calibration

- **Antenna delay:** each device has a fixed internal and antenna delay that biases ranges. Calibrate per device or per hardware batch.
- **Crystal offset:** estimate and compensate clock offset (for example, using carrier-frequency-offset measurements) to reduce SS-TWR and TDoA drift errors.
- **Range bias versus power or distance:** measure and correct systematic bias that depends on received power.

#### Industrial Environment Considerations

- **Metal and reflective surfaces** increase multipath. UWB tolerates this better than narrowband radio but is not immune.
- **Body shadowing:** a human body between tag and anchor causes NLOS. Mount tags on helmets or shoulders instead of at the waist, when feasible.
- **Tag orientation and antenna patterns** affect range quality and effective coverage.
- **Coexistence:** UWB at 6–9 GHz shares spectrum neighborhood with Wi-Fi 6E (5.925–7.125 GHz) and some radar and fixed services. Check interference during commissioning.
- **Power and update rate:** battery life depends strongly on update rate, PHY configuration, and sleep management. Choose the lowest update rate that meets the use case.
- **Backhaul:** wired PoE is preferred for anchors, which provides power and a deterministic network path for timestamps.

### Technology Comparison

| Technology | Measurement principle | Typical indoor accuracy (varies with setup) | Notes |
| --- | --- | --- | --- |
| UWB | ToF / TDoA / PDoA | ~10–30 cm | Best precision for dedicated RTLS; needs infrastructure |
| BLE (RSSI / AoA) | Signal strength, angle | ~1–3 m (RSSI); better with AoA arrays | Cheap and ubiquitous; accuracy limited |
| BLE Channel Sounding | Phase-based and round-trip ranging | [Unverified] sub-meter reported in vendor material | Newer; verify against current independent measurements |
| Wi-Fi RTT (802.11mc) | Round-trip time | ~1–2 m | Reuses existing Wi-Fi infrastructure |
| 5G NR positioning | TDoA / multi-RTT / angle | ~1–3 m typical; improving with releases | Network-integrated; accuracy depends on deployment density |
| RFID / NFC | Presence / proximity | Zone-level | Cheap tags; no continuous tracking |
| Ultrasound | ToF of acoustic signal | ~cm-level in LOS | Room-bounded; sensitive to occlusion and noise |
| LiDAR / visual SLAM | Map-based perception | cm-level | Needs sensors on the vehicle; no tag infrastructure |

No single technology wins in every scenario. UWB is typically chosen when decimeter accuracy and robust multipath behavior are needed, and is frequently combined with other sensors.

### Security and Privacy

**Threats to ranging:**

- **Relay attacks:** an attacker relays signals to make a distant device appear close (the classic problem for keyless entry).
- **Distance-reduction attacks:** an adversary manipulates early signal parts so the receiver estimates a shorter time of flight. Examples in the literature include early-detect/late-commit and Cicada-type attacks that inject energy to trigger premature timestamping.
- **Spoofing and replay** of location frames in an RTLS.

**Countermeasures:**

- Use the 802.15.4z **STS**, a cryptographically generated, unpredictable sequence for secure timestamping, in combination with authenticated key establishment (for example, via an out-of-band channel like BLE).
- Apply receiver-side integrity checks on the CIR, and combine with plausibility checks (physical bounds, motion models).
- Authenticate and encrypt backhaul and broker traffic (TLS, certificates, network segmentation).

**Privacy:** worker location data is personal data in many jurisdictions. Apply data minimization, purpose limitation, retention limits, role-based access, and consult applicable regulations (for example GDPR in the EU) and worker representatives before deployment.

### Safety Considerations

UWB RTLS is widely used for situational awareness and proximity warnings. By default it is not a certified safety function. Wireless links can lose packets, NLOS can corrupt ranges, and tag batteries can fail. If a location system is part of a safety function (for example, slowing a vehicle near a person), it must be designed within a functional-safety framework (for example IEC 61508 / ISO 13849 / IEC 62061 as applicable) with appropriate diagnostics, redundancy, fail-safe reactions, and independent verification. Dedicated safety sensors usually remain the primary protective measure, and behavior varies by product and architecture.

### Performance Metrics and Validation

| Metric | Meaning |
| --- | --- |
| Accuracy | Error versus ground truth (mean, RMSE, CEP50, P95) |
| Precision | Repeatability or jitter at a static point |
| Update rate and latency | Fixes per second per tag; time from measurement to published position |
| Capacity | Number of simultaneously tracked tags at a target update rate |
| Availability | Fraction of time a valid fix is produced in the coverage area |
| Tag battery life | Operating time at the configured update rate |
| Robustness | Degradation under NLOS, interference, and body shadowing |

Validate with static grids of surveyed points, dynamic tests along known paths (for example, a robot with an independent reference), and long-duration soak tests in the real environment. Report percentiles (P95, P99), not just averages, because safety and process logic react to tail errors.

### Common Pitfalls

- Ignoring antenna-delay and clock calibration, which causes decimeter-scale bias.
- Mounting all anchors at the same height and expecting good vertical accuracy.
- Trusting mean error while ignoring NLOS outliers and tail error.
- Over-tight filter gating combined with a process model that cannot follow real maneuvers.
- Under-provisioning airtime when scaling the number of tags (especially with TWR).
- Treating RTLS data as safety-rated without a proper safety architecture.
- Neglecting regulatory checks, firmware-version differences, and post-installation re-survey.

### Conclusion

UWB turns radio time-of-flight into practical, decimeter-class indoor positioning. Its precision follows from its bandwidth, its robustness from the ability to resolve multipath, and its usefulness in Industry 4.0 from straightforward integration of position streams into digital twins, logistics, and process systems. Getting good results depends as much on engineering discipline (anchor geometry, calibration, NLOS handling, filtering, validation, security) as on the radio itself.

**Related Topics**

- IEEE 802.15.4 PHY/MAC details and the HRP/LRP UWB PHYs
- Clock synchronization for wireless anchors (PTP, wireless clock sync)
- Kalman, particle, and factor-graph estimation for tracking
- Multi-sensor fusion with IMU, LiDAR, and visual SLAM
- 5G NR positioning and private 5G for factories
- Bluetooth Channel Sounding and Wi-Fi RTT as complementary technologies
- RTLS integration with OPC UA, MQTT, and digital twin platforms
- Functional safety for human-vehicle proximity systems
- Secure ranging protocols and distance-bounding