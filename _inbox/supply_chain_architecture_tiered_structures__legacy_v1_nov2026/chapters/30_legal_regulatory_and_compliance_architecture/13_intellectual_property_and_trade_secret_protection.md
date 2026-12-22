## Intellectual Property and Trade Secret Protection


A tiered supply chain realizes a product through a network of companies: an OEM (original equipment manufacturer), Tier 1 system suppliers, Tier 2 component suppliers, and Tier 3 and raw-material producers. Each tier needs enough information to perform, so designs, process parameters, formulations, software and forecasts travel through the network. The more parties hold a piece of information, the greater the risk of leakage, loss of legal protection, ownership disputes and infringement claims. This reference covers the IP rights relevant to supply chains, trade secret law, contractual allocation of IP across tiers, technical protection architecture, cross-border enforcement, and quantitative models for sizing and prioritizing protection.

**Key Points**

- A secret is only as secure as its weakest holder. Each additional tier that receives the information adds a leakage path and a possible gap in legal protection.
- Trade secret protection depends on the owner taking reasonable measures to keep the information secret. An onward disclosure to a sub-tier supplier with no confidentiality obligation can forfeit protection, even if the first-tier disclosure was well protected.
- Patents, trademarks, registered designs and copyright are territorial. Where a product is made, where it is sold and where rights are registered all matter.
- Contracts must allocate background IP, foreground IP, license scope (including sublicensing to sub-tiers), tooling, escrow, indemnities and exit obligations. Silence usually favors the party that already holds the information or the tooling.
- Structural measures such as black-box interfaces, segmented disclosure and consigned inputs usually reduce exposure more cheaply than legal remedies after a leak.
- Downstream buyers can be liable for using or selling goods made with misappropriated secrets if they knew or should have known. Supplier provenance diligence is therefore a legal necessity.
- IP indemnities create the same liability gap as other risk allocations. A Tier 1 supplier that gives an uncapped IP indemnity downstream while receiving a capped one upstream retains the difference.

**Note**: This is an educational technical reference, not legal advice. Outcomes depend on governing law, the exact contract wording and the facts. Behavior and remedies vary by jurisdiction, and laws change, so qualified counsel should review actual arrangements.

### Why Tiered Structures Create IP Exposure

Information moves in three directions:

- **Downstream flow**: specifications, drawings, CAD models, forecasts, test criteria and software releases go from the OEM toward sub-tiers.
- **Upstream flow**: process know-how, improvements, test data, yield data and cost structures go from sub-tiers toward the OEM.
- **Lateral flow**: shared tooling, shared employees, shared facilities, and suppliers that also serve competitors create paths between parties with no direct relationship.

Exposure occurs at predictable lifecycle points:

| Lifecycle stage | Typical exposure | Common control |
| --- | --- | --- |
| Request for quotation (RFQ) | Full drawings go to bidders who may not win the business | NDA before release; return or destruction on loss of bid |
| Development and pre-production | Joint problem-solving mixes ideas and creates disputed inventions | Written IP allocation before development starts |
| Series production | Overruns, scrap handling, unauthorized "third shift" production | Reconciliation of material and output, destruction certificates |
| Sub-tier onboarding | Tier 1 passes information to Tier 2 without equivalent obligations | Flow-down obligations and approval of sub-tier recipients |
| Employee mobility | Engineers move to competitors or to the supplier's other customers | Employee agreements, access logging, exit procedures |
| Supplier distress or acquisition | Insolvency, or acquisition by a competitor | Escrow, step-in rights, change-of-control clauses |
| Offboarding | Retained copies, tooling and samples | Return or destroy certificates, tooling retrieval rights |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 450" width="780" height="450" role="img" aria-labelledby="ipt" font-family="Arial, Helvetica, sans-serif">
<title id="ipt">IP and Confidential Information Flows Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="780" height="450" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a237e">IP and Confidential Information Flows Across Tiers (svg_diagram)</text>
<text x="130" y="48" text-anchor="middle" font-size="12" font-weight="bold" fill="#263238">Tier</text>
<text x="375" y="48" text-anchor="middle" font-size="12" font-weight="bold" fill="#263238">Information held</text>
<text x="640" y="48" text-anchor="middle" font-size="12" font-weight="bold" fill="#263238">Primary protective controls</text>
<rect x="40" y="60" width="180" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="130" y="90" text-anchor="middle" font-size="14" fill="#0d47a1">OEM</text>
<rect x="40" y="150" width="180" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="130" y="180" text-anchor="middle" font-size="14" fill="#1b5e20">Tier 1 Supplier</text>
<rect x="40" y="240" width="180" height="50" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="130" y="270" text-anchor="middle" font-size="14" fill="#e65100">Tier 2 Supplier</text>
<rect x="40" y="330" width="180" height="50" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="130" y="360" text-anchor="middle" font-size="14" fill="#4a148c">Tier 3 / Raw Materials</text>
<line x1="80" y1="110" x2="80" y2="148" stroke="#37474f" stroke-width="2" marker-end="url(#a1)" />
<line x1="80" y1="200" x2="80" y2="238" stroke="#37474f" stroke-width="2" marker-end="url(#a1)" />
<line x1="80" y1="290" x2="80" y2="328" stroke="#37474f" stroke-width="2" marker-end="url(#a1)" />
<line x1="180" y1="150" x2="180" y2="112" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#a1)" />
<line x1="180" y1="240" x2="180" y2="202" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#a1)" />
<line x1="180" y1="330" x2="180" y2="292" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#a1)" />
<rect x="240" y="60" width="270" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="250" y="82" font-size="11" fill="#263238">Holds: product architecture, full specs,</text>
<text x="250" y="98" font-size="11" fill="#263238">brand and system-level IP</text>
<rect x="240" y="150" width="270" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="250" y="172" font-size="11" fill="#263238">Holds: component drawings, interface</text>
<text x="250" y="188" font-size="11" fill="#263238">specs, assembly process know-how</text>
<rect x="240" y="240" width="270" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="250" y="262" font-size="11" fill="#263238">Holds: partial drawings, material and</text>
<text x="250" y="278" font-size="11" fill="#263238">process parameters</text>
<rect x="240" y="330" width="270" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="250" y="352" font-size="11" fill="#263238">Holds: commodity specs, batch</text>
<text x="250" y="368" font-size="11" fill="#263238">parameters, test records</text>
<rect x="530" y="60" width="220" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="540" y="82" font-size="11" fill="#263238">Controls: master NDA, IP schedule,</text>
<text x="540" y="98" font-size="11" fill="#263238">audit rights, supplier onboarding</text>
<rect x="530" y="150" width="220" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="540" y="172" font-size="11" fill="#263238">Controls: flow-down NDA, sublicense</text>
<text x="540" y="188" font-size="11" fill="#263238">limits, secure data room</text>
<rect x="530" y="240" width="220" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="540" y="262" font-size="11" fill="#263238">Controls: need-to-know subsets,</text>
<text x="540" y="278" font-size="11" fill="#263238">segmented models, escrow</text>
<rect x="530" y="330" width="220" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="540" y="352" font-size="11" fill="#263238">Controls: minimal disclosure,</text>
<text x="540" y="368" font-size="11" fill="#263238">purchase-only terms</text>
<line x1="40" y1="405" x2="90" y2="405" stroke="#37474f" stroke-width="2" />
<text x="100" y="409" font-size="12" fill="#263238">Downstream flow: specifications, drawings, forecasts</text>
<line x1="40" y1="430" x2="90" y2="430" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" />
<text x="100" y="434" font-size="12" fill="#263238">Upstream flow: process know-how, improvements, test and cost data</text>
</svg>

