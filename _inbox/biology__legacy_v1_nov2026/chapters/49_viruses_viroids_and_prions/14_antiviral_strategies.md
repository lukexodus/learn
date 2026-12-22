## Antiviral Strategies


### Overview and Core Concepts

**Antivirals** are agents that inhibit viral replication, or its pathological consequences, inside an infected host. They differ from two related categories:

| Category | Acts on | Example |
| --- | --- | --- |
| Antiviral drug | Intracellular or host-directed steps of the infection | Acyclovir, oseltamivir, sofosbuvir |
| Virucidal agent | Extracellular virions, by inactivating them on surfaces or in fluids | Alcohol, detergents, bleach, UV light |
| Vaccine | Host immune system, by inducing protective immunity before or after exposure | Measles, influenza, hepatitis B vaccines |

**Why antivirals are difficult to develop.** Viruses are obligate intracellular parasites. They consist of a nucleic acid genome, a protein capsid, and in some cases an envelope. They rely on the host's ribosomes, energy supply, and many host enzymes. Any drug that blocks a host-dependent step risks harming host cells, so the central problem is **selective toxicity**: killing or blocking the virus at concentrations well below those that harm the host.

Selectivity is achieved in several ways:

- Targeting **virus-encoded enzymes** with no host counterpart, such as HIV reverse transcriptase, viral proteases, and influenza neuraminidase.
- Using **prodrugs activated preferentially in infected cells**, such as acyclovir, which depends on the herpesviral thymidine kinase for its first phosphorylation.
- Exploiting **differences in substrate preference** between viral and host polymerases, since many viral polymerases incorporate nucleoside analogs more readily than host polymerases do.
- Targeting a **host factor that the virus depends on but the host tolerates losing**, such as the CCR5 co-receptor.

**Therapeutic goals.** An antiviral strategy is chosen according to what outcome is achievable for a given virus:

| Goal | Description | Typical examples |
| --- | --- | --- |
| Treat acute infection | Shorten illness and reduce severity or complications; effectiveness usually depends on starting early, close to peak viral replication | Influenza, SARS-CoV-2, herpes zoster |
| Suppress chronic infection | Keep viral load low or undetectable to stop disease progression and transmission; therapy is usually long-term | HIV, hepatitis B virus (HBV) |
| Cure | Eliminate the virus after a finite course | Hepatitis C virus (HCV) |
| Prophylaxis | Prevent infection or disease in people at risk, before or after exposure | HIV pre-exposure prophylaxis, CMV prophylaxis in transplant recipients |
| Reduce onward transmission | Lower infectiousness of the treated person | Sustained HIV suppression |

Most antivirals are **virustatic**: they suppress replication but do not eliminate virus that is latent or integrated. HCV is the major exception, because it has no stable nuclear reservoir, so a finite direct-acting regimen can produce a sustained virologic response (SVR) that is considered a cure.

### Classification of Strategies

| Strategy | Principle | Representative examples | Main advantage | Main limitation |
| --- | --- | --- | --- | --- |
| Direct-acting antivirals (DAAs) | Inhibit a virus-encoded protein or a viral process | Nucleoside analogs, protease inhibitors, integrase inhibitors, neuraminidase inhibitors | High potency and selectivity | Narrow spectrum; resistance can arise from a few mutations |
| Host-targeting antivirals (HTAs) | Inhibit a host factor the virus needs | Maraviroc (CCR5), bulevirtide (NTCP) | Higher genetic barrier; potential broad spectrum | Risk of host toxicity; host factors may be redundant |
| Immunomodulators | Augment innate or adaptive antiviral responses | Interferon-α, TLR7 agonist imiquimod | Act on multiple steps | Systemic side effects; variable efficacy |
| Passive immunotherapy | Supply preformed antibodies | Palivizumab, nirsevimab, Ebola monoclonal antibodies, rabies immune globulin | Rapid protection; no need for host immune activation | Strain-specific escape; cost; short half-life for older products |
| Cell therapy | Transfer virus-specific T cells | Virus-specific T cells for EBV, CMV, adenovirus in transplant recipients | Restores immunity in immunocompromised hosts | Complex manufacturing and access |
| Nucleic-acid-based agents | Antisense oligonucleotides, siRNA, gene editing against viral RNA or DNA | Antisense and siRNA candidates for HBV (investigational) | Programmable and sequence-specific | Delivery, durability, off-target effects |
| Prophylaxis | Prevent infection or disease | Pre- and post-exposure prophylaxis; vaccines | Prevents disease and transmission | Requires identification of those at risk |

### Viral Life Cycle as a Target Map

