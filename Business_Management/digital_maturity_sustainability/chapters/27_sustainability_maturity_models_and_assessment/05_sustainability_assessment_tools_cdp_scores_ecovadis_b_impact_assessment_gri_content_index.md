## Sustainability Assessment Tools (CDP Scores, EcoVadis, B Impact Assessment, GRI Content Index)


### Purpose and Scope

Sustainability assessment tools turn an organization's environmental, social, and governance (ESG) practices into something external parties can compare: a score, a medal, a certification, or a structured disclosure map. This document covers four of them. They answer different questions, serve different audiences, and impose different data and evidence burdens.

| Tool | Operator | Core Question | Output Type |
| --- | --- | --- | --- |
| CDP | CDP (non-profit, London) | How transparent and well-managed are your environmental impacts and risks? | Letter score (D- to A) |
| EcoVadis | EcoVadis (commercial rating provider) | How mature is your sustainability management system, based on evidence? | 0–100 score plus percentile-based medal |
| B Impact Assessment / B Lab Standards | B Lab (non-profit) | Do you meet minimum performance and governance requirements across defined impact topics? | Certification (pass/fail on requirements) |
| GRI Content Index | Global Reporting Initiative (GRI) | Which GRI disclosures did you report, where are they, and what did you omit and why? | Disclosure map (no score) |

**Key Points**

- CDP, EcoVadis, and B Lab **evaluate** an organization. The GRI Content Index **describes** what an organization reported and does not rate performance.
- All four depend on the same underlying evidence: governed data, documented policies, and traceable calculations. A single well-run evidence base can feed all of them.
- Scoring rules, weights, thresholds, and deadlines change between cycles. Treat the figures here as a snapshot as of late October 2026 and confirm them against the current official documents before relying on them.

### Classifying the Tools

Assessment instruments fall into four types. Choosing the wrong mental model leads to the wrong preparation.

1. **Disclosure platform with scoring (CDP).** The organization answers a structured questionnaire. Accredited scorers grade the answers against a published methodology.
2. **Evidence-based rating (EcoVadis).** Analysts review uploaded documents against a sector-, size-, and geography-specific question set. The result is benchmarked against peers.
3. **Certification against standards (B Lab).** The organization must meet defined requirements. Independent verification is part of the process.
4. **Reporting standard and index (GRI).** The organization publishes information, then maps it in a content index to the standard's disclosure numbers.

#### Indicative Positioning

The diagram below places the four tools by primary audience and by the nature of the output. The placement is a simplification [Inference]. In practice CDP responses can be public or private, and EcoVadis scorecards are shared with the buyers who request them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 460" width="100%" role="img" aria-labelledby="pos-title">
<title id="pos-title">Assessment Tool Positioning (svg_diagram)</title>
<rect x="0" y="0" width="780" height="460" fill="#f8fafc" stroke="#cbd5e1" />
<text x="390" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">Assessment Tool Positioning (svg_diagram)</text>
<line x1="90" y1="400" x2="740" y2="400" stroke="#475569" stroke-width="2" />
<line x1="90" y1="400" x2="90" y2="60" stroke="#475569" stroke-width="2" />
<line x1="415" y1="60" x2="415" y2="400" stroke="#94a3b8" stroke-width="1" stroke-dasharray="6,6" />
<line x1="90" y1="230" x2="740" y2="230" stroke="#94a3b8" stroke-width="1" stroke-dasharray="6,6" />
<text x="415" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#334155">Primary audience: buyer-facing (left) to public and investor-facing (right)</text>
<text x="30" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#334155" transform="rotate(-90 30 230)">Output: descriptive (bottom) to evaluative (top)</text>
<circle cx="210" cy="120" r="11" fill="#2563eb" stroke="#1e3a8a" stroke-width="2" />
<text x="228" y="125" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">EcoVadis (rating, private scorecard)</text>
<circle cx="470" cy="160" r="11" fill="#16a34a" stroke="#14532d" stroke-width="2" />
<text x="488" y="165" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">CDP (scored disclosure)</text>
<circle cx="640" cy="95" r="11" fill="#d97706" stroke="#78350f" stroke-width="2" />
<text x="622" y="100" text-anchor="end" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">B Lab Standards (certification)</text>
<circle cx="600" cy="330" r="11" fill="#7c3aed" stroke="#4c1d95" stroke-width="2" />
<text x="582" y="335" text-anchor="end" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">GRI Content Index (descriptive map)</text>
</svg>

### CDP Scores

#### What CDP Is

CDP, formerly the Carbon Disclosure Project, is a global non-profit that runs a disclosure system covering environmental topics such as climate change, water security, and forests. Investors and customers request disclosures from companies, and companies can also disclose voluntarily. CDP's own description is that it scores entities from D- to A, taking them from disclosure through awareness and management to leadership. [cdp](https://cdp.net/en/scores/cdp-scores-explained)

#### Scoring Levels

