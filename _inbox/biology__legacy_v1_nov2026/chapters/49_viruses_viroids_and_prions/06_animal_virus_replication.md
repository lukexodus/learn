## Animal Virus Replication


Animal viruses are obligate intracellular parasites. They carry no ribosomes and no complete metabolic machinery, so they must hijack a host cell's resources to make new virions. Replication follows a conserved sequence of stages: attachment, entry, uncoating, genome replication and gene expression, assembly, maturation, and release. The details depend on the genome type, whether the virus is enveloped, and the host cell compartment where synthesis occurs.

**Key Points**

- Every animal virus must solve one central problem: converting its genome into translatable messenger RNA (mRNA) that host ribosomes can read.
- The Baltimore classification groups viruses into seven classes by how each class generates mRNA from its genome.
- Most DNA viruses replicate in the nucleus (poxviruses are the major exception, replicating in the cytoplasm). Most RNA viruses replicate in the cytoplasm (influenza viruses and retroviruses are notable exceptions that use the nucleus).
- Viral enzymes that have no host counterpart, such as RNA-dependent RNA polymerase (RdRp), reverse transcriptase, integrase and viral proteases, are the main antiviral drug targets.
- Replication outcomes vary: lytic (cell destroyed), productive-persistent (continuous budding), latent (genome silent), or transforming (oncogenic).
- Behavior described here is general. Specific timing, receptor usage and yields vary with virus strain, host cell type and culture conditions.

