## Position Sensors: Potentiometers, LVDTs, Hall Sensors


### Overview

Potentiometers, Linear Variable Differential Transformers (LVDTs), and Hall-effect sensors represent three distinct physical principles for measuring linear or rotary position, each with a different balance of accuracy, contact wear, environmental robustness, and signal conditioning complexity. Unlike encoders and resolvers, which are typically dedicated to rotary shaft feedback in motion control systems, these three sensor types are widely used across both rotary and linear position-sensing applications, from simple potentiometric knobs to precision industrial displacement measurement.

### Potentiometers

**Operating Principle**

A potentiometer is a resistive position sensor consisting of a resistive element (track) and a movable wiper (contact) that slides or rotates along the track, tapping off a voltage proportional to the wiper's position along the resistive element:

$$V_{out} = V_{supply}\cdot\frac{x}{x_{total}}$$

Where $x$ is the wiper's position along the track and $x_{total}$ is the total track length (or angular range, for rotary potentiometers).

**Construction Types**

- **Rotary Potentiometers**: The wiper rotates along a circular or arc-shaped resistive track; used for both simple manual control knobs and precision rotary position feedback (precision "servo potentiometers" with wire-wound or conductive-plastic tracks for higher accuracy and longer life than consumer-grade units).
- **Linear (Slide) Potentiometers**: The wiper translates linearly along a straight resistive track, used for direct linear displacement measurement.
- **String Potentiometers (Draw-Wire Sensors)**: Convert linear displacement over an extended range into rotary potentiometer motion via a spring-loaded spool and cable, allowing a compact rotary potentiometer to measure linear displacement over a much longer range than a direct linear potentiometer could practically achieve.

**Advantages and Limitations**

- Simple, low-cost, and providing a straightforward analog voltage output requiring no specialized excitation or demodulation circuitry.
- Subject to mechanical wear at the wiper-track contact interface, limiting long-term reliability and introducing contact resistance variation (electrical noise) as the track wears — a fundamental durability disadvantage compared to non-contact sensing technologies.
- Resolution is theoretically continuous (analog) but practically limited by the granularity of the resistive track material and by noise in the measurement electronics; wire-wound potentiometers exhibit a stepped resolution limit corresponding to the wire turn spacing, while conductive-plastic tracks provide smoother, more continuous output at generally higher cost.

### Linear Variable Differential Transformers (LVDTs)

**Operating Principle**

An LVDT is a non-contact, transformer-based linear position sensor consisting of a primary excitation coil and two secondary coils wound around a hollow cylindrical form, with a movable ferromagnetic core sliding through the coil assembly without touching the coils. The primary coil is excited with an AC signal; as the core moves, it changes the magnetic coupling between the primary and each secondary coil, inducing secondary voltages that vary with core position.

**Differential Measurement**

The two secondary coils are wound in series opposition, so their output voltages are subtracted:

$$V_{out} = V_{sec1} - V_{sec2}$$

At the LVDT's electrical center (null position), the core is symmetrically coupled to both secondaries, producing equal and opposing secondary voltages that cancel to zero output. As the core moves away from center in either direction, one secondary voltage increases while the other decreases, producing a differential output whose magnitude is proportional to core displacement and whose phase (relative to the primary excitation) indicates the direction of displacement from center.

**Signal Conditioning**

Because the LVDT's raw output is an AC signal requiring both amplitude and phase interpretation, dedicated signal conditioning electronics are required to demodulate the output into a usable DC voltage proportional to displacement (magnitude) with correct sign (direction). Many modern LVDTs are available as "DC-LVDTs," which integrate the excitation oscillator and demodulation electronics directly within the sensor housing, providing a simple DC voltage output directly usable by standard measurement or control electronics without external signal conditioning.

**Advantages**

- **Non-Contact, Frictionless Operation**: The core does not touch the coil assembly, eliminating wear entirely and giving LVDTs an essentially unlimited mechanical life and excellent long-term repeatability.
- **High Accuracy and Resolution**: LVDTs offer excellent linearity and resolution, limited primarily by the quality of the signal conditioning electronics rather than by any mechanical wear or contact-related noise mechanism.
- **Environmental Robustness**: The sealed coil/core construction tolerates contamination, moisture, and (with appropriate housing materials) high-pressure or high-temperature environments better than many contact-based or optical sensing technologies.
- **Infinite Resolution (within noise floor)**: As a continuous analog transducer, LVDT output resolution is limited only by the noise floor of the excitation and signal conditioning electronics, not by any discrete step size.

**Limitations**

- Generally limited to relatively short measurement ranges (typically from a few millimeters up to a few hundred millimeters, depending on the specific model) compared to some other linear position technologies.
- Requires AC excitation and demodulation circuitry (unless a DC-LVDT with integrated electronics is used), adding some cost and complexity relative to a simple potentiometer.
- Larger physical size relative to some competing non-contact linear position technologies for a given measurement range.

### Hall-Effect Position Sensors

**Operating Principle**