### IP Taxonomy and Legal Foundations

| Right | Subject matter | Basis of protection | Typical duration | Supply-chain relevance |
| --- | --- | --- | --- | --- |
| Patent | Inventions (products, processes, uses) | Grant after examination | 20 years from filing (TRIPS Art. 33) | Component and process claims; infringement via imports; freedom-to-operate risk |
| Utility model | Technical inventions, lighter examination | Registration | Often 10 years (e.g., Germany, China) | Rapid enforcement in some markets |
| Registered design / design patent | Appearance of a product | Registration or grant | EU: up to 25 years in 5-year terms; US design patent: 15 years from grant | Housings, shapes, copycat parts |
| Copyright | Software, firmware, drawings, documentation | Automatic on creation (Berne Convention) | Author's life plus 50 to 70 years, or fixed terms for corporate works | CAD files, embedded software, manuals |
| Trademark | Brand identifiers | Use and/or registration | Renewable indefinitely | Brand control, OEM labeling, overruns, counterfeits |
| Trade secret / know-how | Confidential information with commercial value | Secrecy plus reasonable protective measures; no registration | Indefinite while secret | Formulations, process parameters, algorithms, supplier lists |
| Semiconductor topography / mask work | Integrated circuit layouts | Registration or automatic, depending on country | e.g., 10 years in the US | Foundry and fabless relationships |
| Database right (EU) | Databases with substantial investment | Automatic (Directive 96/9/EC) | 15 years, renewable on substantial change | Parts, pricing and supplier master data |
| Plant variety rights | New plant varieties | Registration (UPOV system) | Typically 20 to 25 years | Seed and agricultural supply chains |

**International framework**

- **Paris Convention (1883)**: national treatment and priority rights, so a first filing can support later filings abroad within the priority period (12 months for patents, 6 months for marks and designs).
- **Berne Convention (1886)**: automatic copyright recognition among members.
- **TRIPS Agreement (1995)**: minimum standards, including enforcement obligations, border measures (Arts. 51 to 60) and protection of undisclosed information (Art. 39).
- **Patent Cooperation Treaty (PCT)**: a single international application that later enters national phases.
- **Madrid Protocol and Hague Agreement**: international filing routes for trademarks and industrial designs.

**Territoriality** is the core structural point. Rights exist country by country (or region by region, as with the EU and the Unified Patent Court, which began operating on 1 June 2023). A patent granted only in the destination market lets the owner block imports through customs or the US International Trade Commission (ITC) but does not stop production in the source country. A supply chain with manufacturing in several countries therefore needs a filing strategy that matches the manufacturing and sales footprint.

### Trade Secret Law

#### Definition and Elements

Trade secret regimes share three elements, which follow TRIPS Art. 39(2):

1. The information is secret, meaning not generally known or readily accessible to people in the relevant field.
2. It has commercial value because it is secret.
3. The holder has taken reasonable steps under the circumstances to keep it secret.

The US Defend Trade Secrets Act of 2016 (DTSA, 18 U.S.C. §1836 and §1839) phrases the test as information from which the owner derives independent economic value because it is not generally known or readily ascertainable through proper means, and for which the owner has taken reasonable measures to keep it secret. Most US states have also enacted a version of the Uniform Trade Secrets Act (UTSA). New York relies primarily on common law.

Protectable subject matter includes formulations, process parameters, tolerances, tooling designs, source code, test methods, customer and supplier lists, pricing and cost models, yield data and negative know-how (what does not work).

#### Reasonable Measures in a Tiered Context

| Measure category | Examples | Evidentiary value |
| --- | --- | --- |
| Contractual | NDA with each recipient, flow-down obligations, non-use covenants, return/destroy duties | Shows duty of confidence at each hop |
| Organizational | Need-to-know access, named-individual lists, training, exit interviews | Shows the policy is practiced |
| Technical | Encryption, access control, logging, data loss prevention, watermarking, view-only portals | Shows enforcement and gives forensic evidence |
| Physical | Restricted areas, visitor logs, sample control | Protects tangible embodiments |
| Marking and classification | Confidentiality legends, classification schemes | Gives notice to recipients |
| Audit and monitoring | Supplier audits, access reviews, incident logs | Shows continued diligence |

In a tiered chain, the owner's measures must extend to every tier that holds the secret. If a Tier 1 supplier passes a formulation to a Tier 2 supplier with no confidentiality obligation, a defendant can argue that the owner (or its delegate) did not take reasonable measures. Courts assess this on the facts, and an implied duty of confidence can arise from circumstances, but relying on implication is risky.

#### Lawful and Unlawful Acquisition

- **Improper means** under the DTSA include theft, bribery, misrepresentation, breach or inducement of a breach of a duty to maintain secrecy, and espionage through electronic or other means.
- **Proper means** include independent development and reverse engineering of a lawfully acquired product. Both are lawful unless the person is bound by a contractual restriction.
- **EU Directive (EU) 2016/943** (Art. 3) allows observation, study, disassembly or testing of a product lawfully in the acquirer's possession, but only where the acquirer is free of any valid duty limiting the acquisition. A contractual reverse-engineering prohibition therefore matters. Supply agreements should include one, covering chemical analysis and teardown of samples and materials.

