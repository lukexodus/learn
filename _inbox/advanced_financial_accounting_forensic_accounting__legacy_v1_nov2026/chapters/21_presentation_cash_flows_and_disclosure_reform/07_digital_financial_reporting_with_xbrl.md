## Digital Financial Reporting with XBRL


### Scope and Purpose

**XBRL (eXtensible Business Reporting Language)** is an open, XML-based standard that attaches machine-readable meaning to business and financial data. Each reported number is tagged with a standardized concept (what it is), a period (when it applies), an entity (who reported it), a unit (what it is measured in), and optional dimensional qualifiers (for example, which segment it belongs to). Securities regulators, banking supervisors, tax authorities, and company registries use it as the delivery format for financial statements and related disclosures.

This reference covers:

- The problem structured reporting addresses and the XBRL architecture
- Taxonomies, instance documents, facts, contexts, units, dimensions, and linkbases
- Inline XBRL (iXBRL), the format used in current mandates
- Worked tagging examples for balance sheet, income statement, cash flow statement, and segment data
- Taxonomy extensions, anchoring, and the preparation workflow
- The regulatory landscape (SEC, ESEF, UK, supervisory reporting, sustainability reporting)
- Data quality validation, common errors, and internal controls
- Forensic accounting uses of XBRL data and limits of the evidence it provides

> Mandates, phase-in dates, taxonomy versions, and validation rules change frequently. Statements about regulatory regimes reflect general understanding at the time of writing and should be confirmed against current regulator and standard-setter publications.

### Why Structured Reporting

| Problem with unstructured filings (PDF, HTML, paper) | How XBRL addresses it |
| --- | --- |
| Analysts re-key numbers manually, introducing errors and delay | Each fact is machine-readable and can be extracted without re-keying |
| Line item labels vary between companies ("Sales", "Net revenues", "Turnover") | Different labels map to one standardized concept (for example `us-gaap:Revenues` or `ifrs-full:Revenue`) |
| Cross-company and cross-period comparison requires manual normalization | Concepts, periods, and units are explicit and comparable |
| Arithmetic and consistency errors are found late, if at all | Calculation relationships and validation rules are checked automatically at preparation and submission |
| Regulators sample a small number of filings by hand | Regulators can screen entire filing populations with software |
| Disclosures are narrative blobs | Text blocks and detail-tagged notes can be located, extracted, and compared |

Structured data supports comparability and automated analysis. It does not by itself make the underlying accounting correct. A well-formed XBRL filing can still contain misstatements, so the format is best understood as an additional lens for review and not a substitute for audit evidence.

### XBRL Architecture

An XBRL report has two main components, supported by validation and consumption layers.

1. **Taxonomy**: a dictionary of reporting concepts (elements), their definitions, data types, labels, references to authoritative literature, and relationships (presentation, calculation, definition). Examples are the US GAAP Financial Reporting Taxonomy (maintained by FASB) and the IFRS Accounting Taxonomy (maintained by the IFRS Foundation).
2. **Instance document**: the actual report. It contains **facts** (tagged values), **contexts** (entity, period, dimensions), **units**, and **footnotes**, and points to the taxonomy it uses.

```mermaid
flowchart LR
    A["Standard-setter taxonomy: US GAAP or IFRS elements and linkbases"] --> C["Entity extension taxonomy: custom elements and relationships"]
    A --> D["Instance document: facts, contexts, units, footnotes"]
    C --> D
    D --> E["Validation: XBRL spec, regulator rules, quality rules"]
    E --> F["Submission to regulator or filing agent portal"]
    F --> G["Public data services: APIs, bulk datasets, viewers"]
    G --> H["Investors, analysts, auditors, forensic examiners, researchers"]
```

#### Governing Specifications

| Specification | Role |
| --- | --- |
| XBRL 2.1 | Base specification: instance structure, taxonomy schema, linkbases, contexts, units |
| XBRL Dimensions 1.0 | Multidimensional modeling: axes, members, domains, hypercubes |
| Inline XBRL 1.1 | Embeds XBRL tags directly in an XHTML human-readable document |
| Inline XBRL Transformation Registry | Standard formats for converting displayed text (for example `1.234,5` or "twelve") into values |
| Formula 1.0 and Table Linkbase 1.0 | Business-rule assertions and table layout definitions |
| Taxonomy Packages and Report Packages | Standard ZIP packaging for taxonomies and reports |
| Open Information Model (OIM) | Syntax-independent data model underlying xBRL-XML, xBRL-JSON, and xBRL-CSV |
| Extensible Enumerations | Controlled lists of permitted values |

Specification version numbers and regulator-specific profiles evolve. Regulators publish their own filing manuals that add constraints on top of the base specifications.

### Core Building Blocks

#### Anatomy of a Fact

