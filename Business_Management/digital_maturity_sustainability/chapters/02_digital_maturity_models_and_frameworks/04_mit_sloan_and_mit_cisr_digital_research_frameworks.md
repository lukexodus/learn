## MIT Sloan and MIT CISR Digital Research Frameworks


### Overview

The MIT Sloan School of Management has produced several research streams on digital transformation. They are better described as **research-derived typologies and stage models** than as a single maturity scale, and they differ in structure from consultancy-style maturity models. Three streams are most often cited in digital maturity work.

| Research Stream | Source | Core Idea |
| --- | --- | --- |
| **Digital Mastery** (digital capability and leadership capability) | MIT Center for Digital Business (now part of the MIT Initiative on the Digital Economy) with Capgemini Consulting; Westerman, Bonnet, McAfee | Combine *what* an organization does with technology and *how well it leads change*, yielding four archetypes |
| **Enterprise architecture maturity and digital business models** | MIT Center for Information Systems Research (CISR); Ross, Weill, Robertson, Woerner | Four stages of architecture maturity, and a two-axis framework of four digital business models |
| **MIT Sloan Management Review digital business studies** | MIT SMR with Deloitte; Kane, Palmer, Phillips, Kiron, Buckley | Annual global executive surveys identifying practices of digitally maturing organizations |

MIT CISR describes itself as a research center at the MIT Sloan School of Management that studies digital transformation. The MIT SMR and Deloitte study series is a separate undertaking from the telecommunications-specific TM Forum Digital Maturity Model.

**Key Points**

- These frameworks are **descriptive and empirical**. They come from surveys, interviews, and case studies, not from a prescriptive audit standard.
- **Digital Mastery** classifies organizations on two axes into Beginners, Fashionistas, Conservatives, and Digital Masters. It argues that technology investment without leadership capability, and leadership without technology, each underperform.
- **Enterprise architecture maturity** has four stages (Business Silos, Standardized Technology, Optimized Core, Business Modularity). CISR research reported that firms progress through the stages in order and cannot skip them.
- **Digital business models** are a 2×2 of four models (Supplier, Omnichannel, Modular Producer, Ecosystem Driver). The framework positions an organization strategically rather than scoring its capability.
- **MIT SMR and Deloitte studies** link digital maturity to strategy, long-term thinking, organizational redesign, and scaling small experiments, rather than to technology adoption alone.
- The frameworks complement five-level capability models: they explain *what kind* of organization one is and *why* progress stalls, whereas capability models score *how developed* specific capabilities are.
- [Inference] Quantitative performance findings in these studies are associations from sampled, mostly large and private-sector firms. They do not establish causation, and they may not transfer directly to small organizations or public bodies.

### Lineage and Relationship of the Streams

```mermaid
flowchart TD
    A[MIT CISR: enterprise architecture research, early 2000s] --> B[Four stages of architecture maturity]
    A --> C[Operating models and digitized platform]
    B --> D[Enterprise Architecture as Strategy, 2006]
    C --> D
    E[MIT Center for Digital Business with Capgemini, 2011 to 2014] --> F[Digital Mastery matrix: digital capability and leadership capability]
    F --> G[Leading Digital, 2014]
    H[MIT SMR with Deloitte: annual digital business studies, 2015 onward] --> I[Digital maturity practices: strategy, long view, structure, scaling experiments]
    A --> J[Digital business models: ecosystem participation and customer knowledge]
    J --> K[What's Your Digital Business Model?, 2018]
    J --> L[AI-era update: assist or represent customers, 2025]
    B -.stage logic informs.-> M[Digital maturity model design]
    F -.archetypes inform.-> M
    I -.practices inform.-> M
    J -.strategic positioning informs.-> M
```

### Framework 1: Digital Mastery

#### Origin

The Digital Mastery framework was developed by researchers at the MIT Center for Digital Business with Capgemini Consulting, and is associated with George Westerman, Didier Bonnet, and Andrew McAfee. It appeared in a 2012 research brief, *The Digital Advantage*, in the *MIT Sloan Management Review* article *The Advantages of Digital Maturity*, and in the book *Leading Digital* (2014). The published material defines digital maturity as a combination of a company's level of technology investment and the management skill to implement that technology.

#### The Two Dimensions