#### Downstream and Supply-Chain Liability

A party can misappropriate a trade secret without stealing it directly:

- The DTSA covers acquisition, disclosure or use by a person who knew or had reason to know that the secret was derived through a person who owed a duty to maintain secrecy or through improper means.
- Directive 2016/943 Art. 4(4) treats acquisition, use or disclosure as unlawful if the person knew or ought to have known that the secret came from someone using or disclosing it unlawfully. Art. 4(5) extends this to producing, offering, placing on the market, importing, exporting or storing infringing goods, where the person knew or ought to have known that the goods used a secret unlawfully.

For a buyer, this means **provenance risk**. If a supplier built its product with a competitor's stolen secrets, the buyer may face injunctions and damages once it has notice. Controls include provenance warranties (the supplier warrants it uses no third-party secrets without authorization), onboarding questionnaires, rights to audit development records, and clean-room procedures for suppliers that also serve the buyer's competitors.

**Supplier information barriers.** Where a supplier serves several competing OEMs, the contract should require dedicated or ring-fenced teams, separate repositories, restrictions on staff rotation between customer programs, and audit rights to verify the barriers.

#### Remedies, Limitation and Criminal Liability

- **US civil (DTSA)**: injunction (which cannot bar employment merely because of what a person knows), damages for actual loss and unjust enrichment (or a reasonable royalty), exemplary damages up to twice the award for willful and malicious misappropriation, and attorney's fees in that case. Ex parte seizure is available only in extraordinary circumstances (§1836(b)(2)). The limitation period is three years from when the misappropriation was or should have been discovered.
- **Whistleblower immunity notice (§1833(b))**: employers must give notice of statutory immunity for confidential disclosures to government officials and attorneys, in contracts with employees (which includes contractors and consultants) that govern use of confidential information. Without the notice, the employer cannot recover exemplary damages or attorney's fees from that individual.
- **US criminal**: the Economic Espionage Act (18 U.S.C. §§1831 and 1832) criminalizes theft of trade secrets, with heavier provisions where a foreign government benefits. Organizational fines can scale with the value of the secret.
- **ITC**: Section 337 of the Tariff Act (19 U.S.C. §1337) lets the ITC issue exclusion orders against imports made with misappropriated secrets, including where the misappropriation occurred abroad (*TianRui Group Co. v. ITC*, 661 F.3d 1322 (Fed. Cir. 2011)).
- **EU**: provisional and precautionary measures, injunctions, corrective measures (including recall and destruction of infringing goods), and damages. Member States must set a limitation period of no more than six years (Art. 8). Confidentiality in legal proceedings is protected under Art. 9.

**Comparative overview**

