## LiDAR Operating Principles: Pulsed, Phase-Shift, and FMCW


### Overview

LiDAR (Light Detection and Ranging) determines distance to surrounding objects by emitting laser light and analyzing the returned reflection, then typically scanning or otherwise sampling this measurement across many angular directions to build a point cloud representing the surrounding scene geometry. This item covers the three principal ranging techniques used to extract distance from the emitted/received laser signal—pulsed time-of-flight, phase-shift (continuous-wave) time-of-flight, and frequency-modulated continuous-wave (FMCW)—extending the direct and indirect time-of-flight principles previously introduced for compact proximity sensors to the longer-range, scanning-based LiDAR context.

### Pulsed Time-of-Flight LiDAR

The most widely deployed LiDAR ranging technique: a short laser pulse is emitted, and the elapsed time until the reflected pulse returns to the receiver is directly measured, following the same fundamental time-of-flight principle as direct ToF proximity sensing.

$$d = \frac{c \cdot t}{2}$$

Where $d$ is distance, $c$ is the speed of light, and $t$ is the measured round-trip pulse travel time.

**Key Points**

- High-speed timing electronics (commonly time-to-digital converters paired with avalanche photodiode or single-photon avalanche diode receivers, directly analogous to the direct ToF architecture covered for compact proximity sensors) measure the pulse round-trip delay with sufficient precision to resolve distance to within centimeters or better at typical LiDAR operating ranges.
- Pulsed ToF LiDAR generally achieves excellent long-range performance (hundreds of meters in automotive and outdoor robotics applications) since pulse energy can be concentrated into a very brief, high-peak-power emission that maximizes detectable return signal strength even after significant round-trip attenuation, without requiring the sustained continuous emission power that phase-shift methods depend on.
- Because each range measurement corresponds to a single discrete pulse-echo cycle, pulsed ToF LiDAR has no inherent range-ambiguity limitation of the kind affecting phase-based methods, since the absolute pulse travel time is measured directly rather than inferred from a periodic phase relationship.

### Phase-Shift (Continuous-Wave) LiDAR

Rather than emitting discrete pulses, the laser is continuously modulated in amplitude at a known frequency, and distance is derived from the phase shift between the emitted and received modulated waveform—directly analogous to the indirect (phase-based) time-of-flight principle covered for compact proximity/depth sensors, applied here to scanning LiDAR.

$$d = \frac{c \cdot \Delta\phi}{4\pi f_{mod}}$$

Where $\Delta\phi$ is the measured phase shift, $f_{mod}$ is the modulation frequency, and $c$ is the speed of light.

**Key Points**

- As with indirect time-of-flight proximity sensing, phase-shift LiDAR has an inherent maximum unambiguous range determined by the modulation frequency, beyond which returned phase measurements alias to a shorter apparent distance—a limitation generally requiring either multi-frequency modulation schemes or careful range-gating to avoid ambiguous results in longer-range applications.
- Phase-shift methods can generally achieve very fine distance resolution (since phase can be measured with high precision) but typically over a comparatively shorter unambiguous range than pulsed ToF, making this approach often favored for shorter-range, high-precision scanning applications rather than long-range outdoor LiDAR.

### Frequency-Modulated Continuous-Wave (FMCW) LiDAR

FMCW LiDAR continuously sweeps ("chirps") the laser's optical frequency over time and mixes the returned reflected signal with a reference copy of the currently transmitted signal, producing a beat frequency proportional to the target's distance—and, distinctively, also capable of directly measuring target velocity via the Doppler shift superimposed on the beat signal.

$$d \propto f_{beat}, \quad v \propto f_{Doppler}$$

Where $f_{beat}$ is the frequency difference between the transmitted chirp and the received, time-delayed reflection (proportional to round-trip distance), and $f_{Doppler}$ is the additional frequency shift caused by relative motion between the sensor and target (proportional to radial velocity), extracted simultaneously from the same received signal via coherent detection.

`(svg_diagram)` — FMCW LiDAR chirp and beat-frequency principle:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 380 220">
<title>FMCW LiDAR Chirp and Beat Frequency (svg_diagram)</title>
<line x1="40" y1="180" x2="360" y2="180" stroke="#333" stroke-width="1" />
<line x1="40" y1="180" x2="40" y2="20" stroke="#333" stroke-width="1" />
<text x="150" y="200" font-size="10" fill="#333">Time</text>
<text x="10" y="100" font-size="10" fill="#333" transform="rotate(-90 10 100)">Frequency</text>
<path d="M 50 150 L 200 60" stroke="#4a7ba6" stroke-width="2" fill="none" />
<text x="60" y="55" font-size="9" fill="#4a7ba6">Transmitted chirp</text>
<path d="M 90 150 L 240 60" stroke="#b5651d" stroke-width="2" fill="none" stroke-dasharray="4,2" />
<text x="240" y="90" font-size="9" fill="#b5651d">Received (delayed) chirp</text>
<line x1="90" y1="145" x2="50" y2="145" stroke="#000" stroke-width="1" marker-end="url(#arrowfm)" />
<text x="40" y="165" font-size="8" fill="#333">Time delay → range</text>
</svg>

