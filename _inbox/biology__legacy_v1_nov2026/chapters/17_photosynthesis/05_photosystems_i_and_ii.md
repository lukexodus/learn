## Photosystems I and II


Photosystem II (PSII) and photosystem I (PSI) are the two large pigment–protein complexes of the thylakoid membrane that convert absorbed photons into separated electrical charge. PSII oxidizes water and reduces plastoquinone. PSI oxidizes plastocyanin and reduces ferredoxin. Working in series, they move electrons from water ($E_m \approx +0.82$ V) to NADP⁺ ($E_m \approx -0.32$ V), a transfer that would not occur spontaneously. This reference covers architecture, cofactors, electron-transfer kinetics, water oxidation, regulation, repair, evolution, and study methods.

**Note:** Midpoint potentials, kinetics, pigment counts, and stoichiometries below are representative values. They vary with species, preparation, pH, and experimental method. Statements about system behavior may vary between organisms and conditions.

### Definition and Overview

A **photosystem** is a supramolecular unit containing:

1. **Antenna pigments** that absorb photons and pass excitation energy by resonance energy transfer.
2. A **reaction center (RC)** that converts excitation energy into charge separation.
3. **Electron-transfer cofactors** (chlorophylls, quinones, iron–sulfur clusters) that stabilize the separated charges.

Both photosystems are driven by photons and are named in order of discovery, not in order of electron flow. Electrons pass through PSII first, then PSI.

| Feature | Photosystem II | Photosystem I |
| --- | --- | --- |
| Systematic name | Water–plastoquinone oxidoreductase | Plastocyanin–ferredoxin oxidoreductase |
| Reaction-center type | Type II (quinone-type) | Type I (iron–sulfur-type) |
| Primary donor | P680 (chlorophyll a) | P700 (chlorophyll a / a′ heterodimer) |
| Core proteins | D1 (PsbA), D2 (PsbD), CP43 (PsbC), CP47 (PsbB) | PsaA, PsaB |
| Terminal electron acceptor | Plastoquinone (QB) | Ferredoxin (via FA/FB on PsaC) |
| Electron donor | Water (via Mn₄CaO₅ cluster and TyrZ) | Plastocyanin (or cytochrome c₆ in some algae and cyanobacteria) |
| Ground-state donor potential | ~+1.2 V | ~+0.45 V |
| Excited-state donor potential (approx.) | ~−0.6 V | ~−1.3 V |
| Main lipid-membrane location (plants) | Appressed grana membranes | Stroma lamellae, grana margins, and end membranes |
| Characteristic low-temperature emission (77 K) | ~685 and ~695 nm | ~720–735 nm |
| Typical inhibitors | DCMU (diuron), atrazine | Paraquat acts as an electron diverter |
| Net reaction | $2H_2O + 2PQ + 4H^+_{stroma} \rightarrow O_2 + 2PQH_2 + 4H^+_{lumen}$ | $PC_{red} + Fd_{ox} \rightarrow PC_{ox} + Fd_{red}$ (one electron per photon) |

### Position in Linear Electron Flow