Every fact combines a concept, a context, a unit (for numeric facts), an accuracy attribute, and a value.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Anatomy of an XBRL Fact (svg_diagram)</text>
<rect x="30" y="48" width="270" height="50" rx="6" fill="#eef4fb" stroke="#1f77b4" />
<text x="165" y="68" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Concept</text>
<text x="165" y="86" text-anchor="middle" font-size="12" fill="#222222">us-gaap:Revenues</text>
<rect x="30" y="108" width="270" height="80" rx="6" fill="#eef7ee" stroke="#2ca02c" />
<text x="165" y="127" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Context</text>
<text x="165" y="145" text-anchor="middle" font-size="12" fill="#222222">Entity: CIK 0001234567</text>
<text x="165" y="161" text-anchor="middle" font-size="12" fill="#222222">Period: 2024-01-01 to 2024-12-31</text>
<text x="165" y="177" text-anchor="middle" font-size="12" fill="#222222">Dimension: Segment = Europe</text>
<rect x="30" y="198" width="270" height="50" rx="6" fill="#fff6e8" stroke="#ff7f0e" />
<text x="165" y="218" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Unit</text>
<text x="165" y="236" text-anchor="middle" font-size="12" fill="#222222">iso4217:USD</text>
<rect x="30" y="258" width="270" height="50" rx="6" fill="#f6eefa" stroke="#9467bd" />
<text x="165" y="278" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Accuracy</text>
<text x="165" y="296" text-anchor="middle" font-size="12" fill="#222222">decimals = -5 (nearest 100,000)</text>
<line x1="300" y1="73" x2="348" y2="150" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="300" y1="148" x2="348" y2="168" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="300" y1="223" x2="348" y2="188" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="300" y1="283" x2="348" y2="204" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="350" y="120" width="150" height="100" rx="10" fill="#f2f2f2" stroke="#333333" stroke-width="2" />
<text x="425" y="176" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">FACT</text>
<line x1="500" y1="170" x2="558" y2="170" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="560" y="135" width="170" height="70" rx="6" fill="#fdecec" stroke="#d62728" />
<text x="645" y="160" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Reported value</text>
<text x="645" y="182" text-anchor="middle" font-size="13" fill="#222222">412,300,000</text>
</svg>

#### Taxonomy Components

| Component | File type | Content |
| --- | --- | --- |
| Schema | `.xsd` | Element declarations: name, data type, period type, balance, abstract flag |
| Presentation linkbase | `.xml` | Parent-child hierarchy and ordering for display (statement structure) |
| Calculation linkbase | `.xml` | Summation relationships with weights of +1 or -1 |
| Definition linkbase | `.xml` | Dimensional structures (hypercubes, axes, members) and other relationships such as general-special |
| Label linkbase | `.xml` | Human-readable labels in each language and role (standard, total, negated, period start, period end, documentation) |
| Reference linkbase | `.xml` | Citations to authoritative literature (for example ASC or IFRS paragraphs) |

#### Key Element Attributes

| Attribute | Meaning | Accounting significance |
| --- | --- | --- |
| `periodType` | `instant` or `duration` | Balance sheet items are instants; income and cash flow items are durations |
| `balance` | `debit` or `credit` (or absent) | Drives sign interpretation in calculations and quality checks |
| `type` | Data type (for example monetary, shares, per-share, string, text block, pure) | Determines the unit and format of the value |
| `abstract` | True for headings and structural elements | Abstract elements carry no facts |
| `nillable` | Whether a fact may be nil | Allows an explicit "not reported" |

Illustrative element characteristics (confirm against the taxonomy release in force):

| Element | Period type | Balance |
| --- | --- | --- |
| `us-gaap:Assets` | Instant | Debit |
| `us-gaap:Liabilities` | Instant | Credit |
| `us-gaap:Revenues` | Duration | Credit |
| `us-gaap:NetIncomeLoss` | Duration | Credit |
| `us-gaap:PaymentsToAcquirePropertyPlantAndEquipment` | Duration | Credit |
| `ifrs-full:Revenue` | Duration | Credit |
| `ifrs-full:CashFlowsFromUsedInOperatingActivities` | Duration | None |

#### Contexts, Units, and Sign

- **Context**: contains the entity identifier (with a scheme, such as the SEC CIK or the ISO 17442 Legal Entity Identifier), the period (instant or start/end), and optional dimensional members.
- **Unit**: for example `iso4217:USD`, `xbrli:shares`, or a ratio such as USD per share.
- **Sign convention**: the fact value carries the sign that matches the element's definition, not the sign as displayed. A decrease in cash balances shown as "(80)" in a statement may be stored as a positive value in an element named "IncreaseDecrease...", with a **negated label** controlling how it is displayed.

