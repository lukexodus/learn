## Strategy Tools (Wardley Mapping, Business Model Canvas, Three Horizons)


### Overview

Strategy tools are structured, visual methods that help leaders see their situation, describe how value is created, and decide where to invest and when. Three tools are widely used in digital strategy work, and each answers a different question:

- **Wardley Mapping** shows the **landscape**: what users need, which capabilities deliver it, and how mature (evolved) each capability is. It supports decisions about where to build, buy, partner, or rely on standard services.
- **Business Model Canvas (BMC)** describes the **business model**: who the customers are, what value is offered, through which channels, for what revenue, and with which resources, activities, partners, and costs.
- **Three Horizons** organises the **time dimension**: how to manage the current core, emerging opportunities, and longer-term options together, so that near-term performance does not crowd out future renewal.

None of these tools is a forecasting model or a substitute for judgement. They are **thinking and communication aids** that make assumptions visible, expose disagreement, and structure conversation. Their value comes from the discussion they force, and from the experiments and decisions that follow.

**Key Points**

- Wardley Maps position components on two axes, **visibility to the user** (value chain) and **evolution** (from novel to commodity), which makes sourcing, inertia, and timing decisions explicit.
- The Business Model Canvas has **nine building blocks** and works best as a hypothesis sheet that is tested through experiments, not as a finished plan.
- Three Horizons has two lineages: a **growth-portfolio** version (manage core, emerging, and option businesses together) and a **futures and transition** version (current system, emerging future, and the transition between them). Practitioners often mix them, so state which one is used.
- The tools are **complementary**: a map reveals the situation and options, a canvas designs or tests a model, and horizons sequence and fund the portfolio.
- All three rely on **subjective placement and estimation**. Treat outputs as hypotheses, involve diverse participants, and revisit them regularly.
- Each can be extended for **sustainability** by adding environmental and social dependencies, impacts, and long-term transitions.

### How the Three Tools Relate

| Aspect | Wardley Mapping | Business Model Canvas | Three Horizons |
| --- | --- | --- | --- |
| Main question | What is our landscape, and how will it change? | How do we create, deliver, and capture value? | How do we balance today's core with future opportunities over time? |
| Unit of analysis | Value chain of components serving a user need | A single business model (or one per segment or venture) | A portfolio of initiatives across time frames |
| Time orientation | Current position and expected movement | Present model and proposed alternatives | Now, near future, and longer term |
| Typical output | A map with components, dependencies, and expected evolution | A one-page canvas of nine blocks | A portfolio view with horizon-specific goals, metrics, and funding |
| Strongest use | Sourcing, inertia and timing decisions, shared situational awareness | Designing, comparing, and testing business models | Innovation portfolio balance and transition planning |
| Main weakness | Subjective evolution placement, steep learning curve | Static, limited view of competition and market dynamics | Fuzzy boundaries, contested classification |
| Origin | Developed by Simon Wardley from practice in technology businesses | Osterwalder and Pigneur, building on Osterwalder's business model ontology | Growth-portfolio form from McKinsey authors (Baghai, Coley, White). Futures form from Bill Sharpe and the International Futures Forum |

### Wardley Mapping

#### Purpose

A Wardley Map is a visual model of a **value chain** placed on an **evolution axis**. It helps a team agree where it stands, anticipate how components will change, and choose how to act. Because the position of a component on the map affects the sensible way to manage it, a map supports decisions such as "should we build this ourselves?", "where will competitors be forced to move?", and "where do we carry inertia?".

#### Anatomy of a Map

- **Anchor:** the user (customer, citizen, patient, or another stakeholder) and their **needs**. A map starts with who it serves.
- **Vertical axis (value chain):** components are arranged by **visibility to the user**. The things the user sees and needs are at the top, and the supporting components they never see are lower down.
- **Horizontal axis (evolution):** components are placed by **maturity**, from the novel and uncertain on the left to standardised and ubiquitous on the right.
- **Components:** activities, practices, data, or knowledge that contribute to meeting the need.
- **Links:** dependencies between components, showing which component needs which.
- **Movement:** arrows showing expected or planned evolution of a component.
- **Inertia:** resistance to change in an organisation, for example investment in an existing approach, which can be marked on the map.

#### Evolution Stages

| Stage | Typical characteristics | Typical management approach |
| --- | --- | --- |
| Genesis | Novel, poorly understood, rare, uncertain value, high failure rate | Exploration, research, small experiments, tolerance of failure |
| Custom-built | Emerging understanding, bespoke and differentiated, built for specific needs | Iterative building and learning, close collaboration with users |
| Product (and rental) | Increasing standardisation, comparable offers, feature competition, growing market | Buy or rent where not differentiating, configure and integrate, manage vendors |
| Commodity (and utility) | Standard, well understood, ubiquitous, cost and reliability focused | Use standard or utility services, optimise cost, and avoid bespoke builds |

