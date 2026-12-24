## Immune Evasion by Pathogens


### Overview

Immune evasion is the set of strategies by which viruses, bacteria, fungi, protozoa, and helminths avoid detection, blunt effector functions, or reprogram host immunity so they can replicate, persist, and transmit. Because host defenses (barriers, intrinsic restriction factors, innate sensing, complement, phagocytes, NK cells, antibodies, and T cells) exert strong selective pressure, pathogens have repeatedly evolved ways to hide from, disable, mimic, or exploit nearly every layer.

**Key Points**

- Evasion strategies fall into a few recurring themes: **hiding** (camouflage, latency, immune-privileged niches), **changing** (antigenic variation), **disabling** (proteases, toxins, inhibitors, degradation of host factors), **mimicking or decoying** (host-like molecules, soluble receptors), and **manipulating** (skewing, exhausting, or killing immune cells).
- Unrelated pathogens often converge on the same host "hub" pathways: complement C3, MHC class I presentation, interferon signaling, apoptosis and inflammasome machinery, and Fc receptor/antibody function.
- Large DNA viruses (herpesviruses, poxviruses, adenoviruses) devote a substantial share of their genomes to immunomodulatory genes, often captured from the host and repurposed.
- Evasion is rarely absolute. Mechanisms are usually partial, strain-dependent, and context-dependent (cell type, tissue, host species, stage of infection), so the behaviors described here may vary among strains and hosts.
- Understanding evasion directly shapes vaccine design (conserved targets, broadly neutralizing antibodies), diagnostics, and therapeutics, and has yielded therapeutic tools derived from pathogen proteins.

### Conceptual Framework

#### Terminology

| Term | Meaning |
| --- | --- |
| **Immune evasion** | Avoiding recognition or clearance (e.g., antigenic variation, latency) |
| **Immune subversion** | Actively redirecting immune components to benefit the pathogen (e.g., using macrophages as a replication niche, inducing regulatory responses) |
| **Immunosuppression (pathogen-driven)** | Broad dampening of host immunity (e.g., HIV depletion of CD4+ T cells, measles-induced "immune amnesia") |
| **Antigenic variation** | Genetic or epigenetic change in antigens within a pathogen lineage, either within a host (e.g., trypanosomes) or across a population (e.g., influenza) |
| **Persistence / latency** | Long-term survival in the host, with reduced replication or antigen expression |

#### Host Defense Layers and Pathogen Countermeasures

This table gives a concise refresher of each defense layer and the classes of countermeasure used against it.

| Host defense layer | Core components | Representative pathogen countermeasures |
| --- | --- | --- |
| Physical and chemical barriers | Mucus, epithelium, acid, antimicrobial peptides, microbiota | Biofilms, mucinases, urease, peptide-resistance modifications |
| Intrinsic immunity | Restriction factors (APOBEC3, tetherin, SAMHD1, TRIM5α, PML bodies) | Degradation or relocalization of restriction factors (Vif, Vpu, Vpx, ICP0) |
| Innate sensing | PRRs (TLRs, NLRs, RIG-I-like receptors, cGAS–STING) | Altered PAMPs, signaling antagonists, sensor cleavage, RNA/DNA masking |
| Interferon response | IFN-α/β/γ, JAK–STAT, PKR, OAS/RNase L, MX, IFIT | IFN decoys, STAT degradation, effector antagonists |
| Complement | Classical, lectin, alternative pathways; MAC | Capsules, regulator recruitment, convertase inhibitors, proteases |
| Phagocytes | Macrophages, neutrophils, NETs, ROS/RNS | Anti-phagocytic coats, toxins, phagosome arrest, vacuole escape, DNases |
| NK cells | Activating and inhibitory receptors, "missing-self" | MHC I mimics, ligand downregulation, HLA-E peptide supply |
| Antigen presentation | MHC I (CD8+ T cells), MHC II (CD4+ T cells) | Blocking TAP, ER retention, degradation, rerouting |
| Humoral immunity | IgG, IgA, IgM, neutralization, ADCC | Antigenic variation, glycan shielding, Fc-binding proteins, Ig proteases |
| T cell immunity | Cytotoxic T cells, helper subsets, Tregs | Epitope escape, exhaustion induction, superantigens, cytokine skewing |
| Cell-death pathways | Apoptosis, necroptosis, pyroptosis | vBcl-2, vFLIP, serpins, effector inhibitors |

#### Strategy Map

```mermaid
flowchart TD
    A["Pathogen immune evasion"] --> B["Hide"]
    A --> C["Change"]
    A --> D["Disable"]
    A --> E["Mimic or decoy"]
    A --> F["Manipulate"]
    B --> B1["Latency and dormancy"]
    B --> B2["Intracellular niches"]
    B --> B3["Immune-privileged sites"]
    B --> B4["Biofilms and capsules"]
    C --> C1["Antigenic drift and shift"]
    C --> C2["Phase variation"]
    C --> C3["Multigene family switching"]
    D --> D1["Complement and Ig proteases"]
    D --> D2["Antigen presentation blockade"]
    D --> D3["Sensor and signaling antagonists"]
    E --> E1["Molecular mimicry"]
    E --> E2["Viral cytokine and receptor homologs"]
    E --> E3["Host glycan coating"]
    F --> F1["Treg and IL-10 induction"]
    F --> F2["T cell exhaustion"]
    F --> F3["Apoptosis control"]
    F --> F4["Th1 versus Th2 skewing"]
```

### Evasion of Physical Barriers and Intrinsic Immunity

#### Mucosal and Barrier Evasion

- **Mucus and epithelial colonization:** *Helicobacter pylori* produces urease, which generates ammonia that locally buffers gastric acid, and uses helical morphology and flagella to penetrate mucus.
- **Biofilms:** Communities embedded in an extracellular polymeric matrix (e.g., *Pseudomonas aeruginosa* alginate in the cystic fibrosis lung, *Staphylococcus epidermidis* on implants) restrict phagocyte access, limit antibody and complement penetration, and contain slow-growing cells that tolerate antimicrobials. Quorum sensing coordinates matrix production and virulence. Phagocytes that cannot engulf a biofilm may undergo "frustrated phagocytosis" and release damaging enzymes.
- **Antimicrobial peptide resistance:** Modifications of lipid A or teichoic acids (e.g., addition of aminoarabinose or D-alanine, which reduce negative surface charge) lower binding of cationic peptides. Proteases and efflux systems also contribute.

#### Counteracting Restriction Factors

Restriction factors are constitutively expressed or interferon-induced proteins that block specific stages of viral replication.

