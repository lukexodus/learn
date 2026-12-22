## Ultra Wideband Ranging


### Overview

Ultra Wideband (UWB) ranging measures the distance between two radios by timing very short, very wide-bandwidth radio pulses. The distance is derived from the **time of flight (ToF)** of the signal:

$$d = c \cdot \tau$$

Here $c \approx 299{,}792{,}458$ m/s and $\tau$ is the one-way propagation time. Light travels about 30 cm per nanosecond, so centimeter-level accuracy requires timestamps accurate to tens of picoseconds. A signal occupying hundreds of MHz of bandwidth has a sharp, well-defined leading edge that makes this possible. Narrowband radios (Wi-Fi, Bluetooth, Zigbee) can estimate distance from signal strength, but received signal strength is dominated by fading, antennas, and obstacles. UWB measures time, not power, which is why it is the dominant technology for centimeter-to-decimeter indoor ranging.

**Key Points**

- A UWB signal has an absolute bandwidth of at least 500 MHz or a fractional bandwidth of at least 20%.
- Ranging uses **Two-Way Ranging (TWR)**, which needs no clock synchronization, or **Time Difference of Arrival (TDoA)**, which needs synchronized infrastructure but scales to many tags.
- Typical accuracy is a few centimeters to about 10 cm in line of sight. Non-line-of-sight (NLOS) and multipath are the dominant error sources.
- Angle of arrival (AoA) from phase difference of arrival (PDoA) across two or more antennas adds direction to distance.
- The IEEE 802.15.4z amendment added the **Scrambled Timestamp Sequence (STS)**, a cryptographically generated ranging field that protects against distance-reduction attacks.
- UWB is a ranging and localization sensor. It is not a data link for bulk traffic, and it is not a safety-rated sensor.

### Fundamentals

#### Definition and Regulation

The FCC defines a UWB emission as one with a fractional bandwidth of at least 20% or an absolute bandwidth of at least 500 MHz. Fractional bandwidth is:

$$B_f = \frac{2\,(f_H - f_L)}{f_H + f_L}$$

where $f_H$ and $f_L$ are the upper and lower −10 dB emission frequencies.

UWB shares spectrum with licensed services by staying below their noise floor. Regulators specify a very low **power spectral density (PSD)** limit rather than a total power limit. In the US (FCC Part 15, Subpart F) the indoor mask in 3.1–10.6 GHz is −41.3 dBm/MHz EIRP. Over a 499.2 MHz channel this is:

$$P_{ch} = -41.3 + 10\log_{10}(499.2) \approx -14.3 \;\text{dBm}$$

This means a UWB transmitter is limited to roughly 37 µW across the whole channel. Rules differ by region. Europe (ETSI) and other regions add conditions such as low duty cycle or detect-and-avoid mitigation in parts of the spectrum, and allowed channels vary by country. Verify against the current national rules before deployment.

#### Why Wide Bandwidth Gives Precise Timing

A pulse of bandwidth $B$ has a time resolution on the order of $1/B$. For a 499.2 MHz channel this is about 2 ns, or about 60 cm in range. Timestamping accuracy is far better than this resolution because the receiver estimates the leading edge position with sub-sample interpolation. A larger bandwidth also lets the receiver separate the direct path from multipath reflections that arrive more than about 2 ns later, which narrowband signals cannot do.

The theoretical limit on time-of-arrival estimation in additive white Gaussian noise is the **Cramér-Rao lower bound (CRLB)**:

$$\sigma_\tau \geq \frac{1}{2\pi\,\beta\,\sqrt{2E/N_0}}, \qquad \sigma_d = c\,\sigma_\tau$$

where $\beta$ is the RMS bandwidth of the signal, $E$ is the received pulse energy, and $N_0$ is the noise power spectral density. Range precision improves linearly with RMS bandwidth and with the square root of SNR.

**Example**

For a flat spectrum over $B = 499.2$ MHz, $\beta = B/\sqrt{12} \approx 144.1$ MHz.

| $2E/N_0$ | CRLB on range std. dev. |
| --- | --- |
| 10 dB | 10.5 cm |
| 20 dB | 3.3 cm |

The CRLB assumes an ideal single-path channel. Real accuracy is worse because of multipath, antenna effects, clock noise, and detection algorithm limits.

#### Timestamp Resolution

Common UWB transceivers (for example the Qorvo DW1000 and DW3000 families) timestamp using a counter running at $499.2\;\text{MHz} \times 128$. One tick is:

$$\Delta t = \frac{1}{499.2\times10^{6} \times 128} \approx 15.65 \;\text{ps}$$

This corresponds to about 4.69 mm of range per tick. Timestamp quantization is therefore not the limiting factor. Clock drift, antenna delay, and multipath are.

#### Link Budget

UWB links are short range because the allowed power is very low. Free-space path loss at distance $d$ and frequency $f$ is:

$$FSPL = 20\log_{10}\!\left(\frac{4\pi d f}{c}\right)$$

At 10 m, FSPL is about 68.7 dB at channel 5 (6489.6 MHz) and about 70.5 dB at channel 9 (7987.2 MHz). Typical indoor ranges are tens of meters in line of sight, and some devices reach 100 m or more with favorable conditions and settings [Inference]. Obstructions such as bodies, metal, and walls reduce this considerably and degrade accuracy.

### Standards and Ecosystem

