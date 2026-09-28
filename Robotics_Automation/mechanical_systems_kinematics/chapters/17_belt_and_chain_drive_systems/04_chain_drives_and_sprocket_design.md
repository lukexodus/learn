## Chain Drives and Sprocket Design


### Overview

Chain drives transmit rotary motion and power between shafts through a series of rigid, pin-connected links engaging matching teeth on a sprocket, providing positive (slip-free) engagement in the same fundamental sense as the timing belt covered under v-belt and timing belt drives, but through a fundamentally different mechanical construction — an articulated chain of rigid links rather than a continuous flexible belt with molded teeth. This positive-engagement behavior places chain drive kinematics closer to gear train and timing belt exact-ratio relationships than to the friction-and-slip behavior of flat and V-belt drives (see belt tension ratio and slip), while introducing its own distinct kinematic phenomenon — chordal action — that has no direct analog in either gear or belt systems.

### Chain Construction and Types

**Roller chain.** The dominant chain drive type for power transmission, consisting of alternating inner and outer link plates connected by pins, with a hardened roller free to rotate on a bushing at each pin joint, engaging the sprocket teeth.

**Key Points**

- The roller's free rotation on the bushing is specifically intended to reduce sliding friction and wear between the chain and sprocket tooth as the roller seats into and lifts out of each tooth space, converting what would otherwise be sliding contact into a rolling engagement at that interface.
- Roller chains are standardized by **pitch** (the center-to-center distance between consecutive pins) under numbering systems such as ANSI (e.g., No. 40, No. 60, No. 80 chain) and the metric/ISO equivalent system, with larger pitch numbers corresponding to larger, higher-capacity chain.
- **Multi-strand roller chains** (duplex, triplex, etc.) place multiple parallel strands of chain on a common pin, increasing power capacity in a manner functionally analogous to multiple parallel V-belts, for applications exceeding single-strand chain capacity.

**Silent (inverted tooth) chain.** Constructed from a series of toothed link plates that directly engage the sprocket teeth (rather than via a roller), offering smoother, quieter engagement than roller chain at the cost of generally higher manufacturing complexity and cost. [Inference] Silent chain is generally understood to be selected specifically where noise reduction is a priority relative to standard roller chain, though the specific decision also depends on load, speed, and cost considerations particular to the application.

**Leaf chain.** Constructed from pin-connected plates without rollers or teeth engaging a sprocket in the power-transmission sense; used primarily for lifting and counterbalancing applications (e.g., forklift mast chains) rather than for continuous rotary power transmission, and included here primarily to distinguish it from roller and silent chain's power-transmission role.

### Sprocket Design

**Key Points**

- A sprocket's tooth form is designed to accept the chain roller (or, for silent chain, the link plate profile) smoothly as it wraps onto the sprocket and to release it smoothly as the chain leaves the sprocket, with the tooth profile standardized to match the corresponding chain pitch and roller diameter specification.
- **Pitch diameter** of a sprocket, analogous in role to a gear's pitch diameter or a belt pulley's pitch diameter, is the diameter of the circle passing through the center of each chain roller when properly seated in the sprocket teeth:

$$D_p = \frac{p}{\sin(180°/N)}$$

where $p$ is chain pitch and $N$ is the number of sprocket teeth.

- Minimum sprocket tooth count is generally constrained in practice by considerations of chordal action severity (below) and by the practical geometry of achieving smooth roller seating at very low tooth counts; industry references commonly recommend a practical minimum of around 17–19 teeth for smooth-running power transmission applications, with smaller tooth counts increasingly associated with rougher, noisier operation and greater polygon-effect speed variation. [Inference] The precise recommended minimum varies somewhat by chain size, load, and speed, and specific chain manufacturer engineering data should be consulted for a given design rather than treating any single number as an absolute universal minimum.

### Chordal Action (Polygon Effect)

**Key Points**