| Restriction factor | Host action | Pathogen antagonist |
| --- | --- | --- |
| **APOBEC3G/F** | Cytidine deaminases that hypermutate viral cDNA | HIV-1 Vif recruits a CUL5-based E3 ligase for proteasomal degradation |
| **Tetherin (BST-2)** | Tethers budding virions to the cell surface | HIV-1 Vpu; Ebola glycoprotein; KSHV K5 |
| **SAMHD1** | dNTP hydrolase depleting nucleotide pools | HIV-2/SIV Vpx recruits CRL4–DCAF1 for degradation |
| **TRIM5α** | Binds incoming retroviral capsids, promoting premature disassembly | Capsid sequence variation; effectiveness is host-species specific |
| **SERINC3/5** | Incorporated into virions, reducing infectivity | HIV-1 Nef redirects SERINC proteins away from virions |
| **PML/ND10 nuclear bodies** | Repress incoming viral DNA genomes | HSV-1 ICP0 (E3 ligase), adenovirus E4-ORF3, HCMV IE1 |

### Evasion of Innate Sensing and Interferon Responses

#### Altering or Hiding Pathogen-Associated Molecular Patterns

| Sensor | Pathogen strategy | Example |
| --- | --- | --- |
| **TLR4/MD-2** (lipid A) | Lipid A remodeling to weak agonists | *Yersinia pestis* produces tetra-acylated lipid A at mammalian body temperature; *H. pylori* and *Francisella* produce poorly stimulatory lipid A |
| **TLR5** (flagellin) | Flagellin sequence changes, reduced expression in tissues, or loss of flagella | *H. pylori*, *Campylobacter*; *Salmonella* regulates flagellin expression |
| **TLR/IL-1R signaling** | TIR-domain mimics that interfere with MyD88/TIRAP | *Brucella* TcpB (Btp1), *Salmonella* TlpA, uropathogenic *E. coli* TcpC |
| **RIG-I / MDA5** (viral RNA) | Masking RNA ends, sequestering dsRNA in replication organelles, cleaving sensors | Coronavirus and flavivirus 2′-O-methylation of the 5′ cap; coronavirus nsp15 endoribonuclease; double-membrane vesicles; HCV NS3/4A cleaves MAVS; paramyxovirus V proteins bind MDA5 |
| **cGAS–STING** (cytosolic DNA) | Inhibiting cGAS, cleaving STING, degrading cGAMP | HSV-1 tegument and immediate-early proteins; dengue NS2B3 cleaves human STING; poxvirus poxins degrade 2′3′-cGAMP |

#### Interferon Pathway Antagonism

Type I interferons signal through IFNAR, the kinases JAK1/TYK2, and STAT1/STAT2 with IRF9 (forming ISGF3), inducing hundreds of interferon-stimulated genes (ISGs).

- **Blocking induction:** Influenza NS1 binds dsRNA, interferes with RIG-I activation (including via TRIM25), and in many strains inhibits host mRNA processing by binding CPSF30. Ebola VP35 binds dsRNA and inhibits IRF3 activation.
- **Blocking signaling:** Ebola VP24 binds karyopherin-α, preventing STAT1 nuclear import. Flavivirus NS5 proteins (dengue, Zika) promote STAT2 degradation or inhibit STAT activation. SARS-CoV-2 ORF6 interferes with nuclear import of STAT1 and IRF3 through the nuclear pore.
- **Decoy receptors:** Vaccinia B18R is a soluble type I IFN-binding protein, and poxviruses also encode IFN-γ-binding proteins (e.g., B8R).
- **Antagonizing ISG effectors:** Vaccinia E3L and K3L, adenovirus VA RNA, and influenza NS1 inhibit **PKR** (which phosphorylates eIF2α to halt translation). Some coronaviruses and rotaviruses encode 2′,5′-phosphodiesterases that degrade OAS products and prevent **RNase L** activation.
- **Host shutoff:** SARS-CoV-2 nsp1 suppresses host translation by blocking the ribosomal mRNA channel, and influenza PA-X degrades host mRNAs. This reduces synthesis of interferon, ISGs, and antigen-presentation machinery.

### Complement Evasion

Complement is a protease cascade that opsonizes pathogens with C3b, generates the anaphylatoxins C3a and C5a, and forms the membrane attack complex (MAC, C5b-9). Host cells are protected by regulators such as factor H, C4b-binding protein (C4BP), CD55 (DAF), CD46, and CD59. Many pathogens hijack these regulators or block the cascade directly.

```mermaid
flowchart TD
    A["Pathogen surface"] --> B["C3b deposition via classical, lectin, or alternative pathway"]
    B --> C["C3 convertases C3bBb and C4b2a"]
    C --> D["Opsonization, anaphylatoxins C3a and C5a, MAC C5b-9"]
    X1["Capsules and long O-antigen: limit access to the surface"] -.-> B
    X2["Factor H or C4BP recruitment: M protein, fHbp, CRASPs, PspC"] -.-> C
    X3["SCIN and Efb: block or stabilize convertases in inactive form"] -.-> C
    X4["C5a peptidase and CHIPS: disable C5a signaling"] -.-> D
    X5["Gram-positive thick wall resists MAC; sialylation dampens alternative pathway"] -.-> D
```

| Strategy | Mechanism | Examples |
| --- | --- | --- |
| **Capsules and surface polymers** | Physically shield surface structures and limit C3b deposition | *S. pneumoniae*, *N. meningitidis*, *H. influenzae* type b, *E. coli* K1 |
| **Host-like capsule composition** | Capsule polymers resemble host glycans and are poorly immunogenic | Group B meningococcal α2,8-polysialic acid (resembles polysialylated NCAM); *S. pyogenes* hyaluronic acid capsule |
| **Recruiting host regulators** | Surface proteins bind factor H, factor H-like protein 1 (FHL-1), or C4BP | *S. pyogenes* M protein; meningococcal fHbp; *Borrelia* CRASPs; pneumococcal PspC |
| **Sialylation** | Pathogen incorporates host sialic acid into surface glycans, enhancing factor H binding and engaging inhibitory Siglecs | *N. gonorrhoeae* and *N. meningitidis* LOS; *Trypanosoma cruzi* trans-sialidase |
| **Convertase inhibitors** | Proteins bind C3 convertases or C3b | *S. aureus* SCIN, Efb, and Ehp |
| **Proteolytic degradation** | Proteases cleave C3, C3b, or C5a | *S. pyogenes* C5a peptidase (ScpA); *P. aeruginosa* elastase; *S. aureus* aureolysin |
| **Chemotaxis inhibitors** | Block C5a and formyl-peptide receptors on phagocytes | *S. aureus* CHIPS |
| **Viral complement regulators** | Viral proteins mimic host regulators or incorporate them | Vaccinia complement control protein (VCP); HSV gC binds C3b; HIV and other enveloped viruses acquire CD55 and CD59 in their envelopes |
| **Serum resistance of Gram-negatives** | Long LPS O-antigen chains keep MAC away from the outer membrane | Many *Salmonella*, *E. coli*, *Klebsiella* strains |

Gram-positive bacteria are intrinsically resistant to MAC lysis because their thick peptidoglycan layer prevents insertion into the cytoplasmic membrane, so their complement evasion targets opsonization instead.

### Evasion of Phagocytosis and Intracellular Killing

#### Avoiding Uptake

