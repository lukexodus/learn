## Thermal Comfort and Climate Stress

### Definition and Scope

Thermal comfort is the condition of mind that expresses satisfaction with the thermal environment, assessed by subjective evaluation (ASHRAE 55). Climate stress refers to physiological and cognitive strain imposed on the body when heat exchange with the environment pushes core temperature regulation outside normal homeostatic bounds. The two concepts sit on a continuum: thermal discomfort is a perceptual/productivity issue, while climate stress (heat or cold stress) is a physiological safety issue with injury and mortality risk.

### Heat Balance Equation

The human body's thermal state is governed by the heat balance equation:

$$S = M - W \pm C \pm R - E$$

Where:

- $S$ = rate of body heat storage (target: $S=0$ for equilibrium)
- $M$ = metabolic heat production
- $W$ = external work performed
- $C$ = convective heat exchange
- $R$ = radiative heat exchange
- $E$ = evaporative heat loss

When $S > 0$ persistently, core temperature rises, leading toward heat strain. When $S < 0$, the body cools toward cold strain.

### Key Environmental Parameters

Six factors determine thermal sensation, four environmental and two personal:

**Key Points**

- **Air temperature ($T_a$)** — dry-bulb temperature, primary driver of convective exchange
- **Mean radiant temperature (MRT)** — average temperature of surrounding surfaces; dominates near furnaces, windows, or cold walls
- **Air velocity ($v$)** — affects convective and evaporative heat transfer coefficients
- **Relative humidity (RH)** — governs evaporative cooling capacity of sweat
- **Clothing insulation (clo)** — 1 clo ≈ 0.155 m²·K/W, a business suit
- **Metabolic rate (met)** — 1 met ≈ 58.2 W/m², seated quiet activity

### Thermal Comfort Indices

#### Predicted Mean Vote (PMV) and PPD

Fanger's PMV model predicts the mean thermal sensation vote of a large population on the ASE 7-point scale (−3 cold to +3 hot). PMV is computed from the heat balance equation combined with empirical comfort regression, incorporating all six comfort parameters. Predicted Percentage Dissatisfied (PPD) is derived from PMV:

$$PPD = 100 - 95 \cdot \exp\left(-0.03353 \cdot PMV^4 - 0.2179 \cdot PMV^2\right)$$

