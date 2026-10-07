## Prosthetic Hand Technologies and Transfer to Robotics


### Overview and Definitions

A **prosthetic hand** is a wearable end-effector that replaces some or all of the function of a missing hand. It is driven by signals from the user's body (muscle activity, residual limb motion, nerves, or brain) and carries its own actuators, sensors, power source, and controller inside a human-scale envelope.

Terms used throughout:

- **Transradial (trans-radial) prosthesis**: a hand and wrist device worn below the elbow. **Transhumeral** devices sit above the elbow and add elbow control.
- **Socket**: the custom-fitted interface that couples the device to the residual limb and houses the electrodes.
- **Myoelectric control**: control from electromyography (EMG), the electrical activity of muscles measured at the skin (surface EMG, sEMG) or inside the muscle (implanted EMG).
- **Body-powered prosthesis**: a device driven mechanically by a harness and cable connected to shoulder or arm motion.
- **Underactuated hand**: a hand with fewer actuators than joints, where mechanical couplings (differentials, tendons, springs) distribute motion so the fingers conform to the object.
- **Synergy**: a coordinated pattern of joint motion or muscle activation, described by a low-dimensional basis.
- **Osseointegration**: a surgical technique in which an implant is anchored directly into the residual bone, giving a rigid mechanical connection and, in some systems, a route for implanted electrodes.
- **Targeted muscle reinnervation (TMR)**: a surgical procedure that redirects severed nerves to spare muscles, producing additional, more intuitive EMG control sites.

Prosthetics matter for robotic end-effectors and tooling for several reasons:

- Prosthetic design faces the same constraints as robot-hand design (weight, size, power, robustness, cost) under stricter limits, so its solutions are often directly reusable.
- Prosthetic research has produced mature designs for underactuated adaptive grasping, compact actuation, and low-DOF control of many-DOF hands.
- Human-in-the-loop control, EMG interfaces, and shared autonomy carry over to teleoperation and collaborative robots.
- Prosthetics face a long-standing gap between mechanical dexterity and the ability to command it, a gap that also appears in dexterous robot hands and teleoperation.

**Key Points**

- Most clinical prostheses are simple (a few DOF, often one or two motors) because reliable control, weight, cost, and durability limit what users can benefit from. Highly dexterous designs mainly exist in research and premium products.
- The main bottleneck in prosthetics is the control and sensory interface, not the mechanical DOF count. This differs from many robot-hand settings, where sensing and autonomy are onboard.
- Technology transfer runs both ways: prosthetics contribute compliant, underactuated, low-power mechanisms, and robotics contributes learning-based control, tactile sensing, and manipulation planning.

### Requirements and Design Constraints

| Constraint | Typical Prosthetic Requirement | Consequence for Design |
| --- | --- | --- |
| Mass | Roughly comparable to a natural hand and wrist (about 400-600 g for many commercial devices) [Unverified: varies by product and socket] | Small motors, high gear ratios, minimal structure |
| Size | Human-scale hand envelope, with room for the wrist and socket | Compact transmissions, integrated electronics |
| Power | Battery-limited operation through a full day | Efficient drives, self-locking or low back-drive mechanisms, low idle power |
| Grip force | Enough for daily tasks such as holding a bottle or a tool | Grip force is a design target, often a few to tens of newtons at the fingertips depending on grasp [Unverified: varies by product] |
| Speed | Grasp closure in a fraction of a second to about a second | Balance between speed and force, set by motor and gear ratio |
| Robustness | Daily use, impacts, dust, moisture | Sealed housings, overload protection, mechanical fuses or clutches |
| Cosmesis | Human-like appearance | Glove covers, finger shapes, skin tones |
| Cost and maintenance | Insurance, clinic servicing | Modular, repairable, few parts |
| User interface | Few reliable control inputs | Grasp presets, automatic grasp adaptation |
| Safety | Direct contact with the wearer | Force limits, thermal limits, safe failure states |

The design space is dominated by **the mass-force-speed-power trade-off**: a small motor gives either speed or force through the gear ratio, not both. For a motor with maximum torque $\tau_m$ and speed $\omega_m$, and a transmission with ratio $N$ and efficiency $\eta$:

$$F_{tip} \approx \frac{\eta N \tau_m}{r}, \qquad v_{tip} \approx \frac{\omega_m r}{N}$$

Here $r$ is the effective moment arm at the fingertip. The product $F_{tip}\,v_{tip}$ is fixed by motor power, so raising the ratio buys force at the cost of speed. Many prostheses address this with **two-speed or clutch mechanisms**, or with self-locking drives that hold force without power.

### Prosthetic Hand Architectures

#### Body-Powered Devices

Body-powered hooks and hands transmit the wearer's shoulder motion through a Bowden cable to open or close the terminal device. They are light, robust, cheap, and give the user intrinsic force feedback through cable tension (extended physiological proprioception). Their limits are low grip force per unit of shoulder effort, harness discomfort, and limited DOF.