#### Accuracy: Decimals, Scale, and Sign

A numeric fact states its precision through `decimals` (the number of decimal places, where negative values round to tens, hundreds, thousands, and so on). Reported values are interpreted as lying within a rounding interval.

$$\text{interval} = \text{value} \pm 0.5 \times 10^{-\text{decimals}}$$

In Inline XBRL, the displayed text is converted to the stored value using the `scale` and `sign` attributes:

$$v = \sigma \times d \times 10^{s}$$

where $d$ is the displayed number (after any format transformation), $s$ is the `scale`, and $\sigma=-1$ if `sign="-"` and $+1$ otherwise. A displayed "1,234.5" with `scale="6"` is stored as 1,234,500,000.

**Key distinction:** `scale` is a display-to-value conversion factor, while `decimals` describes the accuracy of the stored value. They are independent, and confusing them is a frequent source of tagging errors.

#### Dimensions (Multidimensional Data)

Dimensional modeling attaches qualifiers to facts without creating a new element for every combination.

| Term | Meaning | Example |
| --- | --- | --- |
| Axis | A dimension along which data is broken down | `us-gaap:StatementBusinessSegmentsAxis` |
| Member | A value on the axis | A custom `EuropeSegmentMember` |
| Domain | The set of members on an axis | All reportable segments |
| Line items | Concepts reported across the hypercube | Revenues, operating income |
| Hypercube (table) | The combination of axes and line items | Segment disclosure table |

Dimensional qualifiers are placed in different context containers depending on the regime. SEC filings place them in the context's `segment`, while ESEF requires them in `scenario`.

### Inline XBRL

**Inline XBRL** embeds the tags in the same XHTML document that humans read, so there is one document instead of a separate HTML file and a separate XML instance. It is the format required by the major current regimes (SEC and ESEF among them).

| Element | Purpose |
| --- | --- |
| `ix:header` | Container (typically hidden) for references, contexts, units, and hidden facts |
| `ix:references` | Links the document to its taxonomy schema |
| `ix:resources` | Holds contexts and units |
| `ix:hidden` | Facts needed for the data but not displayed (for example cover-page flags) |
| `ix:nonFraction` | Numeric fact tied to displayed text |
| `ix:nonNumeric` | Text, date, or other non-numeric fact, including entire text blocks |
| `ix:continuation` | Lets a single text-block fact span discontiguous sections |
| `ix:footnote` | Footnote attached to facts |
| `ix:exclude` | Excludes embedded text from a text-block fact |

**Benefits for assurance and review:** the tagged number is the displayed number, which removes a class of mismatches between the human-readable document and the data. The tag itself, the choice of element, the context, and the scale can still be wrong.

**Example** (Inline XBRL fragment)

```html
<html xmlns="http://www.w3.org/1999/xhtml"
      xmlns:ix="http://www.xbrl.org/2013/inlineXBRL"
      xmlns:ixt="http://www.xbrl.org/inlineXBRL/transformation/2020-02-12"
      xmlns:xbrli="http://www.xbrl.org/2003/instance"
      xmlns:link="http://www.xbrl.org/2003/linkbase"
      xmlns:xlink="http://www.w3.org/1999/xlink"
      xmlns:iso4217="http://www.xbrl.org/2003/iso4217"
      xmlns:us-gaap="http://fasb.org/us-gaap/2024"
      xmlns:dei="http://xbrl.sec.gov/dei/2024">
<body>
  <div style="display:none">
    <ix:header>
      <ix:hidden>
        <ix:nonNumeric name="dei:DocumentType" contextRef="d2024">10-K</ix:nonNumeric>
      </ix:hidden>
      <ix:references>
        <link:schemaRef xlink:type="simple" xlink:href="acme-20241231.xsd"/>
      </ix:references>
      <ix:resources>
        <xbrli:context id="d2024">
          <xbrli:entity>
            <xbrli:identifier scheme="http://www.sec.gov/CIK">0001234567</xbrli:identifier>
          </xbrli:entity>
          <xbrli:period>
            <xbrli:startDate>2024-01-01</xbrli:startDate>
            <xbrli:endDate>2024-12-31</xbrli:endDate>
          </xbrli:period>
        </xbrli:context>
        <xbrli:unit id="usd"><xbrli:measure>iso4217:USD</xbrli:measure></xbrli:unit>
      </ix:resources>
    </ix:header>
  \</div\>

  <table>
    <tr>
      <td>Total revenues (in millions)</td>
      <td>$<ix:nonFraction name="us-gaap:Revenues" contextRef="d2024"
            unitRef="usd" decimals="-5" scale="6"
            format="ixt:num-dot-decimal">1,234.5</ix:nonFraction></td>
    </tr>
  </table>
</body>
</html>
```

**Output** (interpreted fact)

