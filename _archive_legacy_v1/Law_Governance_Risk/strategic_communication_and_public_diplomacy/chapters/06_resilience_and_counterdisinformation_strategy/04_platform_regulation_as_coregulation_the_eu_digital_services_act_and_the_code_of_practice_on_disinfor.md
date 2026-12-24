## Platform Regulation as Co-Regulation: The EU Digital Services Act and the Code of Practice on Disinformation

### Theoretical Framing: Why Co-Regulation as a Governance Mode

Public diplomacy and information-environment scholarship distinguishes between three governance modes for platform harms: state regulation (binding law, state enforcement), self-regulation (industry sets and enforces its own rules, no state role), and co-regulation (industry commitments are drafted collaboratively but are anchored to, monitored by, and ultimately enforceable under a statutory backstop). The EU's approach to disinformation governance is a paradigmatic case of co-regulation, and understanding this taxonomy matters because it determines who bears the burden of defining "disinformation," what recourse exists when platforms under-comply, and how compatible the regime is with First Amendment-style free-expression protections that a treaty-based, EU-only mechanism does not have to satisfy in the same way U.S. domestic law would.

This item documents the architecture and mechanics of two linked instruments: the **Digital Services Act (DSA)**, Regulation (EU) 2022/2065, a binding EU regulation; and the **Code of Practice on Disinformation** (2018, strengthened 2022), a voluntary multi-stakeholder instrument that was formally integrated into the DSA's co-regulatory framework as a recognized **Code of Conduct** in 2025. Because this bridges regulatory theory and platform technical architecture, the item proceeds in three layers: (1) the legal/institutional design, (2) the technical obligations the DSA imposes on platform systems, and (3) the specific commitments of the Code and their enforcement status.

---

### Part 1: The Digital Services Act — Legal Architecture

#### Scope and Tiered Obligations

The DSA regulates "intermediary services" — hosting providers, online platforms, and search engines operating in the EU — with obligations that scale by platform size and risk. The critical tier for disinformation governance is the **Very Large Online Platform (VLOP)** and **Very Large Online Search Engine (VLOSE)** designation, triggered at more than 45 million monthly active users in the EU (roughly 10% of the EU population). Designated VLOPs/VLOSEs include Meta's Facebook and Instagram, TikTok, YouTube, X, Google Search, and Bing, among others. This tiering matters conceptually: the DSA is not a general speech code — most of its disinformation-relevant machinery applies only to platforms whose *scale* gives their recommendation systems systemic reach into public discourse, which is the regulatory analog of the soft-power concept that influence operates through aggregate exposure and network centrality rather than individual message content.

#### Article 34/35: Systemic Risk Assessment and Mitigation

The operative legal hook for disinformation is not a content-removal mandate but a **systemic risk framework**:

- **Article 34** requires VLOPs/VLOSEs to conduct annual risk assessments identifying "systemic risks" stemming from the design, functioning, and use of their services — explicitly including risks to civic discourse and electoral processes, and the "actual or foreseeable negative effects" of disinformation and coordinated manipulation campaigns.
- **Article 35** requires platforms to implement "reasonable, proportionate, and effective" mitigation measures against risks identified under Article 34.

This is the structural design choice the European Commission has repeatedly emphasized: the DSA's approach zeroes in on transparency, accountability, and systemic risk, targeting opaque recommender algorithms and ad networks that shape what users see, rather than going after individual pieces of content. Technically, this means the statute regulates the **incentive structure and design parameters of the recommendation system** — ranking signals, ad-targeting granularity, account-authenticity verification pipelines — rather than adjudicating the truth value of individual posts. This is a meaningfully different regulatory object than, for example, a defamation or fake-news criminal statute, and it is the feature most defenders cite to counter "censorship regime" characterizations, while critics argue that the definition of "systemic risk to civic discourse" is itself vague enough to create indirect pressure toward over-moderation (the "collateral censorship" critique, discussed in Part 4). [Tech Policy Press](https://www.techpolicy.press/eu-disinformation-code-takes-effect-amid-censorship-claims-and-trade-tensions/)

#### Article 40: Data Access for Researchers

A technically important but often underemphasized provision, Article 40 obligates VLOPs/VLOSEs to provide vetted researchers with access to platform data — including, under specified conditions, data relevant to studying systemic risks such as disinformation spread. This is the provision that, in principle, converts opaque platform-internal metrics (engagement velocity, amplification patterns, network structure) into externally auditable data, which is a prerequisite for any of the "resilience" measurement work covered elsewhere in this chapter.