#### Single-Actuator Adaptive Hands

Many myoelectric hands use one motor to close all fingers through a linkage or tendon differential:

- **Whiffletree or differential linkage**: a floating bar distributes the actuator force between fingers so each finger continues to close until it contacts the object, then the others continue.
- **Tendon-pulley differential**: a single tendon routed through all fingers with pulleys or sliders that permit unequal finger excursions.
- **Adaptive synergy** (as in SoftHand-style designs): a single tendon passes through the finger joints and applies a coordinated closure that conforms to the object through soft joints.

The mechanical behavior can be described by virtual work. With a single actuator displacement $\sigma$ and a joint-to-actuator map $S$ (the synergy matrix), joint velocities in the free-motion case follow

$$\dot q = S\,\dot\sigma$$

and the generalized joint torques produced by the actuator force $f_a$ are $\tau = S^\top f_a$ (with the same convention). In contact, the fingers that have stopped no longer move, and the remaining joints continue until the tendon force equilibrates. This produces conformal grasping using one command.

#### Multi-Actuator Articulating Hands

Commercial multi-articulating hands typically use one motor per finger plus a thumb rotation motor, giving individually controlled digits and selectable grip patterns. Research hands add more actuators, sometimes with dexterity approaching the human hand, at the cost of mass, heat, and cost.

Typical mechanical features in this class:

- **Worm gears or lead screws** for self-locking and compact packaging.
- **Multi-bar linkages** in the fingers, so one motor moves both proximal and middle joints in a fixed coupling that resembles the natural finger motion.
- **A rotating thumb** with a manual or motorized opposition axis, which is the most important DOF for switching between lateral and palmar grasps.

#### Comparison of Architectures

| Architecture | Actuators | Strengths | Limitations |
| --- | --- | --- | --- |
| Body-powered | 0 (harness) | Robust, cheap, force feedback | Limited force and DOF, harness burden |
| Single-motor adaptive | 1 | Conformal grasp, simple control, robust | One grasp pattern, limited in-hand motion |
| Multi-articulating | 5-6 | Multiple grips, individual digits | Cost, mass, control complexity |
| Highly dexterous research | 10-20+ | High dexterity | Weight, power, control and sensing gap |

**Key Points**

- Prosthetic designers rely on **mechanical intelligence** (passive adaptation, self-locking, compliant joints) to reduce the control burden.
- Fewer actuators does not necessarily mean lower capability for common tasks. Adaptive underactuation gives robust power grasps with minimal user input, but it limits fine in-hand manipulation.

### Actuation and Transmission Technologies

| Technology | Prosthetic Use | Advantages | Drawbacks |
| --- | --- | --- | --- |
| DC and brushless motors with gearheads | Dominant choice | Mature, controllable, efficient | Gearhead noise, backlash, limited back-drivability |
| Worm and lead-screw drives | Finger and thumb drives | Self-locking, compact | Lower efficiency, cannot be back-driven |
| Tendon and cable transmissions | Adaptive synergies, wrist | Remote actuation, light fingers | Friction, elongation, routing wear |
| Series elastic elements | Research and some products | Force sensing by deflection, impact tolerance | Lower bandwidth, added size |
| Variable stiffness actuators | Research | Tunable compliance | Mechanical complexity |
| Shape memory alloy (SMA) | Research | High force density, silent | Slow (thermal), inefficient, limited cycle life |
| Electroactive polymers, artificial muscles | Research | Muscle-like, lightweight | Low force, high voltage or limited durability |
| Pneumatic and hydraulic soft actuators | Research | Compliance, safe interaction | Need pumps and reservoirs, sealing, noise |
| 3D-printed monolithic compliant fingers | Low-cost devices | Cheap, customizable | Limited durability and force |

**Self-locking and energy use.** For a power screw with lead angle $\lambda$ and friction angle $\phi$, the drive is self-locking (does not back-drive) when $\lambda \le \phi$. Self-locking lets the hand hold a grasp with the motor off, saving battery, at the cost of transmitting impacts into the gearbox.

**Clutches and mechanical fuses.** Overload clutches, breakaway couplings, and compliant fingertips protect gears from impacts, which are common in daily use, such as bumping the hand against a table or a fall.

### Sensing Technologies

#### Onboard Sensing

- **Position sensing**: Hall-effect or potentiometer sensors on finger joints or motors.
- **Current sensing**: motor current as a proxy for grip force, cheap and widely used.
- **Force sensing**: strain gauges, force-sensitive resistors, or spring deflection for series-elastic designs.
- **Slip detection**: vibration sensing at the fingertip, or ratio of tangential to normal force, used in automatic grip adjustment.
- **Tactile arrays**: capacitive, piezoresistive, magnetic (Hall-effect based), optical, or barometric sensors under a soft skin. Robustness and wiring in a compact palm are practical challenges.
- **Proximity and camera sensing**: small sensors in the palm or fingers to detect the object before contact, used for autonomous grasp preshaping.