| Dimension | Also Called | What It Captures |
| --- | --- | --- |
| Digital capability | Digital intensity | The degree of investment and activity in technology that changes how the company operates, such as customer experience, operational processes, and business models |
| Leadership capability | Transformation management intensity | The degree of investment in leadership skills needed to drive transformation, such as vision, engagement, governance, and the relationship between IT and the business |

[Unverified] The sub-themes listed under each dimension follow the commonly cited structure of *Leading Digital*. Confirm the exact sub-dimensions against the source before formal citation.

#### The Four Archetypes

| Archetype | Digital Capability | Leadership Capability | Typical Behavior |
| --- | --- | --- | --- |
| Beginners | Low | Low | Limited experience with new digital technologies; little effort to build transformation leadership; digital use stays close to immediate operational needs |
| Fashionistas | High | Low | Adopt many new digital applications quickly, but without an overarching vision or governance to create synergies |
| Conservatives | Low | High | Understand the need for vision, governance, and culture, but favor prudence and are skeptical of the value of hyped technologies |
| Digital Masters | High | High | Combine coordinated digital initiatives with strong leadership and a digital culture that keeps advancing transformation |

The 2012 research brief places Fashionistas in the top-left and Conservatives in the bottom-right of its matrix, with digital capability on the vertical axis and leadership capability on the horizontal axis. Different secondary sources redraw the matrix with the axes swapped, so check the orientation when reproducing the figure.

#### Reported Findings

The published research reports an association between digital mastery and financial performance. It studied 184 public companies, and Digital Masters substantially outperformed the other three categories. The same research reports that Digital Masters and Conservatives, through transformation management skill, were more profitable than industry peers by roughly 9 to 26 percent. [Unverified] Exact percentages, metrics, and sample details vary between the brief, the article, and secondary summaries. Verify them against the original publication before citing.

**Key Points**

- The framework's main insight is that **neither axis is sufficient alone**. Fashionistas illustrate technology without coordination, and Conservatives illustrate coordination without technology momentum.
- Organizations may be in different quadrants at corporate and business-unit level. The research brief notes that a company without enterprise-level governance may be a Fashionista at corporate level even if some units are more mature.
- The framework is a **segmentation**, not a scored maturity scale, so it does not by itself identify which specific capabilities to improve.

#### Classifying with Two Scores

Let $x$ be a normalized digital capability score and $y$ a normalized leadership capability score on a 1 to 5 scale, with threshold $\theta$ separating low from high. The archetype is determined by the following rule.

$$\text{Archetype}(x,y) = \begin{cases} \text{Digital Master} & x \ge \theta \ \wedge\ y \ge \theta \\ \text{Fashionista} & x \ge \theta \ \wedge\ y < \theta \\ \text{Conservative} & x < \theta \ \wedge\ y \ge \theta \\ \text{Beginner} & x < \theta \ \wedge\ y < \theta \end{cases}$$

The thresholds are a design choice. Using the sample median or a fixed scale midpoint gives different classifications, so the choice should be documented.

```python
THRESHOLD = 3.0

def archetype(digital: float, leadership: float, theta: float = THRESHOLD) -> str:
    if digital >= theta and leadership >= theta:
        return "Digital Master"
    if digital >= theta:
        return "Digital Fashionista"
    if leadership >= theta:
        return "Digital Conservative"
    return "Beginner"

units = {
    "Unit A": (4.2, 4.0),
    "Unit B": (4.3, 2.1),
    "Unit C": (2.0, 3.8),
    "Unit D": (1.8, 1.5),
    "Unit E": (2.9, 3.1),
}

for name, (d, l) in units.items():
    print(f"{name}: {archetype(d, l)}")
```

**Output**



```
Unit A: Digital Master
Unit B: Digital Fashionista
Unit C: Digital Conservative
Unit D: Beginner
Unit E: Digital Conservative
```

Unit E sits just below the digital threshold at 2.9, so a small change in the threshold or in measurement would reclassify it. Near-boundary cases should be reported with their scores rather than their labels alone. The scores are hypothetical.