- **Capsules and M protein:** Hinder opsonin deposition and Fc/complement receptor engagement (*S. pneumoniae*, *S. pyogenes*).
- **Toxins that kill or disable phagocytes:** *S. aureus* leukocidins (including Panton-Valentine leukocidin, which targets C5aR1 and C5aR2), streptolysins, and *Bordetella* adenylate cyclase toxin, which raises cAMP and impairs phagocyte function.
- **Type III secretion effectors:** *Yersinia* Yops disrupt cytoskeletal dynamics (YopE as a Rho-family GAP; YopH as a tyrosine phosphatase) and inhibit NF-κB and MAPK signaling (YopJ/P).
- **Antibody-binding decoys:** *S. aureus* protein A binds IgG Fc and so blocks opsonophagocytosis.

#### Surviving Inside Phagocytes

| Pathogen | Intracellular strategy |
| --- | --- |
| ***Mycobacterium tuberculosis*** | Arrests phagosome maturation at an early stage (limits Rab7 acquisition and V-ATPase accumulation; phosphatidylinositol-phosphate manipulation by SapM and other effectors); ESX-1 secretion permeabilizes the phagosome; resists oxidative and nitrosative stress (KatG, SodA/C); thick lipid-rich cell wall (mycolic acids, PDIM); can promote macrophage necrosis; grows in granulomas |
| ***Listeria monocytogenes*** | Listeriolysin O lyses the vacuole; escapes to the cytosol; ActA drives actin-based motility for cell-to-cell spread, avoiding extracellular antibodies |
| ***Shigella flexneri*** | Escapes the vacuole; IpaB triggers macrophage pyroptosis; IcsA mediates actin-based spread; effectors dampen MAPK and NF-κB responses |
| ***Salmonella enterica*** | Maintains the *Salmonella*-containing vacuole through SPI-2 effectors; PhoP/PhoQ regulation of resistance to antimicrobial peptides |
| ***Legionella pneumophila*** | Dot/Icm secretion system delivers several hundred effectors to build an ER-like replicative vacuole that avoids lysosomal fusion |
| ***Chlamydia trachomatis*** | Resides in an inclusion that avoids lysosomal fusion and intercepts host lipid trafficking |
| ***Coxiella burnetii*** | Tolerates and replicates in an acidic, phagolysosome-like vacuole |
| ***Leishmania*** spp. | Lipophosphoglycan and GP63 interfere with phagosome maturation and macrophage signaling; amastigotes survive in the phagolysosome |
| ***Toxoplasma gondii*** | Forms a non-fusogenic parasitophorous vacuole; ROP18/ROP5 inactivate immunity-related GTPases in mice; TgIST inhibits STAT1-dependent transcription |
| ***Histoplasma capsulatum*** | Masks β-glucan with α-glucan, avoiding Dectin-1; modulates phagosomal pH and iron availability |
| ***Cryptococcus neoformans*** | Capsule (glucuronoxylomannan), melanin, titan cells (very large polyploid cells that resist phagocytosis), and vomocytosis (non-lytic expulsion from macrophages) |

#### Neutralizing Reactive Oxygen/Nitrogen Species and NETs

- **Antioxidant enzymes and pigments:** Catalase, superoxide dismutases, and staphyloxanthin (a *S. aureus* carotenoid) detoxify or scavenge reactive oxygen species.
- **Neutrophil extracellular traps (NETs)** are DNA–histone networks released by neutrophils. Pathogens counter them with nucleases (*S. aureus* Nuc, *S. pneumoniae* EndA, *S. pyogenes* Sda1), capsule-mediated protection, and induction of NET-impairing signals.

### Evasion of NK Cells

NK cells integrate activating signals (e.g., NKG2D binding MICA/MICB and ULBPs) with inhibitory signals from MHC I-binding receptors (KIRs, LILRB1, CD94/NKG2A). Cells lacking MHC I ("missing self") or displaying stress ligands become targets. Viruses that remove MHC I to avoid CD8+ T cells must therefore also avoid NK activation.

| Strategy | Example |
| --- | --- |
| **MHC I homolog as inhibitory ligand** | HCMV UL18 binds the inhibitory receptor LILRB1 (LIR-1) with high affinity |
| **Supplying an HLA-E peptide** | HCMV UL40 signal peptide stabilizes HLA-E, engaging inhibitory CD94/NKG2A |
| **Removing activating ligands** | HCMV UL16 and UL142 retain MICB/ULBPs and MICA; KSHV K5 reduces MICA/B and other ligands |
| **Selective MHC I downregulation** | HIV-1 Nef downregulates HLA-A and HLA-B (CD8+ T cell targets) but spares HLA-C and HLA-E (NK inhibitory ligands) |
| **Targeting other NK ligands** | HCMV UL141 reduces CD155 and TRAIL-receptor display |

### Interference with Cell Death and Inflammasomes

Cell death can limit pathogen replication, and pathogens frequently counteract it.

- **Apoptosis inhibitors:** Viral Bcl-2 homologs (KSHV, EBV BHRF1, adenovirus E1B-19K); viral FLIPs (KSHV K13, molluscum contagiosum MC159) that block caspase-8 activation; cowpox CrmA (a serpin inhibiting caspases-1/8 and granzyme B); baculovirus p35.
- **p53 and cell-cycle manipulation:** HPV E6 directs p53 degradation via E6AP, and E7 inactivates retinoblastoma protein (Rb).
- **Necroptosis inhibitors:** MCMV M45 (vIRA) and HCMV UL39 interfere with RIPK3-dependent signaling. HSV-1 ICP6 and MCMV M45 target RIPK-containing complexes (target specificity depends on host species).
- **Inflammasome and pyroptosis modulation:** *Yersinia* YopK, YopM, and YopJ modulate caspase-1/pyrin activation; poxviral serpins inhibit caspase-1. Conversely, some pathogens deliberately trigger death of immune cells, such as *Shigella* IpaB in macrophages and anthrax lethal toxin (the macrophage response depends on host genetics, including NLRP1 variants).
- **Killing of immune cells:** HIV (CD4+ T cells), measles virus (lymphocyte depletion, sometimes called "immune amnesia", with loss of previously established memory), and some leukotoxins.

### Interference with Antigen Presentation

#### MHC Class I Pathway