#### Human-Interface Sensing

The user's intent is inferred from biosignals and residual limb motion:

| Modality | Signal | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Surface EMG (sEMG) | Muscle electrical activity from skin electrodes | Non-invasive, widely deployed | Electrode shift, sweat, fatigue, limb position changes, crosstalk |
| High-density sEMG (HD-sEMG) | Grids of many electrodes | Spatial information, better decoding | More hardware and processing, more sensitive to fit |
| Implanted EMG | Electrodes in or on muscle | Stable signal, selective | Surgery, long-term reliability |
| Ultrasound (sonomyography) | Muscle deformation imaging | Deep muscle information [Inference: research stage for wearable use] | Bulk, power |
| Force myography (FMG) | Pressure from muscle volume changes | Simple hardware | Sensitive to socket fit |
| Inertial sensors | Residual limb orientation and motion | Context for grasp selection | Indirect intent |
| Peripheral nerve interfaces | Nerve recording and stimulation | Sensory feedback potential | Invasive, research stage |
| Brain interfaces | Cortical activity | Potential for high-DOF control | Invasive, mainly clinical research |

### Control Strategies

#### Conventional Two-Site Myoelectric Control

The classical scheme uses two EMG electrodes on an antagonist muscle pair (for example wrist flexors and extensors). The signal is band-pass filtered, rectified, and low-pass filtered to form an **envelope**, which is compared to thresholds:

$$e[k] = \alpha\,|x[k]| + (1-\alpha)\,e[k-1]$$

Here $x[k]$ is the filtered EMG sample and $\alpha$ sets the smoothing bandwidth. One site drives opening and the other closing, with the envelope magnitude often mapped to speed (proportional control) or used as an on-off trigger. To switch between grips or joints, users perform **co-contraction** or another switching gesture, which is slow and fatiguing. Sequential control of multiple DOF is a known cause of user frustration and device rejection.

#### Feature Extraction

Pattern recognition uses time-domain features computed on windows of a few hundred milliseconds (window length is a trade-off between latency and accuracy):

- **Mean absolute value (MAV)**: $\mathrm{MAV} = \frac{1}{N}\sum_{i=1}^{N}|x_i|$
- **Waveform length (WL)**: $\mathrm{WL} = \sum_{i=1}^{N-1}|x_{i+1}-x_i|$
- **Zero crossings (ZC)** and **slope sign changes (SSC)**, each with a small dead-band threshold to reject noise
- **Autoregressive (AR) coefficients**
- Frequency-domain features (median frequency, spectral moments), often used to track fatigue

#### Pattern Recognition (Classification)

A classifier maps a feature vector to a discrete grasp or motion class: linear discriminant analysis (LDA), support vector machines, and neural networks are common choices. LDA remains popular because it is fast, needs few training data, and runs on embedded processors. Typical workflow:

1. Record labeled contractions for each target class.
2. Extract features per window and train the classifier.
3. Use the classifier online, often with a **majority vote** or a temporal filter to suppress spurious class flips.

Classification accuracy on a laboratory dataset generally exceeds accuracy under real conditions, because of electrode shift, limb position, fatigue, sweat, and load. This is a widely reported gap between laboratory and clinical or daily-life performance.

#### Regression (Simultaneous and Proportional Control)

Regression estimates continuous joint velocities or positions from EMG, allowing several DOF to move together. With a linear model,

$$\hat y = W\,\phi(x) + b$$

where $\phi(x)$ is the feature vector and $\hat y$ the estimated DOF commands. Common methods include linear regression, non-negative matrix factorization (NMF) on multi-channel EMG for synergy-based control (Jiang et al.), Kalman filters, and neural networks. Regression provides smoother and more natural control than classification, but it is sensitive to signal quality, and inadvertent activation at rest can cause drift, so dead-bands and rest detection are essential.

#### Comparison of Control Schemes

| Scheme | DOF Controlled | User Training | Robustness | Typical Use |
| --- | --- | --- | --- | --- |
| Two-site threshold | 1 at a time | Low | High | Clinical standard |
| Pattern recognition | Several classes, sequential | Moderate | Moderate, degrades with drift | Commercial add-on systems |
| Simultaneous regression | Several, concurrent | Moderate to high | Lower, needs calibration | Research and emerging products |
| Direct neural or TMR-based | Several, more intuitive | Surgical plus training | Depends on interface | Clinical and research |
| Shared or autonomous | User selects intent, device adapts | Low | Depends on sensing | Emerging |

#### Shared Control and Autonomy

Shared control divides authority between user and device. Typical patterns:

- **Automatic grasp closure and force regulation**: the user commands "close," and the hand stops at contact and regulates force with slip compensation.
- **Grasp preshaping from vision**: a palm camera or depth sensor identifies the object and selects a suitable grasp type, and the user confirms or triggers it.
- **Blending**: the executed command mixes user and autonomous commands, $u = \beta\,u_{user} + (1-\beta)\,u_{auto}$, where $\beta$ can depend on confidence or context.
- **Hierarchical**: the user commands high-level intent (which grasp), and lower-level controllers handle finger coordination.