A **viral replication cycle** typically comprises attachment to a host receptor, entry or fusion, uncoating, genome replication and transcription, translation and polyprotein processing, assembly and maturation, and release. Each step offers potential drug targets, and many antiviral classes are named for the step they block.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img" aria-label="Seven stages of a generic viral replication cycle with representative antiviral drugs that act at each stage">
<title>Viral Life Cycle and Antiviral Targets (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Viral Life Cycle and Antiviral Targets (svg_diagram)</text>
<rect x="16" y="48" width="112" height="62" rx="8" fill="#e8f1fb" stroke="#2f5d8a" />
<text x="72" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">1. Attachment</text>
<text x="72" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">and Binding</text>
<rect x="142" y="48" width="112" height="62" rx="8" fill="#e6f4ea" stroke="#2e7d4f" />
<text x="198" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">2. Entry and</text>
<text x="198" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Fusion</text>
<rect x="268" y="48" width="112" height="62" rx="8" fill="#fff6dd" stroke="#a67c00" />
<text x="324" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">3. Uncoating</text>
<text x="324" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">(capsid)</text>
<rect x="394" y="48" width="112" height="62" rx="8" fill="#fde9d9" stroke="#b5561b" />
<text x="450" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">4. Genome Copy</text>
<text x="450" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">and Integration</text>
<rect x="520" y="48" width="112" height="62" rx="8" fill="#f9e0e6" stroke="#a02a4a" />
<text x="576" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">5. Translation</text>
<text x="576" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">and Processing</text>
<rect x="646" y="48" width="112" height="62" rx="8" fill="#ece6f7" stroke="#5b3f8f" />
<text x="702" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">6. Assembly</text>
<text x="702" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">and Maturation</text>
<rect x="772" y="48" width="112" height="62" rx="8" fill="#e0f2f1" stroke="#1f7a74" />
<text x="828" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">7. Release</text>
<text x="828" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">and Spread</text>
<line x1="129" y1="79" x2="141" y2="79" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="255" y1="79" x2="267" y2="79" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="381" y1="79" x2="393" y2="79" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="507" y1="79" x2="519" y2="79" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="633" y1="79" x2="645" y2="79" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="759" y1="79" x2="771" y2="79" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="72" y1="111" x2="72" y2="134" stroke="#666666" stroke-width="1" stroke-dasharray="3,3" />
<line x1="198" y1="111" x2="198" y2="134" stroke="#666666" stroke-width="1" stroke-dasharray="3,3" />
<line x1="324" y1="111" x2="324" y2="134" stroke="#666666" stroke-width="1" stroke-dasharray="3,3" />
<line x1="450" y1="111" x2="450" y2="134" stroke="#666666" stroke-width="1" stroke-dasharray="3,3" />
<line x1="576" y1="111" x2="576" y2="134" stroke="#666666" stroke-width="1" stroke-dasharray="3,3" />
<line x1="702" y1="111" x2="702" y2="134" stroke="#666666" stroke-width="1" stroke-dasharray="3,3" />
<line x1="828" y1="111" x2="828" y2="134" stroke="#666666" stroke-width="1" stroke-dasharray="3,3" />
<rect x="16" y="135" width="112" height="170" rx="6" fill="#f7f9fc" stroke="#2f5d8a" />
<text x="72" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">maraviroc (CCR5)</text>
<text x="72" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">fostemsavir</text>
<text x="72" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">ibalizumab (CD4)</text>
<text x="72" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">bulevirtide (NTCP)</text>
<rect x="142" y="135" width="112" height="170" rx="6" fill="#f6fbf8" stroke="#2e7d4f" />
<text x="198" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">enfuvirtide (gp41)</text>
<text x="198" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">palivizumab</text>
<text x="198" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">nirsevimab</text>
<text x="198" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">clesrovimab</text>
<text x="198" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">Ebola mAbs (GP)</text>
<rect x="268" y="135" width="112" height="170" rx="6" fill="#fffcf2" stroke="#a67c00" />
<text x="324" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">amantadine (M2)</text>
<text x="324" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">rimantadine (M2)</text>
<text x="324" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">lenacapavir (HIV)</text>
<text x="324" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">pocapavir*</text>
<text x="324" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">pleconaril*</text>
<rect x="394" y="135" width="112" height="170" rx="6" fill="#fef6ef" stroke="#b5561b" />
<text x="450" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">acyclovir</text>
<text x="450" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">tenofovir</text>
<text x="450" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">entecavir</text>
<text x="450" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">sofosbuvir</text>
<text x="450" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">remdesivir</text>
<text x="450" y="231" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">molnupiravir</text>
<text x="450" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">NNRTIs</text>
<text x="450" y="261" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">INSTIs (integrase)</text>
<text x="450" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">baloxavir (PA)</text>
<rect x="520" y="135" width="112" height="170" rx="6" fill="#fdf5f7" stroke="#a02a4a" />
<text x="576" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">nirmatrelvir (3CL)</text>
<text x="576" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">ensitrelvir (3CL)</text>
<text x="576" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">darunavir (HIV PR)</text>
<text x="576" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">glecaprevir (NS3)</text>
<text x="576" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">velpatasvir (NS5A)</text>
<text x="576" y="231" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">siRNA, antisense*</text>
<rect x="646" y="135" width="112" height="170" rx="6" fill="#f8f5fc" stroke="#5b3f8f" />
<text x="702" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">lenacapavir (HIV)</text>
<text x="702" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">letermovir (CMV)</text>
<text x="702" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">HBV capsid</text>
<text x="702" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">modulators*</text>
<text x="702" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">maturation</text>
<text x="702" y="231" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">inhibitors*</text>
<rect x="772" y="135" width="112" height="170" rx="6" fill="#f3fbfa" stroke="#1f7a74" />
<text x="828" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">oseltamivir (NA)</text>
<text x="828" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">zanamivir (NA)</text>
<text x="828" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">peramivir (NA)</text>
<text x="828" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#111111">tecovirimat (VP37)</text>

<text x="450" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Host-directed approaches (interferons, TLR agonists, immunoglobulins) act alongside or across these stages.</text>

<text x="450" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#333333`">* investigational or limited availability. Lists are representative, not exhaustive. Drugs apply only to the viruses indicated or listed in the text.</text>

<text x="450" y="377" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#333333`">Abbreviations: NNRTI, non-nucleoside reverse transcriptase inhibitor; INSTI, integrase strand transfer inhibitor; NA, neuraminidase.</text>

</svg>

**Key Points**

- Many drug classes are defined by target. They are named for the viral protein they inhibit (protease inhibitors, integrase inhibitors) or for the chemical mechanism (nucleoside analogs).
- The same step can be targeted in different viruses by drugs with unrelated structures, because the viral enzymes are not homologous. For example, HIV protease is an aspartyl protease, while the SARS-CoV-2 main protease is a cysteine protease.

### Direct-Acting Antiviral Mechanisms

#### Entry Inhibitors

Entry inhibitors block attachment, co-receptor binding, or membrane fusion.

- **CCR5 antagonist (maraviroc):** An allosteric ligand of the host co-receptor CCR5. It is active only against HIV-1 strains that use CCR5 (R5-tropic). Viral tropism must be tested before use, because CXCR4-using strains are not inhibited.
- **Fusion inhibitor (enfuvirtide):** A peptide mimicking part of the HIV-1 gp41 heptad repeat region that prevents formation of the six-helix bundle required for membrane fusion. It is given by subcutaneous injection.
- **Attachment inhibitor (fostemsavir):** An oral prodrug of temsavir, which binds HIV-1 gp120 and prevents attachment to CD4. It is used mainly in heavily treatment-experienced patients.
- **Post-attachment inhibitor (ibalizumab):** A monoclonal antibody that binds domain 2 of the host CD4 receptor and blocks the conformational changes needed for entry without blocking gp120 binding.
- **Bulevirtide:** A lipopeptide that blocks the sodium taurocholate cotransporting polypeptide (NTCP), the entry receptor for hepatitis B and hepatitis D viruses. It is approved in the European Union for chronic hepatitis D; regulatory status elsewhere may differ.
- **RSV fusion-protein antibodies (palivizumab, nirsevimab, clesrovimab):** Neutralizing antibodies directed at the respiratory syncytial virus F protein. They are used as prophylaxis in infants rather than as treatment of established disease.

#### Capsid-Targeting Agents

- **M2 ion channel blockers (amantadine, rimantadine):** Block the influenza A M2 proton channel, preventing the acidification needed to release ribonucleoprotein from the capsid-like matrix inside the endosome. They are inactive against influenza B. Resistance through the M2 S31N substitution is now nearly universal among circulating influenza A viruses, so these agents are generally no longer recommended for influenza.
- **Lenacapavir:** A first-in-class HIV-1 capsid inhibitor. It binds the interface between capsid protein subunits and disrupts multiple steps: nuclear import of the pre-integration complex, capsid assembly, and proper capsid core formation. Its very long half-life allows dosing by subcutaneous injection about every six months. It is approved for multidrug-resistant HIV treatment and, in 2025, for pre-exposure prophylaxis.
- **Enterovirus capsid binders (pleconaril, pocapavir):** Bind a pocket in the picornavirus capsid, stabilizing it against uncoating. They are not broadly approved and remain mostly investigational or available through special access.
- **HBV capsid assembly modulators:** Investigational compounds that either accelerate assembly into empty capsids or misdirect it, preventing encapsidation of pregenomic RNA.

#### Nucleoside and Nucleotide Analogs

**Nucleoside analogs** are structural mimics of natural nucleosides. They are typically administered as prodrugs and phosphorylated by host or viral kinases to the active **triphosphate** form. This triphosphate competes with the natural dNTP or NTP for incorporation by the viral polymerase.

- **Obligate chain terminators** lack a 3'-hydroxyl group, so no further nucleotide can be added once they are incorporated. Examples are acyclovir (an acyclic guanosine analog) and zidovudine.
- **Non-obligate or delayed chain terminators** retain a 3'-hydroxyl but block elongation through steric or translocation effects. Remdesivir terminates RNA synthesis a few nucleotides after incorporation. Sofosbuvir, with its 2'-C-methyl group, prevents the addition of further nucleotides.
- **Lethal mutagens** are incorporated without halting synthesis but cause misincorporation errors on subsequent copying. Molnupiravir is converted to β-D-N4-hydroxycytidine triphosphate, which can base-pair with either guanine or adenine, driving accumulation of mutations.
- **Nucleotide analogs** already carry a phosphate or phosphonate group, bypassing the first phosphorylation step. Tenofovir (an acyclic adenosine phosphonate), adefovir, and cidofovir fall in this category.

Selectivity arises through activation and incorporation:

- **Acyclovir:** Only herpes simplex virus (HSV) and varicella-zoster virus (VZV) thymidine kinases efficiently phosphorylate it to the monophosphate, so it concentrates in infected cells. Resistance commonly arises through loss or alteration of this thymidine kinase.
- **Ganciclovir:** Activated by the cytomegalovirus (CMV) UL97 kinase. Mutations in UL97 and in the viral DNA polymerase gene UL54 cause resistance.
- **Prodrug designs (valacyclovir, valganciclovir, tenofovir alafenamide, sofosbuvir and remdesivir as phosphoramidate "ProTide" forms):** Improve oral bioavailability or deliver the monophosphate into target cells.

Lethal mutagenesis is based on **error catastrophe** theory (Eigen). For a genome of length $L$ with per-nucleotide copying fidelity $q$ and a master-sequence selective advantage $\sigma$, the maximum genome length that can be maintained is approximately:

$$L_{max} \approx \frac{\ln \sigma}{1-q}$$

For an RNA virus with an error rate $1-q$ of about $10^{-4}$ and $\sigma=10$, this gives $L_{max}$ of about $2\times10^{4}$ nucleotides, which is close to the largest RNA virus genomes [Inference: $\sigma$ is difficult to measure, so this is an order-of-magnitude illustration]. A mutagenic drug that raises the error rate shrinks $L_{max}$ below the genome length, so the population loses information.

Toxicity depends on how much host polymerases, especially mitochondrial DNA polymerase γ, accept the analog. Older NRTIs (stavudine, didanosine, zidovudine) produced mitochondrial toxicity, lactic acidosis, neuropathy, pancreatitis, or lipoatrophy. Tenofovir disoproxil fumarate is associated with renal tubular and bone effects, which are reduced with tenofovir alafenamide.

#### Non-Nucleoside Reverse Transcriptase and Polymerase Inhibitors

- **NNRTIs (efavirenz, rilpivirine, doravirine, etravirine, nevirapine):** Bind an allosteric hydrophobic pocket near the HIV-1 reverse transcriptase active site, distorting the catalytic site. They are inactive against HIV-2. First-generation agents have a low genetic barrier, because single substitutions such as K103N and Y181C produce cross-resistance.
- **Non-nucleoside HCV NS5B inhibitors (dasabuvir):** Bind allosteric sites on the HCV polymerase and are used in some older combinations.
- **Pyrophosphate analogs (foscarnet):** Mimic pyrophosphate and bind the pyrophosphate release site of herpesviral DNA polymerases and HIV reverse transcriptase without needing activation. Foscarnet is used for acyclovir-resistant HSV and ganciclovir-resistant CMV, and it is nephrotoxic.
- **Cidofovir and brincidofovir:** Cidofovir is a cytosine nucleotide analog active against many DNA viruses, with nephrotoxicity managed by hydration and probenecid. Brincidofovir is a lipid-conjugate prodrug of cidofovir approved for smallpox.

#### Integrase Strand Transfer Inhibitors (INSTIs)

HIV-1 integrase catalyzes 3'-processing of viral DNA ends and strand transfer into host chromosomal DNA. **INSTIs** (raltegravir, elvitegravir, dolutegravir, bictegravir, cabotegravir) chelate the two Mg²⁺ ions in the catalytic site and block strand transfer. Second-generation INSTIs (dolutegravir, bictegravir) have a high genetic barrier to resistance. Cabotegravir is available as a long-acting injection, given with rilpivirine for treatment and alone for pre-exposure prophylaxis. Polyvalent cations in antacids and supplements can chelate INSTIs and reduce absorption.

#### Protease Inhibitors

Many viruses produce long polyproteins that must be cleaved by a viral protease to produce functional proteins. Blocking cleavage leaves virions immature and non-infectious.

| Virus | Protease | Class | Example inhibitors |
| --- | --- | --- | --- |
| HIV-1 | Aspartyl protease (Gag-Pol cleavage) | Peptidomimetic transition-state analogs | Darunavir, atazanavir, lopinavir |
| HCV | NS3/4A serine protease | Peptidomimetic, often macrocyclic | Glecaprevir, grazoprevir |
| SARS-CoV-2 | 3C-like (main) protease, nsp5 (cysteine protease) | Covalent nitrile warhead (nirmatrelvir); non-covalent (ensitrelvir) | Nirmatrelvir, ensitrelvir |

Nirmatrelvir contains a nitrile that forms a reversible covalent bond with the catalytic cysteine (Cys145). It is co-administered with **ritonavir**, a strong CYP3A4 inhibitor that slows nirmatrelvir metabolism and raises its plasma concentrations. Ritonavir causes many clinically important drug–drug interactions, so concomitant medications must be reviewed before prescribing. Ensitrelvir is approved in Japan; its status elsewhere may differ.

#### Terminase, Kinase, and Helicase-Primase Inhibitors

- **Letermovir:** Targets the CMV terminase complex (UL56 subunit), which cuts concatemeric DNA and packages it into capsids. It is used for CMV prophylaxis in transplant recipients and has no activity against other herpesviruses.
- **Maribavir:** Inhibits the CMV UL97 protein kinase directly, rather than acting as a nucleoside analog, and is approved for CMV infection refractory to other therapy.
- **Pritelivir:** A helicase-primase inhibitor for HSV, studied for acyclovir-resistant infection in immunocompromised patients [late-stage development; regulatory status may have changed].

#### Neuraminidase and Cap-Dependent Endonuclease Inhibitors

- **Neuraminidase inhibitors (oseltamivir, zanamivir, peramivir, laninamivir):** Sialic acid analogs that bind the active site of influenza neuraminidase. Blocking it prevents cleavage of sialic acid on the cell surface, so new virions remain tethered to the cell and clump together. Oseltamivir is an oral ester prodrug converted to oseltamivir carboxylate, zanamivir is inhaled, and peramivir is intravenous. Benefit is greatest when treatment begins within about 48 hours of symptom onset, with extended use in severe or hospitalized illness. The H275Y neuraminidase substitution reduces oseltamivir susceptibility in N1 viruses.
- **Baloxavir marboxil:** Its active form inhibits the influenza polymerase acidic (PA) protein endonuclease, which performs **cap snatching** (cleaving host mRNA caps to prime viral mRNA synthesis). It is given as a single dose, and PA I38T substitutions reduce susceptibility.

#### Egress and Envelope-Formation Inhibitors

**Tecovirimat** targets the orthopoxvirus VP37 envelope protein (F13L), preventing formation of extracellular enveloped virions needed for cell-to-cell spread. It was approved for smallpox under regulatory frameworks that rely on animal efficacy data. Randomized trials in mpox did not show a significant improvement in lesion resolution, so its role in mpox treatment is limited and under continued evaluation.

### Host-Targeting and Immune-Based Strategies

#### Interferons and Innate Immune Agonists

**Type I interferons** (IFN-α, pegylated forms) bind the IFNAR receptor and activate JAK–STAT signaling, inducing hundreds of interferon-stimulated genes (ISGs). Examples of ISG products are PKR (blocks translation), OAS/RNase L (degrades RNA), Mx proteins, and IFITM proteins (restrict membrane fusion). Pegylated IFN-α has been used for chronic hepatitis B, hepatitis D, and (historically) hepatitis C. Adverse effects include flu-like symptoms, cytopenias, thyroid dysfunction, and depression, so it has been largely replaced for HCV. **Imiquimod** is a TLR7 agonist used topically for HPV-associated genital warts, acting by inducing local cytokine production.

#### Host Dependency Factors

| Target | Agent or concept | Status |
| --- | --- | --- |
| CCR5 | Maraviroc | Approved for R5-tropic HIV-1 |
| NTCP | Bulevirtide | Approved in the EU for hepatitis D |
| Cyclophilin A | Alisporivir and related compounds | Investigational for HCV, not adopted |
| miR-122 (HCV host cofactor) | Antisense inhibitor miravirsen | Investigational, superseded by DAAs |
| Pyrimidine biosynthesis (DHODH) | Brequinar and others | Investigational broad-spectrum candidates |
| Prenylation | Lonafarnib (hepatitis D) | Investigational for HDV |

A related natural experiment: hematopoietic stem cell transplants using donors homozygous for the CCR5Δ32 deletion, which removes the co-receptor, have led to HIV-1 remission in several individuals. This approach carries substantial risk and is not scalable, but it validates a host-directed cure concept.

**Key Points**

- Targeting a host factor can give a higher barrier to resistance, since the virus must change its use of the host protein. It also increases the risk of toxicity.
- Host-targeting antivirals are most attractive where the host factor is non-essential, as in the CCR5 case, or where short courses limit toxicity.

#### Passive Immunotherapy

- **Monoclonal antibodies:** Used for RSV prophylaxis, Ebola treatment (Inmazeb and Ebanga), and previously for SARS-CoV-2 (activity lost as variants escaped neutralization). In the PALM trial of Ebola Zaire disease, 28-day mortality was roughly 34–35% with the two monoclonal antibody products versus about 50% with the comparator agents ZMapp and remdesivir.
- **Hyperimmune globulins:** Rabies immune globulin, hepatitis B immune globulin, varicella-zoster immune globulin, and vaccinia immune globulin are used for post-exposure or special-situation protection.
- **Convalescent plasma:** Variable potency; benefit depends on antibody titer and timing, and it is mainly considered in immunocompromised patients.
- **Broadly neutralizing antibodies (bNAbs) for HIV:** Target conserved epitopes such as the CD4 binding site; under study for prevention, treatment, and cure strategies.

#### Virus-Specific T-Cell Therapy

Adoptive transfer of donor-derived or third-party virus-specific T cells restores cellular immunity against EBV, CMV, and adenovirus in transplant recipients who cannot clear infection with drugs alone. Tabelecleucel, an allogeneic EBV-specific T-cell product, is authorized in the European Union for EBV-associated post-transplant lymphoproliferative disease.

#### Nucleic-Acid-Based and Gene-Editing Approaches

- **Antisense oligonucleotides:** Short sequences that bind viral RNA and recruit RNase H or block translation. Fomivirsen (CMV retinitis) was an early approved example and has been withdrawn. Bepirovirsen for chronic HBV is in late-stage development [status may have changed].
- **siRNA:** Double-stranded RNA directing the RNA-induced silencing complex (RISC) to degrade viral transcripts. Several siRNAs targeting HBV transcripts are in clinical trials. Because they reduce all HBV transcripts, including those from integrated DNA, they can lower HBsAg.
- **CRISPR-Cas systems:** Cas9 can excise integrated HIV proviral DNA in experimental models, and Cas13 can target viral RNA. Early human trials have not yet shown durable ART-free control [Inference: delivery efficiency and reservoir size are major obstacles].

### Representative Agents

Approval status, indications, dosing, and recommendations differ by country and change over time. Consult current regulatory labeling and guidelines before clinical use.

| Agent | Class | Target | Main use |
| --- | --- | --- | --- |
| Acyclovir, valacyclovir, famciclovir | Nucleoside analog | Herpesviral DNA polymerase | HSV, VZV |
| Ganciclovir, valganciclovir | Nucleoside analog | CMV DNA polymerase (activated by UL97) | CMV |
| Foscarnet | Pyrophosphate analog | Herpesviral DNA polymerase | Resistant HSV or CMV |
| Letermovir | Terminase inhibitor | CMV UL56 | CMV prophylaxis |
| Maribavir | Kinase inhibitor | CMV UL97 | Refractory CMV |
| Zidovudine, lamivudine, emtricitabine, abacavir | NRTI | HIV reverse transcriptase | HIV (and HBV for some) |
| Tenofovir (TDF, TAF) | Nucleotide analog | HIV and HBV polymerases | HIV, HBV, pre-exposure prophylaxis |
| Efavirenz, rilpivirine, doravirine | NNRTI | HIV reverse transcriptase (allosteric) | HIV |
| Dolutegravir, bictegravir, cabotegravir | INSTI | HIV integrase | HIV (cabotegravir also prophylaxis) |
| Darunavir, atazanavir | Protease inhibitor | HIV protease | HIV |
| Ritonavir, cobicistat | Pharmacokinetic booster | CYP3A4 | Increase exposure of co-administered drugs |
| Maraviroc | CCR5 antagonist | Host co-receptor | R5-tropic HIV |
| Enfuvirtide | Fusion inhibitor | gp41 | HIV |
| Fostemsavir | Attachment inhibitor | gp120 | Multidrug-resistant HIV |
| Lenacapavir | Capsid inhibitor | HIV capsid | Multidrug-resistant HIV; prophylaxis |
| Entecavir | Nucleoside analog | HBV polymerase | Chronic HBV |
| Sofosbuvir | Nucleotide analog (ProTide) | HCV NS5B polymerase | HCV |
| Velpatasvir, ledipasvir | NS5A inhibitor | HCV NS5A | HCV |
| Glecaprevir, grazoprevir | Protease inhibitor | HCV NS3/4A | HCV |
| Oseltamivir, zanamivir, peramivir | Neuraminidase inhibitor | Influenza neuraminidase | Influenza A and B |
| Baloxavir marboxil | Endonuclease inhibitor | Influenza PA | Influenza A and B |
| Remdesivir | Nucleotide analog (ProTide) | RdRp (nsp12) | SARS-CoV-2 |
| Molnupiravir | Mutagenic nucleoside analog | RdRp | SARS-CoV-2 |
| Nirmatrelvir/ritonavir | Protease inhibitor with booster | SARS-CoV-2 3CL protease | SARS-CoV-2 |
| Tecovirimat | Envelope formation inhibitor | Orthopoxvirus VP37 | Smallpox (limited evidence in mpox) |
| Brincidofovir, cidofovir | Nucleotide analog | Viral DNA polymerase | Smallpox, adenovirus, CMV (cidofovir) |
| Ribavirin | Nucleoside analog, multiple mechanisms | IMPDH, polymerase, mutagenesis | RSV (aerosol, limited), HCV (historical), Lassa virus (limited evidence) |
| Pegylated interferon-α | Immunomodulator | ISG induction | HBV, HDV |
| Palivizumab, nirsevimab, clesrovimab | Monoclonal antibody | RSV F protein | RSV prophylaxis |
| Inmazeb, Ebanga | Monoclonal antibody | Ebola glycoprotein | Ebola (Zaire) |

### Virus-Specific Treatment Landscapes

| Virus | Typical approach | Goal | Notes |
| --- | --- | --- | --- |
| HIV-1 | Combination antiretroviral therapy: usually an INSTI plus nucleoside backbone, or a dual regimen; long-acting injectables | Lifelong suppression | Undetectable viral load prevents sexual transmission. Cure requires eliminating the latent reservoir. |
| HBV | Nucleos(t)ide analogs (entecavir, tenofovir) with high resistance barriers; pegylated interferon in selected patients | Suppress HBV DNA; functional cure (HBsAg loss) is rare | Covalently closed circular DNA (cccDNA) persists in hepatocyte nuclei, and integrated HBV DNA can continue to produce HBsAg. |
| HCV | Pan-genotypic DAA combinations (for example, sofosbuvir/velpatasvir, glecaprevir/pibrentasvir) for 8–12 weeks | Cure (SVR12, undetectable RNA 12 weeks after treatment) | Cure rates above 95%. Reinfection is possible. |
| HSV, VZV | Acyclovir-class nucleoside analogs | Reduce symptoms and duration; suppress recurrences | Latent virus in sensory neurons is not eliminated. |
| CMV | Letermovir prophylaxis; valganciclovir or ganciclovir treatment; maribavir | Prevent or treat disease in transplant recipients | Resistance and marrow toxicity are major issues. |
| Influenza | Neuraminidase inhibitors, baloxavir | Shorten illness; reduce complications | Start early; vaccine is the main control tool. |
| SARS-CoV-2 | Nirmatrelvir/ritonavir, remdesivir, molnupiravir | Prevent progression in high-risk patients | Early treatment is critical. |
| RSV | Supportive care; monoclonal antibody prophylaxis for infants; vaccines for older adults and pregnancy | Prevent severe disease | No widely used oral antiviral. |
| Ebola virus (Zaire) | Monoclonal antibodies plus supportive care; ring vaccination for control | Reduce mortality | Not licensed for Sudan or Marburg viruses. |
| Dengue, Zika, chikungunya | Supportive care | Manage symptoms and complications | No specific antiviral is widely approved. |

**Note:** Viroids and prions fall outside the scope of these drugs. Viroids are small circular RNAs that encode no proteins, and prions are misfolded proteins with no nucleic acid genome, so polymerase, protease, and nucleoside-analog targets do not exist in them. Strategies for those agents rely on other principles.

### Pharmacology and PK/PD

#### Prodrugs and Intracellular Activation

Many antivirals are given as inactive precursors to improve oral absorption or cell targeting:

- **Oseltamivir:** an ethyl ester hydrolyzed by hepatic esterases to oseltamivir carboxylate.
- **Valacyclovir and valganciclovir:** valine esters of acyclovir and ganciclovir that raise oral bioavailability.
- **Tenofovir alafenamide:** a phosphonamidate that is stable in plasma and cleaved inside target cells, giving higher intracellular tenofovir diphosphate with lower plasma tenofovir than tenofovir disoproxil.
- **Sofosbuvir and remdesivir:** ProTide prodrugs that deliver a monophosphate into hepatocytes or respiratory cells.

For nucleoside analogs, the **intracellular half-life of the triphosphate** often exceeds the plasma half-life of the parent drug, so plasma concentration alone can poorly predict activity.

#### Potency and Selectivity

The standard measures are:

- $EC_{50}$ (or $IC_{50}$): concentration giving 50% inhibition of viral replication or enzyme activity.
- $CC_{50}$: concentration reducing host cell viability by 50%.
- **Selectivity index:**

$$SI = \frac{CC_{50}}{EC_{50}}$$

A higher SI indicates a wider margin between antiviral and cytotoxic concentrations. Values of 10 or greater are often used as a minimal threshold in screening, though the clinically meaningful margin depends on exposure and toxicity.

**Dose–response and slope.** The median-effect or Hill model describes the fraction of replication inhibited at drug concentration $C$:

$$f_a = \frac{C^{m}}{C^{m}+IC_{50}^{m}}$$

where $m$ is the slope (Hill coefficient). The **instantaneous inhibitory potential (IIP)** expresses the log reduction in single-round infectivity:

$$IIP = \log_{10}\left(1+\frac{C^{m}}{IC_{50}^{m}}\right)$$

The slope varies by class. Reverse transcriptase nucleoside inhibitors have slopes near 1, while NNRTIs, protease inhibitors, and integrase inhibitors have slopes above 1 and so show steeper concentration–response curves. At $C=10\times IC_{50}$:

- With $m=1$: $IIP=\log_{10}(11)\approx1.04$ log reduction.
- With $m=3$: $IIP=\log_{10}(1001)\approx3.0$ log reduction.

This explains why classes with steep slopes achieve strong suppression at concentrations modestly above $IC_{50}$ and why they are particularly dependent on maintaining trough levels.

**Protein binding and exposure targets.** Only unbound drug is active, so potency in the presence of human serum is expressed as a protein-adjusted $IC_{50}$ or $EC_{90}$. The **inhibitory quotient** is the ratio of trough concentration to that adjusted potency, and a higher value predicts lower risk of virologic failure and resistance.

#### Drug–Drug Interactions and Adverse Effects

| Mechanism | Example |
| --- | --- |
| CYP3A4 inhibition (boosters) | Ritonavir or cobicistat raise levels of statins, some anticoagulants, antiarrhythmics, and others |
| CYP induction | Rifampin lowers levels of many protease inhibitors, NNRTIs, and some INSTIs |
| Chelation | Polyvalent cations (Al, Mg, Ca, Fe) reduce INSTI absorption |
| Acid-dependent absorption | Rilpivirine requires acidic gastric conditions and food |
| Renal elimination | Dose adjustment is needed for many nucleoside analogs, oseltamivir, and valacyclovir in renal impairment |
| Pharmacogenetics | HLA-B*57:01 predicts abacavir hypersensitivity, so screening is performed before use |

### Viral Dynamics and Treatment Response

#### Target-Cell-Limited Model

Within-host models describe interactions among uninfected target cells ($T$), productively infected cells ($I$), and free virus ($V$):

$$\frac{dT}{dt}=s-dT-(1-\varepsilon_{1})\beta VT$$



$$\frac{dI}{dt}=(1-\varepsilon_{1})\beta VT-\delta I$$



$$\frac{dV}{dt}=(1-\varepsilon_{2})pI-cV$$

Here $s$ is the target-cell supply rate, $d$ target-cell death rate, $\beta$ the infection rate constant, $\delta$ the infected-cell death rate, $p$ the virion production rate, and $c$ the virion clearance rate. The parameter $\varepsilon_{1}$ is the efficacy of a drug that blocks new infection (for example, reverse transcriptase or entry inhibitors), and $\varepsilon_{2}$ is the efficacy of a drug that blocks production of infectious virions (for example, protease inhibitors).

The within-host basic reproduction number without therapy is:

$$R_0=\frac{\beta p s}{d\delta c}$$

With therapy it becomes:

$$R_0^{tx}=(1-\varepsilon_{1})(1-\varepsilon_{2})R_0$$

Infection decays and can be cleared from the actively replicating compartment if $R_0^{tx}<1$. The **critical combined efficacy** is:

$$\varepsilon_{c}=1-\frac{1}{R_0}$$

For drugs acting independently (Bliss independence), the combined efficacy is $1-\prod_{i}(1-\varepsilon_{i})$. Moderate efficacy individually can add up to suppression together, which is a quantitative rationale for combination therapy.

#### Biphasic Decay

When effective therapy is started in chronic infection, viral load usually falls in phases:

- **First phase (days):** Rapid decline as production of new virus is blocked and existing virus and short-lived productively infected cells are cleared. For HIV-1, free virus is cleared within hours and productively infected CD4⁺ T cells have a half-life of roughly a day.
- **Second phase (weeks):** Slower decline reflecting loss of longer-lived infected cells.
- **Later phases:** A very slow decay reflects the latent reservoir. For HIV-1 the latent reservoir in resting memory CD4⁺ T cells decays with a half-life of about 44 months in treated patients, so reservoir clearance by therapy alone would take many decades.

A simplified description is:

$$V(t)=V_0\left[Ae^{-\lambda_1 t}+(1-A)e^{-\lambda_2 t}\right]$$

where $\lambda_1$ and $\lambda_2$ are the first- and second-phase decay rates. In HCV therapy, the first-phase slope is used as a measure of drug efficacy in blocking production, and the second-phase slope reflects loss of infected cells.

**Example:** Determine whether combinations of independently acting drugs can suppress replication when the within-host $R_0$ is 8. This is a simplified deterministic calculation and real outcomes depend on adherence, pharmacokinetics, sanctuary sites, and resistance.

```python
R0 = 8.0
eps_c = 1 - 1 / R0

def combined(effs):
    prod = 1.0
    for e in effs:
        prod *= (1 - e)
    return 1 - prod

print(f"Critical combined efficacy = {eps_c:.3f}")
for effs in ([0.6], [0.6, 0.6], [0.7, 0.7], [0.6, 0.6, 0.6]):
    c = combined(effs)
    r = R0 * (1 - c)
    print(f"effs={effs} combined={c:.3f} R_treated={r:.2f} suppressed={r < 1}")
```

**Output**



```
Critical combined efficacy = 0.875
effs=[0.6] combined=0.600 R_treated=3.20 suppressed=False
effs=[0.6, 0.6] combined=0.840 R_treated=1.28 suppressed=False
effs=[0.7, 0.7] combined=0.910 R_treated=0.72 suppressed=True
effs=[0.6, 0.6, 0.6] combined=0.936 R_treated=0.51 suppressed=True
```

Two drugs of 60% efficacy each fall short of the threshold, while two of 70% or three of 60% exceed it.

### Antiviral Resistance

#### Why Resistance Arises

RNA viruses and retroviruses exist as **quasispecies**, clouds of closely related genetic variants generated by error-prone polymerases. Mutation rates of about $10^{-5}$ to $10^{-4}$ per nucleotide per replication cycle, combined with large populations, mean that many single-mutation variants are present before treatment starts. When drug pressure is applied, variants with reduced susceptibility are selected and expand. Fitness costs from resistance mutations can be offset by compensatory mutations elsewhere in the genome.

```mermaid
flowchart LR
    A["Large, diverse viral population (quasispecies)"] --> B["Pre-existing resistant minority variants"]
    B --> C["Drug exposure creates selective pressure"]
    C --> D{"Is drug pressure sufficient to suppress all variants?"}
    D -- "No: suboptimal levels or monotherapy" --> E["Resistant variants expand"]
    D -- "Yes: effective combination at adequate exposure" --> F["Replication suppressed, little new variation"]
    E --> G["Compensatory mutations restore fitness"]
    G --> H["Virologic failure and transmission of resistant virus"]
```

#### Mechanisms of Resistance

- **Target-site substitutions** that reduce drug binding while preserving enzyme function.
- **Enhanced excision:** HIV reverse transcriptase thymidine analog mutations (TAMs) increase ATP-mediated removal of incorporated zidovudine monophosphate.
- **Altered drug activation:** Loss of herpesviral thymidine kinase activity reduces acyclovir phosphorylation; UL97 mutations reduce ganciclovir activation.
- **Increased substrate discrimination:** Mutations such as HIV reverse transcriptase M184V reduce incorporation of lamivudine and emtricitabine.
- **Compensatory changes** that restore replication capacity, increasing the persistence of resistant variants.
- **Receptor use shifts:** HIV tropism change from CCR5 to CXCR4 avoids maraviroc.

#### Selected Resistance Examples

| Virus | Drug (class) | Representative resistance change | Notes |
| --- | --- | --- | --- |
| HIV-1 | Lamivudine, emtricitabine (NRTI) | RT M184V/I | Reduces fitness; increases tenofovir susceptibility |
| HIV-1 | Tenofovir | RT K65R | Reduces susceptibility to several NRTIs |
| HIV-1 | Efavirenz, nevirapine (NNRTI) | RT K103N; Y181C | Single-mutation cross-resistance within first-generation agents |
| HIV-1 | Raltegravir (INSTI) | Integrase Q148H/K/R, N155H | Second-generation INSTIs retain activity in many cases |
| Influenza A | Amantadine | M2 S31N | Near-universal in circulating strains |
| Influenza A(H1N1) | Oseltamivir | NA H275Y | Reduced oseltamivir and peramivir susceptibility; zanamivir often retained |
| Influenza | Baloxavir | PA I38T | Emerges during treatment |
| HCV | NS5A inhibitors | NS5A Y93H and others | Baseline polymorphisms can matter in some regimens |
| HCV | Sofosbuvir | NS5B S282T | Rare and associated with reduced fitness |
| HBV | Lamivudine | rtM204V/I | Frequent with long-term use; entecavir needs multiple changes |
| HSV | Acyclovir | Thymidine kinase deficiency or alteration | Mainly in immunocompromised patients |
| CMV | Ganciclovir | UL97 and UL54 mutations | Cross-resistance patterns guide switching |
| SARS-CoV-2 | Nirmatrelvir | nsp5 E166V and others | Described mainly under selective pressure; clinical prevalence has been low |

#### The Genetic Barrier and the Logic of Combination

The **genetic barrier** is the number and type of mutations required for clinically relevant resistance. If the per-site mutation probability per replication cycle is $\mu$ and $N$ new infection events occur per day, the expected number of events per day carrying $k$ specified mutations is approximately:

$$N_k \approx N\mu^{k}$$

**Example:** For HIV-1 with $\mu\approx3\times10^{-5}$ and $N$ on the order of $10^{10}$ new infection events per day in an untreated person [Inference: estimates of $N$ vary widely among individuals]:

- One specific mutation: about $3\times10^{5}$ per day, so single-mutation variants are present before treatment.
- Two specific mutations: about $9$ per day.
- Three specific mutations: about $2.7\times10^{-4}$ per day, or roughly one every 10 years.

This explains why single-drug therapy fails quickly and why three-drug regimens were transformative. The estimate is a simplification: it assumes independence, ignores fitness costs and recombination (which can assemble multi-resistant genomes from separate variants), and applies mainly when drug exposure is adequate.

#### Counter-Strategies

- Use **combinations** with independent resistance pathways.
- Prefer **high-barrier agents** such as second-generation INSTIs and boosted protease inhibitors, and entecavir or tenofovir for HBV.
- Ensure adequate **adherence and exposure**, since subtherapeutic concentrations select for resistance.
- Perform **genotypic or phenotypic resistance testing** before treatment (when transmitted resistance is plausible) and at virologic failure.
- Design drugs that exploit conserved, functionally constrained sites, for example by fitting within the **substrate envelope** of the enzyme so that resistance mutations also impair natural substrate processing.
- Pursue **host-targeting** agents where appropriate.

### Combination Therapy

Combinations are used to:

1. Raise the barrier to resistance, as quantified above.
2. Increase antiviral effect by acting on different targets.
3. Allow lower individual doses, which can reduce toxicity.
4. Cover multiple genotypes or serotypes.

Interactions are classified relative to a reference model:

- **Bliss independence:** Combined fractional effect $E_{AB}=E_A+E_B-E_AE_B$ for independent actions. Greater effects indicate synergy and smaller ones antagonism.
- **Loewe additivity** and the **Chou–Talalay combination index** compare the doses used in combination ($D_1$, $D_2$) with the doses of each drug alone producing the same effect ($Dx_1$, $Dx_2$):

$$CI=\frac{D_1}{(Dx)_1}+\frac{D_2}{(Dx)_2}$$

A $CI<1$ indicates synergy, $CI=1$ additivity, and $CI>1$ antagonism.

Examples of clinical combinations: HIV regimens typically combine an INSTI with two nucleoside analogs or a nucleoside analog plus lamivudine. HCV regimens combine NS5A and NS5B inhibitors, or protease and NS5A inhibitors. The pharmacokinetic booster combination nirmatrelvir with ritonavir applies a PK interaction rather than a pharmacodynamic one.

### Latency, Reservoirs, and Cure Strategies

Several viruses persist in forms that antivirals do not clear:

| Virus | Persistent form | Location |
| --- | --- | --- |
| HIV-1 | Integrated provirus in long-lived, resting memory CD4⁺ T cells | Blood, lymphoid tissues, gut |
| HSV, VZV | Latent episomal genomes | Sensory and autonomic ganglia |
| HBV | cccDNA minichromosome; integrated HBV DNA | Hepatocyte nucleus |
| CMV, EBV | Latent genomes | Myeloid cells, B cells |
| HPV | Episomal or integrated genomes | Basal epithelial cells |

**Definitions of cure:**

| Term | Meaning |
| --- | --- |
| Sustained virologic response (SVR) | Undetectable viral RNA a defined time after stopping therapy, treated as cure for HCV |
| Functional cure | Sustained control or loss of viral markers off therapy while some viral DNA remains (for HBV, loss of HBsAg; for HIV, ART-free remission) |
| Sterilizing cure | Elimination of all replication-competent virus |

**Approaches under investigation (primarily for HIV and HBV):**

- **Shock and kill (kick and kill):** Latency-reversing agents (HDAC inhibitors, TLR7 agonists, others) reactivate expression, and immune effectors or antibodies eliminate the exposed cells. Clinical trials so far have not produced meaningful reservoir reduction.
- **Block and lock:** Drive the provirus into deep, permanent silence, for example with Tat inhibitors such as didehydro-cortistatin A in experimental systems.
- **Gene editing:** Excise or disable proviral DNA, or modify host cells (CCR5 disruption).
- **Immunological approaches:** bNAbs, therapeutic vaccines, and engineered T cells.
- **HBV-specific:** Combination of nucleoside analogs, siRNA or antisense to reduce HBsAg, capsid modulators, and immune modulation (therapeutic vaccines, TLR agonists, checkpoint approaches) [investigational; evidence is evolving].

### Prophylaxis Strategies

| Setting | Approach | Examples |
| --- | --- | --- |
| HIV pre-exposure prophylaxis (PrEP) | Daily oral nucleoside combinations; long-acting injectables | Tenofovir with emtricitabine; cabotegravir; lenacapavir |
| Post-exposure prophylaxis (PEP) | Short course started promptly after exposure (HIV: typically 28 days, begun as soon as possible, ideally within 72 hours) | Three-drug antiretroviral regimens |
| Rabies post-exposure | Wound washing, rabies immune globulin, and a vaccine series | Prevents disease if given before symptoms |
| Hepatitis B exposure | Hepatitis B immune globulin plus vaccination | Newborns of infected mothers, needle-stick exposure |
| Transplant recipients | Antiviral prophylaxis or pre-emptive therapy guided by viral load monitoring | Letermovir or valganciclovir for CMV; acyclovir for HSV and VZV |
| Influenza exposure | Post-exposure oseltamivir or baloxavir in selected settings | Household contacts, outbreaks in institutions |
| Infant RSV | Long-acting monoclonal antibody | Nirsevimab, clesrovimab |
| Mother-to-child transmission | Maternal antivirals plus infant prophylaxis | ART for HIV; tenofovir in late pregnancy for high HBV load |

```mermaid
flowchart TD
    A["Viral exposure or infection"] --> B{"Exposure risk or established infection?"}
    B -- "At risk of exposure" --> C["Preventive options: vaccine, PrEP, long-acting monoclonal antibody"]
    B -- "Recent exposure" --> D["Post-exposure options: PEP, immunoglobulin, vaccine"]
    B -- "Established infection" --> E{"Clinical course?"}
    E -- "Acute, self-limited" --> F["Early antiviral within the treatment window, plus supportive care"]
    E -- "Chronic, no persistent reservoir" --> G["Finite DAA course aiming for cure, for example HCV"]
    E -- "Chronic with persistent reservoir" --> H["Long-term suppression, for example HIV, HBV, HSV"]
    F --> I["Monitor response and adverse events"]
    G --> I
    H --> I
    I --> J{"Failure or breakthrough?"}
    J -- "Yes" --> K["Check adherence, interactions, and resistance; adjust regimen"]
    J -- "No" --> L["Continue or stop per protocol"]
```

### Drug Discovery and Development

#### Discovery Approaches

- **Structure-based design:** Using crystal or cryo-EM structures of viral targets. Neuraminidase inhibitors such as zanamivir and HIV protease inhibitors were developed this way.
- **High-throughput screening:** Biochemical assays on purified enzymes, or cell-based assays measuring cytopathic effect, reporter expression, or viral RNA, including **replicon systems** (self-replicating subgenomic RNAs, widely used for HCV) and **pseudotyped viruses** (reporter viruses bearing the envelope of a dangerous virus, usable at lower biosafety levels).
- **Fragment-based and computational design:** Building high-affinity inhibitors from small fragments; machine learning and docking increasingly support prioritization.
- **Repurposing:** Screening approved drugs for activity against new viruses, which has had modest success compared with the number of hits proposed.
- **Targeting conserved sites:** RNA polymerase active sites, viral proteases, and host dependency factors are attractive for broad-spectrum activity and rapid response to emerging viruses.

#### Preclinical and Clinical Evaluation

1. **In vitro potency and cytotoxicity:** $EC_{50}$, $CC_{50}$, and selectivity index in relevant cell types.
2. **Resistance selection:** Serial passage under increasing drug pressure to identify resistance pathways and barrier.
3. **ADME and safety:** Absorption, distribution, metabolism, excretion, and toxicology, including off-target effects on host polymerases.
4. **Animal models:** Examples include ferrets for influenza, hamsters and nonhuman primates for SARS-CoV-2, nonhuman primates for filoviruses, humanized mice for HIV and HBV, and woodchucks for hepadnavirus models. Models differ in how well they reproduce human disease.
5. **Clinical trials:** Phase 1 (safety and PK), Phase 2 (dose and activity), Phase 3 (efficacy). Endpoints depend on the infection: viral load change, SVR12, time to symptom alleviation, hospitalization or death, or HBsAg loss.
6. **Regulatory pathways:** Where human efficacy trials are infeasible or unethical (for example, smallpox), regulators may rely on animal efficacy data plus human safety and PK data.
7. **Post-marketing surveillance:** Resistance monitoring and long-term safety.

### Clinical Principles

| Principle | Rationale |
| --- | --- |
| Start early for acute infections | Viral load peaks early, and the benefit of drugs declines as disease becomes immune-mediated |
| Confirm diagnosis with virologic testing | Antivirals are virus-specific and not useful for non-viral or non-susceptible infections |
| Match drug to virus, subtype, and resistance profile | Susceptibility varies by genotype, subtype, and resistance mutations |
| Consider timing and duration | Influenza and COVID-19 treatments are short courses; HCV 8–12 weeks; HIV and HBV usually long-term |
| Review drug interactions | Boosters, enzyme inducers, and chelating agents change exposure |
| Monitor | Viral load, CD4 count (HIV), liver tests, renal function, drug levels where available |
| Adjust for special populations | Renal or hepatic impairment, pregnancy, children, and older adults |
| Support adherence | Missed doses reduce exposure and select resistance |
| Practice stewardship | Avoid unnecessary use to limit resistance and cost |

### Limitations and Open Challenges

- **Narrow spectrum:** Most antivirals work against one virus or a closely related group, so each new threat may lack a ready drug. No specific antiviral is widely approved for most arboviruses, including dengue, Zika, and chikungunya.
- **Resistance:** Rapid evolution of RNA viruses and retroviruses erodes drug activity.
- **Latency and persistence:** Reservoirs prevent cure for HIV, HBV, and herpesviruses.
- **Timing constraints:** Many drugs are only effective early, when patients may not yet seek care.
- **Toxicity and interactions:** Particularly for nucleoside analogs, boosters, and host-targeting drugs.
- **Access and cost:** Global inequities in availability of diagnostics, long-acting formulations, and newer drugs.
- **Pandemic readiness:** Efforts focus on broad-spectrum antivirals, prototype drugs for high-risk viral families, rapid trial platforms, and manufacturing capacity [the extent to which these will succeed remains uncertain].

### Common Misconceptions

- **"Antibiotics treat viral infections."** Antibiotics target bacterial structures and processes that viruses lack. They are ineffective against viruses and promote resistance in bacteria.
- **"Antivirals kill viruses."** Most antivirals block replication and are virustatic. They do not inactivate free virions in the way disinfectants do.
- **"A broad-spectrum antiviral works like a broad-spectrum antibiotic."** Viral enzymes differ greatly across families, so truly broad antivirals are rare and usually act on shared host functions or highly conserved polymerase features.
- **"Undetectable means cured."** Undetectable HIV or HBV DNA on therapy reflects suppression, and replication usually resumes if therapy stops because of persistent reservoirs. HCV differs because SVR is considered a cure.
- **"Resistance is only a problem for long therapy."** Resistant variants can be selected within days, as shown by single-dose baloxavir, and can pre-exist in large viral populations.
- **"Combining more drugs is always better."** Combinations help when targets are independent and exposures are adequate, but interactions, overlapping toxicity, and antagonism can occur.

**Key Points**

- Antivirals achieve selective toxicity by targeting virus-specific enzymes, using virus-dependent activation, or exploiting non-essential host factors.
- Drug classes are organized by life cycle stage: entry, uncoating, genome replication, integration, polyprotein processing, assembly, and release.
- Nucleoside analogs act as chain terminators or mutagens; protease, integrase, polymerase, and neuraminidase inhibitors block specific enzymatic steps.
- Quantitative tools such as $EC_{50}$, selectivity index, the Hill slope, the within-host $R_0$, and the genetic barrier guide drug evaluation and combination design.
- Resistance arises from pre-existing and newly generated variants in quasispecies, and combination therapy raises the barrier.
- Persistent reservoirs prevent cure for many chronic viruses, with HCV the main example of curable infection.
- Immune-based approaches (interferons, monoclonal antibodies, T-cell therapy) and nucleic-acid-based agents complement small-molecule drugs.
- Timing, adherence, interaction screening, and resistance testing are central to successful clinical use.

**Conclusion**

Antiviral strategies combine knowledge of viral replication, host biology, pharmacology, and evolution. The most successful approaches target well-defined viral enzymes with potent, selective drugs, and use combinations to limit resistance, as seen in HIV and HCV therapy. Where viruses persist in reservoirs or lack distinctive targets, the field increasingly relies on host-targeting agents, immunotherapies, long-acting formulations, and nucleic-acid-based technologies. Future progress depends on broad-spectrum candidates, rapid response platforms for emerging viruses, strategies that address latency, and equitable global access.

**Related Topics**

- Viral replication cycles and the Baltimore classification
- Reverse transcription and retroviral integration
- Interferon signaling and innate antiviral immunity
- Vaccine platforms and correlates of protection
- Quasispecies, viral evolution, and antigenic variation
- Emerging and reemerging viruses
- Pharmacokinetics and pharmacodynamics of antimicrobial agents
- Monoclonal antibody engineering and passive immunization
- CRISPR-Cas systems and RNA interference
- HIV latency and cure research
- Hepatitis B and C virology and therapy
- Viroids and prions as non-conventional agents