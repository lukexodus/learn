## Photosystem I and Photosystem II


### Overview

Photosystem I (PSI) and Photosystem II (PSII) are the two large, membrane-embedded pigment-protein complexes that perform the primary photochemistry of oxygenic photosynthesis, operating in series to accomplish the thermodynamically demanding task of extracting electrons from water and ultimately delivering them, at high reducing power, to NADP⁺. Despite the potentially confusing historical numbering (PSII acts first in the electron flow sequence, PSI second), each photosystem performs a structurally analogous core function — light-driven charge separation — while differing substantially in their specific electron donors, acceptors, and downstream products.

### Shared Core Principle: Photochemical Charge Separation

Both photosystems share a common mechanistic logic at their core:

1. Antenna pigments within the surrounding light-harvesting complex absorb photons and funnel excitation energy via resonance energy transfer to a specialized pair of reaction-center chlorophyll a molecules (the "special pair")
2. This excitation energy drives **charge separation**: an electron is ejected from the excited special pair chlorophyll to a nearby electron acceptor molecule, generating a powerful oxidant (the now electron-deficient special pair) and initiating a chain of increasingly stable electron transfer steps
3. The oxidized special pair chlorophyll must then be re-reduced by an external electron donor to reset the reaction center for another photochemical cycle

The two photosystems are named for the wavelength of light optimally absorbed by their respective reaction-center special pair: **P680** for PSII (absorption maximum ~680 nm) and **P700** for PSI (absorption maximum ~700 nm).

### Photosystem II: Structure and Function

#### Reaction Center and Water-Splitting

- P680 is among the strongest biological oxidants known, with an extremely positive redox potential — a property essential to its unique physiological role, since it must be capable of extracting electrons from water ($E^{\circ\prime}$ for the $O_2$/$H_2O$ couple is +0.82 V), the most thermodynamically demanding electron donor used by any known photosystem
- Upon photoexcitation and charge separation, the oxidized P680⁺ is re-reduced by electrons ultimately derived from water, via the **oxygen-evolving complex (OEC)**, also called the water-splitting complex

#### Oxygen-Evolving Complex

$$2\ H_2O \rightarrow O_2 + 4H^+ + 4e^-$$

- The OEC contains a **manganese cluster** (a $Mn_4CaO_5$ cluster, coordinating four manganese ions, one calcium ion, and bridging oxygen atoms) that cycles through a series of five distinct oxidation states (the **S-states, $S_0$ through $S_4$**, in the classically described Kok cycle) as it sequentially extracts four electrons from two water molecules
- Each photon absorption event and subsequent charge separation advances the Mn cluster by one S-state; upon reaching the $S_4$ state, the complex releases molecular oxygen and resets to $S_0$, ready for another four-photon cycle
- This is the sole known biological mechanism for the oxidation of water to molecular oxygen, and it is the ultimate physiological source of essentially all atmospheric and dissolved oxygen on Earth
- **[Inference]** Substantial mechanistic detail of the OEC's precise catalytic cycle (particularly the exact sequence of proton and electron release at each S-state transition) continues to be refined through ongoing structural and spectroscopic research, though the overall four-photon, S-state cycling framework is well established

#### Electron Transfer Chain Within PSII

Following charge separation, the electron proceeds through a short internal chain:

$$P680^* \rightarrow \text{Pheophytin} \rightarrow Q_A \text{ (bound plastoquinone)} \rightarrow Q_B \text{ (mobile plastoquinone)}$$

- $Q_B$, after accepting two electrons (across two separate photochemical turnovers) and two protons from the stroma, is released from PSII as fully reduced plastoquinol ($PQH_2$), diffusing within the membrane to the cytochrome $b_6f$ complex

### Photosystem I: Structure and Function

#### Reaction Center and Electron Acceptor Chain

- P700, upon photoexcitation, transfers its electron through a chain of internal acceptors: a specialized chlorophyll a molecule ($A_0$), a phylloquinone ($A_1$, vitamin K1 derivative), and a series of three iron-sulfur clusters ($F_X$, $F_A$, $F_B$)
- The electron is ultimately delivered to **ferredoxin**, a small, soluble iron-sulfur protein on the stromal side of the thylakoid membrane

#### Re-reduction of P700

- The oxidized P700⁺ is re-reduced by electrons delivered from **plastocyanin**, the mobile, lumen-soluble copper-containing carrier that received those electrons from the cytochrome $b_6f$ complex — linking PSII's output to PSI's input and completing the overall linear electron transport chain

#### Downstream NADPH Production

$$2\ \text{Ferredoxin}_{(reduced)} + NADP^+ + H^+ \xrightarrow{\text{Ferredoxin-NADP}^+ \text{ reductase (FNR)}} 2\ \text{Ferredoxin}_{(oxidized)} + NADPH$$

- **Ferredoxin-NADP⁺ reductase (FNR)** catalyzes the final electron transfer step, generating NADPH — the primary reducing-equivalent product of the entire light-dependent electron transport chain, subsequently used by the Calvin-Benson cycle for carbon reduction

### Comparative Table: PSII vs. PSI