Stage boundaries are gradual. In practice, teams place components by comparing the **characteristics** of the market, such as the number of suppliers, how standardised the offer is, and how well understood it is, instead of relying on a single measurement. [Inference: different practitioners may place the same component slightly differently, which is useful material for discussion.]

#### Building a Map

```mermaid
flowchart LR
    A["Define purpose and scope"] --> B["Identify users"]
    B --> C["Capture user needs"]
    C --> D["List components and dependencies (value chain)"]
    D --> E["Place components on the evolution axis"]
    E --> F["Mark inertia and expected movement"]
    F --> G["Identify choices: build, buy, partner, exploit, defend"]
    G --> H["Decide, act, and update the map"]
    H --> D
```

1. **Purpose and scope.** State what the map is for (for example, "decide platform sourcing for a citizen service") and bound it. Maps without a purpose grow unmanageable.
2. **Users and needs.** Begin with real user needs, validated with evidence where possible.
3. **Value chain.** List what is needed to meet each need, then what those components need in turn, down to standard infrastructure.
4. **Evolution placement.** Place each component by judging market characteristics and how the organisation currently provides it.
5. **Movement and inertia.** Mark where components are evolving (for example, from product toward commodity) and where the organisation resists change.
6. **Options.** Compare alternatives, for example building versus renting a component, or investing in something that will soon become standard.
7. **Decision and iteration.** Choose an approach, act, and revise the map as evidence arrives.

#### Illustrative Map