#### Illustration: The Digital Mastery Matrix

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 380" width="600" height="380" role="img">
<title>Digital Mastery Matrix (svg_diagram)</title>
<text x="300" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Digital Mastery Matrix (svg_diagram)</text>
<rect x="120" y="50" width="200" height="130" fill="#fbe3e0" stroke="#999999" stroke-width="1.5" />
<rect x="320" y="50" width="200" height="130" fill="#d6ecd6" stroke="#999999" stroke-width="1.5" />
<rect x="120" y="180" width="200" height="130" fill="#eeeeee" stroke="#999999" stroke-width="1.5" />
<rect x="320" y="180" width="200" height="130" fill="#dce9f7" stroke="#999999" stroke-width="1.5" />
<g font-family="sans-serif" text-anchor="middle" fill="#222222">
<text x="220" y="105" font-size="14" font-weight="bold">Fashionistas</text>
<text x="220" y="125" font-size="11">many digital initiatives,</text>
<text x="220" y="140" font-size="11">weak vision and governance</text>
<text x="420" y="105" font-size="14" font-weight="bold">Digital Masters</text>
<text x="420" y="125" font-size="11">coordinated initiatives,</text>
<text x="420" y="140" font-size="11">strong leadership and culture</text>
<text x="220" y="235" font-size="14" font-weight="bold">Beginners</text>
<text x="220" y="255" font-size="11">limited experience,</text>
<text x="220" y="270" font-size="11">little transformation leadership</text>
<text x="420" y="235" font-size="14" font-weight="bold">Conservatives</text>
<text x="420" y="255" font-size="11">strong governance,</text>
<text x="420" y="270" font-size="11">cautious about new technology</text>
</g>
<text x="320" y="340" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Leadership capability (low to high)</text>
<text x="60" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222" transform="rotate(-90 60 180)">Digital capability (low to high)</text>
<text x="300" y="366" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">Conceptual illustration of the published archetypes; orientation follows the 2012 research brief</text>
</svg>

### Framework 2: Enterprise Architecture Maturity (MIT CISR)

#### Origin and Purpose

MIT CISR research on enterprise architecture was synthesized in *Enterprise Architecture as Strategy: Creating a Foundation for Business Execution* (Ross, Weill, and Robertson, Harvard Business School Press, 2006). CISR defines enterprise architecture as the organizing logic for business processes and IT infrastructure, reflecting the integration and standardization requirements of the firm's operating model. In CISR's framing, enterprise architecture focuses on the design of a **digitized platform**: a coherent set of standardized business processes with supporting infrastructure, applications, and data, intended to ensure the quality and predictability of core transactions.

A 2004 CISR research briefing, *Maturity Matters*, reported on a survey of 103 firms. Firms with greater architectural maturity reported lower IT costs, shorter IT development times, greater discipline in business processes, and more strategic benefits from IT such as customer intimacy, product leadership, and strategic agility.

#### The Four Stages

| Stage | Name | Orientation | Typical Characteristics |
| --- | --- | --- | --- |
| 1 | Business Silos | Business-unit autonomy | Local IT solutions built for departmental needs; limited shared standards; duplicated, poorly integrated systems; high complexity and overhead |
| 2 | Standardized Technology | IT efficiency | Consolidation and simplification of the technology stack; shared infrastructure and services; often a shared data repository such as a data warehouse; IT becomes more professional and reliable |
| 3 | Optimized Core | Enterprise-wide processes and data | Standardized and shared data, processes, and systems that the operating model requires; a holistic enterprise view of customers |
| 4 | Business Modularity | Agility with global standards | Loosely coupled, reusable, IT-enabled business process components that preserve global standards while allowing local variation |

```mermaid
flowchart LR
    S1[Stage 1 Business Silos: local solutions, duplication] --> S2[Stage 2 Standardized Technology: shared infrastructure, efficiency]
    S2 --> S3[Stage 3 Optimized Core: enterprise data and process standards]
    S3 --> S4[Stage 4 Business Modularity: reusable process components]
    S1 -.gate: no skipping.-> S3
    S2 -.gate: no skipping.-> S4
```

#### The No-Skipping Finding

CISR's conclusion, as reported in trade coverage of the research, was that firms do not skip stages, although they can accelerate their progress. The reasoning is cumulative: reliable, cost-effective IT (Stage 2) is a prerequisite for treating IT as a strategic asset (Stage 3), and a stable standardized core is a prerequisite for building modular extensions (Stage 4). This matches the gated progression used in process capability models, where higher levels assume the foundations below.