MHC class I molecules present peptides of about 8 to 10 amino acids derived from cytosolic proteins. The proteasome generates peptides, the transporter associated with antigen processing (TAP) imports them into the endoplasmic reticulum (ER), the peptide-loading complex (including tapasin) helps load peptides onto MHC I heavy chain plus β2-microglobulin, and the complex travels via the Golgi to the cell surface for inspection by CD8+ T cells.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 390" width="900" height="390" font-family="Arial, Helvetica, sans-serif" font-size="11">
<rect width="900" height="390" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">MHC Class I Presentation and Viral Interference Points (svg_diagram)</text>
<rect x="15" y="50" width="135" height="70" rx="8" fill="#e8f0fd" stroke="#3366aa" />
<text x="82" y="80" text-anchor="middle" fill="#111111">Cytosolic or viral</text>
<text x="82" y="96" text-anchor="middle" fill="#111111">protein (substrate)</text>
<rect x="162" y="50" width="135" height="70" rx="8" fill="#e8f0fd" stroke="#3366aa" />
<text x="229" y="80" text-anchor="middle" fill="#111111">Proteasome</text>
<text x="229" y="96" text-anchor="middle" fill="#111111">generates peptides</text>
<rect x="309" y="50" width="135" height="70" rx="8" fill="#e8f0fd" stroke="#3366aa" />
<text x="376" y="73" text-anchor="middle" fill="#111111">TAP transporter</text>
<text x="376" y="89" text-anchor="middle" fill="#111111">moves peptides</text>
<text x="376" y="105" text-anchor="middle" fill="#111111">into the ER</text>
<rect x="456" y="50" width="135" height="70" rx="8" fill="#e8f0fd" stroke="#3366aa" />
<text x="523" y="73" text-anchor="middle" fill="#111111">ER peptide loading</text>
<text x="523" y="89" text-anchor="middle" fill="#111111">tapasin, MHC I + β2m</text>
<text x="523" y="105" text-anchor="middle" fill="#111111">peptide-MHC I complex</text>
<rect x="603" y="50" width="135" height="70" rx="8" fill="#e8f0fd" stroke="#3366aa" />
<text x="670" y="73" text-anchor="middle" fill="#111111">Golgi to surface</text>
<text x="670" y="89" text-anchor="middle" fill="#111111">peptide-MHC I</text>
<text x="670" y="105" text-anchor="middle" fill="#111111">displayed</text>
<rect x="750" y="50" width="135" height="70" rx="8" fill="#e8fdf0" stroke="#33aa66" />
<text x="817" y="73" text-anchor="middle" fill="#111111">CD8+ T cell</text>
<text x="817" y="89" text-anchor="middle" fill="#111111">recognizes pMHC I</text>
<text x="817" y="105" text-anchor="middle" fill="#111111">NK cell: missing self</text>
<line x1="150" y1="85" x2="160" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="297" y1="85" x2="307" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="444" y1="85" x2="454" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="591" y1="85" x2="601" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="738" y1="85" x2="748" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="82" y1="190" x2="82" y2="122" stroke="#bb3333" stroke-width="2" stroke-dasharray="5,3" />
<line x1="229" y1="190" x2="229" y2="122" stroke="#bb3333" stroke-width="2" stroke-dasharray="5,3" />
<line x1="376" y1="190" x2="376" y2="122" stroke="#bb3333" stroke-width="2" stroke-dasharray="5,3" />
<line x1="523" y1="190" x2="523" y2="122" stroke="#bb3333" stroke-width="2" stroke-dasharray="5,3" />
<line x1="670" y1="190" x2="670" y2="122" stroke="#bb3333" stroke-width="2" stroke-dasharray="5,3" />
<line x1="817" y1="190" x2="817" y2="122" stroke="#bb3333" stroke-width="2" stroke-dasharray="5,3" />
<text x="82" y="160" text-anchor="middle" font-size="16" font-weight="bold" fill="#bb3333">X</text>
<text x="229" y="160" text-anchor="middle" font-size="16" font-weight="bold" fill="#bb3333">X</text>
<text x="376" y="160" text-anchor="middle" font-size="16" font-weight="bold" fill="#bb3333">X</text>
<text x="523" y="160" text-anchor="middle" font-size="16" font-weight="bold" fill="#bb3333">X</text>
<text x="670" y="160" text-anchor="middle" font-size="16" font-weight="bold" fill="#bb3333">X</text>
<text x="817" y="160" text-anchor="middle" font-size="16" font-weight="bold" fill="#bb3333">X</text>
<rect x="15" y="192" width="135" height="125" rx="8" fill="#fde8e8" stroke="#bb3333" />
<text x="82" y="214" text-anchor="middle" font-weight="bold" fill="#111111">Host shutoff</text>
<text x="82" y="232" text-anchor="middle" fill="#111111">SARS-CoV-2 nsp1,</text>
<text x="82" y="248" text-anchor="middle" fill="#111111">influenza PA-X may</text>
<text x="82" y="264" text-anchor="middle" fill="#111111">reduce MHC I and</text>
<text x="82" y="280" text-anchor="middle" fill="#111111">antigen synthesis</text>
<rect x="162" y="192" width="135" height="125" rx="8" fill="#fde8e8" stroke="#bb3333" />
<text x="229" y="214" text-anchor="middle" font-weight="bold" fill="#111111">Processing escape</text>
<text x="229" y="232" text-anchor="middle" fill="#111111">EBV EBNA1 Gly-Ala</text>
<text x="229" y="248" text-anchor="middle" fill="#111111">repeats resist</text>
<text x="229" y="264" text-anchor="middle" fill="#111111">proteasomal</text>
<text x="229" y="280" text-anchor="middle" fill="#111111">degradation</text>
<rect x="309" y="192" width="135" height="125" rx="8" fill="#fde8e8" stroke="#bb3333" />
<text x="376" y="214" text-anchor="middle" font-weight="bold" fill="#111111">TAP blockade</text>
<text x="376" y="232" text-anchor="middle" fill="#111111">HSV ICP47</text>
<text x="376" y="248" text-anchor="middle" fill="#111111">EBV BNLF2a</text>
<text x="376" y="264" text-anchor="middle" fill="#111111">HCMV US6</text>
<text x="376" y="280" text-anchor="middle" fill="#111111">(limit ER peptide</text>
<text x="376" y="296" text-anchor="middle" fill="#111111">supply)</text>
<rect x="456" y="192" width="135" height="125" rx="8" fill="#fde8e8" stroke="#bb3333" />
<text x="523" y="214" text-anchor="middle" font-weight="bold" fill="#111111">ER retention or loss</text>
<text x="523" y="232" text-anchor="middle" fill="#111111">HCMV US3, US2, US11</text>
<text x="523" y="248" text-anchor="middle" fill="#111111">Adenovirus E3-19K</text>
<text x="523" y="264" text-anchor="middle" fill="#111111">(retain, dislocate</text>
<text x="523" y="280" text-anchor="middle" fill="#111111">heavy chain, degrade)</text>
<rect x="603" y="192" width="135" height="125" rx="8" fill="#fde8e8" stroke="#bb3333" />
<text x="670" y="214" text-anchor="middle" font-weight="bold" fill="#111111">Surface removal</text>
<text x="670" y="232" text-anchor="middle" fill="#111111">HIV-1 Nef (AP-1)</text>
<text x="670" y="248" text-anchor="middle" fill="#111111">KSHV K3 and K5</text>
<text x="670" y="264" text-anchor="middle" fill="#111111">(ubiquitination,</text>
<text x="670" y="280" text-anchor="middle" fill="#111111">endolysosomal</text>
<text x="670" y="296" text-anchor="middle" fill="#111111">degradation)</text>
<rect x="750" y="192" width="135" height="125" rx="8" fill="#fde8e8" stroke="#bb3333" />
<text x="817" y="214" text-anchor="middle" font-weight="bold" fill="#111111">NK countermeasures</text>
<text x="817" y="232" text-anchor="middle" fill="#111111">HCMV UL18 (MHC I</text>
<text x="817" y="248" text-anchor="middle" fill="#111111">homolog, LIR-1)</text>
<text x="817" y="264" text-anchor="middle" fill="#111111">HCMV UL40 (HLA-E</text>
<text x="817" y="280" text-anchor="middle" fill="#111111">peptide, NKG2A)</text>
<text x="450" y="352" text-anchor="middle" font-size="12" fill="#111111">Unrelated viruses repeatedly target the same pathway steps (convergent evolution)</text>
<text x="450" y="372" text-anchor="middle" font-size="11" fill="#555555">Red boxes: interference points. X marks a blocked or diminished step.</text>
</svg>