Reported results show that shared control can improve success rates and reduce cognitive load, but users can find it frustrating when the device acts in ways they did not anticipate. Predictability and easy override are important design goals [Inference: based on user-study findings reported in the literature; effect sizes vary].

```mermaid
flowchart LR
    U["User intent"] --> S["Biosignals: EMG, IMU, nerve interface"]
    S --> D["Decoder: threshold, classifier, or regressor"]
    D --> B["Shared-control blender"]
    V["Vision and proximity sensing"] --> A["Autonomy: grasp selection and preshaping"]
    A --> B
    B --> C["Hand controller: position, force, slip regulation"]
    C --> H["Hand mechanics"]
    H --> T["Tactile and force sensing"]
    T --> C
    T --> F["Sensory feedback to user: vibration, electrotactile, nerve stimulation"]
    F --> U
```

### Sensory Feedback to the User

Closed-loop prosthesis use requires the user to perceive contact and force. Approaches:

| Approach | Description | Notes |
| --- | --- | --- |
| Visual attention | User watches the hand | Default, high cognitive load |
| Vibrotactile | Vibration motors on the skin encode force or contact | Simple, non-invasive, low information bandwidth |
| Electrotactile | Skin electrical stimulation | Compact, needs calibration for comfort |
| Mechanotactile | Skin stretch or pressure actuators | Intuitive force mapping, bulkier |
| Auditory | Tone or sound encoding grasp force or slip | Simple, can be intrusive |
| Extended physiological proprioception | Body-powered cable tension | Natural, restricted to body-powered devices |
| Direct nerve stimulation | Peripheral nerve stimulation via implanted electrodes | Can evoke sensations mapped to the hand, invasive, clinical research |
| Sensory substitution and cortical stimulation | Research | Early stage |

Sensor-to-stimulus mapping typically encodes contact force $F$ into stimulus amplitude or frequency, $s = g(F)$, with a nonlinear function to match human perception (Weber-Fechner-like compression). Feedback is useful in some studies for grasp force modulation and embodiment, but reported benefits vary between studies, devices, and tasks.

### Reference Prosthetic and Prosthetic-Style Hands

Details change with product versions, so verify specifications against manufacturer or publication sources.

| Platform | Notable Features |
| --- | --- |
| Otto Bock (Ottobock) Michelangelo hand | Multi-articulating with a distinct thumb axis, uses a coordinated thumb-and-finger design |
| Össur i-Limb | Individually powered digits with multiple grip patterns |
| Touch Bionics / Össur (Psyonic Ability Hand, other newer devices) | Multi-articulating, some with tactile and low-cost aims |
| Bebionic (Ottobock) | Multi-articulating with a small set of grip patterns |
| Pisa/IIT SoftHand and SoftHand Pro | One actuator, adaptive tendon synergy, soft joints, robust to impacts |
| DEKA "LUKE" arm | Multi-DOF arm system, advanced control interface |
| Modular Prosthetic Limb (Johns Hopkins APL) | High-DOF research arm for neural control studies |
| Open-source hands (for example Open Bionics, e-NABLE, Yale OpenHand family) | Low-cost, 3D-printed, underactuated |
| Body-powered hooks and hands | Long-standing clinical baseline |

### Technology Transfer to Robotics

#### Where Prosthetic Technology Transfers Directly

| Prosthetic Technology | Robotics Application | Why It Transfers |
| --- | --- | --- |
| Underactuated adaptive fingers | Service and logistics grippers, low-cost anthropomorphic hands | Fewer actuators, passive conformity, tolerance to object pose error |
| Self-locking drives | Grippers that hold payloads with power off | Energy saving and thermal relief |
| Compact drive trains and integrated electronics | Space-constrained end-effectors, mobile manipulators | Mass and volume optimization |
| Soft and cosmetic covers and pads | Compliant fingertips, high-friction skins | Friction, damping, safety around people |
| Overload clutches and mechanical fuses | Impact-tolerant robot hands | Robustness in unstructured settings |
| Postural synergies | Reduced-dimension control of many-DOF hands | Simplifies planning and teleoperation |
| Myoelectric and biosignal decoding | Teleoperation, exoskeleton and wearable robot control | Same signal-processing pipeline |
| Shared control and blended autonomy | Assistive and collaborative robots | Manages human and machine authority |
| Tactile feedback to the user | Haptic teleoperation | Same mapping problem (sensor to stimulus) |
| Low-cost 3D-printed designs | Research and education hands | Accessibility, quick iteration |

#### Where Robotics Feeds Back to Prosthetics

