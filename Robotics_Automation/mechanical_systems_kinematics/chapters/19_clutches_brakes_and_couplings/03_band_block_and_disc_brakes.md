## Band, block, and disc brakes


### Overview

Brakes convert kinetic energy of a rotating (or translating) system into heat via controlled friction, distinguishing them from clutches primarily by function rather than mechanism: a brake connects a moving member to a stationary frame to decelerate or hold it, whereas a clutch connects two independently rotating members. Band, block, and disc brakes represent three distinct geometric approaches to generating this friction torque, each with characteristic self-energizing behavior, torque capacity equations, and application domains.

### Band Brakes

**Geometry:** a flexible steel band (often lined with friction material) wraps partially or fully around a rotating drum. One end of the band is anchored to a fixed pivot; the other end is connected to an actuating lever, which applies tension to tighten the band against the drum when the brake is engaged.

**Governing relation — belt friction (capstan) equation:**

The tension ratio between the tight side ($T_1$, the side approached by drum rotation) and slack side ($T_2$) of the band follows the same exponential relation as belt friction on a pulley:

$$\frac{T_1}{T_2} = e^{\mu\theta}$$

where $\mu$ is the friction coefficient between band and drum, and $\theta$ is the total wrap angle in radians.

**Braking torque:**

$$T_b = (T_1 - T_2) r$$

where $r$ is the drum radius. Combining with the capstan relation:

$$T_b = T_2\left(e^{\mu\theta} - 1\right) r$$

**Self-energizing (differential) band brakes:** the direction of drum rotation relative to which end of the band is the "tight" (anchored) side determines whether the brake is **self-energizing** (rotation helps tighten the band, requiring less actuating force) or **self-de-energizing** (rotation works against the band, requiring more actuating force). This asymmetry means band brakes exhibit markedly different actuating force requirements depending on rotation direction — an important design consideration for reversible drives, and the reason some band brake designs use a **differential band arrangement** (both ends connected to the actuating lever at different effective moment arms) to reduce this direction-sensitivity.

**Worked example:** A band brake has drum radius $r = 150\text{ mm}$, wrap angle $\theta = 270° = 4.712\text{ rad}$, and $\mu = 0.25$ (dry band-on-drum). The slack-side tension is held at $T_2 = 200\text{ N}$ by the actuating lever.

$$\frac{T_1}{T_2} = e^{(0.25)(4.712)} = e^{1.178} = 3.248$$



$$T_1 = 3.248 \times 200 = 649.6\text{ N}$$



$$T_b = (649.6 - 200)(0.150) = 449.6 \times 0.150 = 67.4\text{ N·m}$$

### Block (Shoe) Brakes

**Geometry:** a single rigid friction block (shoe) is pressed radially against the outer surface of a rotating drum by a lever mechanism, typically pivoted so that the actuating force $F$ at the lever end is amplified or reduced by a lever-arm ratio before reaching the normal force $N$ at the block.

**Short-shoe approximation:** when the block's angular contact extent is small (conventionally under about 40°–45° of wrap), pressure is assumed uniform across the block face, and the analysis reduces to a simple lever-and-friction-force balance:

$$T_b = \mu N r$$

where $N$ is the normal force between block and drum, related to the actuating force $F$ through the lever geometry (moment balance about the lever pivot).

**Self-energizing block brakes:** as with band brakes, the position of the lever pivot relative to the friction force direction determines whether the brake is self-energizing. If the friction force at the block, when drum rotation is in the "engaging" direction, creates a moment about the pivot that *adds to* the actuating force's moment, the brake is self-energizing (requiring less input force, and if the self-energizing moment equals or exceeds the required holding moment, the brake becomes **self-locking**, seizing without release — an important failure mode to design against in shoe brake lever geometry).