- Because a chain wraps around a sprocket as a series of straight rigid links rather than as a continuous flexible curve, the chain's engagement with the sprocket approximates the sprocket's pitch circle as a **polygon** (with $N$ sides, equal to the tooth count) rather than as a true circle.
- As the sprocket rotates at constant angular velocity, the chain's linear speed **varies cyclically** within each tooth-engagement cycle: linear chain speed is at a maximum when a chain pin/roller is at the pitch-circle radius directly aligned with the sprocket center (the "flat" of the polygon nearest the chain's straight span), and at a minimum when the chain roller is at the rotational extreme of the polygon segment — this cyclic speed variation is termed **chordal action** or the **polygon effect**.
- Chordal action introduces a periodic acceleration/deceleration of the driven shaft (and correspondingly a periodic tension fluctuation in the chain) even under otherwise perfectly steady input speed and load, distinct from and additional to any load-torque-driven tension variation.
- The magnitude of chordal-action speed variation **decreases as sprocket tooth count increases**, since a polygon with more sides more closely approximates a true circle; this is the primary kinematic reason larger sprocket tooth counts are generally preferred for smoother chain drive operation wherever ratio and packaging constraints permit.
- The chordal rise (the difference between the maximum chain radius, at the pitch circle, and the minimum effective radius during the tooth-engagement cycle) can be approximated as:

$$\Delta r \approx \frac{D_p}{2}\left(1 - \cos\left(\frac{180°}{N}\right)\right)$$

which quantifies the geometric basis of the speed variation directly in terms of pitch diameter and tooth count.

### Velocity Ratio (Average, No-Slip Case)

$$\frac{\omega_2}{\omega_1} = \frac{N_1}{N_2}$$

where $N_1, N_2$ are the tooth counts of the driver and driven sprockets — identical in form to the gear-train and timing-belt tooth-count ratio equations, since chain drive engagement is likewise positive rather than friction-based.

**Key Points**

- This ratio represents the **average** velocity ratio over a full revolution; the instantaneous ratio fluctuates due to chordal action as described above, meaning a chain drive — unlike an ideal gear mesh — does not maintain a perfectly constant instantaneous velocity ratio even though it is a positive-engagement (non-slip) drive.
- Chain drives, unlike flat and V-belt drives, do not exhibit slip in the friction-drive sense (see belt tension ratio and slip) under normal properly tensioned operation, since load is transmitted through direct mechanical bearing contact between roller and tooth rather than through friction alone.

### Chain Length and Center Distance

For a chain drive with sprocket tooth counts $N_1, N_2$, pitch $p$, and center distance $C$ (expressed in chain pitches, $C_p = C/p$), the chain length in pitches $L_p$ is commonly approximated as:

$$L_p = \frac{N_1+N_2}{2} + 2C_p + \frac{p}{C_p}\left(\frac{N_2-N_1}{2\pi}\right)^2$$

**Key Points**

- Chain length must be an **integer number of pitches**, since chain is assembled from discrete links; the calculated theoretical length is typically rounded up to the nearest whole (or, for standard roller chain with alternating link types, nearest whole or half-link) number of pitches, which in turn slightly adjusts the actual achievable center distance from the theoretical target.
- Using an **even number of pitches** (and thus an even total link count) is generally preferred in standard roller chain design, since an odd total pitch count requires an **offset link** (a specially configured link bridging the alternating inner/outer link pattern), which is generally regarded as a weaker component than a standard link and a common point of reduced fatigue life in a chain. [Inference] The specific fatigue life reduction associated with offset links varies by chain manufacturer and design, but avoiding them where possible is a widely cited general design preference in chain drive practice.

### Worked Example