**Key Points**

- FMCW's simultaneous, direct measurement of both range and instantaneous radial velocity (via Doppler shift) at each measurement point, without requiring comparison across successive scans or frames to estimate velocity, is its most distinctive capability relative to pulsed or phase-shift ToF LiDAR, which measure range only and require frame-to-frame comparison to infer object motion.
- Coherent detection (mixing the received optical signal with a local reference copy of the transmitted signal, rather than simply measuring received optical intensity as in pulsed and standard phase-shift methods) gives FMCW LiDAR strong inherent immunity to interference from other light sources, including sunlight and other LiDAR units operating nearby, since only light coherent with the specific reference chirp produces a valid beat-frequency signal.
- [Inference] FMCW LiDAR is generally considered to offer superior interference immunity and unique direct-velocity-measurement capability compared to pulsed and phase-shift approaches, though it typically requires more complex and precise optical and signal-processing hardware (coherent laser sources, precise chirp generation, and beat-frequency signal processing), which has historically made it a higher-cost option relative to established pulsed ToF LiDAR designs.

```mermaid
flowchart TD
    A[LiDAR Ranging Principle Selection] --> B{Direct velocity measurement needed?}
    B -->|Yes| C[FMCW: Range and Doppler Velocity]
    B -->|No, range only| D{Long range priority or fine resolution priority?}
    D -->|Long range| E[Pulsed Time-of-Flight]
    D -->|Fine resolution, shorter range| F[Phase-Shift Continuous-Wave]
```

### Scanning Mechanisms and Point Cloud Generation

**Key Points**

- Regardless of the specific ranging principle used, a full LiDAR scene scan requires directing the laser beam across many angular directions—via mechanical rotation (spinning mirror or rotating full sensor assembly), MEMS-based beam steering mirrors, or solid-state approaches (optical phased arrays or flash illumination of the full field of view combined with a receiver array)—to build up a complete point cloud representing the surrounding 3D scene geometry from the individual range (and, for FMCW, velocity) measurements at each scanned direction.
- Mechanical scanning LiDAR (rotating assemblies) has historically dominated automotive and outdoor mobile robotics applications given its mature, well-characterized performance, though solid-state scanning approaches are of increasing interest for reduced mechanical complexity, size, and potential cost/reliability advantages in robotic integration.
- Point cloud density (angular resolution in both horizontal and vertical scan directions) and scan rate (how quickly a full scene scan completes) directly trade off against each other for a given underlying ranging measurement rate, an important system-level specification distinct from the underlying ranging principle itself.

### Comparison Across Ranging Principles

**Key Points**

- Compared to phase-shift continuous-wave methods, pulsed ToF LiDAR generally achieves superior long-range performance and avoids inherent range-ambiguity limitations, at the cost of typically requiring more demanding high-speed timing electronics to achieve comparable fine-range resolution.
- Compared to pulsed ToF, FMCW LiDAR provides direct velocity measurement and strong interference immunity as unique distinguishing capabilities, at generally higher hardware complexity and historically higher cost, though [Unverified] the specific cost and performance gap relative to mature pulsed ToF systems continues to narrow as FMCW LiDAR technology and manufacturing scale develop.
- All three ranging principles share the common underlying scanning and point-cloud-generation system architecture, meaning the choice among them primarily affects the underlying per-point ranging measurement characteristics (range, resolution, ambiguity limits, interference immunity, velocity capability) rather than the broader system-level scanning and data-output architecture.

### Application Context in Robotics & Automation

**Example**

An autonomous outdoor mobile robot uses a pulsed ToF LiDAR as its primary long-range obstacle detection and mapping sensor, benefiting from the technology's mature, well-established performance at the extended detection ranges needed for safe navigation at typical outdoor travel speeds. A separate autonomous vehicle research platform uses an FMCW LiDAR specifically to obtain instantaneous per-point velocity information alongside range, allowing its perception system to directly distinguish moving traffic participants from static background objects within a single scan without requiring frame-to-frame tracking, while also benefiting from FMCW's strong immunity to interference from other nearby LiDAR-equipped vehicles operating in the same environment.

**Key Points**

- Standard applications: outdoor mobile robot and autonomous vehicle navigation and obstacle mapping (predominantly pulsed ToF historically, with growing FMCW adoption where direct velocity measurement or multi-sensor interference immunity are specifically valuable), industrial facility 3D mapping and surveying, and short-range high-precision scanning applications (favoring phase-shift methods where their range-ambiguity limitation is not a practical constraint).
- [Inference] Selection among the three ranging principles for a given robotics or automation LiDAR application is generally driven by the relative priority of maximum range, fine resolution, interference immunity in multi-sensor or multi-vehicle environments, and whether direct per-point velocity measurement provides meaningful value for the specific perception task, since each principle offers a distinct combination of these characteristics rather than one principle dominating across all criteria.

**Related Topics**

- Time-of-Flight Proximity Sensors
- Stereo Vision Systems
- Structured Light Depth Sensing
- Mobile Robot Obstacle Avoidance Architectures
- Simultaneous Localization and Mapping (SLAM) for Mobile Robots
- Sensor Fusion for Multi-Modal Distance Perception