| Feature | Photosystem II | Photosystem I |
| --- | --- | --- |
| Reaction center pigment | P680 | P700 |
| Electron donor | Water (via OEC/Mn cluster) | Plastocyanin |
| Electron acceptor chain | Pheophytin → $Q_A$ → $Q_B$ | $A_0$ → $A_1$ → Fe-S clusters → ferredoxin |
| Final electron destination | Plastoquinone pool | NADP⁺ (via ferredoxin, FNR) |
| Byproduct | $O_2$ | NADPH |
| Redox potential of oxidized special pair | Very high (strong oxidant, capable of splitting water) | Comparatively lower |

### Diagram: Linear Electron Flow Through PSII and PSI (svg_diagram)

```mermaid
flowchart LR
    H2O["H2O"] -->|OEC, Mn4CaO5 cluster<br/>S-state cycle| O2["O2 + 4H+"]
    H2O -->|electrons| P680["PSII: P680"]
    P680 -->|light-driven charge separation| Pheo["Pheophytin"]
    Pheo --> QA["QA bound plastoquinone"]
    QA --> QB["QB, released as PQH2"]
    QB -->|diffuses to| Cytb6f["Cytochrome b6f complex<br/>plus proton pumping"]
    Cytb6f -->|via plastocyanin| P700["PSI: P700"]
    P700 -->|light-driven charge separation| A0["A0 chlorophyll"]
    A0 --> A1["A1 phylloquinone"]
    A1 --> FeS["Fx, FA, FB iron-sulfur clusters"]
    FeS --> Fd["Ferredoxin"]
    Fd -->|FNR| NADPH["NADPH"]
```

### The Two-Photosystem "Z-Scheme" Rationale

- The historical **Z-scheme** diagram (plotting redox potential on the vertical axis against the sequence of electron carriers) visually illustrates why two separate photosystems, each contributing a discrete "uphill" light-driven energy boost, are required: no single photosystem's light-driven energy input is sufficient to span the full redox potential range from water ($+0.82\ V$) to NADP⁺ ($-0.32\ V$)
- PSII's photochemistry raises electron energy from the very positive potential needed to oxidize water up to an intermediate level (feeding the plastoquinone pool); PSI's photochemistry then provides a second energy boost, raising electrons from that intermediate level up to the sufficiently negative potential required to reduce NADP⁺
- This two-step, series arrangement is the direct functional payoff of the evolutionary photosystem fusion event that distinguishes oxygenic from single-photosystem anoxygenic photosynthesis

### Photoinhibition and the PSII Repair Cycle

- PSII, due to the extreme oxidizing power required at P680⁺ and its role in handling reactive water-splitting chemistry, is particularly susceptible to light-induced photodamage, primarily targeting the **D1 protein**, a core reaction-center subunit
- Under excess light, D1 undergoes accelerated damage and must be continuously degraded and resynthesized (a dedicated PSII repair cycle involving partial photosystem disassembly, D1 replacement, and reassembly) to maintain functional PSII populations — a significant ongoing metabolic cost under high-light conditions
- **[Inference]** The precise balance between photoprotective mechanisms (such as non-photochemical quenching) and the D1 repair cycle in determining an organism's overall high-light tolerance varies across species and is an active area of plant physiology research

### Worked Example: Predicting the Effect of DCMU Herbicide

**Example**

DCMU (a widely used experimental and historically agricultural herbicide) is known to bind the $Q_B$ site on PSII, blocking plastoquinone binding.

Prediction: With $Q_B$ site occupied by DCMU, electrons from $Q_A$ cannot be passed forward to the plastoquinone pool. Charge separation at P680 can still occur, and initial electron transfer to pheophytin and $Q_A$ proceeds, but the chain becomes blocked at $Q_A \rightarrow Q_B$. This causes $Q_A$ to remain in its reduced state, preventing further productive charge separation cycles at P680 (since a reduced $Q_A$ cannot accept another electron), effectively halting linear electron flow to PSI and downstream NADPH/ATP production, while the oxygen-evolving complex may continue briefly until the entire electron transport chain reaches a fully blocked, reduced state. This illustrates why DCMU is a standard experimental tool for isolating and studying PSII-specific electron transfer independent of downstream chain components, as well as its historical use as a photosynthesis-inhibiting herbicide.

### Conclusion

Photosystem II and Photosystem I together constitute a two-stage, series-connected photochemical system that collectively spans the full redox potential range required to extract electrons from water and deliver them at high reducing power to NADP⁺. PSII's unique water-splitting oxygen-evolving complex and PSI's ferredoxin/FNR-mediated NADPH production represent the defining functional specializations of each photosystem, connected by the intermediate plastoquinone pool, cytochrome $b_6f$ complex, and plastocyanin, forming the complete linear electron transport pathway underlying the light-dependent reactions.

**Related Topics**

- Cytochrome b6f complex and the Q-cycle in chloroplasts
- Oxygen-evolving complex Mn4CaO5 cluster and Kok S-state cycle
- Z-scheme redox potential diagram in detail
- Cyclic electron flow around Photosystem I
- D1 protein turnover and the PSII repair cycle
- Ferredoxin-NADP+ reductase structure and regulation
- Herbicide mechanisms targeting photosynthetic electron transport