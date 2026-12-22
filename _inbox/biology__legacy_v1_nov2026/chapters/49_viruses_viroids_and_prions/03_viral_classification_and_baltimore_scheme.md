## Viral Classification and Baltimore Scheme


**Scope note:** The classification logic below is well established. The exact taxon names, counts, and rank assignments change with each annual release of the International Committee on Taxonomy of Viruses (ICTV) taxonomy, and species names have been renamed to a two-word (binomial) format. Treat specific names and counts as a snapshot, and confirm them against the current ICTV Master Species List before citing them. Genome sizes and mutation rates are approximate and vary by strain and measurement method.

---

### Learning Roadmap and Prerequisites

We need the following building blocks first, because the Baltimore scheme is a question about *how a genome is turned into messenger RNA*. Each has a short refresher.

| Prerequisite | Concise refresher |
| --- | --- |
| **Central dogma** | Information flows from DNA to RNA (**transcription**) to protein (**translation**). Messenger RNA (**mRNA**) is the RNA that ribosomes read to make protein. |
| **Strand polarity and sense** | A nucleic acid strand has a 5′ end and a 3′ end. Two strands pair antiparallel and complementary (A with T in DNA or U in RNA, G with C). The **sense (+)** strand has the same sequence as the mRNA. The **antisense (−)** strand is its complement. |
| **Polymerases** | **DNA-dependent RNA polymerase** copies DNA into RNA. **RNA-dependent RNA polymerase (RdRp)** copies RNA into RNA. **Reverse transcriptase (RT)** copies RNA into DNA. **DNA-dependent DNA polymerase** copies DNA into DNA. Host cells have the first and last. Cells have no RdRp and no RT for their own genomes. |
| **Genome descriptors** | A genome can be DNA or RNA, single-stranded (ss) or double-stranded (ds), linear or circular, one piece or **segmented** (several pieces). |
| **Virion, capsid, envelope** | The **virion** is the infectious particle. The **capsid** is the protein shell. Some virions also have a lipid **envelope**. |
| **Taxonomy basics** | Biologists group organisms into nested ranks (for example genus, family, order). A **species** is the basic unit. Names of taxa are italicized. |
| **Homology** | Shared features inherited from a common ancestor. Classification by **evolutionary relationship** looks for homologous genes or protein folds. Classification by **function** or **appearance** does not require shared ancestry. |

**Checkpoint (before continuing):** Can you state, in your own words, why a cell never needs RdRp or reverse transcriptase for its own genome, while some viruses must supply or encode them? If not, reread the polymerase row. That gap in the host's toolkit is the reason the Baltimore scheme has seven classes rather than two.

---

### Concrete Starting Point: Three Genomes, One Problem

Start with specific viruses, then extract the principle.

**Example:**

1. **Herpes simplex virus** carries a linear dsDNA genome of about 152 kb. After entering the nucleus, the host RNA polymerase can already read it, so the problem is easy.
2. **Poliovirus** carries a single RNA strand of about 7.5 kb that has the same sense as mRNA. Once released into the cytoplasm it can be translated immediately, but the cell has no enzyme that can copy it, so the virus must make its own RdRp first.
3. **Influenza A virus** carries eight RNA segments that are antisense to mRNA. A naked genome segment cannot be translated, and the cell has no RdRp, so the virion must carry its own RdRp inside the particle.

**Observed pattern (well established):** The same task, producing mRNA, requires completely different strategies depending on the genome. A classification built on this problem groups viruses by *replication strategy*, which is what David Baltimore proposed in 1971.

**Questions this raises:**

1. How many distinct strategies exist for making mRNA from the possible genome types?
2. What enzymes does each strategy require, and does the virion bring them or the cell supply them?
3. How does this functional scheme relate to evolutionary classification by ICTV?
4. What does the scheme *not* tell you?

These questions organize the rest of this reference.

---

### Core Principle: Why Classify Viruses?

**Key Points**

- Viruses do not share a single common ancestor and have no universal gene (such as the ribosomal RNA gene used for cellular life), so no single "tree of viruses" exists. Classification therefore combines several systems with different goals.
- **Practical systems** group viruses by host, disease, tissue, or transmission route (for example "bacteriophages," "hepatitis viruses," "arboviruses"). They are useful in clinical and epidemiological work and are not evolutionary.
- **Morphological and chemical systems** (such as the Lwoff–Horne–Tournier scheme) use genome type, capsid symmetry, presence of an envelope, and capsid size.
- **The Baltimore scheme** groups viruses by genome type and mRNA-production strategy. It is functional, and it is the standard teaching framework for replication.
- **ICTV taxonomy** is the official, hierarchical, evolution-oriented system that assigns each virus species to ranks from species up to realm.
- The Baltimore scheme and ICTV taxonomy answer different questions and often disagree about grouping.

**Comparison of classification approaches**

| Approach | Criteria | Strength | Limitation |
| --- | --- | --- | --- |
| Host or disease based | Host organism, symptoms, tissue, transmission | Directly useful in clinical and public health settings | Unrelated viruses can cause similar disease, and related viruses can cause different disease |
| Morphology based (Lwoff–Horne–Tournier, 1962) | Nucleic acid type, capsid symmetry, envelope, capsomere number | Can be applied from electron microscopy and chemistry | Does not capture replication or evolutionary history |
| **Baltimore (1971)** | **Genome type and route to mRNA** | **Predicts required enzymes, replication site, and mutation behavior** | **Not a phylogeny, and some groups mix distantly related viruses** |
| **ICTV taxonomy** | **Sequence, conserved proteins (for example the capsid fold or polymerase), genome organization, host** | **Evolutionary, hierarchical, officially maintained** | **Requires sequence data and is revised yearly** |