| Property | Value |
| --- | --- |
| Concept | `us-gaap:Revenues` |
| Period | 2024-01-01 to 2024-12-31 |
| Unit | USD |
| Stored value | 1,234,500,000 |
| Accuracy | Rounded to the nearest 100,000 (interval ±50,000) |

Note that the context in the hidden `ix:resources` block is shared by the hidden cover-page fact and the visible revenue fact, because both describe the same entity and period.

### Worked Examples of Tagging

All amounts are illustrative. Element names should be confirmed against the taxonomy release in force.

#### Example 1: Balance Sheet and Income Statement Lines (Traditional Instance View)

The same data in a traditional XBRL instance (as it would appear in the underlying data model of an Inline XBRL filing):

```xml
<xbrli:context id="i2024">
  <xbrli:entity>
    <xbrli:identifier scheme="http://www.sec.gov/CIK">0001234567</xbrli:identifier>
  </xbrli:entity>
  <xbrli:period><xbrli:instant>2024-12-31</xbrli:instant></xbrli:period>
</xbrli:context>

<xbrli:context id="d2024">
  <xbrli:entity>
    <xbrli:identifier scheme="http://www.sec.gov/CIK">0001234567</xbrli:identifier>
  </xbrli:entity>
  <xbrli:period>
    <xbrli:startDate>2024-01-01</xbrli:startDate>
    <xbrli:endDate>2024-12-31</xbrli:endDate>
  </xbrli:period>
</xbrli:context>

<xbrli:unit id="usd"><xbrli:measure>iso4217:USD</xbrli:measure></xbrli:unit>

<us-gaap:Assets      contextRef="i2024" unitRef="usd" decimals="-3">9876543000</us-gaap:Assets>
<us-gaap:Revenues    contextRef="d2024" unitRef="usd" decimals="-3">5400000000</us-gaap:Revenues>
<us-gaap:NetIncomeLoss contextRef="d2024" unitRef="usd" decimals="-3">500000000</us-gaap:NetIncomeLoss>
```

**Key point:** Assets uses an **instant** context, while revenue and net income use a **duration** context. Using the wrong period type for an element is a validation error.

#### Example 2: Cash Flow Statement and Sign Handling

**Example**

An entity reports the following operating cash flow items (USD millions, stored in full units in the instance):

| Line as presented | Element (illustrative) | Stored fact | Displayed |
| --- | --- | --- | --- |
| Net income | `us-gaap:ProfitLoss` | 500 | 500 |
| Depreciation and amortization | `us-gaap:DepreciationDepletionAndAmortization` | 120 | 120 |
| Increase in accounts receivable | `us-gaap:IncreaseDecreaseInAccountsReceivable` | 80 | (80), via negated label |
| Net cash provided by operating activities | `us-gaap:NetCashProvidedByUsedInOperatingActivities` | 540 | 540 |
| Purchases of property, plant, and equipment | `us-gaap:PaymentsToAcquirePropertyPlantAndEquipment` | 200 | (200), via negated label |
| Proceeds from borrowings | `us-gaap:ProceedsFromIssuanceOfLongTermDebt` | 100 | 100 |
| Net increase in cash | `us-gaap:CashCashEquivalentsRestrictedCashAndRestrictedCashEquivalentsPeriodIncreaseDecreaseIncludingExchangeRateEffect` | 440 | 440 |

**Output** (validation arithmetic)

$$500 + 120 - 80 = 540 \quad\text{(operating)}$$



$$540 - 200 + 100 = 440 \quad\text{(net change in cash)}$$

The calculation linkbase encodes the subtraction through weights. The element "Increase in accounts receivable" is stored as a positive 80 (an increase) but contributes to operating cash flow with weight -1. The statement shows it in parentheses because of the negated label, not because the stored value is negative.

**Common error:** tagging the displayed parentheses as a negative stored value for a concept whose natural meaning is already an "increase". The fact would then say receivables decreased by 80, which contradicts the economics.

For IFRS reporters, equivalent concepts come from the IFRS Taxonomy (for example `ifrs-full:CashFlowsFromUsedInOperatingActivities`), with the same period-type and sign logic.

#### Example 3: Dimensional Tagging of Segment Revenue

**Example**

An entity reports revenue of 412.3 million for its Europe segment. The member `EuropeSegmentMember` is a company extension on the standard segment axis.

Extension schema fragment:

```xml
<xs:element name="EuropeSegmentMember"
            id="acme_EuropeSegmentMember"
            type="nonnum:domainItemType"
            substitutionGroup="xbrli:item"
            xbrli:periodType="duration"
            abstract="true"
            nillable="true"/>
```

Instance fragment:

