## Trade in Value Added and Global Input Output Tables


### Overview

Trade in Value Added (TiVA) is an empirical and statistical framework designed to measure international trade by the domestic value contributed at each production stage, rather than by gross trade flows, directly addressing the double-counting problem created by fragmented global value chains discussed throughout this chapter. Global Input-Output (I-O) tables are the statistical infrastructure that makes TiVA measurement possible — multi-country accounting frameworks tracking how inputs from one country/industry flow into production in other countries/industries. Together, they provide the empirical, quantitative counterpart to the largely conceptual and qualitative GVC/GPN frameworks covered previously in this chapter.

**Key Points**

- Traditional gross trade statistics count the full value of a good every time it crosses a border, which substantially overstates and distorts the true economic contribution of any single country when a product's components cross multiple borders during production, as is now standard in most global value chains.
- TiVA reallocates trade value to the country where that value was actually created (value-added), providing a measurement that aligns with the value capture and value chain concepts introduced earlier in this chapter (Value Chain Analysis, smile curve, upgrading).
- Global Input-Output tables are the foundational data structure enabling TiVA calculation, tracking inter-industry and inter-country flows of intermediate inputs across the entire world economy.

### The Double-Counting Problem in Gross Trade Statistics

**Key Points**

- In a fragmented global value chain, a single physical component may cross international borders multiple times — raw material exported from Country A to Country B for processing, the processed component exported from B to Country C for assembly, and the finished product exported from C to the final consumer market — with each border crossing counted at full gross value in conventional trade statistics.
- This means the same underlying value-added, once created, can be counted multiple times as it embeds in outputs that continue moving through the chain, systematically inflating the measured trade volume and distorting country-level trade balance figures relative to actual economic value creation.
- The distortion is particularly significant for countries occupying assembly-stage roles in global value chains: gross export statistics can substantially overstate the assembling country's true economic gain from that trade, since most of the exported product's value may have been created elsewhere (components, design, branding) and merely passed through the assembly stage.

### Illustrative Example: The "iPhone Problem"

A frequently cited illustrative case (widely discussed in TiVA literature, based on published academic research analyzing smartphone value chains) demonstrates the gross-versus-value-added trade distortion: a smartphone assembled in one country from components sourced across many countries is recorded, under conventional gross trade statistics, as a full-value export from the assembly country to the destination market — even though the assembly country's actual domestic value-added contribution (labor, minor local inputs) may represent only a small fraction of the product's total value, with the majority of value-added attributable to component-producing countries and the design/branding country. [Inference: specific percentage breakdowns cited in various versions of this example differ across studies and time periods depending on the specific product and methodology used; treat specific cited percentages as illustrative of the broader point rather than as a fixed, universal figure.]

```mermaid
flowchart LR
    subgraph Gross["Conventional Gross Trade Accounting"]
      direction LR
      CompCountry[Component-Producing Countries] -->|Full component value counted| AssemblyCountry[Assembly Country]
      AssemblyCountry -->|Full finished product value counted| Destination[Destination Market]
    end
```

```mermaid
flowchart LR
    subgraph ValueAdded["Trade in Value Added Accounting"]
      direction LR
      Design[Design/Brand Country:<br/>Value-added attributed here] --> Product[Finished Product]
      Components[Component Countries:<br/>Value-added attributed here] --> Product
      Assembly[Assembly Country:<br/>Only its actual value-added attributed] --> Product
      Product --> Destination2[Destination Market]
    end
```

### Global Input-Output Tables: Structure and Methodology

#### Basic Input-Output Framework

An input-output table records, for a given economy, how much output from each industry is used as an intermediate input by every other industry, plus final demand (consumption, investment, exports). This accounting framework, originally developed by Wassily Leontief (for which he received the Nobel Memorial Prize in Economic Sciences in 1973), forms the mathematical basis for tracing value flows through an economy.

#### Extension to Global (Multi-Country) Input-Output Tables

Global I-O tables extend the single-country framework by linking national input-output tables across many countries, tracking not only domestic inter-industry flows but also which country supplies intermediate inputs to which other country's industries — the essential data structure required to trace value-added across international production stages.

**Key Points**

- Constructing global I-O tables requires harmonizing national statistical data (which often uses different industry classifications, base years, and data collection methodologies) across many countries into a single, internally consistent multi-country framework — a substantial and ongoing statistical and methodological undertaking.
- Major global I-O database initiatives include the OECD's Trade in Value Added (TiVA) database, the World Input-Output Database (WIOD), and the Eora Global Supply Chain Database, each using somewhat different methodologies, country/industry coverage, and update frequencies. [Unverified: specific current coverage, update schedules, and methodological details for these databases change over time; consult the respective database's current documentation directly for up-to-date specifics.]
- The mathematical core of value-added trade calculation typically relies on the Leontief inverse matrix, which captures the total (direct plus indirect) input requirements across the entire linked global production system needed to satisfy one unit of final demand for a given product in a given country.

