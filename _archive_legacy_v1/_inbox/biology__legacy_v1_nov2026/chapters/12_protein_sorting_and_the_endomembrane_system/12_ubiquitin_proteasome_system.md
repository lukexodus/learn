## Ubiquitin Proteasome System


### Overview

The **ubiquitin-proteasome system (UPS)** is the main pathway for selective protein degradation in the cytosol and nucleus of eukaryotic cells. It also handles substrates extracted from the endoplasmic reticulum (ER), mitochondria, and other membranes. It works in two stages:

1. **Tagging.** A cascade of three enzyme classes (E1, E2, E3) covalently attaches the small protein **ubiquitin** (Ub) to a lysine of the target, usually as a polyubiquitin chain.
2. **Destruction.** The **26S proteasome**, a roughly 2.5 MDa ATP-dependent protease, recognizes the tagged protein, removes and recycles the ubiquitin, unfolds the substrate, and cleaves it into short peptides.

Ubiquitination is also a general signaling code. Depending on chain type, it regulates trafficking, DNA repair, kinase signaling, and inflammation, not only degradation.

Nomenclature follows human genes with yeast names noted where useful. Counts are approximate and vary by annotation.

**Key Points**

- Ubiquitin is a 76-residue, about 8.6 kDa protein with a β-grasp fold. It is attached through its C-terminal Gly76 to a substrate Lys (or, less often, Met1, Cys, Ser, or Thr) by an isopeptide (or peptide/ester) bond.
- Humans encode 2 Ub-activating enzymes (UBA1, UBA6), about 40 E2s, more than 600 E3s, and about 100 deubiquitinases (DUBs). E3s provide most substrate specificity.
- Chain linkage forms a "ubiquitin code". K48-linked and K11-linked chains (and branched K11/K48 chains) are the principal proteasome-targeting signals. K63-linked and M1-linked chains mostly signal non-degradative outcomes.
- Substrates are selected through **degrons**: short sequence motifs, terminal residues, post-translational modifications, or exposed hydrophobic patches recognized by specific E3s.
- The 26S proteasome is a 20S core particle (CP; four stacked heptameric rings α₇β₇β₇α₇) capped by one or two 19S regulatory particles (RP) containing the AAA+ ATPase ring Rpt1–6, ubiquitin receptors, and the deubiquitinase Rpn11.
- Energy is consumed at three points: E1 activation of each Ub (ATP to AMP + PPᵢ), ATP-driven unfolding and translocation by the Rpt ring, and ATP-dependent assembly and extraction steps (for example p97/VCP).
- The UPS is wired into the endomembrane system through **ER-associated degradation (ERAD)**, ubiquitin-dependent endosomal sorting, and mitochondrial protein quality control.
- Proteasome inhibitors (bortezomib, carfilzomib, ixazomib) treat multiple myeloma. Molecular glues and PROTACs repurpose E3 ligases to degrade disease proteins.
- Behavior of specific E3–substrate pairs, chain preferences, and kinetics varies with cell type, species, and experimental system.

### Components at a Glance

| Component | Approximate numbers (human) | Core role |
| --- | --- | --- |
| Ubiquitin | 4 genes (*UBB*, *UBC*, *UBA52*, *RPS27A*) | Modifier; *UBB* and *UBC* encode polyubiquitin precursors, *UBA52* and *RPS27A* encode Ub–ribosomal protein fusions |
| E1 (activating) | 2 for Ub (UBA1, UBA6) | ATP-dependent Ub activation |
| E2 (conjugating) | About 40 | Carries Ub as a thioester; often determines chain linkage |
| E3 (ligases) | More than 600 (RING about 600, HECT 28, RBR about 14) | Substrate recognition and Ub transfer |
| DUBs | About 100 in 7 families | Remove or edit Ub; maintain free Ub |
| Ub-binding proteins | Hundreds (UBA, UIM, CUE, UBZ, NZF, Pru and others) | Decode chains |
| p97/VCP (Cdc48) | Cofactors such as UFD1–NPL4 | AAA+ segregase that extracts ubiquitinated proteins from complexes and membranes |
| 26S proteasome | 20S: 28 subunits; 19S: about 19 subunits | Degrades ubiquitinated substrates |

### Ubiquitin: Structure and Genes

Ubiquitin is among the most conserved eukaryotic proteins; human and yeast Ub differ at only three positions. Key structural features:

- **β-grasp fold** with a flexible C-terminal tail ending in Gly-Gly (Gly75–Gly76), the site of covalent attachment.
- **Seven lysines** (K6, K11, K27, K29, K33, K48, K63) and the N-terminal Met1 can each be acceptor sites for further Ub molecules.
- **Hydrophobic surface patches** (the Ile44 patch containing Leu8, Ile44, His68, Val70; and the Ile36 patch) are the main contact surfaces for ubiquitin-binding domains.

Ub is expressed as in-frame fusions (polyubiquitin from *UBB* and *UBC*; Ub–ribosomal protein fusions from *UBA52* and *RPS27A*) that DUBs cleave into monomers. This maintains the free Ub pool, which rises under stress through increased *UBB* and *UBC* transcription. Ubiquitin-like modifiers with related folds and cascades include SUMO, NEDD8, ISG15, UFM1, URM1, FAT10, and the autophagy conjugates ATG8 and ATG12. FAT10 can target substrates to the proteasome directly.

### The Conjugation Cascade

#### Step-by-Step Chemistry

1. **Activation (E1).** The E1 binds ATP and Ub, forming a Ub–AMP adenylate at the Ub C-terminus (with release of PPᵢ), then forms a thioester between the Ub C-terminus and the E1 active-site Cys.

$$\mathrm{Ub} + \mathrm{ATP} \rightarrow \mathrm{Ub{-}AMP} + \mathrm{PP_i}$$

2. **Transthiolation (E2).** Ub moves from the E1 Cys to the active-site Cys of an E2, forming an E2~Ub thioester ("~" denotes the high-energy thioester).
3. **Ligation (E3).** The E3 brings the E2~Ub and the substrate together, and an isopeptide bond forms between the Ub C-terminus and the ε-amino group of a substrate Lys.
4. **Elongation.** Repeated cycles add Ub to a lysine (or Met1) of the previous Ub, building a chain. Some E3s build chains alone. In other cases one E2 or E3 "primes" and another elongates (for example UBE2C primes and UBE2S elongates K11 chains on the anaphase-promoting complex).

