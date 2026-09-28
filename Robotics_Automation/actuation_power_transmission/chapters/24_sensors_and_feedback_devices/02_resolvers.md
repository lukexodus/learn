## Resolvers

### Definition and Role

A resolver is an electromechanical rotary position sensor that outputs absolute angular position within a single revolution as a pair of analog voltage signals proportional to the sine and cosine of the shaft angle, rather than as a digital pulse train or coded output. Resolvers operate on the same fundamental electromagnetic induction principle as a rotary transformer, providing rugged, high-reliability angular feedback widely used in demanding environments where the contamination sensitivity of optical encoders or the electronics complexity of digital absolute encoders is undesirable.

### Operating Principle

**Basic Construction**

A resolver consists of:

- **Rotor Winding**: Mounted on the rotating shaft, excited with an AC reference signal (commonly in the range of a few kHz, such as 5–10 kHz) via a rotating transformer coupling (brushless resolvers) or, in older designs, via slip rings and brushes.
- **Two Stator Windings**: Fixed windings mechanically offset by 90° from each other around the stator.

**Electromagnetic Coupling**

As the rotor winding is excited with the AC reference signal and rotates, the magnetic coupling between the rotor winding and each of the two stator windings varies sinusoidally with shaft angle. This produces two stator output voltages:

$$V_{sin} = V_{ref}\sin(\theta)\sin(\omega t) \qquad V_{cos} = V_{ref}\cos(\theta)\sin(\omega t)$$

Where $\theta$ is the mechanical shaft angle and $\omega$ is the angular frequency of the AC excitation carrier signal. The shaft angle $\theta$ is embedded as the amplitude modulation envelope of each output signal, distinct from the carrier frequency itself.

**Brushless Resolver Construction**

Modern resolvers are almost universally brushless, using a rotary transformer to couple the AC excitation signal onto the rotor winding without physical electrical contact, eliminating the wear, contact resistance variation, and contamination sensitivity associated with slip rings and brushes — a key contributor to the resolver's reputation for exceptional mechanical robustness and long service life.

### Signal Demodulation and Angle Extraction

**Ratiometric Angle Calculation**

The shaft angle is recovered from the two modulated output signals by demodulating each to extract its envelope amplitude (effectively $\sin\theta$ and $\cos\theta$), then computing:

$$\theta = \arctan\left(\frac{V_{sin}}{V_{cos}}\right)$$

Because this calculation is a ratio of the two signals, the absolute angle result is inherently insensitive to variations in excitation amplitude, temperature-related gain drift, and cable impedance effects that would otherwise affect a single-ended analog sensor — a key accuracy advantage of the sine-cosine resolver approach.

**Resolver-to-Digital Converter (RDC)**

Because a resolver's native output is an analog signal pair rather than a digital value, a dedicated resolver-to-digital converter (RDC) integrated circuit or function block is required to demodulate the signals and compute the digital angle output for use by a motion controller. RDCs commonly employ a Type II tracking-loop architecture, which continuously tracks the shaft angle using an internal feedback loop, providing not only angle output but often velocity output as a natural byproduct of the tracking-loop's internal rate-of-change signal, and offering good dynamic tracking performance even during rapid angular acceleration.

### Comparison to Digital Encoders

**Advantages of Resolvers**

- **Extreme Ruggedness**: Brushless resolvers have no optical components, no semiconductor sensing elements directly exposed to the environment in most designs, and tolerate high shock, vibration, contamination (dust, oil, moisture), and wide temperature ranges substantially better than optical encoders.
- **High-Temperature Capability**: Resolvers are commonly rated for continuous operation at temperatures that would damage or degrade optical encoder components, making them well suited to motor-integrated mounting in high-ambient-temperature environments such as electric vehicle traction motors and aerospace actuators.
- **Absolute Position Without Battery Backup**: A single-turn resolver provides genuine absolute angular position at all times without requiring a battery-backed memory or mechanical gear train, since the sine/cosine relationship inherently encodes absolute angle within one revolution directly from the analog signal ratio.
- **Long Service Life**: The absence of brushes/slip rings in brushless designs and the fundamentally simple, robust winding construction contribute to a long operational lifetime with minimal maintenance.

**Disadvantages of Resolvers**