- **Learning-based control** (imitation, reinforcement learning) applied to decoders and grasp selection.
- **Vision-based grasp planning** and object recognition for autonomous preshaping.
- **Tactile sensors** developed for dexterous robot hands.
- **Compliant control** (impedance, admittance) applied to prosthetic wrists and elbows.
- **Simulation tools** for testing prosthetic mechanisms and controllers.

#### Constraints That Do Not Transfer Automatically

- **Human in the loop**: prosthetic control must be predictable to a person, and the person adapts. Robot autonomy can hide state that a user would need to understand.
- **Power and mass budgets** are tighter for prosthetics, so designs may sacrifice speed, force, or sensing that an industrial application needs.
- **Cosmetic and ergonomic requirements** differ from tooling requirements.
- **Certification and safety**: medical-device regulation differs from machinery or collaborative robot standards.
- **Load and duty cycles**: prosthetic hands are generally designed for daily-living loads, not for heavy or continuous industrial duty, so scaling a prosthetic mechanism to tooling usually needs re-engineering [Inference: depends on the specific design].

```mermaid
flowchart TD
    P1["Adaptive underactuation"] --> R1["Low-cost robust grippers"]
    P2["Postural synergies"] --> R2["Low-dimensional control of dexterous hands"]
    P3["EMG decoding pipelines"] --> R3["Teleoperation and wearable robot control"]
    P4["Shared control"] --> R4["Assistive and collaborative robots"]
    P5["Self-locking drives"] --> R5["Energy-efficient holding in grippers"]
    R6["Learning-based control"] --> Q1["Prosthetic decoding and autonomy"]
    R7["Tactile sensor development"] --> Q2["Prosthetic sensing and feedback"]
```

### Practical Example: Adaptive Underactuated Finger

This script simulates the statics of a two-phalanx underactuated finger driven by one tendon through pulleys of different radii, with a torsional spring in each joint. A contact on the proximal phalanx stops the first joint, and the tendon then closes the distal joint. The example shows the sequential closure that gives passive conformity.

```python
import numpy as np

# Two-joint tendon-driven finger, planar, gravity ignored.
# Tendon tension T acts with pulley radii r1, r2 at the joints.
# Joint torsional springs k1, k2 resist tendon-driven flexion.
r1, r2 = 0.010, 0.008         # pulley radii [m]
k1, k2 = 0.20, 0.10           # joint stiffness [N*m/rad]
k1_max = np.deg2rad(90.0)     # joint limits [rad]
k2_max = np.deg2rad(90.0)


def equilibrium(T, blocked1=None, blocked2=None):
    """Static joint angles for tendon tension T.
    A blocked joint stays at the angle where the object stopped it."""
    q1 = min(T * r1 / k1, k1_max) if blocked1 is None else blocked1
    q2 = min(T * r2 / k2, k2_max) if blocked2 is None else blocked2
    return q1, q2


def closure_profile(T_values, contact_at_q1=None):
    """Sweep tension. If contact_at_q1 is set, joint 1 stops there
    (object touches proximal phalanx) and the tendon load moves joint 2."""
    out = []
    for T in T_values:
        q1, q2 = equilibrium(T)
        if contact_at_q1 is not None and q1 > contact_at_q1:
            q1 = contact_at_q1
            # Contact force at the proximal phalanx carries the extra torque
            # on joint 1; joint 2 continues to close under the tendon.
            q2 = min(T * r2 / k2, k2_max)
        contact_torque_1 = max(0.0, T * r1 - k1 * q1)  # torque carried by contact
        out.append((T, np.rad2deg(q1), np.rad2deg(q2), contact_torque_1))
    return out


if __name__ == "__main__":
    tensions = np.linspace(0.0, 25.0, 6)   # tendon tension [N]

    print("Free closure (no object):")
    for T, a1, a2, _ in closure_profile(tensions):
        print(f"  T={T:5.1f} N  q1={a1:6.1f} deg  q2={a2:6.1f} deg")

    print("Object stops proximal joint at 30 deg:")
    for T, a1, a2, tc in closure_profile(tensions, contact_at_q1=np.deg2rad(30.0)):
        print(f"  T={T:5.1f} N  q1={a1:6.1f} deg  q2={a2:6.1f} deg  "
              f"contact torque on joint 1={tc:6.3f} N*m")
```

**Output**

The script prints two tables:

- **Free closure**: both joints close in proportion to tendon tension, at a rate set by the ratio of pulley radius to joint stiffness. Whichever joint has the larger $r/k$ moves faster, which sets the closing posture (curling shape) when no object is present. Both joints saturate at their limits at high tension.
- **Contact case**: once the proximal joint reaches the contact angle, it stops at $30^\circ$ while the distal joint keeps closing as tension increases. The torque carried by the contact on joint 1 grows with tendon tension, which corresponds to the fingertip and phalanx contact force building up.

Exact values depend on the parameters chosen. The model ignores tendon friction, phalanx geometry, and contact location, so use it to understand the mechanism, and use a full statics or dynamics model for design.