| Virus | Protein | Mechanism |
| --- | --- | --- |
| **HCMV** | US2, US11 | Dislocate newly synthesized MHC I heavy chains from the ER to the cytosol for proteasomal degradation (ER-associated degradation) |
| **HCMV** | US3 | Retains MHC I in the ER and inhibits tapasin-dependent peptide loading |
| **HCMV** | US6 | Blocks ATP binding by TAP |
| **HSV-1/2** | ICP47 | Binds TAP and blocks peptide binding (efficiency varies with species) |
| **Adenovirus** | E3-19K | Binds MHC I and retains it in the ER |
| **EBV** | EBNA1 (Gly-Ala repeat) | Reduces proteasomal processing and its own translation, minimizing CTL epitope generation |
| **EBV** | BNLF2a | Inhibits TAP |
| **HIV-1** | Nef | Uses AP-1 to reroute HLA-A and HLA-B toward lysosomal degradation |
| **KSHV** | K3, K5 | Ubiquitin E3 ligases that drive endocytosis and degradation of MHC I |

#### MHC Class II and Antigen-Presenting Cell Function

MHC class II presents peptides of about 13 to 25 amino acids from extracellular or vacuolar proteins to CD4+ T cells.

- **HCMV US2** also promotes degradation of MHC II components (HLA-DR α and HLA-DM α).
- ***Chlamydia trachomatis*** secretes CPAF, a protease reported to degrade transcription factors needed for MHC expression (e.g., RFX5), although the physiological role of some CPAF substrates is debated.
- ***M. tuberculosis*** lipoproteins (e.g., the 19-kDa lipoprotein) provide chronic TLR2 stimulation that has been linked to reduced MHC II antigen processing in infected macrophages.
- **Dendritic cells as targets:** Measles virus infects dendritic cells and lymphocytes, impairing their function. HIV can be captured by DC-SIGN on dendritic cells and transmitted to T cells (trans-infection).

### Antigenic Variation

Antigenic variation lets a pathogen change what antibodies and T cells recognize. It operates at two scales: **within-host** (a single infection continually changes its antigens, as in trypanosomes, *Plasmodium*, HIV) and **population-level** (new variants escape population immunity, as in influenza and SARS-CoV-2).

#### Mechanisms

| Mechanism | Description | Examples |
| --- | --- | --- |
| **Point mutation (drift)** | Accumulation of substitutions under immune selection | Influenza HA/NA, HIV Env, HCV hypervariable region 1, SARS-CoV-2 spike |
| **Reassortment (shift)** | Exchange of whole genome segments between co-infecting strains, producing abrupt antigenic change | Influenza A (8 RNA segments); rotavirus |
| **Recombination** | Template switching or exchange between genomes | HIV, coronaviruses, enteroviruses |
| **Phase variation by slipped-strand mispairing** | Repeat-length changes in coding or promoter regions switch gene expression on or off | *Neisseria* Opa proteins; *H. influenzae* lipooligosaccharide; *Campylobacter* surface structures |
| **Phase variation by DNA inversion** | Site-specific recombinase flips a promoter or gene segment | *Salmonella* flagellin alternation (FliC/FljB via Hin); *E. coli* fimbrial switch |
| **Gene conversion from silent cassettes** | Non-expressed variant sequences recombine into an expression locus | *N. gonorrhoeae* pilE/pilS; *Borrelia burgdorferi* VlsE; *Treponema pallidum* TprK; *Trypanosoma brucei* VSG |
| **Mutually exclusive expression of a multigene family** | One member expressed at a time, others silenced epigenetically | *Plasmodium falciparum* var/PfEMP1; *T. brucei* VSG expression sites |
| **Serotype diversity and capsule switching** | Many antigenically distinct capsule types; transformation can exchange capsule loci | *S. pneumoniae* (more than 100 serotypes); meningococcal serogroups |
| **Glycan shielding** | N-linked glycans mask underlying protein epitopes and evolve under selection | HIV-1 Env; influenza HA; Ebola glycoprotein; SARS-CoV-2 spike |

#### Influenza: Drift, Shift, and Surveillance

Influenza A is classified by its two surface glycoproteins, hemagglutinin (HA, 18 subtypes known) and neuraminidase (NA, 11 subtypes known). Antibodies against the HA head, which carries the receptor-binding site, are the principal neutralizing response, and the head tolerates substitutions readily. The more conserved HA stem tolerates fewer changes and is a target of broadly reactive antibodies.

- **Drift** produces seasonal epidemic strains, so vaccine composition is reviewed and updated at least twice a year (separate recommendations for the Northern and Southern Hemispheres).
- **Shift** can generate pandemic strains. Pandemics in 1957, 1968, and 2009 involved reassortant viruses.
- **Antigenic cartography** places viruses and antisera in a map from hemagglutination-inhibition (HI) titers. The "table distance" between virus $i$ and antiserum $j$ is:

$$D_{ij} = \log_2\left(H_j^{\max}\right) - \log_2\left(H_{ij}\right)$$

where $H_{ij}$ is the HI titer of antiserum $j$ against virus $i$, and $H_j^{\max}$ is the highest titer that antiserum achieves against any virus in the panel. One antigenic unit corresponds to a twofold change in titer.

- **Imprinting (original antigenic sin):** Early-life exposure can bias later antibody responses toward epitopes shared with the first-encountered strain. This can limit responses to novel epitopes of drifted strains in some individuals (the magnitude varies across studies and populations).

#### HIV-1: Diversity Within a Host

HIV-1 reverse transcriptase lacks proofreading, and the virus produces very large numbers of virions in untreated infection. The consequences are a continuously evolving quasispecies, rapid CTL escape, and a heavily glycosylated Env trimer (about 25 N-linked glycosylation sites on gp120) that shields conserved epitopes. Other protective features include conformational masking, variable loops, and few functional Env spikes per virion. After years of infection, some individuals develop **broadly neutralizing antibodies (bnAbs)**, which typically show extensive somatic hypermutation and target conserved sites (the CD4 binding site, V1/V2 apex, V3 glycan, MPER, and the gp120–gp41 interface).

#### *Trypanosoma brucei*: Variant Surface Glycoprotein (VSG)