```mermaid
flowchart TD
    A["Free ubiquitin"] --> B["E1 activates Ub: ATP to AMP + PPi, then E1~Ub thioester"]
    B --> C["E2 receives Ub by transthiolation: E2~Ub"]
    C --> D{"E3 class"}
    D -->|"RING / U-box"| E["E3 scaffolds E2~Ub and substrate; direct transfer to substrate Lys"]
    D -->|"HECT"| F["Ub moves from E2 to E3 Cys, then to substrate Lys"]
    D -->|"RBR"| G["Ub moves to RING2 Cys, then to substrate Lys"]
    E --> H["Substrate with mono- or polyubiquitin"]
    F --> H
    G --> H
    H --> I{"Ubiquitin code"}
    I -->|"K48, K11, branched K11/K48 chains"| J["26S proteasome degradation"]
    I -->|"K63, M1, mono-Ub"| K["Signaling, trafficking, repair"]
    J --> L["Rpn11 and other DUBs recycle Ub"]
    K --> M["DUBs edit or remove Ub"]
    L --> A
    M --> A
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img" aria-label="Ubiquitin conjugation cascade (svg_diagram)">
<title>Ubiquitin Conjugation Cascade (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" stroke="#d1d5db" />
<text x="450" y="22" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#111827">Ubiquitin Conjugation Cascade (svg_diagram)</text>
<rect x="20" y="50" width="110" height="60" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="75" y="72" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">Ubiquitin</text>
<text x="75" y="88" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">76 aa; Gly76</text>
<text x="75" y="101" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">C-terminus</text>
<rect x="190" y="50" width="130" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="255" y="72" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">E1</text>
<text x="255" y="88" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">UBA1, UBA6</text>
<rect x="380" y="50" width="130" height="60" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="445" y="72" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">E2</text>
<text x="445" y="88" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">about 40 in humans</text>
<rect x="570" y="50" width="140" height="60" rx="8" fill="#fae8ff" stroke="#a21caf" />
<text x="640" y="72" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">E3</text>
<text x="640" y="88" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">more than 600 in humans</text>
<rect x="770" y="50" width="110" height="60" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="825" y="72" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">Substrate</text>
<text x="825" y="88" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Lys or Met1</text>
<line x1="130" y1="80" x2="188" y2="80" stroke="#374151" stroke-width="2" marker-end="url(#arrU)" />
<line x1="320" y1="80" x2="378" y2="80" stroke="#374151" stroke-width="2" marker-end="url(#arrU)" />
<line x1="510" y1="80" x2="568" y2="80" stroke="#374151" stroke-width="2" marker-end="url(#arrU)" />
<line x1="710" y1="80" x2="768" y2="80" stroke="#374151" stroke-width="2" marker-end="url(#arrU)" />
<text x="255" y="132" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">1. ATP to AMP + PPi;</text>
<text x="255" y="146" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">E1~Ub thioester (Cys)</text>
<text x="445" y="132" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">2. Transthiolation:</text>
<text x="445" y="146" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">E2~Ub thioester (Cys)</text>
<text x="640" y="132" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">3. Substrate recognition;</text>
<text x="640" y="146" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Ub transfer (RING/HECT/RBR)</text>
<text x="825" y="132" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">4. Isopeptide bond</text>
<text x="825" y="146" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">to Lys amino group</text>
<text x="450" y="190" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">Chain type and linkage determine fate</text>
<line x1="40" y1="198" x2="860" y2="198" stroke="#9ca3af" stroke-width="1" />
<line x1="155" y1="200" x2="155" y2="213" stroke="#374151" stroke-width="2" marker-end="url(#arrU)" />
<line x1="450" y1="200" x2="450" y2="213" stroke="#374151" stroke-width="2" marker-end="url(#arrU)" />
<line x1="745" y1="200" x2="745" y2="213" stroke="#374151" stroke-width="2" marker-end="url(#arrU)" />
<rect x="30" y="215" width="250" height="70" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="155" y="240" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">K48, K11, branched K11/K48</text>
<text x="155" y="258" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Proteasomal degradation</text>
<text x="155" y="273" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">(cell cycle, ERAD, quality control)</text>
<rect x="325" y="215" width="250" height="70" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="450" y="240" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">K63, M1 (linear)</text>
<text x="450" y="258" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Signaling and trafficking</text>
<text x="450" y="273" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">(NF-κB, DNA repair, endocytic sorting)</text>
<rect x="620" y="215" width="250" height="70" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="745" y="240" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">Mono- or multi-monoubiquitin</text>
<text x="745" y="258" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Function and location changes</text>
<text x="745" y="273" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">(endocytosis, histone regulation)</text>
<line x1="155" y1="285" x2="155" y2="308" stroke="#374151" stroke-width="2" marker-end="url(#arrU)" />
<line x1="450" y1="285" x2="450" y2="308" stroke="#374151" stroke-width="2" marker-end="url(#arrU)" />
<line x1="745" y1="285" x2="745" y2="308" stroke="#374151" stroke-width="2" marker-end="url(#arrU)" />
<rect x="150" y="310" width="600" height="42" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="450" y="328" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Deubiquitinases (about 100 in humans) trim, edit, and remove chains and recycle ubiquitin;</text>
<text x="450" y="343" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Rpn11 releases chains at the proteasome</text>
<text x="450" y="376" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#374151">E1/E2/E3 = ubiquitin-activating/conjugating/ligating enzymes; ~ = thioester bond; PPi = pyrophosphate;</text>
<text x="450" y="390" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#374151">ERAD = ER-associated degradation.</text>
</svg>

#### E3 Ligase Classes

| Class | Catalytic mechanism | Representative members | Notes |
| --- | --- | --- | --- |
| RING | Scaffolds E2~Ub and substrate; Ub transferred directly from E2 to substrate | MDM2, cIAP1/2, TRAF6, cullin-RING ligases (CRLs), APC/C | Largest class; E2 identity often fixes chain type |
| U-box | RING-like fold without zinc | CHIP (STUB1), UBE4B | CHIP links Hsp70/Hsp90 chaperones to ubiquitination |
| HECT | Ub is first moved to a catalytic Cys on the E3, then to substrate | NEDD4 family (NEDD4, NEDD4L, ITCH, SMURFs, WWPs), HUWE1, E6AP (UBE3A) | N-terminal domains (for example WW) bind substrates; C-lobe determines linkage |
| RBR (RING-between-RING) | RING1 binds E2~Ub; Ub moves to a Cys in RING2; then to substrate | Parkin (PRKN), HOIP (RNF31, LUBAC), ARIH1 | Often autoinhibited and activated by phosphorylation, ubiquitin binding, or neddylated cullins |
| RCR (RING-Cys-relay) | Relay of Ub through two Cys residues | MYCBP2 | Esterifies Thr or Ser (reported) |

**Cullin-RING ligases (CRLs).** CRLs are the largest E3 family (about 20% of UPS-dependent degradation is often attributed to them [Inference: estimates vary]). They are modular: a cullin scaffold (CUL1, 2, 3, 4A/B, 5, 7, 9) binds the RING protein RBX1 (or RBX2) at one end and a substrate-receptor module at the other.

| CRL | Adaptor and receptor | Example substrates and degrons |
| --- | --- | --- |
| SCF (CRL1) | Skp1 plus an F-box protein (about 69 in humans) | β-TrCP: phosphorylated DSGxxS (IκBα, β-catenin); FBXW7: phospho-degron CPD (cyclin E, c-Myc); Skp2: p27 phospho-Thr187 |
| CRL2 | Elongin B/C plus VHL or other substrate receptors | VHL: hydroxylated HIF-α; KLHDC2 recognizes C-terminal Gly-Gly degrons |
| CRL3 | BTB-domain proteins | KEAP1 (NRF2), KLHL3 (WNK kinases), SPOP |
| CRL4 | DDB1 plus DCAF receptors | CRBN (target of thalidomide analogs), Cdt2 (Cdt1, coupled to PCNA through a PIP degron) |
| CRL5, CRL7, CRL9 | Elongin B/C with SOCS-box proteins; others | Various |

CRLs are activated by **neddylation**: the Ub-like modifier NEDD8 is attached to a conserved cullin Lys by its own E1 (NAE1–UBA3), E2s (UBE2M, UBE2F), and the RBX/DCN1 machinery. The COP9 signalosome (CSN) removes NEDD8, and CAND1 helps exchange substrate receptors. The NAE inhibitor pevonedistat (MLN4924) blocks CRL activation and has been studied in clinical trials.

**Anaphase-promoting complex/cyclosome (APC/C).** The APC/C is a large (about 1.2 MDa) multi-subunit RING E3 for cell-cycle control. Coactivators Cdc20 and Cdh1 (FZR1) recognize **destruction boxes** (D-box, R-x-x-L) and **KEN boxes** in substrates such as cyclin B1 and securin, so ubiquitination timing is controlled by the cell-cycle regulatory network.

### The Ubiquitin Code

Ubiquitin can be attached as a single moiety, as multiple monoubiquitins, or as chains. Chains can be homotypic (one linkage), heterotypic (mixed linkage), or branched (a Ub modified at two sites).

| Linkage | Typical roles | Examples of enzymes and decoders |
| --- | --- | --- |
| K48 | Primary proteasomal degradation signal | Many E3s; OTUB1 and others (DUBs); Rpn10, Rpn13, shuttle factors |
| K11 | Cell cycle and ERAD degradation | APC/C with UBE2S; Cezanne (OTUD7B) cleaves K11 |
| K63 | Signaling (NF-κB, DNA damage response), endocytic sorting, autophagy | UBC13–UEV1A with TRAF6; RNF168; CYLD, AMSH, BRCC36 (DUBs); ESCRT-0 and TAB2/3 UBDs |
| M1 (linear) | NF-κB activation, immune signaling | LUBAC (HOIP, HOIL-1L, SHARPIN); OTULIN removes; NEMO UBAN domain reads |
| K6 | Mitochondrial quality control, DNA damage (reported) | BRCA1-BARD1, Parkin; USP30 (reported) |
| K27 | Immune signaling, DNA damage (reported) | Various |
| K29 and K33 | Proteasomal and non-proteasomal regulation (less characterized) | HECT E3s such as UBE3C; TRABID (ZRANB1) cleaves K29/K33 |
| Branched (K11/K48, K29/K48, K48/K63) | Enhanced degradation signal; signal integration | UBR5, HUWE1, APC/C; UBE3C (reported) |
| Mono- and multi-mono | Endocytosis, histone regulation (H2AK119ub, H2BK120ub), DNA repair | Various |

**Additional layers of regulation**

- **Chain length and conformation.** K48 chains pack in compact conformations exposing the Ile44 patch. K63 and M1 chains adopt extended structures. For efficient degradation, a K48 chain of at least four Ub is generally an effective in vitro signal (variable by substrate).
- **Ubiquitin modifications.** Phosphorylation (PINK1 phosphorylates Ser65, activating Parkin), acetylation, and attachment of Ub-like modifiers (SUMO, NEDD8) can modify chains.
- **Non-canonical targets.** Ubiquitination can occur on Ser/Thr (ester) and Cys (thioester) residues, and on non-protein targets such as lipopolysaccharide and glycans (reported).

### Degrons and Substrate Selection

A **degron** is the minimal element sufficient to make a protein a target of degradation. Selection is mostly decided by whether an E3 recognizes the degron.

| Degron class | Features | Recognizing E3 or pathway |
| --- | --- | --- |
| N-degron (N-end rule) | Destabilizing N-terminal residue (after Met removal or protease cleavage). Primary: type 1 basic (Arg, Lys, His), type 2 bulky hydrophobic (Phe, Leu, Trp, Tyr, Ile). Secondary: Asp, Glu (arginylated by ATE1), Asn, Gln (deamidated then arginylated) | UBR1, UBR2, UBR4, UBR5 (Arg/N-recognins); Ac/N-degron: MARCH6 (Doa10 in yeast); Pro/N-degron: GID/CTLH; Gly/N-degron: ZYG11B, ZER1 |
| C-degron | Specific C-terminal residues, for example Gly-Gly, Arg-Gly, or terminal Glu | KLHDC2, KLHDC3, KLHDC10, APPBP2, DCAF12 (CRL2 and CRL4 receptors) |
| Destruction box and KEN box | R-x-x-L (D-box), KEN | APC/C–Cdc20 or Cdh1 |
| Phosphodegron | Phosphorylated short motifs | β-TrCP (DSGxxS), FBXW7 (CPD), Skp2 |
| Hydroxylation-dependent degron | Prolyl hydroxylation of HIF-α (Pro402 and Pro564 in HIF-1α) by PHD enzymes (oxygen-dependent) | VHL (CRL2) |
| PIP degron | PCNA-interacting peptide on chromatin-bound substrates | CRL4–Cdt2 |
| PEST regions | Pro, Glu, Ser, Thr-rich segments (often phosphorylated) | Various; evidence is correlative for many cases |
| Misfolding or hydrophobic-patch degron | Exposed hydrophobic stretches, unassembled subunits, mislocalized proteins | Quality-control E3s: CHIP, UBR1, San1 (yeast nucleus), HRD1, gp78, RNF126 |
| Ubiquitin-independent | Intrinsically disordered initiation region | Direct proteasome engagement (below) |

**Chaperone-assisted quality control.** Hsp70 and Hsp90 bind exposed hydrophobic segments of misfolded proteins. If refolding fails, co-chaperones (for example BAG1) and the U-box E3 CHIP link the substrate to ubiquitination and proteasomal delivery. BAG6 and RNF126 handle some mislocalized or ribosome-stalled products.

### Delivery to the Proteasome

Ubiquitinated substrates reach the proteasome in three ways:

1. **Direct recognition** by intrinsic proteasomal Ub receptors: **Rpn10 (PSMD4)** with ubiquitin-interacting motifs (UIMs), **Rpn13 (ADRM1)** with a Pru domain, and the large scaffold **Rpn1 (PSMD2)**.
2. **Shuttle factors** that carry a UBL domain (binds the proteasome) and a UBA domain (binds polyubiquitin): Rad23 (RAD23A/B), Dsk2 (ubiquilins), Ddi1 (DDI1/DDI2).
3. **Extraction by p97/VCP (Cdc48).** This AAA+ ATPase, with cofactors UFD1–NPL4 (which bind and unfold the Ub chain) and others, segregates ubiquitinated proteins from complexes, chromatin, organelle membranes, and the ER, and hands them off to the proteasome, often through shuttle factors.

Proteasome-associated DUBs and ligases tune the chains: **USP14 (Ubp6)** docks on Rpn1, **UCHL5 (UCH37)** on Rpn13, and the E3 UBE3C and ubiquitin-binding proteins can remodel chains (for example UBE3C extends K29-containing branched chains, reported).

### The 26S Proteasome Architecture

#### Core Particle (20S)

The 20S core is a barrel-shaped (about 15 nm long, 11 nm wide) stack of four rings, α₇β₇β₇α₇, forming three internal chambers: two antechambers (α–β interface) and a central catalytic chamber (β–β).

- **α subunits (PSMA1–7)** form the outer rings. Their N-terminal tails block the substrate entry channel in the latent 20S (the "gate"). The α-rings also contain docking pockets that bind regulatory particle tails.
- **β subunits (PSMB1–7)** form the inner rings. Three of seven per ring are catalytically active (β1, β2, β5). The catalytic nucleophile is the N-terminal threonine (Thr1) exposed after autocatalytic removal of the β-propeptide (Ntn-hydrolase mechanism).

| Active subunit | Gene | Specificity (cleaves after) | Standard fluorogenic substrate |
| --- | --- | --- | --- |
| β1 | PSMB6 | Acidic residues (caspase-like, peptidyl-glutamyl peptide hydrolyzing) | Z-LLE-βNA |
| β2 | PSMB7 | Basic residues (trypsin-like) | Z-LRR-AMC (or Boc-LRR-AMC) |
| β5 | PSMB5 | Hydrophobic residues (chymotrypsin-like) | Suc-LLVY-AMC |

**Variants of the catalytic core**

- **Immunoproteasome:** β1i (LMP2, PSMB9), β2i (MECL-1, PSMB10), and β5i (LMP7, PSMB8) replace β1, β2, and β5. Induced by interferon-γ and TNF, it produces peptides with hydrophobic or basic C-termini suited to MHC class I peptide loading.
- **Thymoproteasome:** β5t (PSMB11) in cortical thymic epithelial cells, with roles in CD8⁺ T cell positive selection.
- **Spermatoproteasome:** α4s (PSMA8) in germ cells (reported).

#### Regulatory Particle (19S)

The 19S RP has a **base** and a **lid**, with about 19 distinct subunits in total.

| Sub-complex | Subunits | Function |
| --- | --- | --- |
| Base: AAA+ ring | Rpt1–Rpt6 (PSMC2, 1, 4, 6, 3, 5) in the ring order Rpt1–Rpt2–Rpt6–Rpt3–Rpt4–Rpt5 | ATP-driven unfolding and translocation; ring pore loops grip the substrate; C-terminal tails (with HbYX motifs) dock into α-ring pockets and open the gate |
| Base: scaffolds and receptors | Rpn1 (PSMD2), Rpn2 (PSMD1), Rpn10 (PSMD4), Rpn13 (ADRM1) | Receptor and docking function; Rpn1 binds shuttle factors and USP14 |
| Lid | Rpn3, Rpn5, Rpn6, Rpn7, Rpn8, Rpn9, Rpn11 (PSMD14), Rpn12, Rpn15 (Sem1/DSS1) | Scaffold for deubiquitination; Rpn11 is a JAMM/MPN⁺ Zn²⁺ metalloprotease; Rpn8 and Rpn11 form the active heterodimer |

**Alternative regulators.** The 20S can also be capped or modulated by **PA28αβ (11S, REGαβ)**, **PA28γ (REGγ)**, **PA200 (PSME4; Blm10 in yeast)**, and **PI31 (PSMF1)**. These stimulate peptide hydrolysis without ubiquitin-dependent unfolding or serve special functions (for example antigen processing and DNA repair). Hybrid proteasomes carry a 19S on one end and an activator on the other.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="100%" role="img" aria-label="26S proteasome architecture (svg_diagram)">
<title>26S Proteasome Architecture (svg_diagram)</title>
<rect width="900" height="450" fill="#ffffff" stroke="#d1d5db" />
<text x="450" y="22" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#111827">26S Proteasome Architecture (svg_diagram)</text>
<rect x="120" y="36" width="180" height="26" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="210" y="53" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">Ubiquitinated substrate</text>
<line x1="210" y1="62" x2="210" y2="93" stroke="#374151" stroke-width="2" marker-end="url(#arrP)" />
<rect x="80" y="95" width="125" height="100" fill="#dbeafe" stroke="#1d4ed8" />
<text x="142" y="115" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">19S lid</text>
<text x="142" y="133" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Rpn3, 5–9, 12, 15</text>
<text x="142" y="150" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Rpn11 (DUB)</text>
<rect x="205" y="95" width="135" height="100" fill="#dcfce7" stroke="#15803d" />
<text x="272" y="115" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">19S base</text>
<text x="272" y="133" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Rpt1–6 AAA+ ring</text>
<text x="272" y="148" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Rpn1, Rpn2</text>
<text x="272" y="163" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">Rpn10, Rpn13</text>
<text x="272" y="178" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111827">(Ub receptors)</text>
<rect x="100" y="205" width="220" height="28" fill="#fef9c3" stroke="#a16207" />
<text x="210" y="223" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">α ring (α1–7): gate</text>
<rect x="100" y="233" width="220" height="28" fill="#fee2e2" stroke="#b91c1c" />
<text x="210" y="251" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">β ring (β1–7)</text>
<rect x="100" y="261" width="220" height="28" fill="#fee2e2" stroke="#b91c1c" />
<text x="210" y="279" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">β ring (β1–7)</text>
<rect x="100" y="289" width="220" height="28" fill="#fef9c3" stroke="#a16207" />
<text x="210" y="307" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">α ring (α1–7)</text>
<line x1="210" y1="317" x2="210" y2="345" stroke="#374151" stroke-width="2" marker-end="url(#arrP)" />
<text x="210" y="362" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">Peptides (about 3–25 residues)</text>
<line x1="340" y1="125" x2="392" y2="125" stroke="#9ca3af" stroke-width="1" />
<text x="400" y="128" font-family="Arial, sans-serif" font-size="12" fill="#111827">Rpn10, Rpn13: ubiquitin receptors; Rpn1 docks shuttle factors</text>
<line x1="340" y1="150" x2="392" y2="150" stroke="#9ca3af" stroke-width="1" />
<text x="400" y="153" font-family="Arial, sans-serif" font-size="12" fill="#111827">Rpt1–6: ATP-driven unfolding and translocation</text>
<text x="400" y="178" font-family="Arial, sans-serif" font-size="12" fill="#111827">Rpn11 (lid): removes the Ub chain en bloc (JAMM, Zn²⁺)</text>
<line x1="320" y1="219" x2="392" y2="219" stroke="#9ca3af" stroke-width="1" />
<text x="400" y="222" font-family="Arial, sans-serif" font-size="12" fill="#111827">Rpt C-terminal tails dock into α-ring pockets and open the gate</text>
<line x1="320" y1="261" x2="392" y2="261" stroke="#9ca3af" stroke-width="1" />
<text x="400" y="244" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Active sites (N-terminal Thr) face the chamber:</text>
<text x="400" y="262" font-family="Arial, sans-serif" font-size="12" fill="#111827">β1: caspase-like (after acidic residues)</text>
<text x="400" y="278" font-family="Arial, sans-serif" font-size="12" fill="#111827">β2: trypsin-like (after basic residues)</text>
<text x="400" y="294" font-family="Arial, sans-serif" font-size="12" fill="#111827">β5: chymotrypsin-like (after hydrophobic residues)</text>
<text x="20" y="396" font-family="Arial, sans-serif" font-size="10" fill="#374151">Variants: the immunoproteasome swaps β1, β2, β5 for β1i, β2i, β5i; the thymoproteasome uses β5t;</text>
<text x="20" y="410" font-family="Arial, sans-serif" font-size="10" fill="#374151">alternative caps (PA28αβ, PA28γ, PA200) can replace or join the 19S on the 20S core.</text>
<text x="20" y="424" font-family="Arial, sans-serif" font-size="10" fill="#374151">DUB = deubiquitinase; Ub = ubiquitin; AAA+ = ATPases associated with diverse cellular activities.</text>
</svg>

### Mechanism of Substrate Degradation

1. **Binding.** Polyubiquitin binds Rpn10, Rpn13, and Rpn1 (directly or through shuttle factors).
2. **Engagement.** The AAA+ ring must grip an unstructured **initiation region** of the substrate, on the order of 20–30 residues. Substrates without such a region may need prior unfolding by p97 or chaperones.
3. **Gate opening.** Substrate engagement and Rpt tail docking stabilize the open state of the α-ring gate, a conformational switch seen in cryo-EM structures of substrate-engaged proteasomes.
4. **Translocation and unfolding.** The Rpt1–6 hexamer forms a spiral staircase of pore loops that move the substrate in a **hand-over-hand** pattern driven by sequential ATP hydrolysis (reported from cryo-EM and single-molecule studies). Pulling on the chain mechanically unfolds globular domains. The unfolding rate depends on local structural stability near the engaged site rather than global stability.
5. **Deubiquitination.** As the substrate moves toward the pore, the Ub chain reaches **Rpn11**, whose Zn²⁺-dependent JAMM activity cleaves the isopeptide bond at the base of the chain. Removal is coupled to translocation, releasing the whole chain intact and so recycling Ub. USP14 and UCHL5 can trim chains and, in some contexts, rescue substrates (reported).
6. **Proteolysis.** The unfolded chain enters the 20S chamber and is cleaved at β1, β2, and β5 sites into peptides of roughly 3–25 residues.
7. **Peptide processing.** Cytosolic peptidases (tripeptidyl peptidase II, thimet oligopeptidase, leucine aminopeptidase, and others) trim peptides to amino acids. A small fraction escapes complete degradation and enters antigen presentation.

**Partial processing.** The proteasome can release products instead of degrading a protein fully. Examples are NF-κB p105 processing to p50 (guided by a glycine-rich region) and the Epstein-Barr virus EBNA1 glycine–alanine repeat, which blocks degradation. Stable folded domains, tight complexes, and low-complexity repeats can all stall the machine.

#### Energetics of Ubiquitin-Dependent Degradation

A rough budget has two terms: ubiquitin activation and proteasomal translocation.

$$\text{ATP equivalents} \approx 2\,n_{\mathrm{Ub}} + \frac{L}{s}$$

where $n_{\mathrm{Ub}}$ is the number of Ub molecules conjugated (E1 converts ATP to AMP + PPᵢ, which costs two high-energy phosphate bonds after PPᵢ hydrolysis), $L$ is the number of residues translocated, and $s$ is the number of residues translocated per ATP hydrolyzed.

**Example**

Consider a substrate of $L = 300$ residues modified by a K48 chain of $n_{\mathrm{Ub}} = 4$, assuming about $s = 2$ residues per ATP at the Rpt ring:

$$2(4) + \frac{300}{2} = 8 + 150 = 158 \text{ ATP equivalents}$$

At an in-cell ATP hydrolysis free energy of roughly −50 kJ/mol, this corresponds to about $158 \times 50 \approx 7.9 \times 10^{3}$ kJ per mole of substrate degraded. [Inference] The value of $s$ is uncertain, depends on substrate and unfolding resistance, and the ATP spent on futile cycles (for example chain trimming and rescued substrates) is not counted. Ub itself is recycled, but the conjugation ATP is not recovered. Order-of-magnitude, the translocation term dominates for large substrates.

### Ubiquitin-Independent Degradation

- **Disordered proteins and regions.** The free 20S proteasome (whose gate can open on binding PA28 or on disordered substrate engagement) degrades intrinsically disordered proteins, oxidized proteins, and some unstructured domains without ATP or ubiquitin (reported). The size of the free 20S pool is substantial in many cells [reported].
- **Adaptor-mediated routes.** Antizyme binds ornithine decarboxylase (ODC) and targets it to the 26S proteasome without ubiquitin. Some cell-cycle regulators (for example p21Cip1) have been reported to follow Ub-independent routes in certain contexts.
- **Ubiquitin-like targeting.** FAT10 conjugation directs substrates to the proteasome.
- **Protective factors.** NQO1 shields some disordered proteins (for example p53) from 20S degradation (reported).

### Deubiquitinases and Ubiquitin Homeostasis

| DUB family | Mechanism | Representative members and specificity |
| --- | --- | --- |
| USP (about 56) | Cysteine protease | USP7 (HAUSP; p53–MDM2), USP14 (proteasome-associated), USP30 (mitochondrial; reported K6 preference), USP8 |
| UCH | Cysteine protease | UCHL1, UCHL3, UCHL5 (UCH37; debranching, proteasome-associated) |
| OTU | Cysteine protease | OTUB1 (K48), Cezanne (K11), OTULIN (M1), A20 (TNFAIP3), TRABID (K29/K33) |
| MJD (Josephin) | Cysteine protease | Ataxin-3 (ATXN3) |
| JAMM/MPN⁺ | Zn²⁺ metalloprotease | Rpn11 (PSMD14; K48 chain removal en bloc), AMSH (STAMBP; K63), BRCC36 (K63) |
| MINDY | Cysteine protease | K48-selective, long-chain trimming (reported) |
| ZUFSP | Cysteine protease | K63-selective (reported) |

DUBs have three functions: (1) processing Ub precursors and keeping the free Ub pool; (2) editing and terminating signals (for example A20 and CYLD in NF-κB signaling); (3) rescuing substrates from degradation or enabling processing at the proteasome. Free Ub levels buffer against stress: when Ub is depleted (for example with proteasome inhibition), cells upregulate Ub gene expression and sequestration decreases proteasome throughput. The key rate-limiting enzymes differ across cell types.

### The UPS in the Endomembrane System

Newly made proteins in the ER, plasma membrane proteins, and mitochondrial proteins all depend on ubiquitin-mediated quality control to remove defective copies and regulate abundance.

#### ER-Associated Degradation (ERAD)

ERAD removes misfolded, unassembled, or regulated ER proteins by retrotranslocating them to the cytosol for ubiquitination and proteasomal degradation.

| Stage | Machinery (mammalian; yeast in brackets) | Notes |
| --- | --- | --- |
| Recognition | BiP (Kar2), calnexin/calreticulin, EDEM1–3 (Htm1/Mnl1), OS-9 and XTP3-B (Yos9) | Glycan trimming (mannose removal) by EDEM and mannosidases marks terminally misfolded glycoproteins; lectins read the signal |
| Retrotranslocation complex | SEL1L–HRD1 (Hrd3–Hrd1), with Derlins (Der1), UBE2J1/UBE2G2 (Ubc6/Ubc7), gp78, MARCH6 (Doa10) | Hrd1 forms or organizes a channel for ER-lumenal and membrane substrates (supported by structural and functional work) |
| Classes | ERAD-L (lumenal), ERAD-M (membrane), ERAD-C (cytosolic domain) | HRD1 handles L and M substrates broadly; MARCH6/Doa10 handles many C substrates in yeast |
| Extraction | p97/VCP–UFD1–NPL4 (Cdc48–Ufd1–Npl4) | Pulls ubiquitinated substrate out of the membrane using ATP |
| Processing | NGLY1 (cytosolic PNGase) removes N-glycans; DUBs and shuttle factors | Deglycosylation and Ub chain remodeling precede proteasome delivery |
| Destruction | 26S proteasome | Final degradation |

Substrates include ΔF508-CFTR (a cystic fibrosis variant), the Z variant of α1-antitrypsin, unassembled T-cell receptor α, and the regulated substrate HMG-CoA reductase (degraded in response to sterols via Insig and gp78). The unfolded protein response (UPR) arms IRE1–XBP1s, PERK–ATF4, and ATF6 upregulate ERAD genes (for example EDEM1, SEL1L, HRD1), balancing ER load and degradation capacity.

```mermaid
flowchart TD
    A["Misfolded or unassembled protein in ER"] --> B["Recognition: BiP, calnexin, EDEM, OS-9 / XTP3-B lectins"]
    B --> C["Targeting to retrotranslocation complex: SEL1L-HRD1 (Hrd3-Hrd1 in yeast)"]
    C --> D["Retrotranslocation across ER membrane"]
    D --> E["Polyubiquitination by HRD1 or gp78 with E2s such as UBE2J1 and UBE2G2"]
    E --> F["p97/VCP-UFD1-NPL4 extracts substrate using ATP"]
    F --> G["N-glycan removal by NGLY1 (cytosolic PNGase)"]
    G --> H["26S proteasome degrades substrate"]
    B --> I["Folding or assembly succeeds: exit to Golgi"]
    A -. "Accumulation triggers" .-> J["Unfolded protein response: IRE1, PERK, ATF6"]
    J -. "Induces ERAD genes" .-> C