- **Lower Native Resolution**: The achievable angular resolution of a resolver is fundamentally limited by the RDC's tracking-loop bit resolution (commonly 10–16 bits per revolution in practical implementations) and by the analog signal quality, generally offering lower maximum resolution than a high-line-count digital optical encoder.
- **Additional Signal Processing Required**: The need for a dedicated RDC adds cost, board space, and design complexity compared to a digital encoder's more directly usable output, particularly in simple, low-axis-count systems.
- **AC Excitation Circuitry**: Requires a dedicated excitation signal generator circuit and careful cable/connector design to preserve signal integrity of the sine/cosine outputs, especially over longer cable runs where capacitive and inductive cable effects can introduce phase or amplitude errors if not properly compensated.
- **Multi-Turn Position Requires External Tracking**: Like a single-turn absolute encoder, a resolver alone provides only single-revolution absolute angle; tracking position across multiple revolutions requires an external counter (which, unlike some multi-turn absolute encoders, generally does retain the count only as long as the counting electronics remain powered or are otherwise backed up).

### Typical Applications

- **Electric Vehicle and Hybrid Traction Motors**: Resolvers are extensively used for rotor position feedback in automotive traction motor control (critical for field-oriented control commutation), favored specifically for their tolerance to the high temperatures, vibration, and electromagnetic interference present in the motor compartment environment.
- **Aerospace Actuators**: Flight control surface actuators and other aerospace motion systems favor resolvers for their proven reliability under extreme temperature, vibration, and shock conditions encountered in flight environments.
- **Industrial Servo Motors**: Many industrial servo motor product lines offer a resolver-based feedback option specifically for applications in harsh manufacturing environments (welding, casting, heavy machining) where contamination would compromise an optical encoder.
- **Military and Defense Systems**: Weapon system pointing/tracking mechanisms and other defense motion control applications commonly specify resolvers for their ruggedness and long-term reliability under demanding field conditions.

### Example

An electric vehicle traction motor uses a brushless resolver mounted directly on the motor shaft to provide rotor position feedback for field-oriented control commutation. The resolver's rotor winding is excited at 10 kHz via rotary transformer coupling, and its sine/cosine stator outputs are processed by a Type II tracking-loop resolver-to-digital converter providing a 14-bit angle output and a derived velocity signal to the motor controller. This configuration is specifically selected over a digital optical encoder because the motor compartment routinely experiences temperatures and vibration levels that would be problematic for an optical sensing element, while the resolver's inherently absolute single-turn output eliminates any need for a homing sequence at vehicle power-up.

### Resolver Signal Processing Chain

```mermaid
flowchart TD
    A[AC Excitation Signal] --> B[Rotor Winding via Rotary Transformer]
    B --> C[Electromagnetic Coupling Varies with Shaft Angle]
    C --> D[Stator Sine Winding Output]
    C --> E[Stator Cosine Winding Output]
    D --> F[Resolver-to-Digital Converter]
    E --> F
    F --> G[Demodulation and Envelope Extraction]
    G --> H[Type II Tracking Loop: Angle and Velocity Output]
    H --> I[Digital Angle Value to Motion Controller]
```

### Key Points

- Resolvers output absolute angular position as sine/cosine analog voltage pairs generated through electromagnetic induction between a rotor winding and two 90°-offset stator windings.
- The ratiometric arctangent calculation of sine/cosine outputs makes resolver angle measurement inherently insensitive to excitation amplitude and temperature drift.
- Brushless construction (rotary transformer coupling rather than slip rings) gives resolvers exceptional ruggedness, contamination tolerance, and high-temperature capability compared to optical encoders.
- A dedicated resolver-to-digital converter (typically a Type II tracking loop) is required to demodulate the analog signals into a usable digital angle and velocity output.
- Resolvers are favored in harsh-environment applications (EV traction motors, aerospace actuators, industrial servos in contaminated environments) where robustness outweighs the lower native angular resolution compared to high-line-count digital encoders.

**Related Topics**

- Resolver-to-digital converter (RDC) architecture and tracking-loop design
- Incremental and absolute encoder technologies (comparison and selection)
- Field-oriented control and motor commutation feedback requirements
- Sensorless motor control as an alternative to physical position feedback
- Environmental sealing and ruggedization of motion feedback devices
- Synchro and induction-based position sensing (related electromagnetic sensor families)