African trypanosomes live extracellularly in blood and tissues. Each cell is covered by a dense coat of about 10^7 copies of a single VSG species. Antibodies clear the dominant variant, but rare cells that have switched to a different VSG survive and expand, producing recurrent waves of parasitemia. The genome contains a large archive of VSG genes and pseudogenes (well over 1,000), and switching occurs by gene conversion into an active telomeric expression site or by switching which expression site is active. [Inference] Reported switching frequencies are generally in the range of 10^-3 to 10^-2 per cell per generation, but estimates vary between strains and methods.

```mermaid
flowchart LR
    A["Population expresses mostly VSG-1"] --> B["Anti-VSG-1 IgM and IgG rise"]
    B --> C["VSG-1 trypanosomes cleared, parasitemia falls"]
    A --> D["Rare cells switch to VSG-2 by gene conversion or expression-site switching"]
    D --> E["VSG-2 variants escape existing antibodies and expand"]
    E --> F["Next parasitemia wave"]
    F --> G["Antibodies to VSG-2 rise and the cycle repeats"]
```

#### *Plasmodium falciparum*: PfEMP1 and Related Families

- **PfEMP1** is encoded by about 60 *var* genes per genome, with one expressed at a time per parasite and epigenetic silencing of the rest. PfEMP1 is displayed on the surface of infected erythrocytes and mediates adhesion (cytoadherence) to endothelial receptors such as CD36, ICAM-1, and EPCR, and to chondroitin sulfate A in the placenta (VAR2CSA). Sequestration in the microvasculature prevents passage through the spleen, which would otherwise remove rigid or antibody-coated infected cells.
- **RIFINs** are another variant family. Some members bind inhibitory immune receptors (LILRB1, LAIR1), which may dampen NK and B cell responses.
- **Allelic polymorphism** in merozoite antigens (e.g., AMA1, MSP1) and T cell epitope variation in circumsporozoite protein reduce the effectiveness of single-allele vaccines.
- **Immune dysregulation:** Chronic exposure is associated with expansion of atypical memory B cells and T cell exhaustion features, and clinical immunity is acquired slowly and incompletely after repeated infections.

### Molecular Mimicry, Camouflage, and Decoys

#### Host Mimicry and Coating

- **Capsule mimicry:** Group B meningococcal polysialic acid and *E. coli* K1 capsule resemble host polysialylated glycans, making them poor immunogens (and raising theoretical autoimmunity concerns for vaccine design).
- **Lewis antigen expression:** *H. pylori* LPS carries Lewis blood-group-like structures that vary by phase variation.
- **Acquisition of host molecules:** Schistosome larvae acquire host glycolipids and proteins on their surface, including blood group antigens, which can reduce recognition.
- **Ganglioside mimicry:** *Campylobacter jejuni* LOS can mimic gangliosides, and this mimicry is implicated in some cases of Guillain–Barré syndrome (an example where mimicry causes autoimmunity).
- **Low-antigen "stealth" surfaces:** *Treponema pallidum* has a low density of surface-exposed outer-membrane proteins, and *Borrelia burgdorferi* lacks LPS.

#### Viral Mimics and Decoy Molecules

| Molecule | Source | Function |
| --- | --- | --- |
| **UL18** | HCMV | MHC I homolog engaging inhibitory receptor LILRB1 |
| **vIL-10 (UL111A, BCRF1)** | HCMV, EBV | IL-10 homologs suppressing macrophage and T cell function |
| **B18R, B8R, B15R** | Vaccinia | Soluble receptors binding type I IFN, IFN-γ, and IL-1β |
| **CrmB, M-T2** | Variola/cowpox, myxoma | TNF-binding decoy receptors |
| **Viral chemokine-binding proteins** | Poxviruses, herpesviruses | Sequester chemokines to prevent leukocyte recruitment |
| **US28** | HCMV | Chemokine receptor homolog that binds and sequesters chemokines |
| **vBcl-2, vFLIP** | KSHV, EBV, adenovirus, molluscum | Block apoptosis |
| **Serpins (CrmA, Serp-1)** | Cowpox, myxoma | Inhibit caspase-1, granzyme B, or coagulation and complement-related proteases |

#### Vector and Parasite Saliva and Secretions

- **Tick saliva** contains proteins such as Salp15 (binds CD4 and inhibits T cell activation) and evasins (bind chemokines). This benefits tick-borne pathogens such as *Borrelia*.
- **Helminth excretory–secretory products** are potent immunomodulators. *Heligmosomoides polygyrus* HpARI binds IL-33 to blunt type 2 alarmin signaling, HpBARI blocks the IL-33 receptor ST2, and HpTGM mimics TGF-β to induce regulatory T cells. Filarial ES-62 (a phosphorylcholine-bearing glycoprotein) dampens inflammatory signaling.

### Evasion of Humoral Immunity

#### Antibody Degradation and Fc-Binding

| Strategy | Mechanism | Examples |
| --- | --- | --- |
| **Fc-binding proteins** | Bind the Fc region and block effector function or opsonization | *S. aureus* protein A; streptococcal protein G and M proteins; HSV gE/gI and HCMV gp34/gp68 act as viral Fcγ receptors |
| **B cell superantigen activity** | Bind VH3-family Fab regions of B cell receptors, driving non-specific B cell activation | *S. aureus* protein A; protein L (*Finegoldia magna*) |
| **IgA1 proteases** | Cleave the hinge region of human IgA1 | *Neisseria*, *Haemophilus*, *Streptococcus pneumoniae* |
| **IgG-cleaving enzymes** | Cleave IgG hinge (IdeS) or hydrolyze Fc N-glycan (EndoS) | *S. pyogenes* |

#### Epitope Masking and Structural Evasion

- **Glycan shielding:** HIV-1 Env, influenza HA, Ebola glycoprotein (including its heavily glycosylated mucin-like domain), and SARS-CoV-2 spike (about 22 N-linked glycosylation sites per protomer) use host glycosylation machinery to build glycan "shields."
- **Conformational masking and recessed receptor-binding sites:** Rhinovirus receptor-binding "canyons" and the HIV-1 CD4-binding site are partly inaccessible to bulky antibodies.
- **Immunodominant decoys:** Highly variable or non-neutralizing regions dominate the response (e.g., influenza HA head, *Plasmodium* CSP repeat region, shed HIV gp120 acting as an antibody sink).
- **Cell-to-cell spread:** Virological synapses (HIV), actin-based motility (*Listeria*, *Shigella*, vaccinia), and syncytia formation reduce exposure to extracellular antibodies.
- **Antibody-dependent enhancement (ADE):** In some settings (notably secondary dengue infection), non-neutralizing or sub-neutralizing antibodies can promote Fc receptor-mediated uptake into myeloid cells. This is a pathogen-favoring outcome of pre-existing immunity rather than an active evasion protein, and its clinical significance depends on the virus and immune history.

### Evasion of T Cell Immunity

#### Epitope Escape

Mutations within or flanking CTL epitopes can abolish MHC binding, proteasomal processing, or TCR recognition. This is well documented in HIV, SIV, HCV, and HBV, and the escape is more likely when the mutation carries little fitness cost. Targeting conserved, structurally constrained regions (e.g., within the HIV Gag capsid) is associated with better control and forms a rationale for T cell-based vaccine design.