The **Z-scheme** describes the linear electron path as a zigzag of redox potential: each photosystem lifts electrons to a much more negative potential, and downhill carriers connect them. Chemiosmotic coupling means the electron transfers also build a proton gradient across the thylakoid membrane, which ATP synthase uses to make ATP.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 490" width="1000" height="490" font-family="Arial, Helvetica, sans-serif">
<title>Z-Scheme Redox Map of Photosystems I and II (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="490" fill="#ffffff" />
<text x="500" y="20" text-anchor="middle" font-size="17" font-weight="bold" fill="#1b5e20">Z-Scheme Redox Map of Photosystems I and II (svg_diagram)</text>
<rect x="75" y="32" width="285" height="410" fill="#e8f5e9" />
<rect x="370" y="32" width="175" height="410" fill="#fff8e1" />
<rect x="555" y="32" width="410" height="410" fill="#e3f2fd" />
<text x="217" y="50" text-anchor="middle" font-size="13" font-weight="bold" fill="#2e7d32">Photosystem II</text>
<text x="457" y="50" text-anchor="middle" font-size="12" font-weight="bold" fill="#e65100">PQ pool, cyt b6f, PC</text>
<text x="760" y="50" text-anchor="middle" font-size="13" font-weight="bold" fill="#1565c0">Photosystem I</text>
<line x1="60" y1="86" x2="965" y2="86" stroke="#cfd8dc" stroke-width="1" />
<line x1="60" y1="137" x2="965" y2="137" stroke="#cfd8dc" stroke-width="1" />
<line x1="60" y1="189" x2="965" y2="189" stroke="#cfd8dc" stroke-width="1" />
<line x1="60" y1="240" x2="965" y2="240" stroke="#b0bec5" stroke-width="1.5" />
<line x1="60" y1="291" x2="965" y2="291" stroke="#cfd8dc" stroke-width="1" />
<line x1="60" y1="343" x2="965" y2="343" stroke="#cfd8dc" stroke-width="1" />
<line x1="60" y1="394" x2="965" y2="394" stroke="#cfd8dc" stroke-width="1" />
<line x1="60" y1="70" x2="60" y2="420" stroke="#263238" stroke-width="2" />
<text x="55" y="90" text-anchor="end" font-size="11" fill="#263238">-1.2</text>
<text x="55" y="141" text-anchor="end" font-size="11" fill="#263238">-0.8</text>
<text x="55" y="193" text-anchor="end" font-size="11" fill="#263238">-0.4</text>
<text x="55" y="244" text-anchor="end" font-size="11" fill="#263238">0</text>
<text x="55" y="295" text-anchor="end" font-size="11" fill="#263238">+0.4</text>
<text x="55" y="347" text-anchor="end" font-size="11" fill="#263238">+0.8</text>
<text x="55" y="398" text-anchor="end" font-size="11" fill="#263238">+1.2</text>
<text transform="rotate(-90 16 240)" x="16" y="240" text-anchor="middle" font-size="12" fill="#263238">Em (V, pH 7, approximate)</text>
<rect x="85" y="335" width="40" height="20" rx="4" fill="#bbdefb" stroke="#1565c0" /><text x="105" y="349" text-anchor="middle" font-size="10" fill="#0d47a1">H2O</text>
<rect x="155" y="384" width="40" height="20" rx="4" fill="#c8e6c9" stroke="#2e7d32" /><text x="175" y="398" text-anchor="middle" font-size="10" fill="#1b5e20">P680</text>
<rect x="155" y="150" width="40" height="20" rx="4" fill="#a5d6a7" stroke="#2e7d32" /><text x="175" y="164" text-anchor="middle" font-size="10" fill="#1b5e20">P680*</text>
<rect x="230" y="159" width="40" height="20" rx="4" fill="#c8e6c9" stroke="#2e7d32" /><text x="250" y="173" text-anchor="middle" font-size="10" fill="#1b5e20">Pheo</text>
<rect x="305" y="220" width="40" height="20" rx="4" fill="#c8e6c9" stroke="#2e7d32" /><text x="325" y="234" text-anchor="middle" font-size="10" fill="#1b5e20">QA</text>
<rect x="380" y="240" width="40" height="20" rx="4" fill="#ffe0b2" stroke="#e65100" /><text x="400" y="254" text-anchor="middle" font-size="10" fill="#bf360c">PQ</text>
<rect x="445" y="275" width="40" height="20" rx="4" fill="#ffe0b2" stroke="#e65100" /><text x="465" y="289" text-anchor="middle" font-size="10" fill="#bf360c">b6f</text>
<rect x="500" y="278" width="40" height="20" rx="4" fill="#ffe0b2" stroke="#e65100" /><text x="520" y="292" text-anchor="middle" font-size="10" fill="#bf360c">PC</text>
<rect x="565" y="288" width="40" height="20" rx="4" fill="#bbdefb" stroke="#1565c0" /><text x="585" y="302" text-anchor="middle" font-size="10" fill="#0d47a1">P700</text>
<rect x="565" y="60" width="40" height="20" rx="4" fill="#90caf9" stroke="#1565c0" /><text x="585" y="74" text-anchor="middle" font-size="10" fill="#0d47a1">P700*</text>
<rect x="625" y="101" width="40" height="20" rx="4" fill="#bbdefb" stroke="#1565c0" /><text x="645" y="115" text-anchor="middle" font-size="10" fill="#0d47a1">A0</text>
<rect x="680" y="127" width="40" height="20" rx="4" fill="#bbdefb" stroke="#1565c0" /><text x="700" y="141" text-anchor="middle" font-size="10" fill="#0d47a1">A1</text>
<rect x="735" y="140" width="40" height="20" rx="4" fill="#bbdefb" stroke="#1565c0" /><text x="755" y="154" text-anchor="middle" font-size="10" fill="#0d47a1">FX</text>
<rect x="790" y="159" width="40" height="20" rx="4" fill="#bbdefb" stroke="#1565c0" /><text x="810" y="173" text-anchor="middle" font-size="10" fill="#0d47a1">FA/FB</text>
<rect x="845" y="176" width="40" height="20" rx="4" fill="#bbdefb" stroke="#1565c0" /><text x="865" y="190" text-anchor="middle" font-size="10" fill="#0d47a1">Fd</text>
<rect x="900" y="189" width="40" height="20" rx="4" fill="#bbdefb" stroke="#1565c0" /><text x="920" y="203" text-anchor="middle" font-size="10" fill="#0d47a1">NADP+</text>
<line x1="125" y1="345" x2="155" y2="394" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="175" y1="384" x2="175" y2="172" stroke="#ef6c00" stroke-width="2.5" marker-end="url(#zO)" />
<text x="183" y="282" font-size="11" fill="#ef6c00">hν (680 nm)</text>
<line x1="195" y1="160" x2="230" y2="169" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="270" y1="169" x2="305" y2="230" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="345" y1="230" x2="380" y2="250" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="420" y1="250" x2="445" y2="285" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="485" y1="285" x2="500" y2="288" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="540" y1="288" x2="565" y2="298" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="585" y1="288" x2="585" y2="82" stroke="#ef6c00" stroke-width="2.5" marker-end="url(#zO)" />
<text x="593" y="200" font-size="11" fill="#ef6c00">hν (700 nm)</text>
<line x1="605" y1="70" x2="625" y2="111" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="665" y1="111" x2="680" y2="137" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="720" y1="137" x2="735" y2="150" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="775" y1="150" x2="790" y2="169" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="830" y1="169" x2="845" y2="186" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<line x1="885" y1="186" x2="900" y2="199" stroke="#37474f" stroke-width="1.8" marker-end="url(#zA)" />
<text x="105" y="372" text-anchor="middle" font-size="10" fill="#0d47a1">O2 + 4H+ released</text>
<text x="465" y="318" text-anchor="middle" font-size="10" fill="#bf360c">H+ pumped into lumen</text>
<text x="920" y="228" text-anchor="middle" font-size="10" fill="#0d47a1">to NADPH</text>
<text x="500" y="468" text-anchor="middle" font-size="11" fill="#455a64">Schematic only; midpoint potentials are approximate and depend on conditions. (svg_diagram)</text>
</svg>

```mermaid
flowchart LR
    W["2 H2O"] -->|"OEC Mn4CaO5, TyrZ"| PSII["PSII: P680"]
    PSII -->|"Pheo, QA, QB"| PQ["Plastoquinone pool"]
    PQ --> B6F["Cytochrome b6f"]
    B6F --> PC["Plastocyanin (lumen)"]
    PC --> PSI["PSI: P700"]
    PSI -->|"A0, A1, FX, FA/FB"| FD["Ferredoxin (stroma)"]
    FD --> FNR["FNR"]
    FNR --> NADPH["NADPH"]
    FD -.->|"cyclic flow: PGR5/PGRL1 or NDH"| PQ
    PSII -.->|"O2, H+ into lumen"| LUM["Lumen acidification"]
    B6F -.->|"H+ into lumen"| LUM
    LUM --> ATPS["ATP synthase makes ATP"]
```

### Organization in the Thylakoid Membrane

Land-plant thylakoids show **lateral heterogeneity**, meaning the complexes are unevenly distributed:

| Region | Dominant complexes | Reason |
| --- | --- | --- |
| Grana core (appressed) | PSII–LHCII supercomplexes | The narrow partition gap suits the compact PSII–LHCII and excludes bulky stromal protrusions |
| Grana margins | PSII repair machinery, some PSI | Stroma-exposed, so repair and exchange can occur |
| Stroma lamellae and end membranes (non-appressed) | PSI–LHCI, ATP synthase | The stromal faces accommodate the PSI donor-side and ATP synthase CF₁ head |
| Throughout | Cytochrome b₆f | Mobile carriers link regions |

- Plastoquinone diffuses in the lipid bilayer, plastocyanin diffuses in the lumen, and ferredoxin diffuses in the stroma, so the spatially separated photosystems remain electrically connected.
- In cyanobacteria the thylakoids are not stacked into grana. PSII and PSI are intermingled, PSI often forms trimers, and PSII is usually a dimer with phycobilisome antennas.

### Photosystem II

#### Architecture

PSII functions as a **dimer**. Each monomer in the crystallographically best-characterized cyanobacterial complex (*Thermosynechococcus* species, resolved at about 1.9 Å) contains about 20 protein subunits.

| Subunit group | Subunits | Role |
| --- | --- | --- |
| Reaction-center core | D1 (PsbA), D2 (PsbD) | Bind P680, pheophytin, QA, QB, non-heme iron, TyrZ, TyrD, and most of the water-oxidizing cluster |
| Core antennas | CP47 (PsbB), CP43 (PsbC) | Inner chlorophyll-binding antennas flanking the RC; CP43 also contributes ligands near the Mn₄CaO₅ cluster |
| Cytochrome b₅₅₉ | PsbE, PsbF | Alternative electron-transfer and photoprotection roles |
| Low-molecular-mass subunits | PsbH, I, J, K, L, M, T, X, Y, Z, and others | Assembly, dimerization, stability, quinone exchange |
| Extrinsic (lumenal) proteins, plants and green algae | PsbO, PsbP, PsbQ | Stabilize the cluster and optimize Ca²⁺ and Cl⁻ retention |
| Extrinsic proteins, cyanobacteria | PsbO, PsbV, PsbU (and others in some species) | Equivalent stabilizing role |

#### Cofactors per Monomer (Representative)

| Cofactor | Approximate number | Function |
| --- | --- | --- |
| Chlorophyll a | ~35 | 4 in the central RC (PD1, PD2, ChlD1, ChlD2); the remainder in CP43 and CP47 and peripheral positions |
| Pheophytin a | 2 (one active on the D1 branch) | Primary electron acceptor |
| β-Carotene | ~11 | Triplet and singlet-oxygen quenching |
| Plastoquinone | QA and QB | One-electron and two-electron acceptors |
| Non-heme Fe²⁺ (with bicarbonate) | 1 | Between QA and QB; bicarbonate binding influences QB-site function |
| Mn₄CaO₅ cluster | 1 | Water oxidation |
| Chloride | 1–2 | Required for efficient water oxidation |
| Tyrosines | TyrZ (D1-Tyr161), TyrD (D2-Tyr160) | TyrZ relays electrons from the cluster to P680⁺; TyrD is a slower, side-path donor |
| Lipids | ~25 | Structural integrity |

#### Antenna Systems

- **Higher plants and green algae:** PSII cores bind **LHCII** (trimers of Lhcb1–3) and monomeric minor antennas (CP29, CP26, CP24). The best-resolved arrangement is the C₂S₂M₂ supercomplex, with dimeric core C₂ plus strongly (S) and moderately (M) bound LHCII trimers. Extra loosely bound LHCII trimers can form larger assemblies in low light. The antenna size is roughly 150 to 250 chlorophylls per reaction center, depending on the supercomplex and acclimation [approximate].
- **Cyanobacteria and red algae:** Phycobilisomes attach to the stromal surface.
- **Prochlorophytes:** Chlorophyll a/b-binding proteins (Pcb).

#### The Primary Photochemistry

1. **Excitation arrives** at the RC. Energy transfer inside the antenna takes sub-picoseconds to picoseconds. Trapping at the RC is slower, on the order of 100 to a few hundred picoseconds, and is "trap-limited" in PSII [approximate].
2. **Charge separation** forms a radical pair. The initial charge-separation site (from ChlD1 versus the PD1/PD2 pair) is debated, and both pathways are discussed in the literature [Unverified as to which dominates].
3. **Stabilization:** the electron is passed to pheophytin on the D1 branch, then to QA. This takes about 3 ps and about 200 ps respectively [approximate].
4. **P680⁺ reduction** by TyrZ takes nanoseconds to microseconds, depending on the S-state. TyrZ is then re-reduced by the Mn cluster.
5. **QA⁻ to QB** transfer takes about 0.2 to 0.8 ms and is the slowest step of the acceptor side.

P680⁺/P680 has a midpoint potential near +1.2 V, among the most oxidizing in biology [approximate]. That is the potential needed to drive water oxidation, and it explains why PSII is also the primary site of oxidative damage.

| Step | Approximate time scale |
| --- | --- |
| Energy transfer in antenna | fs–ps |
| Trapping and primary charge separation | ps (~3 ps for the pheophytin step) |
| Pheo⁻ → QA | ~200 ps |
| TyrZ → P680⁺ | ns–µs |
| QA⁻ → QB | ~0.2–0.8 ms |
| S₃ → S₀ with O₂ release | ~1–2 ms |
| PQH₂ release and PQ exchange | ms |

#### The QB Site and Plastoquinone Reduction

QB is a **two-electron gate**:

1. The first electron converts bound PQ to the semiquinone QB•⁻, which is stabilized.
2. The second electron plus two protons taken from the stromal side give **PQH₂**.
3. PQH₂ leaves the site and a fresh PQ binds.

Herbicides such as DCMU (diuron) and atrazine compete with PQ at the QB site and block electron flow, so they raise chlorophyll fluorescence yield because QA stays reduced.

#### Water Oxidation: The Oxygen-Evolving Complex (OEC)

The OEC is a **Mn₄CaO₅ cluster**, described as a distorted "chair" in which three Mn and the Ca form a cubane-like core and a fourth Mn is attached by an oxo bridge. It sits on the lumenal side, ligated by residues from D1 and CP43, with nearby TyrZ and chloride sites.

**Overall reaction:**

$$2H_2O \rightarrow O_2 + 4H^+ + 4e^-$$

**Kok (S-state) cycle:** Four sequential photochemical oxidations, each advancing the cluster by one **S state** ($S_0$ to $S_4$, where the subscript counts stored oxidizing equivalents). Observations by Joliot and Kok showed that, after dark adaptation, flashes of light give O₂ bursts with a period of four.

```mermaid
flowchart LR
    S0["S0"] -->|"flash 1: ~hv"| S1["S1 (dark-stable)"]
    S1 -->|"flash 2"| S2["S2"]
    S2 -->|"flash 3"| S3["S3"]
    S3 -->|"flash 4"| S4["S4 (transient)"]
    S4 -->|"O2 released, 2 H2O bind"| S0
```

| Transition | Approximate half-time | Notes |
| --- | --- | --- |
| S₀ → S₁ | ~30–250 µs | Often one proton released |
| S₁ → S₂ | ~50–100 µs | Mn(III) oxidation to Mn(IV) is commonly proposed; EPR "multiline" signal is characteristic of S₂ |
| S₂ → S₃ | ~300–400 µs | Additional oxygen ligand binds; mechanism details are still being resolved |
| S₃ → [S₄] → S₀ | ~1–2 ms | O–O bond formation and O₂ release |

- In dark-adapted samples most centers rest in S₁, a smaller share in S₀, so the first O₂ peak appears on the **third flash**, followed by peaks at flashes 7, 11, and so on. In an idealized system with no misses, the O₂ yield per flash would be: flash 1, 0; flash 2, 0; flash 3, 1; flash 4, 0; flash 5, 0; flash 6, 0; flash 7, 1.
- Real samples show damping of the oscillation because some excitations produce no S-state advance ("misses") and a few produce two advances ("double hits"), so centers gradually get out of phase.
- Proton release during the cycle is often reported as roughly 1:0:1:2 for the successive transitions, but it varies with pH and conditions.
- The exact mechanism of O–O bond formation in the S₃ → S₄ → S₀ stages is still under investigation, and structural snapshots from time-resolved X-ray free-electron laser and cryo-EM work are refining the model [mechanistic details remain debated].

#### PSII Supercomplex Assembly and Repair

- **Assembly** is stepwise: D1 and D2 form the RC, CP47 and CP43 modules add, the OEC is photoactivated by assembling Mn, Ca, Cl, and the extrinsic proteins, and monomers dimerize. Dedicated assembly factors assist this process.
- **Photoinhibition:** Even in moderate light, PSII suffers damage, with D1 the main target. Repair is a continuous cycle in which damaged D1 is removed and replaced.

```mermaid
flowchart TD
    A["Active PSII dimer"] -->|"light damage"| B["Damaged D1"]
    B --> C["Monomerization and migration to grana margins"]
    C --> D["Partial disassembly; CP43 detached"]
    D --> E["Proteases (FtsH, Deg) remove damaged D1"]
    E --> F["De novo D1 synthesis and co-translational insertion"]
    F --> G["Reassembly and reactivation of OEC"]
    G --> A
```

Damaged D1 is typically replaced with a half-life on the order of tens of minutes to hours under strong light [approximate and variable]. Net photoinhibition occurs when the damage rate exceeds the repair rate.

#### Photoprotection at PSII

- **Non-photochemical quenching (NPQ):** Excess excitation is dissipated as heat. The fast component (qE) depends on lumen acidification, the PsbS protein (in plants), and zeaxanthin. The exact quenching site and mechanism are still debated [Unverified].
- **Carotenoids** in the RC and antenna quench triplet chlorophyll and singlet oxygen.
- **Cytochrome b₅₅₉** and alternative electron-transfer pathways are proposed to lower the risk of damaging recombination reactions [mechanism partially understood].
- **Charge recombination** from the radical pair can form triplet P680, which can react with O₂ to give singlet oxygen. The redox tuning of pheophytin and QA (their potentials are set relatively high) is proposed to reduce this risk [Inference].

#### Chlorophyll Fluorescence as a PSII Probe

Variable fluorescence reports PSII status. In a dark-adapted sample with $F_0$ (open centers) and $F_m$ (closed centers):

$$\frac{F_v}{F_m} = \frac{F_m - F_0}{F_m}$$

Healthy leaves of many species give about 0.80 to 0.83. A lower value is a general indicator of stress or photoinhibition. For illuminated leaves, the effective PSII quantum yield is $\Phi_{II} = (F_m' - F_s)/F_m'$.

### Photosystem I

#### Architecture

| Component | Description |
| --- | --- |
| Core heterodimer | **PsaA** and **PsaB**, each with 11 transmembrane helices, bind most of the core chlorophylls and the electron-transfer cofactors P700, A0, A1, and FX |
| PsaC | Stromal subunit carrying the terminal [4Fe–4S] clusters FA and FB |
| PsaD, PsaE | Stromal ridge that docks **ferredoxin** (and flavodoxin in some conditions) |
| PsaF | In plants, positions the lumenal side to bind **plastocyanin**; in cyanobacteria PsaF has a less prominent role |
| PsaH, PsaL, PsaO, PsaI | Interact with LHCII in state transitions (plants) |
| PsaG, PsaK, PsaN, PsaJ and others | Antenna attachment, stability |
| Lhca1–Lhca4 | Chlorophyll a/b-binding antenna proteins forming a crescent on one side (plants) |

- **Plants** have a monomeric **PSI–LHCI** complex with about 170 chlorophylls (core plus the four Lhca) and about 30 or more carotenoids [approximate].
- **Cyanobacteria** typically have **trimeric PSI**. A monomer binds about 96 chlorophyll a, about 22 carotenoids, 2 phylloquinones, and 3 [4Fe–4S] clusters, with 12 protein subunits [approximate; the structure was first resolved at about 2.5 Å].
- Some cyanobacteria and algae form tetramers, or PSI with additional antenna such as IsiA (iron-stress induced) or fucoxanthin–chlorophyll proteins.

#### Electron-Transfer Cofactors

| Cofactor | Identity | Approximate Em (V, pH 7) | Notes |
| --- | --- | --- | --- |
| P700 | Chlorophyll a / a′ (the epimer) heterodimer | ~+0.45 | Primary donor; oxidized form P700⁺ absorbs differently, which is measurable near 820 nm |
| A0 | Chlorophyll a | ~−1.0 (estimates range more negative) | Primary acceptor; one of the strongest reductants in biology |
| A1 | Phylloquinone (vitamin K₁) | ~−0.8 | Secondary acceptor |
| FX | [4Fe–4S] cluster shared between PsaA and PsaB | ~−0.7 | Interpolypeptide cluster |
| FA, FB | [4Fe–4S] clusters on PsaC | ~−0.55 to −0.59 | Terminal acceptors; FB passes electrons to ferredoxin |
| Ferredoxin (Fd) | [2Fe–2S] soluble protein | ~−0.42 | Mobile carrier to FNR and other acceptors |

#### Electron Transfer Sequence and Kinetics

| Step | Approximate time scale |
| --- | --- |
| Excitation energy migration in core and LHCI antenna | ps |
| Trapping (charge separation) in plant PSI–LHCI | ~20–50 ps (longer if low-energy "red" chlorophylls are involved) [approximate] |
| A0⁻ → A1 | tens of ps |
| A1⁻ → FX | ~20–200 ns (two phases in many preparations) |
| FX⁻ → FA/FB | ~200 ns |
| FA/FB⁻ → Fd | µs |
| PC → P700⁺ | ~µs in plants (diffusion and binding) |

- The internal quantum efficiency of PSI charge separation is close to 1 under open-center conditions.
- Both branches (A-branch and B-branch) of the PsaA/PsaB heterodimer carry electrons in cyanobacteria, although the extent of branch usage varies with species and is still being refined [partly debated].

#### Red-Shifted Chlorophylls

PSI contains **"red forms"**: chlorophylls absorbing at longer wavelengths than P700. They are mainly in the Lhca antenna in plants and in the core in cyanobacteria. They extend absorption beyond 700 nm and also cause a measurable delay in trapping. They give PSI its characteristic far-red fluorescence at 77 K.

#### Ferredoxin Reduction and Downstream Fates

Reduced ferredoxin is the branch point for several pathways:

- **Linear flow:** ferredoxin–NADP⁺ reductase (FNR) forms NADPH for the Calvin–Benson–Bassham cycle.
- **Cyclic electron flow (CEF):** electrons return to the plastoquinone pool via the PGR5/PGRL1 route or the NDH complex, generating ΔpH and ATP without net NADPH or O₂ evolution.
- **Thioredoxin reduction** through ferredoxin–thioredoxin reductase to regulate stromal enzymes.
- **Nitrogen and sulfur assimilation** (nitrite reductase, sulfite reductase, glutamate synthase).
- **Water–water cycle (Mehler reaction):** electrons may reduce O₂ at PSI to superoxide, which is detoxified by superoxide dismutase and ascorbate peroxidase [extent in vivo is variable].

#### Photoprotection and PSI Vulnerability

PSI is usually more robust than PSII, but it is highly vulnerable under specific circumstances.

- **Fluctuating light and chilling** can over-reduce PSI acceptors, producing reactive oxygen species that damage the iron–sulfur clusters. PSI recovery is much slower than PSII recovery, often taking days [approximate].
- **Photosynthetic control** at cytochrome b₆f slows plastoquinol oxidation when the lumen is acidic, limiting electron supply to PSI. This protects PSI from over-reduction.
- **PGR5/PGRL1-dependent CEF** helps build ΔpH that triggers photosynthetic control and NPQ.
- **Flavodiiron proteins** (in cyanobacteria, algae, and some basal land plants) act as electron sinks at PSI.

### Redox Energetics

**Excited-state potential.** The potential of an excited donor is approximately its ground-state potential minus the zero–zero excitation energy:

$$E(P^{+}/P^{*}) \approx E(P^{+}/P) - E_{00}$$

where $E_{00} = hc/\lambda$ expressed in eV (equivalent to volts for one electron). The free-energy change of a one-electron transfer from donor D to acceptor A is:

$$\Delta G = -F\,(E_A - E_D)$$

with $F = 96485$ C/mol.

**Example**

```python
F = 96485.33          # C/mol
HC = 1239.84198       # eV*nm

def e00(nm):
    return HC / nm                 # eV

def kj(ev):
    return ev * F / 1000.0         # kJ/mol

E_P680, E_P700 = 1.20, 0.45        # V, approximate ground-state potentials
Es_P680 = E_P680 - e00(680)
Es_P700 = E_P700 - e00(700)

for nm in (680, 700):
    print(f"{nm} nm: E00 = {e00(nm):.3f} eV ({kj(e00(nm)):.1f} kJ/mol)")
print(f"E(P680+/P680*) = {Es_P680:.3f} V")
print(f"E(P700+/P700*) = {Es_P700:.3f} V")

# (step, donor Em, acceptor Em) in volts, approximate, pH 7
steps = [
    ("H2O -> P680+ (via OEC, TyrZ)", 0.82, 1.20),
    ("P680* -> Pheo",                Es_P680, -0.55),
    ("Pheo -> QA",                   -0.55, -0.08),
    ("QA -> PQ pool",                -0.08,  0.08),
    ("PQ pool -> PC (b6f)",           0.08,  0.37),
    ("PC -> P700+",                   0.37,  0.45),
    ("P700* -> A0",                  Es_P700, -1.00),
    ("A0 -> A1",                     -1.00, -0.80),
    ("A1 -> FX",                     -0.80, -0.70),
    ("FX -> FA/FB",                  -0.70, -0.55),
    ("FA/FB -> Fd",                  -0.55, -0.42),
    ("Fd -> NADP+",                  -0.42, -0.32),
]
for name, ed, ea in steps:
    dG = -F * (ea - ed) / 1000.0
    print(f"{name}: {dG:.1f} kJ/mol")

# Energy budget per O2 (4 electrons, 2 NADPH, 8 photons)
E_O2, E_NADP = 0.815, -0.320
nadph = 4 * F * (E_O2 - E_NADP) / 1000.0
atp = 2.6 * 50.0                      # assumed: 2.6 ATP per O2 at ~50 kJ/mol each
photons = 4 * kj(e00(680)) + 4 * kj(e00(700))
stored = nadph + atp
print(f"Stored as NADPH (per O2): {nadph:.1f} kJ")
print(f"Stored as ATP (per O2):   {atp:.1f} kJ")
print(f"Absorbed (8 photons):     {photons:.1f} kJ")
print(f"Apparent energy-storage efficiency: {stored / photons * 100:.1f}%")
```

**Output**

```text
680 nm: E00 = 1.823 eV (175.9 kJ/mol)
700 nm: E00 = 1.771 eV (170.9 kJ/mol)
E(P680+/P680*) = -0.623 V
E(P700+/P700*) = -1.321 V
H2O -> P680+ (via OEC, TyrZ): -36.7 kJ/mol
P680* -> Pheo: -7.1 kJ/mol
Pheo -> QA: -45.3 kJ/mol
QA -> PQ pool: -15.4 kJ/mol
PQ pool -> PC (b6f): -28.0 kJ/mol
PC -> P700+: -7.7 kJ/mol
P700* -> A0: -31.0 kJ/mol
A0 -> A1: -19.3 kJ/mol
A1 -> FX: -9.6 kJ/mol
FX -> FA/FB: -14.5 kJ/mol
FA/FB -> Fd: -12.5 kJ/mol
Fd -> NADP+: -9.6 kJ/mol
Stored as NADPH (per O2): 438.0 kJ
Stored as ATP (per O2):   130.0 kJ
Absorbed (8 photons):     1387.3 kJ
Apparent energy-storage efficiency: 40.9%
```

**Interpretation:**

- Every individual transfer step is downhill, but the two light-driven steps are what make the chain start with a strongly reducing donor. Without absorbed photons, the water-to-NADP⁺ transfer ($\Delta E \approx -1.135$ V) is far uphill.
- The small free-energy drops in the early PSII steps (for example, P680* → Pheo) reflect a trade-off: faster, more favorable steps would waste energy, but too little driving force would favor recombination.
- The efficiency estimate depends on several assumptions: standard midpoint potentials at pH 7, a fixed ATP yield of 2.6 per O₂, a phosphorylation free energy of about 50 kJ/mol, and counting only quantum requirement. It does not include reflection, non-productive absorption, or downstream metabolic costs, so it is an upper-level estimate of the light-reaction stage, not whole-plant efficiency.

### Excitation Balance Between the Photosystems

#### Stoichiometry

- Linear flow needs both photosystems to turn over at the same rate, so the **PSII:PSI ratio** and the relative antenna sizes matter. In many land-plant chloroplasts the PSII:PSI ratio is close to 1:1 but varies (roughly 0.5 to 1.5) with species and light environment [approximate]. Cyanobacteria often have more PSI than PSII (frequently several-fold) [approximate, varies].
- The long-term balance is adjusted by changing synthesis of photosystem components. Shade plants tend to have a higher PSII:PSI ratio than sun plants.

#### State Transitions

Short-term adjustment moves the antenna between photosystems.

- **State 1 → State 2:** If PSII is over-excited, the plastoquinone pool becomes reduced. Plastoquinol bound at the cytochrome b₆f Qo site activates the kinase **STN7** (in *Arabidopsis*), which phosphorylates mobile LHCII. Phosphorylated LHCII detaches from PSII and associates with PSI (through PsaH, PsaL, PsaO, PsaI), increasing PSI absorption cross-section.
- **State 2 → State 1:** If PSI is over-excited, the pool oxidizes, the kinase deactivates, and the phosphatase **TAP38/PPH1** dephosphorylates LHCII, which returns to PSII.
- The importance of state transitions is greatest in low or fluctuating light. In algae such as *Chlamydomonas* the redistribution can be larger than in higher plants [approximate].

#### The Enhancement Effect

When far-red light (mainly absorbed by PSI) and shorter-wavelength red light (absorbed by both) are applied together, O₂ evolution exceeds the sum of the two lights alone. This provided early experimental evidence for two cooperating photosystems.

### Evolutionary Context

Photosynthetic RCs fall into two structural classes.

| Class | Terminal acceptors | Examples |
| --- | --- | --- |
| **Type II** | Quinones | PSII, purple bacteria, green non-sulfur bacteria |
| **Type I** | Iron–sulfur clusters | PSI, green sulfur bacteria, heliobacteria |

- Both classes share a deep structural relationship: a core with five transmembrane helices per subunit pair is conserved in the RC core of both types. D1/D2 of PSII are homologous to the L/M subunits of purple-bacterial RCs, while PsaA/PsaB are homologous to the homodimeric cores of type I RCs in green sulfur bacteria (PscA) and heliobacteria (PshA).
- **Cyanobacteria** are the only known organisms that combine both types in series, enabling water oxidation. The evolutionary route to this combination (gene transfer, fusion of ancestral systems, or divergence from a common ancestor) is not settled [Unverified].
- PsaA and PsaB in PSI are thought to derive from gene duplication of an ancestral homodimeric core [Inference].
- Chloroplast photosystems descend from cyanobacterial ones through endosymbiosis, and some subunits are encoded in the plastid genome (for example, PsbA, PsbD, PsaA, PsaB), while others are nuclear-encoded.

### Methods for Studying Photosystems

| Method | What it reveals |
| --- | --- |
| X-ray crystallography | Atomic structure of PSII and PSI (especially cyanobacterial) |
| Single-particle cryo-EM | Structures of plant and algal supercomplexes, state-transition complexes, and assembly intermediates |
| Time-resolved serial femtosecond crystallography (X-ray free-electron laser) | Structural intermediates of the OEC S-state cycle |
| Flash-induced O₂ yield (Joliot-type electrode) | S-state oscillation pattern, misses, and double hits |
| EPR spectroscopy | S₂ multiline signal, TyrZ•, TyrD•, P700⁺•, radical pairs |
| Transient absorption spectroscopy | Charge-separation kinetics, P700 oxidation (near 700–830 nm) |
| Chlorophyll fluorescence (OJIP kinetics, PAM) | PSII status, $F_v/F_m$, NPQ |
| 77 K fluorescence | Separates PSII (685, 695 nm) and PSI (720–735 nm) emission |
| Thermoluminescence | Charge recombination in PSII |
| Blue-native PAGE and mass spectrometry | Supercomplex composition and stoichiometry |
| Mutagenesis (site-directed or knockout in cyanobacteria, *Chlamydomonas*, *Arabidopsis*) | Functional role of individual residues and subunits |
| Isolation of thylakoid subfractions (digitonin, mechanical) | Grana versus stroma lamellae composition |

### Applications and Relevance

- **Herbicides:** PSII inhibitors (DCMU, atrazine) block QB. PSI-interacting herbicides such as paraquat divert electrons from PSI to O₂ and generate reactive oxygen species.
- **Crop improvement:** Research targets faster NPQ relaxation, optimized antenna size, enhanced repair, and improved cyclic flow, with the aim of improving light-use efficiency [outcomes remain research-stage].
- **Artificial photosynthesis:** The Mn₄CaO₅ cluster inspires water-oxidation catalysts built from earth-abundant metals.
- **Bio-hybrid devices:** Isolated PSI and PSII have been incorporated onto electrodes for photocurrent generation and biosensing [laboratory-stage].
- **Biosensors and ecotoxicology:** Chlorophyll fluorescence from PSII is a sensitive probe of herbicide, heavy-metal, and temperature stress.
- **Stress physiology:** Fv/Fm and P700 redox measurements diagnose photoinhibition and acceptor-side limitation.

### Common Misconceptions

- **"PSI acts before PSII because of the numbering."** The numbers reflect order of discovery. Electrons flow from PSII to PSI in linear electron flow.
- **"Water is split by P680."** P680⁺ is the oxidant, but water is oxidized at the Mn₄CaO₅ cluster, with TyrZ as the intermediate relay.
- **"Both photosystems produce O₂."** Only PSII evolves O₂.
- **"PSI makes ATP directly."** Neither photosystem makes ATP directly. ATP synthase uses the proton gradient produced by water oxidation, plastoquinol oxidation by cytochrome b₆f, and cyclic flow.
- **"The O₂ comes from CO₂."** The O₂ comes from water.
- **"PSII and PSI are evenly distributed in the membrane."** Land-plant PSII is enriched in grana and PSI in non-appressed regions.
- **"P680 and P700 are just chlorophyll a in solution."** Their redox properties are set by the protein environment and by pigment–pigment coupling, which allows P680⁺ to reach about +1.2 V.
- **"PSI is never damaged."** PSI can undergo severe and slowly reversible photoinhibition under chilling and fluctuating light.
- **"Cyclic electron flow produces NADPH."** It produces ΔpH (and so ATP) without net NADPH or O₂.

**Key Points**

- PSII (water–plastoquinone oxidoreductase) and PSI (plastocyanin–ferredoxin oxidoreductase) operate in series, each using a photon to raise an electron to a more negative potential, forming the Z-scheme.
- PSII uses a type II (quinone) RC with P680, D1/D2 core, CP43/CP47, and the Mn₄CaO₅ cluster. PSI uses a type I (iron–sulfur) RC with P700, a PsaA/PsaB core, and FX, FA, and FB.
- Primary charge separation takes picoseconds. Stabilization steps are much slower on PSII's acceptor side (QB reduction takes sub-milliseconds) and on its donor side (water oxidation takes milliseconds).
- The OEC advances through S states (S₀ to S₄) with each photon. O₂ appears at the S₃ → S₀ transition, and idealized flash sequences give peaks at flashes 3, 7, and 11.
- PSII is concentrated in grana and PSI in stroma lamellae, and mobile carriers (plastoquinone, plastocyanin, ferredoxin) connect them.
- Excitation balance depends on antenna size, stoichiometry, and state transitions governed by LHCII phosphorylation (STN7 and TAP38/PPH1).
- PSII needs continual D1 repair. PSI is more robust but suffers slow-recovering damage under over-reduction, which cyclic flow and photosynthetic control help prevent.
- The two photosystems belong to two ancient RC families, and cyanobacteria alone combine both for oxygenic photosynthesis.

**Conclusion**

Photosystems I and II are complementary solutions to different chemical problems. PSII produces an oxidant strong enough to extract electrons from water and builds the proton gradient's first contribution. PSI produces one of the most reducing species in biology and delivers electrons to ferredoxin, from which NADPH and other products follow. Their antenna systems, spatial segregation, regulatory mechanisms, and repair processes tune them for stable operation across widely varying light. Understanding their architecture, redox energetics, and kinetics provides the foundation for studying electron transport, photoprotection, photosynthetic acclimation, and efforts to engineer or imitate photosynthesis.

**Related Topics**

- Z-scheme and linear electron transport
- Oxygen-evolving complex and the Kok cycle
- Cytochrome b₆f complex and the Q-cycle
- Light-harvesting complexes (LHCII, LHCI, minor antennas)
- State transitions and STN7/TAP38 regulation
- Non-photochemical quenching, PsbS, and the xanthophyll cycle
- Cyclic electron flow (PGR5/PGRL1 and NDH)
- Photoinhibition and the PSII repair cycle
- PSI photoinhibition and photosynthetic control
- Ferredoxin, FNR, and NADPH production
- Photosystem assembly factors and biogenesis
- Type I and type II reaction-center evolution
- Chlorophyll fluorescence and P700 measurements
- Herbicide modes of action
- Artificial photosynthesis and bio-hybrid photoelectrodes