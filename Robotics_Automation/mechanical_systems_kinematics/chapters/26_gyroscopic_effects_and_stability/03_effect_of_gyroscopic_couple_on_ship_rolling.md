## Effect of Gyroscopic Couple on Ship Rolling

### Overview

When a ship rolls — rocking from side to side about its longitudinal (fore-and-aft) axis — an onboard rotor with its spin axis oriented fore-and-aft experiences no forced precession from rolling alone, since rolling occurs about the very axis the rotor already spins about. However, for the more general and practically relevant case where the rotor's spin axis is **transverse** (athwartship) or the ship is simultaneously **rolling and turning**, rolling motion forces a precession that produces a reactive gyroscopic couple acting on the hull about the **longitudinal** axis, distinct in character from the pitching-induced yaw couple already established.

### Ship Motion Axes (Recap)

**Key Points**

As established for pitching, three mutually perpendicular ship motions are defined:

- **Rolling**: rotation about the **longitudinal** (fore-and-aft) axis — the side-to-side rocking motion being considered here.
- **Pitching**: rotation about the **transverse** (athwartship) axis.
- **Yawing**: rotation about the **normal** (vertical) axis.

The specific gyroscopic effect produced by rolling depends critically on **how the rotor's spin axis is oriented relative to these ship axes** — this is the key distinguishing feature compared to the pitching case, where the rotor's spin axis was assumed aligned with the ship's longitudinal axis.

### Case 1: Spin Axis Along the Longitudinal Axis (Fore-and-Aft)

**Key Points**

- If the rotor's spin axis is oriented **fore-and-aft** (the same orientation assumed for the pitching analysis), then **rolling** — which is itself a rotation about this same longitudinal axis — does **not** force the spin axis to precess to a new direction; the spin axis simply continues pointing fore-and-aft throughout the roll.
- **Consequence**: for a fore-and-aft-mounted rotor, pure rolling motion (with no simultaneous pitching or turning) produces **no gyroscopic couple**, since there is no forced change in the direction of the angular momentum vector — this is a direct and important consequence of the gyroscopic couple formula $C = I\omega\omega_p$ requiring genuine precession (a change in spin-axis direction) to produce a couple.

### Case 2: Spin Axis Along the Transverse Axis (Athwartship)

**Key Points**

- If the rotor's spin axis is instead oriented **transversely** (athwartship, side-to-side) — as might be the case for certain auxiliary machinery or specifically transverse-mounted turbines — then **rolling** motion **does** force this spin axis to precess, since rolling rotates the ship (and hence the transversely-mounted spin axis) about the longitudinal axis, continuously reorienting the transverse spin-axis direction in space.
- In this configuration, the gyroscopic couple formula applies directly:



  $$C = I\,\omega\,\omega_r$$

  where $\omega_r$ is the angular velocity of rolling (analogous to $\omega_p$ for pitching), and the resulting reactive couple $C$ acts about the **third mutually perpendicular axis** — in this case, the **transverse (pitching) axis** — meaning a transversely-mounted spinning rotor experiencing rolling motion produces a reactive couple that tends to **pitch** the ship (rather than yaw it, as was the case for a fore-and-aft rotor experiencing pitching).

### Sinusoidal Rolling Motion and Maximum Angular Velocity

**Key Points**

Analogous to the pitching treatment, ship rolling is commonly modeled as simple harmonic motion:

$$\theta = \theta_0 \sin\left(\frac{2\pi t}{T_r}\right)$$

where $\theta_0$ is the rolling amplitude and $T_r$ is the rolling period. Differentiating gives the rolling angular velocity:

$$\omega_r = \frac{d\theta}{dt} = \theta_0\left(\frac{2\pi}{T_r}\right)\cos\left(\frac{2\pi t}{T_r}\right)$$

- The **maximum angular velocity of rolling**, occurring as the ship passes through its **upright (level) position**, is:



  $$\omega_{r,\max} = \theta_0\left(\frac{2\pi}{T_r}\right)$$
