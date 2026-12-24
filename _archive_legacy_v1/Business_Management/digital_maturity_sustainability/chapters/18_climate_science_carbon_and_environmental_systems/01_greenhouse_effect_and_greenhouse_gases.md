## Greenhouse Effect and Greenhouse Gases


### Scope and Purpose

The **greenhouse effect** is the process by which gases in the atmosphere absorb and re-emit infrared (longwave) radiation, so that the Earth's surface and lower atmosphere are warmer than they would be with a transparent atmosphere. It is a natural, well-understood physical process that makes the planet habitable. The **enhanced greenhouse effect** is the additional warming caused by human emissions that raise the concentrations of these gases.

**Key Points**

- Without any greenhouse gases the Earth's average surface temperature would be roughly 255 K (about −18 °C). The observed value is about 288 K (about 15 °C), a natural greenhouse warming of roughly 33 K.
- The effect works because the atmosphere is largely transparent to incoming visible sunlight but partly opaque to outgoing infrared radiation. Greenhouse gases raise the altitude from which the planet effectively radiates to space, and that altitude is colder.
- The main long-lived greenhouse gases are carbon dioxide (CO₂), methane (CH₄), nitrous oxide (N₂O), and synthetic fluorinated gases. Water vapor is the strongest natural absorber but acts as a feedback and not as a direct driver.
- Gases differ in how strongly they absorb, how long they persist, and how much is emitted. Metrics such as radiative forcing and Global Warming Potential (GWP) combine these differences so emissions can be compared.
- The physics of the greenhouse effect has been established for well over a century (Fourier, Tyndall, Arrhenius). Current research focuses on quantifying feedbacks, sensitivity, and regional effects.

### Physical Basis

#### Radiation Laws

A body at temperature $T$ emits thermal radiation. For an ideal blackbody, the emitted flux is given by the **Stefan-Boltzmann law**:

$$j = \sigma T^{4}$$

where $\sigma \approx 5.67 \times 10^{-8}$ W m⁻² K⁻⁴. **Wien's displacement law** gives the peak wavelength $\lambda_{max} \approx 2898/T$ (μm, with $T$ in kelvin):

- The Sun (about 5772 K) peaks in the visible (about 0.5 μm).
- The Earth's surface and atmosphere (about 255 to 288 K) peak in the infrared (about 10 to 11 μm).

This separation between **shortwave** (solar) and **longwave** (terrestrial) radiation is the foundation of the greenhouse effect. The atmosphere lets most shortwave radiation through and absorbs much of the longwave.

#### Effective Temperature

The planet's **effective temperature** $T_e$ is the temperature at which it would radiate as a blackbody if the radiation balance were all that mattered. Absorbed solar energy is averaged over the whole sphere (the factor of 4 is the ratio of sphere surface area to the disc area that intercepts sunlight):

$$\frac{S_0(1-\alpha)}{4} = \sigma T_e^{4} \quad\Rightarrow\quad T_e = \left[\frac{S_0(1-\alpha)}{4\sigma}\right]^{1/4}$$

- $S_0 \approx 1361$ W m⁻² is the solar constant (the sunlight flux at the top of the atmosphere).
- $\alpha \approx 0.30$ is the planetary albedo (the reflected fraction).

This gives $T_e \approx 255$ K. The surface is about 33 K warmer.

#### Simple Layer Models

A **single perfectly absorbing atmospheric layer** that radiates equally up and down gives a surface temperature of:

$$T_s = 2^{1/4}\,T_e \approx 303\ \text{K}$$

This overshoots the observed 288 K because the real atmosphere is only partly absorbing and also transfers heat by convection and evaporation. The model shows the principle: a layer that absorbs surface infrared and re-emits half of it downward warms the surface above $T_e$.

#### Emission Height and Lapse Rate

A more physical picture uses the **effective emission height** $z_e$. This is the altitude from which most outgoing infrared escapes to space. Temperature falls with altitude at the **lapse rate** $\Gamma$ (about 6.5 K per km on average in the troposphere), so:

$$T_s \approx T_e + \Gamma z_e$$

With $z_e \approx 5$ km, this gives about 255 + 32.5 ≈ 288 K. Adding greenhouse gases makes the atmosphere more opaque, which raises $z_e$. The emission level is then colder and radiates less energy, so the planet temporarily absorbs more energy than it emits until the surface and lower atmosphere warm enough to restore balance.

#### Radiative Transfer

The attenuation of radiation passing through an absorbing layer follows the **Beer-Lambert law**:

$$I = I_0\, e^{-\tau}$$

where $\tau$ is the **optical depth**, which increases with the amount of absorber and the strength of absorption at that wavelength. Real atmospheric radiative transfer is computed line by line across thousands of absorption lines, accounting for pressure and temperature dependence.

### Molecular Mechanism

A gas absorbs infrared radiation only if its molecular vibrations or rotations change the molecule's **electric dipole moment**.

- **Not active in the infrared:** N₂ and O₂ (the bulk of the atmosphere) are symmetric diatomic molecules with no change in dipole during vibration.
- **Active:** CO₂, H₂O, CH₄, N₂O, O₃, and halocarbons have vibration modes that change the dipole, so they absorb at characteristic wavelengths.
- CO₂ has a strong bending mode near 15 μm, which sits near the peak of Earth's thermal emission and is therefore climatically important. It also absorbs near 4.3 μm.
- Water vapor absorbs across broad rotational and vibrational bands. CH₄ absorbs near 7.7 μm. N₂O absorbs near 7.8 and 17 μm. O₃ absorbs near 9.6 μm.
- The **atmospheric window** (roughly 8 to 12 μm) is a region where absorption is weak and much surface radiation escapes directly. Many synthetic gases (CFCs, HFCs, SF₆, NF₃) absorb strongly in this window, which is why small amounts have large effects.

**Common misconceptions**

- **"CO₂ is saturated, so more makes no difference."** The center of the main CO₂ band is saturated near the surface, but adding CO₂ still raises the emission height and widens the absorbing wings of the band. Radiative forcing therefore continues to grow, roughly logarithmically with concentration.
- **"CO₂ is only a trace gas."** Absorption depends on the molecular properties and the amount of absorber, not the fraction of total gas. Small concentrations can have a large radiative effect.
- **"The atmosphere works like a greenhouse."** A real greenhouse warms mainly by suppressing convection. The atmospheric effect works by absorbing and re-emitting infrared radiation. The name is a historical analogy.

### Energy Balance

#### Global Annual Mean Budget

Approximate global mean values (they vary by dataset and period, so treat them as indicative):

| Flow | Approximate value (W m⁻²) |
| --- | --- |
| Incoming solar at top of atmosphere (averaged over the sphere) | 340 |
| Reflected shortwave (clouds, aerosols, surface) | 100 |
| Absorbed solar | 240 |
| Surface longwave emission | 390 to 400 |
| Downward longwave radiation (back radiation) | 340 |
| Outgoing longwave radiation at top of atmosphere | 240 |

The surface emits much more than the planet as a whole sends to space. The difference of roughly 150 W m⁻² is a common measure of the strength of the natural greenhouse effect.

#### Energy Imbalance

In equilibrium, absorbed solar energy equals outgoing longwave energy. Human-driven changes have created a positive **Earth energy imbalance** $N$ (energy gained minus lost at the top of the atmosphere), currently on the order of 1 W m⁻² [Unverified: estimates vary by dataset and period]. Most of this excess energy (over 90%) goes into the ocean.

$$N = F - \lambda\,\Delta T$$

- $F$ is the effective radiative forcing (the energy imbalance caused by a change, before temperature responds).
- $\lambda$ is the **net climate feedback parameter** (W m⁻² K⁻¹, positive for a stable climate).
- $\Delta T$ is the global mean surface temperature change.