A gated stage-attainment rule can be written as follows. Let $a_j$ be the achievement (fraction of stage indicators satisfied) for stage $j$, and $\theta$ a required threshold.

$$\text{Stage} = \max\{k : a_j \ge \theta \ \ \forall\, j \le k\}$$

If stage 2 indicators are only partly achieved, the organization remains at stage 1 for maturity purposes, even if some stage 3 indicators appear to be met.

**Example**

| Stage | Indicator Achievement $a_j$ | Meets $\theta = 0.8$? |
| --- | --- | --- |
| 1 Business Silos | 1.00 | Yes |
| 2 Standardized Technology | 0.85 | Yes |
| 3 Optimized Core | 0.55 | No |
| 4 Business Modularity | 0.30 | No |

The organization attains Stage 2. Its partial achievement at Stage 3 is a signal of where effort is under way, but it does not raise the stage. The indicator values are hypothetical.

#### Operating Models

CISR pairs architecture maturity with the idea that an enterprise needs a **operating model** that states how much business process standardization and integration it needs. The operating-model choice determines what a "target" architecture looks like, so a stage is not a universal goal.

| Operating Model | Business Process Integration | Business Process Standardization | Example Emphasis |
| --- | --- | --- | --- |
| Diversification | Low | Low | Independent business units serving different markets |
| Coordination | High | Low | Shared customers or data across units that run distinct processes |
| Replication | Low | High | Common processes replicated across independent units |
| Unification | High | High | Globally integrated and standardized processes |

[Unverified] The assignment of integration and standardization to each model reflects the commonly cited 2×2 from *Enterprise Architecture as Strategy*. Confirm details against the book.

### Framework 3: Digital Business Models (MIT CISR)

#### Origin

Peter Weill and Stephanie Woerner of MIT CISR developed a framework of digital business models, presented in *What's Your Digital Business Model?* (2018) and in earlier MIT Sloan Management Review work. It frames digitization as moving companies on two dimensions: from value chains toward digital ecosystems, and from a fuzzy understanding of end customers toward a sharper one.

#### The Four Models

| Model | Description | Example Pattern |
| --- | --- | --- |
| Supplier | Sells through other companies and has limited direct knowledge of end customers | A manufacturer selling through distributors; insurance sold through agents |
| Omnichannel | Combines digital and physical channels and has deep knowledge of end customers | A retailer or bank serving customers across channels |
| Modular Producer | Provides plug-and-play products or services into multiple ecosystems, with limited direct customer knowledge | A payments provider |
| Ecosystem Driver | Provides a go-to destination for a customer domain and connects customers with providers | A platform for managing a home purchase or energy use |

|  | Low Ecosystem Participation (value chain) | High Ecosystem Participation |
| --- | --- | --- |
| **High end-customer knowledge** | Omnichannel | Ecosystem Driver |
| **Low end-customer knowledge** | Supplier | Modular Producer |

#### Shifts Reported Over Time

CISR reports that it collected data on companies' prevalent model in 2013, 2019, 2022, and 2025, and observed a gradual shift toward Modular Producer and Ecosystem Driver. According to a CISR research briefing transcript, from 2013 to 2025 the prevalence of Supplier decreased from 46 to 15 percent, Omnichannel from 24 to 4 percent, Modular Producer rose from 18 to 23 percent, and Ecosystem Driver rose from 12 to 58 percent. The same source reports that Ecosystem Driver was the only model in 2025 with above-industry-average revenue growth, by six percentage points. [Unverified] These figures come from CISR's own sample of large companies and should be treated as indicative, since sample composition and definitions may have changed between waves.

#### AI-Era Update

CISR has also published a new version of the framework for the era of AI. In it, the vertical axis, previously knowledge of the end customer, evolves to **action on behalf of customers**. Companies either **assist** customers, playing a supportive role in helping them reach outcomes, or **represent** them, autonomously achieving outcomes for them within guardrails. [Unverified] The naming and placement of the updated quadrants should be confirmed against the current CISR publication, because the framework was recently revised.

**Key Points**

- The business model framework is a **strategic positioning** tool. It answers "what kind of digital business are we or do we want to be?" before a capability assessment answers "how well can we execute it?"
- Each model requires different capabilities: for example, Modular Producers compete on platform speed, scalability, and interoperability, while Omnichannel firms depend on customer experience and data-driven customer intimacy.
- [Inference] For public-sector bodies, the closest analogues are a service supplier, a multi-channel service provider, a shared-service provider to other agencies, and a platform orchestrating services from multiple agencies. These analogies are interpretive, since the framework was built from commercial firms.