The following map is a fictional example of a digital service. Dashed arrows indicate expected evolution.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" font-family="sans-serif" font-size="12">
<title>Illustrative Wardley Map of a Digital Service (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold">Illustrative Wardley Map of a Digital Service (svg_diagram)</text>
<rect x="60" y="45" width="680" height="355" fill="none" stroke="#a0aec0" />
<line x1="230" y1="45" x2="230" y2="400" stroke="#cbd5e0" stroke-dasharray="4 4" />
<line x1="400" y1="45" x2="400" y2="400" stroke="#cbd5e0" stroke-dasharray="4 4" />
<line x1="570" y1="45" x2="570" y2="400" stroke="#cbd5e0" stroke-dasharray="4 4" />
<text x="145" y="420" text-anchor="middle" font-weight="bold" fill="#4a5568">Genesis</text>
<text x="315" y="420" text-anchor="middle" font-weight="bold" fill="#4a5568">Custom-built</text>
<text x="485" y="420" text-anchor="middle" font-weight="bold" fill="#4a5568">Product (+ rental)</text>
<text x="655" y="420" text-anchor="middle" font-weight="bold" fill="#4a5568">Commodity (+ utility)</text>
<text x="380" y="444" text-anchor="middle" font-size="11" fill="#4a5568">Evolution (horizontal) and value chain (vertical: visible to user at top, invisible at bottom)</text>
<line x1="300" y1="75" x2="300" y2="115" stroke="#718096" />
<line x1="300" y1="115" x2="470" y2="165" stroke="#718096" />
<line x1="470" y1="165" x2="610" y2="215" stroke="#718096" />
<line x1="470" y1="165" x2="320" y2="215" stroke="#718096" />
<line x1="320" y1="215" x2="160" y2="275" stroke="#718096" />
<line x1="320" y1="215" x2="440" y2="325" stroke="#718096" />
<line x1="160" y1="275" x2="440" y2="325" stroke="#718096" />
<line x1="610" y1="215" x2="640" y2="372" stroke="#718096" />
<line x1="440" y1="325" x2="640" y2="372" stroke="#718096" />
<line x1="160" y1="275" x2="290" y2="275" stroke="#c53030" stroke-width="2" stroke-dasharray="5 4" marker-end="url(#ev)" />
<line x1="440" y1="325" x2="550" y2="325" stroke="#c53030" stroke-width="2" stroke-dasharray="5 4" marker-end="url(#ev)" />
<rect x="294" y="69" width="12" height="12" fill="#2b6cb0" />
<text x="288" y="79" text-anchor="end">User: citizen</text>
<circle cx="300" cy="115" r="6" fill="#2b6cb0" />
<text x="288" y="119" text-anchor="end">Need: complete a request online</text>
<circle cx="470" cy="165" r="6" fill="#ffffff" stroke="#2d3748" stroke-width="2" />
<text x="482" y="160">Online portal</text>
<circle cx="610" cy="215" r="6" fill="#ffffff" stroke="#2d3748" stroke-width="2" />
<text x="622" y="219">Identity check</text>
<circle cx="320" cy="215" r="6" fill="#ffffff" stroke="#2d3748" stroke-width="2" />
<text x="310" y="208" text-anchor="end">Case management</text>
<circle cx="160" cy="275" r="6" fill="#ffffff" stroke="#2d3748" stroke-width="2" />
<text x="148" y="279" text-anchor="end">AI triage</text>
<circle cx="440" cy="325" r="6" fill="#ffffff" stroke="#2d3748" stroke-width="2" />
<text x="440" y="348" text-anchor="middle">Data platform</text>
<circle cx="640" cy="372" r="6" fill="#ffffff" stroke="#2d3748" stroke-width="2" />
<text x="652" y="376">Cloud compute</text>
</svg>

**Reading the map**

- The user need sits at the top. Everything below it supports that need.
- **Cloud compute** is commodity-like, so building bespoke infrastructure would be hard to justify.
- **Identity check** is already at the product or commodity end, so a custom-built solution would be a candidate for review.
- **AI triage** is early in evolution, so it suits exploration and small experiments. The dashed arrow shows an expectation that it will mature, which affects how long any investment in a bespoke approach stays differentiating.
- **Case management** is custom-built, which can make sense if it embeds the organisation's distinctive processes.

#### Climatic Patterns

Wardley's work describes recurring forces that shape maps. Wording and count vary between versions, so treat the following as a representative selection. [Unverified: check the current published list before citing exact names.]

- **Competition drives evolution.** As supply and demand competition increases, components move from novel toward standard.
- **Efficiency enables innovation.** When a component becomes a commodity or utility, new things can be built on top of it more cheaply.
- **Characteristics change as components evolve.** The best way to manage, measure, and buy a component differs at each stage, so one method rarely fits all.
- **Inertia resists change.** Existing investments, skills, and success can prevent adoption of newer approaches.
- **Change is not uniform.** Different components evolve at different speeds, and the shift is often faster than expected once a tipping point is reached. [Inference]

#### Doctrine and Gameplay

**Doctrine** refers to general principles that are useful regardless of the map, such as knowing your users, focusing on user needs, using a common language, being transparent, challenging assumptions, using appropriate methods for each stage, and thinking in small teams. The published lists contain dozens of principles grouped by theme. [Unverified: count and grouping vary between versions.]

**Gameplay** refers to context-specific moves chosen after reading the map, for example adopting open approaches to accelerate a component's evolution, exploiting a competitor's inertia, building an ecosystem around a platform, or creating standards.

#### Uses in Digital Strategy

- **Build, buy, or rent decisions.** Place candidate capabilities on the map and compare sourcing options against their evolution stage.
- **Anticipating commoditisation.** Identify which differentiating capabilities are likely to become standard, and avoid heavy custom investment in them.
- **Spotting inertia.** Reveal where legacy investments, contracts, or skills will slow adoption of newer approaches.
- **Platform and ecosystem choices.** Show dependency and lock-in risks across suppliers and components.
- **Shared situational awareness.** Give business, technology, security, and finance leaders a common picture to argue over.
- **Communication.** Explain why the organisation treats different capabilities differently.

#### Limitations

- **Subjective placement.** Evolution positions involve judgement, and two teams may disagree.
- **Scope creep.** Maps can become overly detailed and lose their decision focus.
- **Learning curve.** The vocabulary and climatic patterns take practice to apply.
- **Hypothesis, not proof.** A map reflects current understanding and needs evidence from users and markets.
- **Limited financial view.** Maps do not show revenue, cost, or profitability by themselves.

### Business Model Canvas

#### Purpose

The Business Model Canvas is a one-page visual template that describes how an organisation creates, delivers, and captures value. It was popularised by Osterwalder and Pigneur in their book on business model design. It is used to describe an existing model, compare alternatives, and design new ones. The aim is to make the model **explicit, shareable, and testable**.

#### The Nine Building Blocks

| Block | Key questions | Digital-era considerations |
| --- | --- | --- |
| Customer segments | Who are we creating value for? Who are the most important customers or users? | Multi-sided segments (users, providers, payers), data subjects, internal users |
| Value propositions | What problem do we solve, what need do we satisfy, and what do we offer? | Convenience, personalisation, speed, transparency, data-driven insight |
| Channels | How do customers discover, evaluate, buy, receive, and get support? | Web, mobile, APIs, partners, physical and digital blending |
| Customer relationships | What relationship does each segment expect, and how is it maintained? | Self-service, communities, automation, personalised support |
| Revenue streams | For what value are customers willing to pay, and how? | Subscription, usage-based, transaction fees, freemium, data-related revenue, funding or grants |
| Key resources | Which assets does the model require? | Data, algorithms, platforms, talent, brand, intellectual property |
| Key activities | What must the organisation do well? | Platform development, data management, operations, community management |
| Key partnerships | Who are the partners and suppliers, and what do they provide? | Cloud providers, integrators, data partners, regulators |
| Cost structure | What are the most important costs? | Fixed versus variable cost, cloud cost, scaling effects, compliance |

The **right side** of the canvas (segments, relationships, channels, revenue streams) deals with value and customers. The **left side** (partnerships, activities, resources, cost) deals with efficiency and operations. **Value propositions** sit in the centre and link the two.

#### Using the Canvas

1. **Describe the current model** with the team, using sticky notes per block, and agree on wording.
2. **Identify the critical assumptions** behind each block, such as "customers will pay for X" or "partner Y will provide Z".
3. **Generate alternatives** by varying one or more blocks, for example a different segment, channel, or revenue model.
4. **Test assumptions** with experiments: customer interviews, prototypes, pilots, pricing tests, and partner conversations.
5. **Compare and choose** using evidence about desirability (do users want it?), feasibility (can we deliver it?), and viability (does the economics work?).
6. **Update the canvas** as the model evolves, and keep a version history.

#### Illustrative Example

A fictional regional digital mobility service that combines public transport, bike sharing, and on-demand shuttles in one app:

| Block | Illustrative content |
| --- | --- |
| Customer segments | Daily commuters, occasional travellers, visitors, local employers, transport operators (supply side) |
| Value propositions | One account and payment method, reliable journey planning, lower total travel cost, fewer private car trips |
| Channels | Mobile app, website, ticket machines, employer partnerships |
| Customer relationships | Self-service with support chat, loyalty credits, feedback loops |
| Revenue streams | Transaction fees from operators, employer subscriptions, advertising from local businesses (with consent), grants for accessibility services |
| Key resources | Journey data platform, operator integrations, payment and identity services, brand and trust |
| Key activities | Platform development, operator onboarding, data quality, customer support, privacy and security management |
| Key partnerships | Transport operators, municipalities, payment providers, cloud provider, accessibility organisations |
| Cost structure | Platform operation and cloud, partner integration, customer support, marketing, compliance and security |

#### Value Proposition Canvas

The **Value Proposition Canvas** zooms into two blocks, value propositions and customer segments. The **customer profile** lists **jobs to be done**, **pains**, and **gains**. The **value map** lists **products and services**, **pain relievers**, and **gain creators**. **Fit** exists when the value map addresses the most important jobs, pains, and gains, and this is supported by evidence.

#### Variants

| Variant | Adaptation | Typical use |
| --- | --- | --- |
| Lean Canvas | Replaces some blocks with problem, solution, key metrics, unfair advantage | Early-stage ventures |
| Mission Model Canvas | Replaces revenue and customer emphasis with mission achievement, beneficiaries, deployment, and budget | Public-sector and mission-driven organisations |
| Sustainable or triple-layered business model canvases | Add environmental and social layers alongside economic | Sustainability-oriented design |
| Platform canvases | Add supply-side and demand-side participants and network effects | Platforms and ecosystems |

[Unverified: block names in variants differ between publications, so use the source version you reference.]

#### Common Digital Business Model Patterns

| Pattern | Logic | Key considerations |
| --- | --- | --- |
| Platform or marketplace | Connects two or more groups and captures value from interactions | Network effects, cold-start problem, trust and moderation |
| Subscription or as-a-service | Recurring payment for continuing access | Churn, retention, continuous value delivery |
| Freemium | Free basic use, paid upgrades | Conversion rates, cost of serving free users |
| Usage-based pricing | Payment follows consumption | Forecasting revenue, metering accuracy |
| Data-enabled services | Insights or services derived from data | Privacy, consent, data quality, regulatory limits |
| Open or ecosystem models | Partners contribute to a shared platform | Governance, standards, value sharing |

#### Unit Economics for Testing Viability

For customer-paying models, simple unit economics help test the revenue, cost, and relationship blocks. With average revenue per user per period $ARPU$, gross margin fraction $GM$, and churn rate per period $c$:

$$LTV = \frac{ARPU \times GM}{c}$$

With customer acquisition cost $CAC$, the payback period in periods is

$$T_{payback} = \frac{CAC}{ARPU \times GM}$$

A ratio of $LTV$ to $CAC$ above about 3 is often quoted as healthy. [Unverified: this is a rule of thumb that varies by sector, growth stage, and cost of capital.] The formulas assume stable churn and margin, so use them as sanity checks, not forecasts.

#### Limitations

- **Static snapshot.** A canvas does not show how the model changes over time or how competitors respond.
- **Weak on competition and market structure.** It does not itself analyse rivals, regulation, or the evolution of underlying technologies.
- **Oversimplification.** One page hides complexity, such as multi-sided interactions and dependencies between blocks.
- **Activity over evidence.** A filled canvas can create false confidence if assumptions are not tested.
- **Limited impact coverage.** The standard canvas treats environmental and social effects only through cost and revenue unless extended.

### Three Horizons

#### Two Lineages

The name "Three Horizons" is used in two related but distinct ways. A clear statement of which one applies avoids confusion.

| Aspect | Growth-portfolio form | Futures and transition form |
| --- | --- | --- |
| Origin | McKinsey authors (Baghai, Coley, White) | Bill Sharpe and the International Futures Forum |
| Horizon 1 | Extend and defend the current core businesses | The current dominant system or way of working, which fits the world less well over time |
| Horizon 2 | Build emerging businesses that will become future core | Transition: innovations and initiatives that may either prop up the old system or bridge to the new one |
| Horizon 3 | Seed viable options for future businesses | The emerging future system, visible as weak signals and pockets of innovation |
| Primary use | Corporate growth and innovation portfolio management | Systems change, strategic foresight, sustainability transitions, and policy |
| Key question | How do we balance today's performance with tomorrow's growth? | What do we keep, what do we let go, and what do we nurture for a different future? |

#### Horizon Characteristics (Growth-Portfolio Form)

| Attribute | Horizon 1 | Horizon 2 | Horizon 3 |
| --- | --- | --- | --- |
| Focus | Core business | Emerging businesses | Options for the future |
| Time frame | Current to near term | Medium term | Longer term |
| Uncertainty | Low | Medium | High |
| Typical metrics | Profit, margin, market share, efficiency | Growth, traction, learning, unit economics | Learning milestones, option value, strategic fit |
| Management style | Operational discipline, incremental improvement | Entrepreneurial, stage-gated, protected | Exploratory, experimental, patient |
| Typical funding | Regular budgets | Growth investments with milestones | Small staged bets |

The horizons overlap in time. Activities from each horizon run at the same time, and their relative weight shifts as businesses mature.

#### Allocation Heuristics

A commonly cited guideline allocates about 70% of innovation effort to core, 20% to adjacent, and 10% to transformational initiatives. [Unverified: this is an indicative rule derived from practice, and the right split depends on industry, competitive pressure, financial capacity, and risk appetite.] Use it as a starting hypothesis to question.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" font-family="sans-serif" font-size="12">
<title>Three Horizons Over Time (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold">Three Horizons Over Time (svg_diagram)</text>
<line x1="70" y1="320" x2="720" y2="320" stroke="#4a5568" stroke-width="2" />
<line x1="70" y1="320" x2="70" y2="50" stroke="#4a5568" stroke-width="2" />
<text x="26" y="185" text-anchor="middle" fill="#4a5568" transform="rotate(-90 26 185)">Contribution to performance</text>
<path d="M80,100 C250,100 400,200 690,320" fill="none" stroke="#2b6cb0" stroke-width="3" />
<path d="M150,325 C260,325 330,110 440,110 C520,110 590,200 690,300" fill="none" stroke="#2f855a" stroke-width="3" />
<path d="M330,328 C500,328 560,250 690,110" fill="none" stroke="#c05621" stroke-width="3" />
<text x="90" y="88" fill="#2b6cb0" font-weight="bold">Horizon 1: extend and defend the core</text>
<text x="440" y="98" text-anchor="middle" fill="#2f855a" font-weight="bold">Horizon 2: build emerging businesses</text>
<text x="720" y="68" text-anchor="end" fill="#c05621" font-weight="bold">Horizon 3: create viable options</text>
<text x="110" y="345" text-anchor="middle" fill="#4a5568">Now</text>
<text x="390" y="345" text-anchor="middle" fill="#4a5568">Medium term</text>
<text x="670" y="345" text-anchor="middle" fill="#4a5568">Longer term</text>
<text x="380" y="372" text-anchor="middle" font-size="11" fill="#4a5568">Illustrative curves: each horizon rises, peaks, and declines as businesses mature</text>
</svg>

#### Running a Three Horizons Conversation

1. **Define the system and time frame** under discussion (an organisation, a service, a sector, or a region).
2. **Map Horizon 1.** Describe the current system: what works, what is under pressure, and what no longer fits.
3. **Describe Horizon 3.** Articulate the preferred or plausible future, and identify weak signals and early examples.
4. **Identify Horizon 2 innovations.** Examine initiatives and ask whether each one prolongs the current system or moves toward the emerging one.
5. **Decide actions per horizon.** Examples: protect the core's performance, scale selected emerging businesses, seed options, and plan what to retire.
6. **Set horizon-specific metrics and governance**, so that early-stage work is not judged by core-business criteria.
7. **Review regularly**, moving initiatives between horizons as evidence accumulates.

#### Uses in Digital Strategy

- **Balancing portfolios.** Distinguish sustaining improvements to existing digital services from emerging digital businesses and from long-term options such as new technologies or ecosystem models.
- **Legacy transition.** Plan how to extract value from legacy platforms while building their successors, including sunset planning.
- **Different governance for different work.** Avoid applying the same business-case rules and reporting to work with very different uncertainty.
- **Capability building.** Identify skills and partnerships needed years before they generate returns.
- **Futures and sustainability.** Use the transition form to explore shifts such as decarbonisation and digital inclusion in which the current system is under pressure.

#### Limitations

- **Fuzzy boundaries.** Classification of initiatives into horizons is partly subjective and often contested.
- **Time frames vary.** A horizon can mean a few months in fast-moving markets or many years in infrastructure-heavy sectors.
- **Core dominance.** Horizon 1 usually has the loudest voice and the budget, so later horizons can be starved without explicit protection. [Inference]
- **False separation.** Real initiatives interact, for example when H3 work depends on H1 data or platforms.
- **Limited market detail.** The model frames timing and balance but offers no analysis of customers, competition, or technology maturity.
- **Weak empirical basis for ratios.** Allocation rules are heuristics, not laws.

### Using the Tools Together

```mermaid
flowchart TD
    A["Clarify purpose, users, and scope"] --> B["Wardley Map: landscape, evolution, inertia"]
    B --> C["Identify strategic options: build, buy, partner, exploit shifts"]
    C --> D["Business Model Canvas: design or revise models for chosen options"]
    D --> E["Assumptions and experiments: desirability, feasibility, viability"]
    E --> F["Three Horizons: sequence and fund options over time"]
    F --> G["Portfolio decisions and roadmap"]
    G --> H["Review: update map, canvas, and horizons"]
    H --> B
```

| Step | Tool | Contribution |
| --- | --- | --- |
| Understand the situation | Wardley Map | Shows where capabilities sit, what is commoditising, and where inertia lies |
| Decide how to compete or create value | Business Model Canvas | Describes the model that uses the landscape, and identifies assumptions to test |
| Decide timing and balance | Three Horizons | Places initiatives into core, emerging, and option categories, with different metrics and funding |

**Linking examples**

- A map shows that a capability is moving toward commodity. The canvas is revised so that this capability is obtained through a partner (key partnerships) instead of built (key activities), which changes the cost structure.
- A canvas for a new digital service is classed as Horizon 2, which determines its funding stage gates and metrics.
- A Horizon 3 option is explored by mapping the components it would depend on, to see how early or late the market is.

#### Worked Example

The Python example below combines two quantitative aids. First, it classifies components from a map by evolution score, compares the sourcing approach the stage suggests with the current one, and flags mismatches for review. Second, it analyses a horizon portfolio: share of spend against a target allocation and gross expected value per horizon. All numbers are hypothetical.

```python
STAGES = [(0.25, "genesis", "explore"), (0.50, "custom-built", "build"),
          (0.75, "product", "buy"), (1.01, "commodity", "utility")]

def stage(score):
    for limit, name, mode in STAGES:
        if score < limit:
            return name, mode

COMPONENTS = {
    # name: (evolution score 0..1, current sourcing mode, spend)
    "Online portal":    (0.62, "build",   1.2),
    "Identity check":   (0.82, "build",   0.9),
    "Case management":  (0.45, "build",   1.5),
    "AI triage models": (0.20, "explore", 0.8),
    "Data platform":    (0.60, "buy",     2.0),
    "Cloud compute":    (0.92, "utility", 0.4),
}

print(f"{'Component':<18}{'Evol.':>6}  {'Stage':<13}{'Expected':<9}{'Current':<9}Check")
total = mismatch = 0.0
for name, (score, current, spend) in COMPONENTS.items():
    st, expected = stage(score)
    ok = expected == current
    total += spend
    if not ok:
        mismatch += spend
    print(f"{name:<18}{score:>6.2f}  {st:<13}{expected:<9}{current:<9}{'ok' if ok else 'review (inertia?)'}")
print(f"Spend on components to review: {mismatch:.1f} of {total:.1f} ({100 * mismatch / total:.1f}%)\n")

PROJECTS = [
    # name, horizon, spend, probability of success, value if successful
    ("Core service optimisation",    1, 6.0, 0.90, 10.0),
    ("Channel consolidation",        1, 2.0, 0.85,  4.0),
    ("Data-driven product extension",2, 2.5, 0.50,  9.0),
    ("Partnership platform pilot",   2, 1.0, 0.40,  5.0),
    ("Autonomous agent research",    3, 0.8, 0.15, 20.0),
    ("New ecosystem business model", 3, 0.7, 0.10, 25.0),
]
TARGET = {1: 70, 2: 20, 3: 10}

spend = {h: 0.0 for h in TARGET}
ev = {h: 0.0 for h in TARGET}
for _, h, s, p, v in PROJECTS:
    spend[h] += s
    ev[h] += p * v
grand = sum(spend.values())
print(f"{'Horizon':<8}{'Spend':>7}{'Share':>8}{'Target':>8}{'Gap':>8}{'Exp. value':>12}{'EV/spend':>10}")
for h in (1, 2, 3):
    share = 100 * spend[h] / grand
    print(f"H{h:<7}{spend[h]:>7.1f}{share:>7.1f}%{TARGET[h]:>7}%{share - TARGET[h]:>+8.1f}{ev[h]:>12.2f}{ev[h] / spend[h]:>10.2f}")
```

**Output**



```
Component          Evol.  Stage        Expected Current  Check
Online portal       0.62  product      buy      build    review (inertia?)
Identity check      0.82  commodity    utility  build    review (inertia?)
Case management     0.45  custom-built build    build    ok
AI triage models    0.20  genesis      explore  explore  ok
Data platform       0.60  product      buy      buy      ok
Cloud compute       0.92  commodity    utility  utility  ok
Spend on components to review: 2.1 of 6.8 (30.9%)

Horizon   Spend   Share  Target     Gap     Exp. value  EV/spend
H1          8.0   61.5%     70%    -8.5       12.40      1.55
H2          3.5   26.9%     20%    +6.9        6.50      1.86
H3          1.5   11.5%     10%    +1.5        5.50      3.67
```

The horizon expected value for horizon $h$ is

$$EV_h = \sum_{i \in h} p_i V_i$$

where $p_i$ is the probability of success and $V_i$ the value if successful. The share of spend is $s_h / \sum_k s_k$.

**Explanation**

- The online portal and the identity check are built in-house although their evolution scores place them at product and commodity stages. That is 2.1 of 6.8 (30.9%) of component spend flagged for review. The flag is a question, not a verdict. The team should ask whether the bespoke build reflects genuine differentiation, legacy inertia, or a constraint such as regulation.
- The case management component is custom-built and placed in the custom-built stage, which fits, while the early-stage AI component is in an exploratory mode. The cloud component uses a utility approach, as its stage suggests.
- The portfolio has 61.5% of spend in Horizon 1 against a 70% target, so it is tilted toward emerging work (Horizon 2 at 26.9% against 20%). Whether that is a problem depends on strategy. An organisation may deliberately overweight Horizon 2 while a platform transition is under way.
- Expected value per unit of spend is highest for Horizon 3, but the probabilities and values for speculative work are the least reliable estimates, and the figures are gross of spend. Do not use them to justify large shifts of funding. Use them to check whether the option portfolio is cheap enough to hold and diverse enough to matter.
- The numbers depend on the thresholds, probabilities, and values chosen. Test how the flags and gaps change under different assumptions before acting on them.

### Choosing the Right Tool

| If the question is... | Start with... |
| --- | --- |
| Where should we build, buy, or rent, and what is about to commoditise? | Wardley Map |
| How do we describe or redesign how we create and capture value? | Business Model Canvas |
| Do customers actually want this, and what do they value? | Value Proposition Canvas plus customer experiments |
| How should we balance current performance with future growth? | Three Horizons |
| How do we move from a declining system to an emerging one? | Three Horizons (futures form) |
| What forces shape our industry and competitors? | Competitive analysis tools (for example Five Forces) alongside a map |
| How do we translate strategy into measurable goals? | Goal-setting frameworks such as objectives and key results |
| How do we prepare for different possible futures? | Scenario planning |

### Facilitation and Practice

- **Invite diverse perspectives.** Include business, technology, operations, finance, risk, and frontline staff, and where possible users and partners, so that the maps and canvases reflect different views.
- **Use a visible, editable medium.** Whiteboards, sticky notes, or collaborative boards keep discussion open. Avoid polishing too early.
- **Timebox.** A first-pass map, canvas, or horizons view can be made in a workshop. Refine it with evidence later.
- **Capture disagreement.** Differences in evolution placement, assumptions, or horizon classification are useful data.
- **Connect to decisions.** End each session with decisions, owners, experiments, and review dates.
- **Keep artefacts alive.** Maintain version history, and revisit them when the context changes or at fixed intervals.
- **Use evidence.** Support placements and assumptions with market data, user research, and operational evidence when available.

### Sustainability Considerations

1. **Wardley Maps.** Add environmental dependencies (energy, water, materials, hardware lifecycle) and social dependencies (skills, community trust, regulatory licence) as components. This reveals concentration risk and reliance on commodity inputs whose availability or cost may change. Mapping the digital footprint of services (compute, data storage, devices) supports decisions about efficient, standard services and lifecycle extension.
2. **Business Model Canvas.** Extend the canvas with environmental and social layers, or add questions to each block: what resources and emissions does each activity consume and create, who is affected, and what value is created or lost beyond the organisation. Sustainable and triple-layered canvases exist for this purpose. Revenue models that depend on maximising usage or data collection can conflict with environmental and privacy goals, and the canvas can bring that tension into view.
3. **Three Horizons.** The futures form was developed for transitions, so Horizon 3 can describe a sustainable future state, with Horizon 2 examining which innovations genuinely bridge toward it and which only prolong unsustainable practice. Horizon 1 planning should include responsible retirement of assets and practices, including decommissioning and e-waste handling.
4. **Sustaining the practice.** Maps, canvases, and horizon views decay quickly if they are made once. Assign ownership, set review cadence, and record decisions so the tools keep informing strategy. [Inference: review cadence depends on market speed.]
5. **Fair access.** When mapping users and needs, include people with limited digital access or skills so that strategy does not optimise only for the best-served users.

### Common Pitfalls

**Across the tools**

- **Tool as deliverable.** Producing a polished artefact with no decisions or experiments.
- **Single-author views.** One person produces the map, canvas, or horizons view, and other perspectives are missing.
- **False precision.** Treating subjective placements, probabilities, and ratios as measurements.
- **No refresh.** Artefacts become outdated while the context changes.
- **Ignoring sustainability and risk.** Environmental, social, security, and regulatory aspects are added late or not at all.

**Wardley Mapping**

- Starting with components instead of user needs.
- Mapping everything, which produces unreadable maps and delays decisions.
- Placing components by what the organisation wants, not by market evidence.
- Forgetting inertia, which is often the deciding factor in adoption of change.

**Business Model Canvas**

- Filling blocks with generic words that any business could use.
- Treating the canvas as a plan instead of a set of hypotheses to test.
- Mixing several segments or models on one canvas without separating them.
- Ignoring the links between blocks, such as whether channels and relationships fit the segment and revenue model.

**Three Horizons**

- Labelling every initiative Horizon 2 or Horizon 3 to protect it from scrutiny.
- Judging early-stage work with core-business metrics, or core work with option-style tolerance.
- Fixing an allocation ratio without checking whether it fits the strategy and context.
- Treating horizons as silos and ignoring dependencies, such as H3 work needing H1 data.

### Practical Checklist

1. State the **purpose** and the decision the exercise will inform.
2. Identify **users and needs**, and validate them with evidence.
3. Build a **map** of the value chain, placing components by evolution, with movement and inertia marked.
4. List **options** (build, buy, partner, exploit, defend) and note what the map implies for each.
5. Describe current and alternative **business models** on canvases, one per segment or venture.
6. List **critical assumptions** for each model and design experiments for the riskiest ones.
7. Classify initiatives by **horizon**, set horizon-appropriate metrics and governance, and compare spend with a target allocation.
8. Add **sustainability, risk, and inclusion** considerations to each tool.
9. Record **decisions, owners, and review dates**.
10. **Revisit** the map, canvas, and horizons view at fixed intervals and when the context shifts.

**Conclusion**

Wardley Mapping, the Business Model Canvas, and Three Horizons address complementary aspects of digital strategy. A Wardley Map builds shared awareness of the landscape and informs sourcing, timing, and inertia decisions. The Business Model Canvas turns strategic options into explicit business models with testable assumptions. Three Horizons keeps today's performance, emerging opportunities, and long-term options in balance, with governance suited to each. Used together, they connect situation, model, and portfolio, but they remain aids to judgement: placements, ratios, and estimates are hypotheses that need evidence, diverse input, and regular review. Extending each tool with environmental, social, and risk considerations keeps strategy accountable to long-term outcomes.

**Related Topics**

- Value Proposition Canvas and jobs-to-be-done analysis
- Lean startup methods and assumption testing
- Platform business models and network effects
- Digital business model patterns and monetisation
- Scenario planning and strategic foresight
- Innovation portfolio management and stage-gate funding
- Technology sourcing, vendor lock-in, and build-versus-buy decisions
- Objectives and key results and strategy execution
- Sustainable business model design and triple-layered canvases
- Systems thinking and transition management