ASHRAE 55 and ISO 7730 recommend design targets of $-0.5 \leq PMV \leq +0.5$, corresponding to PPD ≤ 10%. Even at PMV = 0 (neutral), PPD never reaches zero — approximately 5% of occupants remain dissatisfied due to individual physiological variation. [Inference: exact PPD floor depends on population sampling assumptions in Fanger's original dataset.]

#### Wet Bulb Globe Temperature (WBGT)

WBGT is the standard occupational heat stress index (ISO 7243, NIOSH, ACGIH TLVs):

$$WBGT_{outdoor} = 0.7T_{nwb} + 0.2T_g + 0.1T_a$$



$$WBGT_{indoor} = 0.7T_{nwb} + 0.3T_g$$

Where $T_{nwb}$ = natural wet-bulb temperature, $T_g$ = black globe temperature, $T_a$ = dry-bulb air temperature. WBGT integrates humidity, radiant heat, and air movement into a single actionable metric, compared against ACGIH threshold limit values (TLVs) that vary by metabolic workload category and work-rest cycle.

### Heat Stress Physiology and Disorders

**Key Points**

- **Heat rash (miliaria)** — blocked sweat ducts; mildest disorder
- **Heat cramps** — painful muscle spasms from electrolyte (sodium) depletion during heavy sweating
- **Heat syncope** — fainting from peripheral vasodilation reducing venous return
- **Heat exhaustion** — core temp typically 37–40°C; profuse sweating, weakness, nausea; reversible with rest and fluids
- **Heat stroke** — core temp >40°C; thermoregulatory failure, altered mental status, potentially fatal medical emergency requiring immediate cooling

Acclimatization (10–14 days of progressive heat exposure) increases sweat rate, lowers sweat sodium concentration, and lowers the core temperature threshold for sweating onset, substantially raising heat tolerance.

### Cold Stress Physiology

Cold stress produces distinct risks: hypothermia (core temp <35°C), frostbite (localized tissue freezing), and reduced manual dexterity/cognitive performance at lower magnitudes of exposure. The Wind Chill Index quantifies convective heat loss acceleration from air movement over exposed skin. Vasoconstriction is the primary compensatory mechanism, trading peripheral tissue perfusion for core preservation.

### Engineering and Administrative Controls

**Example**

A hierarchy of controls applicable to industrial heat stress:

1. **Engineering controls** — local exhaust ventilation, radiant heat shielding, evaporative cooling, air conditioning, insulating hot surfaces
2. **Administrative controls** — work-rest cycles keyed to WBGT category, shift scheduling to avoid peak heat, acclimatization protocols
3. **PPE-based controls** — cooling vests, reflective clothing; note that some PPE (impermeable suits) *increases* heat stress by blocking evaporation, a critical ergonomic trade-off in chemical/biological protective equipment selection

### Thermal Comfort in Automated/Mixed Human-Machine Environments

In automation-integrated workplaces, thermal ergonomics interacts with the "human side of automation" in specific ways:

- Server rooms and control cabinets often require cooler setpoints for equipment reliability that conflict with human comfort zones for operators stationed nearby
- Automated environmental control systems (HVAC with occupancy sensing) can implement real-time PMV-based setpoint adjustment rather than fixed setpoints
- Reduced physical activity in automated/monitoring roles (low met rate, ~1.0–1.2 met) narrows the acceptable comfort temperature band compared to manual labor roles, meaning automation shifts often require *tighter* thermal control, not looser

### Diagram: Heat Balance and Control Pathway (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420">
\<style\>
.box { fill: #eef3f8; stroke: #2c5f8a; stroke-width: 1.5; }
.box2 { fill: #fdf1e6; stroke: #b5651d; stroke-width: 1.5; }
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a1a1a; }
.lbl { font-family: Arial, sans-serif; font-size: 11px; fill: #444; }
.arrow { stroke: #333; stroke-width: 1.5; marker-end: url(#arrowhead); fill: none; }
\</style\>
<text x="200" y="24" class="txt" font-weight="bold" font-size="14">Thermal Comfort and Climate Stress (svg_diagram)</text>

<rect x="20" y="50" width="160" height="55" rx="6" class="box" />
<text x="35" y="72" class="txt">Metabolic Heat (M)</text>
<text x="35" y="90" class="lbl">activity level, met</text>
<rect x="220" y="50" width="160" height="55" rx="6" class="box" />
<text x="235" y="72" class="txt">Environment</text>
<text x="235" y="90" class="lbl">Ta, MRT, RH, air velocity</text>
<rect x="420" y="50" width="160" height="55" rx="6" class="box" />
<text x="435" y="72" class="txt">Clothing (clo)</text>
<text x="435" y="90" class="lbl">insulation value</text>
<line x1="180" y1="77" x2="215" y2="140" class="arrow" />
<line x1="300" y1="105" x2="300" y2="140" class="arrow" />
<line x1="420" y1="77" x2="385" y2="140" class="arrow" />
<rect x="200" y="140" width="200" height="55" rx="6" class="box" />
<text x="220" y="162" class="txt" font-weight="bold">Heat Balance Equation</text>
<text x="220" y="180" class="lbl">S = M - W ± C ± R - E</text>
<line x1="300" y1="195" x2="300" y2="230" class="arrow" />
<rect x="180" y="230" width="240" height="45" rx="6" class="box" />
<text x="200" y="257" class="txt">PMV / PPD or WBGT Index</text>
<line x1="240" y1="275" x2="120" y2="320" class="arrow" />
<line x1="360" y1="275" x2="480" y2="320" class="arrow" />
<rect x="20" y="320" width="220" height="70" rx="6" class="box2" />
<text x="35" y="342" class="txt" font-weight="bold">Comfort Zone</text>
<text x="35" y="360" class="lbl">-0.5 ≤ PMV ≤ +0.5</text>
<text x="35" y="376" class="lbl">Productivity / satisfaction</text>
<rect x="400" y="320" width="240" height="70" rx="6" class="box2" />
<text x="415" y="342" class="txt" font-weight="bold">Climate Stress</text>
<text x="415" y="360" class="lbl">Heat exhaustion, heat stroke,</text>
<text x="415" y="376" class="lbl">hypothermia, frostbite</text>
</svg>

### Related Topics

- Noise exposure and hearing conservation programs
- Lighting ergonomics and visual comfort
- Personal protective equipment (PPE) selection trade-offs
- Work-rest cycle scheduling and fatigue management
- Whole-body vibration exposure limits
- Indoor air quality and ventilation design (ASHRAE 62.1)