Scoring is tiered across four levels: Disclosure, Awareness, Management, and Leadership. Each level has a "minus" and a plain variant, giving the D-, D, C-, C, B-, B, A-, and A letters. An entity that was requested to respond but did not, or that gave too little information to be scored, receives an F. [novisto](https://novisto.com/resources/blogs/navigating-cdp-2026-changes-scoring-strategy)

| Level | Letters | What It Rewards |
| --- | --- | --- |
| Disclosure | D-, D | Answering the questions completely, with no management evidence required |
| Awareness | C-, C | Understanding your own impacts, risks, and exposure |
| Management | B-, B | Evidence of actions and systems that manage the issue |
| Leadership | A-, A | Best-practice management and public commitment, subject to essential criteria |

Each scoring category at the Management and Leadership levels is weighted by its relative importance to the overall score. Sector-specific weighting is applied at the Management and Leadership levels. Scoring is carried out by accredited scoring partners trained by CDP. Entities can view the scoring methodology for their own questionnaire in the CDP Portal. [cdp scores explained +3](https://cdp.net/en/scores/cdp-scores-explained)

#### Scoring Architecture

A conceptual model of CDP scoring is:

$$S_b = \frac{\sum_{q \in Q_b} p_q^{\text{earned}}}{\sum_{q \in Q_b} p_q^{\text{avail}}} \times 100\%$$

where $S_b$ is the percentage of points earned at band $b$ (Disclosure, Awareness, Management, or Leadership) and $Q_b$ is the set of questions that carry points at that band. At Management and Leadership, category scores are combined with weights:

$$S_b = \sum_{c} w_c \cdot s_{c,b}, \qquad \sum_{c} w_c = 1$$

Here $c$ ranges over scoring categories such as governance, risk management, targets, emissions, and verification. The weights $w_c$ vary by sector and by cycle.

A third-party guide describes the progression as gated. Reaching a higher band is described as requiring at least 80% of the points in the lower bands, and Leadership additionally requires meeting the essential criteria. I have not confirmed the exact thresholds, or the cutoffs that separate the "minus" and plain variants within a band, against the primary methodology document. Verify them in the current CDP Scoring Methodology. [sweep](https://www.sweep.net/pdf/guidecdpen-15909.pdf)

CDP also adds hard constraints that data quality alone cannot overcome:

- Mandatory essential criteria can cap a score if they are missed. [novisto](https://novisto.com/resources/blogs/navigating-cdp-2026-changes-scoring-strategy)
- Reaching Leadership requires a public response, and keeping a disclosure private caps the achievable score at B. [zevero](https://www.zevero.earth/blog/cdp-reporting-2026)
- The small and medium-sized enterprise (SME) questionnaire previously capped scores at B, but Leadership is now scored for SMEs too. [zevero](https://www.zevero.earth/blog/cdp-reporting-2026)

#### 2026 Cycle Notes

- The 2026 scoring methodology was published in the week of 27 April 2026. [greenplaces](https://greenplaces.com/articles/how-to-understand-your-cdp-score/)
- The disclosure window opened in the week of 15 June 2026, with the scoring deadline in mid-September. That deadline has already passed as of 24 October 2026. Organizations that did not submit should plan for the next cycle. Scores for a cycle are typically published after the scoring period closes, though the exact release timing may vary [Inference]. [novisto](https://novisto.com/resources/blogs/navigating-cdp-2026-changes-scoring-strategy)
- The 2026 content preview describes new forward-looking themes, including a debut for oceans-related disclosure. Forests scoring expanded to seven commodities. [novisto](https://novisto.com/resources/blogs/navigating-cdp-2026-changes-scoring-strategy)[zevero](https://www.zevero.earth/blog/cdp-reporting-2026)
- The scoring methodology and the reporting guidance should always be read together, because the methodology alone does not give the full picture. [saim](https://saim.de/?p=5295)

#### What Raises or Lowers a Score

- **Internal consistency.** Gaps between reported gross Scope 1, 2, or 3 emissions and their breakdowns by facility, country, or business unit can undermine credibility and hurt scoring at the Management and Leadership levels. [greenplaces](https://greenplaces.com/articles/how-to-understand-your-cdp-score/)
- **Verification.** Third-party verification or assurance of data matters more as you move up the bands. [greenplaces](https://greenplaces.com/articles/how-to-understand-your-cdp-score/)
- **Boundary and methodology changes.** One practitioner source reports that adding or removing entities without disclosing the methodology change is penalised. [dcycle](https://dcycle.io/collection/cdp/cdp-scoring-methodology/)
- **Management depth.** The same source lists the Management-band markers as a complete Scope 3 inventory across material categories with documented methodology, and climate considerations embedded in enterprise risk management with named owners. [dcycle](https://dcycle.io/collection/cdp/cdp-scoring-methodology/)
- **Copy-forward risk.** Carrying over the prior year's answers unchanged risks a lower score when the content and scoring change. [novisto](https://novisto.com/resources/blogs/navigating-cdp-2026-changes-scoring-strategy)

#### Example: Indicative Band Model

This sketch models the gating and cap logic described above. It is illustrative, not CDP's algorithm. Thresholds and rules may change by cycle.

```python
from dataclasses import dataclass

GATE = 80.0  # third-party-reported gate; confirm in the official methodology

@dataclass
class CdpInputs:
    disclosure_pct: float
    awareness_pct: float
    management_pct: float
    leadership_pct: float
    essential_criteria_met: bool
    response_public: bool

def indicative_band(x: CdpInputs) -> str:
    if x.disclosure_pct < GATE:
        band = "Disclosure (D-/D)"
    elif x.awareness_pct < GATE:
        band = "Awareness (C-/C)"
    elif x.management_pct < GATE:
        band = "Management (B-/B)"
    else:
        band = "Leadership (A-/A)"

    if band.startswith("Leadership") and not (
        x.essential_criteria_met and x.response_public
    ):
        band = "Management (B-/B) [capped: essential criteria or public response]"
    return band

cases = {
    "Strong, public":  CdpInputs(100, 92, 85, 83, True, True),
    "Strong, private": CdpInputs(100, 92, 85, 83, True, False),
    "Weak awareness":  CdpInputs(100, 70, 40, 10, False, True),
}
for name, c in cases.items():
    print(f"{name:16s} -> {indicative_band(c)}")
```

**Output**

```text
Strong, public   -> Leadership (A-/A)
Strong, private  -> Management (B-/B) [capped: essential criteria or public response]
Weak awareness   -> Awareness (C-/C)
```

### EcoVadis

#### What EcoVadis Is

EcoVadis is a commercial sustainability rating that is typically requested by customers from their suppliers. It analyzes four themes (Environment, Labor and Human Rights, Ethics, and Sustainable Procurement) and returns a score from 0 to 100 and, where applicable, a medal. A vendor learning-hub source describes it as a scored assessment based on uploaded documents, with results shared privately with the requesting buyers. It is a rating and should not be described as a certification. [dcycle](https://dcycle.io/ecovadis/)[dcycle](https://help.dcycle.io/learning-hub/what-is-ecovadis)

#### Scoring Mechanics

Scoring is based on documented evidence and external risk monitoring, using seven management indicators, each scored 0, 25, 50, 75, or 100 according to the completeness and quality of the evidence. The indicators are commonly described as Policies, Endorsements, Measures, Certifications, Coverage, Reporting, and 360° Watch Findings. The overall score is a weighted average of the themes, and scoring is adjusted for the risk level of the countries where the company operates. [greenly](https://help.greenly.earth/en/articles/13160616-scoring-methodology-of-ecovadis)[greenly](https://help.greenly.earth/en/articles/13160616-scoring-methodology-of-ecovadis)

A conceptual formula for the overall score is:

$$S = \sum_{t=1}^{4} w_t \, s_t$$

where $s_t$ is the score for theme $t$ and $w_t$ is a weight that depends on the company's industry, size, and geography [Inference based on the benchmarking description]. The relevant question set also differs by company profile.

#### Medals Are Percentile-Based

EcoVadis' public methodology disclosure defines medals by percentile rank among rated companies, not by fixed scores:

- Platinum: top 1% (99th percentile or higher). [ecovadis](https://ecovadis.com/wp-content/uploads/2026/06/EcoVadis-Medals-Methodology-disclosure-document-for-the-public-rating-users-and-rated-items.pdf)
- Gold: top 5% (95th percentile or higher). [ecovadis](https://ecovadis.com/wp-content/uploads/2026/06/EcoVadis-Medals-Methodology-disclosure-document-for-the-public-rating-users-and-rated-items.pdf)
- Silver: top 15% (85th percentile or higher). [ecovadis](https://ecovadis.com/wp-content/uploads/2026/06/EcoVadis-Medals-Methodology-disclosure-document-for-the-public-rating-users-and-rated-items.pdf)
- Bronze: top 35% (65th percentile or higher). [ecovadis](https://ecovadis.com/wp-content/uploads/2026/06/EcoVadis-Medals-Methodology-disclosure-document-for-the-public-rating-users-and-rated-items.pdf)

Further points that affect interpretation:

- A theme score below 30/100 is among the conditions that block a medal. Other eligibility conditions exist in the methodology document, including some tied to the 360° Watch indicator and to industry eligibility. [ecovadis](https://ecovadis.com/wp-content/uploads/2026/06/EcoVadis-Sustainability-Rating-Methodology-disclosure-document-for-the-public-rating-users-and-rated-items.pdf)
- The medals methodology version current as of this writing is V2.0, applicable from January 2026. [ecovadis](https://ecovadis.com/wp-content/uploads/2026/06/EcoVadis-Medals-Methodology-disclosure-document-for-the-public-rating-users-and-rated-items.pdf)
- Medals are recalculated each year, so staying at the same score can mean slipping a percentile. [dcycle](https://dcycle.io/ecovadis/)
- A scorecard is valid for 12 months from publication. A medal is valid for the period of the scorecard's validity. [keslio](https://www.keslio.com/glossary/ecovadis-score)[ecovadis](https://ecovadis.com/wp-content/uploads/2026/04/EcoVadis-Sustainability-Rating-Methodology-disclosure-document-for-the-public-rating-users-and-rated-items.pdf)
- EcoVadis states that it is progressively evolving its methodology toward alignment with global double materiality standards. Double materiality means assessing both how sustainability issues affect the company and how the company affects people and the environment. [ecovadis](https://ecovadis.com/wp-content/uploads/2026/06/EcoVadis-Sustainability-Rating-Methodology-disclosure-document-for-the-public-rating-users-and-rated-items.pdf)

Several third-party guides quote different absolute-score cutoffs for each medal (for example, a Gold threshold of about 70 in one source and about 75 in another). That variation shows why absolute-score figures from secondary sources should be treated as approximate. The percentile definitions in the official disclosure document are the authoritative reference.

#### Evidence Strategy

Because scoring is evidence-driven, the quality of the document set matters more than the volume. A practical evidence pack for each theme includes:

- A formal, dated, approved policy (signed or issued by management).
- Proof of implementation, such as training completion rates, audit records, or action-plan status.
- Quantified results, such as KPIs with year-over-year trends.
- Coverage evidence showing the policy applies across the organization's operations.
- Third-party validation where available, such as ISO certifications, assurance statements, or recognized-framework reports.

#### Example: Medal Eligibility Check

This sketch applies the percentile cutoffs and the theme floor. It does not reproduce EcoVadis' other eligibility rules, so treat it as a planning aid only.

```python
OFFICIAL_CUTOFFS = [("Platinum", 99), ("Gold", 95), ("Silver", 85), ("Bronze", 65)]
THEME_FLOOR = 30  # a theme score below this blocks a medal

def medal_outcome(percentile: float, themes: dict[str, int]) -> str:
    weakest = min(themes, key=themes.get)
    if themes[weakest] < THEME_FLOOR:
        return f"No medal: {weakest} at {themes[weakest]}/100 is below {THEME_FLOOR}"
    for name, cutoff in OFFICIAL_CUTOFFS:
        if percentile >= cutoff:
            return f"{name} (percentile {percentile})"
    return f"No medal (percentile {percentile} is below 65)"

base = {"Environment": 68, "Labor & Human Rights": 64,
        "Ethics": 58, "Sustainable Procurement": 52}
weak_procurement = {**base, "Sustainable Procurement": 28}

print(medal_outcome(88, base))
print(medal_outcome(88, weak_procurement))
print(medal_outcome(60, base))
```

**Output**

```text
Silver (percentile 88)
No medal: Sustainable Procurement at 28/100 is below 30
No medal (percentile 60 is below 65)
```

### B Impact Assessment and B Lab Standards

#### From Points to Standards

The B Impact Assessment (BIA) was historically the scoring questionnaire behind B Corp certification. Under that model a company needed 80 out of 200 points. The impact areas were five. The commonly cited areas are Governance, Workers, Community, Environment, and Customers. [greenplaces](https://greenplaces.com/articles/b-corp-v2-recertification-what-every-certified-company-needs-to-know/)[linklaters](https://sustainablefutures.linklaters.com/post/102kbh4/b-lab-updates-b-corp-certification-requirements)

B Lab then replaced that model:

- B Lab published its new global standards on 8 April 2025. [build3](https://blog.build3.org/?p=174)
- The new standards move away from individual point scoring toward minimum requirements across seven Impact Topics. [bcorporation](https://bcorporation.uk/b-corp-certification/b-labs-new-standards-are-here/)
- The new B Lab Standards have been in official use for all certifications and recertifications since 11 March 2026. [menzies](https://www.menzies.co.uk/update-on-the-new-b-lab-standards/)
- B Lab's naming is "B Lab Standards" (sometimes clarified as V2) for the framework, and "B Impact Self-Assessment" for the certification platform. Some sources use "V2.1", so expect inconsistent labels in the market. [menzies](https://www.menzies.co.uk/update-on-the-new-b-lab-standards/)

A conceptual model of the new logic, replacing the old cumulative score, is:

$$\text{Certified} \iff \bigwedge_{t=1}^{7} \; \bigwedge_{r \in R_t(\text{size},\,\text{sector})} \text{met}(r)$$

Every requirement $r$ applicable to the company's size and sector within each of the seven topics must be met. A high score in one topic can no longer compensate for a gap in another. B Lab encourages organizations to begin with a gap analysis against the "Year 0" requirements that apply by size and sector. [menzies](https://www.menzies.co.uk/update-on-the-new-b-lab-standards/)

#### The Seven Impact Topics

The topics are Purpose and Stakeholder Governance, Climate Action, Government Affairs and Collective Action, Fair Work, Human Rights, Environmental Stewardship and Circularity, and Justice, Equity, Diversity and Inclusion (JEDI). Selected requirement themes: [bcorporation](https://www.bcorporation.net/en-us/standards/performance-requirements/)

- **Foundation requirements.** These include legal eligibility, adopting B Corp governance standards, signing the Declaration of Interdependence, and producing a risk profile with B Lab's tool. The legal requirement integrates stakeholder governance into the company's legal documents. [amec](https://amec.es/en/?p=63745)[bcorporation](https://www.bcorporation.net//en-us/news/blog/b-lab-new-standards-foundation-requirements)
- **Climate Action.** Plans must be aligned with limiting warming to 1.5°C, with science-based targets for large companies. [amec](https://amec.es/en/?p=63745)
- **Human Rights.** This topic aligns with the UN Guiding Principles on Business and Human Rights and asks companies to prevent and mitigate negative human rights impacts across operations and value chains. [bcorporation](https://www.bcorporation.net//en-us/news/blog/b-lab-new-standards-impact-topic-human-rights)
- **Government Affairs and Collective Action.** For large companies this includes public country-by-country tax reporting. [amec](https://amec.es/en/?p=63745)

#### Verification and Governance Changes

- Previously a B Lab analyst reviewed documentation. Under V2, B Lab steps out of the verification role and an independent assurance provider performs it. [greenplaces](https://greenplaces.com/articles/b-corp-v2-recertification-what-every-certified-company-needs-to-know/)
- One source reports that assessments are verified independently under ISO 17021-1 standards. Confirm the current assurance arrangements and fees with B Lab. [beancount](https://beancount.io/de/blog/2026/07/19/is-b-corp-certification-worth-it-small-business-guide)

#### Regulatory Interaction: EU Green Claims Rules

The EU's Empowering Consumers for the Green Transition (ECGT) directive restricts environmental claims. Companies wanting to use B Corp certification in the EU were told to certify or recertify on the revised standards before 27 September 2026. The last day for impacted UK B Corps to submit for recertification under the new standards was 15 July 2026. Impacted B Corps that had neither recertified nor signed the amendment to the B Corp Agreement by the deadline lose the right to use the logo or the "Certified B Corporation" description. Both dates have now passed. Organizations with EU exposure should confirm their current certification status and claims language with B Lab and legal counsel. [b lab updates b corp certification requirements +2](https://sustainablefutures.linklaters.com/post/102kbh4/b-lab-updates-b-corp-certification-requirements)

#### Example: Requirements Gap Register

Because certification is now pass/fail per requirement, a register is more useful than a score tracker. The requirement IDs below are placeholders. Use the identifiers from the current B Lab Standards.

```yaml
gap_register:
  - topic: climate_action
    requirement: "GHG inventory covering Scopes 1, 2 and material Scope 3"   # placeholder wording
    applies_to: "size and sector per B Impact Self-Assessment requirements view"
    status: partial
    evidence_ids: [EV-0042]
    owner: head_of_sustainability
    target_date: 2027-03-31
  - topic: human_rights
    requirement: "Human rights due diligence process aligned with UNGPs"       # placeholder wording
    status: not_started
    evidence_ids: []
    owner: general_counsel
    target_date: 2027-06-30
```

### GRI Content Index

#### What the GRI Standards Are

The Global Reporting Initiative (GRI) publishes a modular set of reporting standards focused on an organization's impacts on the economy, environment, and people (an impact-materiality perspective).

- **Universal Standards:** GRI 1: Foundation 2021 (the rules for using the standards), GRI 2: General Disclosures 2021, and GRI 3: Material Topics 2021.
- **Sector Standards:** sector-specific guidance on likely material topics, such as GRI 11 (oil and gas), GRI 12 (coal), and GRI 14 (mining).
- **Topic Standards:** disclosures by subject, historically numbered in the 200 (economic), 300 (environmental), and 400 (social) series.

#### Recent Changes to Topic Standards

- GRI 101: Biodiversity 2024 is effective for reports and other materials published on or after 1 January 2026. It contains disclosures 101-1 to 101-8, covering policies, management, access and benefit-sharing, impact identification, locations, drivers of loss, changes in biodiversity state, and ecosystem services. [globalreporting](https://www.globalreporting.org/pdf.ashx?id=24534)[globalreporting](https://www.globalreporting.org/pdf.ashx?id=24534)
- GRI 102: Climate Change 2025 carries an effective date of 1 January 2027. Its disclosures include a transition plan, an adaptation plan, just transition, Scope 1 emissions, emissions intensity, and carbon credits. It was published in June 2025 and replaces GRI 305: Emissions. [globalreporting.org +2](https://globalreporting.org/pdf.ashx?id=29514)
- GRI 103: Energy 2025 is also effective from 1 January 2027 and covers energy policies, consumption and self-generation, upstream and downstream consumption, energy intensity, and reductions. It replaces GRI 302: Energy. [globalreporting](https://globalreporting.org/pdf.ashx?id=29537)[osapiens](https://osapiens.com/en/regulations/gri-standards)
- GRI 201-2 on climate-related financial implications is flagged as superseded by GRI 102 from 1 January 2027, and earlier adoption of GRI 102 is encouraged. [globalreporting](https://globalreporting.org/pdf.ashx?id=12368)
- GRI has also been aligning its Sector Standards with the new biodiversity, climate, and energy topic standards. [globalreporting](https://globalreporting.org/media/ka3hoebz/item-08-gri-standards-project-for-alignment-of-sector-standards-with-new-and-revised-topic-standards-final-drafts.pdf)

Whether the 2027 effective date applies by report publication date or by reporting period start is worded differently across sources. Check the effective-date clause in the standard itself when planning a transition.

#### "In Accordance With" Versus "With Reference To"

GRI 1 defines two ways to claim use of the standards.

**In accordance with** is the stricter claim. It requires nine steps:

1. Apply the reporting principles.
2. Report the disclosures in GRI 2.
3. Determine material topics.
4. Report the disclosures in GRI 3.
5. Report the Topic Standard disclosures for each material topic.
6. Document reasons for omission where a requirement cannot be met.
7. Publish a GRI content index.
8. Provide a statement of use.
9. Notify GRI.

**With reference to** is lighter. It requires only a content index, a statement of use, and notification to GRI.

#### Content Index Requirements

The index is a navigational and accountability table. For each disclosure it should give the standard and disclosure number, the location of the information (page number, URL, or document), and, where applicable, the omission details. Typical elements are:

- A **statement of use** naming the organization, the reporting period, and the claim (in accordance with, or with reference to).
- The **GRI 1 version** used and any **applicable Sector Standards**.
- A list of the **disclosures reported** from GRI 2, GRI 3, and the Topic Standards for material topics.
- For anything not reported, the specific disclosure or requirement that cannot be complied with, plus a reason for omission and an explanation, shown in the content index. [globalreporting](https://globalreporting.org/pdf.ashx?id=29537)

The permitted reasons for omission in GRI 1 are not applicable, legal prohibitions, confidentiality constraints, and information unavailable or incomplete. Each reason carries its own explanation expectations. Read GRI 1's omission requirement for the exact wording.

The index is also an interoperability tool. The EFRAG-GRI Interoperability Index maps GRI disclosures to ESRS (the European Sustainability Reporting Standards under the EU CSRD), and the reported finding is that GRI-aligned impact reporting covers most ESRS social and environmental requirements. EU reporting scope and timelines have been subject to ongoing legislative change, so verify the current status. [osapiens](https://osapiens.com/en/regulations/gri-standards)

A completeness metric for an "in accordance" claim can be expressed as:

$$C = \frac{|D_{\text{reported}}| + |D_{\text{omitted, valid}}|}{|D_{\text{required}}|}$$

where $D_{\text{required}}$ is the set of disclosures required for the organization's material topics. A value of $C = 1$ means every required disclosure is either reported or omitted with a documented, permitted reason.

#### Example: Content Index Generator with Validation

This sketch validates index entries and renders a Markdown table. Entry values are placeholders.

```python
from dataclasses import dataclass
from typing import Optional

VALID_REASONS = {
    "not_applicable": "Not applicable",
    "legal_prohibition": "Legal prohibitions",
    "confidentiality": "Confidentiality constraints",
    "information_unavailable": "Information unavailable/incomplete",
}

@dataclass
class IndexEntry:
    standard: str
    disclosure: str
    location: Optional[str] = None
    omitted_requirement: Optional[str] = None
    reason: Optional[str] = None
    explanation: Optional[str] = None

def validate(e: IndexEntry) -> list[str]:
    problems = []
    if e.location is None and e.reason is None:
        problems.append(f"{e.disclosure}: needs a location or an omission reason")
    if e.reason is not None:
        if e.reason not in VALID_REASONS:
            problems.append(f"{e.disclosure}: unknown omission reason '{e.reason}'")
        if not e.omitted_requirement:
            problems.append(f"{e.disclosure}: omitted requirement not specified")
        if not e.explanation:
            problems.append(f"{e.disclosure}: explanation missing")
    return problems

def render(entries: list[IndexEntry], statement: str) -> str:
    lines = [statement, "",
             "| GRI Standard | Disclosure | Location | Omission |",
             "|---|---|---|---|"]
    for e in entries:
        omission = "—"
        if e.reason in VALID_REASONS:
            omission = f"{e.omitted_requirement}; {VALID_REASONS[e.reason]}; {e.explanation}"
        lines.append(f"| {e.standard} | {e.disclosure} | {e.location or '—'} | {omission} |")
    return "\n".join(lines)

entries = [
    IndexEntry("GRI 2: General Disclosures 2021", "2-1 Organizational details",
               location="Annual Report 2025, p. 4"),
    IndexEntry("GRI 305: Emissions 2016", "305-3 Other indirect (Scope 3) GHG emissions",
               location="Sustainability Report 2025, p. 44",
               omitted_requirement="305-3-c", reason="information_unavailable",
               explanation="Biogenic CO2 not yet tracked separately"),
]
bad = IndexEntry("GRI 405: Diversity and Equal Opportunity 2016", "405-1",
                 reason="confidential")

statement = ("Example Co. has reported the information cited in this GRI content index "
             "for the period 1 January 2025 to 31 December 2025 in accordance with the GRI Standards.")

print(render(entries, statement))
print()
for p in validate(bad):
    print("VALIDATION:", p)
```

**Output**

```text
Example Co. has reported the information cited in this GRI content index for the period 1 January 2025 to 31 December 2025 in accordance with the GRI Standards.

| GRI Standard | Disclosure | Location | Omission |
|---|---|---|---|
| GRI 2: General Disclosures 2021 | 2-1 Organizational details | Annual Report 2025, p. 4 | — |
| GRI 305: Emissions 2016 | 305-3 Other indirect (Scope 3) GHG emissions | Sustainability Report 2025, p. 44 | 305-3-c; Information unavailable/incomplete; Biogenic CO2 not yet tracked separately |

VALIDATION: 405-1: unknown omission reason 'confidential'
VALIDATION: 405-1: omitted requirement not specified
VALIDATION: 405-1: explanation missing
```

### Cross-Tool Comparison

| Dimension | CDP | EcoVadis | B Lab Standards | GRI Content Index |
| --- | --- | --- | --- | --- |
| Nature | Scored disclosure | Evidence-based rating | Certification against requirements | Disclosure map |
| Result | D- to A (F if unscored) | 0–100 plus medal by percentile | Certified or not | None (completeness only) |
| Typical requester | Investors, customers | Customers (procurement) | Self-initiated, brand and values | Regulators, investors, stakeholders |
| Primary evidence | Questionnaire answers plus supporting data | Uploaded documents | Documents reviewed by independent assurance | The published report itself |
| External verification | Data verification increases score at higher bands | Analyst review of documents | Independent assurance | None required for the index itself |
| Visibility | Public or private response | Private, shared with requesting buyers | Public certification | Public |
| Cycle | Annual | Scorecard valid 12 months | Recertification cycle | Per report |
| Main risk | Inconsistent data, missed essential criteria | Weak or outdated evidence | Failing any single requirement | Incomplete mapping or invalid omissions |

#### Topic Overlap Map

| Topic | CDP | EcoVadis | B Lab Standards | GRI |
| --- | --- | --- | --- | --- |
| GHG inventory | Core scored content | Environment theme | Climate Action | GRI 305 now, GRI 102 from 2027 |
| Climate targets and transition | Scored | Environment theme | Climate Action (1.5°C alignment) | GRI 102 |
| Energy | Part of climate content | Environment theme | Climate and environmental topics | GRI 302 now, GRI 103 from 2027 |
| Biodiversity | Forests and related content | Environment theme | Environmental Stewardship | GRI 101 |
| Human rights and labor | Limited | Labor and Human Rights theme | Human Rights, Fair Work | GRI 400-series |
| Governance and ethics | Governance questions | Ethics theme | Purpose and Stakeholder Governance | GRI 2 |
| Supply chain | Supplier engagement | Sustainable Procurement theme | Human rights and environment value-chain requirements | Topic-dependent |

### Shared Data and Evidence Architecture

The digital-maturity opportunity is to build the evidence base once and publish it four ways. Manual, spreadsheet-driven responses duplicate effort, drift between submissions, and create the inconsistencies that assessors penalize.

```mermaid
flowchart LR
    subgraph SRC["Source Systems"]
        ERP["ERP and Finance"]
        HR["HRIS"]
        UTIL["Utility and Meter Data"]
        PROC["Procurement and Supplier Data"]
    end
    subgraph PLAT["ESG Data Platform"]
        ING["Ingestion and Validation"]
        CALC["Calculation Engine"]
        REG["Evidence Register"]
    end
    subgraph OUT["Assessment Outputs"]
        CDP["CDP Response"]
        ECO["EcoVadis Evidence Pack"]
        BL["B Lab Self-Assessment"]
        GRI["GRI Content Index"]
    end
    ERP --> ING
    HR --> ING
    UTIL --> ING
    PROC --> ING
    ING --> CALC
    CALC --> REG
    REG --> CDP
    REG --> ECO
    REG --> BL
    REG --> GRI
```

#### Design Principles

1. **Single source of truth.** One approved GHG inventory, one headcount definition, and one reporting boundary feed every submission. Assessors compare answers across themes and sections.
2. **Evidence by reference.** Store each document once with an ID, owner, period, approver, and assurance status. Map it to the topics and tools that use it.
3. **Lineage and controls.** Keep a traceable path from source system to published figure. Higher CDP bands and independent B Lab verification reward this.
4. **Versioned question mappings.** Question identifiers, scoring categories, and requirement IDs change between cycles. Keep mappings in configuration, not hard-coded.
5. **Approval workflow.** Require sign-off by a named executive before submission. Governance evidence is itself scored in several tools.

#### Example: Evidence Register Entry

```yaml
evidence:
  - id: EV-0042
    title: "GHG Inventory FY2025"
    type: calculation_workbook
    owner: sustainability@example.com
    period: "2025-01-01/2025-12-31"
    approved_by: "CFO"
    approved_on: 2026-03-12
    assurance: "limited, third party"
    topics: [ghg_scope1, ghg_scope2, ghg_scope3]
    used_in:
      cdp: [emissions_gross, emissions_breakdown, verification]
      ecovadis: [environment_reporting]
      b_lab: [climate_action_inventory]
      gri: ["305-1", "305-2", "305-3"]
```

The `used_in` keys are topic labels, not official question numbers, which change by cycle.

#### Example: Reconciliation Check Before Submission

This query flags disaggregated emissions that no longer sum to the gross totals, the type of discrepancy CDP guidance warns about.

```sql
WITH detail AS (
  SELECT reporting_year, scope, SUM(tco2e) AS detail_tco2e
  FROM emissions_fact
  WHERE country IS NOT NULL AND facility_id IS NOT NULL
  GROUP BY reporting_year, scope
)
SELECT s.reporting_year,
       s.scope,
       s.gross_tco2e,
       d.detail_tco2e,
       ABS(s.gross_tco2e - COALESCE(d.detail_tco2e, 0))
         / NULLIF(s.gross_tco2e, 0) AS relative_gap
FROM submitted_totals s
LEFT JOIN detail d
  ON d.reporting_year = s.reporting_year AND d.scope = s.scope
WHERE ABS(s.gross_tco2e - COALESCE(d.detail_tco2e, 0))
        / NULLIF(s.gross_tco2e, 0) > 0.001;
```

**Output**

```text
reporting_year | scope   | gross_tco2e | detail_tco2e | relative_gap
2025           | Scope 3 |   182400.0  |    176900.0  |   0.0302
```

The sample output flags a Scope 3 gap of about 3%, which would typically trace to rows missing a country or facility tag.

### Operating Model

#### Annual Cycle

```mermaid
flowchart TD
    A["Gap analysis against each tool"] --> B["Prioritize by buyer, investor and regulator demand"]
    B --> C["Close data and policy gaps"]
    C --> D["Assemble evidence and submit"]
    D --> E["Review scorecards and feedback"]
    E --> F["Update roadmap and mappings"]
    F --> A
```

#### Prioritization Guidance

- Start from **who is asking**. A supplier asked for an EcoVadis medal by a key buyer, or a listed company asked for CDP disclosure by its investors, has a clear first priority.
- Treat B Lab certification as a strategic choice rather than a response to a request. It demands governance changes and passing every applicable requirement.
- Treat the GRI Content Index as a **by-product of good reporting** rather than a separate project. Build the index as the report is written.
- Sequence improvement over multiple years. A practitioner plan for CDP, for example, favors steady multi-year progression because scoring rewards continuity. [dcycle](https://dcycle.io/collection/cdp/cdp-scoring-methodology/)

#### Maturity Mapping

The mapping below is an indicative interpretation, not an official equivalence [Inference].

| Maturity Level | Description | Typical Signals Across Tools |
| --- | --- | --- |
| 1. Ad hoc | Responds to requests when forced | CDP D-range or F; no EcoVadis medal; no content index |
| 2. Reactive | Basic policies, inconsistent data | CDP C-range; EcoVadis score below Bronze percentile; partial GRI use "with reference to" |
| 3. Defined | Documented policies, repeatable process | CDP B-range; EcoVadis Bronze or Silver; GRI "in accordance with" for core topics |
| 4. Managed | Verified data, board oversight, targets | CDP upper B toward Leadership; EcoVadis Silver to Gold; B Lab gap register mostly closed |
| 5. Leading | Public commitments, assured data, continuous improvement | CDP Leadership with public response; EcoVadis Gold or Platinum; B Lab certified; full GRI coverage including new climate and energy standards |

### Common Pitfalls

- **Treating ratings as certifications.** EcoVadis medals and CDP scores are time-bound ratings, and the B Lab certification has its own claims rules. Use the operator's approved wording.
- **Using stale thresholds.** Percentile cutoffs, weights, and requirements are recalculated or revised. Use the version in force when the result is published.
- **Inconsistent data across submissions.** Different units, periods, or boundaries across tools undermine every score.
- **Copy-forward answers.** Content and scoring change by cycle, so carried-over answers can score lower.
- **Invalid GRI omissions.** An omission without a permitted reason and an explanation does not satisfy an "in accordance" claim.
- **Ignoring effective dates.** GRI 101 is already effective, and GRI 102 and 103 follow from 1 January 2027, so index templates built on the older 300-series numbers need a transition plan.
- **Marketing claims ahead of verification.** Under the EU ECGT directive and similar rules, unsubstantiated sustainability claims carry legal risk. Involve legal review.

**Conclusion**

CDP, EcoVadis, the B Lab Standards, and the GRI Content Index each measure or document sustainability maturity differently. CDP scores transparency and management depth in tiers, EcoVadis rates evidenced management against peer percentiles, B Lab certifies that every applicable requirement across seven impact topics is met, and the GRI Content Index maps what you reported without grading it. The practical advantage comes from digital maturity: a governed data foundation and an evidence register let one body of verified information serve all four, with fewer inconsistencies and less rework each cycle. Because methodologies, deadlines, and effective dates keep changing, tie your mappings to versioned configuration and re-verify them against official documents every cycle.

**Related Topics**

- CDP Scoring Methodology and Reporting Guidance deep dive (essential criteria, category weights, sector questionnaires)
- EcoVadis Medals Methodology and Sustainability Rating Methodology disclosure documents
- B Lab Standards: size- and sector-specific requirements and independent assurance process
- GRI 1, 2, and 3 Universal Standards and Sector Standards alignment
- GRI 101, 102, and 103 transition planning from the 300-series standards
- ISSB IFRS S1 and S2 and ESRS interoperability with GRI
- GHG Protocol corporate and Scope 3 accounting for assessment-grade inventories
- Science Based Targets initiative (SBTi) validation as supporting evidence
- Double materiality assessment methodology
- ESG data platform architecture, data lineage, and internal controls over sustainability data
- Evidence management and assurance readiness for sustainability reporting
- EU green claims regulation (ECGT) and compliant use of ratings and certifications in marketing