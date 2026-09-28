## Viral Entry and Assembly

### Definition and Scope

Viral entry and assembly represent the initial and terminal molecular-level stages of the viral replication cycle, respectively: **entry** encompasses the mechanisms by which a virion attaches to and penetrates a susceptible host cell to deliver its genome, while **assembly** encompasses the process by which newly synthesized viral genome copies and structural proteins are organized into complete, structurally mature progeny virions. Together, these stages bookend the intervening replication and gene expression processes and represent major targets for antiviral drug development and vaccine design.

### Viral Entry: Attachment

Viral entry begins with **attachment (adsorption)**, the specific, high-affinity binding interaction between a viral surface protein (an envelope glycoprotein in enveloped viruses, or a capsid surface protein in non-enveloped viruses) and a complementary receptor molecule on the host cell surface. This attachment step is a primary determinant of **viral tropism** — the specific range of host species, tissues, and cell types a given virus is capable of infecting — since productive infection generally requires the presence of an appropriate receptor (and, for many viruses, a coreceptor) on the target cell surface.

#### Receptor Diversity

Host cell receptors exploited by viruses encompass a remarkably diverse range of normal host cell surface molecules, illustrating that viral receptor usage typically represents opportunistic exploitation of existing host cell surface proteins rather than the evolution of dedicated "viral receptors" by the host:

- Cell surface glycoproteins (e.g., CD4 for HIV)
- Chemokine receptors (e.g., CCR5, CXCR4, serving as HIV coreceptors)
- Enzymes (e.g., ACE2, the receptor for SARS-CoV and SARS-CoV-2)
- Adhesion molecules and other structural cell surface proteins

### Mechanisms of Viral Penetration

Following attachment, the virus must penetrate the host cell to deliver its genome into the cytoplasm (or, for many DNA viruses, ultimately into the nucleus). Distinct mechanisms operate depending on whether the virus is enveloped or non-enveloped.

#### Direct Membrane Fusion (Enveloped Viruses)

Some enveloped viruses mediate entry via direct fusion of the viral lipid envelope with the host cell plasma membrane at the cell surface. This process is driven by viral **fusion glycoproteins**, which undergo a substantial, often essentially irreversible, conformational change upon receptor engagement, drawing the viral and host membranes into sufficiently close apposition for lipid bilayer merger to occur, releasing the viral nucleocapsid directly into the host cytoplasm.

#### Receptor-Mediated Endocytosis

Many enveloped and most non-enveloped viruses enter via exploitation of normal host cell endocytic pathways: following receptor engagement, the host plasma membrane invaginates around the bound virion, forming an intracellular vesicle (endosome) that internalizes the virus. Subsequent **endosomal acidification** (a normal feature of host endosomal maturation) frequently serves as a triggering cue for viral membrane fusion (in enveloped viruses) or capsid-mediated membrane disruption/pore formation (in non-enveloped viruses), releasing the viral genome into the cytoplasm — a process termed **endosomal escape**.

#### Direct Injection (Bacteriophages)

As a mechanistically distinct entry strategy characteristic of many bacteriophages rather than animal viruses, tailed phages employ a contractile tail sheath mechanism to mechanically inject the viral genome directly through the host bacterial cell envelope, while the capsid shell itself typically remains outside the host cell — a strategy suited to the rigid bacterial cell wall environment.

### Viral Entry Pathway Comparison

```mermaid
flowchart TD
    A["Virion Attachment to Host Receptor"] --> B{"Entry Strategy"}
    B -->|Enveloped, surface fusion| C["Fusion Glycoprotein Conformational Change"]
    C --> D["Direct Membrane Fusion at Cell Surface"]
    B -->|Endocytosis| E["Receptor-Mediated Endocytosis"]
    E --> F["Endosomal Acidification"]
    F --> G["Fusion or Membrane Disruption within Endosome"]
    B -->|Bacteriophage direct injection| H["Contractile Tail Mechanically Injects Genome"]
    D --> I["Genome/Nucleocapsid Released into Cytoplasm"]
    G --> I
    H --> I
```

### Uncoating

Following penetration, many viruses undergo **uncoating** — disassembly of the capsid structure to release the viral genome in a form accessible for replication and transcription. Uncoating can occur at different cellular locations and timings depending on the virus: some viruses uncoat rapidly and completely upon cytoplasmic entry, while others (particularly certain DNA viruses requiring nuclear genome delivery) maintain partial capsid association during transport to and through the nuclear pore complex, with final uncoating occurring at or within the nucleus.

### Viral Assembly

Following genome replication and viral protein synthesis, newly produced components must be organized into structurally complete progeny virions, a process governed by principles of molecular self-assembly guided by specific protein-protein and protein-nucleic acid interactions.

#### Self-Assembly Principles

Many viral capsids assemble through **self-assembly** — the spontaneous, thermodynamically favorable association of individual capsid protein subunits (capsomeres) into the final capsid structure, driven by the inherent geometric and chemical complementarity of the protein subunits themselves, without requiring an external organizing template in many simpler viral systems. This principle was famously demonstrated experimentally by Heinz Fraenkel-Conrat and Robley Williams in the 1950s, who showed that purified tobacco mosaic virus RNA and coat protein subunits could spontaneously reassemble into infectious virions in vitro, providing foundational evidence that viral structure is fundamentally encoded in the chemical properties of its component molecules.

#### Icosahedral Capsid Assembly

Icosahedral capsids assemble according to well-characterized geometric principles, described by **quasi-equivalence theory** (Caspar and Klug, 1962), which explains how capsid proteins occupying structurally similar but not strictly identical ("quasi-equivalent") positions within the capsid lattice can nonetheless pack into a closed icosahedral shell, accounting for the observed diversity of icosahedral capsid sizes (characterized by a "triangulation number," T) built from a limited number of distinct protein subunit conformations.

