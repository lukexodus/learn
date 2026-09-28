## Metal Sheet Stacking and Thin-Substrate Applications


### Problem Definition

Thin ferrous sheets present a distinct constraint set for magnetic gripping beyond the general ferrous/non-ferrous split: below a critical thickness, a single sheet cannot fully contain the gripper's magnetic flux, and the surplus flux penetrates through to grip adjacent sheets underneath. This produces two related failure modes in stacked/sheet-handling automation:

1. **Force derating** — the top sheet alone does not present enough ferrous cross-section to reach the gripper's rated holding force.
2. **Double-blank lifting** — flux penetrating the first sheet magnetically couples to a second (or third) sheet beneath it, causing multiple sheets to lift together when only one was intended.

### Magnetic Circuit Behavior in Thin Sheets

A gripper's rated force assumes the workpiece thickness is sufficient to carry the full flux density $B$ without saturating. Below the manufacturer's specified saturation thickness (commonly in the 1–3 mm range for compact holding magnets, higher for large lifting magnets), the sheet's cross-section reaches magnetic saturation and additional flux leaks beyond it — through the air gap into whatever ferrous material is next in the stack.

$$F(t) \approx F_{rated} \cdot \min\left(1, \frac{t}{t_{sat}}\right)^2$$

where $t$ is actual sheet thickness and $t_{sat}$ is the manufacturer's saturation thickness for that gripper geometry. [Inference: this quadratic approximation is a simplified engineering model; actual derating curves are gripper-specific and published by manufacturers as empirical tables rather than closed-form equations.]

### Key Points

- **Saturation thickness is gripper-geometry-dependent**: pole spacing, magnet size, and coil/permanent-magnet strength all shift $t_{sat}$; there is no single universal threshold across vendors.
- **Sheet coating and interleaving oil**: oil film and anti-rust coatings between stacked sheets reduce inter-sheet friction, which compounds double-blank risk — even where flux coupling is weak, a "hitchhiking" bottom sheet held only by adhesion/friction to the top sheet can separate mid-transfer.
- **Non-uniform stack adhesion**: sheets are rarely perfectly flat; localized air gaps from waviness or burrs at cut edges cause inconsistent inter-sheet force, making double-blank events probabilistic rather than deterministic.
- **Demagnetization requirement**: after handling, thin sheets often carry residual magnetization sufficient to attract loose ferrous debris (weld spatter, filings) in downstream operations — a degaussing step is standard practice in press-line and laser-cutting cells.

### Standard Mitigations

**Key Points — Double-Blank Prevention Techniques:**

- **Pole segmentation / reduced pole area**: using an array of smaller, more numerous poles instead of few large ones concentrates flux more locally, reducing the flux available to penetrate into the second sheet.
- **Switchable (electropermanent) magnets with force staging**: ramping magnetization in controlled stages allows a brief "shake" or edge-lift test to detect whether more than one sheet is engaged before full transfer.
- **Sheet separators / air-blowoff edges**: mechanical or pneumatic separation at the stack edge introduces a physical air gap that breaks weak inter-sheet magnetic/friction coupling before the gripper engages.
- **Double-blank detection sensors**: dedicated sensor technologies (through-beam, ultrasonic thickness, or capacitive) mounted at the feed line independently verify single-sheet thickness, decoupling detection from the gripper's own force response.
- **Force-feedback confirmation**: instrumented grippers monitoring actual lift current/force against the expected single-sheet signature can flag anomalous readings consistent with a double pick.

### Example

A press-feed line handles 0.7 mm electrical steel laminations, stacked with a thin oil interleave, using an electropermanent lifting magnet rated for 1.5 mm saturation thickness.

- At 0.7 mm, the sheet is well below $t_{sat}$; nameplate force does not apply, and the derated force must be read from the manufacturer's thin-sheet table, not calculated from the general steel-lifting spec.
- Flux readily penetrates into sheet 2 of the stack, especially where oil interleave has reduced sheet-to-sheet air gap. The line therefore adds pneumatic edge-blow separation immediately before pickup and a through-beam double-blank sensor immediately after — the magnet's own current draw is not used as the sole verification signal, since force-feedback alone can miss marginal double-picks caused by oil-film adhesion rather than magnetic coupling.