```

#### Link Between ERAD and Proteasome Homeostasis

The transcription factor **NRF1 (NFE2L1)** controls the "bounce-back response" that rebuilds proteasomes after inhibition. NRF1 is synthesized in the ER membrane, retrotranslocated by p97, and normally degraded by ERAD. When proteasome activity falls, extracted NRF1 escapes degradation, is deglycosylated by NGLY1 (which converts glycosylated Asn residues to Asp), cleaved by the aspartyl protease **DDI2**, and travels to the nucleus to induce proteasome subunit genes (reported in multiple systems). In yeast, the analogous factor Rpn4 is itself a proteasome substrate. This is a negative feedback circuit coupling ER membrane protein handling to proteasome supply.

#### Ubiquitin-Dependent Endocytic and Vacuolar/Lysosomal Sorting

Plasma membrane proteins (for example transporters, EGFR, ENaC) can be ubiquitinated by HECT E3s of the NEDD4 family (Rsp5 in yeast) with monoubiquitin, multi-monoubiquitin, or K63 chains. Ubiquitin-binding subunits of the **ESCRT** machinery (ESCRT-0 HRS and STAM) recognize the cargo on endosomes, and ESCRT-I, II, and III sort it into intraluminal vesicles of **multivesicular bodies**, which fuse with lysosomes (or the yeast vacuole) for degradation by lumenal hydrolases. DUBs (AMSH, USP8) remove Ub before final sorting to recycle it. This pathway is proteasome-independent but uses the same ubiquitin conjugation machinery.

#### Mitochondria and Other Organelles

- **Mitochondria-associated degradation.** Outer-membrane E3s (MARCH5/MITOL, MUL1, Parkin after PINK1 activation) ubiquitinate outer-membrane proteins. p97/VCP extracts them for proteasomal degradation, and Msp1/ATAD1 removes mislocalized tail-anchored proteins.
- **Peroxisomes and Golgi.** Peroxisomal import receptor PEX5 is ubiquitinated for recycling and quality control. Golgi proteins can be targeted when misfolded or mislocalized.
- **Ribosome-associated quality control (RQC).** Stalled ribosomes are ubiquitinated (ZNF598/Hel2), split, and the nascent chain is ubiquitinated by listerin (LTN1/Ltn1) and extracted by p97 for proteasomal degradation.

### Proteasome Assembly and Regulation

- **20S assembly.** Dedicated chaperones (PAC1–PAC4, now PSMG1–4, and Pba1–Pba4 in yeast; POMP/Ump1) assemble α-rings, add β subunits, and dimerize half-proteasomes. β propeptides then undergo autocatalytic removal, which activates the active sites and ensures assembly completes before catalysis.
- **19S assembly.** Base assembly intermediates are guided by assembly chaperones (for example PAAF1/Rpn14, gankyrin/Nas6, S5b/Nas2, p27/Rpn14-related factors, Hsm3) that pair Rpt subunits in defined modules. The lid assembles separately and joins the base.
- **Transcriptional control.** NRF1 (above), NRF2 (a modest effect on some subunits), and the immunoproteasome-inducing IFN-γ pathway regulate abundance.
- **Post-translational control.** Phosphorylation (for example by DYRK2 on Rpt3, PKA, CaMKII), O-GlcNAcylation, and N-myristoylation modulate activity. Nuclear import of proteasome particles and sequestration into proteasome storage granules (yeast) or stress-induced condensates adapt supply to demand.
- **Cellular localization and condensates.** Proteasomes also associate with membranes (for example the ER and the nuclear envelope) and form nuclear condensates with shuttle factors and ubiquitinated proteins under stress (reported, including phase-separation work with RAD23B and polyubiquitin).
- **Aging.** Several studies report reduced proteasome activity with age and enhanced proteasome function in long-lived models [reported; causality remains debated].

### Antigen Processing

The proteasome (especially immunoproteasomes with PA28αβ) produces peptides for MHC class I presentation. The peptides are transported into the ER by TAP (typically 8–16 residues), trimmed by ERAP1/ERAP2 when needed, loaded onto MHC I with the peptide-loading complex, and displayed at the cell surface for CD8⁺ T cells. Ubiquitin-independent routes also contribute. Defective immunoproteasome subunits (for example *PSMB8* variants) cause the autoinflammatory syndrome class PRAAS/CANDLE.

### Crosstalk with Autophagy

When proteasome capacity is exceeded or the substrate is aggregated, cells use selective autophagy. Receptors with UBA domains (p62/SQSTM1, NBR1, OPTN, NDP52, TAX1BP1) bind ubiquitinated cargo and LC3/GABARAP, delivering it to autophagosomes for lysosomal degradation (aggrephagy, mitophagy, xenophagy). Proteasomes themselves can be removed by autophagy (proteaphagy) upon nitrogen starvation or inhibition. Proteasome inhibition triggers compensatory autophagy and NRF2 activation, and this interplay influences how cells respond to drugs such as bortezomib.

### Regulation of Signaling and Cell Fate by Selective Degradation

| E3 | Substrate (degron) | Biological process |
| --- | --- | --- |
| SCF–Skp2 | p27Kip1 (phospho-Thr187) | G1/S transition |
| SCF–FBXW7 | Cyclin E, c-Myc (phospho-CPD) | Growth control; tumor suppressor |
| SCF–β-TrCP | IκBα (DSGxxS), β-catenin | NF-κB and Wnt signaling |
| APC/C–Cdc20 | Cyclin B1, securin (D-box, KEN) | Metaphase-to-anaphase transition |
| APC/C–Cdh1 | Geminin, Plk1 and others | G1 maintenance |
| CRL4–Cdt2 | Cdt1 (PIP degron) | Prevents re-replication |
| MDM2 | p53 | Stress response; p53 turnover |
| VHL (CRL2) | Hydroxylated HIF-α | Oxygen sensing |
| KEAP1 (CRL3) | NRF2 | Oxidative stress response |
| Parkin (RBR) | Mitochondrial outer-membrane proteins (after PINK1 activation) | Mitophagy and quality control |
| NEDD4-2 | ENaC (PY motif) | Sodium balance |

### Clinical Relevance

| Condition | Gene(s) or mechanism | Notes |
| --- | --- | --- |
| Multiple myeloma and mantle cell lymphoma | High protein-synthesis and Ig load makes cells sensitive to proteasome inhibition | Bortezomib, carfilzomib, ixazomib are approved; resistance can involve *PSMB5* variants or compensatory pathways |
| Von Hippel–Lindau disease | *VHL* loss | Stabilized HIF-α; hemangioblastomas, clear cell renal carcinoma, pheochromocytoma |
| Angelman syndrome | Loss of maternal *UBE3A* (E6AP) | Neurodevelopmental disorder; 15q duplications with excess UBE3A are linked to autism |
| Liddle syndrome | *SCNN1B*, *SCNN1G* PY-motif variants | Loss of NEDD4-2 binding to ENaC; hypertension |
| Gordon syndrome (pseudohypoaldosteronism type II) | *KLHL3*, *CUL3*, *WNK* variants | Impaired WNK degradation; hypertension and hyperkalemia |
| Parkinson's disease | *PRKN*, *PINK1* variants | Early-onset recessive forms; defective mitophagy signaling |
| Cystic fibrosis | ΔF508-CFTR removed by ERAD | CFTR correctors stabilize folding and reduce ERAD |
| Multisystem proteinopathy and ALS | *VCP* variants | p97/VCP disease variants impair proteostasis |
| Proteasome-associated autoinflammatory syndromes (PRAAS/CANDLE) | *PSMB8*, *PSMA3*, *PSMB4*, *POMP* variants | Interferon signature and inflammation |
| Neurodegeneration (Alzheimer, Huntington, others) | Ubiquitin-positive inclusions; reported proteasome impairment | [Inference] Whether proteasome failure is cause or consequence is debated |
| Fanconi anemia | *FANCL* (E3) and pathway genes | DNA crosslink repair and monoubiquitination of FANCD2 |
| Oncogenic E3 and DUB alterations | *MDM2* amplification, *FBXW7* loss, *USP7* overexpression | Altered tumor suppressor or oncoprotein stability |

### Therapeutic Modalities

- **Proteasome inhibitors.** Bortezomib (reversible boronate; β5 and β1), carfilzomib (irreversible epoxyketone; β5), and ixazomib (oral, reversible boronate) are in clinical use. Marizomib (irreversible; β5, β2, β1) is investigational. Research inhibitors include MG132, epoxomicin, and lactacystin.
- **Upstream inhibitors.** TAK-243 (MLN7243; UBA1) and pevonedistat (NAE) are used in research and clinical studies. USP7, USP14, and other DUB inhibitors are in preclinical and early clinical development.
- **E3-targeting small molecules.** MDM2–p53 antagonists (nutlins and clinical derivatives) block p53 degradation.
- **Molecular glues.** Thalidomide, lenalidomide, and pomalidomide (immunomodulatory drugs, IMiDs) bind CRBN (CRL4 receptor) and recruit neo-substrates such as IKZF1, IKZF3, and CK1α for ubiquitination and degradation. Indisulam-type compounds recruit RBM39 to DCAF15 (reported).
- **PROTACs and related degraders.** Heterobifunctional molecules link a ligand for a protein of interest to an E3 ligand (CRBN, VHL, cIAP, MDM2), inducing proximity-driven ubiquitination and degradation. Clinical-stage examples include an estrogen receptor degrader (vepdegestrant, ARV-471) and an androgen receptor degrader (reported; development status may have changed). Related tools for research include dTAG, auxin-inducible degron (AID), and HaloPROTAC systems.
- **Lysosome-targeting chimeras and autophagy-targeting systems** are emerging alternatives to proteasome-based degradation (reported).

### Experimental Approaches

| Method | Principle | Typical readout |
| --- | --- | --- |
| Cycloheximide (CHX) chase | Blocks translation so existing protein decay is observed | Half-life by immunoblot; compare with proteasome inhibitor |
| Proteasome inhibitor (MG132, bortezomib, epoxomicin) | Blocks β5 (and other) activity | Accumulation of ubiquitinated species and the substrate |
| Lysosome inhibitor (bafilomycin A1, chloroquine) | Blocks lysosomal degradation | Distinguishes proteasomal from lysosomal turnover |
| E1 inhibitor (TAK-243), NAE inhibitor (MLN4924) | Blocks global ubiquitination or CRL activity | Stabilization of CRL substrates (for example p27, Cdt1, NRF2) |
| Denaturing immunoprecipitation (for example His-Ub pulldown) | Captures covalently modified proteins under denaturing conditions | Ladder of ubiquitinated species on immunoblot |
| Tandem ubiquitin-binding entities (TUBEs) | High-affinity capture of polyubiquitin chains | Enrichment of ubiquitinated proteins under native conditions |
| Linkage-specific antibodies, UbiCRest | Linkage-selective antibodies or DUB panels | Chain type determination |
| diGly (K-ε-GG) remnant proteomics | Trypsin leaves a Gly-Gly remnant on modified Lys; immunoaffinity enrichment with mass spectrometry | System-wide ubiquitination sites (also detects NEDD8 and ISG15 remnants) |
| Ub-AQUA/PRM mass spectrometry | Absolute quantification of Ub linkages | Chain composition |
| In vitro ubiquitination assay | Recombinant E1, E2, E3, Ub, ATP, substrate | Ubiquitination activity and chain type |
| Fluorogenic peptide assays | Suc-LLVY-AMC, Z-LRR-AMC, Z-LLE-βNA | Chymotrypsin-like, trypsin-like, caspase-like activities |
| Native gel with in-gel activity | LLVY-AMC overlay after native PAGE | 26S versus 20S activity |
| Degron reporters | GFP fused to degron, tandem fluorescent timers, global protein stability (GPS) profiling | Stability screens by flow cytometry |
| CRISPR or siRNA screens | Loss of E3, adaptor, or DUB | Identification of E3 responsible for a substrate |
| Proximity labeling (BioID, APEX) and co-immunoprecipitation | Maps E3–substrate interactions | Substrate candidates |
| Ubiquitination site predictors (for example UbPred) | Sequence-based machine learning | Candidate sites; many false positives, so validate experimentally |
| Cryo-EM | Structures of the proteasome, E3 complexes, p97 | Conformational states and mechanisms |

Results depend on cell type, drug dose and duration, and antibody quality. Prolonged inhibitor treatment is toxic and induces stress responses that confound interpretation.

### Example: Interpreting a Cycloheximide Chase with Proteasome Inhibition

**Example**

HEK293 cells expressing a candidate substrate are treated with cycloheximide (100 µg/mL), with or without MG132 (10 µM, added 30 minutes beforehand). Lysates are collected at 0, 1, 2, and 4 hours and immunoblotted. Band intensities are normalized to a loading control and to the 0 h sample. If decay is first-order,

$$[P]_t = [P]_0\,e^{-kt}, \qquad t_{1/2} = \frac{\ln 2}{k}$$

**Output**

Idealized expected pattern (normalized % of 0 h):

| Time (h) | Vehicle | + MG132 |
| --- | --- | --- |
| 0 | 100 | 100 |
| 1 | 71 | 96 |
| 2 | 50 | 92 |
| 4 | 25 | 85 |

From the vehicle series, $k = \ln(100/25)/4 \approx 0.35\ \mathrm{h^{-1}}$, so $t_{1/2} \approx 2.0$ h. From the MG132 series, $k = \ln(100/85)/4 \approx 0.041\ \mathrm{h^{-1}}$, so $t_{1/2} \approx 17$ h.

Interpretation: the roughly 8-fold extension of half-life supports proteasome-dependent turnover. Control experiments should include a lysosomal inhibitor (to exclude lysosomal degradation), a blot for ubiquitinated species (a smear should accumulate with MG132), and a stable reference protein. Because MG132 also inhibits some non-proteasomal proteases (for example calpains and cathepsins) at higher doses, a more selective inhibitor such as bortezomib or epoxomicin helps confirm the conclusion. Actual values vary with expression level, cell line, and tag.

### Example: Scanning Sequences for Candidate Degron Motifs

A simple regular-expression scan locates D-box (R-x-x-L) and KEN-box motifs and counts lysines as potential ubiquitin acceptor sites. Zero-width lookahead is used so overlapping matches are reported. The motifs are short, so false positives are common, and the segments shown are illustrative.

**Example**

```python
import re