#### Article 26/39: Advertising Transparency

The DSA mandates that platforms disclose, for every ad shown, the identity of the advertiser, the entity that paid, and the main parameters used for targeting. This is a direct countermeasure to a specific technical vector: **micro-targeted political advertising**, where narrow audience segmentation (based on inferred psychographic or demographic clusters) allows a sponsor to run mutually contradictory messages to different sub-audiences without public accountability — a tactic documented in the Facebook–Cambridge Analytica data-harvesting case, where inferred personality-trait models were used to construct targeted persuasion audiences. [Inference: the DSA's ad-transparency requirement is best understood as a direct legislative response to that documented mechanism, though the statute itself does not cite Cambridge Analytica by name.]

#### Enforcement Structure

Non-compliance with DSA obligations can trigger fines of up to 6% of global annual turnover, investigatory powers exercised by the European Commission (for VLOPs/VLOSEs specifically — a centralization decision distinct from most DSA enforcement, which sits with national Digital Services Coordinators), and, in extreme cases, temporary suspension of service in the EU.

---

### Part 2: The Code of Practice on Disinformation — From Self-Regulation to Co-Regulation

#### Origins and Evolution

The EU Code of Practice on Disinformation, established in 2018, was the world's first voluntary self-regulatory instrument for online platforms, setting standards and commitments to fight disinformation. The Code was strengthened in June 2022, with 34 signatories agreeing to increase the transparency and accountability of their platforms' actions. In its original form, the Code was pure self-regulation: signatories (Google, Meta, Microsoft, TikTok, and others) committed to specific measures but faced no statutory consequence for under-delivery, and enforcement relied entirely on reputational pressure and periodic Commission monitoring reports. [europa](https://commission.europa.eu/topics/countering-information-manipulation/strengthening-online-platforms-responsibility_en)[europa](https://commission.europa.eu/topics/countering-information-manipulation/strengthening-online-platforms-responsibility_en)

#### The Commitments (2022 Strengthened Code)

The 2022 Code organizes signatory commitments into clusters that map onto specific technical intervention points in the information supply chain:

- **Demonetization**: cutting off ad-revenue flows to disinformation actors and sites, targeting the *financial incentive layer* of the disinformation economy rather than the content itself.
- **Political advertising transparency**: labeling and disclosure requirements for issue and political ads, overlapping with DSA Article 39.
- **Service integrity**: measures against **coordinated inauthentic behavior** (CIB) — a term of art (originating in Meta's platform-integrity taxonomy and now used across the field) denoting networks of accounts that mask their coordination or true identity to artificially amplify content, as distinct from organic virality or legitimate coordinated advocacy. Signatories commit to detecting and disrupting CIB networks, bot networks, and fake engagement.
- **Empowering users**: media literacy tools, labeling of manipulated media (deepfakes), and providing users with signals about content provenance.
- **Empowering the research and fact-checking community**: data access and support for independent fact-checking organizations.
- **Monitoring**: signatories report periodically via a public **Transparency Centre**, and a permanent Task-force (including civil society, fact-checkers, and Commission observers) oversees implementation.

#### Integration into the DSA as a Recognized Code of Conduct

The regulatory-design innovation covered by this item's title is the mechanism by which a voluntary code becomes co-regulatory: the Commission and the European Board for Digital Services endorsed the integration of the voluntary Code of Practice on Disinformation into the framework of the Digital Services Act, a step that makes the Code a benchmark for determining platforms' compliance with the DSA. Mechanically, in January 2025 the signatories — including companies designated under the DSA as VLOPs/VLOSEs such as Google, Meta, Microsoft, and TikTok — submitted documentation supporting conversion of the voluntary Code into a formal DSA Code of Conduct, and the Commission and Board adopted positive assessments against the DSA's statutory criteria for such recognition. [European Commission](https://digital-strategy.ec.europa.eu/en/news/commission-endorses-integration-voluntary-code-practice-disinformation-digital-services-act)[European Commission](https://digital-strategy.ec.europa.eu/en/news/commission-endorses-integration-voluntary-code-practice-disinformation-digital-services-act)

This produces the defining co-regulatory logic: **adherence to the Code's voluntary commitments becomes admissible, and increasingly load-bearing, evidence in the statutory Article 34/35 systemic-risk-mitigation assessment.** A platform that ignores Code commitments does not automatically violate the DSA, but a regulator evaluating whether a platform's mitigation measures were "reasonable, proportionate, and effective" under Article 35 can point to the Code as the sector's own articulated definition of reasonable practice — shifting the evidentiary burden onto a non-adherent platform to justify why it fell short of an industry-authored benchmark it either signed or that its major competitors signed.

As of the formal effective date, the Code forms part of the co-regulatory framework of the Digital Services Act, signatories' adherence to its commitments is subject to independent annual auditing, and the Code serves as a relevant benchmark for determining compliance with Article 35 of the DSA. The Code became fully enforceable from 1 July 2025, at which point compliance became subject to independent audits aligned with the DSA's broader supervisory and enforcement mechanisms. [European Commission](https://digital-strategy.ec.europa.eu/en/news/code-conduct-disinformation-signatories-publish-their-latest-reports-codes-transparency-0)[MediaLaws](https://www.medialaws.eu/strengthening-the-eus-digital-landscape-integration-of-the-revised-code-of-conduct-on-hate-speech-and-the-code-of-practice-on-disinformation-into-the-dsa/)

#### Below is the co-regulatory pathway diagrammed as a control-flow structure

```mermaid
flowchart TD
    A["Voluntary Code of Practice 2018"] --> B["Strengthened Code 2022 (34 signatories)"]
    B --> C["Signatories request DSA recognition (Jan 2025)"]
    C --> D["Commission and EBDS positive assessment (Feb 2025)"]
    D --> E["Code becomes DSA Code of Conduct (effective 1 Jul 2025)"]
    E --> F["Independent annual audits begin"]
    E --> G["Code becomes benchmark for Article 35 mitigation adequacy"]
    G --> H["Non-adherence usable as evidence in DSA systemic-risk enforcement"]
    F --> I["Transparency Centre public reporting"]
```

---

### Part 3: Documented Erosion — The Limits of Co-Regulatory Leverage

A theoretically important empirical finding complicates the "co-regulation strengthens compliance" narrative: according to a report from Democracy Reporting International, between 2022 and 2025, platforms reduced the number of measures they had committed to in the Code by 31%. The Code has seen significant rollbacks, including at X, which left the Code altogether following its acquisition by Elon Musk, as well as reductions in commitments from Google and Microsoft. [Tech Policy Press](https://www.techpolicy.press/the-eus-code-of-practice-on-disinformation-is-now-part-of-the-digital-services-act-what-does-it-mean/)[Tech Policy Press](https://www.techpolicy.press/the-eus-code-of-practice-on-disinformation-is-now-part-of-the-digital-services-act-what-does-it-mean/)

This is a directly relevant case for a systems-oriented reading of platform governance: it demonstrates that **voluntary commitment density is not monotonically increasing under co-regulatory pressure**, and that the "soft" component of co-regulation (reputational and multi-stakeholder pressure) can be unilaterally exited by a signatory at low cost *before* the statutory backstop (Article 35 enforcement) becomes the operative constraint. X's departure from the Code did not remove X (as a VLOP) from DSA obligations — Article 34/35 risk-assessment duties remain binding regardless of Code membership — but it did remove X from the specific, granular commitments and public Transparency Centre reporting that gave outside researchers visibility into its disinformation-mitigation posture, illustrating a gap between "regulated by the DSA" and "transparent under the Code."

This matters directly for resilience strategy: a co-regulatory instrument's value depends on (a) the statutory backstop being credible and consistently enforced, and (b) the *measurement infrastructure* (Transparency Centre reports, Article 40 researcher data access) staying populated by signatories — both of which are shown by this case to be contestable rather than guaranteed once initial multi-stakeholder buy-in erodes.

---

### Part 4: The Policy Debate — Strongest Form of Each Side

#### The Case For This Model

Proponents argue that systemic-risk regulation targeting recommendation-system design and advertising infrastructure (rather than individual content adjudication) threads the needle between unchecked platform power and state censorship of speech. The Commission's own framing captures this: the Code is not geared toward content removal but rather creates a transparent, fair, and safe online environment while fully upholding freedom of expression. By regulating *process* (risk assessment, mitigation measures, ad transparency, researcher data access) instead of *content*, the DSA avoids the state directly deciding what counts as "true" or "false" — arguably the most defensible design for a liberal-democratic disinformation regime, since it preserves the Millian/marketplace-of-ideas commitment to not having government arbitrate truth while still addressing platform-specific market failures (externalities of engagement-optimized ranking, information asymmetry about ad targeting) that classical free-speech doctrine did not anticipate. [Tech Policy Press](https://www.techpolicy.press/eu-disinformation-code-takes-effect-amid-censorship-claims-and-trade-tensions/)

#### The Case Against / Critical Perspective

Critics raise two distinct lines of objection. First, a **vagueness/collateral-censorship** critique: a related critique argues DSA risk assessments may ignore democracy's actual threats while creating compliance incentives that push platforms toward broader, more precautionary content suppression than the statute technically requires — because a platform facing large fines for "inadequate mitigation" has an asymmetric incentive to over-remove ambiguous content rather than risk regulatory liability, a dynamic structurally similar to the "notice-and-takedown over-removal" problem documented in intermediary-liability scholarship generally. Second, a **U.S. trade-and-speech critique**: the same reporting notes the Code took effect amid censorship claims and trade tensions, reflecting U.S. political and industry arguments (echoed by the Trump administration and some U.S. platforms) that the DSA functions as extraterritorial regulation of American companies' speech-adjacent design choices, and that "systemic risk to civic discourse" is a sufficiently elastic standard that it could be applied asymmetrically against disfavored viewpoints. A separate, narrower critique — that a multi-stakeholder Code cannot by itself serve as a sufficient benchmark for judging genuine commitment to the DSA's underlying objectives — points to the same erosion-of-commitments finding discussed in Part 3 as evidence that industry-authored benchmarks tend toward regulatory capture (the benchmark reflects what industry is willing to commit to, not an independently derived adequacy standard). [EU Disinformation Code Takes Effect Amid Censorship Claims and Trade Tensions | TechPolicy.Press +2](https://www.techpolicy.press/eu-disinformation-code-takes-effect-amid-censorship-claims-and-trade-tensions/)

Both critiques should be held simultaneously by a practitioner: the process-not-content design is a genuine structural safeguard against direct censorship, but it does not eliminate indirect speech-suppression incentives, and the co-regulatory model's credibility is contingent on enforcement follow-through that, per the DRI findings, has been inconsistent.

---

### Part 5: Relevance to Public Diplomacy and Resilience Strategy

For a practitioner audience, the DSA/Code of Conduct regime is best understood as **infrastructure regulation for the information environment** — the diplomatic analog of setting technical standards for a shared commons rather than adjudicating individual disputes within it. Three implications follow:

1. **Attribution and evidentiary basis for statecraft.** Article 40 researcher-data access and Transparency Centre reporting are the closest thing to an institutionalized, auditable evidentiary base for claims about **foreign information manipulation and interference (FIMI)** — a term of art used in EU strategic-communications doctrine (distinct from "disinformation" generally) denoting a pattern of manipulative behavior, often state-linked, employed to deceive or manipulate audiences in a coordinated manner, defined by *behavior* rather than *content falsity*. A robustly enforced co-regulatory transparency regime is a precondition for public diplomacy actors (e.g., the EU's own East StratCom Task Force, or national counter-disinformation units) to make attribution claims that survive scrutiny.
2. **Asymmetric jurisdictional reach.** Because VLOP designation and Article 34/35 duties apply to any platform serving 45 million+ EU monthly users regardless of where the company is headquartered, the DSA is a rare case where an EU regulatory instrument functions as a *de facto* global platform-design constraint (the so-called "Brussels Effect"), which is strategically significant for public-diplomacy actors outside the EU who benefit from platform-level mitigation measures they did not have to legislate themselves.
3. **Fragility of voluntary layers.** The X withdrawal case is the standing cautionary example for resilience planners: any strategy that relies on platform *voluntary* cooperation (rather than the statutory floor) must have a contingency for a major platform exiting that cooperation with limited consequence, particularly when ownership or leadership changes.

---

**Related Topics**

- Foreign Information Manipulation and Interference (FIMI) as an EU analytical framework, distinct from "disinformation"
- Coordinated inauthentic behavior: technical detection signals (network-graph clustering, temporal coordination, device/IP fingerprinting)
- The Brussels Effect and extraterritorial platform regulation
- U.S. content-moderation law compared to the DSA (Section 230, First Amendment doctrine)
- Recommendation-system design and engagement-optimization incentives as a disinformation vector
- Article 40 researcher data access: technical and legal access mechanics
- Election-integrity readiness dialogues and the DSA Election Toolkit (2024)
- Sharp power and authoritarian information operations distinguished from legitimate public diplomacy