A Hall-effect sensor detects magnetic field strength using the Hall effect: when current flows through a thin conductive/semiconductor element in the presence of a perpendicular magnetic field, a transverse voltage (the Hall voltage) is generated proportional to the field strength. By positioning a Hall element relative to a moving permanent magnet, the sensor's output voltage varies as a function of the magnet's (and therefore the moving object's) position.

**Linear (Analog) Hall-Effect Position Sensors**

- Use a Hall element positioned to experience a magnetic field strength that varies smoothly and (ideally) linearly with the position of an attached moving magnet, producing a continuous analog output voltage proportional to displacement over a defined measurement range.
- Common configurations include a magnet moving linearly past a fixed Hall sensor (linear displacement) or a magnet rotating past a fixed Hall sensor (rotary angle, often over a limited angular range such as 0–90° or 0–180° for a simple two-pole magnet arrangement, though specialized multi-pole or ratiometric sensor arrangements can extend usable angular range).

**Digital (Switching) Hall-Effect Sensors**

- Provide a simple binary (on/off) output when the sensed magnetic field exceeds (or falls below) a threshold, used for discrete position detection (limit switches, proximity detection) rather than continuous position measurement.

**Advantages**

- **True Non-Contact Sensing**: No mechanical contact whatsoever is required between the sensing element and the moving magnet, eliminating wear entirely, similar in this respect to the LVDT but achieved through a different physical principle.
- **Compact Size and Low Cost**: Hall-effect sensor ICs are typically very small and inexpensive compared to LVDTs, making them attractive for space-constrained or cost-sensitive applications such as automotive throttle position sensing, small actuator feedback, and consumer product position detection.
- **Solid-State Simplicity**: Requiring no coils, AC excitation, or demodulation circuitry, Hall-effect sensors are generally simpler to integrate into a system than LVDTs, often requiring only a simple DC supply and direct analog or digital output reading.
- **Good High-Temperature and Environmental Tolerance**: Solid-state construction provides good tolerance to contamination, vibration, and (within the semiconductor's rated range) elevated temperature.

**Limitations**

- **Generally Lower Accuracy Than LVDTs**: Linear Hall-effect position sensors typically offer lower absolute accuracy and greater temperature-related drift than a comparable LVDT, due to inherent nonlinearity in the magnet/sensor field geometry and semiconductor temperature sensitivity, though careful magnetic circuit design and signal linearization (often implemented digitally within modern integrated Hall sensor ICs) can substantially improve practical performance.
- **Magnetic Interference Sensitivity**: Being fundamentally a magnetic field sensor, a Hall-effect position sensor can be affected by external magnetic fields or nearby ferromagnetic materials that distort the intended sensing magnet's field, requiring careful mechanical and magnetic design consideration during system integration.
- **Limited Measurement Range for Linear Types**: The usable linear or angular range over which a simple Hall sensor/magnet pair maintains good linearity is generally more limited than an LVDT's usable stroke, though multi-element or specially shaped magnet arrangements can extend this range for specific product designs.

### Comparative Selection Summary

| Characteristic | Potentiometer | LVDT | Hall-Effect |
| --- | --- | --- | --- |
| Contact wear | Yes (wiper-track) | None | None |
| Signal conditioning | Simple (direct voltage divider) | AC excitation/demodulation (unless DC-LVDT) | Simple (DC, some linearization) |
| Typical accuracy | Moderate | High | Moderate |
| Typical cost | Low | Higher | Low |
| Environmental robustness | Moderate (contact wear risk) | High | Good (magnetic interference risk) |
| Typical range | Wide (with string pot option) | Short to moderate | Short to moderate |

[Inference] This comparison reflects general, commonly cited characteristics across these three sensor families; specific product lines within each category can vary significantly in accuracy, range, and robustness, so a particular application's sensor selection should be verified against the actual manufacturer specifications for the candidate products under consideration rather than this general summary alone.

### Example

An industrial hydraulic cylinder position feedback application requires high accuracy, long service life without maintenance, and tolerance to the harsh, contaminated environment typical of hydraulic machinery. An LVDT is selected over a potentiometer specifically because the cylinder will undergo continuous high-cycle-rate operation over its service life, and the LVDT's non-contact core motion eliminates the wear-related accuracy degradation and eventual failure that a potentiometer's sliding wiper contact would experience under the same duty cycle, while also providing better tolerance to the hydraulic fluid contamination present in the cylinder's operating environment than an unsealed potentiometer track.

### Position Sensor Selection Logic

```mermaid
flowchart TD
    A[Position Sensing Requirement] --> B{Non-Contact Operation Required?}
    B -->|No, cost priority| C[Potentiometer]
    B -->|Yes| D{Accuracy Priority}
    D -->|High Accuracy, Moderate Range| E[LVDT]
    D -->|Compact/Low Cost, Moderate Accuracy| F[Hall-Effect Sensor]
    E --> G{Signal Type Needed}
    G -->|Raw AC Output| H[Standard LVDT + External Conditioning]
    G -->|Direct DC Output| I[DC-LVDT with Integrated Electronics]
    F --> J{Output Type Needed}
    J -->|Continuous Position| K[Linear Analog Hall Sensor]
    J -->|Threshold Detection Only| L[Digital Switching Hall Sensor]
```

### Key Points

- Potentiometers provide simple, low-cost analog position feedback via a resistive wiper contact, but are limited by mechanical wear and contact-related noise over their service life.
- LVDTs offer high-accuracy, non-contact linear position measurement through differential transformer coupling, with essentially unlimited mechanical life, at the cost of requiring AC excitation/demodulation and generally shorter measurement ranges.
- Hall-effect position sensors provide compact, low-cost, non-contact sensing based on magnetic field strength, favored for space- and cost-constrained applications, but are generally less accurate than LVDTs and sensitive to external magnetic interference.
- String (draw-wire) potentiometers extend potentiometric sensing to long linear ranges by converting linear motion to rotary motion via a spring-loaded cable spool.
- Sensor selection depends on the specific balance required between accuracy, wear/service-life requirements, environmental robustness, measurement range, and cost/integration simplicity for the given application.

**Related Topics**

- Incremental and absolute encoder technologies as digital position sensing alternatives
- Resolver-based rotary position sensing and comparison to Hall-effect angle sensors
- Signal conditioning and demodulation circuit design for AC-excited transducers
- Automotive throttle and pedal position sensing applications
- Hydraulic and pneumatic cylinder position feedback integration
- Magnetic circuit design considerations for Hall-effect sensor accuracy