Given: A chain drive uses a driver sprocket with $N_1 = 19$ teeth and driven sprocket with $N_2 = 57$ teeth, chain pitch $p = 15.875\ \text{mm}$ (5/8", standard No. 50 chain pitch).

**Velocity ratio (average):**

$$\frac{\omega_2}{\omega_1} = \frac{19}{57} = \frac{1}{3}$$

**Driver sprocket pitch diameter:**

$$D_{p1} = \frac{15.875}{\sin(180°/19)} = \frac{15.875}{\sin(9.47°)} \approx \frac{15.875}{0.1646} \approx 96.4\ \text{mm}$$

**Chordal rise on driver sprocket (smaller sprocket, larger relative chordal effect):**

$$\Delta r \approx \frac{96.4}{2}\left(1-\cos(9.47°)\right) \approx 48.2 \times (1-0.9864) \approx 48.2 \times 0.0136 \approx 0.656\ \text{mm}$$

**Output:** The drive achieves an average $3:1$ reduction with a driver sprocket pitch diameter of approximately $96.4\ \text{mm}$; the chordal rise of approximately $0.66\ \text{mm}$ on the smaller (driver) sprocket represents the geometric magnitude of speed/tension variation introduced by chordal action at this tooth count, which — being on the smaller of the two sprockets — is the more significant contributor to overall drive smoothness, since the larger 57-tooth driven sprocket's chordal effect is proportionally smaller at that higher tooth count.

### Diagram: Chordal Action on a Sprocket

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400">
<text x="300" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Chordal Action — Chain as Polygon on Sprocket (svg_diagram)</text>
<circle cx="300" cy="220" r="140" fill="none" stroke="#333" stroke-width="1" stroke-dasharray="3,2" />
<text x="300" y="75" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#555">Theoretical pitch circle</text>

<polygon points="300,80 405,113 453,220 405,327 300,360 195,327 147,220 195,113" fill="none" stroke="#cc4422" stroke-width="3" />
<text x="300" y="390" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#cc4422">Chain forms a polygon (8 sides shown for clarity)</text>

<line x1="300" y1="220" x2="300" y2="80" stroke="#2266cc" stroke-width="1.5" />
<text x="320" y="150" font-size="9" font-family="sans-serif" fill="#2266cc">R (pitch circle, at tooth)</text>
<line x1="300" y1="220" x2="352" y2="97" stroke="#118844" stroke-width="1.5" />
<text x="380" y="140" font-size="9" font-family="sans-serif" fill="#118844">R - delta r (mid-chord, min radius)</text>
<circle cx="300" cy="220" r="4" fill="#111" />
</svg>

### Chain Drive Design Flow

```mermaid
flowchart TD
    A[Define required ratio, power, and speed] --> B[Select chain pitch based on power/speed rating charts]
    B --> C[Select sprocket tooth counts N1, N2 for required ratio]
    C --> D{Driver sprocket tooth count above practical minimum, e.g. approx 17-19?}
    D -->|No| E[Increase tooth count or accept greater chordal action / rougher running]
    D -->|Yes| F[Compute pitch diameters and chordal rise]
    F --> G[Compute required chain length in pitches for target center distance]
    G --> H{Integer, preferably even, pitch count achievable?}
    H -->|Yes| I[Finalize center distance to match whole-pitch chain length]
    H -->|No, requires offset link| J[Accept offset link or adjust center distance/tooth counts to avoid it]
    I --> K[Verify chain tension and lubrication per power rating requirements]
    J --> K
```

**Conclusion**

Chain drives achieve a positive, average slip-free velocity ratio governed by sprocket tooth-count ratio, much like gear trains and timing belts, but their articulated-link construction introduces chordal action — a cyclic speed and tension variation arising because the chain approximates the sprocket's pitch circle as a polygon rather than a true circle — making sprocket tooth count (kept above a practical minimum, generally in the high teens or above) the primary design lever for smooth, low-vibration chain drive operation, alongside standard chain-length and center-distance calculations that favor even, whole-pitch chain lengths to avoid weaker offset links.

**Related Topics**

- Chain drive power rating charts and service factor selection by application
- Chain lubrication regimes and their effect on wear elongation and fatigue life
- Timing belt drives as a comparison positive-engagement alternative without chordal action
- Multi-strand and silent (inverted tooth) chain selection criteria
- Idler and tensioner sprocket design for fixed-center-distance chain drives