```xml
<xbrli:context id="d2024_europe">
  <xbrli:entity>
    <xbrli:identifier scheme="http://www.sec.gov/CIK">0001234567</xbrli:identifier>
    <xbrli:segment>
      <xbrldi:explicitMember dimension="us-gaap:StatementBusinessSegmentsAxis">
        acme:EuropeSegmentMember
      </xbrldi:explicitMember>
    </xbrli:segment>
  </xbrli:entity>
  <xbrli:period>
    <xbrli:startDate>2024-01-01</xbrli:startDate>
    <xbrli:endDate>2024-12-31</xbrli:endDate>
  </xbrli:period>
</xbrli:context>

<us-gaap:Revenues contextRef="d2024_europe" unitRef="usd" decimals="-5">412300000</us-gaap:Revenues>
```

**Output**

The same concept (`us-gaap:Revenues`) now appears with two contexts: one without a dimension (consolidated total) and one with the segment qualifier. Segment members should reconcile to the total, subject to eliminations and unallocated amounts, which are themselves modeled as members.

#### Example 4: Calculation Consistency and Rounding Tolerance

Rounded values mean a total need not equal the arithmetic sum of its displayed components. A conceptual worst-case bound for a summation with weights $w_i\in\{+1,-1\}$ is:

$$\left|\,x_{total}-\sum_i w_i x_i\,\right| \le 0.5\times10^{-\delta_{total}}+\sum_i 0.5\times10^{-\delta_i}$$

where $\delta$ denotes the `decimals` of each fact. This is an illustration of why small rounding differences are expected. Exact validation algorithms differ between specification versions and software, so confirm the rule applied by the relevant validator.

**Example**

Current assets (USD thousands, all facts at `decimals="-3"`):

| Fact | Reported (thousands) |
| --- | --- |
| Cash | 1,234 |
| Receivables | 2,345 |
| Inventory | 3,456 |
| Reported total current assets | 7,036 |

Arithmetic sum of components: $1{,}234 + 2{,}345 + 3{,}456 = 7{,}035$.

Difference: 1 thousand, or USD 1,000.

Worst-case bound: $3 \times 500 + 500 = 2{,}000$ USD.

**Output**

$1{,}000 \le 2{,}000$, so the difference is within rounding tolerance.

If the reported total were 7,100 instead, the difference would be USD 65,000, far above the bound of USD 2,000. That relationship would be flagged as a calculation inconsistency, which signals a keying, scaling, sign, or classification error.

### Taxonomy Extensions and Anchoring

Standard taxonomies cannot anticipate every company-specific line item. Preparers may create **extension elements** in their own namespace.

| Guideline | Rationale |
| --- | --- |
| Use a standard element whenever one exists with the same meaning | Preserves comparability |
| Create an extension only for a genuinely unique concept | Excessive extensions reduce comparability and can mask differences |
| Do not use an extension to avoid a standard element with a "less flattering" definition | Extension misuse is a recognized quality concern |
| Give the extension an accurate period type, balance, and data type | Prevents incorrect calculations and misinterpretation |
| Place the extension correctly in the presentation and calculation linkbases | Ensures it rolls up to the right totals |
| **Anchor** the extension to the closest standard element through a wider-narrower relationship | Lets users find comparable standard data |

Anchoring is mandatory for extension elements in the ESEF regime. In other regimes, treat it as best practice, and verify any requirement in the applicable filing manual.

### Preparation Workflow

```mermaid
flowchart TD
    A["Finalize financial statements and notes"] --> B["Map each line item and disclosure to taxonomy elements"]
    B --> C{"Standard element available?"}
    C -- Yes --> D["Use standard element"]
    C -- No --> E["Create extension element and anchor to nearest standard element"]
    D --> F["Tag document in Inline XBRL authoring tool"]
    E --> F
    F --> G["Validate: XBRL specification, regulator rules, quality rules"]
    G --> H{"Errors or warnings?"}
    H -- Yes --> I["Correct tags, contexts, scale, sign, or extensions"]
    I --> G
    H -- No --> J["Review rendered output and tie tagged values to source statements"]
    J --> K["Management and audit committee review"]
    K --> L["Submit to regulator or officially appointed mechanism"]
    L --> M["Monitor acceptance, comment letters, and data feeds"]
```

Tools commonly used in practice include commercial authoring and validation suites, regulator-provided validation at submission, and the open-source Arelle platform for validation and exploration. Tool choice affects efficiency but not the accounting judgments involved in tagging.

### Regulatory Landscape