#### Exhaustion and Dysregulation

- **T cell exhaustion** develops under persistent antigen and inflammation. T cells progressively lose cytokine production and cytotoxicity and upregulate inhibitory receptors such as PD-1, TIM-3, LAG-3, and TIGIT. It was characterized extensively in the mouse LCMV clone 13 model and observed in chronic HIV, HCV, HBV, and malaria.
- **Delayed priming:** In experimental aerosol infection, *M. tuberculosis* is associated with delayed arrival of antigen-specific T cells in the lung (on the order of weeks), allowing early bacterial expansion.
- **Superantigens:** Staphylococcal enterotoxins and toxic shock syndrome toxin-1 (TSST-1) bind MHC II outside the peptide groove and specific TCR Vβ regions, activating large T cell fractions, causing a cytokine storm, and subsequently leading to anergy or deletion of responding clones.
- **Regulatory skewing:** Helminths, *Leishmania*, and other chronic pathogens induce IL-10 and TGF-β, regulatory T cells, and alternatively activated (M2-like) macrophages. Helminths drive type 2 responses that are poorly suited to killing intracellular microbes, so coinfections may change outcomes.
- ***H. pylori*** VacA and gamma-glutamyl transpeptidase inhibit T cell proliferation in vitro.

### Latency, Persistence, and Protected Niches

Persistent pathogens reduce antigen expression, replication, or visibility during long-term residence.