| Jurisdiction | Main sources | Features relevant to supply chains |
| --- | --- | --- |
| United States | DTSA, state UTSA statutes, Economic Espionage Act | Exemplary damages, seizure, ITC import exclusion, criminal enforcement |
| European Union | Directive (EU) 2016/943 and national laws (e.g., Germany's GeschGehG) | Downstream liability for infringing goods; reverse engineering lawful unless contractually restricted |
| United Kingdom | Breach of confidence (common law); Trade Secrets (Enforcement, etc.) Regulations 2018 | Injunctions, search orders, account of profits or damages |
| China | Anti-Unfair Competition Law (AUCL), Civil Code, Criminal Law Art. 219, judicial interpretations | Punitive damages of 1 to 5 times for malicious infringement (2019 amendments); burden-shifting rules; behavior preservation. [Unverified: the AUCL was revised again in 2025; confirm current text and effective date] |
| Japan | Unfair Competition Prevention Act | Requires secrecy management, usefulness and non-public status; injunctions, damages presumptions, criminal penalties |
| India | No dedicated trade-secret statute; contract and equitable breach of confidence | Contractual protection is central; restraints on trade are restricted by Indian Contract Act s.27 |

### Patents, Copyright, Trademarks and Related Rights in Supply Chains

#### Patents

- **First-to-file**: the US moved to a first-inventor-to-file system on 16 March 2013 under the America Invents Act. Most other jurisdictions are first-to-file. A supplier that files first on a jointly developed idea can claim ownership, so IP allocation must precede development.
- **Exhaustion**: an authorized sale exhausts the patentee's rights in the item sold. *Impression Products v. Lexmark* (2017) held that an authorized sale abroad exhausts US patent rights. *Quanta v. LG* (2008) applied exhaustion to method claims embodied in a substantially embodying item. *Bowman v. Monsanto* (2013) held that exhaustion does not permit making new copies of a patented seed. Territorial and regional exhaustion rules differ elsewhere (the EU uses regional exhaustion within the European Economic Area).
- **Indirect infringement**: inducing or contributing to a supplier's infringing manufacture can expose a buyer, not just the supplier.
- **Imports of products made abroad by a patented process**: in the US, importing such a product can infringe under 35 U.S.C. §271(g).
- **Joint ownership**: in the US, each co-owner can make, use and sell without the others' consent and without accounting (35 U.S.C. §262), but all co-owners generally must join an infringement suit (*STC.UNM v. Intel*, Fed. Cir. 2014). In the UK, a co-owner generally cannot license or assign without the others' consent (Patents Act 1977, s.36). These differences make default joint ownership unattractive.
- **Employee inventor remuneration**: laws in some jurisdictions (e.g., Germany's Employee Inventions Act) give employee inventors compensation rights that can survive a contractual assignment. Behavior varies, so check local law for development performed there.
- **Standard-essential patents (SEPs)**: components built to a technical standard (cellular, Wi-Fi, video codecs) may implicate patents declared essential and licensed on FRAND (fair, reasonable and non-discriminatory) terms. Disputes about the licensing level (component maker versus end-product maker) are contested. The CJEU's *Huawei v ZTE* (2015) set a negotiation framework, and the UK Supreme Court in *Unwired Planet v Huawei* [2020] UKSC 37 held that UK courts can determine global FRAND terms.

#### Copyright, Software and Open Source

- Under US law, contractor-created works qualify as "work made for hire" only in limited statutory categories with a signed writing, so supply agreements should include an express assignment (plus a license for background material) rather than relying on work-for-hire.
- Civil-law jurisdictions may recognize moral rights that cannot be fully assigned. Contracts should include waivers or consents to the extent permitted.
- **Embedded firmware and open-source software**: copyleft licenses (such as the GPL family) can impose source-disclosure duties on distribution of derived works. Contracts should require suppliers to disclose open-source components and deliver a software bill of materials (SBOM). Common formats include SPDX (ISO/IEC 5962:2021) and CycloneDX (ECMA-424).
- **Source code escrow** protects customers of supplier-owned software (see the escrow subsection below).

#### Trademarks, Brand Control and Counterfeits

- Contract manufacturers should be licensed to use marks only for authorized products, with quality-control rights for the licensor.
- **Overruns and "third-shift" production**: unauthorized manufacture beyond ordered quantities is a major leakage route. Controls include material reconciliation, mandatory destruction and certification of rejects and scrap, and audit rights.
- **Gray-market goods** (genuine goods sold outside the authorized channel) can be restricted in some jurisdictions where materially different goods are sold under the same mark, such as the US "material differences" doctrine used in customs protection (19 CFR 133.23).
- **First-to-file systems** (notably China) allow trademark squatting, so brands should be registered early in every manufacturing and sales jurisdiction, including local-language versions.
- **Counterfeit parts**: in electronics, standards such as SAE AS5553 (counterfeit electronic parts avoidance) and SAE AS6081 (distributor practices) are widely used. US defense contractors face counterfeit-part detection and avoidance obligations under Section 818 of the FY2012 NDAA and its DFARS implementation.
- **Border enforcement**: customs recordation (for example, US CBP e-Recordation of trademarks and copyrights) and TRIPS border measures allow seizure of infringing imports.

#### Government Funding and Data Rights (Defense and Federally Funded Work)

- **Bayh-Dole Act (35 U.S.C. §§200 to 212)**: inventions made with federal funding carry a government license and "march-in" rights, and recipients have disclosure and reporting duties that must be flowed down.
- **DFARS technical data and software clauses (e.g., 252.227-7013 and 252.227-7014)**: the US government receives rights categories (such as unlimited, government purpose, limited and restricted rights) depending on funding source and marking. Sub-tier suppliers must mark data correctly to preserve limited or restricted rights. The clauses also restrict higher-tier contractors from using their contract-award power as economic leverage to obtain rights in sub-tier technical data. Counsel should confirm current clause text.

### IP Allocation Architecture Across Tiers

#### The Document Stack

| Document | IP function |
| --- | --- |
| NDA / confidentiality agreement | Duty of confidence before any disclosure (including RFQ) |
| Master Supply Agreement IP schedule | Ownership, license, indemnity, IP warranties |
| Development or co-development agreement | Allocation of foreground IP, funding and inventor mechanics |
| Tooling and equipment agreement | Ownership, marking, bailment and access to tools |
| License agreement | Scope of rights to use background IP |
| Escrow agreement | Release of code, designs or process documentation on defined triggers |
| Quality agreement | Change control (including sub-tier and process changes) |
| Tripartite or direct agreement | Direct duties between OEM and sub-tier supplier |
| Employee and contractor agreements | Assignment of inventions, confidentiality, DTSA notice |

#### Ownership Allocation

| Category | Definition | Common allocation | Considerations |
| --- | --- | --- | --- |
| Background IP | Pre-existing or independently developed IP | Stays with its owner; licensed for the contract purpose | Schedule key items to avoid later disputes |
| Customer-specific foreground IP | Created under the agreement for the customer's product | Customer owns by assignment, often with a license-back to the supplier for non-competing uses | Confirm local employee-inventor and moral-rights rules |
| Supplier process improvements | Improvements to the supplier's own process | Supplier owns; license to customer for continuity of supply | Grant-back clauses face competition-law limits |
| Joint IP | Both parties contribute inseparably | Avoid by design; otherwise specify shares, exploitation rights, enforcement control and costs | Default joint-ownership rules vary and can hamper licensing |
| Tooling, molds, fixtures | Physical assets used in production | Customer owns, tools marked, bailment terms, right of access and removal | Supplier possessory or statutory liens may apply in some jurisdictions; check before relying on removal rights |
| Customer data and specifications | Confidential information | Customer owns; supplier uses only to perform | Return or destroy on exit |
| Feedback and suggestions | Supplier's input on the customer's product | Usually a non-exclusive license | Drafting must not accidentally assign supplier background IP |
| Aggregated process or machine data | Data generated in production | Specify ownership and permitted uses expressly | The EU Data Act (Regulation (EU) 2023/2854, applicable from 12 September 2025) adds data-access and trade-secret handling rules for connected-product data |

#### Confidentiality Clause Design

Core design points:

- **Broad definition without a marking trap**: cover information a reasonable person would regard as confidential, including oral and visual disclosures.
- **Non-use as well as non-disclosure**: restrict use to the permitted purpose.
- **Standard exclusions** (public domain without breach, already known, independently developed, rightfully received from a third party), with the burden of proof on the recipient.
- **No residuals clause** for trade secrets. A residuals clause lets a recipient use information retained in unaided memory, which can undermine secrecy.
- **Survival**: a fixed-term NDA that lapses can weaken a later claim that reasonable measures were maintained. Trade secrets should be protected for as long as they remain secret.
- **Compelled disclosure** procedure, with notice and cooperation to seek a protective order.
- **Return or destruction** with written certification, including copies held by sub-tiers.
- **Remedies**: stipulating irreparable harm and equitable relief helps but does not bind courts.

**Example** (illustrative confidentiality clause with flow-down):

```text
1. "Confidential Information" means all technical, commercial and financial
   information disclosed by or for the Discloser in any form, whether or not
   marked, that a reasonable person would regard as confidential, including
   drawings, CAD models, formulations, process parameters, test data, software,
   tooling designs, forecasts and supplier identities. Oral or visual
   disclosures are covered whether or not later confirmed in writing.
2. The Recipient shall (a) use Confidential Information solely to perform this
   Agreement (the "Permitted Purpose"); (b) disclose it only to personnel and
   approved Sub-Tier Suppliers who need to know it for the Permitted Purpose
   and who are bound in writing by obligations at least as protective as this
   Agreement; (c) protect it with the security measures in Schedule 3 and no
   less than reasonable care; and (d) not reverse engineer, analyze the
   composition of, or disassemble any sample, material or product received from
   the Discloser except as needed for the Permitted Purpose.
3. Exclusions apply only where the Recipient proves by written records that
   the information (a) is or becomes public other than through breach,
   (b) was lawfully known to the Recipient before disclosure, (c) was
   independently developed without use of Confidential Information, or
   (d) was lawfully received from a third party without restriction.
4. No right to use information retained in unaided memory is granted.
5. Obligations continue for seven (7) years after termination and, for any
   trade secret, for as long as it remains a trade secret other than through
   the Recipient's breach.
6. Within thirty (30) days after request or termination, the Recipient shall
   return or destroy all Confidential Information, including copies held by
   Sub-Tier Suppliers, and certify completion in writing.
7. The Recipient is liable for the acts and omissions of each Sub-Tier Supplier
   to which it discloses Confidential Information, and shall procure that the
   Discloser may enforce the Sub-Tier Supplier's confidentiality obligations
   directly.
8. Nothing in this Agreement limits immunity under 18 U.S.C. Section 1833(b)
   for confidential disclosure of a trade secret to a government official or an
   attorney solely for the purpose of reporting or investigating a suspected
   violation of law, or in a sealed court filing.
```

#### License Scope and Sublicensing Across Tiers

A license grant should state:

- **Licensed rights** (make, have made, use, sell, modify), **field of use** and **territory**.
- **Exclusivity** (sole, exclusive or non-exclusive).
- **Sublicensing and "have made" rights**: whether Tier 1 may extend the license to Tier 2 and Tier 3, under what conditions (written flow-down, approval list, direct enforcement by the licensor), and with what audit access.
- **Duration, termination and survival**: especially for licenses needed for continuity of supply.
- **Change of control**: whether a supplier acquired by a competitor retains access.

#### Minimum Flow-Down Content

| Flow-down term | Why it matters in a tiered chain |
| --- | --- |
| Confidentiality and non-use | Preserves "reasonable measures" at each hop |
| Prohibition on reverse engineering | Removes the lawful reverse-engineering route by contract |
| Assignment or license of foreground IP | Prevents ownership gaps in sub-tier inventions |
| Employee and contractor agreements, including DTSA notice | Protects against personnel leakage and keeps exemplary damages available |
| Marking, return and destruction | Controls lifecycle of copies and samples |
| Audit and inspection rights | Enables verification of controls |
| Notification of incidents | Early warning for containment and legal deadlines |
| Provenance warranty | Reduces taint and downstream misappropriation risk |
| Government data-rights markings and clauses | Preserves limited or restricted rights in regulated work |
| Approval of further sub-tier disclosure | Limits the number of holders |

#### IP Indemnity and Warranty Design

Relevant defaults:

- **UCC §2-312(3)**: a merchant seller warrants that goods are delivered free of rightful third-party infringement claims, but if the buyer furnished the specifications, the buyer must hold the seller harmless for claims arising from compliance with them.
- **CISG Art. 42**: the seller must deliver goods free of third-party IP rights that it knew of or could not have been unaware of, limited to the State of resale or use contemplated or the buyer's place of business. Art. 42(2) excludes cases where the buyer knew of the right, or where the right results from compliance with the buyer's technical drawings, designs or formulae.

Key drafting points:

- **Scope**: infringement and misappropriation of patents, copyrights, trademarks and trade secrets by the product, its manufacture or its use as intended.
- **Carve-outs**: buyer specifications (where the supplier could not reasonably detect the infringement), unauthorized modifications, and unforeseen combinations.
- **Remedies when a claim arises**: procure the right to continue, modify or replace without loss of function or compliance, or refund plus requalification and re-sourcing costs.
- **Control of defense and settlement**, prompt notice, and cooperation duties.
- **Cap treatment**: IP indemnities are commonly uncapped or subject to a higher "super-cap".

**Liability gap refresher.** A liability gap is the portion of a loss a party must absorb because its downstream exposure exceeds what it can recover upstream:

$$G = L_{down} - R_{up}$$

Here $L_{down}$ is the loss owed downstream and $R_{up}$ is the recovery available from the upstream supplier after caps, exclusions and carve-outs. If the OEM receives an uncapped IP indemnity from a Tier 1 supplier but the Tier 1 supplier receives only a capped indemnity from its Tier 2 supplier, then $G$ is positive whenever an infringement loss exceeds the upstream cap. Aligning indemnity scope, caps and carve-outs across tiers closes the gap.

**Example** (illustrative IP indemnity clause):

```text
Supplier shall defend, indemnify and hold harmless Buyer from third-party claims
alleging that the Products, or their manufacture as performed by Supplier or its
Sub-Tier Suppliers, infringe or misappropriate any patent, copyright, trademark,
trade secret or other intellectual property right, and shall pay resulting
damages, settlements and reasonable defense costs. If a claim arises or is
likely, Supplier shall at its expense (a) procure the right for Buyer to
continue use, (b) modify or replace the Product without loss of function or
regulatory compliance, or, if neither is commercially reasonable, (c) refund the
price paid and reimburse reasonable requalification and re-sourcing costs.
Supplier is not liable to the extent a claim arises solely from (i) Buyer's
specification where Supplier had no reasonable ability to detect the
infringement, (ii) modification not authorized by Supplier, or (iii) combination
with items not supplied by Supplier where the claim would not have arisen but
for the combination and the combination was not contemplated by the
specification. This indemnity is subject to the Super-Cap in Clause [X] and
survives termination.
```

#### Tooling, Escrow and Step-In

- **Tooling**: mark customer-owned tools, record them in an asset register, state the right to enter and remove them, and require insurance. Because liens and insolvency rules vary, tooling-access and removal rights should be confirmed against local law.
- **Escrow**: deposit source code, design files, process documentation or critical formulations with a neutral agent. Release triggers typically include supplier insolvency, cessation of business or support, and prolonged failure to supply. Verification (testing that the deposit builds or reproduces the product) is as important as the deposit.
- **Step-in and second-source rights**: contractual rights to use deposited materials and tooling to qualify an alternative source, with a license limited to continuity of supply.
- **Supplier insolvency (US)**: under 11 U.S.C. §365(n), a licensee of certain IP (not including trademarks) can elect to retain its rights if a debtor-licensor rejects the license. *Mission Product Holdings v. Tempnology* (2019) held that rejection is a breach and does not terminate a trademark licensee's rights. Other jurisdictions provide weaker or different protections, so escrow and contractual triggers remain important.

#### Employee Mobility, Non-Solicitation and Non-Competes

- Non-compete enforceability varies widely. California voids most employee non-competes (Bus. & Prof. Code §16600). The FTC's 2024 Non-Compete Rule was set aside nationwide by a federal court (*Ryan LLC v. FTC*, N.D. Tex. 2024). [Unverified: confirm current status of any appeal or successor federal action.]
- Supplier-to-customer **no-hire or non-solicitation clauses** should be narrow, ancillary to a legitimate collaboration and limited in time. Naked no-poach agreements can raise antitrust concerns.
- Practical controls are often more effective: access logging, role-based access, exit interviews, return of devices and reminders of continuing confidentiality duties.

#### Competition-Law Limits on IP Clauses

IP licenses are generally pro-competitive, but some terms attract scrutiny:

- **Grant-back clauses** (requiring licensees to license improvements back), **no-challenge clauses**, **field-of-use** and **territorial restrictions**, **exclusive dealing**, and **royalty structures** that extend beyond the IP.
- US reference: the DOJ/FTC Antitrust Guidelines for the Licensing of Intellectual Property (2017).
- EU reference: the Technology Transfer Block Exemption Regulation (TTBER) and its guidelines. [Unverified: Regulation (EU) No 316/2014 was due to expire on 30 April 2026. Confirm the successor regulation and guidelines in force.]

### Technical and Organizational Protection Architecture

#### Disclosure Models

The most effective protection is deciding what not to disclose.

| Model | Description | Secret exposure | Typical use |
| --- | --- | --- | --- |
| Build-to-print | Buyer provides complete drawings and specifications | High: full design disclosed | Machined and stamped parts |
| Build-to-spec | Buyer provides functional and interface specifications; supplier designs | Medium: supplier IP grows | Electronics modules |
| Black-box | Supplier delivers a sealed unit; buyer discloses only interfaces | Low for buyer's secrets; higher dependence on supplier | Sensors, controllers |
| Split manufacturing | Recipe or process fragmented across suppliers; integration in-house | Lowest per-supplier exposure; higher coordination cost | Alloys, formulations, multi-step processes |
| Consigned critical input | Buyer supplies a coded proprietary input (additive, catalyst, pre-blend) | Low: supplier does not see composition | Coatings, specialty chemicals |
| Co-development | Joint R&D with shared know-how | Highest mutual exposure | New technology platforms |

#### Classification and Handling

| Class | Examples | Handling |
| --- | --- | --- |
| Crown jewel | Formulations, process parameters, core algorithms, source code | Named individuals, controlled environment or clean room, view-only access, no download, full logging, separate confidentiality agreement |
| Restricted | Complete CAD models, cost breakdowns, test specifications | Secure portal, need-to-know groups, encryption, watermarking |
| Confidential | Partial drawings, forecasts, supplier lists | Standard NDA, encrypted transfer |
| Internal or public | Marketing, published standards | Normal handling |

#### Technical Controls

- **Information rights management and view-only portals** for CAD and PLM (product lifecycle management) data, with per-user watermarking so leaks can be traced.
- **Partial or derived models**: share simplified geometry or interface envelopes rather than full models.
- **Encryption, key management and data loss prevention** for transfers and repositories.
- **Logging and access reviews**: evidence for both detection and legal "reasonable measures" arguments.
- **Clean rooms** for crown-jewel disclosure, with controlled entry, no personal devices and supervised access.
- **Sample and material control**: serialization, tamper-evident packaging, taggants or markers that identify the origin of material, and chain-of-custody records.
- **Regulatory master files** in regulated industries: in pharmaceuticals, a supplier can file confidential process information directly with the regulator (for example, a US FDA Drug Master File or an EU Active Substance Master File) and authorize its customers to reference it, so the supplier protects its secrets without disclosing them to the customer.

#### Standards and Frameworks

| Standard or program | Focus |
| --- | --- |
| ISO/IEC 27001 | Information security management systems |
| ISO/IEC 27036 | Information security in supplier relationships |
| NIST SP 800-171 | Protecting controlled unclassified information in non-federal systems |
| CMMC (US Department of Defense) | Assessment of supplier cybersecurity maturity. [Unverified: confirm the current phase-in dates and assessment levels required in solicitations] |
| TISAX (ENX / VDA ISA) | Automotive information security assessments shared across the supply chain |
| NIST SP 800-161 Rev. 1 | Cybersecurity supply chain risk management |
| ISO 56005 | Intellectual property management in innovation |
| SAE AS5553 / AS6081 | Counterfeit electronic part avoidance and distributor controls |

#### Decision Flow for Disclosure to a Supplier

```mermaid
flowchart TD
    A["Request to disclose information to a supplier"] --> B{"Is it a trade secret or crown-jewel IP?"}
    B -- "Yes" --> C{"Can the function be specified without revealing the secret?"}
    C -- "Yes" --> D["Disclose functional spec only; keep recipe in-house or in escrow"]
    C -- "No" --> E{"Can the secret be segmented across suppliers?"}
    E -- "Yes" --> F["Split manufacturing: each tier receives a fragment"]
    E -- "No" --> G["Full disclosure only under enhanced controls: clean room, named individuals, audit rights"]
    B -- "No" --> H{"Is a signed NDA with flow-down in force?"}
    D --> H
    F --> H
    G --> H
    H -- "No" --> I["Stop: execute NDA and IP schedule first"]
    H -- "Yes" --> J["Mark, log and release through a controlled channel"]
    J --> K["Monitor, audit, and recover or destroy at exit"]
```

### Quantitative Models

#### Chain Secrecy Probability

Let $q_i$ be the probability that a leakage event occurs at recipient $i$ in a given year. If events are independent, the probability that the secret remains intact across $n$ recipients is:

$$P_{intact} = \prod_{i=1}^{n}\left(1 - q_i\right)$$

For $q_i = 0.02$ at each recipient, four recipients give $P_{intact} = 0.98^4 \approx 0.9224$, and twelve recipients give $0.98^{12} \approx 0.7847$. The probability falls as recipients are added. [Inference: this is a simplified model. Real leak events are correlated, for example through shared employees or shared cloud systems, and $q_i$ is hard to estimate.]

#### Expected Loss with Segmentation

Let $V$ be the value of the secret, and let $s_i$ be the fraction of that value exposed to recipient $i$ (the completeness of what recipient $i$ can reconstruct). Expected annual loss is approximately:

$$E[L] = V \sum_{i=1}^{n} q_i \cdot s_i$$

Segmentation reduces $\sum s_i$ by fragmenting disclosure. [Inference: linear exposure is an approximation. Some fragments are worth more than their share, and collusion among recipients can reassemble the whole.]

#### Valuing the Asset (Relief from Royalty)

To size exposure, set indemnity caps or justify protection spend, a common income-approach method values IP by the royalty the owner avoids paying:

$$V = \sum_{t=1}^{T} \frac{r \cdot S_t \cdot (1 - \tau)}{(1 + d)^t}$$

where $r$ is the royalty rate, $S_t$ is sales attributable to the IP in year $t$, $\tau$ is the tax rate, and $d$ is the discount rate.

**Example**: with $r = 3\%$, constant sales of $200M per year, $\tau = 25\%$, $d = 10\%$ and $T = 5$:

- Annual after-tax royalty savings: $0.03 \times 200 \times 0.75 = \$4.5\text{M}$
- Five-year annuity factor at 10%: $\approx 3.7908$
- $V \approx 4.5 \times 3.7908 \approx \$17.06\text{M}$

Valuation results depend heavily on assumed royalty rates and useful life. Litigation damages are determined by different legal standards.

### Cross-Border and Jurisdictional Considerations

- **Match filings to the supply footprint**: file patents where products are made as well as where they are sold, so that production can be stopped at the source.
- **Register trademarks early** in first-to-file jurisdictions, including local-language marks, to prevent squatting by suppliers or distributors.
- **Forced or pressured technology transfer**: China's Foreign Investment Law (effective 1 January 2020) prohibits administrative organs from forcing technology transfer by administrative means and encourages voluntary, commercially negotiated cooperation. Joint ventures and local-partner requirements still deserve careful structuring, including limits on technology scope and independent protection of crown-jewel know-how.
- **Technology import and export rules**: some jurisdictions regulate technology licensing contracts and restrict export of listed technologies. Terms may also be limited by local competition law, so counsel should confirm current text before drafting cross-border licenses.
- **Export controls**: regimes such as the US Export Administration Regulations and ITAR regulate transfers of controlled technology and technical data, including release to foreign nationals and transfers to overseas suppliers. IP transfer plans should be screened for export-control classification before disclosure.
- **Data localization and transfer rules** can restrict where technical or personal data is stored and how it moves across borders.
- **Enforcement venue**: interim relief (injunctions, seizure, preservation orders) differs in availability and speed across countries. Arbitration under rules such as ICC or WIPO, enforceable under the New York Convention in more than 170 states, suits confidential technology disputes because proceedings can be kept private, but arbitral tribunals have limited power over non-parties and urgent relief may still need national courts.
- **Extraterritorial reach**: the DTSA (18 U.S.C. §1837) can reach conduct outside the US where an act in furtherance occurred in the US or the offender is a US person or entity. Courts have applied this in large cross-border cases (for example, *Motorola Solutions v. Hytera*, 7th Cir. 2024). [Unverified: confirm the holding's scope and later procedural history before relying on it.]

### Detection, Incident Response and Enforcement

#### Indicators of Leakage

- A competitor launches a product with unusual similarity to the owner's design or process.
- A supplier's output, yields or capabilities change suddenly after receiving information.
- Unexplained sales of the owner's branded or specified goods outside authorized channels.
- Anomalous downloads, off-hours access or bulk exports from supplier portals.
- Departure of supplier staff to a competitor, followed by technical overlap.

#### Response Flow

```mermaid
flowchart TD
    A["Indicator of leakage or misappropriation"] --> B["Preserve evidence and issue legal hold"]
    B --> C["Privileged investigation by counsel with forensic support"]
    C --> D{"Credible evidence of misappropriation?"}
    D -- "No" --> E["Document findings and strengthen controls"]
    D -- "Yes" --> F["Contain: revoke access, give contractual notice, demand cease and return"]
    F --> G{"Imminent harm or risk of dissipation?"}
    G -- "Yes" --> H["Seek urgent relief: injunction, seizure or search order"]
    G -- "No" --> I["Negotiate, mediate, or start arbitration or litigation"]
    H --> J["Assess customs, ITC and criminal referral options"]
    I --> J
    J --> K["Remediate: supplier audit, requalification, contract changes"]
```

#### Evidence and Procedure

- **Preserve** access logs, watermark records, NDAs, disclosure records, correspondence and version histories. Reasonable-measures arguments are won on records.
- **Maintain privilege** by directing the investigation through counsel.
- **Identify the secret with particularity**: many courts require a plaintiff to describe the claimed trade secret with reasonable specificity before discovery. Maintain a trade secret register to support this.
- **Protect secrecy in proceedings**: use protective orders, sealing and (in arbitration) confidentiality undertakings.
- **Mind the clock**: the DTSA has a three-year limitation period from discovery or reasonable discovery, and the EU Directive caps national periods at six years. Contractual claims have separate limits.
- **Border and trade remedies**: customs seizure of infringing goods, and ITC exclusion orders where US import is involved.

### Worked Example: Cathode Material Formulation Across Four Tiers

**Example**

An OEM has developed a proprietary cathode formulation for an EV battery. The formulation (dopant ratios and sintering profile) is its crown-jewel trade secret, valued in an internal assessment at V = $50M (illustrative). The chain is the OEM, a Tier 1 cell manufacturer, a Tier 2 cathode active-material producer, a Tier 3 precursor supplier, and a contract testing laboratory. Assume an annual leakage probability of 0.02 per recipient.

**Scenario A: Full disclosure with weak flow-down.** The OEM gives the complete recipe to Tier 1 under an NDA. Tier 1 forwards it to Tier 2, and onward to Tier 3 and the testing lab, with no written confidentiality terms below Tier 1. A Tier 2 engineer later joins a competitor.

**Scenario B: Segmented disclosure with flow-down.** The OEM retains the dopant ratio, supplying a pre-blended coded additive from a separate source. Tier 1 receives the cell-level specification, Tier 2 receives only the sintering window needed to process the material, and Tier 3 receives only a precursor purity specification. The testing lab receives acceptance criteria with no composition. A tripartite confidentiality agreement gives the OEM direct enforcement rights against Tier 2. All employees sign confidentiality and invention-assignment agreements that include the DTSA notice.

**Legal position in Scenario A after the leak**

| Party | Contract claim by OEM | Statutory trade secret claim | Notes |
| --- | --- | --- | --- |
| Tier 1 | Yes, for breach of the NDA if onward disclosure required flow-down or consent | Possible | Tier 1 may be liable for the sub-tier's acts if the contract says so |
| Tier 2 | No, because there is no privity of contract (only parties to a contract can enforce it) | Possible, but the OEM must show the information was still secret and that Tier 2 acquired it under a duty or knew or had reason to know of the duty | The absence of any NDA below Tier 1 gives the defendant a "no reasonable measures" argument |
| Departed engineer | None with the OEM | Possible, if the engineer misappropriated | Employment-contract rights belong to Tier 2, not the OEM |
| Competitor | None | Possible, if it knew or should have known of the improper source | EU Art. 4(4) and DTSA downstream-knowledge provisions apply |

**Output**

| Metric | Scenario A | Scenario B |
| --- | --- | --- |
| Recipients holding any of the secret | 4 (all full copies, $s_i = 1.0$ each) | 4 ($s_i$ = 0.5, 0.3, 0.1, 0.1) |
| $\sum s_i$ | 4.0 | 1.0 |
| $P_{intact}$ at $q = 0.02$ per recipient | $0.98^4 \approx 92.2\%$ | Same recipient count, but no recipient can reconstruct the whole |
| Expected annual loss $E[L] = V \cdot q \cdot \sum s_i$ | $50 \times 0.02 \times 4.0 = \$4.0\text{M}$ | $50 \times 0.02 \times 1.0 = \$1.0\text{M}$ |
| Annual cost of controls (illustrative) | Minimal | $0.6M |
| Net expected annual benefit of Scenario B | Baseline | $4.0 - (1.0 + 0.6) = \$2.4\text{M}$ |
| OEM enforcement position | Weak: no sub-tier privity; reasonable-measures vulnerability | Stronger: direct tripartite rights, documented measures, limited exposure per holder |

**Conclusion**: the segmentation and contractual architecture reduces modeled expected loss and strengthens the OEM's legal position at the same time. The numbers rely on a simplified independent-leakage model and illustrative probabilities. The qualitative result, that fragmenting the secret and extending enforceable duties to every holder beats relying on a single NDA at the first tier, holds across a wide range of assumptions.

### Governance and Operating Practice

- **Trade secret register**: an inventory of crown-jewel and restricted information, owners, locations, recipients and the legal basis for each disclosure.
- **Supplier onboarding diligence**: IP provenance questionnaires, review of the supplier's other customers and employee mobility, security assessment, and verification of sub-tier flow-down.
- **Approved sub-tier list**: no further disclosure without approval.
- **IP and security reviews at change events**: new sub-tiers, site moves, mergers, change of control and product transfers between facilities.
- **Training and awareness** for engineers, buyers and supplier-facing staff. Buyers handle RFQs and drawings and are frequent leakage points.
- **Periodic audits** of supplier controls with corrective-action tracking.
- **Exit procedures**: retrieval and destruction, certification, access revocation, tooling removal, and reminders of continuing duties.
- **Contract analytics**: tools can extract and compare IP clauses across tiers. [Inference: extraction accuracy varies and results should be validated by legal review.]

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| NDA only at the first tier | Secrecy status and enforcement fail at sub-tiers | Flow-down, approval of sub-tier recipients and direct enforcement rights |
| Releasing full drawings at RFQ | Losing bidders keep the design | NDA before release; return or destroy on loss of bid |
| Fixed-term NDA for trade secrets | Argument that secrecy measures lapsed | Survival for as long as the information remains secret |
| Residuals clause accepted by default | Recipients can use remembered know-how | Delete or limit to non-trade-secret information |
| No reverse-engineering prohibition | Lawful route to the secret via teardown or analysis | Contractual ban on analysis of samples and materials |
| Relying on work-for-hire | Ownership gaps, especially with contractors and in civil-law jurisdictions | Express assignment plus license of background IP |
| Default joint ownership | Blocked licensing or enforcement, divergent rules by country | Avoid by design; specify shares and exploitation rights |
| Mismatched IP indemnity caps across tiers | Tier 1 liability gap | Align scope, caps and carve-outs; super-cap for IP |
| Ignoring provenance of supplier know-how | Exposure to taint and downstream misappropriation claims | Warranties, audits, clean-room onboarding |
| Missing DTSA notice in employee and contractor agreements | Loss of exemplary damages and fees against that individual | Include the notice in all relevant agreements |
| Single-country filings | Cannot stop production in unfiled manufacturing countries | Align filings with manufacturing and sales footprint |
| Unreconciled production and scrap | Overruns and diversion | Material reconciliation and certified destruction |
| No escrow or exit plan | Continuity and access lost on supplier failure | Verified escrow with defined release triggers |
| Weak government data-rights marking | Loss of limited or restricted rights | Marking procedures and flow-down of the correct clauses |

**Conclusion**

Intellectual property and trade secret protection in a tiered supply chain is a combined legal, contractual and technical discipline. Law supplies the rights: patents, copyright, trademarks and trade secrets, each with territorial and evidentiary limits. Contracts decide who owns what, who may use it, who must protect it and who pays when it is infringed or leaked. Technical architecture determines how much any single party can leak at all. The strongest programs minimize what each tier receives, bind every holder in writing with enforceable duties, align indemnities across tiers, and keep records that prove the measures were real.

**Related Topics**

- Export controls and technology transfer screening
- Data protection, cybersecurity and supplier information security requirements
- Supply chain due diligence and sub-tier visibility
- Contract law, liability allocation and risk transfer across tiers
- Antitrust and competition law in supplier collaboration and licensing
- Standard-essential patents and FRAND licensing in component supply
- Open-source software compliance and SBOM management
- Counterfeit detection, serialization and anti-diversion programs
- Source code and design escrow structuring
- Supplier insolvency and continuity-of-supply planning
- International arbitration for technology disputes
- Employee invention rights and cross-border employment agreements