| Jurisdiction or area | Regime | Format and taxonomy (general description) |
| --- | --- | --- |
| United States (SEC) | Mandatory interactive data for periodic reports, with phase-in beginning in 2009 and the move to Inline XBRL phased in from 2019 to 2021 by filer category | Inline XBRL; US GAAP Financial Reporting Taxonomy plus SEC taxonomies such as `dei`; IFRS Taxonomy for foreign private issuers reporting under IFRS as issued by the IASB; EDGAR Filer Manual rules apply |
| European Union (ESEF) | Annual financial reports of issuers on EU regulated markets, under Commission Delegated Regulation (EU) 2019/815 | XHTML report with Inline XBRL; consolidated IFRS statements tagged; ESEF taxonomy derived from the IFRS Taxonomy; block tagging of notes plus detailed tagging requirements that phased in; extensions anchored; LEI as entity identifier; dimensions in scenario |
| EU sustainability reporting | CSRD sustainability statements tagged under the ESRS taxonomy, with a planned central access point (ESAP) | Timelines and scope have been subject to legislative change, so verify current status |
| United Kingdom | ESEF-style requirements for listed issuers' annual reports; Companies House and HMRC accept or require iXBRL accounts and tax computations | UK taxonomies from the FRC; requirements for software filing have been evolving [Inference on exact dates] |
| Banking and insurance supervision | FFIEC Call Reports (US), EBA COREP and FINREP, EIOPA Solvency II reporting | Supervisory taxonomies; newer frameworks use the Open Information Model syntaxes such as xBRL-CSV [Inference on specific frameworks] |
| Other jurisdictions | Japan (EDINET), India, South Korea, Brazil, and others | National taxonomies built on IFRS or local GAAP |

Beyond primary financial statements, regulators have extended structured tagging to cover pages, fee exhibits, executive compensation versus performance disclosures, fund risk and return summaries, and other items. This reflects a broader policy direction toward machine-readable disclosure.

### Presentation, Cash Flow, and Disclosure Links

- **Presentation**: the presentation linkbase mirrors statement structure, while the label linkbase controls totals, negated labels, and period labels. A tagged statement may look identical to an untagged one yet carry different semantics if the sign or element choice is wrong.
- **Cash flows**: sign handling for working capital adjustments and investing and financing outflows is the most error-prone area, as Example 2 shows.
- **Disclosure notes**: notes can be tagged as text blocks (the whole note as a single fact) or **detail tagged** (individual numbers and policies). Detail tagging enables automated cross-checks, such as debt maturities summing to the carrying amount, or the tax rate reconciliation summing to the effective rate.
- **Disclosure reform**: increased use of structured data encourages standardized, comparable disclosure, but it also exposes inconsistencies between narrative and numeric disclosures.

### Data Quality Issues

| Issue | Description | Typical cause |
| --- | --- | --- |
| Scale error | Values off by 1,000 or 1,000,000 | Wrong `scale` or mixing thousands and millions |
| Sign error | Value stored with the wrong sign | Tagging parentheses as negatives; misunderstanding negated labels |
| Wrong period type | Instant used for a duration element, or the reverse | Tool mapping error |
| Wrong or duplicate context | Same period tagged in different contexts, splitting related facts | Inconsistent context creation |
| Unnecessary extension | Custom element when a standard exists | Insufficient taxonomy search, or deliberate avoidance |
| Inconsistent duplicates | Same concept, context, and unit with different values | Copying errors or conflicting disclosures |
| Calculation inconsistency | Components do not sum to total beyond rounding | Missing component, wrong weight, or keying error |
| Cover-page or `dei` errors | Wrong share count, public float, filer category, or fiscal period | Hidden-fact oversight |
| Unit error | Per-share value tagged in USD instead of USD per share, or shares tagged as USD | Unit mapping error |
| Text block mismatch | Tagged note does not capture the complete disclosure | Incorrect start and end of the tagged region |

Industry and regulator initiatives publish additional quality rules that run on top of the specifications. XBRL US, for example, maintains data quality rules for US GAAP filings. These screens detect plausible but anomalous patterns such as negative values for elements that should be positive.

### Internal Control and Assurance

- **Responsibility**: management is responsible for tagged data in the same way as for the underlying financial statements.
- **US context**: tagging is generally not within the scope of the financial statement audit. [Inference] Companies typically rely on disclosure controls and procedures and review processes to address tagging risk, and counsel should be consulted on liability treatment.
- **EU context**: in many Member States, auditors are required to express an opinion on whether the annual financial report complies with the ESEF format. Requirements vary by Member State.
- **Control activities**: documented element mapping, review of extensions by technical accounting, tie-out of tagged values to the final statements, roll-forward comparison to the prior period's tagging, and rendering review.

### Forensic Accounting Perspective

Structured filings offer large, consistent, searchable datasets. They support screening and corroboration, but they can also be a vehicle for obfuscation.

#### Red Flags in Structured Data

