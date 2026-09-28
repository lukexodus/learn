## Self-locking and overhauling screws

### Definition and Physical Basis

A power screw is **self-locking** when it cannot be back-driven by an axial load alone — that is, no amount of axial force applied to the nut (or screw) will cause it to rotate and retract, absent an externally applied torque. An **overhauling** screw is the opposite case: the axial load is sufficient to rotate the screw/nut assembly on its own, meaning the mechanism will "run away" if not restrained.

The distinction arises from the balance between the useful (gravity/load-driven) component of force acting along the helix and the resisting friction force. This is the same physics that governs whether an inclined plane holds a block in place or lets it slide.

### Governing Condition

For a square-thread power screw with lead angle $\lambda$ and friction coefficient $\mu$, the screw is self-locking when:

$$\mu \geq \tan\lambda$$

Equivalently, self-locking holds when the **friction angle** $\phi = \arctan(\mu)$ is greater than or equal to the lead angle:

$$\phi \geq \lambda$$

If $\mu < \tan\lambda$ (i.e., $\phi < \lambda$), the screw overhauls.

**Derivation context:** the torque required to lower a load $W$ (i.e., to back-drive the screw under the load) for a square thread is:

$$T_{\text{lower}} = \frac{W d_m}{2}\left(\frac{\mu \pi d_m - L\cos\alpha_n}{\pi d_m + \mu L \cos\alpha_n}\right)$$

where $d_m$ is the mean thread diameter, $L$ is the lead, and $\alpha_n$ is the thread's normal pressure angle (zero for square threads, so $\cos\alpha_n = 1$). This is the general form; the self-locking criterion above is the condition under which $T_{\text{lower}} \geq 0$ — meaning positive torque input is required to lower the load, rather than the load lowering itself.

- If $T_{\text{lower}} > 0$: torque must be applied even to *lower* the load → self-locking.
- If $T_{\text{lower}} < 0$: the load lowers itself and would accelerate without restraint → overhauling.
- If $T_{\text{lower}} = 0$: the screw is at the borderline (self-locking margin is zero).

For **Acme or trapezoidal threads**, the pressure angle $\alpha_n$ modifies the effective friction term. The general condition becomes:

$$\mu \sec\alpha_n \geq \tan\lambda$$

This shows that a nonzero thread angle *increases* the effective friction contribution (via the $\sec\alpha_n$ factor, since $\sec\alpha_n > 1$), making Acme threads more prone to self-locking than square threads for the same $\mu$ and $\lambda$ — one reason Acme threads are common in manually operated leadscrews (e.g., vises, jacks) despite the extra friction loss.

### Lead Angle Relationship

The lead angle is defined by:

$$\tan\lambda = \frac{L}{\pi d_m}$$

Since $L$ is fixed by the number of thread starts and pitch ($L = n \cdot p$ for $n$ starts), self-locking behavior is directly tunable through:

- **Pitch** (finer pitch → smaller $L$ → smaller $\lambda$ → more likely self-locking)
- **Number of starts** (multi-start threads increase $L$ for a given pitch, raising $\lambda$ and pushing toward overhauling)
- **Mean diameter** (larger $d_m$ for fixed $L$ reduces $\lambda$)

### Efficiency Connection

Self-locking and mechanical efficiency are inversely linked. The efficiency of a power screw raising a load is:

$$e = \frac{T_{\text{ideal}}}{T_{\text{actual}}} = \frac{\tan\lambda}{\tan(\lambda + \phi)}$$

[Inference] As a consequence of the self-locking condition $\phi \geq \lambda$, it can be shown algebraically that self-locking screws have efficiency $e \leq 0.5$ (50%) when friction fully accounts for the locking margin. This is a widely cited design heuristic: **a power screw with efficiency greater than 50% cannot be self-locking**, and screws intended to hold load without a brake (jacks, clamps, vises) are deliberately designed with low lead angles and correspondingly low efficiency, trading energy efficiency for holding safety.

### Worked Example

A single-start square-thread screw has mean diameter $d_m = 25\text{ mm}$, lead $L = 5\text{ mm}$, and the collar/thread friction coefficient is $\mu = 0.15$.

**Step 1 — Lead angle:**

$$\tan\lambda = \frac{L}{\pi d_m} = \frac{5}{\pi(25)} = 0.0637 \Rightarrow \lambda = 3.64°$$

**Step 2 — Friction angle:**

$$\phi = \arctan(0.15) = 8.53°$$

**Step 3 — Compare:**

Since $\phi (8.53°) > \lambda (3.64°)$, the screw is **self-locking**. This screw is safe to use in a jack or clamp application without requiring a secondary brake to prevent the load from driving it backward.

**Contrast case:** if the same screw used a 4-start thread with $L = 20\text{ mm}$:

$$\tan\lambda = \frac{20}{\pi(25)} = 0.255 \Rightarrow \lambda = 14.3°$$

Now $\lambda (14.3°) > \phi (8.53°)$, so the screw **overhauls** — applicable to fast-traverse leadscrews (e.g., machine tool feed screws) where high efficiency and speed are desired over holding capability, but where a separate holding brake or motor detent must be added if the mechanism must stay in position under load.