### Overview of the Replication Cycle

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, sans-serif" font-size="13">
<title>Generic Animal Virus Replication Cycle (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#888">Generic Animal Virus Replication Cycle (svg_diagram)</text>
<rect x="20" y="50" width="150" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="95" y="80" text-anchor="middle" font-weight="bold" fill="#111">1. Attachment</text>
<text x="95" y="100" text-anchor="middle" fill="#111">Binds host receptor</text>
<rect x="210" y="50" width="150" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="285" y="80" text-anchor="middle" font-weight="bold" fill="#111">2. Entry</text>
<text x="285" y="100" text-anchor="middle" fill="#111">Fusion or endocytosis</text>
<rect x="400" y="50" width="150" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="475" y="80" text-anchor="middle" font-weight="bold" fill="#111">3. Uncoating</text>
<text x="475" y="100" text-anchor="middle" fill="#111">Genome released</text>
<rect x="590" y="50" width="150" height="70" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="665" y="75" text-anchor="middle" font-weight="bold" fill="#111">4. Synthesis</text>
<text x="665" y="93" text-anchor="middle" fill="#111">Genome replication</text>
<text x="665" y="109" text-anchor="middle" fill="#111">+ protein expression</text>
<rect x="590" y="190" width="150" height="70" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="665" y="220" text-anchor="middle" font-weight="bold" fill="#111">5. Assembly</text>
<text x="665" y="240" text-anchor="middle" fill="#111">Capsid + genome</text>
<rect x="400" y="190" width="150" height="70" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="475" y="220" text-anchor="middle" font-weight="bold" fill="#111">6. Maturation</text>
<text x="475" y="240" text-anchor="middle" fill="#111">Proteolytic activation</text>
<rect x="210" y="190" width="150" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="285" y="220" text-anchor="middle" font-weight="bold" fill="#111">7. Release</text>
<text x="285" y="240" text-anchor="middle" fill="#111">Budding or lysis</text>
<line x1="170" y1="85" x2="208" y2="85" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="360" y1="85" x2="398" y2="85" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="550" y1="85" x2="588" y2="85" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="665" y1="120" x2="665" y2="188" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="590" y1="225" x2="552" y2="225" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="400" y1="225" x2="362" y2="225" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="285" y1="260" x2="285" y2="288" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<text x="285" y="308" text-anchor="middle" fill="#888">Progeny virions infect new cells</text>
</svg>

### Stage 1: Attachment (Adsorption)

Attachment is the specific, high-affinity binding of a viral surface protein (a viral attachment protein, VAP, such as a spike, glycoprotein or capsid surface loop) to a receptor on the host cell surface. Receptor distribution is the primary determinant of **tissue tropism** and **host range**.

| Virus | Viral attachment protein | Host receptor or co-receptor |
| --- | --- | --- |
| HIV-1 | gp120 (Env) | CD4, plus co-receptor CCR5 or CXCR4 |
| Influenza A | Hemagglutinin (HA) | Sialic acid (α2,6-linked in human upper airway, α2,3-linked in avian gut) |
| SARS-CoV-2 | Spike (S) | ACE2 (S is primed by TMPRSS2 or cathepsins) |
| Poliovirus | Capsid proteins VP1–VP3 | CD155 (poliovirus receptor) |
| Rhinovirus (major group) | Capsid canyon | ICAM-1 |
| Herpes simplex virus | gD | Nectin-1, HVEM, 3-O-sulfated heparan sulfate |
| Hepatitis B virus | Surface antigen (preS1) | NTCP (sodium taurocholate co-transporting polypeptide) |
| Rabies virus | Glycoprotein (G) | nAChR, NCAM and others |

Many viruses first bind abundant, low-affinity attachment factors such as heparan sulfate proteoglycans. This concentrates virions at the cell surface before engagement with the specific receptor.

### Stage 2: Entry (Penetration)

Enveloped and non-enveloped viruses use different strategies to cross the plasma membrane or endosomal membrane.

#### Entry of Enveloped Viruses

Enveloped viruses use fusion proteins that undergo irreversible conformational changes to merge the viral and cellular membranes.

- **Fusion at the plasma membrane (pH-independent):** HIV-1 and paramyxoviruses (e.g., measles) fuse directly at the cell surface after receptor binding triggers a fusion-protein conformational change.
- **Fusion from within endosomes (pH-dependent):** Influenza A is taken up by clathrin-mediated endocytosis. Acidification of the endosome (about pH 5 to 6) triggers a conformational change in HA that exposes the fusion peptide and drives membrane fusion.
- **Protease-primed fusion:** Many fusion proteins must be cleaved by host proteases to become fusion-competent. Examples are HA cleavage into HA1 and HA2 by trypsin-like proteases and SARS-CoV-2 S cleavage at S1/S2 and S2′ sites.

#### Entry of Non-Enveloped Viruses

Non-enveloped viruses have no membrane to fuse. They instead breach a cellular membrane by other means.

- **Pore formation:** Poliovirus capsid proteins rearrange after receptor binding. This releases the membrane-associated VP4 peptide and exposes the VP1 N-terminus, forming a pore through which genomic RNA is thought to be extruded.
- **Endosomal lysis:** Adenovirus is endocytosed. Acidification and capsid disassembly release protein VI, which disrupts the endosomal membrane and allows escape to the cytosol.
- **Trafficking to the ER:** Polyomaviruses such as SV40 travel by caveolae to the endoplasmic reticulum (ER), where they exploit ER chaperones and retrotranslocation machinery.

#### Endocytic and Other Uptake Routes

| Route | Example virus |
| --- | --- |
| Clathrin-mediated endocytosis | Influenza A, Semliki Forest virus |
| Caveolae or lipid-raft pathways | SV40 |
| Macropinocytosis | Vaccinia virus (some strains), Ebola virus |
| Direct plasma membrane fusion | HIV-1 (predominantly), measles virus |

### Stage 3: Uncoating

Uncoating is the removal or rearrangement of the capsid to make the genome accessible to the replication machinery. It may be triggered by low pH, receptor binding, proteases, or a reducing cytosolic environment. Some viruses never fully uncoat.

- **Retroviruses:** The capsid core remains partly intact and undergoes gradual uncoating during reverse transcription and nuclear import.
- **Reovirus (dsRNA):** The virus is partially uncoated to a transcriptionally active core particle. The genome never leaves this core, and mRNA is extruded through channels in the core.
- **Herpesviruses:** The capsid docks at a nuclear pore, and the genome is injected into the nucleus.
- **Poxviruses:** A two-step process releases the core into the cytoplasm, then completes uncoating after early gene expression.

### Stage 4: Genome Replication and Gene Expression

#### The Baltimore Classification

Baltimore's scheme, proposed by David Baltimore, classifies viruses by the relationship between the genome and mRNA. By convention, mRNA is the **positive (+) sense** strand.

```mermaid
flowchart LR
    I["Class I: dsDNA"] -->|"transcription"| M["mRNA (+)"]
    II["Class II: ssDNA"] -->|"make dsDNA, then transcribe"| M
    III["Class III: dsRNA"] -->|"transcription by viral RdRp"| M
    IV["Class IV: (+)ssRNA"] -->|"genome acts as mRNA"| M
    V["Class V: (-)ssRNA"] -->|"transcription by viral RdRp"| M
    VI["Class VI: ssRNA-RT"] -->|"reverse transcription to dsDNA, integration, transcription"| M
    VII["Class VII: dsDNA-RT"] -->|"transcription of cccDNA to pregenomic RNA and mRNA"| M
    M --> P["Viral proteins via host ribosomes"]
```

| Class | Genome | Animal virus examples | Main replication site | Key features |
| --- | --- | --- | --- | --- |
| I | dsDNA | Herpesviridae, Adenoviridae, Papillomaviridae, Polyomaviridae, Poxviridae | Nucleus (poxviruses: cytoplasm) | Host RNA polymerase II used by most; poxviruses carry their own transcription machinery |
| II | ssDNA | Parvoviridae (e.g., B19, AAV) | Nucleus | Needs host S-phase factors; some need helper viruses |
| III | dsRNA | Reoviridae (rotavirus), Birnaviridae | Cytoplasm | Segmented genome; transcription inside the core by virion RdRp |
| IV | (+)ssRNA | Picornaviridae, Flaviviridae, Coronaviridae, Togaviridae | Cytoplasm | Genome is infectious and directly translated; RdRp made after entry |
| V | (−)ssRNA | Orthomyxoviridae, Paramyxoviridae, Rhabdoviridae, Filoviridae | Cytoplasm (orthomyxoviruses: nucleus) | Genome not infectious alone; virion carries RdRp |
| VI | (+)ssRNA-RT | Retroviridae (HIV-1, HTLV-1) | Nucleus (provirus) | Two RNA copies per virion; reverse transcription then integration |
| VII | dsDNA-RT | Hepadnaviridae (HBV) | Nucleus and cytoplasm | Replicates through an RNA intermediate; cccDNA persists |

#### Class I: dsDNA Viruses

**Herpesviruses** express genes in a regulated cascade:

1. **Immediate early (α) genes:** Transcribed first, stimulated by the virion tegument protein VP16 together with host factors. Their products regulate subsequent expression.
2. **Early (β) genes:** Encode replication proteins, including viral DNA polymerase and thymidine kinase.
3. **Late (γ) genes:** Mostly structural proteins, expressed after DNA replication begins.

**Adenoviruses** use E1A (an early gene product) to push the host cell into S phase. The genome replicates by a protein-primed mechanism, in which a terminal protein serves as the primer for viral DNA polymerase.

**Papillomaviruses and polyomaviruses** rely heavily on host DNA polymerases. Their oncoproteins (HPV E6 and E7, SV40 large T antigen) inactivate tumor suppressors p53 and Rb, forcing cell-cycle progression. Persistent expression can contribute to cancer.

**Poxviruses** (e.g., vaccinia) replicate entirely in the cytoplasm in "viral factories." They encode a DNA-dependent RNA polymerase, capping enzymes and a DNA polymerase, so they do not depend on the nucleus.

#### Class II: ssDNA Viruses

Parvoviruses have small genomes with terminal hairpins that prime synthesis of a complementary strand by host DNA polymerase. This produces a double-stranded replicative form that is then transcribed. Autonomous parvoviruses require cells in S phase. Adeno-associated virus (AAV) additionally requires a helper virus such as adenovirus for productive replication.

#### Class III: dsRNA Viruses

Because eukaryotic cells treat cytoplasmic dsRNA as a danger signal, these viruses keep dsRNA inside a protein core. The virion RdRp synthesizes capped mRNA within the core and extrudes it into the cytosol. The same mRNAs are then packaged into new cores, where the complementary strand is synthesized.

#### Class IV: (+)ssRNA Viruses

The genome can be translated immediately on entry.

- **Polyprotein strategy (picornaviruses, flaviviruses):** A single long open reading frame is translated into a polyprotein that viral proteases cleave into functional proteins. Poliovirus uses an internal ribosome entry site (IRES) for cap-independent translation and VPg (a protein) as a primer for RNA synthesis. Its 2A protease cleaves host eIF4G, shutting off cap-dependent host translation.
- **Replication complexes:** Viral RdRp synthesizes a (−) strand template, which is then copied into many (+) genomes. This occurs on rearranged host membranes (replication organelles or double-membrane vesicles), which concentrate factors and shield dsRNA intermediates from sensors.
- **Coronaviruses:** Translation of ORF1a and ORF1b, using a programmed −1 ribosomal frameshift, produces replicase polyproteins pp1a and pp1ab. Subgenomic mRNAs are produced by **discontinuous transcription**, giving a nested set of 3′-coterminal mRNAs. Coronaviruses are unusual among RNA viruses in encoding a 3′-to-5′ exoribonuclease (nsp14) with proofreading activity.

#### Class V: (−)ssRNA Viruses

The virion carries RdRp, because the genome cannot be translated directly.

- **Non-segmented (e.g., rabies, measles):** The RdRp transcribes genes sequentially from a single promoter, with a transcription gradient (genes nearer the 3′ end are transcribed more). Genome replication requires newly synthesized nucleoprotein (N) to encapsidate nascent RNA.
- **Influenza A (segmented, 8 segments):** Unlike most RNA viruses, it replicates in the **nucleus**. The viral polymerase (PB1, PB2, PA) uses **cap-snatching**: PB2 binds the 5′ cap of host pre-mRNA, and the PA endonuclease cleaves it 10 to 13 nucleotides downstream. This capped fragment primes viral mRNA synthesis. Genome replication proceeds through a full-length (+) cRNA intermediate. Segmentation allows **reassortment** when two strains co-infect one cell, which can generate novel strains (antigenic shift).

#### Class VI: Retroviruses

Retroviruses carry two copies of (+)ssRNA, a cellular tRNA primer, reverse transcriptase (RT), integrase (IN) and protease (PR).

1. **Reverse transcription:** RT, using RNA-dependent and DNA-dependent polymerase plus RNase H activity, converts the RNA genome into double-stranded DNA with long terminal repeats (LTRs) at both ends. RT lacks proofreading, contributing to a high mutation rate.
2. **Nuclear import and integration:** Integrase inserts the viral DNA into host chromosomal DNA. The integrated form is the **provirus**. HIV-1 can infect non-dividing cells, whereas many other retroviruses require mitosis to access the nuclear compartment.
3. **Transcription:** Host RNA polymerase II transcribes the provirus from the LTR promoter. HIV-1 Tat strongly enhances transcription elongation, and Rev exports unspliced and partially spliced RNAs from the nucleus.
4. **Translation:** The genes *gag* (structural), *pol* (enzymes) and *env* (envelope glycoproteins) are translated. Gag-Pol is made by ribosomal frameshifting, so Gag is produced in excess over Gag-Pol.
5. **Assembly:** Gag drives assembly at the plasma membrane and packages two genomic RNAs. Viral protease then cleaves Gag and Gag-Pol, causing maturation.

#### Class VII: Hepadnaviruses (HBV)

HBV has a small, partially double-stranded circular DNA genome. After entry, the genome is converted to **covalently closed circular DNA (cccDNA)** in the nucleus, which is the transcription template and a stable reservoir. Host RNA polymerase II produces mRNAs and a longer **pregenomic RNA (pgRNA)**. The pgRNA is packaged into capsids, where HBV polymerase reverse transcribes it into new DNA genomes.

#### Mutation and Evolution

RNA-dependent polymerases lack proofreading in most RNA viruses, giving error rates on the order of $10^{-6}$ to $10^{-4}$ substitutions per nucleotide per round of replication. This produces a **quasispecies**, a cloud of related genomes in one infected host that supports rapid adaptation and drug or immune escape. DNA viruses generally mutate more slowly because host or viral proofreading polymerases are used.

### Stage 5: Assembly

Assembly occurs where structural components and genomes concentrate.

- **Nucleus:** Herpesvirus, adenovirus, papillomavirus and polyomavirus capsids assemble in the nucleus.
- **Cytoplasm:** Picornavirus, poxvirus and reovirus assemble in the cytoplasm, often within viral factories.
- **Plasma membrane:** HIV-1 Gag, influenza HA and neuraminidase (NA), and many other envelope-associated proteins direct assembly at the plasma membrane.
- **ER and Golgi:** Coronaviruses assemble at the ER-Golgi intermediate compartment (ERGIC), and flaviviruses assemble at the ER.

Capsids are built by self-assembly of protein subunits into helical or icosahedral symmetry. Genome packaging relies on specific packaging signals (for example, the HIV-1 Ψ packaging signal) or nucleocapsid proteins. For segmented viruses, selective packaging of one copy of each segment is directed by segment-specific RNA signals.

### Stage 6: Maturation

Maturation converts a non-infectious particle into an infectious one, often via proteolytic cleavage.

- **HIV-1:** The viral protease cleaves Gag and Gag-Pol, producing a condensed conical core. Protease inhibitors block this, producing immature, non-infectious virions.
- **Influenza HA:** Host proteases cleave HA0 into HA1 and HA2, activating fusion capacity.
- **Flaviviruses:** The host protease furin cleaves prM to M during egress through the trans-Golgi network, producing mature infectious particles.
- **Herpesviruses:** Tegument acquisition and envelopment occur in a multi-step pathway. Capsids bud through the inner nuclear membrane, lose that envelope at the outer nuclear membrane, and are re-enveloped at cytoplasmic membranes (Golgi or trans-Golgi network).

### Stage 7: Release

| Mechanism | Description | Examples |
| --- | --- | --- |
| Budding | Nucleocapsid acquires an envelope from host membrane, often with viral glycoproteins inserted; the cell may survive for some time | HIV-1, influenza, coronaviruses |
| Exocytosis | Virions travel in secretory vesicles to the plasma membrane | Herpesviruses, flaviviruses |
| Lysis | Cell rupture releases virions; typical of many non-enveloped viruses | Poliovirus, adenovirus |
| Cell-to-cell spread | Virions or genomes pass through synapses, tunnels or cell fusion without exposure to antibodies | HIV-1 (virological synapse), HSV, measles |

Specific machinery assists release:

- **ESCRT pathway:** HIV-1 Gag recruits the host endosomal sorting complexes required for transport (ESCRT) machinery (via Tsg101 and ALIX) to pinch off the bud neck.
- **Neuraminidase (NA):** Influenza NA cleaves sialic acid on the cell surface and on HA, preventing virions from clumping and sticking to the producer cell. NA inhibitors such as oseltamivir block this.
- **Tetherin (BST-2):** This host restriction factor tethers budding virions to the cell surface. HIV-1 Vpu counteracts it.

### Outcomes of Infection

- **Lytic (productive) infection:** Many virions are produced and the host cell dies (e.g., poliovirus).
- **Persistent infection:** Virions are produced continuously at low levels without rapid cell death (e.g., HBV, many retroviruses).
- **Latent infection:** The genome persists with minimal expression and can reactivate. HSV establishes latency in sensory neurons (latency-associated transcripts, LATs). Epstein–Barr virus persists in B cells. HIV-1 persists as an integrated provirus in resting memory CD4+ T cells, which is the major barrier to cure.
- **Transforming infection:** Viral oncoproteins disrupt cell growth control. Examples include high-risk HPV (cervical cancer), HTLV-1 (adult T-cell leukemia), and EBV.

### Host–Virus Interplay

- **Host shutoff:** Viruses reduce host mRNA translation or stability to prioritize viral gene expression (e.g., poliovirus 2A protease, influenza PA-X, herpes vhs protein).
- **Innate immune evasion:** Viruses interfere with interferon induction and signaling, hide dsRNA in membrane compartments, or mimic host proteins.
- **Cell-cycle and apoptosis control:** Many DNA viruses push cells into S phase, and many viruses delay apoptosis until progeny are produced.
- **Cytopathic effects (CPE):** Visible changes such as rounding, syncytia (cell fusion), inclusion bodies and lysis, used for diagnosis in culture.

### Quantitative Aspects of Viral Replication

#### One-Step Growth Curve

A one-step growth experiment infects cells synchronously at a high multiplicity of infection (MOI) and measures virus over time.

| Phase | What happens |
| --- | --- |
| Eclipse period | Input virus is no longer infectious. No new infectious particles are detectable inside cells because genomes are being replicated and proteins made. |
| Latent period | Extracellular infectious virus is still not detected. It includes the eclipse and extends until first release. |
| Rise (burst) period | Progeny virions are released and titer climbs sharply. |
| Plateau | Titer stabilizes as infected cells are exhausted or die. |

The **burst size** is the average number of infectious progeny per infected cell:

$$\text{Burst size} = \frac{\text{total virus yield}}{\text{number of infected cells}}$$

Burst sizes vary widely, from tens to tens of thousands depending on virus and host cell.

#### Multiplicity of Infection (MOI)

MOI is the ratio of infectious virions to cells. Virion attachment to cells follows a Poisson distribution, so for a given MOI $m$ the probability that a cell is infected by exactly $k$ virions is

$$P(k) = \frac{m^k e^{-m}}{k!}$$

The fraction of cells receiving no virus is $P(0) = e^{-m}$, so the fraction infected by at least one virion is $1 - e^{-m}$.

#### Plaque Assay

A plaque assay quantifies infectious virus. Serial dilutions are added to a cell monolayer under a semi-solid overlay, so each infectious particle forms a localized zone of cell death (a plaque).

$$\text{Titer (PFU/mL)} = \frac{\text{number of plaques}}{d \times V}$$

Here $d$ is the dilution factor of the plated dilution (for example $10^{-6}$) and $V$ is the volume plated in mL. PFU means plaque-forming units. For viruses that do not form plaques, the 50% tissue culture infectious dose (TCID50), often calculated with the Reed–Muench or Spearman–Kärber method, is used.

**Example**

This Python script calculates infection fractions from MOI and a plaque assay titer.

```python
import math

def fraction_infected(moi):
    return 1 - math.exp(-moi)

def poisson_pk(moi, k):
    return (moi ** k) * math.exp(-moi) / math.factorial(k)

def titer_pfu_per_ml(plaques, dilution_exponent, volume_ml):
    dilution_factor = 10 ** (-dilution_exponent)
    return plaques / (dilution_factor * volume_ml)

for m in (0.1, 1.0, 5.0):
    print(f"MOI {m}: infected = {fraction_infected(m):.4f}")

probs = ", ".join(f"k={k}: {poisson_pk(1.0, k):.4f}" for k in range(4))
print(f"P(k) at MOI=1: {probs}")

titer = titer_pfu_per_ml(plaques=42, dilution_exponent=6, volume_ml=0.1)
print(f"Titer: {titer:.2e} PFU/mL")
```

**Output**

```plaintext
MOI 0.1: infected = 0.0952
MOI 1.0: infected = 0.6321
MOI 5.0: infected = 0.9933
P(k) at MOI=1: k=0: 0.3679, k=1: 0.3679, k=2: 0.1839, k=3: 0.0613
Titer: 4.20e+08 PFU/mL
```

At MOI 1, about 37% of cells are uninfected and about 63% carry at least one virion. At MOI 5, nearly all cells are infected, which is why high MOI is used for synchronous one-step growth experiments.

### Worked Examples

**Example: Influenza A Virus**

1. **Attachment:** HA binds sialic acid–terminated glycans on respiratory epithelial cells.
2. **Entry:** The virion is endocytosed, and endosomal acidification triggers HA2-mediated fusion. The M2 ion channel acidifies the virion interior, helping release the ribonucleoprotein complexes (vRNPs).
3. **Nuclear import:** vRNPs are imported into the nucleus through nuclear localization signals.
4. **Transcription:** Cap-snatching produces viral mRNAs, which are exported and translated.
5. **Replication:** Polymerase makes a (+) cRNA intermediate, then new (−) vRNA segments.
6. **Assembly and release:** New vRNPs are exported, packaged at the plasma membrane with HA, NA and M proteins, and virions bud. NA cleaves sialic acid so virions detach.

**Example: HIV-1**

1. **Attachment and entry:** gp120 binds CD4, then a co-receptor (CCR5 or CXCR4), and gp41 mediates fusion with the plasma membrane.
2. **Reverse transcription:** The core uncoats gradually and RT makes double-stranded DNA.
3. **Integration:** Integrase inserts the DNA as a provirus.
4. **Expression:** Host machinery transcribes the provirus, and Tat and Rev regulate transcription and RNA export.
5. **Assembly and budding:** Gag assembles at the membrane, packages genomic RNA, and ESCRT mediates scission.
6. **Maturation:** Protease cleavage forms the mature core, yielding infectious virions.

### Antiviral Strategies by Replication Stage

| Stage | Target | Example agents |
| --- | --- | --- |
| Attachment | Receptor or viral attachment protein | Maraviroc (CCR5 antagonist), neutralizing monoclonal antibodies such as palivizumab (RSV) |
| Fusion and entry | Fusion proteins | Enfuvirtide (HIV gp41) |
| Uncoating | M2 channel, capsid | Amantadine (M2; widespread resistance in circulating influenza A) |
| Genome replication | Polymerases | Acyclovir (activated by viral thymidine kinase), remdesivir (RdRp), sofosbuvir (HCV NS5B), zidovudine (NRTI), nevirapine (NNRTI) |
| Cap-snatching | PA endonuclease | Baloxavir marboxil |
| Integration | Integrase | Raltegravir, dolutegravir |
| Maturation | Viral proteases | Ritonavir (HIV), nirmatrelvir (SARS-CoV-2 main protease) |
| Release | Neuraminidase | Oseltamivir, zanamivir |

### Common Misconceptions

- **"All RNA viruses replicate in the cytoplasm."** Influenza viruses and retroviruses use the nucleus. Hepatitis delta and others also involve nuclear steps.
- **"All DNA viruses replicate in the nucleus."** Poxviruses replicate in the cytoplasm using their own enzymes.
- **"A (+)ssRNA genome is just mRNA."** It also serves as the replication template, and many carry structural elements (such as IRES or 5′ and 3′ untranslated regions) required for replication.
- **"Enveloped viruses always exit by killing the cell."** Many bud without immediate cell death, enabling persistent infection.
- **"Viruses have their own metabolism."** Virions are metabolically inert. All energy and building blocks come from the host cell.

**Conclusion**

Animal virus replication is a coordinated sequence of host-cell hijacking steps: receptor-dependent attachment, entry by fusion or endocytosis, uncoating, genome-specific synthesis (determined by Baltimore class), assembly, maturation and release. Understanding each stage explains viral tropism, pathogenesis, latency and oncogenesis, and identifies the vulnerabilities that antiviral drugs exploit.

**Related Topics**

- Baltimore classification in depth
- Viral structure: capsid symmetry and envelope composition
- Bacteriophage lytic and lysogenic cycles (comparison)
- Viral oncogenesis (HPV, HTLV-1, EBV)
- Innate and adaptive immune responses to viral infection
- Viral evolution: quasispecies, antigenic drift and shift
- Vaccine design and antiviral drug resistance
- Viroids and prions (non-viral infectious agents)
- Viral vectors and gene therapy (AAV, lentivirus, adenovirus)