---

### Foundations of Modern Classification

#### Early efforts

- Early virus groups were defined by filterability, disease, and host range.
- The **Lwoff–Horne–Tournier (LHT) system** (1962) introduced a hierarchical scheme based on the nucleic acid type, capsid symmetry (helical or icosahedral), presence of an envelope, and capsid dimensions. It brought chemistry and structure into classification.
- Discoveries in the 1950s and 1960s showed that virus genomes could be RNA (for example tobacco mosaic virus RNA is infectious by itself) and that RNA viruses replicated through unexpected steps.

#### The Baltimore insight

David Baltimore noticed that all viruses must produce mRNA that the host ribosome can read, and that the genome type determines the route. He defined mRNA as the (+) sense strand and placed every virus relative to it. The discovery of reverse transcriptase (by Howard Temin and by Baltimore, 1970) added the classes in which RNA is copied back into DNA. Baltimore shared the 1975 Nobel Prize in Physiology or Medicine with Renato Dulbecco and Howard Temin for work on tumor viruses and the genetic material.

**Key Points**

- The **hub** of the scheme is mRNA of (+) sense.
- Every virus must reach that hub, and each class is one path.
- Seven classes (numbered with Roman numerals I through VII) are in common use.

---

### The Seven Baltimore Classes

(Baltimore Scheme diagram follows.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" width="900" height="480" role="img">
<title>Baltimore Scheme: All Roads Lead to mRNA (svg_diagram)</title>
<rect x="0" y="0" width="900" height="480" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Baltimore Scheme: All Roads Lead to mRNA (svg_diagram)</text>
<rect x="20" y="70" width="270" height="50" rx="8" fill="#d8e8fb" stroke="#555555" />
<text x="155" y="91" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Class I: dsDNA</text>
<text x="155" y="109" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">DNA-dependent RNA pol transcribes</text>
<rect x="20" y="150" width="270" height="50" rx="8" fill="#d8e8fb" stroke="#555555" />
<text x="155" y="171" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Class II: ssDNA</text>
<text x="155" y="189" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">dsDNA intermediate, then transcription</text>
<rect x="20" y="230" width="270" height="50" rx="8" fill="#e3f3d9" stroke="#555555" />
<text x="155" y="251" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Class VII: dsDNA-RT</text>
<text x="155" y="269" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">RNA to DNA by RT; cccDNA transcribed</text>
<rect x="20" y="310" width="270" height="50" rx="8" fill="#e3f3d9" stroke="#555555" />
<text x="155" y="331" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Class VI: ssRNA-RT</text>
<text x="155" y="349" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">RT makes DNA; provirus transcribed</text>
<rect x="610" y="110" width="270" height="50" rx="8" fill="#fde8d0" stroke="#555555" />
<text x="745" y="131" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Class III: dsRNA</text>
<text x="745" y="149" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">RdRp transcribes from dsRNA template</text>
<rect x="610" y="210" width="270" height="50" rx="8" fill="#fde8d0" stroke="#555555" />
<text x="745" y="231" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Class IV: (+)ssRNA</text>
<text x="745" y="249" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Genome itself acts as mRNA</text>
<rect x="610" y="310" width="270" height="50" rx="8" fill="#fde8d0" stroke="#555555" />
<text x="745" y="331" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Class V: (-)ssRNA</text>
<text x="745" y="349" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">RdRp copies (-) genome into mRNA</text>
<rect x="380" y="250" width="140" height="60" rx="10" fill="#ffffff" stroke="#111111" stroke-width="2.5" />
<text x="450" y="276" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">mRNA</text>
<text x="450" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">(+ sense)</text>
<line x1="290" y1="95" x2="378" y2="258" stroke="#333333" stroke-width="2" marker-end="url(#bal)" />
<line x1="290" y1="175" x2="378" y2="272" stroke="#333333" stroke-width="2" marker-end="url(#bal)" />
<line x1="290" y1="255" x2="378" y2="288" stroke="#333333" stroke-width="2" marker-end="url(#bal)" />
<line x1="290" y1="335" x2="378" y2="302" stroke="#333333" stroke-width="2" marker-end="url(#bal)" />
<line x1="610" y1="135" x2="522" y2="262" stroke="#333333" stroke-width="2" marker-end="url(#bal)" />
<line x1="610" y1="235" x2="522" y2="280" stroke="#333333" stroke-width="2" marker-end="url(#bal)" />
<line x1="610" y1="335" x2="522" y2="298" stroke="#333333" stroke-width="2" marker-end="url(#bal)" />
<line x1="450" y1="310" x2="450" y2="383" stroke="#333333" stroke-width="2" marker-end="url(#bal)" />
<text x="462" y="350" font-family="sans-serif" font-size="11" fill="#111111">translation</text>
<rect x="380" y="385" width="140" height="40" rx="8" fill="#eeeeee" stroke="#555555" />
<text x="450" y="410" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Viral proteins</text>
<rect x="190" y="447" width="12" height="12" fill="#d8e8fb" stroke="#555555" />
<text x="208" y="458" font-family="sans-serif" font-size="12" fill="#111111">DNA genome</text>
<rect x="340" y="447" width="12" height="12" fill="#fde8d0" stroke="#555555" />
<text x="358" y="458" font-family="sans-serif" font-size="12" fill="#111111">RNA genome</text>
<rect x="490" y="447" width="12" height="12" fill="#e3f3d9" stroke="#555555" />
<text x="508" y="458" font-family="sans-serif" font-size="12" fill="#111111">Reverse transcription step</text>
</svg>

#### Summary table

| Class | Genome | Route to mRNA | Genome infectious alone? | Replication site (typical) | Representative viruses |
| --- | --- | --- | --- | --- | --- |
| **I** | dsDNA | Transcription of the DNA | Usually yes (exception: poxviruses) | Nucleus (exception: poxviruses and some giant viruses, which replicate in the cytoplasm) | Herpesviruses, adenoviruses, papillomaviruses, poxviruses, tailed bacteriophages |
| **II** | ssDNA | Convert to dsDNA, then transcribe | Yes | Nucleus (eukaryotic viruses) | Parvoviruses, circoviruses, anelloviruses, geminiviruses, phage ΦX174 and M13 |
| **III** | dsRNA | Viral RdRp transcribes the (−) strand of the dsRNA | No | Cytoplasm, inside the capsid core | Rotaviruses, reoviruses, birnaviruses, phage Φ6 |
| **IV** | (+)ssRNA | Genome is mRNA, translated directly | Yes | Cytoplasm | Picornaviruses, coronaviruses, flaviviruses, togaviruses, noroviruses, TMV, phage MS2 |
| **V** | (−)ssRNA | RdRp in the virion copies the genome into mRNA | No | Cytoplasm (nucleus for influenza viruses) | Influenza viruses, paramyxoviruses, rhabdoviruses, filoviruses, bunyaviruses, arenaviruses |
| **VI** | ssRNA-RT | RNA is reverse-transcribed to DNA, integrated, then transcribed | RNA alone is not; the integrated DNA is | Nucleus (integrated provirus) | HIV-1, HTLV-1, Rous sarcoma virus |
| **VII** | dsDNA-RT | Nuclear DNA is transcribed into RNA, which is reverse-transcribed into new genomes | The DNA form can be | Nucleus (transcription), capsid (reverse transcription) | Hepatitis B virus, cauliflower mosaic virus |

#### Class I: dsDNA viruses

**Strategy:** The genome is a dsDNA that looks like a cellular genome, so the host DNA-dependent RNA polymerase can transcribe it (in the nucleus for most animal viruses). Large dsDNA viruses encode many of their own replication and transcription enzymes and often regulate gene expression in temporal waves (immediate-early, early, late).

**Example:** Herpes simplex virus enters the nucleus, where host RNA polymerase II, helped by viral transcription factors, transcribes the genome in a regulated cascade.

**Exceptions to remember:**

- **Poxviruses** (for example vaccinia) replicate in the cytoplasm and package their own transcription machinery (including a DNA-dependent RNA polymerase) in the virion. Their naked DNA is therefore not infectious on its own.
- Many bacteriophages and archaeal viruses belong here, with a wide range of lifestyles.
- Some giant viruses (such as mimiviruses) have genomes of over a megabase and replicate in cytoplasmic "viral factories."

#### Class II: ssDNA viruses

**Strategy:** The ssDNA genome is first converted into a dsDNA **replicative form (RF)** by host DNA polymerase. The RF is transcribed by host RNA polymerase and replicated by **rolling-circle replication** (circular genomes) or hairpin-primed replication (parvoviruses). Viral initiator proteins (Rep proteins with endonuclease activity) nick the DNA to start replication.

**Example:** Adeno-associated virus and other parvoviruses have a linear ssDNA genome of about 5 kb with hairpin ends that prime second-strand synthesis. Phage M13 has a circular ssDNA genome and forms filamentous particles.

**Note:** The ssDNA strand packaged into the virion is not always (+). Some viruses package mostly one polarity and others package both.

#### Class III: dsRNA viruses

**Strategy:** Cells do not have RdRp and a long dsRNA is a trigger of antiviral defenses, so these viruses keep their genome inside a protein core. The virion contains an **RdRp** that transcribes the dsRNA *within the core* and extrudes capped mRNA. Genomes are usually **segmented** (for example 10–12 segments in rotaviruses and orbiviruses, 3 in phage Φ6, 2 in birnaviruses).

**Example:** Rotavirus particles carry 11 dsRNA segments inside a multilayered capsid. The inner layers remain intact and the viral polymerase makes mRNA inside them.

**Key idea:** Transcription is "conservative" in the sense that the parental dsRNA is retained in the core and is used repeatedly as a template.

#### Class IV: (+)ssRNA viruses

**Strategy:** The genome has the same sense as mRNA, so ribosomes translate it directly after entry. Translation produces the viral RdRp, which then copies the genome into a (−) strand intermediate and from it makes many (+) strands. Strategies to express many proteins from one RNA include:

- **A single polyprotein** that is cleaved by viral proteases (picornaviruses, flaviviruses).
- **Subgenomic mRNAs** made from the (−) strand intermediate (coronaviruses, togaviruses, TMV).
- **Ribosomal frameshifting and readthrough** to produce additional proteins.

**Example:** Poliovirus RNA (about 7.5 kb) has a 5′ terminal protein (VPg) and an internal ribosome entry site (IRES). It is translated as one polyprotein of about 2,200 amino acids that is processed into capsid proteins and replication proteins.

**Key idea:** Purified genomic RNA of most (+) viruses is itself infectious when introduced into a permissive cell. (Experiments with TMV RNA in the 1950s and poliovirus RNA in the same era demonstrated this.)

#### Class V: (−)ssRNA viruses

**Strategy:** The genome is complementary to mRNA, so it cannot be translated. The virion carries an **RdRp (the "L" protein or polymerase complex)** bound to the genome, which is coated with nucleoprotein as a ribonucleoprotein complex. After entry the RdRp transcribes mRNAs; later it makes full-length (+) antigenomes as templates for new genomes.

- **Non-segmented** (order *Mononegavirales*: rabies, measles, Ebola): genes are in sequence, and transcription proceeds from a single promoter, with transcript abundance decreasing along the genome.
- **Segmented** (influenza A virus with 8 segments, bunyaviruses with 3): each segment is a separate transcription unit.
- **Ambisense** (arenaviruses, some bunyaviruses): parts of a segment encode proteins in both the genome sense and the antigenome sense. These are placed in Class V by convention.

**Example:** Influenza A virus is unusual among RNA viruses because it replicates in the **nucleus** and uses short capped fragments "snatched" from host pre-mRNAs to prime viral mRNA synthesis.

#### Class VI: ssRNA-RT viruses (retroviruses)

**Strategy:** The virion carries **two copies** of (+)ssRNA (a diploid genome) and the enzymes **reverse transcriptase, integrase, and protease**. After entry, RT copies the RNA into dsDNA, integrase inserts it into the host genome as a **provirus**, and host RNA polymerase II transcribes the provirus into mRNA and new genomic RNA.

**Key point:** Although the genome has mRNA sense, it is *not* translated at the start of infection. Reverse transcription and integration come first, which is why these viruses are separated from Class IV.

**Example:** HIV-1 (about 9.2 kb) has nine genes that produce about 15 proteins after proteolytic processing and splicing. Integration into the host genome makes the infection effectively permanent in the cell and its descendants.

#### Class VII: dsDNA-RT viruses (pararetroviruses)

**Strategy:** The virion contains a partly double-stranded circular DNA genome. After entry it is repaired into covalently closed circular DNA (**cccDNA**) in the nucleus. Host RNA polymerase II transcribes the cccDNA, including a longer-than-genome **pregenomic RNA (pgRNA)**. The pgRNA is packaged into new capsids and is **reverse-transcribed back into DNA inside the capsid**.

**Example:** Hepatitis B virus (about 3.2 kb) uses this mechanism. The reverse transcriptase is the viral P protein.

**Contrast with Class VI:** In retroviruses the virion carries RNA and the DNA form is integrated. In pararetroviruses the virion carries DNA and reverse transcription takes place late, during assembly. Integration is not a required step.

#### Decision tree for assigning a Baltimore class

```mermaid
flowchart TD
    A["Genome nucleic acid?"] --> B["DNA"]
    A --> C["RNA"]
    B --> D["Single- or double-stranded?"]
    D --> E["dsDNA"]
    D --> F["ssDNA"]
    E --> G["Reverse transcriptase step in the life cycle?"]
    G --> H["No: Class I"]
    G --> I["Yes: Class VII"]
    F --> J["Class II"]
    C --> K["Reverse transcriptase step in the life cycle?"]
    K --> L["Yes: Class VI"]
    K --> M["No: single- or double-stranded?"]
    M --> N["dsRNA: Class III"]
    M --> O["ssRNA: sense relative to mRNA?"]
    O --> P["Plus sense: Class IV"]
    O --> Q["Minus sense or ambisense: Class V"]
```

#### Worked classification examples

**Example 1:** A virus has a genome of about 11 kb of single-stranded RNA. Purified RNA is infectious when transfected into cells. The virion contains no polymerase. No DNA intermediate is detected.

**Output:** The infectious naked RNA implies it is directly translatable (+ sense). With no RT step it is **Class IV**.

**Example 2:** A virus has a 12-segment genome of double-stranded RNA enclosed in a multilayered capsid. Purified RNA is not infectious. The virion has RNA polymerase activity.

**Output:** dsRNA with no RT step is **Class III**.

**Example 3:** A virus has an enveloped particle containing two copies of ssRNA, and the infected cell contains viral DNA integrated into its chromosomes. The virion contains a polymerase that can use RNA as a template to make DNA.

**Output:** RNA genome with an RT step is **Class VI**.

**Example 4 (strand logic):** A (−) genome fragment is written 3′-UACGGAUC-5′. The mRNA is its complement read in the 5′ to 3′ direction.

$$\text{genome (−): } 3'\text{-UACGGAUC-}5' \;\longrightarrow\; \text{mRNA (+): } 5'\text{-AUGCCUAG-}3'$$

**Output:** The mRNA is the reverse complement, and it contains the start codon AUG at its 5′ end. This is a toy sequence for illustrating polarity.

---

### ICTV Taxonomy

#### Rank structure

ICTV uses a hierarchy of ranks that are similar to the Linnaean ranks used for cellular organisms. Ranks are identified by standard suffixes in the Latinized taxon name.

| Rank | Suffix | Example (suffix visible) |
| --- | --- | --- |
| Realm | *-viria* | Ribo**viria** |
| Subrealm | *-vira* | (rarely used) |
| Kingdom | *-virae* | Orthorna**virae** |
| Subkingdom | *-virites* | (rarely used) |
| Phylum | *-viricota* | Pisu**viricota** |
| Subphylum | *-viricotina* | (used in some phyla) |
| Class | *-viricetes* | Pisoni**viricetes** |
| Subclass | *-viricetidae* | (rarely used) |
| Order | *-virales* | Nido**virales** |
| Suborder | *-virineae* | Cornidovi**rineae** |
| Family | *-viridae* | Corona**viridae** |
| Subfamily | *-virinae* | Orthocorona**virinae** |
| Genus | *-virus* | Beta**coronavirus** |
| Subgenus | *-virus* | Sarbeco**virus** |
| Species | binomial | *Genus epithet* |

The eight principal ranks are realm, kingdom, phylum, class, order, family, genus, and species. The rest are optional intermediate ranks used only when needed.

**Example lineage (SARS-CoV-2):** Realm *Riboviria*, kingdom *Orthornavirae*, phylum *Pisuviricota*, class *Pisoniviricetes*, order *Nidovirales*, family *Coronaviridae*, genus *Betacoronavirus*, subgenus *Sarbecovirus*. The species epithet reflects the binomial naming system, and some species names have been revised, so confirm the exact current species name in the ICTV Master Species List.

```mermaid
flowchart LR
    A["Realm: Riboviria"] --> B["Kingdom: Orthornavirae"]
    B --> C["Phylum: Pisuviricota"]
    C --> D["Class: Pisoniviricetes"]
    D --> E["Order: Nidovirales"]
    E --> F["Family: Coronaviridae"]
    F --> G["Genus: Betacoronavirus"]
    G --> H["Species: binomial name"]
```

#### Nomenclature rules

- **Taxa names** (realm through species) are italicized. The first letter of the name of a taxon is capitalized for ranks above species. Species names use a two-word binomial (genus name plus species epithet), and only the genus part is capitalized.
- **Virus names** (for example, poliovirus, HIV-1, SARS-CoV-2) are *not* italicized and are not the same as species names. Many virus names (isolates, strains) can belong to one species.
- ICTV mandated the **binomial species format** in 2021, and species have been gradually renamed to it.
- **Example of the distinction:** *Escherichia* phage T4 is a virus name, and it belongs to the species *Tequatrovirus T4*.

#### The realms: classification by deep homology

Realms are the highest rank and group viruses by a highly conserved, hallmark gene or protein fold, which is evidence of a shared ancestor.

| Realm | Hallmark feature | Representative members | Baltimore classes found |
| --- | --- | --- | --- |
| ***Riboviria*** | RNA-directed RNA polymerase (kingdom *Orthornavirae*) or reverse transcriptase (kingdom *Pararnavirae*) | Poliovirus, coronaviruses, influenza viruses, rotaviruses; HIV-1, HBV | III, IV, V, VI, VII |
| ***Duplodnaviria*** | HK97-fold major capsid protein and a capsid portal | Tailed bacteriophages, herpesviruses | I |
| ***Monodnaviria*** | Rep endonuclease (HUH superfamily) for rolling-circle replication | Parvoviruses, circoviruses, geminiviruses, papillomaviruses, polyomaviruses | II, and some I |
| ***Varidnaviria*** | Major capsid protein with a vertical double jelly-roll fold | Adenoviruses, poxviruses, giant viruses, PRD1-like phages | I |
| ***Adnaviria*** | Distinctive α-helical capsid protein of filamentous archaeal viruses with A-form DNA | Rudiviruses, lipothrixviruses | I |
| ***Ribozyviria*** | Circular RNA genomes with ribozymes | Hepatitis delta virus and relatives | Does not fit cleanly (see below) |

**Current scale of the taxonomy.** As of the 2025 listing, ICTV taxonomy included 16,213 named species in 3,768 genera, 368 families, 93 orders, 49 classes, 22 phyla, 11 kingdoms, and 7 realms. The March 2026 release (MSL41) reports 17,554 species. These counts grow every year, and the number of realms and kingdoms differs between releases and between sources, so the numbers should be read as a snapshot rather than fixed values. [Unverified] A seventh realm appears in recent listings, and its details are beyond this reference, so consult the ICTV taxonomy browser for its definition and members. [Wikipedia](https://en.wikipedia.org/wiki/Virus_classification)[ictv](https://elliot1.ictv.global/node/3419)

**Key point:** The Baltimore classes cut across realms. All of Baltimore Classes III, IV, V, VI, and VII sit inside *Riboviria*, because RdRp and RT define evolutionary lineages. Class I is spread across at least four realms (*Duplodnaviria*, *Varidnaviria*, *Adnaviria*, and parts of *Monodnaviria*). This shows that Baltimore groups are *functional*, not necessarily monophyletic, for the DNA classes.

#### Species and viruses known only from sequence

- ICTV defines a virus **species** as a monophyletic group of viruses whose properties can be distinguished from those of other species by multiple criteria.
- ICTV now accepts classification of viruses known only from **genome sequence**, such as those discovered by metagenomics (large-scale sequencing of environmental or clinical samples), even when the virus has never been cultured. This expanded the known diversity enormously and means that host and morphology are sometimes inferred rather than observed. [Inference] Because host assignments in such cases are based on indirect evidence (for example, sequence similarity or co-occurrence), they should be treated as provisional.

---

### Relationship Between Baltimore and ICTV

| Feature | Baltimore scheme | ICTV taxonomy |
| --- | --- | --- |
| Basis | Genome type and route to mRNA | Evolutionary relationships and shared characteristics |
| Number of groups | 7 classes | Hundreds of families, thousands of genera, thousands of species |
| Hierarchy | Flat | Nested ranks |
| Official body | None (a conceptual framework) | ICTV |
| Update frequency | Static | Annual releases |
| Best used for | Predicting enzymes, replication strategy, drug targets, vaccine design logic | Formal naming, phylogeny, reporting, databases |

**Cases where the systems appear to conflict**

- **Papillomaviruses and polyomaviruses** have dsDNA genomes (Baltimore Class I), but ICTV places them in the realm *Monodnaviria* alongside ssDNA viruses, based on shared replication proteins.
- **Hepatitis B virus** has a DNA genome (partly double-stranded) yet is in *Riboviria*, because its reverse transcriptase is homologous to retroviral RT.
- **Hepatitis delta virus** has a small circular ssRNA genome that is replicated by a host RNA polymerase and does not obviously match any single Baltimore class. It is classified by ICTV in *Ribozyviria*.
- **Ambisense viruses** (arenaviruses) are assigned to Class V even though part of the genome can be translated directly in the antigenome sense.

---

### Genome Features Across Classes

| Feature | Class I | Class II | Class III | Class IV | Class V | Class VI | Class VII |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Typical size range | ~5 kb to over 2 Mb | ~1.7 to ~10 kb | ~10 to ~30 kb in total across segments | ~3 to ~32 kb | ~10 to ~20 kb (non-segmented, or segmented totals) | ~7 to ~12 kb | ~3 to ~8 kb |
| Segmented? | Rarely | Rarely | Usually | Sometimes (some plant viruses) | Often | No (two copies of one RNA) | No |
| Genome packaged with enzymes? | Poxviruses and some others | Rarely | RdRp | No (usually) | RdRp | RT, integrase, protease | RT/polymerase (P protein) |
| Mutation rate (relative) | Lower | Intermediate to high | High | High | High | High | Intermediate to high |

**Representative genome sizes (approximate)**

| Virus | Class | Genome size |
| --- | --- | --- |
| Porcine circovirus | II | ~1.7 kb |
| Hepatitis B virus | VII | ~3.2 kb |
| Phage MS2 | IV | ~3.6 kb |
| Poliovirus | IV | ~7.5 kb |
| HIV-1 | VI | ~9.2 kb |
| Influenza A virus | V | ~13.5 kb (8 segments) |
| SARS-CoV-2 | IV | ~29.9 kb |
| Herpes simplex virus 1 | I | ~152 kb |
| Phage T4 | I | ~169 kb |
| Mimivirus | I | ~1.2 Mb |
| Pandoravirus | I | ~2.5 Mb |

---

### Classes and Mutation: Why Genome Type Matters

**Key Points**

- Cellular DNA polymerases usually include proofreading (a 3′ to 5′ exonuclease), and DNA viruses that use them (or similar viral enzymes) have lower error rates.
- Most viral RdRps and reverse transcriptases lack proofreading, and RNA viruses therefore tend to have error rates orders of magnitude higher. Coronaviruses are a notable exception because they encode an exonuclease (nsp14) that corrects some replication errors.
- High mutation rates allow rapid adaptation (antigenic drift, drug resistance) and limit the maximum genome size that can be maintained.
- Reported substitution rates are on the order of $10^{-6}$ to $10^{-4}$ per nucleotide per replication cycle for many RNA viruses, and about $10^{-8}$ to $10^{-6}$ for many DNA viruses. These are approximate ranges that depend on the virus and the measurement method.

#### Expected mutations per genome

If the per-nucleotide error rate is $\mu$ and the genome length is $L$ nucleotides, the expected number of new mutations per genome copy is:

$$\bar{m} = \mu L$$

**Worked example (illustrative):** For an RNA virus with $\mu = 10^{-5}$ and $L = 10{,}000$:

$$\bar{m} = 10^{-5} \times 10^{4} = 0.1$$

For a DNA virus with $\mu = 10^{-8}$ and $L = 150{,}000$:

$$\bar{m} = 10^{-8} \times 1.5\times10^{5} = 0.0015$$

**Output:** The RNA virus makes about one mutation in every ten genome copies, whereas the large DNA virus makes about one mutation per several hundred copies. The RNA virus has a much more diverse progeny population (a "quasispecies"), even though its genome is much shorter.

#### Error threshold (conceptual model)

In a simple model of replication (Eigen's quasispecies theory), information is maintained across generations only if the genome length stays below a limit set by fidelity. If $q$ is the per-nucleotide copying fidelity ($1-q=\mu$) and $\sigma$ is the selective superiority of the best sequence over the average of the others, then:

$$L_{\max} \approx \frac{\ln \sigma}{1-q} = \frac{\ln \sigma}{\mu}$$

**Worked example (illustrative):** With $\sigma = 10$ and $\mu = 10^{-4}$:

$$L_{\max} \approx \frac{\ln 10}{10^{-4}} \approx 23{,}000 \text{ nt}$$

**Output:** About 23 kb. [Inference] This simplified model offers an order-of-magnitude intuition for why RNA genomes without proofreading remain in the range of roughly 10 to 30 kb, and why the proofreading exonuclease of coronaviruses is often discussed in connection with their unusually large RNA genomes. It does not prove that error correction is the sole constraint, and real populations deviate from the model's assumptions.

#### Coding capacity

An average protein of about 330 amino acids needs about 1,000 nucleotides ($330 \times 3 = 990$), so a rough upper estimate for the number of proteins from a non-overlapping genome of length $L$ is:

$$N_{\text{proteins}} \lesssim \frac{L}{1000}$$

**Worked example:** For phage MS2, $L \approx 3{,}569$ nt:

$$N \lesssim \frac{3569}{1000} \approx 3.6$$

MS2 encodes four proteins (maturation protein, coat protein, lysis protein, and replicase subunit), which is slightly above this estimate because some proteins are small and some reading frames overlap. This illustrates the compact, overlapping genes found in small viruses.

---

### Beyond the Baltimore Scheme: Subviral and Non-Viral Agents

The Baltimore scheme requires an mRNA that encodes proteins, so it does not directly apply to agents that do not follow that pattern.

| Agent | Features | Classification note |
| --- | --- | --- |
| **Satellite viruses and satellite nucleic acids** | Depend on a helper virus for replication or packaging | Some are listed by ICTV, often assigned to families by sequence and structure |
| **Viroids** | Small (~250 to 400 nt) circular, non-coding ssRNAs of plants, replicated by host RNA polymerase using a rolling-circle mechanism | Classified by ICTV as viroids (families *Pospiviroidae* and *Avsunviroidae*), and they do not encode protein, so they have no mRNA to place in the scheme |
| **Hepatitis delta virus** | Circular ssRNA with ribozyme activity, requires hepatitis B virus envelope proteins | Realm *Ribozyviria* |
| **Prions** | Infectious misfolded proteins with no nucleic acid genome | Not viruses and not part of ICTV taxonomy |

---

### Practical Applications of Classification

**Key Points**

- **Predicting needed enzymes:** A Class V virus necessarily has a virion-associated RdRp. A Class VI virus necessarily has RT and integrase. These enzymes are drug targets.
- **Antiviral targeting:** Nucleoside analogs often target polymerases specific to a class (for example, RT inhibitors for HIV-1 and HBV, RdRp inhibitors for some RNA viruses, DNA polymerase inhibitors for herpesviruses). [Unverified] Specific approved drugs, indications, and resistance patterns change over time, so confirm them against current clinical sources.
- **Diagnostic design:** Whether the genome is DNA or RNA decides sample processing and assay design (for example, RT-PCR is needed to detect RNA viruses by PCR).
- **Vaccine strategy:** Genetic stability, segmentation (which enables reassortment), and integration all depend on the class and affect vaccine design.
- **Biosafety and decontamination:** Envelope presence, rather than Baltimore class, drives sensitivity to disinfectants.
- **Surveillance and emergence:** Class and segmentation predict the potential for **reassortment** (exchange of segments between co-infecting viruses, as in influenza) and **recombination** (as in coronaviruses and picornaviruses).

---

### Computational Tools

#### Python helper for assigning a Baltimore class

```python
def baltimore_class(nucleic_acid, strands, uses_rt=False, sense=None):
    """
    nucleic_acid: "DNA" or "RNA"
    strands:      "ds" or "ss"
    uses_rt:      True if a reverse transcription step is part of the life cycle
    sense:        for ssRNA without RT: "+", "-", or "ambisense"
    Returns (class_number, short_description).
    """
    na = nucleic_acid.upper()
    st = strands.lower()
    if na == "DNA":
        if st == "ds":
            return ("VII", "dsDNA-RT") if uses_rt else ("I", "dsDNA")
        return ("II", "ssDNA")
    if na == "RNA":
        if st == "ds":
            return ("III", "dsRNA")
        if uses_rt:
            return ("VI", "ssRNA-RT")
        if sense == "+":
            return ("IV", "(+)ssRNA")
        if sense in ("-", "ambisense"):
            return ("V", "(-)ssRNA or ambisense")
        raise ValueError("ssRNA without RT needs sense: '+', '-', or 'ambisense'")
    raise ValueError("nucleic_acid must be 'DNA' or 'RNA'")

tests = [
    ("herpes simplex virus", ("DNA", "ds", False, None)),
    ("parvovirus",           ("DNA", "ss", False, None)),
    ("rotavirus",            ("RNA", "ds", False, None)),
    ("poliovirus",           ("RNA", "ss", False, "+")),
    ("influenza A virus",    ("RNA", "ss", False, "-")),
    ("HIV-1",                ("RNA", "ss", True,  None)),
    ("hepatitis B virus",    ("DNA", "ds", True,  None)),
]
for name, args in tests:
    print(f"{name:22s} -> {baltimore_class(*args)}")
```

[Inference] Based on the logic of the function, the expected output assigns herpes simplex virus to I, parvovirus to II, rotavirus to III, poliovirus to IV, influenza A virus to V, HIV-1 to VI, and hepatitis B virus to VII. The code has not been executed here. Note that the function simplifies several real cases (for example, it treats the double-stranded form of a partly double-stranded genome as "ds"), and it does not capture viroids, satellites, or ICTV rank.

#### Sequence-based classification workflow (conceptual)

1. **Assemble** the viral genome or contigs from sequencing data.
2. **Find open reading frames** and identify hallmark genes (RdRp, RT, major capsid protein fold, Rep endonuclease) by sequence or structure comparison.
3. **Assign a realm** from the hallmark gene, and then lower ranks by phylogeny and pairwise sequence identity thresholds specific to each family or genus.
4. **Infer the Baltimore class** from genome type and organization (for example, a genome encoding an RdRp and no RT is likely Class III, IV, or V, and the genome sense decides which).
5. **Compare with the ICTV Master Species List** and its associated metadata resource to check whether the virus belongs to an existing species or may represent a new one.

---

### Common Misconceptions

- **"The Baltimore scheme is the official taxonomy."** It is a functional framework. Official classification and naming are maintained by ICTV.
- **"Baltimore classes are evolutionary groups."** The RNA classes mostly correspond to the realm *Riboviria*, but Class I (dsDNA) spans several unrelated realms, so the classes are not all monophyletic.
- **"All (+)ssRNA genomes are directly translated at the start of infection."** Retroviral genomes are (+) sense but are reverse-transcribed rather than translated first, so they are Class VI.
- **"DNA viruses all replicate in the nucleus."** Poxviruses and some giant viruses replicate in the cytoplasm, and many bacteriophages replicate in the bacterial cytoplasm, which has no nucleus.
- **"RNA viruses all replicate in the cytoplasm."** Influenza viruses and retroviruses use the nucleus. Hepatitis delta virus also replicates in the nucleus.
- **"A virus genome is either RNA or DNA at all times."** Retroviruses and pararetroviruses alternate between RNA and DNA forms during replication, and (+)ssRNA viruses make (−) intermediates.
- **"Virus names and species names are the same thing."** A species is a taxon (italicized binomial), and viruses (isolates, strains) are the entities within it (not italicized).
- **"Prions and viroids are viruses."** Prions are protein-only agents and are not in virus taxonomy. Viroids are non-coding RNA agents listed separately in ICTV taxonomy.
- **"Seven classes means seven evolutionary origins."** The classes describe replication strategies. Several strategies evolved independently more than once.

---

### Checkpoints

Try to answer before reading the answers.

1. Why is mRNA defined as (+) sense in the Baltimore scheme, and why does this make it a useful hub?
2. A virus has a segmented genome of ssRNA, and the virion contains an RdRp. The purified genome is not infectious. Which class is it?
3. Why are retroviruses (Class VI) not grouped with Class IV even though their genome has mRNA sense?
4. What is the difference between Class VI and Class VII in terms of which nucleic acid the virion carries and when reverse transcription happens?
5. Papillomaviruses have dsDNA genomes. Why does ICTV place them in the same realm as ssDNA viruses?
6. For an RNA virus with $\mu = 2\times10^{-5}$ and $L = 15{,}000$, what is the expected number of mutations per genome copy?

**Checkpoint Answers**

1. mRNA is the molecule that ribosomes read, so every virus must produce it. Defining it as (+) provides a fixed reference. The class of a virus is then determined by the steps needed to get from its genome to (+) mRNA.
2. Segmented ssRNA with a virion-associated RdRp and a non-infectious genome fits **Class V** (negative-sense or ambisense RNA), because a naked genome cannot be translated and a polymerase must be supplied by the virion.
3. In retroviruses, the (+) RNA is not translated at the start of infection. It is reverse-transcribed into DNA, integrated into the host genome, and then transcribed, so the route to mRNA differs from Class IV.
4. In Class VI the virion carries RNA, reverse transcription occurs early (after entry), and the DNA is integrated. In Class VII the virion carries DNA, the DNA is transcribed into a pregenomic RNA, and reverse transcription occurs late, inside new capsids.
5. ICTV groups viruses by shared hallmark features and ancestry. Papillomaviruses share replication-related proteins with the ssDNA viruses of *Monodnaviria*, which suggests a shared evolutionary origin despite the difference in strand number.
6. $\bar{m} = \mu L = 2\times10^{-5} \times 15{,}000 = 0.3$ mutations per genome copy.

---

**Conclusion**

Viruses cannot be classified by a single universal criterion. The Baltimore scheme asks how a genome gets converted into (+) sense mRNA and sorts viruses into seven classes: dsDNA (I), ssDNA (II), dsRNA (III), (+)ssRNA (IV), (−)ssRNA (V), ssRNA with reverse transcription (VI), and dsDNA with reverse transcription (VII). The class predicts required enzymes, replication site, whether the naked genome is infectious, and typical mutation behavior. ICTV taxonomy provides the official, hierarchical, evolution-based system (realm, kingdom, phylum, class, order, family, genus, species) with binomial species names, and it is updated annually. The two systems complement each other. Baltimore classes are functional and sometimes cut across evolutionary groups, while ICTV realms capture deep homology through hallmark genes such as RdRp, reverse transcriptase, and conserved capsid folds. Subviral agents such as viroids and prions fall outside the scheme.

---

**Related Topics**

- ICTV taxonomy rules, the International Code of Virus Classification and Nomenclature, and the Master Species List
- Realm-defining hallmark genes and capsid protein folds
- Replication strategies of each Baltimore class in detail
- Reverse transcription, integration, and retroviral life cycles
- RNA virus polymerases, proofreading, and quasispecies dynamics
- Segmented genomes, reassortment, and recombination
- Metagenomics and virus discovery from sequence data
- Virus structure and capsid symmetry
- Viroids, satellites, hepatitis delta virus, and prions
- Antiviral drug targets by Baltimore class
- Giant viruses and the origin of viruses
- Bacteriophage classification and morphotypes