- Correspondingly, for a transversely-mounted rotor (Case 2 above), the **maximum gyroscopic couple** occurs at this same instant:



  $$C_{\max} = I\,\omega\,\omega_{r,\max} = I\,\omega\,\theta_0\left(\frac{2\pi}{T_r}\right)$$
- As with pitching, this couple **vanishes** at the two extreme roll positions (maximum roll to either side), where $\omega_r$ momentarily reaches zero as the ship reverses its rolling direction, and the couple **reverses direction** each half-cycle of the rolling motion.

### Practical Significance: Most Marine Machinery Uses Fore-and-Aft Shafts

**Key Points**

- **[Inference]** Because the majority of marine main propulsion machinery (main engines, turbines, and propeller shafting) is conventionally mounted with the spin axis running **fore-and-aft** (Case 1 above) to align directly with the propeller shaft and hull centerline, pure rolling motion for this common, dominant configuration typically produces **negligible or zero** gyroscopic couple from rolling alone — the more practically significant gyroscopic disturbance for such fore-and-aft-mounted machinery instead arises from **pitching** (as previously covered) and from **combined rolling with simultaneous turning**, rather than from rolling considered in isolation.
- Rolling **does** become gyroscopically significant when it occurs **simultaneously with a ship turn (yawing)**, since the combination of the ship's yaw angular velocity (from steering) and its roll angle can force additional precession of a fore-and-aft-mounted rotor's spin axis beyond what either motion alone would produce — this combined-motion scenario is generally treated as a distinct, more complex case building on the individual single-motion analyses (pitching, rolling, and pure turning) established separately.
- **[Unverified]** Whether any specific rolling-induced gyroscopic couple is significant for a given vessel depends on that vessel's specific machinery orientation, rotor inertia, and expected sea-state/rolling characteristics, and should be assessed against the specific ship's actual configuration rather than assumed generically from the common fore-and-aft convention alone.

### Worked Example (Transversely-Mounted Auxiliary Rotor)

**Example**

A ship carries an auxiliary turbo-generator with its rotor spin axis mounted **transversely** (athwartship), having mass moment of inertia $I = 180$ kg·m², spinning at $N = 3000$ rpm. The ship rolls with amplitude $\theta_0 = 12°$ and rolling period $T_r = 12$ seconds.

**Step 1 — Spin angular velocity:**

$$\omega = \frac{2\pi \times 3000}{60} = 314.2 \text{ rad/s}$$

**Step 2 — Roll amplitude in radians:**

$$\theta_0 = 12° \times \frac{\pi}{180} = 0.2094 \text{ rad}$$

**Step 3 — Maximum angular velocity of rolling:**

$$\omega_{r,\max} = \theta_0 \times \frac{2\pi}{T_r} = 0.2094 \times \frac{2\pi}{12} \approx 0.1097 \text{ rad/s}$$

**Step 4 — Maximum gyroscopic couple:**

$$C_{\max} = I\,\omega\,\omega_{r,\max} = 180 \times 314.2 \times 0.1097 \approx 6203 \text{ N·m}$$

**Output**

This transversely-mounted turbo-generator experiences a maximum gyroscopic couple of approximately **6203 N·m** about the ship's transverse (pitching) axis at the instant the ship passes through its upright position during rolling — this couple would tend to momentarily pitch the ship (bow up or down, depending on rotor spin direction and roll direction at that instant), a direct consequence of the rotor's transverse mounting orientation being fully exposed to rolling-induced precession, in contrast to a fore-and-aft-mounted main propulsion rotor, which would experience essentially no such couple from rolling alone.

### Rotor Orientation Comparison Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 320">
<text x="80" y="20" font-size="14" font-weight="bold">Rotor Orientation vs Rolling-Induced Couple (svg_diagram)</text>


<text x="40" y="50" font-size="11" font-weight="bold">Case 1: Fore-aft spin axis</text>