At equilibrium $N = 0$, so $\Delta T_{eq} = F/\lambda$.

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img">
<title>Global Energy Flows and the Greenhouse Effect (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold">Global Energy Flows and the Greenhouse Effect (svg_diagram)</text>
<rect x="20" y="110" width="720" height="110" fill="#bbdefb" fill-opacity="0.55" />
<text x="728" y="130" text-anchor="end" font-family="sans-serif" font-size="12" fill="#0d47a1">Atmosphere with greenhouse gases</text>
<rect x="20" y="300" width="720" height="50" fill="#795548" />
<text x="728" y="330" text-anchor="end" font-family="sans-serif" font-size="12" fill="#fff">Surface (land and ocean)</text>
<line x1="110" y1="50" x2="110" y2="290" stroke="#f9a825" stroke-width="5" />
<polygon points="100,285 120,285 110,303" fill="#f9a825" />
<text x="110" y="44" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#e65100">Incoming solar, about 340</text>
<line x1="220" y1="140" x2="220" y2="55" stroke="#ffb300" stroke-width="4" stroke-dasharray="6,4" />
<polygon points="211,60 229,60 220,44" fill="#ffb300" />
<text x="220" y="40" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#e65100">Reflected, about 100</text>
<line x1="350" y1="298" x2="350" y2="230" stroke="#c62828" stroke-width="5" />
<polygon points="341,236 359,236 350,218" fill="#c62828" />
<text x="350" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#fff" font-weight="bold">Surface emission</text>
<text x="350" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#fff">about 390 to 400</text>
<line x1="480" y1="210" x2="480" y2="290" stroke="#ad1457" stroke-width="5" />
<polygon points="471,285 489,285 480,303" fill="#ad1457" />
<text x="480" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#ad1457" font-weight="bold">Back radiation, about 340</text>
<line x1="620" y1="105" x2="620" y2="55" stroke="#c62828" stroke-width="5" />
<polygon points="611,60 629,60 620,44" fill="#c62828" />
<text x="620" y="40" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c62828" font-weight="bold">Outgoing longwave, about 240</text>
<text x="380" y="372" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Approximate global annual mean flows in W per square meter. More greenhouse gas strengthens back radiation and reduces outgoing longwave.</text>
</svg>

### The Causal Chain from Emissions to Warming

```mermaid
flowchart LR
    A["Emissions of CO2, CH4, N2O, and fluorinated gases"] --> B["Net atmospheric concentration after land and ocean uptake"]
    B --> C["Effective radiative forcing"]
    C --> D["Energy imbalance at top of atmosphere"]
    D --> E["Warming of ocean, land, ice, and atmosphere"]
    E --> F["Climate impacts"]
    E --> G["Feedbacks: water vapor, lapse rate, clouds, albedo, carbon cycle"]
    G -.->|"Amplify or dampen"| D
    H["Sinks: land biosphere and ocean"] -.-> B
    I["Aerosols and other forcers"] -.-> C
```

### The Greenhouse Gases

#### Concentration Status

The latest annual global figures from the WMO Global Atmosphere Watch network, published in October 2025 for the year 2024, show record highs for all three major long-lived gases: CO₂ at 423.9 ppm, CH₄ at 1942 ppb, and N₂O at 338.0 ppb. Relative to pre-industrial levels (before 1750), these correspond to increases of about 52% for CO₂, 166% for methane, and 25% for nitrous oxide. The 2024 rise in CO₂ was the largest annual increase since modern measurements began in 1957, at 3.5 ppm, and the WMO attributed it to continued human emissions, more wildfire, and reduced uptake by land and ocean sinks. Over the longer term, the CO₂ growth rate has roughly tripled since the 1960s, from about 0.8 ppm per year to about 2.4 ppm per year in 2011 to 2020. [Unverified: the WMO bulletin covering 2025 is normally released in autumn, so newer values may now be available.] [WMO Greenhouse Gas Bulletin - No. 21 +4](https://wmo.int/publication-series/wmo-greenhouse-gas-bulletin-no-21)

NOAA's Annual Greenhouse Gas Index indicates that radiative forcing from long-lived greenhouse gases increased by 54% between 1990 and 2024, with CO₂ responsible for about 81% of that increase. [wmo](https://wmo.int/publication-series/wmo-greenhouse-gas-bulletin-no-21)

#### Major Gases at a Glance

| Gas | Approximate pre-industrial level | 2024 global mean | Atmospheric lifetime | GWP-100 (AR6) | Main sources |
| --- | --- | --- | --- | --- | --- |
| Carbon dioxide (CO₂) | about 278 ppm | 423.9 ppm | No single lifetime. Part persists for centuries to millennia | 1 | Fossil fuel combustion, cement, land-use change |
| Methane (CH₄) | about 720 to 730 ppb | 1942 ppb | About 12 years | 27.0 (non-fossil), 29.8 (fossil) | Livestock, rice, wetlands (natural), fossil fuel systems, landfills |
| Nitrous oxide (N₂O) | about 270 ppb | 338.0 ppb | About 109 years | 273 | Fertilized soils, manure, combustion, industry |
| HFC-134a | Essentially zero | Parts per trillion | About 14 years | About 1530 | Refrigeration, air conditioning |
| CFC-12 | Zero | Parts per trillion (declining) | About 102 years | About 10,200 | Legacy refrigerants and propellants (Montreal Protocol) |
| Sulfur hexafluoride (SF₆) | Essentially zero | Parts per trillion | About 3200 years | About 25,200 | Electrical switchgear, insulation |
| Nitrogen trifluoride (NF₃) | Zero | Parts per trillion | About 569 years | About 17,400 | Semiconductor and display manufacturing |
| Tetrafluoromethane (CF₄) | Small natural level | Parts per trillion | About 50,000 years | About 7380 | Aluminum smelting, semiconductor etching |

[Unverified: GWP and lifetime values are from IPCC Sixth Assessment Report tables and differ by assessment report edition. National inventories and corporate standards may still require earlier-edition values, such as those from the Fifth Assessment Report, so always check which set a given framework prescribes.]

#### Notes on Individual Gases

- **Carbon dioxide** accounts for most of the human-caused forcing. Because it cycles between atmosphere, ocean, and land biosphere, a pulse of CO₂ does not decay with a single time constant. A fraction stays airborne for a very long time.
- **Methane** is a strong absorber with a short lifetime, so its concentration responds quickly to emission changes. The WMO notes that methane stays in the atmosphere for about ten years, so mitigation produces a fast climate response. Methane oxidation also contributes to tropospheric ozone and stratospheric water vapor. Roughly 60% of methane emissions are anthropogenic and about 40% natural (wetlands being the largest natural source) [Unverified: shares vary by study]. [unognewsroom](https://www.unognewsroom.org/teleprompter/en/2868/wmo-press-conference-greenhouse-gas-bulletin-15-october-2025)
- **Nitrous oxide** is the third most important long-lived gas. Its emissions are dominated by agricultural soil management. It also contributes to stratospheric ozone depletion.
- **Fluorinated gases** (HFCs, PFCs, SF₆, NF₃) have small concentrations but very high GWPs and long lifetimes in some cases. The **Kigali Amendment** to the Montreal Protocol phases down HFCs.
- **Ozone-depleting substances** such as CFCs are greenhouse gases as well. The Montreal Protocol has reduced them, which delivered significant climate co-benefits.
- **Tropospheric ozone** is a short-lived greenhouse gas formed from precursors (nitrogen oxides, volatile organic compounds, methane) and is also a harmful air pollutant.

#### Water Vapor

Water vapor is the most abundant greenhouse gas by absorption, but its concentration is controlled by temperature (the **Clausius-Clapeyron relation**: saturation vapor pressure increases by about 6 to 7% per kelvin of warming). Human activity changes it mainly through warming, so it acts as a **feedback** and not as a direct forcing agent.

#### Aerosols and Other Forcers (Not Greenhouse Gases)

Aerosols (such as sulfate particles) reflect sunlight and alter clouds, producing a net cooling effect that partly offsets greenhouse warming. Black carbon absorbs sunlight and warms. Cuts in sulfur pollution reduce cooling and so can unmask existing warming, an important consideration in policy and in interpreting recent warming trends [Unverified: the size of this effect on recent warming is under active study].

### Radiative Forcing

**Radiative forcing (RF)** is the change in net energy flux at the top of the atmosphere (or tropopause) caused by a perturbation, with the climate response held fixed. **Effective radiative forcing (ERF)** also includes rapid adjustments (for example, changes in clouds and temperature in the atmosphere) before the surface temperature responds. It is the preferred measure in recent IPCC assessments.

#### Simplified Expressions

Widely used approximations (Myhre et al., 1998) give forcing from concentration changes:

$$\Delta F_{CO_2} = 5.35\,\ln\!\left(\frac{C}{C_0}\right)$$



$$\Delta F_{CH_4} \approx 0.036\left(\sqrt{M} - \sqrt{M_0}\right) \qquad \Delta F_{N_2O} \approx 0.12\left(\sqrt{N} - \sqrt{N_0}\right)$$

Here $C$ is in ppm and $M$ and $N$ are in ppb. The CH₄ and N₂O expressions are shown without the small overlap correction between their absorption bands. Several consequences follow:

- CO₂ forcing is logarithmic: each doubling adds the same forcing, about 3.7 W m⁻² (more recent assessments use somewhat higher values).
- CH₄ and N₂O forcing scales with the square root of concentration, so forcing per added molecule decreases as concentrations rise.

#### Approximate Contributions (1750 to about 2019, IPCC Sixth Assessment Report)

| Agent | Approximate effective radiative forcing (W m⁻²) |
| --- | --- |
| CO₂ | about +2.2 |
| CH₄ | about +0.5 |
| N₂O | about +0.2 |
| Halogenated gases | about +0.4 |
| Well-mixed greenhouse gases subtotal | about +3.3 |
| Aerosols (net) | about −1.1 |
| Total human-caused | about +2.7 |

[Unverified: values are rounded from IPCC Sixth Assessment Report Chapter 7 and change with updated concentration data and method revisions.]

### Climate Sensitivity and Feedbacks

**Equilibrium climate sensitivity (ECS)** is the long-term global mean temperature increase for a doubling of CO₂ after the system reaches equilibrium. The IPCC Sixth Assessment Report assessed a best estimate of about 3 °C with a likely range of about 2.5 to 4 °C. **Transient climate response (TCR)** is the warming at the time of doubling under a gradual increase and is smaller than ECS because the ocean delays equilibrium.

Without feedbacks, a CO₂ doubling would warm the planet by about 1.1 to 1.2 °C (the **Planck response**: a warmer planet radiates more energy to space, about 3.2 W m⁻² per kelvin). Feedbacks amplify or dampen this. With a feedback gain $f$ (the sum of individual feedback gains):

$$\Delta T = \frac{\Delta T_0}{1 - f}$$

| Feedback | Direction | Mechanism |
| --- | --- | --- |
| Planck response | Stabilizing | Warmer surface radiates more |
| Water vapor | Amplifying | Warmer air holds more vapor, itself a greenhouse gas |
| Lapse rate | Mostly stabilizing (tropics) | Upper troposphere warms more, radiating efficiently, partly offsetting water vapor |
| Surface albedo | Amplifying | Melting ice and snow expose darker surfaces |
| Clouds | Net amplifying, most uncertain | Changes in cloud amount, height, and properties |
| Carbon cycle | Amplifying (at current sensitivity) | Warming reduces land and ocean uptake and may release stored carbon |

Cloud feedbacks are the largest source of spread in ECS estimates. The IPCC derives ECS from multiple lines of evidence (process understanding, the instrumental record, paleoclimate, and emergent constraints) so as not to rely on a single method.

### Sources and Sinks

- **Sources:** fossil fuel combustion, industrial processes, agriculture, land-use change, and waste. By sector in 2019, IPCC Sixth Assessment Report Working Group III attributed roughly 34% of global emissions to energy supply, 24% to industry, 22% to agriculture, forestry, and other land use, 15% to transport, and 6% to buildings (direct emissions) [Unverified: shares depend on attribution conventions, such as direct versus indirect electricity emissions].
- **Sinks:** about half of CO₂ emitted by humans does not remain airborne, because the land biosphere and the ocean absorb it. The proportion that stays in the atmosphere is the **airborne fraction** (roughly 0.45 recently).
- **Sink risk:** the WMO and others have raised concern that land and ocean CO₂ sinks may be becoming less effective, which would leave more CO₂ in the atmosphere. [un](https://news.un.org/en/story/2025/10/1166110)
- **Fingerprints of fossil origin:** declining atmospheric ¹³C/¹²C ratios and the absence of ¹⁴C in fossil carbon (the Suess effect), plus falling atmospheric oxygen relative to nitrogen, identify combustion as the source of the CO₂ increase.

### Measurement and Monitoring

- **Direct atmospheric records:** the Mauna Loa (Keeling) record since 1958 and the WMO Global Atmosphere Watch network of ground stations.
- **Paleoclimate records:** air trapped in ice cores shows current CO₂, CH₄, and N₂O concentrations are higher than any in at least 800,000 years of ice-core records.
- **Satellites:** instruments such as OCO-2, GOSAT, and TROPOMI estimate column concentrations of CO₂ and CH₄, which helps detect large point sources and regional fluxes.
- **Inventories and models:** national inventories (bottom-up) are compared with atmospheric inversions (top-down) to check emissions estimates. Discrepancies, particularly for methane, are a known source of uncertainty.
- **Radiative measurements:** spectrometers have observed increased surface downward longwave radiation and reduced outgoing longwave radiation in bands matching greenhouse gas absorption, directly confirming the mechanism.

### Emission Metrics

#### Global Warming Potential

The **100-year Global Warming Potential** of gas $x$ compares its time-integrated radiative forcing after a one-kilogram pulse emission with that of CO₂:

$$GWP_H(x) = \frac{\int_0^{H} RF_x(t)\,dt}{\int_0^{H} RF_{CO_2}(t)\,dt}$$

Emissions are then expressed as **carbon dioxide equivalent (CO₂e)**:

$$E_{CO_2e} = \sum_i m_i \cdot GWP_i$$

where $m_i$ is the mass emitted of gas $i$.

#### Considerations When Choosing Metrics

- **Time horizon:** a 20-year horizon (CH₄ about 80) gives short-lived gases more weight than a 100-year horizon (CH₄ about 28 to 30).
- **Pulse versus sustained emissions:** GWP is defined for a pulse. For sustained emissions of short-lived gases, alternatives such as **GWP*** better reflect how rates of emission, not cumulative amounts, drive warming [Unverified: GWP* is debated, particularly for accounting and attribution uses].
- **Alternative metrics:** the **Global Temperature change Potential (GTP)** measures temperature change at a chosen future time, and not integrated forcing.
- **Accounting rule sets:** the GHG Protocol and national reporting rules prescribe which GWP values to use. Check the required version before reporting.

#### CO₂ Persistence

The decay of a CO₂ pulse is commonly approximated by a sum of exponentials (Joos et al., as used in IPCC Fifth Assessment Report):

$$IRF(t) = a_0 + \sum_{i=1}^{3} a_i\, e^{-t/\tau_i}$$

with $a_0 = 0.2173$ (a fraction that persists), $a_1 = 0.2240$, $a_2 = 0.2824$, $a_3 = 0.2763$, and $\tau_1 = 394.4$, $\tau_2 = 36.54$, $\tau_3 = 4.304$ years. This shows why CO₂ differs from gases with a single lifetime.

### Worked Example: Energy Balance, Forcing, and Emission Accounting

The script below computes (1) the planet's effective temperature and the natural greenhouse effect, (2) simplified radiative forcing from observed concentration changes, (3) a simple equilibrium response, (4) a CO₂e inventory for a hypothetical emission bundle, and (5) the airborne fraction of a CO₂ pulse. Parameters are approximate and the sensitivity calculation is a simplified illustration, not a projection.

```python
import math

# Part 1: effective temperature and natural greenhouse effect
SIGMA = 5.670374e-8   # W m^-2 K^-4
S0 = 1361.0           # W m^-2
ALBEDO = 0.30
T_SURF = 288.0        # K, approximate observed global mean

absorbed = S0 * (1 - ALBEDO) / 4
t_eff = (absorbed / SIGMA) ** 0.25
surface_emission = SIGMA * T_SURF ** 4
print(f"Absorbed solar: {absorbed:.1f} W/m2")
print(f"Effective temperature: {t_eff:.1f} K")
print(f"Greenhouse warming: {T_SURF - t_eff:.1f} K")
print(f"Surface emission: {surface_emission:.1f} W/m2")
print(f"Longwave trapping (surface emission minus absorbed solar): {surface_emission - absorbed:.1f} W/m2")

# Part 2: simplified radiative forcing (no overlap correction for CH4 and N2O)
def co2_forcing(c, c0=278.0):
    return 5.35 * math.log(c / c0)

def ch4_forcing(m, m0=722.0):
    return 0.036 * (math.sqrt(m) - math.sqrt(m0))

def n2o_forcing(n, n0=270.0):
    return 0.12 * (math.sqrt(n) - math.sqrt(n0))

f2x = co2_forcing(556.0)
f_co2 = co2_forcing(423.9)
print(f"\nCO2 doubling forcing: {f2x:.2f} W/m2")
print(f"CO2 forcing 278 -> 423.9 ppm: {f_co2:.2f} W/m2")
print(f"CH4 forcing 722 -> 1942 ppb (no overlap term): {ch4_forcing(1942):.2f} W/m2")
print(f"N2O forcing 270 -> 338 ppb (no overlap term): {n2o_forcing(338):.2f} W/m2")

# Part 3: simple equilibrium response with an assumed ECS of 3.0 C
ecs = 3.0
lam = ecs / f2x
no_feedback = f2x / 3.2   # Planck response about 3.2 W m^-2 K^-1
gain = 1 - no_feedback / ecs
print(f"\nClimate sensitivity parameter: {lam:.2f} K per W/m2")
print(f"No-feedback warming per doubling: {no_feedback:.2f} K")
print(f"Net feedback gain implied: {gain:.2f}")
print(f"Equilibrium warming from CO2 forcing alone: {f_co2 * lam:.2f} K")

# Part 4: CO2e of a hypothetical emission bundle (AR6 GWP-100 values)
gwp100 = {"CO2": 1, "CH4 (fossil)": 29.8, "N2O": 273, "SF6": 25200}
emissions_t = {"CO2": 10.0, "CH4 (fossil)": 0.5, "N2O": 0.02, "SF6": 0.001}
co2e = {g: emissions_t[g] * gwp100[g] for g in gwp100}
total = sum(co2e.values())
print()
for g in co2e:
    print(f"{g}: {emissions_t[g]} t x GWP {gwp100[g]:g} = {co2e[g]:.2f} tCO2e ({co2e[g] / total:.1%})")
print(f"Total: {total:.2f} tCO2e")

# Part 5: fraction of a CO2 pulse remaining airborne (AR5 impulse response fit)
a = [0.2173, 0.2240, 0.2824, 0.2763]
tau = [None, 394.4, 36.54, 4.304]

def airborne(t):
    return a[0] + sum(ai * math.exp(-t / ti) for ai, ti in zip(a[1:], tau[1:]))

print()
for t in (20, 100, 1000):
    print(f"Fraction of a CO2 pulse remaining after {t:>4} years: {airborne(t):.2f}")
```

**Output**

```text
Absorbed solar: 238.2 W/m2
Effective temperature: 254.6 K
Greenhouse warming: 33.4 K
Surface emission: 390.1 W/m2
Longwave trapping (surface emission minus absorbed solar): 151.9 W/m2

CO2 doubling forcing: 3.71 W/m2
CO2 forcing 278 -> 423.9 ppm: 2.26 W/m2
CH4 forcing 722 -> 1942 ppb (no overlap term): 0.62 W/m2
N2O forcing 270 -> 338 ppb (no overlap term): 0.23 W/m2

Climate sensitivity parameter: 0.81 K per W/m2
No-feedback warming per doubling: 1.16 K
Net feedback gain implied: 0.61
Equilibrium warming from CO2 forcing alone: 1.83 K

CO2: 10.0 t x GWP 1 = 10.00 tCO2e (18.0%)
CH4 (fossil): 0.5 t x GWP 29.8 = 14.90 tCO2e (26.8%)
N2O: 0.02 t x GWP 273 = 5.46 tCO2e (9.8%)
SF6: 0.001 t x GWP 25200 = 25.20 tCO2e (45.4%)
Total: 55.56 tCO2e

Fraction of a CO2 pulse remaining airborne after   20 years: 0.60
Fraction of a CO2 pulse remaining airborne after  100 years: 0.41
Fraction of a CO2 pulse remaining airborne after 1000 years: 0.24
```

**Interpretation**

- Without greenhouse gases, the surface would be about 33 K colder. The roughly 152 W m⁻² difference between surface emission and absorbed solar energy is a measure of the strength of the natural effect.
- The simplified CO₂ forcing for the rise from about 278 to 423.9 ppm (about 2.26 W m⁻²) is close to the roughly 2.2 W m⁻² assessed by the IPCC. The simplified CH₄ and N₂O numbers are slightly higher than assessed values because the band-overlap correction is omitted.
- The "equilibrium warming from CO₂ forcing alone" of 1.83 K is not an estimate of observed or projected warming. It uses one assumed sensitivity, ignores other forcings (including cooling aerosols and other greenhouse gases), and ignores the time the ocean takes to equilibrate. Real attribution studies combine all forcings with transient models.
- In the CO₂e example, one kilogram of SF₆ is worth 25.2 tCO₂e, so a gram-scale quantity of a high-GWP gas can outweigh tonnes of CO₂. The 0.001 t of SF₆ contributes more than all the CO₂ in this bundle.
- A substantial share (roughly 40%) of an emitted CO₂ pulse is still airborne after a century, and about a quarter after a millennium. This long tail is why cumulative CO₂ emissions largely determine long-term warming, whereas short-lived gases such as methane affect mainly the rate of warming.
- Results depend on the assumed albedo, sensitivity, and GWP edition, and behavior of the real climate system varies from these simplified relations.

### Uncertainties and Limitations

- **Cloud feedbacks and ECS spread:** the main source of uncertainty in the size of warming per unit forcing.
- **Aerosol forcing:** the largest uncertainty in total human-caused forcing, which complicates the attribution of recent changes.
- **Carbon cycle feedbacks:** the future strength of land and ocean sinks, permafrost, and wildfire emissions is uncertain.
- **Methane budgets:** gaps between bottom-up inventories and top-down atmospheric estimates persist, as do uncertainties in natural wetland emissions.
- **Metric choice:** GWP-100 is a convention. Different metrics and horizons lead to different relative weights for short-lived gases.
- **Measurement and inventory error:** emissions inventories carry uncertainty ranges that differ by sector and country, with land-use change among the most uncertain.
- **Regional detail:** global mean forcing does not describe regional patterns, which depend on circulation, land use, and aerosols.

### Connection to Digital Maturity and Sustainability

Digital systems relate to the greenhouse effect through the gases they emit, the energy they use, and the monitoring and accounting they enable.

#### Emissions from Digital Infrastructure

- **Electricity (CO₂):** data centers, networks, and devices draw electricity. Their operational emissions depend on grid carbon intensity, so location and energy procurement matter. Gas-fired generation also carries upstream methane emissions.
- **Embodied emissions:** manufacturing of servers, chips, and devices emits CO₂ and fluorinated gases. Semiconductor and display fabrication uses high-GWP gases such as NF₃ and PFCs, and abatement efficiency matters.
- **Refrigerants (HFCs):** data-center cooling and air conditioning use HFC refrigerants, and leakage is accounted for by mass times GWP. As an illustration, a leak of 20 kg of HFC-134a (GWP-100 about 1530) is about 30.6 tCO₂e.
- **Electrical equipment (SF₆):** some high-voltage switchgear uses SF₆, and a leak of 1 kg equals about 25.2 tCO₂e, which is why leak monitoring and alternative insulating gases matter.
- **Backup power:** diesel generators emit CO₂ and other combustion products during testing and outages.
- **Demand growth:** rising computing demand, including AI workloads, increases electricity use, and the efficiency gains per computation can be offset by greater total use (the rebound effect) [Unverified: trajectories are estimated with wide uncertainty].

#### Digital Tools for Measurement and Management

- **Remote sensing and machine learning:** satellite data and models help detect methane plumes, map land cover, and estimate emissions. Outputs have uncertainty and potential bias and should be validated against ground measurements.
- **Inventory and accounting software:** tools must implement the correct GWP set (for example, Fifth versus Sixth Assessment Report values), emission factors, and boundaries (location-based versus market-based electricity accounting) consistently. Version-controlled factor databases improve auditability.
- **Digital MRV (measurement, reporting, verification):** sensors, automated data pipelines, and tamper-evident records support credible reporting.
- **Carbon-aware operations:** shifting flexible workloads to times or places with lower grid carbon intensity can reduce emissions. Attribution and double-counting rules should be applied carefully.
- **Open data:** shared inventories, atmospheric datasets, and standard formats allow independent verification and comparison.

#### Practical Workflow for an Organization's Greenhouse Gas Inventory

1. **Set the boundary:** choose organizational and operational scope. Under the GHG Protocol, Scope 1 covers direct emissions, Scope 2 purchased energy, and Scope 3 other value-chain emissions.
2. **Identify all relevant gases:** include CO₂, CH₄, N₂O, HFCs, PFCs, SF₆, and NF₃, not only CO₂.
3. **Collect activity data and factors:** document sources, units, and uncertainty. Include refrigerant and electrical-equipment leakage.
4. **Apply the required metric set:** state the GWP edition and time horizon used.
5. **Report absolute and intensity figures:** show total emissions as well as per-unit metrics to avoid hiding growth.
6. **Quantify uncertainty and test sensitivity:** vary emission factors, GWP sets, and boundary choices.
7. **Prioritize reductions:** target the largest sources, high-GWP gas leaks, and energy supply, then verify results.

**Conclusion**

The greenhouse effect arises because the atmosphere is largely transparent to incoming sunlight but absorbs infrared radiation, which warms the surface by about 33 K relative to a planet with no greenhouse gases. Human activity has raised the concentrations of CO₂, CH₄, N₂O, and fluorinated gases to record levels, which creates a positive radiative forcing and an energy imbalance that continues to warm the climate system. Radiative forcing, climate sensitivity, feedbacks, and emission metrics such as GWP connect emissions to warming and make different gases comparable. Uncertainties remain, especially in cloud feedbacks, aerosols, carbon cycle responses, and methane budgets. Digital infrastructure contributes through electricity, embodied emissions, and high-GWP industrial gases, and digital tools support monitoring, accounting, and mitigation.

**Related Topics**

- The Global Carbon Cycle and Carbon Sinks
- Radiative Forcing, Climate Sensitivity, and Feedbacks
- Global Warming Potential and Emission Metrics
- Methane Sources, Sinks, and Mitigation
- Fluorinated Gases, the Montreal Protocol, and the Kigali Amendment
- Aerosols and Short-Lived Climate Forcers
- Earth Energy Imbalance and Ocean Heat Uptake
- Greenhouse Gas Protocol Scopes 1, 2, and 3
- Satellite and Atmospheric Monitoring of Greenhouse Gases
- Data Center Energy, Refrigerants, and Embodied Emissions