### Design Implications

| Application | Desired Behavior | Typical Design Choice |
| --- | --- | --- |
| Screw jack, C-clamp, vise | Self-locking | Single-start, coarse-ish pitch relative to diameter, moderate-to-high $\mu$ (often unlubricated or dry steel-on-bronze) |
| Ball screw linear actuator | Overhauling (usually) | Multi-start or high lead, very low $\mu$ (rolling contact, $\mu \approx 0.01$–$0.02$); requires motor brake or worm-gear stage to hold position |
| Machine tool feed screw | Overhauling, high efficiency | Multi-start Acme or ball screw; relies on drive motor holding torque, not thread friction |

[Unverified] Actual friction coefficients depend heavily on lubrication state, surface finish, material pairing, and wear history, so the self-locking margin computed from nominal $\mu$ values should be treated as a design estimate rather than a guaranteed field behavior; systems near the borderline ($\phi \approx \lambda$) are especially sensitive to lubrication changes over the equipment's service life.

### Illustration — Force Balance on the Thread Helix

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" font-family="sans-serif">
<text x="320" y="28" text-anchor="middle" font-size="17" font-weight="bold">Self-Locking vs. Overhauling Thread (svg_diagram)</text>

<g>
<text x="150" y="55" text-anchor="middle" font-size="14" font-weight="bold">Self-Locking (φ ≥ λ)</text>
<line x1="60" y1="330" x2="260" y2="330" stroke="#333" stroke-width="2" />
<line x1="60" y1="330" x2="60" y2="90" stroke="#333" stroke-width="2" />

<polygon points="60,330 260,330 260,150" fill="#dde8f5" stroke="#2b5d8a" stroke-width="2" />
<text x="150" y="350" text-anchor="middle" font-size="12">Unrolled helix (large λ base)</text>

<path d="M 100 330 A 40 40 0 0 0 92 292" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="112" y="308" font-size="12" fill="#c0392b">λ small</text>

<path d="M 240 210 A 60 60 0 0 1 210 155" fill="none" stroke="#1a7a3c" stroke-width="2" stroke-dasharray="4,2" />
<text x="200" y="180" font-size="12" fill="#1a7a3c">φ (friction angle)</text>

<line x1="230" y1="170" x2="230" y2="230" stroke="#222" stroke-width="2" marker-end="url(#arrow1)" />
<text x="245" y="205" font-size="12">W</text>
<text x="150" y="380" text-anchor="middle" font-size="12" fill="#1a7a3c">Load stays put without torque</text>
</g>

<g>
<text x="480" y="55" text-anchor="middle" font-size="14" font-weight="bold">Overhauling (λ &gt; φ)</text>
<line x1="390" y1="330" x2="590" y2="330" stroke="#333" stroke-width="2" />
<line x1="390" y1="330" x2="390" y2="90" stroke="#333" stroke-width="2" />
<polygon points="390,330 590,330 590,110" fill="#f5e0d8" stroke="#a84300" stroke-width="2" />
<text x="480" y="350" text-anchor="middle" font-size="12">Unrolled helix (steep λ)</text>
<path d="M 430 330 A 55 55 0 0 0 405 270" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="440" y="295" font-size="12" fill="#c0392b">λ large</text>
<path d="M 560 190 A 40 40 0 0 1 540 155" fill="none" stroke="#1a7a3c" stroke-width="2" stroke-dasharray="4,2" />
<text x="500" y="170" font-size="12" fill="#1a7a3c">φ (friction angle)</text>
<line x1="560" y1="150" x2="560" y2="210" stroke="#222" stroke-width="2" marker-end="url(#arrow2)" />
<text x="575" y="185" font-size="12">W</text>

<line x1="560" y1="210" x2="500" y2="270" stroke="#a84300" stroke-width="2" stroke-dasharray="3,2" marker-end="url(#arrow3)" />
<text x="480" y="380" text-anchor="middle" font-size="12" fill="#a84300">Load back-drives screw unrestrained</text>
</g>
</svg>

### Decision Logic Flow

```mermaid
flowchart TD
    A[Compute lead angle λ = arctan(L / πd_m)] --> B[Compute friction angle φ = arctan(μ), adjusted by secα_n for non-square threads]
    B --> C{Is φ ≥ λ ?}
    C -->|Yes| D[Self-locking: screw holds load without applied torque]
    C -->|No| E[Overhauling: load back-drives screw, requires external brake/detent]
    D --> F[Suitable for jacks, clamps, vises]
    E --> G[Suitable for high-speed feed screws, linear actuators with motor holding torque]
```

**Related Topics**

- Power screw torque equations (raising vs. lowering torque derivation)
- Mechanical efficiency of square, Acme, and buttress threads
- Collar friction contribution to total screw torque
- Ball screws and recirculating ball mechanisms (rolling vs. sliding friction)
- Worm gear self-locking (analogous helix/friction-angle criterion)
- Coefficient of friction selection for threaded fasteners (lubricated vs. dry)