### Key TiVA Metrics and Indicators

**Key Points**

- **Domestic Value-Added (DVA) share of gross exports**: the proportion of a country's gross export value that reflects value actually created domestically, as opposed to value embedded in imported intermediate inputs that merely pass through — a core TiVA indicator for assessing a country's true value capture from its trade activity.
- **Foreign Value-Added (FVA) share of gross exports**: the complementary measure, indicating how import-dependent a country's export production is; higher FVA share typically indicates deeper integration into fragmented global value chains as an assembly or processing stage rather than a more self-contained producer.
- **Value-added trade balance**: recalculating bilateral trade balances using value-added rather than gross figures, which can substantially differ from and sometimes reverse the picture presented by conventional gross trade balance statistics between any two countries.
- **Backward and forward participation indices**: measures of how much a country's exports rely on imported inputs (backward GVC participation) versus how much a country's exports are used as inputs by other countries' exports (forward GVC participation), providing a quantitative characterization of a country's position within global value chains, connecting directly to the smile curve and upgrading concepts discussed earlier in this chapter.

### Applications to Value Chain and Production Network Analysis

**Key Points**

- TiVA and global I-O analysis provide the empirical, quantitative validation mechanism for many of the qualitative frameworks covered in this chapter: smile curve value distribution claims, buyer-driven versus producer-driven chain characterizations, and functional upgrading trajectories can all, in principle, be tested and measured against actual global I-O data rather than relying solely on case-study or illustrative analysis.
- Backward/forward participation indices provide a quantitative proxy for a country's position on the smile curve: high backward participation with low forward participation is generally consistent with an assembly-stage, lower-value-added position, while high forward participation (a country's output feeding extensively into other countries' further processing and exports) can indicate a more upstream, potentially higher-value-added position such as component or raw-material supply. [Inference: this mapping is a useful heuristic connection between two related but distinct concepts, not a strict mathematical equivalence; the smile curve is a stylized value-distribution model while participation indices are precise statistical measures, and the two should be used as complementary rather than interchangeable analytical tools.]
- Global I-O data has become an important tool for policy analysis of trade agreements, tariff impact assessment, and supply chain resilience/risk analysis, since it allows analysts to trace how a shock (tariff, disruption, sanction) in one country's industry propagates through value-added-weighted linkages to other countries' industries — providing an empirically grounded complement to the more qualitative geopolitical risk discussions elsewhere in this curriculum.

### Limitations and Methodological Considerations

**Key Points**

- **Data lag**: global I-O tables typically require substantial time to construct and harmonize across many countries, meaning published TiVA data often reflects economic conditions from several years prior rather than real-time trade patterns — a significant limitation for using TiVA analysis in fast-moving risk assessment contexts. [Unverified: specific current data lag times vary by database and have historically ranged from roughly two to several years; consult the specific database's current documentation for precise timeliness.]
- **Industry aggregation limitations**: global I-O tables typically classify economic activity into broad industry sectors rather than highly granular product categories, which can obscure significant value-added heterogeneity within a single industry classification.
- **Methodological differences across databases**: because different global I-O database initiatives (OECD TiVA, WIOD, Eora, and others) use different country/industry coverage, base years, and estimation methodologies, results for the same country-year-industry combination can differ somewhat across databases, requiring analysts to document which specific data source underlies any given TiVA claim.
- **Assumes relatively stable input-output technical coefficients**: I-O analysis techniques, including the Leontief inverse calculation, generally assume that the technical relationship between inputs and outputs (how many units of input X are required to produce one unit of output Y) remains stable over the analysis period, which can be a limiting assumption during periods of rapid technological change or significant supply chain restructuring.

### Common Pitfalls

- Citing gross trade statistics (e.g., bilateral trade deficits/surpluses) as a direct measure of comparative economic value capture between countries, without accounting for the substantial distortion fragmented value chains introduce into gross trade figures relative to actual value-added trade.
- Treating TiVA and global I-O data as perfectly current, real-time measurement, when significant data construction lag is a standard and often underappreciated limitation of this analytical approach.
- Comparing TiVA figures drawn from different underlying databases (OECD TiVA vs. WIOD vs. Eora) without accounting for methodological differences that can produce materially different results for ostensibly the same measurement.
- Over-interpreting backward/forward participation indices as a precise, one-to-one measurement of smile curve position, when the two concepts, while related, are analytically distinct and should be used as complementary rather than interchangeable evidence.

### Related Topics

- Smile Curve and Value Capture
- Economic, Functional, and Social Upgrading
- Buyer Driven Versus Producer Driven Chains
- Comparative Advantage and Location Choice
- Global Production Networks Framework
- Geopolitical Risk Analysis in Global Supply Chains
- Input-Output Economics and the Leontief Model