| Red flag | Why it matters | Test |
| --- | --- | --- |
| Heavy or growing use of extension elements for core line items | May indicate efforts to obscure comparability or avoid standard definitions | Compare extension counts to peers and to prior years; examine definitions and anchoring |
| Extension element duplicating a standard element's meaning | Possible evasion of comparability and rules | Review labels, documentation, and linkbase placement |
| Frequent changes in tagging of the same line item across periods | May signal reclassification without clear disclosure | Compare element usage over time |
| Sign or scale anomalies | Possible errors, or attempts to disguise adverse movements | Run quality rules and magnitude checks |
| Calculation relationships that fail beyond rounding | Possible errors or unreconciled adjustments | Recompute totals (see Example 4) |
| Differences between values originally reported and later restated | Possible misstatement, restatement, or revision | Compare facts across filings using filing date and accession reference |
| Amendment flags and descriptions on cover-page data | Indicates a restated or amended filing | Review `dei` amendment fields |
| Abnormal changes in accuracy (`decimals`) or reporting units between periods | May reflect changes in presentation practices | Compare accuracy metadata over time |
| Narrative disclosure inconsistent with numeric facts | Possible selective disclosure | Compare text block content with detail-tagged values |
| Sudden shifts in receivables, accruals, or cash flow relationships | Classic earnings quality indicators | Ratio screens (below) |

#### Analytical Screens Using Tagged Data

Two widely used screens built from tagged annual data:

**Days sales in receivables index (DSRI)**

$$\text{DSRI}=\frac{\text{AR}_t/\text{Revenue}_t}{\text{AR}_{t-1}/\text{Revenue}_{t-1}}$$

A value substantially above 1 means receivables are growing faster than revenue, which can indicate aggressive revenue recognition (or legitimate changes in credit terms).

**Total accruals to total assets (TATA)**

$$\text{TATA}=\frac{\text{Net income}-\text{Cash flow from operations}}{\text{Total assets}}$$

High positive values mean earnings are not backed by operating cash flow.

These ratios are screens, not proof. Thresholds must be calibrated to the industry and the investigation, and any flagged item requires follow-up with documentary evidence.

**Example**

| Item | 20X3 | 20X4 |
| --- | --- | --- |
| Revenue | 800 | 900 |
| Accounts receivable | 100 | 190 |
| Net income |  | 120 |
| Operating cash flow |  | 30 |
| Total assets |  | 1,000 |

$$\text{DSRI}=\frac{190/900}{100/800}=\frac{0.2111}{0.1250}\approx1.689$$



$$\text{TATA}=\frac{120-30}{1{,}000}=0.090$$

Receivables grew 90% against 12.5% revenue growth, and 9 percentage points of earnings were not supported by cash. Both measures warrant investigation of revenue recognition and collectibility.

#### Script: Screening Tagged Facts

```python
from decimal import Decimal as D

# Simplified structure: concept -> {fiscal year: value}
facts = {
    "Revenues": {2023: D("800"), 2024: D("900")},
    "AccountsReceivableNetCurrent": {2023: D("100"), 2024: D("190")},
    "NetIncomeLoss": {2024: D("120")},
    "NetCashProvidedByUsedInOperatingActivities": {2024: D("30")},
    "Assets": {2024: D("1000")},
}

def dsri(f, t, prior):
    cur = f["AccountsReceivableNetCurrent"][t] / f["Revenues"][t]
    pri = f["AccountsReceivableNetCurrent"][prior] / f["Revenues"][prior]
    return cur / pri

def tata(f, t):
    ni = f["NetIncomeLoss"][t]
    cfo = f["NetCashProvidedByUsedInOperatingActivities"][t]
    return (ni - cfo) / f["Assets"][t]

# Thresholds are illustrative and must be calibrated to the engagement
d = dsri(facts, 2024, 2023)
a = tata(facts, 2024)
print(f"DSRI = {d:.4f} {'FLAG' if d > D('1.2') else 'ok'}")
print(f"TATA = {a:.4f} {'FLAG' if a > D('0.05') else 'ok'}")
```

**Output**

```plaintext
DSRI = 1.6889 FLAG
TATA = 0.0900 FLAG
```

#### Script: Interpreting an Inline XBRL Numeric Tag

```python
import xml.etree.ElementTree as ET
from decimal import Decimal as D

IX = "http://www.xbrl.org/2013/inlineXBRL"
doc = f'''<div xmlns:ix="{IX}">
  <span>Net cash used in investing activities: (<ix:nonFraction
    name="us-gaap:NetCashProvidedByUsedInInvestingActivities"
    contextRef="d2024" unitRef="usd" decimals="-5" scale="6"
    sign="-">412.3</ix:nonFraction>)</span>
\</div\>'''

root = ET.fromstring(doc)
for el in root.iter(f"{{{IX}}}nonFraction"):
    shown = D(el.text.replace(",", ""))
    scaled = shown * (D(10) ** int(el.get("scale", "0")))
    value = -scaled if el.get("sign") == "-" else scaled
    print(el.get("name"), value, "decimals =", el.get("decimals"))
```