### Non-Ferrous Thin Substrates

Thin non-ferrous sheet (aluminum foil-gauge stock, thin polymer film, thin composite laminate) shares the general non-ferrous constraint — magnetic gripping is not viable regardless of thickness — but introduces its own thin-substrate handling issues under vacuum or electroadhesive tooling:

- **Vacuum deflection/wrinkling**: thin, low-stiffness sheet can deform or wrinkle under concentrated vacuum cup suction, requiring distributed low-force cup arrays rather than few high-force cups.
- **Electroadhesive pad conformance**: thin, flexible substrates conform well to electroadhesive pads, generally improving contact area and holding force relative to rigid thick parts — this is a favorable interaction, in contrast to the ferrous case where thinness is a liability.

### Diagram: Thin-Sheet Flux Penetration and Double-Blank Path (svg_diagram)

<svg viewBox="0 0 700 380" xmlns="http://www.w3.org/2000/svg">
<title>Thin-Sheet Flux Penetration and Double-Blank Path (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff"/>
<rect x="250" y="30" width="200" height="45" rx="4" fill="#d9d9d9" stroke="#333" stroke-width="2"/>
<text x="350" y="58" font-size="16" text-anchor="middle" font-family="sans-serif">Magnetic Gripper (Pole Face)</text>
<line x1="350" y1="75" x2="350" y2="95" stroke="#333" stroke-width="2"/>
<rect x="220" y="95" width="260" height="18" fill="#8899aa" stroke="#333" stroke-width="1.5"/>
<text x="500" y="109" font-size="13" font-family="sans-serif">Sheet 1 (t &lt; t_sat)</text>
<rect x="220" y="118" width="260" height="18" fill="#aabbcc" stroke="#333" stroke-width="1.5" stroke-dasharray="4,2"/>
<text x="500" y="132" font-size="13" font-family="sans-serif">Sheet 2 (unintended pickup)</text>
<rect x="220" y="141" width="260" height="18" fill="#dde3ea" stroke="#333" stroke-width="1"/>
<text x="500" y="155" font-size="13" font-family="sans-serif">Sheet 3 (stack, unaffected)</text>
<path d="M 260 95 C 260 75, 280 70, 300 95" fill="none" stroke="#c0392b" stroke-width="2"/>
<path d="M 340 95 C 340 75, 360 70, 380 95" fill="none" stroke="#c0392b" stroke-width="2"/>
<path d="M 265 113 C 265 100, 285 100, 305 113" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="3,2"/>
<path d="M 345 113 C 345 100, 365 100, 385 113" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="3,2"/>
<text x="70" y="105" font-size="12" font-family="sans-serif" fill="#c0392b">Contained flux</text>
<text x="70" y="125" font-size="12" font-family="sans-serif" fill="#c0392b">Leaked flux</text>
<text x="40" y="220" font-size="13" font-family="sans-serif" font-weight="bold">Mitigation zone:</text>
<rect x="40" y="235" width="180" height="30" rx="4" fill="#eef5ee" stroke="#2d6a2d" stroke-width="1.5"/>
<text x="130" y="255" font-size="12" text-anchor="middle" font-family="sans-serif">Pneumatic edge separation</text>
<rect x="240" y="235" width="200" height="30" rx="4" fill="#eef5ee" stroke="#2d6a2d" stroke-width="1.5"/>
<text x="340" y="255" font-size="12" text-anchor="middle" font-family="sans-serif">Through-beam blank sensor</text>
<rect x="460" y="235" width="200" height="30" rx="4" fill="#eef5ee" stroke="#2d6a2d" stroke-width="1.5"/>
<text x="560" y="255" font-size="12" text-anchor="middle" font-family="sans-serif">Force-feedback verification</text>
<line x1="130" y1="235" x2="260" y2" stroke="none"/>
</svg>

### Related Topics

- Electropermanent magnet staged-force control and pickup verification cycles
- Through-beam and capacitive double-blank sensor integration in press-feed automation
- Vacuum cup array sizing for low-stiffness thin-film substrates
- Degaussing procedures for laminated electrical steel stacks
- Electroadhesive pad conformance on flexible non-ferrous substrates
- Sheet-metal destacking magazine and separator conveyor design