| Standard / body | Role |
| --- | --- |
| **IEEE 802.15.4a (2007)** | First UWB PHY for 802.15.4, with precision ranging |
| **IEEE 802.15.4f** | Active RFID PHY |
| **IEEE 802.15.4z (2020)** | Enhanced HRP and LRP UWB PHYs, **STS** secure ranging, higher pulse repetition frequencies, improved ranging protocols |
| **IEEE 802.15.4ab** | Next-generation UWB amendment (longer range, improved efficiency and coexistence). [Unverified] Publication status and final feature set should be checked against the IEEE record |
| **FiRa Consortium** | Interoperability specifications built on 802.15.4z (MAC, ranging sessions, UWB Command Interface, certification) |
| **Car Connectivity Consortium (CCC)** | Digital Key specifications that use UWB ranging for vehicle access |
| **Apple, Samsung, Google (Android UWB APIs)** | Phone-side platform APIs for proximity and direction finding |

Silicon is available from several vendors (Qorvo, NXP, Apple's U-series chips, and others). Module and SDK details change quickly, so consult the vendor's current documentation.

### HRP UWB Physical Layer (IEEE 802.15.4z)

#### Spectrum and Pulse Parameters

The High Rate Pulse repetition frequency (HRP) PHY is the one used for ranging in most products.

| Parameter | Value |
| --- | --- |
| Channel bandwidth | 499.2 MHz (nominal, for the commonly used channels) |
| Commonly used channels | Channel 5 (6489.6 MHz) and channel 9 (7987.2 MHz) |
| Channel numbering | 0–15 across sub-GHz, low band, and high band. Availability varies by region |
| Chip rate | 499.2 Mchip/s |
| Modulation | Burst position modulation with BPSK (BPM-BPSK) |
| Pulse repetition frequency | Base PRF (BPRF) about 62.4 MHz. Higher PRF (HPRF) about 124.8 MHz and 249.6 MHz. Earlier PHYs also define 3.9 MHz and 15.6 MHz |
| Data rates | About 110 kbps, 850 kbps, and 6.81 Mbps, with HPRF modes reaching tens of Mbps. Exact options are version- and chip-dependent |
| Preamble | Ternary sequences (for example length 31 and 127) with good autocorrelation, followed by a Start of Frame Delimiter (SFD) |
| Forward error correction | Reed-Solomon outer code, and convolutional or LDPC inner coding depending on mode |

Ranging usually uses the 6.81 Mbps mode with a short preamble to minimize airtime and a long enough preamble for reliable first-path detection.

#### Frame Structure

An HRP UWB frame has a **Synchronization Header (SHR)** made of the SYNC preamble and the SFD, an optional **STS**, a PHY header (PHR), and the PHY payload. 802.15.4z defines four **STS packet configurations (SPx)**.

| Config | Layout | Use |
| --- | --- | --- |
| SP0 | SHR, PHR, payload | Legacy frame, no STS |
| SP1 | SHR, STS, PHR, payload | Secure ranging with data |
| SP2 | SHR, PHR, payload, STS | Secure ranging, STS after data |
| SP3 | SHR, STS | Ranging-only frame with no PHR or payload |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="100%" font-family="sans-serif" font-size="12">
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">HRP UWB Frame Configurations (svg_diagram)</text>
<text x="685" y="94" fill="currentColor" font-weight="bold">SP0</text>
<rect x="40" y="70" width="220" height="36" fill="none" stroke="currentColor" />
<text x="150" y="93" text-anchor="middle" fill="currentColor">SYNC preamble</text>
<rect x="260" y="70" width="50" height="36" fill="none" stroke="currentColor" />
<text x="285" y="93" text-anchor="middle" fill="currentColor">SFD</text>
<rect x="310" y="70" width="60" height="36" fill="none" stroke="currentColor" />
<text x="340" y="93" text-anchor="middle" fill="currentColor">PHR</text>
<rect x="370" y="70" width="160" height="36" fill="none" stroke="currentColor" />
<text x="450" y="93" text-anchor="middle" fill="currentColor">Payload</text>
<text x="685" y="144" fill="currentColor" font-weight="bold">SP1</text>
<rect x="40" y="120" width="220" height="36" fill="none" stroke="currentColor" />
<text x="150" y="143" text-anchor="middle" fill="currentColor">SYNC preamble</text>
<rect x="260" y="120" width="50" height="36" fill="none" stroke="currentColor" />
<text x="285" y="143" text-anchor="middle" fill="currentColor">SFD</text>
<rect x="310" y="120" width="140" height="36" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="380" y="143" text-anchor="middle" fill="currentColor">STS</text>
<rect x="450" y="120" width="60" height="36" fill="none" stroke="currentColor" />
<text x="480" y="143" text-anchor="middle" fill="currentColor">PHR</text>
<rect x="510" y="120" width="160" height="36" fill="none" stroke="currentColor" />
<text x="590" y="143" text-anchor="middle" fill="currentColor">Payload</text>
<text x="685" y="194" fill="currentColor" font-weight="bold">SP2</text>
<rect x="40" y="170" width="220" height="36" fill="none" stroke="currentColor" />
<text x="150" y="193" text-anchor="middle" fill="currentColor">SYNC preamble</text>
<rect x="260" y="170" width="50" height="36" fill="none" stroke="currentColor" />
<text x="285" y="193" text-anchor="middle" fill="currentColor">SFD</text>
<rect x="310" y="170" width="60" height="36" fill="none" stroke="currentColor" />
<text x="340" y="193" text-anchor="middle" fill="currentColor">PHR</text>
<rect x="370" y="170" width="160" height="36" fill="none" stroke="currentColor" />
<text x="450" y="193" text-anchor="middle" fill="currentColor">Payload</text>
<rect x="530" y="170" width="140" height="36" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="600" y="193" text-anchor="middle" fill="currentColor">STS</text>
<text x="685" y="244" fill="currentColor" font-weight="bold">SP3</text>
<rect x="40" y="220" width="220" height="36" fill="none" stroke="currentColor" />
<text x="150" y="243" text-anchor="middle" fill="currentColor">SYNC preamble</text>
<rect x="260" y="220" width="50" height="36" fill="none" stroke="currentColor" />
<text x="285" y="243" text-anchor="middle" fill="currentColor">SFD</text>
<rect x="310" y="220" width="140" height="36" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="380" y="243" text-anchor="middle" fill="currentColor">STS</text>
<text x="150" y="282" text-anchor="middle" fill="currentColor" font-size="11">SHR = SYNC + SFD. Dashed = STS (secure). Widths are illustrative.</text>
</svg>

#### Receiver Timestamping and the Channel Impulse Response

The receiver correlates the incoming signal with the known preamble to detect the frame and then builds a **channel impulse response (CIR)** estimate. This is a time-domain record, with roughly 1 ns tap spacing, of the energy arriving over a window of about one microsecond. The ranging timestamp is taken from the **first path**, the earliest significant energy in the CIR, not from the strongest peak. In multipath environments the strongest peak is often a reflection that arrives after the direct path.

The standard steps are:

1. Detect the preamble and estimate the coarse frame start.
2. Accumulate the CIR across preamble symbols (or STS segments).
3. Estimate the noise floor from the CIR.
4. Search for the **leading edge**, the first sample exceeding a threshold relative to the noise floor, and interpolate to sub-sample precision.
5. Combine with the RX frame timestamp counter and subtract known antenna delays.

Threshold choice is a trade-off. A low threshold finds weak direct paths in NLOS but increases false early detections on noise. A high threshold is robust against noise but can lock onto a later path and bias the range positive.

#### Scrambled Timestamp Sequence

The STS is a pseudo-random pulse sequence generated by an **AES-128 based deterministic random bit generator (DRBG)** that both devices seed from a shared secret key and a session counter. Because an attacker cannot predict the STS, they cannot forge an early copy of it. The receiver correlates against its locally generated STS and uses it for first-path detection and integrity checking. Properties:

- The sequence changes each frame, so replay does not work.
- The receiver can reject frames whose STS correlation is inconsistent across segments, which detects many injection attempts.
- Key establishment and distribution happen above the PHY (for example in FiRa secure ranging sessions).

### Ranging Methods

#### Overview

| Method | Synchronization | Messages | Computed at | Scalability | Notes |
| --- | --- | --- | --- | --- | --- |
| **SS-TWR** (single-sided) | None | 2 | Initiator | Low | Clock offset error scales with reply time |
| **DS-TWR** (double-sided) | None | 3 (or 4) | Either | Low to medium | Cancels most clock error, standard for accurate ranging |
| **Broadcast TWR (one tag, many anchors)** | None | $M+2$ for $M$ anchors | Tag or server | Medium | One poll and final serve all anchors |
| **Uplink TDoA (UL-TDoA)** | Anchors synchronized | 1 per tag | Server | High | Tags transmit blindly, no per-tag session |
| **Downlink TDoA (DL-TDoA)** | Anchors synchronized | Anchors transmit, tags listen | Tag | Very high, private | Tag computes its own position |
| **PDoA / AoA** | None | 1 or more | Receiver | Per link | Adds bearing, needs multiple antennas |

#### Single-Sided Two-Way Ranging

The initiator sends a Poll. The responder replies after a known **reply time** $T_{reply}$. The initiator measures the round-trip time $T_{round}$ and computes:

$$\hat{\tau}_{SS} = \frac{T_{round} - T_{reply}}{2}$$

Each device measures time with its own crystal oscillator. If the two clocks differ by a fractional offset $e_A - e_B$, the estimated time of flight contains an error of approximately:

$$\epsilon_{SS} \approx \frac{(e_A - e_B)\,T_{reply}}{2}$$

**Example**

With a relative offset of 20 ppm and a 300 µs reply time:

$$\epsilon_{SS} \approx \frac{20\times10^{-6} \times 300\times10^{-6}}{2} = 3 \;\text{ns} \;\Rightarrow\; \approx 0.90 \;\text{m}$$

This is far too large for centimeter-class ranging. SS-TWR is usable only when the reply time is very short, or when the initiator estimates and corrects the clock offset (for example from carrier frequency offset measurements) [Inference]. Typical crystals are specified to ±10 to ±20 ppm, and trimming and compensation reduce this in practice.

#### Double-Sided Two-Way Ranging

DS-TWR adds a third message so each side measures one round-trip and one reply interval. With $T_{round1}$ and $T_{reply2}$ measured by the initiator, and $T_{reply1}$ and $T_{round2}$ measured by the responder, the **asymmetric** formula is:

$$\hat{\tau}_{DS} = \frac{T_{round1}\,T_{round2} - T_{reply1}\,T_{reply2}}{T_{round1} + T_{round2} + T_{reply1} + T_{reply2}}$$

To first order, the error of this estimator is proportional to the time of flight multiplied by the average clock error of the two devices, and it does not depend on the reply times. For a 10 m range (about 33 ns), a 20 ppm error gives a sub-picosecond error. The reply times can therefore be long and unequal, which simplifies firmware design.

```mermaid
sequenceDiagram
    participant I as Initiator
    participant R as Responder
    I->>R: Poll (TX timestamp tA0)
    Note over R: RX timestamp tB0
    R->>I: Response (TX timestamp tB1)
    Note over R: Treply1 = tB1 - tB0
    Note over I: RX timestamp tA1
    Note over I: Tround1 = tA1 - tA0
    I->>R: Final (TX timestamp tA2, scheduled)
    Note over I: Treply2 = tA2 - tA1
    Note over R: RX timestamp tB2
    Note over R: Tround2 = tB2 - tB1
    R-->>I: Report with Treply1 and Tround2
    Note over I: Compute ToF and distance
```

**Example**

The following script simulates one range with ideal and with drifting clocks. The true time of flight is 20 ns (about 5.996 m). The initiator's clock runs 10 ppm fast and the responder's runs 10 ppm slow, a 20 ppm relative offset. Reply times are 300 µs (responder) and 280 µs (initiator).

```python
c = 299_792_458.0

tof = 20e-9
eA, eB = 10e-6, -10e-6                  # fractional clock errors
D_resp, D_init = 300e-6, 280e-6         # true reply times
R1 = D_resp + 2 * tof                   # true round time seen by initiator
R2 = D_init + 2 * tof                   # true round time seen by responder

# Single-sided: initiator round time and responder reply time
ss = (R1 * (1 + eA) - D_resp * (1 + eB)) / 2

# Double-sided: each device measures with its own clock
R1m, D2m = R1 * (1 + eA), D_init * (1 + eA)     # initiator clock
D1m, R2m = D_resp * (1 + eB), R2 * (1 + eB)     # responder clock
ds = (R1m * R2m - D1m * D2m) / (R1m + R2m + D1m + D2m)

print(f"true  : {tof*c:.4f} m")
print(f"SS-TWR: {ss*c:.4f} m  (error {(ss-tof)*c:+.4f} m)")
print(f"DS-TWR: {ds*c:.4f} m  (error {(ds-tof)*c:+.6f} m)")
```

**Output**

```text
true  : 5.9958 m
SS-TWR: 6.8953 m  (error +0.8994 m)
DS-TWR: 5.9958 m  (error -0.000000 m)
```

This shows the roughly 0.9 m SS-TWR error predicted by the formula, and the near-complete cancellation in DS-TWR. Real systems still have antenna delay, timestamp noise, and multipath errors on top of this.

#### Scheduled Ranging and Throughput

Real systems schedule ranging in time slots. FiRa organizes ranging into **ranging rounds**, **blocks**, and **slots**, with a controller (which sets the schedule) and one or more controlees. A frame's reply delay must be long enough for the responder to process the received frame and still hit a precisely timed transmit instant. Typical reply delays are hundreds of microseconds.

A tag using broadcast TWR with $M$ anchors sends a Poll, receives $M$ responses in separate slots, then sends one Final. That is $M+2$ frames per position update instead of $3M$ for $M$ separate DS-TWR exchanges.

**Example: capacity estimate**

Assume 4 anchors (6 frames per update) and about 2 ms of channel time per update including guard intervals. With perfectly scheduled access this supports 500 updates/s per channel. With unscheduled ALOHA-style access, throughput peaks near 18.4% of channel capacity (see below), or about 92 updates/s. That would support roughly 18 tags at 5 Hz. [Inference] This is a first-order estimate that ignores retries, interference between cells, and frame length variations. Validate by simulation or measurement.

$$S_{ALOHA,max} = \frac{1}{2e} \approx 0.184$$

#### Time Difference of Arrival

In **uplink TDoA**, a tag transmits a short blink and several synchronized anchors timestamp its arrival. Each pair of anchors defines a hyperbola of positions with a constant difference in distance:

$$c\,(t_i - t_j) = \lVert \mathbf{p} - \mathbf{a}_i \rVert - \lVert \mathbf{p} - \mathbf{a}_j \rVert$$

The tag position $\mathbf{p}$ is where the hyperbolas intersect. Tags are cheap and low-power because they only transmit, and the system supports very large tag counts. The cost is an infrastructure that must maintain tight clock synchronization between anchors (via wired clock distribution or over-the-air anchor-to-anchor ranging), and tags receive no information back. In **downlink TDoA**, anchors transmit synchronized beacons and each tag computes its own position, which gives privacy and unlimited scalability.

#### Angle of Arrival with Phase Difference of Arrival

A receiver with two antennas separated by distance $d$ measures the phase difference $\Delta\varphi$ of the same signal between them. The angle from boresight is:

$$\theta = \arcsin\!\left(\frac{\lambda\,\Delta\varphi}{2\pi\,d}\right)$$

With $d = \lambda/2$ this simplifies to $\theta = \arcsin(\Delta\varphi/\pi)$, which gives an unambiguous field of view of ±90°. At channel 9, $\lambda \approx 37.5$ mm, so the antenna spacing is about 18.8 mm.

**Example**

A measured phase difference of 0.5 rad gives $\theta = \arcsin(0.5/\pi) \approx 9.16°$.

Angle accuracy depends on antenna calibration, polarization, and multipath, and degrades toward the edge of the field of view. A third antenna adds elevation and resolves ambiguities. Distance from TWR combined with angle gives a full 2D or 3D relative position from a single anchor, which is the basis of "point at the device" features in phones and relative following in robots.

### Positioning

#### Trilateration

Given anchors at known positions $\mathbf{a}_i$ and measured ranges $r_i$, the tag position is the point that best fits all ranges. Each range constrains the tag to a sphere (a circle in 2D).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 500" width="100%" font-family="sans-serif" font-size="12">
<text x="320" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">UWB Trilateration in 2D (svg_diagram)</text>
<circle cx="200" cy="200" r="134" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<circle cx="440" cy="210" r="130" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<circle cx="320" cy="370" r="110" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<line x1="200" y1="200" x2="320" y2="260" stroke="currentColor" opacity="0.6" />
<line x1="440" y1="210" x2="320" y2="260" stroke="currentColor" opacity="0.6" />
<line x1="320" y1="370" x2="320" y2="260" stroke="currentColor" opacity="0.6" />
<rect x="190" y="190" width="20" height="20" fill="none" stroke="currentColor" />
<text x="200" y="180" text-anchor="middle" fill="currentColor">Anchor A1</text>
<rect x="430" y="200" width="20" height="20" fill="none" stroke="currentColor" />
<text x="440" y="190" text-anchor="middle" fill="currentColor">Anchor A2</text>
<rect x="310" y="360" width="20" height="20" fill="none" stroke="currentColor" />
<text x="320" y="400" text-anchor="middle" fill="currentColor">Anchor A3</text>
<circle cx="320" cy="260" r="7" fill="currentColor" />
<text x="332" y="252" fill="currentColor">Tag</text>
<text x="240" y="222" fill="currentColor" font-size="11">r1</text>
<text x="390" y="228" fill="currentColor" font-size="11">r2</text>
<text x="326" y="320" fill="currentColor" font-size="11">r3</text>
<text x="320" y="470" text-anchor="middle" fill="currentColor" font-size="11">Each measured range defines a circle. Noise turns the single intersection into a small region.</text>
</svg>

The standard solution is nonlinear **least squares**. Define the residual $f_i(\mathbf{p}) = \lVert\mathbf{p}-\mathbf{a}_i\rVert - r_i$ and iterate Gauss-Newton:

$$\mathbf{p}_{k+1} = \mathbf{p}_k + (J^\top J)^{-1} J^\top (\mathbf{r} - \mathbf{d}(\mathbf{p}_k)), \qquad J_{i,:} = \frac{(\mathbf{p}-\mathbf{a}_i)^\top}{\lVert \mathbf{p}-\mathbf{a}_i\rVert}$$

At least three non-collinear anchors are needed in 2D and four non-coplanar anchors in 3D. Ranges with NLOS bias should be down-weighted or rejected (see error handling below).

**Example**

Four anchors in a 10 m by 8 m room at different heights, a true tag position of (4.0, 3.0, 1.2) m, and range noise of 5 cm standard deviation (seeded for repeatability):

```python
import numpy as np

A = np.array([[0, 0, 2.8], [10, 0, 1.0], [10, 8, 2.8], [0, 8, 1.0]])
p_true = np.array([4.0, 3.0, 1.2])
rng = np.random.default_rng(42)
r = np.linalg.norm(A - p_true, axis=1) + rng.normal(0, 0.05, len(A))

p = A.mean(axis=0)                           # initial guess: anchor centroid
for _ in range(10):
    d = np.linalg.norm(A - p, axis=1)
    J = (p - A) / d[:, None]
    dp = np.linalg.lstsq(J, r - d, rcond=None)[0]
    p = p + dp
    if np.linalg.norm(dp) < 1e-6:
        break

print("estimate:", np.round(p, 3), " error (m):", round(float(np.linalg.norm(p - p_true)), 3))

d = np.linalg.norm(A - p_true, axis=1)
H = (p_true - A) / d[:, None]
Q = np.linalg.inv(H.T @ H)
print("GDOP", round(float(np.sqrt(np.trace(Q))), 3),
      "HDOP", round(float(np.sqrt(Q[0, 0] + Q[1, 1])), 3),
      "VDOP", round(float(np.sqrt(Q[2, 2])), 3))
```

**Output**

```text
estimate: [4.022 2.947 1.105]  error (m): 0.111
GDOP 2.972 HDOP 1.051 VDOP 2.779
```

The horizontal error is small, and the vertical error dominates. This is typical: anchors at similar heights provide weak vertical geometry. The effect is captured by **Dilution of Precision (DOP)**, which multiplies the range noise into position noise:

$$\sigma_{pos} \approx \text{DOP} \times \sigma_{range}$$

Practical consequences are to spread anchors around the coverage area, vary anchor heights if the z coordinate matters, and avoid placing the robot's working area outside the anchor convex hull, where DOP rises sharply.

#### Sensor Fusion

UWB range updates arrive at 1 to 100 Hz, are noisy, and occasionally contain large outliers. Mobile robots usually fuse them with odometry, IMU, or visual-inertial data in an **Extended Kalman Filter (EKF)** or factor graph. The EKF measurement model for a range to anchor $i$ is:

$$h_i(\mathbf{x}) = \lVert \mathbf{p} - \mathbf{a}_i \rVert + b_i, \qquad H_i = \left[\frac{(\mathbf{p}-\mathbf{a}_i)^\top}{\lVert \mathbf{p}-\mathbf{a}_i\rVert},\; \mathbf{0}\right]$$

where $b_i$ is an optional per-anchor bias state. Each range is processed as a scalar update, which is cheap and handles asynchronous arrivals naturally. A **Mahalanobis gating** test rejects outliers before the update:

$$\gamma_i = \frac{(r_i - h_i(\hat{\mathbf{x}}))^2}{H_i P H_i^\top + R_i} \;<\; \chi^2_{1,\alpha}$$

```python
import numpy as np

def ekf_range_update(x, P, anchor, r, sigma, gate=6.63):
    """Scalar EKF update for one UWB range. State x = [px, py, pz, ...]. gate = chi2(1 dof, 99%)."""
    diff = x[:3] - anchor
    pred = np.linalg.norm(diff)
    H = np.zeros((1, len(x)))
    H[0, :3] = diff / pred
    S = H @ P @ H.T + sigma**2
    innov = r - pred
    if innov**2 / S[0, 0] > gate:
        return x, P, False                   # reject outlier (likely NLOS or multipath)
    K = P @ H.T / S[0, 0]
    x = x + (K * innov).ravel()
    P = (np.eye(len(x)) - K @ H) @ P
    return x, P, True
```

Fusion also gives continuity during short UWB outages, and the robot's motion model constrains NLOS outliers. A robust loss (for example Huber or Cauchy) is a common alternative to hard gating in factor-graph smoothers.

### Error Sources and Calibration

| Error source | Effect | Mitigation |
| --- | --- | --- |
| Clock offset and drift | Range bias proportional to reply time (SS-TWR) | Use DS-TWR, short reply times, or carrier-frequency-offset correction |
| Antenna delay | Constant range bias, often tens of cm uncalibrated | Per-device calibration against a known distance. Store delay in nonvolatile memory |
| Multipath | Early or late first-path detection | Higher bandwidth, CIR-based leading edge detection, anchor placement |
| NLOS (body, metal, wall) | Positive bias, signal attenuation, first-path loss | NLOS classification from CIR features (first-path to total power ratio, rise time), outlier gating, fusion |
| Received-power-dependent bias | Range depends on signal level due to leading edge threshold | Calibrate range correction against RX power |
| Antenna pattern and orientation | Delay varies with angle, especially for phone and tag antennas | Antenna design, orientation-aware calibration |
| Temperature | Crystal drift and delay variation | Temperature compensation, periodic recalibration |
| Anchor position error | Systematic position error | Careful surveying, self-calibration with inter-anchor ranging |
| Timestamp noise | Random range noise of a few cm | Longer preamble or STS, averaging |
| Interference and coexistence | Missed or corrupted frames | Channel selection, scheduling |

NLOS detection often uses CIR-derived features: a large difference between total received power and first-path power, a slow rising edge, and a long delay spread all indicate that the direct path is blocked or heavily attenuated. These features are heuristic, and classification accuracy depends on the environment [Inference].

### Security

Ranging establishes physical proximity, so it is used for access control (vehicle digital keys, door locks, payments) where a successful attack has a direct consequence. The threats are:

- **Relay attacks.** The attacker forwards signals between a distant legitimate device and the verifier. Time-of-flight ranging defeats this because a relay cannot make signals arrive earlier than the physical distance allows, but the relay can still add delay.
- **Distance reduction attacks.** The attacker causes the receiver to timestamp a signal earlier than its true arrival. Published research on such attacks against UWB ranging includes work often referred to as the Cicada attack (against the earlier 802.15.4a PHY without secure sequences) and the Ghost Peak attack (on 802.15.4z HRP ranging) [Unverified] details and affected implementations should be taken from the original papers and vendor advisories. These exploit the fact that a receiver must detect a first path from weak energy under uncertainty.
- **Early-detect/late-commit attacks.** The attacker guesses symbol values early and commits late, shortening the apparent distance.
- **Spoofing and replay.** Ranging frames or control messages are forged or replayed.

Mitigations in 802.15.4z and FiRa:

1. The **STS** from an AES-128 DRBG with a per-session key and counter makes the ranging waveform unpredictable.
2. Receivers check STS integrity (for example by examining correlation across segments) and apply first-path detection policies that reject implausible early energy.
3. Secure sessions use authenticated key establishment above the PHY, authenticated ranging messages, and replay protection via counters.
4. Applications apply plausibility checks (maximum speed, fusion consistency) and combine UWB with other factors (authenticated BLE sessions, user presence).

No ranging scheme is immune to every physical-layer attack. Receiver implementation quality matters as much as the standard, so security-critical products should rely on certified, current silicon and firmware.

### System Architecture for Robotics and Automation

#### Where UWB Fits

UWB suits the **localization and proximity plane** of robotics and automation systems:

- **Indoor localization of AGVs and AMRs** in warehouses and factories where GNSS is unavailable and LiDAR SLAM struggles (long featureless aisles, dynamic racking).
- **Drift correction** for visual-inertial or wheel odometry using absolute range measurements.
- **Person and asset following** using TWR plus PDoA between a worn tag and a robot.
- **Relative localization in swarms** using inter-robot ranging, which needs no external infrastructure.
- **Docking and charging alignment** where an anchor on the dock provides range and bearing for the final approach.
- **Tool, pallet, and personnel tracking** for workflow and zone awareness.

UWB is not suited to:

- **Safety functions.** Position and distance estimates are probabilistic and can fail under NLOS or interference. A UWB-based zone detection system must not replace safety-rated sensing (safety LiDAR, light curtains, certified safety controllers) unless it is designed and certified for that purpose.
- **High-bandwidth communication.** Data throughput exists but is secondary, and the ranging channel should not be shared with bulk traffic.
- **Obstacle detection.** UWB tells a robot where a tagged device is, not what is in the way.

#### Reference Architecture

1. **Anchor layer.** Fixed UWB anchors at surveyed positions, powered and networked (PoE or mains plus Wi-Fi or Ethernet backhaul). Anchors may run an ensemble schedule or participate in anchor-to-anchor synchronization for TDoA.
2. **Tag layer.** UWB tags or modules on robots, people, and assets, attached over SPI or UART to a microcontroller, or integrated into a companion computer.
3. **Positioning layer.** Either on-tag (DL-TDoA or TWR with tag-side solver) or in a location server (UL-TDoA). Output is position with covariance and quality metrics.
4. **Fusion layer.** EKF or factor graph on the robot combining UWB with odometry, IMU, and other sensors.
5. **Application layer.** Navigation stack, fleet manager, geofencing, digital twin, and alerting.

```mermaid
flowchart LR
    T[UWB Tag on Robot] -->|Poll, Response, Final| A1[Anchor 1]
    T --> A2[Anchor 2]
    T --> A3[Anchor 3]
    T --> A4[Anchor 4]
    A1 -->|Timestamps or ranges| P[Positioning Solver]
    A2 --> P
    A3 --> P
    A4 --> P
    P -->|Position and covariance| F[EKF Fusion]
    O[Wheel Odometry and IMU] --> F
    F -->|Pose estimate| N[Navigation Stack]
    N --> M[Motion Controller]
    F -->|Health and NLOS flags| D[Diagnostics]
```

#### Anchor Placement Guidelines

- Mount anchors high (typically 2 to 3 m) with clear line of sight to the robot's working area, and avoid metal shelving and walls directly behind the antenna.
- Distribute anchors around the perimeter and, where vertical accuracy matters, at different heights.
- Provide at least 4 anchors in range at every position for 3D (3 for 2D) and preferably more, so outliers can be rejected.
- Survey anchor positions with a total station or equivalent, since anchor position error maps directly into tag position error.
- Mount tags on the robot's top surface or a mast, away from large metal parts and the body, to reduce NLOS and antenna distortion.
- Plan channel and scheduling per zone to avoid interference between neighboring UWB cells.

#### ROS 2 Integration

A bridge node reads ranges from a UWB module (over serial or a vendor interface) and publishes them for the localization stack. Message types for UWB ranges are not standardized in core ROS 2, so a custom message or `sensor_msgs/Range` is commonly used. `sensor_msgs/Range` was designed for ultrasonic and infrared sensors, so its fields (such as field of view) are not meaningful for UWB. The following example publishes ranges with the anchor ID in `frame_id`. Port names, the line format, and the vendor protocol are placeholders to adapt.

```python
import serial
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import Range

class UwbRangeBridge(Node):
    def __init__(self):
        super().__init__("uwb_range_bridge")
        self.declare_parameter("port", "/dev/ttyACM0")
        self.pub = self.create_publisher(Range, "uwb/range", 50)
        self.ser = serial.Serial(self.get_parameter("port").value, 115200, timeout=0.0)
        self.buf = b""
        self.create_timer(0.005, self.poll)            # poll the serial port at 200 Hz

    def poll(self):
        self.buf += self.ser.read(256)
        while b"\n" in self.buf:
            line, self.buf = self.buf.split(b"\n", 1)
            try:
                anchor_id, dist_m = line.decode().strip().split(",")  # placeholder format
                msg = Range()
                msg.header.stamp = self.get_clock().now().to_msg()
                msg.header.frame_id = f"uwb_anchor_{anchor_id}"
                msg.radiation_type = Range.INFRARED          # no UWB enum, field not meaningful
                msg.field_of_view = 0.0
                msg.min_range = 0.0
                msg.max_range = 100.0
                msg.range = float(dist_m)
                self.pub.publish(msg)
            except ValueError:
                continue                                      # drop malformed lines

def main():
    rclpy.init()
    node = UwbRangeBridge()
    try:
        rclpy.spin(node)
    finally:
        rclpy.shutdown()
```

The receive time of a serial line is not the measurement time. For precise fusion, use the module's own ranging timestamp or a calibrated latency, and carry the measurement variance and a quality flag (such as an NLOS probability) with each range so the filter can weight it.

### Practical Design Considerations

- **Power.** A UWB radio draws on the order of tens to a couple of hundred mA while transmitting or receiving, but it is active for only a few hundred microseconds per ranging exchange. Battery life is governed by the ranging update rate and sleep current [Inference, chip-dependent]. Reducing update rate when stationary is the most effective optimization.
- **Antenna design.** UWB antennas are small (about 19 mm half-wavelength at channel 9) but their delay and gain vary with direction. Keep the keep-out region clear, calibrate per product, and test on the final enclosure and platform.
- **Channel selection.** Channel 9 and channel 5 are the most widely supported. Choose based on regional allowance, device support, and interference. Interoperability with phones and certified devices constrains the choice.
- **Coexistence.** UWB's low PSD makes it a poor interferer, but nearby high-power transmitters (radar, other UWB cells) can desensitize the receiver. Use separate channels or time scheduling for neighboring cells.
- **Calibration workflow.** Calibrate antenna delay for each unit using a known reference distance (for example 5 to 10 m, in clear line of sight, repeated across orientations), then validate at several distances. Re-check after enclosure or mounting changes.
- **Testing.** Evaluate accuracy with a ground truth reference (motion capture or a total station) in the target environment, and report error distributions (median, 95th percentile) not only averages.
- **Firmware updates and keys.** Plan for secure key provisioning, per-device credentials, and signed firmware updates for secure ranging deployments.

### Comparison with Other Positioning Technologies

| Technology | Typical accuracy | Typical range | Basis | Infrastructure | Notes |
| --- | --- | --- | --- | --- | --- |
| **UWB (TWR, TDoA)** | cm to ~10 cm | 10s of m | Time of flight | Anchors | Robust to multipath, low power, short range |
| **Bluetooth RSSI** | 1–5 m | 10s of m | Signal strength | Beacons | Cheap, low accuracy |
| **Bluetooth AoA/AoD** | ~0.1–1 m | 10s of m | Phase and angle | Antenna-array locators | Direction only, no direct range |
| **Bluetooth Channel Sounding** | ~decimeter-class [Inference] | 10s of m | Phase-based ranging and RTT | Standard BLE hardware | Newer BLE feature, check implementation support |
| **Wi-Fi RTT (FTM)** | ~1–2 m | 10s of m | Round-trip time | Wi-Fi APs | Reuses existing infrastructure |
| **Wi-Fi/BLE fingerprinting** | 2–5 m | Building | Signal maps | Existing | Needs survey and maintenance |
| **GNSS** | ~1–3 m (RTK: cm) | Global | Satellite ToF | None (outdoor) | Fails indoors and in canyons |
| **LiDAR/visual SLAM** | cm | Sensor range | Geometry | None | Dense maps, fails in featureless or changing scenes |
| **Ultrasonic** | cm | few m | Acoustic ToF | Beacons | Line of sight, sensitive to temperature and noise |
| **Optical motion capture** | sub-mm to mm | Room scale | Camera tracking | Many cameras | Lab-grade, expensive |

UWB's niche is infrastructure-based or peer-to-peer ranging with centimeter-class precision, reliable behavior through multipath, and low tag power, complementing SLAM and GNSS rather than replacing them.

### Common Pitfalls

- **Using SS-TWR with long reply times** and no clock correction, which produces tens of centimeters to meters of bias.
- **Skipping antenna delay calibration**, leaving a constant offset of tens of centimeters per device.
- **Assuming line of sight.** A human body or metal object between devices adds positive range bias and can shift readings by decimeters or more.
- **Poor anchor geometry.** Coplanar anchors give poor vertical accuracy. Anchors outside the area of interest or in a line give high DOP.
- **Averaging outliers.** A single NLOS range can corrupt a least-squares solution. Gate or robustly weight measurements.
- **Treating UWB as safety-rated.** Reported position can be wrong without any indication. Keep safety functions on certified systems.
- **Overloading the channel.** Too many tags or too high an update rate without scheduling causes collisions and dropped ranges.
- **Ignoring regional regulation.** Allowed channels, power, and mitigation requirements vary by country.
- **Reading datasheet accuracy as system accuracy.** Quoted precision is usually a best case. Validate on the actual platform in the actual environment.
- **Neglecting STS key management.** A secure PHY with weak key provisioning or a predictable session setup defeats the purpose.

**Conclusion**

UWB ranging turns nanosecond-scale timing of wide-bandwidth pulses into centimeter-class distance measurements that stay accurate through multipath, which signal-strength methods cannot achieve. Double-sided two-way ranging removes clock synchronization requirements, TDoA scales to many tags, and PDoA adds direction. IEEE 802.15.4z added the STS to protect ranging against distance-reduction attacks. For robotics and automation, UWB is most valuable as an absolute, drift-free position and proximity sensor fused with odometry and inertial data, with anchor geometry, calibration, and NLOS handling determining real-world performance. It should not replace safety-rated sensing or be used as a general-purpose data link.

**Related Topics**

- IEEE 802.15.4z HRP and LRP PHY details and 802.15.4ab developments
- FiRa Consortium MAC, UCI (UWB Command Interface), and ranging session configuration
- Car Connectivity Consortium Digital Key and UWB secure access
- UWB channel impulse response analysis and NLOS classification with machine learning
- Cramér-Rao bounds and estimation theory for time-of-arrival
- TDoA anchor synchronization and clock modeling
- Factor-graph and EKF fusion of UWB with visual-inertial odometry
- Multi-robot relative localization with inter-robot UWB ranging
- Bluetooth Channel Sounding and Wi-Fi RTT as complementary ranging technologies
- Distance-bounding protocols and physical-layer security of ranging
- UWB antenna design and calibration procedures
- Regional UWB regulations and coexistence analysis
- Radar-style UWB sensing (presence and vital sign detection)