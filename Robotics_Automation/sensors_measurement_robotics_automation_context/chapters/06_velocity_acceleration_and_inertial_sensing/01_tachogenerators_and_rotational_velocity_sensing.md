## Tachogenerators and Rotational Velocity Sensing


### Definition and Conceptual Basis

A tachogenerator is a small electromagnetic generator, mechanically coupled to a rotating shaft, that produces an electrical output directly proportional to rotational velocity. Unlike encoder-based velocity sensing (introduced under Incremental Rotary Encoders), which derives velocity indirectly by differentiating position (counting pulses over time or measuring inter-pulse periods), a tachogenerator produces a signal that is *inherently* and *directly* a velocity measurement — a fundamentally different sensing philosophy that avoids the differentiation step (and its associated noise-amplification concerns, discussed under Resolvers and Synchro Systems) entirely.

### DC Tachogenerator Operating Principle

**Key Points**

- A DC tachogenerator is constructed essentially as a small permanent-magnet DC generator (the reverse of a DC motor): a rotor winding (armature) rotates within a fixed permanent-magnet field, and the electromotive force (EMF) induced in the armature winding is directly proportional to rotational speed, per Faraday's law of electromagnetic induction.
- The output relationship is a simple linear proportionality:

$$V_{out} = k_e \cdot \omega$$

where $k_e$ is the tachogenerator's voltage constant (specified in V per rad/s, or more commonly V per 1000 RPM on commercial datasheets) and $\omega$ is the shaft's angular velocity.

- The output polarity directly indicates direction of rotation (positive EMF for one rotational direction, negative for the other), providing direction information inherently, without requiring the quadrature-channel decoding scheme necessary for direction sensing in incremental encoders.
- Because the output is a continuous analog DC voltage proportional to speed, no digital counting, timing, or differentiation electronics are required to obtain a velocity measurement — the tachogenerator's output can be read directly by a simple ADC or even used directly as an analog feedback signal in an analog control loop, without any digital processing at all.

### AC Tachogenerator Variants

**Key Points**

- **AC (induction) tachogenerators** use an AC excitation winding and a rotating conductive drag-cup or squirrel-cage rotor; rotation induces an output voltage in a second stationary winding whose amplitude is proportional to rotational speed (though, unlike the DC tachogenerator, the output does not directly indicate direction via polarity alone — direction determination from an AC tachogenerator requires phase-sensitive detection, similar in principle to the phase-sensitive demodulation approach used with LVDTs and resolvers).
- **Brushless AC tachogenerators** avoid the brush/commutator wear inherent to a DC tachogenerator's mechanical commutation, offering improved long-term reliability and reduced electrical noise generation (brush/commutator contact is itself a noise source, related to the contact-based noise mechanisms discussed under Potentiometric Position Sensors), at the cost of requiring AC excitation and demodulation circuitry analogous to that used for LVDTs (per Linear and Rotary Variable Differential Transformers).

### Tachogenerator Signal Path Comparison Diagram

```mermaid
flowchart TD
    subgraph DC["DC Tachogenerator Path"]
        A1[Rotating Shaft] --> B1[DC Tachogenerator<br/>Armature + Commutator]
        B1 --> C1[Analog Voltage<br/>∝ speed, polarity = direction]
        C1 --> D1[Direct ADC read<br/>or analog control loop]
    end
    subgraph Encoder["Encoder-Derived Velocity Path"]
        A2[Rotating Shaft] --> B2[Incremental Encoder]
        B2 --> C2[Pulse Train A/B]
        C2 --> D2[Quadrature Decode<br/>+ Time/Period Measurement]
        D2 --> E2[Computed Velocity<br/>digital differentiation]
    end
```

### Comparison: Direct Tachogenerator Sensing vs. Encoder-Derived Velocity

**Key Points**