**Long-shoe (extended) analysis:** for wrap angles exceeding the short-shoe approximation's validity, pressure distribution across the block is no longer uniform and must be modeled as varying with angular position (commonly approximated as proportional to $\sin\theta$ from the block's leading edge), requiring integration over the contact arc to determine total normal force and friction torque — this is the standard approach for drum brake shoe design in automotive applications.

### Disc Brakes

**Geometry:** one or more friction pads are pressed axially against a flat rotating disc (rotor) by a caliper, typically hydraulically actuated. This is geometrically identical to the disc clutch analyzed under friction clutch torque capacity, refresher: the disc clutch torque equations (uniform pressure and uniform wear models) apply directly to disc brakes, since both are annular friction-pad-on-disc contacts differing only in that one member (the caliper/pad carrier) is stationary rather than rotating.

**Torque capacity (uniform wear model, per pad pair):**

$$T_b = \mu F (r_o + r_i)/2$$

adjusted for the actual pad contact geometry (disc brake pads are typically a partial annular segment rather than a full annulus, so the effective $r_o$, $r_i$, and contact area reflect the pad's actual dimensions rather than a full 360° disc).

**Key advantages over band/block (drum-type) brakes:**

- **No self-energizing effect** (with symmetric caliper actuation): torque output is proportional to actuation force regardless of rotation direction, giving predictable, direction-independent braking response — a significant safety advantage over self-energizing drum designs whose torque output varies with rotation direction.
- **Better heat dissipation:** the open disc geometry exposes a larger surface area to convective cooling than an enclosed drum, reducing brake fade under sustained or repeated heavy braking.
- **Simpler wear compensation:** as pads wear, the required actuation travel increases only modestly and is typically self-compensating in modern caliper designs (via automatic slack adjusters), whereas drum brake geometries can experience larger performance shifts with lining wear.

[Inference] These are the standard reasons disc brakes have displaced drum (band/block-type) brakes in most modern automotive front-axle and high-performance applications, though drum brakes remain common on rear axles and in some industrial/hoist applications where their inherent self-energizing effect is desirable for achieving high braking torque from a small actuation force, and where the trade-off in fade resistance is less critical (e.g., a parking/holding brake function rather than repeated dynamic braking).

### Comparative Summary

| Feature | Band Brake | Block (Shoe) Brake | Disc Brake |
| --- | --- | --- | --- |
| Governing equation basis | Capstan/belt friction ($e^{\mu\theta}$) | Lever moment balance, $T_b = \mu N r$ | Annular pad torque (clutch-analogous) |
| Self-energizing behavior | Strongly direction-dependent | Direction-dependent, self-locking risk possible | None (with symmetric caliper) |
| Heat dissipation | Moderate (partial drum enclosure) | Limited (enclosed drum) | High (open disc, better convection) |
| Typical application | Hoists, winches, some industrial drives | Automotive drum brakes (older/rear axle), industrial machinery | Automotive front/all-axle, aircraft, high-performance braking |
| Wear compensation | Manual adjustment typically required | Manual or mechanical self-adjusters | Automatic (hydraulic caliper self-adjust) common |

### Worked Example — Block Brake Actuating Force

A short-shoe block brake must generate braking torque $T_b = 80\text{ N·m}$ on a drum of radius $r = 120\text{ mm}$, with lining $\mu = 0.35$.

**Step 1 — Required normal force:**

$$N = \frac{T_b}{\mu r} = \frac{80}{(0.35)(0.120)} = 1{,}905\text{ N}$$

**Step 2 — Actuating force** (given a lever with pivot-to-block distance $a = 200\text{ mm}$ and pivot-to-input distance $b = 500\text{ mm}$, non-self-energizing configuration, simple moment balance $F \cdot b = N \cdot a$):

$$F = \frac{N \cdot a}{b} = \frac{1905 \times 0.200}{0.500} = 762\text{ N}$$

[Inference] This example uses a simplified non-self-energizing lever ratio for clarity; a self-energizing geometry would reduce the required $F$ further (potentially substantially), and the exact reduction depends on the specific pivot geometry and friction force line of action, which must be evaluated case-by-case using the moment balance about the actual pivot location.

### Illustration — Band, Block, and Disc Brake Geometries

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Band, Block, and Disc Brake Geometry (svg_diagram)</text>

<g>
<text x="105" y="55" text-anchor="middle" font-size="13" font-weight="bold">Band Brake</text>
<circle cx="105" cy="160" r="60" fill="#cfd8dc" stroke="#333" stroke-width="2" />
<path d="M 55 130 A 60 60 0 1 1 65 205" fill="none" stroke="#a84300" stroke-width="6" />
<line x1="55" y1="130" x2="30" y2="100" stroke="#333" stroke-width="2" marker-end="url(#barr1)" />
<text x="20" y="90" font-size="10">T1 (tight)</text>
<line x1="65" y1="205" x2="40" y2="240" stroke="#333" stroke-width="2" marker-end="url(#barr2)" />
<text x="15" y="255" font-size="10">T2 (slack)</text>
</g>

<g>
<text x="320" y="55" text-anchor="middle" font-size="13" font-weight="bold">Block Brake</text>
<circle cx="320" cy="160" r="55" fill="#cfd8dc" stroke="#333" stroke-width="2" />
<rect x="290" y="95" width="60" height="25" fill="#ffcc80" stroke="#a84300" stroke-width="2" />
<line x1="320" y1="95" x2="320" y2="60" stroke="#333" stroke-width="2" marker-end="url(#barr3)" />
<text x="330" y="75" font-size="10">N (radial)</text>
<line x1="380" y1="140" x2="420" y2="120" stroke="#333" stroke-width="2" />
<circle cx="380" cy="140" r="4" fill="#333" />
<text x="425" y="118" font-size="10">pivot / lever</text>
</g>

<g>
<text x="530" y="55" text-anchor="middle" font-size="13" font-weight="bold">Disc Brake</text>
<circle cx="530" cy="160" r="55" fill="#dde8f5" stroke="#2b5d8a" stroke-width="2" />
<circle cx="530" cy="160" r="20" fill="#eceff1" stroke="#2b5d8a" />
<rect x="500" y="120" width="16" height="35" fill="#ffcc80" stroke="#a84300" stroke-width="2" />
<rect x="544" y="120" width="16" height="35" fill="#ffcc80" stroke="#a84300" stroke-width="2" />
<line x1="508" y1="120" x2="508" y2="95" stroke="#333" stroke-width="2" marker-end="url(#barr4)" />
<line x1="552" y1="120" x2="552" y2="95" stroke="#333" stroke-width="2" marker-end="url(#barr4)" />
<text x="530" y="85" text-anchor="middle" font-size="10">F (axial, both sides)</text>
</g>
</svg>

### Brake Type Selection Flow

```mermaid
flowchart TD
    A[Determine braking torque, actuation force limit, and duty cycle] --> B{Rotation direction fixed and self-energizing benefit desired?}
    B -->|Yes| C[Consider band or block brake: check self-locking risk in geometry]
    B -->|No, direction-independent response required| D[Select disc brake]
    C --> E{Wrap angle large, flexible band feasible?}
    E -->|Yes| F[Band brake: apply capstan equation for T1/T2]
    E -->|No, rigid shoe preferred| G[Block brake: short-shoe or long-shoe analysis]
    D --> H[Apply disc clutch-analogous torque equation, uniform wear model]
    F --> I[Verify heat dissipation and wear adjustment mechanism]
    G --> I
    H --> I
```

**Related Topics**

- Belt friction (capstan) equation derivation and wrap-angle effects
- Self-energizing and self-locking behavior in lever-actuated brakes
- Disc clutch uniform pressure vs. uniform wear torque theory
- Brake fade, thermal capacity, and duty-cycle rating
- Long-shoe drum brake pressure distribution analysis
- Automatic slack adjusters and wear compensation mechanisms