#### Genome Packaging

Assembly must incorporate specific, selective packaging of the viral genome into the forming capsid, distinguishing viral genomic nucleic acid from the vast excess of host cell nucleic acids present in the infected cell. This specificity is typically achieved via a **packaging signal** — a specific nucleic acid sequence or structural motif within the viral genome recognized by capsid or packaging-associated proteins, ensuring selective incorporation of full-length viral genome copies (and, in some viral systems, specific mechanisms exist to preferentially exclude defective or truncated genome copies from packaging).

#### Scaffolding Proteins

Some viruses (notably including many tailed bacteriophages and herpesviruses) utilize **scaffolding proteins** — proteins that transiently assist in the correct assembly of the capsid shell but are not themselves incorporated into the final mature virion, being removed (via proteolytic cleavage or physical extraction) at a later maturation stage. This strategy allows for more precise control over capsid assembly geometry than pure self-assembly alone might reliably achieve for certain more complex capsid architectures.

### Assembly Sites Within the Host Cell

Different virus families assemble at characteristically different intracellular locations:

- **Nuclear assembly**: Many DNA viruses (e.g., herpesviruses) assemble capsids within the host cell nucleus, the same location where genome replication occurs
- **Cytoplasmic assembly**: Most RNA viruses, along with some DNA viruses (notably poxviruses), assemble entirely within the cytoplasm, often within specialized **viral factories** or **inclusion bodies** — discrete cytoplasmic regions where viral replication and assembly machinery is concentrated
- **Plasma membrane assembly**: Many enveloped viruses (e.g., HIV, influenza virus) complete assembly at the host cell plasma membrane, with genome-protein complexes associating with membrane regions displaying viral envelope glycoproteins immediately prior to budding

### Viral Assembly and Maturation Pathway

```mermaid
flowchart TD
    A["Viral Genome Replication and Protein Synthesis"] --> B["Capsid Protein Self-Assembly (Capsomere Association)"]
    B --> C{"Assembly Strategy"}
    C -->|Direct self-assembly| D["Genome Packaging via Packaging Signal Recognition"]
    C -->|Scaffolding-assisted| E["Scaffold-Guided Procapsid Formation"]
    E --> F["Scaffold Protein Removal"]
    F --> D
    D --> G["Immature Virion Formed"]
    G --> H{"Maturation Required?"}
    H -->|Yes, e.g., HIV| I["Protease-Mediated Polyprotein Cleavage"]
    I --> J["Mature, Infectious Virion"]
    H -->|No| J
```

### Viral Egress Following Assembly

Assembly is typically followed immediately by egress from the host cell, via mechanisms differing between enveloped and non-enveloped viruses:

- **Budding**: Enveloped virus nucleocapsids associate with host membrane regions displaying viral glycoproteins, with the membrane subsequently enveloping and pinching off around the assembling virion, generally without requiring immediate host cell lysis
- **Lysis**: Non-enveloped viruses (and lytic bacteriophages) typically accumulate within the host cell until cell lysis releases assembled progeny virions

### Icosahedral Capsid Assembly Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
<rect x="0" y="0" width="640" height="280" fill="#ffffff" />
<text x="320" y="22" font-size="16" font-weight="bold" text-anchor="middle" fill="#111827">Capsomere Self-Assembly (svg_diagram)</text>
<g transform="translate(120,150)">
<polygon points="0,-20 17,-10 17,10 0,20 -17,10 -17,-10" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
<text x="0" y="45" font-size="9" text-anchor="middle" fill="#1e3a8a">Free Capsomeres</text>
</g>
<g transform="translate(90,110)">
<polygon points="0,-20 17,-10 17,10 0,20 -17,10 -17,-10" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
</g>
<g transform="translate(150,110)">
<polygon points="0,-20 17,-10 17,10 0,20 -17,10 -17,-10" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
</g>
<line x1="220" y1="150" x2="300" y2="150" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />
<text x="260" y="140" font-size="9" fill="#4b5563">Self-Assembly</text>
<g transform="translate(420,150)">
<polygon points="0,-55 48,-27 48,27 0,55 -48,27 -48,-27" fill="#dcfce7" stroke="#059669" stroke-width="3" />
<polygon points="0,-55 48,-27 0,0" fill="#a7f3d0" stroke="#059669" stroke-width="1" />
<polygon points="48,-27 48,27 0,0" fill="#6ee7b7" stroke="#059669" stroke-width="1" />
<polygon points="48,27 0,55 0,0" fill="#a7f3d0" stroke="#059669" stroke-width="1" />
<text x="0" y="80" font-size="10" text-anchor="middle" fill="#065f46">Complete Icosahedral Capsid</text>
</g>
</svg>

**Key Points**

- Viral tropism is fundamentally determined by receptor (and, for many viruses, coreceptor) availability on candidate host cells at the attachment stage.
- Capsid self-assembly, demonstrated experimentally with tobacco mosaic virus, illustrates that viral structural formation is largely encoded in the chemical and geometric properties of viral protein and nucleic acid components.
- Genome packaging specificity is typically mediated by a packaging signal, distinguishing viral genomic nucleic acid from host cell nucleic acids during assembly.

**Next Steps**

- Virus Structure and Classification (Capsid Architecture, Baltimore System)
- Animal Virus Replication Strategies
- Retroviruses and HIV: Entry via CD4/Coreceptor Binding
- Quasi-Equivalence Theory and Icosahedral Symmetry
- Viral Factories and Cytoplasmic Inclusion Bodies
- Antiviral Drug Targets: Entry and Maturation Inhibitors