### Practical Example: EMG Envelope, Features, and LDA Classification

This script generates synthetic multi-channel EMG for three classes, extracts features, trains an LDA classifier, and applies majority-vote smoothing. It uses synthetic data, so the results show the pipeline, not real-world performance.

```python
import numpy as np
from numpy.linalg import solve

rng = np.random.default_rng(0)
FS = 1000          # sampling rate [Hz]
WIN = 200          # window length [samples] = 200 ms
STEP = 100         # window step [samples]
CHANNELS = 4
CLASSES = ["rest", "hand_open", "hand_close"]

# Class-dependent channel activation levels (arbitrary units)
ACT = {0: [0.05, 0.05, 0.05, 0.05],
       1: [0.60, 0.15, 0.50, 0.10],
       2: [0.15, 0.65, 0.10, 0.55]}


def synth_emg(cls, n_samples):
    """Zero-mean Gaussian noise scaled by the class activation level per channel."""
    amp = np.array(ACT[cls])
    return rng.normal(0.0, 1.0, (n_samples, CHANNELS)) * amp


def windows(x):
    for s in range(0, x.shape[0] - WIN + 1, STEP):
        yield x[s:s + WIN]


def features(w, dead=0.01):
    mav = np.mean(np.abs(w), axis=0)
    wl = np.sum(np.abs(np.diff(w, axis=0)), axis=0)
    sgn = np.sign(w)
    zc = np.sum((sgn[:-1] * sgn[1:] < 0) &
                (np.abs(np.diff(w, axis=0)) > dead), axis=0)
    return np.concatenate([mav, wl, zc])


def build_dataset(seconds=20):
    X, y = [], []
    for c in range(len(CLASSES)):
        sig = synth_emg(c, FS * seconds)
        for w in windows(sig):
            X.append(features(w))
            y.append(c)
    return np.array(X), np.array(y)


class LDA:
    def fit(self, X, y):
        self.classes = np.unique(y)
        self.means = np.array([X[y == c].mean(axis=0) for c in self.classes])
        Xc = X - self.means[np.searchsorted(self.classes, y)]
        cov = (Xc.T @ Xc) / (len(X) - len(self.classes))
        cov += 1e-6 * np.eye(cov.shape[0])       # regularize for stability
        self.cov_inv_means = solve(cov, self.means.T).T
        self.bias = -0.5 * np.einsum("ij,ij->i", self.means, self.cov_inv_means)
        return self

    def predict(self, X):
        scores = X @ self.cov_inv_means.T + self.bias   # equal priors assumed
        return self.classes[np.argmax(scores, axis=1)]


def majority_vote(labels, n=5):
    out = labels.copy()
    for i in range(len(labels)):
        seg = labels[max(0, i - n + 1): i + 1]
        out[i] = np.bincount(seg).argmax()
    return out


if __name__ == "__main__":
    Xtr, ytr = build_dataset(seconds=20)
    Xte, yte = build_dataset(seconds=10)

    # Standardize with training statistics
    mu, sd = Xtr.mean(axis=0), Xtr.std(axis=0) + 1e-9
    clf = LDA().fit((Xtr - mu) / sd, ytr)

    pred = clf.predict((Xte - mu) / sd)
    print("raw accuracy:", round(float(np.mean(pred == yte)), 3))

    # Simulate a sequence with class changes and smooth the output
    seq = np.concatenate([synth_emg(0, FS * 2), synth_emg(1, FS * 2),
                          synth_emg(0, FS * 2), synth_emg(2, FS * 2)])
    truth = np.array([0, 1, 0, 2]).repeat(len(list(windows(seq))) // 4)
    Xs = np.array([features(w) for w in windows(seq)])
    ps = clf.predict((Xs - mu) / sd)
    n = min(len(ps), len(truth))
    print("sequence accuracy raw:", round(float(np.mean(ps[:n] == truth[:n])), 3))
    print("sequence accuracy smoothed:",
          round(float(np.mean(majority_vote(ps)[:n] == truth[:n])), 3))
```

**Output**

The script prints the window-level accuracy on held-out synthetic data and the accuracy on a concatenated sequence, with and without majority-vote smoothing.

- On this well-separated synthetic data, accuracy is expected to be high. Real EMG is far less separable, and accuracy typically drops with electrode shift, limb position change, fatigue, and time between training and testing.
- Majority voting removes isolated misclassifications at the cost of added latency of a few windows (here about $5\times100$ ms). Balance smoothing against controller delay.
- The sequence test transitions can produce a few misclassified windows around class boundaries, because windows straddling two classes contain mixed signal, so the truth labels near transitions are approximate.

Exact numbers depend on the random seed and parameters.

### Practical Example: Reusing a Prosthetic-Style Decoder for Robot Teleoperation

The EMG pipeline above can drive a robot gripper: the classifier output selects a discrete command, and a rate limiter with a dead-band turns the sequence into a smooth gripper setpoint.