| Pathogen | Persistence strategy |
| --- | --- |
| **HSV-1/2, VZV** | Latency in sensory neurons, with restricted viral gene expression (e.g., latency-associated transcripts for HSV); neurons express little MHC I, and the nervous system is relatively immune-privileged |
| **HCMV** | Latent in myeloid progenitors and monocytes, reactivating upon differentiation or immunosuppression |
| **EBV** | Latent in memory B cells, with distinct latency programs (from nearly silent latency 0 in resting memory B cells to latency III with the full set of latent proteins in lymphoblastoid cells) |
| **KSHV** | Episomal latency with limited protein expression (LANA tethers the episome) |
| **HIV-1** | Integrated provirus in long-lived resting memory CD4+ T cells; the latent reservoir decays very slowly (a commonly cited half-life is about 44 months in treated individuals) and is not eliminated by antiretroviral therapy |
| **HBV** | Nuclear covalently closed circular DNA (cccDNA) persists in hepatocytes |
| **HPV** | Replication restricted to epithelium; virion assembly in terminally differentiating cells distant from immune surveillance; no viremia or cell lysis |
| ***M. tuberculosis*** | Long-lived infection in granulomas, with dormancy-associated gene programs under hypoxia and nutrient limitation |
| ***Plasmodium vivax*/*ovale*** | Dormant hypnozoites in hepatocytes |
| ***Toxoplasma gondii*** | Slow-growing bradyzoites in tissue cysts in muscle and brain |
| **Prions** | Misfolded host protein (PrP^Sc) without nucleic acid; adaptive immune responses are largely absent because PrP^C is a self protein subject to tolerance |

Immune-privileged or immunologically restricted sites (brain, eye, testis) and intracellular niches (macrophages, hepatocytes, neurons) add protection. Reactivation commonly follows immunosuppression, as seen with CMV after transplantation or with tuberculosis during anti-TNF therapy or HIV coinfection.

### Fungal and Parasitic Case Features

#### Fungi

- ***Candida albicans*:** Yeast-to-hypha switching, masking of β-glucan by outer mannan layers (limiting Dectin-1 recognition), secreted aspartyl proteases, factor H recruitment, biofilm formation, and the toxin candidalysin that damages epithelium.
- ***Aspergillus fumigatus*:** Conidia are coated with a hydrophobin rodlet layer (RodA) and melanin that reduce immune recognition and phagosome acidification. Secondary metabolites such as gliotoxin impair immune cell function.
- ***Cryptococcus neoformans*:** Polysaccharide capsule, shed capsular polysaccharide that is immunosuppressive, melanin production, titan cells, and non-lytic expulsion from macrophages.
- ***Pneumocystis*:** A family of major surface glycoprotein (MSG) genes enables antigenic variation of the surface.

#### Helminths and Protozoa

- **Concomitant immunity (schistosomes):** Established adult worms survive for years while the host resists reinfection by new larvae. The tegument is renewed and can incorporate host proteins.
- **Type 2 polarization:** Helminths generate Th2, IL-10, and Treg responses that dampen inflammation, a phenomenon invoked in discussions of the hygiene hypothesis.
- ***Trypanosoma cruzi*:** Intracellular amastigotes, trans-sialidase-mediated sialylation, complement regulatory proteins (such as T-DAF), and calreticulin binding to C1q; infection persists at low levels for life in many hosts.
- **Human serum resistance in trypanosomes:** Human apolipoprotein L1 (APOL1) lyses most trypanosomes. *T. b. rhodesiense* expresses the serum resistance-associated (SRA) protein, and *T. b. gambiense* uses TgsGP and other adaptations. Certain APOL1 variants (G1, G2) extend resistance to *T. b. rhodesiense* but are associated with increased risk of kidney disease.

### Quantitative Models of Escape

#### Variant Selection Dynamics

If an escape variant has a constant fractional growth advantage $s$ per unit time relative to a resident strain, the variant frequency $p$ follows logistic growth:

$$\frac{dp}{dt} = s\,p\,(1-p)$$

with the solution:

$$p(t) = \frac{p_0\,e^{st}}{1 - p_0 + p_0\,e^{st}}$$

The time for the variant to reach 50% frequency is:

$$t_{50} = \frac{1}{s}\ln\left(\frac{1-p_0}{p_0}\right)$$

#### Population Immunity and Effective Reproduction Number

$$R_{\text{eff}} = R_0\,(1-\phi)$$

Here $\phi$ is the fraction of the population effectively protected against the circulating variant. Antigenic escape lowers $\phi$ against the new variant, increasing $R_{\text{eff}}$ even if intrinsic transmissibility ($R_0$) is unchanged.

#### Mutation Rate and the Error Threshold

If a genome of length $L$ replicates with per-site error rate $\mu$, the number of new mutations per replication is approximately Poisson with mean $L\mu$, so the probability of an exact copy is:

$$P_0 = e^{-L\mu}$$

Quasispecies theory (Eigen) predicts that a master sequence is maintained only if the genome length stays below an error threshold, approximately:

$$L_{\max} \approx \frac{\ln \sigma}{\mu}$$

where $\sigma$ is the selective superiority of the master sequence relative to the mutant cloud. Beyond this threshold, information is lost ("error catastrophe"). RNA viruses with $\mu$ in the range of roughly 10^-6 to 10^-4 per site per replication cycle operate near, but below, this limit, and coronaviruses extend genome length with a proofreading exonuclease (nsp14 ExoN) that lowers their error rate. Estimates of mutation rates vary by virus, method, and cell type.

**Example**

```python
import math

# 1) Logistic sweep of an antibody-escape variant
p0, s = 0.01, 0.10   # initial frequency, selective advantage per day

def freq(t):
    e = math.exp(s * t)
    return p0 * e / (1 - p0 + p0 * e)

for t in (0, 30, 60, 90, 120):
    print(f"t={t:3d} d  p={freq(t):.3f}")
print(f"t50 = {math.log((1 - p0) / p0) / s:.2f} days")

# 2) Fraction of progeny that are exact copies (Poisson model)
L, mu = 9700, 3e-5   # approximate HIV-1 genome length (nt) and per-site error rate per cycle
print(f"mean mutations per genome = {L * mu:.3f}")
print(f"P(exact copy) = {math.exp(-L * mu):.3f}")

# 3) Virions carrying a mutation at one given site per day
N = 1e10             # approximate daily virion production in untreated infection
print(f"mutant virions per site per day = {N * mu:.1e}")
```

**Output**



```
t=  0 d  p=0.010
t= 30 d  p=0.169
t= 60 d  p=0.803
t= 90 d  p=0.988
t=120 d  p=0.999
t50 = 45.95 days
mean mutations per genome = 0.291
P(exact copy) = 0.748
mutant virions per site per day = 3.0e+05
```

These are simplified teaching models. They assume a constant selective advantage, ignore frequency-dependent immunity, spatial structure, and fitness costs, and use approximate literature values for the HIV-1 parameters.

### Evolutionary Arms Race

Host and pathogen genes at the interface evolve rapidly in reciprocal fashion ("Red Queen" dynamics).

- **Host side:** MHC and KIR polymorphism, rapid positive selection in restriction factors (TRIM5α, APOBEC3, tetherin, MX proteins, PKR), and expanded gene families.
- **Pathogen side:** Rapid diversification of surface antigens and evasion proteins, and horizontal acquisition of host genes by large DNA viruses.
- **Signature of positive selection:** A ratio of nonsynonymous to synonymous substitution rates above 1 indicates selection for amino acid change.

$$\omega = \frac{d_N}{d_S} > 1$$

- **Trade-offs:** Evasion mutations often carry fitness costs (e.g., reduced receptor binding or enzyme activity), producing compensatory mutations and constraining which epitopes can change freely. Conserved functional sites are therefore preferred vaccine targets.
- **Convergence:** Distantly related viruses independently evolved TAP inhibitors, IFN decoys, and apoptosis blockers, which indicates that these host pathways are key vulnerabilities.

### Experimental Approaches

- **Genetic dissection:** Deletion mutants and complemented strains to assign function to individual evasion genes (many evasion genes are dispensable in cell culture but required in vivo).
- **Reporter and signaling assays:** Luciferase reporters (IFN-β promoter, ISRE, NF-κB), phospho-STAT immunoblotting and flow cytometry, and measures of ISG induction.
- **Surface phenotyping:** Flow cytometry for MHC I, NK ligands, and complement regulators; complement deposition and C3b binding assays.
- **Functional serology:** Serum bactericidal assays (including human complement versions for meningococcal vaccines), opsonophagocytic killing assays, neutralization and HI assays.
- **Deep mutational scanning:** Comprehensive mapping of single-amino-acid changes in antigens (e.g., HA, spike, HIV Env) against polyclonal sera or monoclonal antibodies to predict escape.
- **Host–pathogen interaction mapping:** Affinity purification–mass spectrometry, proximity labeling, genome-wide CRISPR screens for host factors hijacked or degraded by pathogen proteins.
- **Phylodynamics and antigenic cartography:** Tracking variant emergence and quantifying antigenic distance.
- **Animal models:** Mouse, ferret, and nonhuman primate models, with the caveat that many viral evasion proteins are species-specific (e.g., ICP47 is less effective on mouse TAP, and some mouse CMV genes have no direct human homologs).

### Implications for Vaccines and Therapeutics

- **Conserved targets:** Broadly neutralizing antibodies against the HIV-1 CD4-binding site, influenza HA stem, and conserved sarbecovirus or coronavirus regions guide immunogen design (structure-based design, germline-targeting, and nanoparticle displays).
- **Multivalent and polyvalent vaccines:** Pneumococcal conjugate vaccines cover a subset of the more than 100 capsule types, and serotype replacement can follow broad vaccination. Meningococcal vaccines target multiple serogroups. Seasonal influenza vaccines are periodically updated.
- **Alternative antigens for multi-strain coverage:** Factor H-binding protein is included in some meningococcal serogroup B vaccines, an example of turning an evasion factor into an antigen.
- **Evasion genes as attenuation targets:** Deleting immunomodulatory genes can attenuate live vectors or oncolytic viruses (e.g., talimogene laherparepvec has deletions of HSV-1 *ICP34.5* and *ICP47*). Cytomegalovirus-based vaccine vectors engineered by deleting selected evasion genes have elicited unconventional MHC-E-restricted CD8+ T cell responses in macaque models.
- **Pathogen-derived tools and drugs:** Imlifidase is an engineered IgG-cleaving enzyme derived from *S. pyogenes* IdeS and used for antibody removal in transplant desensitization. Tick-derived complement inhibitors (e.g., OmCI, from which nomacopan was developed) have been explored for complement-mediated diseases. Staphylococcal protein A is widely used in antibody purification and immunoadsorption.
- **Host-directed and immunomodulatory therapies:** Checkpoint blockade and other approaches to reverse exhaustion in chronic infection are under investigation. Antiretroviral therapy suppresses HIV replication but does not clear the latent reservoir, motivating "shock and kill" and "block and lock" strategies. Clinical efficacy of such approaches is still being established.
- **Diagnostics and surveillance:** Genomic monitoring for escape mutations, resistance mutations, and capsule or antigen variants informs vaccine updates and public health response.

**Conclusion**

Pathogens survive in immunocompetent hosts by exploiting the same few vulnerabilities of the immune system again and again. They hide in latent or protected niches, vary what the immune system can recognize, block sensing, complement, antigen presentation, and cell death pathways, and mimic or rewire host signaling to their benefit. These mechanisms arise from reciprocal evolution between host and pathogen, so the same host genes and pathogen genes that carry evasion functions are among the fastest-evolving in their genomes. Detailed knowledge of each mechanism guides conserved-target vaccine design, rational attenuation, and therapeutic strategies, but it also explains why immunity to many pathogens is incomplete, strain-specific, or short-lived.

**Related Topics**

- Innate immune sensing: Toll-like receptors, RIG-I-like receptors, and cGAS–STING
- Complement system activation pathways and regulation
- MHC class I and class II antigen processing and presentation
- Antibody structure, affinity maturation, and broadly neutralizing antibodies
- T cell exhaustion and immune checkpoints
- Viral latency and reactivation (herpesviruses, HIV)
- Bacterial secretion systems and virulence factors
- Vaccine design: conserved epitopes, adjuvants, and correlates of protection
- Host–pathogen coevolution and molecular arms races
- Immune responses to parasites and helminths, and immune regulation