### Framework 4: MIT SMR and Deloitte Digital Business Studies

*MIT Sloan Management Review* and Deloitte have run annual global executive surveys and supplementary interviews on digital business. Two reports are widely cited in maturity discussions.

| Report | Year | Authors | Theme |
| --- | --- | --- | --- |
| *Achieving Digital Maturity: Adapting Your Company to a Changing World* | 2017 | Kane, Palmer, Phillips, Kiron, Buckley | Practices of digitally maturing companies |
| *Coming of Age Digitally: Learning, Leadership, and Legacy* | 2018 | Kane, Palmer, Phillips, Kiron, Buckley | How learning, leadership, and legacy constraints shape digital maturity |

Takeaways summarized from the 2017 report by secondary sources include the following.

| Theme | Interpretation |
| --- | --- |
| Long view | Digitally maturing companies take a long-term perspective rather than treating digital as a short program |
| Structure and ways of working | Becoming more mature involves rethinking organizational structure and how work gets done |
| Test, then scale | New technologies are tested in small, contained ways and then scaled |
| Strategy over technology | Digital maturity is associated with clear strategy and a supporting culture rather than with technology adoption alone |

[Unverified] The maturity clusters and the survey-based measures used in these reports differ between years. Check the report itself for the classification scheme, sample, and definitions before citing quantitative findings.

### Comparison with Capability Maturity Models

| Aspect | MIT Research Frameworks | Five-Level Capability Models |
| --- | --- | --- |
| Basis | Empirical research on sampled firms | Consensus or standards-based descriptors |
| Output | Archetype, stage, or strategic position | Level per capability area |
| Granularity | Coarse (2×2 or four stages) | Fine (criteria per capability) |
| Main question | What kind of organization are we, and where is our bottleneck? | How developed is each capability? |
| Gap analysis | Conceptual (move toward Masters or Modularity) | Explicit (target level minus current level) |
| Assessment rigor | Survey and interview research; self-classification | Evidence-based appraisal or questionnaire |
| Typical use | Executive framing, strategy discussions | Improvement roadmaps and benchmarking |

The two families are complementary. A common pattern is to use a typology to frame the conversation, then use a capability model to score specific areas and plan improvements.

### Combining the Frameworks

```mermaid
flowchart TD
    A[Strategic question: what digital business model do we want?] --> B[Digital business model: Supplier, Omnichannel, Modular Producer, Ecosystem Driver]
    B --> C[Capability question: digital capability and leadership capability]
    C --> D[Archetype: Beginner, Fashionista, Conservative, Digital Master]
    D --> E[Foundation question: how mature is the digitized platform?]
    E --> F[Architecture stage: Silos, Standardized Technology, Optimized Core, Modularity]
    F --> G[Detailed scoring with a capability maturity model]
    G --> H[Gap analysis and roadmap]
    H -.learning.-> A
```

| Step | Framework | Question |
| --- | --- | --- |
| 1 | Digital business model | Where do we want to compete, and what capabilities does that model demand? |
| 2 | Digital Mastery | Are we balanced between technology activity and leadership capability? |
| 3 | Architecture maturity | Is the platform foundation stable enough to support the target model? |
| 4 | Capability maturity model | Which specific capabilities need to improve, and by how much? |
| 5 | Roadmap | What sequence respects prerequisites and funding? |

**Worked Example**

A regional agency wants to offer integrated online services across several departments.

| Observation | Framework Insight | Implication |
| --- | --- | --- |
| Many departments run their own portals and databases | Architecture Stage 1 (Business Silos) | Consolidation and shared infrastructure must come before enterprise services |
| Several digital pilots exist but share no governance or vision | Fashionista pattern | Establish cross-agency governance and a unifying vision before adding tools |
| Service owners lack data about residents across departments | Low end-customer knowledge | Invest in shared data and identity before targeting an integrated-service model |
| Leadership is committed but the technology estate is outdated | Conservative pattern | Build targeted digital capability, starting with standardized platforms |

The example is hypothetical. It shows how the frameworks converge on sequencing: foundations and governance first, integrated services later. [Inference] The same pattern may not hold where a strong central platform or mandate already exists.

### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Grounded in empirical research from respected academic centers | Samples are mostly large, private-sector firms, limiting transferability |
| Simple, memorable archetypes that support executive dialogue | Archetypes oversimplify; organizations are rarely uniform across units |
| Explicit logic that technology and leadership must advance together | Quadrant thresholds are not standardized; classification is sensitive to cut-offs |
| Stage model captures prerequisites and discourages skipping foundations | Stage boundaries are fuzzy; firms may exhibit traits of several stages |
| Business model framework links digitization to strategic positioning | Does not measure capability or provide a gap-to-target score |
| Continually updated (for example, the AI-era business model update) | Version changes can make results from different years hard to compare |
| Performance associations motivate investment | Associations are not proof of causation; reverse causality and confounding are possible |
| Sponsored collaboration gives access to large executive samples | [Inference] Consultancy collaboration may shape framing and emphasis; read the methodology |

### Adapting the Frameworks to Smaller and Public-Sector Organizations

| Framework | Adaptation Guidance |
| --- | --- |
| Digital Mastery | Replace revenue-based performance with service outcomes; interpret "leadership capability" as executive sponsorship, governance, and change management |
| Architecture maturity | Fits small organizations at a proportionate scale: Stage 2 (standardized, shared technology) is often the sensible target, and shared services can substitute for in-house capability |
| Digital business models | Reinterpret "customer" as citizen, business, or internal user, and consider the role of the organization in a service ecosystem |
| MIT SMR practices | Emphasize the long view, test and scale, and organizational redesign, all of which transfer without modification |

### Sustainability Considerations

| Concern | Question to Ask |
| --- | --- |
| Durability of leadership capability | Does governance and sponsorship persist through leadership turnover? |
| Architecture lifecycle | Are standardized platforms funded for renewal, so the organization does not slip back into silos? |
| Recurring costs | Are operating costs of shared platforms covered beyond the project phase? |
| Ecosystem dependence | Does participation in an ecosystem or platform create lock-in or concentration risk? |
| Knowledge continuity | Is architecture knowledge documented and transferable? |
| Environmental footprint | Do consolidation and platform choices reduce, or increase, energy and hardware demand? |
| Inclusion | Do ecosystem and platform models serve users with limited access or skills? |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating an archetype as an identity | Discourages nuanced action | Classify at unit level and track movement over time |
| Buying technology to escape "Beginner" status | Drifts into the Fashionista pattern | Build leadership, governance, and vision alongside tools |
| Skipping architecture stages | Fragile integration and rework | Sequence work using gated stage indicators |
| Copying a business model from a leader | Mismatch with capabilities and context | Test prerequisites and choose a model deliberately |
| Citing performance premiums uncritically | Overstated business cases | Check sample, definitions, and sponsor; use local outcome measures |
| Applying commercial models unchanged to public bodies | Misleading interpretation | Reinterpret customers, revenue, and competition for the public-service context |
| Using a single classification as the assessment | Lack of actionable detail | Follow the typology with capability-level scoring and gap analysis |

### Conclusion

MIT Sloan and MIT CISR research offers a set of complementary lenses rather than one maturity scale: Digital Mastery balances digital and leadership capability, enterprise architecture maturity describes a four-stage progression toward a stable and then modular digitized platform, the digital business model framework positions an organization strategically in relation to ecosystems and end customers, and the MIT SMR and Deloitte studies identify the practices of digitally maturing organizations. Their shared message is that technology alone does not create maturity, that foundations cannot be skipped, and that strategy and leadership determine whether technology yields value. Because the evidence comes mainly from large commercial firms and is associational, the frameworks are best used to frame strategy and diagnose bottlenecks, then paired with detailed capability scoring, context-specific targets, and local outcome measures.

### Related Topics

- Digital Mastery matrix and the Leading Digital transformation playbook
- Enterprise architecture maturity and operating model selection
- Digital business model frameworks and ecosystem strategy
- Digitized platforms and core process and data standardization
- MIT SMR and Deloitte digital business study findings
- Combining typologies with capability maturity models
- Gated progression and prerequisite analysis in maturity models
- Adapting commercial digital frameworks to public-sector organizations
- Digital leadership, governance, and change management
- Ecosystem participation risks: lock-in, concentration, and resilience