**Output**

```plaintext
us-gaap:NetCashProvidedByUsedInInvestingActivities -412300000.0 decimals = -5
```

The parentheses in the displayed text are part of the human-readable formatting. The negative value comes from the `sign="-"` attribute.

#### Working with Public Structured Data

| Source | Use | Caution |
| --- | --- | --- |
| SEC company facts and concept APIs | Time series of reported facts per company | Requests must follow SEC fair-access rules, including a descriptive User-Agent header |
| SEC frames API | Cross-sectional comparison of a concept across companies for a period | Frames show one value per company-period, and the selection rule can hide restated or duplicate values |
| SEC financial statement data sets | Bulk quarterly datasets | Understand the dataset's field definitions and filtering |
| XBRL International filings index (filings.xbrl.org) | Index of ESEF and other report packages | Coverage depends on submissions to the index |
| National officially appointed mechanisms | EU national repositories of annual financial reports | Access methods vary |

**Point-in-time discipline:** a fact's filing date and accession reference identify which filing reported it. For backtesting or timeline reconstruction, use the values available at the time and not later restated values, otherwise the analysis suffers from look-ahead bias.

#### Limits of XBRL as Forensic Evidence

- Tags reflect management's choices, so the structured layer inherits any misstatement in the financial statements.
- Quality of tagging varies, and noise (errors, scale, sign) produces false positives in screens.
- Detail tagging requirements differ by regime and by phase-in, so coverage of notes is uneven.
- Public datasets may omit amendments, discontinued items, or non-tagged disclosures.
- Regulators are understood to use structured data in risk-based screening of filings, but the specific models and thresholds are not fully public. [Inference]
- XBRL-based findings should be corroborated with source documents, confirmations, and inquiry before any conclusion.

### Common Errors

1. Confusing `scale` with `decimals` when tagging rounded figures.
2. Tagging displayed parentheses as negative stored values for concepts that are naturally positive "increase" or "payment" elements.
3. Using an instant context for a flow item, or a duration context for a balance.
4. Creating an extension element when a standard one exists.
5. Failing to anchor extension elements where anchoring is required.
6. Leaving duplicate contexts for the same entity and period.
7. Tagging per-share data with a plain currency unit instead of currency per share.
8. Errors in hidden cover-page or `dei` facts, such as outstanding shares or filer category.
9. Placing dimensions in the wrong context container for the regime (segment versus scenario).
10. Tagging a text block that captures only part of a note or includes unrelated content.
11. Relying on validation passing as evidence that the tagging is semantically correct.

**Key Points**

- XBRL tags each reported value with a concept, entity, period, unit, accuracy, and optional dimensions, making financial data machine-readable and comparable.
- A taxonomy defines the concepts and relationships, and an instance (or Inline XBRL document) reports the facts.
- Inline XBRL embeds the tags in the human-readable document and is the format required by the major current regimes.
- Period type, balance, sign, scale, and decimals are the technical attributes that most often cause tagging errors.
- Dimensions model breakdowns such as segments, and the context container (segment or scenario) depends on the regime.
- Extensions should be used only when no standard element fits, and should be anchored to the nearest standard element.
- Validation spans XBRL specification rules, regulator rules, and data quality rules, but passing validation does not prove the accounting is right.
- For forensic work, structured data supports screening (extensions, restatements, calculation breaks, ratio analysis) but findings must be corroborated with source evidence.

**Conclusion**

Digital financial reporting with XBRL turns financial statements and disclosures into structured data that can be validated, compared, and analyzed at scale. Preparers must make accurate accounting-to-taxonomy mapping decisions, and review and control processes must cover those decisions as carefully as the numbers. Examiners can use the data to screen for anomalies and unusual extension, sign, and reconciliation patterns, but the data reflects management's reporting choices and must be corroborated with underlying evidence.

**Related Topics**

- Taxonomy architecture: US GAAP Financial Reporting Taxonomy, IFRS Accounting Taxonomy, and entity extensions
- Inline XBRL transformation registry and text block tagging techniques
- Open Information Model, xBRL-JSON, and xBRL-CSV for supervisory and analytical data
- ESEF reporting manual requirements and report package structure
- Sustainability reporting taxonomies (ESRS and the IFRS Sustainability Disclosure Taxonomy)
- XBRL formula assertions and data quality rule engines
- Earnings quality models (Beneish M-score, accruals models) built on structured data
- Restatement analysis using as-originally-reported versus revised facts
- Audit procedures for ESEF compliance and tagging controls
- Natural-language and text analytics on tagged narrative disclosures