```python
import numpy as np


def command_from_class(label, width, dt, speed=0.05, w_min=0.0, w_max=0.08):
    """Map decoded class to a gripper width setpoint [m].
    0=rest (hold), 1=open, 2=close. speed is in m/s."""
    if label == 1:
        width += speed * dt
    elif label == 2:
        width -= speed * dt
    return float(np.clip(width, w_min, w_max))


def run(labels, dt=0.1, width0=0.04):
    w, trace = width0, []
    for lab in labels:
        w = command_from_class(lab, w, dt)
        trace.append(w)
    return np.array(trace)


# Example: rest, open for 1 s, rest, close for 1.5 s
labels = [0] * 5 + [1] * 10 + [0] * 5 + [2] * 15
trace = run(labels)
print("final width [m]:", round(float(trace[-1]), 4))
```

Design points for such a teleoperation layer:

- **Rate-limited integration** turns discrete decoder labels into a continuous setpoint, and rest holds position, which is a natural analog of the prosthetic "hold" behavior.
- The robot's own **force or slip regulation** (impedance control, current limits) should still run beneath the command, as in a prosthesis with automatic grip control.
- Clipping and limits should live in the lowest layer, independent of the decoder, so a decoder error cannot exceed safe robot limits.

### Learning-Based Methods and Data

Recent work applies machine learning in several places:

- **Decoders**: deep networks (convolutional, recurrent, transformer) for EMG decoding, sometimes with transfer learning and domain adaptation to reduce recalibration. Reported gains depend on dataset, protocol, and evaluation, and laboratory gains do not always carry over to online closed-loop use [Inference: a commonly noted caveat in the field].
- **Adaptive and co-adaptive decoders**: the decoder updates online from user corrections, and the user adapts to the decoder at the same time.
- **Vision-based grasp classification**: convolutional networks on palm-camera images to predict grasp type, used with shared control.
- **Reinforcement learning and imitation** on hand policies in simulation, with transfer to hardware through domain randomization. A prosthetic hand can be an embodiment for such policies, subject to power and safety limits.
- **Public datasets** (for example the NinaPro EMG database) support benchmarking, but evaluation protocols differ, so compare results with care.

### Evaluation Metrics and Clinical Assessment

| Category | Measure | Notes |
| --- | --- | --- |
| Decoder offline | Classification accuracy, regression $R^2$, confusion matrices | Do not predict usability by themselves |
| Decoder online | Completion rate, completion time, path efficiency in Fitts-type or target-achievement tests (TAC test) | Closer to real use |
| Functional | Box and Block Test, Southampton Hand Assessment Procedure (SHAP), Jebsen-Taylor, Clothespin Relocation Test | Standardized tasks with clinical acceptance |
| Patient-reported | Questionnaires on satisfaction, effort, embodiment, and usability | Capture acceptance and abandonment risk |
| Grip mechanics | Maximum grip force, closing speed, holding time, payload | Comparable across devices with a stated protocol |
| Robustness | Drop and impact tests, ingress protection, cycle life | Long-term reliability |
| Cognitive load | Dual-task performance, gaze behavior | Indicates burden of control |

Reported abandonment rates of myoelectric prostheses are substantial in the literature, with common reasons including weight, comfort, limited functionality, poor reliability, and control difficulty. The reported percentages vary widely across studies and populations, so treat any single figure with caution.

### Regulatory, Ethical, and Practical Considerations

- **Medical-device regulation** governs prostheses (for example FDA or EU MDR classification), including risk management, usability engineering, and clinical evidence, and it differs from machinery and robot safety standards such as those for industrial and collaborative robots. Transferring a design to a robot or vice versa requires checking the standards of the target domain.
- **Battery and electrical safety** matter for wearable devices in contact with skin.
- **Data privacy** applies to biosignals and to neural or behavioral data collected by adaptive devices.
- **Access, cost, and repairability**: low-cost open designs expand access but vary in durability and support. Service infrastructure often decides real-world success.
- **Embodiment and user agency**: shared-control designs should keep the user in charge and make device behavior legible.

### Failure Modes and Debugging

| Failure Mode | Likely Cause | Diagnostic or Mitigation |
| --- | --- | --- |
| Unintended hand motion at rest | EMG baseline noise, drift, weak rest detection | Dead-bands, rest-class training, hysteresis, re-tune thresholds |
| Accuracy drops after donning or over the day | Electrode shift, sweat, fatigue, limb position effects | Train in multiple limb positions, recalibrate, robust features, adaptive decoders |
| Object dropped during transfer | Insufficient grip margin, no slip detection | Automatic grip force control, slip reflexes, higher friction pads |
| Grasp not conforming to object | Wrong differential balance, stiff springs, tendon slack | Re-tune spring stiffness and pulley ratios, re-tension tendons |
| Motor overheating or short battery life | Holding force with actuators powered | Self-locking drives, thermal derating, low-power hold modes |
| Gearbox damage from impacts | No overload protection | Add clutches, compliant elements, or mechanical fuses |
| Cable or tendon wear and slack | Fatigue, creep, routing friction | Low-friction routing, replaceable tendons, periodic re-tensioning |
| Control latency perceived by user | Long windows, heavy smoothing, slow communication | Reduce window and vote lengths, optimize pipeline, keep total delay within acceptable limits (commonly cited as a few hundred milliseconds or less) [Unverified: threshold varies by study] |
| Robot transfer fails in industrial use | Load, duty cycle, or environment beyond design | Re-derive requirements, add structure and sealing, validate against target standards |
| User rejects shared autonomy | Unpredictable behavior, hard to override | Make behavior consistent, provide clear override and mode indication |