<path d="M 60,120 Q 60,100 90,100 L 200,100 Q 230,100 230,120 L 230,140 Q 230,160 200,160 L 90,160 Q 60,160 60,140 Z" fill="none" stroke="black" stroke-width="1.5" />

<line x1="50" y1="130" x2="240" y2="130" stroke="`#1f77b4`" stroke-width="3" />

<text x="70" y="185" font-size="9" fill="`#1f77b4`">Spin axis || roll axis</text>

<text x="70" y="200" font-size="9">Rolling: NO gyroscopic couple</text>



<text x="300" y="50" font-size="11" font-weight="bold">Case 2: Transverse spin axis</text>

<path d="M 320,120 Q 320,100 350,100 L 460,100 Q 490,100 490,120 L 490,140 Q 490,160 460,160 L 350,160 Q 320,160 320,140 Z" fill="none" stroke="black" stroke-width="1.5" />

<line x1="405" y1="80" x2="405" y2="180" stroke="`#d62728`" stroke-width="3" />

<text x="330" y="200" font-size="9" fill="`#d62728`">Spin axis perpendicular to roll axis</text>

<text x="330" y="215" font-size="9">Rolling: couple produced (pitches ship)</text>

</svg>

### Analysis Flow

```mermaid
flowchart TD
    A[Determine rotor spin axis orientation relative to ship axes] --> B{Spin axis fore-and-aft, or transverse?}
    B -->|Fore-and-aft| C[Rolling occurs about same axis as spin: no forced precession]
    C --> D[Gyroscopic couple from rolling alone = zero]
    B -->|Transverse| E[Rolling forces precession of spin axis]
    E --> F[Compute omega_r = theta0 times 2pi/Tr times cos term]
    F --> G[Maximum omega_r at upright position]
    G --> H[Compute C = I times omega times omega_r]
    H --> I[Couple acts about transverse axis: tends to pitch the ship]
    D --> J[Consider combined rolling plus turning for fore-aft rotors instead]
    I --> K[Couple reverses direction each half roll cycle]
```

### Practical Considerations

- **[Inference]** The stark difference between Case 1 (no couple) and Case 2 (couple present) for rolling motion, depending entirely on rotor orientation, illustrates a broader principle in gyroscopic analysis: the practical significance of any ship motion (pitching, rolling, or yawing) for gyroscopic disturbance purposes depends fundamentally on the specific **relative orientation** between that motion's rotation axis and the rotor's spin axis, not on the motion's amplitude or frequency alone — a large-amplitude motion about an axis parallel to the spin axis produces no couple, while even a modest-amplitude motion about a perpendicular axis can produce a substantial couple.
- Because most primary marine propulsion machinery is fore-and-aft mounted (Case 1), the rolling-alone gyroscopic couple is often considered a secondary concern compared to pitching-induced and combined rolling-turning effects for main propulsion shafting; however, auxiliary machinery with different mounting orientations (as in the worked example) can still experience significant rolling-induced couples and should be assessed individually based on their actual installed orientation.
- **[Unverified]** The exact combined-motion analysis for simultaneous rolling and turning (mentioned as a more complex scenario building on the individual single-axis cases) involves superposition of the relevant angular velocity components and is sensitive to the specific relative phase and magnitude of the two motions; a precise treatment of this combined case should be developed from the underlying vector cross-product formulation rather than by simply adding the individual single-motion couple magnitudes.
- As with the pitching case, the maximum couple from rolling coincides with the ship's **upright (level) position** (maximum angular velocity), while the couple vanishes at the extreme roll angles — this consistent pattern (peak couple at the mean/level position of the oscillatory ship motion) is a recurring feature across all the sinusoidal-motion gyroscopic ship analyses.

### Next Steps

- Gyroscopic couple and precessional motion (foundational relationship applied here)
- Effect of gyroscopic couple on ship pitching (companion analysis for fore-and-aft rotors)
- Effect of gyroscopic couple on ship steering (turning)
- Combined rolling and turning gyroscopic effects
- Gyroscopic effects on aircraft during turning maneuvers