MOTIFS = {
    "D-box R-x-x-L": re.compile(r"(?=(R..L))"),
    "KEN box":       re.compile(r"(?=(KEN))"),
}

segments = {
    "Illustrative D-box segment":   "PRTALGDIGNKV",
    "Illustrative KEN-box segment": "AAKENPSLEQ",
    "Acidic control":               "MDEEDLNSGAQDEFTGEEDK",
}

for name, seq in segments.items():
    print(f"{name}: {seq}")
    found = False
    for label, rx in MOTIFS.items():
        for m in rx.finditer(seq):
            found = True
            print(f"  {label:<16} start={m.start(1) + 1:>2}  match={m.group(1)}")
    if not found:
        print("  no candidate degron motif found")
    print(f"  lysine count: {seq.count('K')}")
```

**Output**



```
Illustrative D-box segment: PRTALGDIGNKV
  D-box R-x-x-L    start= 2  match=RTAL
  lysine count: 1
Illustrative KEN-box segment: AAKENPSLEQ
  KEN box          start= 3  match=KEN
  lysine count: 1
Acidic control: MDEEDLNSGAQDEFTGEEDK
  no candidate degron motif found
  lysine count: 1
```

Motif matches are necessary but not sufficient. Functional degrons depend on location in disordered regions, flanking residues, phosphorylation, the cell-cycle state, and E3 availability. Validation by mutating motifs (for example R→A and L→A in the D-box), stability reporters, and ubiquitination assays is required. Lysine count alone does not predict ubiquitination, because acceptor-site selection depends on E3 geometry and local accessibility.

### Comparison of Major Degradation Routes

| Feature | Ubiquitin–proteasome | Selective autophagy | ESCRT–lysosomal (MVB) route | Free 20S (Ub-independent) |
| --- | --- | --- | --- | --- |
| Typical substrates | Short-lived regulators, misfolded soluble and ER-extracted proteins | Aggregates, organelles, pathogens | Plasma membrane and endosomal membrane proteins | Disordered or oxidized proteins |
| Targeting signal | K48, K11, branched chains; degrons | Ubiquitin or receptor-bound signals; LC3-interacting regions | Mono-Ub or K63 chains recognized by ESCRT-0 | Intrinsically disordered regions |
| Machine | 26S proteasome | Autophagosome and lysosome | Multivesicular body and lysosome | 20S core particle |
| Energy | ATP (E1, Rpt ring, p97) | ATP (ULK1, VPS34, membrane dynamics) | ATP (VPS4 for ESCRT-III) | Largely ATP-independent |
| Unfolding required | Yes (by Rpt ring) | No | No | Disordered segments only |
| Products | Short peptides | Amino acids and small molecules | Amino acids, lipids | Peptides |

**Conclusion**

The ubiquitin-proteasome system couples a combinatorial labeling code with a regulated, ATP-driven protease. E1, E2, and E3 enzymes (with hundreds of E3 specificity factors) place ubiquitin on substrates identified by degrons, chain topology encodes the outcome, and DUBs edit and recycle the signal. The 26S proteasome reads K48-type and related chains through Rpn10, Rpn13, and Rpn1, removes the chain with Rpn11, unfolds substrates with the Rpt AAA+ ring, and cleaves them in the 20S core. The system supports cell-cycle control, signaling, stress responses, and quality control of ER, mitochondrial, and cytosolic proteins, with ERAD and p97/VCP linking the endomembrane system to proteasomal degradation. Defects underlie cancer, neurodevelopmental, metabolic, and neurodegenerative disease, and the same machinery is now exploited therapeutically through proteasome inhibitors, molecular glues, and targeted protein degraders.

**Related Topics**

- ER-associated degradation, retrotranslocation channels, and the unfolded protein response
- p97/VCP (Cdc48) structure, cofactors, and multisystem proteinopathy
- Cullin-RING ligase regulation: neddylation, CAND1, and the COP9 signalosome
- The anaphase-promoting complex and cell-cycle degradation timing
- N-degron and C-degron pathways and proteome-wide stability profiling
- Ubiquitin-like modifiers (SUMO, NEDD8, ISG15, UFM1, FAT10) and ATG8/ATG12 conjugation
- Deubiquitinase biology and inhibitor development
- Selective autophagy receptors (p62, NBR1, OPTN) and mitophagy through PINK1/Parkin
- Immunoproteasome function and MHC class I antigen processing
- Targeted protein degradation: PROTACs, molecular glues, and degrader design
- Ubiquitin-dependent endosomal sorting and the ESCRT machinery
- Proteasome assembly chaperones and NRF1 (NFE2L1)-mediated bounce-back response