**Design Rules of Thumb**

- Start from the user's or task's actual bottleneck. If it is control, a more dexterous mechanism will not help. If it is grasp robustness, adaptive underactuation may beat adding motors.
- Use mechanical intelligence (compliance, self-locking, differentials) to cut the number of controlled DOF.
- Protect gears and tendons from impacts, since real use includes bumps and drops.
- Put force and slip regulation in a fast low-level loop, so the high-level command can be simple.
- Keep decoders and autonomy behind hard limits enforced in the lowest layer.
- Validate with standardized functional tests and with real users or realistic tasks, and do not rely on offline accuracy alone.
- When transferring a design across domains, redo the requirements analysis (load, duty cycle, environment, standards) instead of copying the geometry.

**Conclusion**

Prosthetic hand technology combines compact actuation, adaptive underactuation, biosignal decoding, shared control, and sensory feedback under tight mass, power, cost, and reliability limits. Its central lessons for robotics are that mechanical intelligence can replace many actuators, that low-dimensional synergy-based command can control many-DOF hands, and that predictable shared autonomy keeps humans in control. Transfer works best for compliant fingers, self-locking drives, compact drive trains, synergy control, and biosignal or teleoperation interfaces. It works less directly where load, duty cycle, and regulation differ, and prosthetics in turn benefit from robotic tactile sensing, learning-based control, and vision-based grasp planning. Behavior and performance vary with hardware, users, and environments, so validate designs empirically in the target application.

**References**

Bibliographic details below are cited from memory. [Unverified] Confirm venues and years before formal citation.

- Childress (1985), historical and current control strategies for prostheses.
- Hudgins, Parker, and Scott (1993), a new strategy for multifunction myoelectric control.
- Englehart and Hudgins (2003), a robust real-time control scheme for multifunction myoelectric control.
- Kuiken et al. (2009), targeted muscle reinnervation for real-time myoelectric control of multifunction artificial arms.
- Belter, Segil, Dollar, and Weir (2013), mechanical design and performance specifications of anthropomorphic prosthetic hands: a review.
- Piazza, Catalano, Godfrey, Rossi, Grioli, Bianchi, Zhao, and Bicchi (2017), the SoftHand Pro-H: a hybrid body-controlled, electrically powered hand prosthesis.
- Catalano et al. (2014), adaptive synergies for the design and control of the Pisa/IIT SoftHand.
- Santello, Flanders, and Soechting (1998), postural hand synergies for tool use.
- Jiang et al. (2014), extracting simultaneous and proportional neural control information for multiple-DOF prostheses from the surface EMG.
- Farina et al. (2014), the extraction of neural information from the surface EMG for the control of upper-limb prostheses.
- Atzori et al. (2014), electromyography data for non-invasive naturally-controlled robotic hand prostheses (NinaPro).
- Ciancio et al. (2016), control of prosthetic hands via the peripheral nervous system.
- Raspopovic et al. (2014), restoring natural sensory feedback in real-time bidirectional hand prostheses.
- Antfolk et al. (2013), sensory feedback in upper limb prosthetics.
- Biddiss and Chau (2007), upper limb prosthesis use and abandonment: a survey of the last 25 years.
- Ninu et al. (2014), closed-loop control of grasping with a myoelectric hand prosthesis.
- Markovic et al. (2018), sensor fusion and computer vision for context-aware control of a multi degree-of-freedom prosthesis.
- Došen et al. (2017), cognitive vision system for control of dexterous prosthetic hands.
- Dollar and Howe (2010), the highly adaptive SDM hand.
- Ma and Dollar (2011), on-hand manipulation in underactuated hand designs.
- Bicchi (2000), hands for dexterous manipulation and robust grasping.
- Siciliano and Khatib (eds.), *Springer Handbook of Robotics*.

**Related Topics**

- Underactuated and compliant hand design
- Synergy-based grasp planning and control
- Tactile sensing technologies and slip detection
- Dexterous hand control architectures
- Teleoperation, retargeting, and haptic feedback
- Exoskeletons and wearable robots
- Shared autonomy and human-robot collaboration
- Electromyography signal processing and decoding
- Medical-device and machinery safety standards