- **Signal-to-noise characteristics at low speed:** an encoder-derived velocity measurement using the pulse-counting method (counting pulses per fixed time window) suffers degraded resolution at low rotational speeds, since few pulses occur per sample window — a limitation discussed under Incremental Rotary Encoders; a tachogenerator's directly-proportional analog output does not suffer this specific low-speed resolution degradation, since its output amplitude scales continuously and smoothly with speed regardless of how slow the rotation is (down to the practical noise floor of the tachogenerator and its readout electronics).
- **Bandwidth and dynamic response:** a DC tachogenerator's response is limited primarily by its own electromechanical time constant (armature inductance/resistance and any mechanical rotor inertia effects), typically providing very fast, essentially instantaneous velocity response suitable for high-bandwidth analog velocity control loops, historically making tachogenerators the standard velocity feedback sensor for analog servo control systems before digital position/velocity processing became standard practice.
- **Additional processing requirement:** encoder-derived velocity requires active digital signal processing (counting, timing, and often filtering/smoothing) to produce a usable velocity signal, whereas a tachogenerator's output is usable with minimal conditioning (typically just a simple analog buffer/scaling stage), a notable advantage in simple analog control systems or as a redundant/backup velocity signal in systems that also employ a primary encoder for position.
- **No inherent position information:** unlike an encoder, which provides both position (via count accumulation) and, derivably, velocity, a tachogenerator provides velocity information only — it cannot itself be used to derive absolute or relative angular position, since its output is zero at any constant rotor angle regardless of what that angle is (a stationary shaft produces zero output regardless of its actual angular position). This is why tachogenerators are typically deployed alongside a separate position sensor (encoder, resolver, or potentiometer) in systems requiring both position and velocity feedback, rather than as a sole feedback sensor.

**Comparison Table**

| Characteristic | DC Tachogenerator | Encoder-Derived Velocity |
| --- | --- | --- |
| Native output type | Direct analog voltage ∝ speed | Digital pulse train (velocity requires computation) |
| Low-speed resolution | Continuous, no inherent degradation | Degrades with simple pulse-counting method |
| Position information | None (velocity only) | Available directly (via count accumulation) |
| Processing required | Minimal (analog scaling) | Digital counting/timing + differentiation |
| Wear (DC brush type) | Yes (commutator/brush contact) | None (typically optical/magnetic, contactless) |
| Direction indication | Direct (output polarity) | Requires quadrature decoding |

### Example: Analog Velocity Feedback in a Legacy Servo Drive

A legacy DC servo motor drive uses a directly-coupled DC tachogenerator (rated 7 V per 1000 RPM) as the velocity feedback element in an analog PID velocity control loop. At a measured tachogenerator output of 4.2 V:

$$\omega_{RPM} = \frac{V_{out}}{k_e} = \frac{4.2\,\text{V}}{7\,\text{V}/1000\,\text{RPM}} = 600\,\text{RPM}$$

This voltage feeds directly into an analog error-summing amplifier alongside the commanded velocity reference voltage, forming a closed analog velocity control loop entirely without digital sampling, ADC conversion, or software processing — illustrating the historical role of tachogenerators in enabling closed-loop velocity control in purely analog servo systems that predate widespread digital motion control.

### Modern Relevance and Design Considerations

**Key Points**

- **Decline in new-design use:** in modern digital motion control systems, encoder-derived (or resolver-derived, via the RDC tracking loop's velocity output discussed under Resolvers and Synchro Systems) velocity signals have largely displaced dedicated tachogenerators in new equipment designs, since a single position sensor (encoder or resolver) can typically provide both adequate position and velocity information digitally, avoiding the cost, size, and mechanical coupling complexity of an additional, separate tachogenerator unit.
- **Continued use cases:** tachogenerators remain relevant in legacy equipment retrofits/maintenance, in specific high-bandwidth analog velocity-loop applications where their inherently fast, unprocessed analog response is specifically valued, and as a simple, independent redundant velocity-check sensor in some safety-critical systems where an entirely separate physical sensing principle from the primary position sensor is desired for fault-detection diversity.
- **Mechanical coupling considerations:** as with any shaft-coupled rotational sensor (encoders, resolvers), proper mechanical coupling (addressing backlash, shaft misalignment tolerance, and added rotational inertia/loading on the measured shaft) is essential to accurate tachogenerator operation, with coupling design considerations shared broadly across all shaft-mounted rotational sensing technologies.
- [Inference] The continued specification of tachogenerators in certain modern safety-critical or high-reliability designs is most often motivated by a desire for sensing-principle diversity (an independent electromagnetic-generation-based velocity check, distinct from an encoder's optical/magnetic pulse-counting principle) as part of a broader fault-detection/redundancy strategy, rather than by any fundamental performance advantage over modern digital encoder-derived velocity — this reflects general safety-system design practice rather than a fixed rule, since specific redundancy architecture requirements vary by application and applicable safety standard.

**Related Topics**

- Incremental rotary encoders and digital velocity derivation methods (pulse-counting vs. period-measurement)
- Resolver-to-digital converter tracking-loop velocity output (Resolvers and Synchro Systems)
- Analog PID control loop design for legacy servo systems
- Sensor redundancy and diversity strategies in functional safety system design (IEC 61508, ISO 13849)
- Mechanical shaft coupling design for rotational sensor mounting