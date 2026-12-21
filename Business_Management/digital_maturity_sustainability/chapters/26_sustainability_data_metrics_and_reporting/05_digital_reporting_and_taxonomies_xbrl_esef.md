## Digital Reporting and Taxonomies (XBRL, ESEF)


### Overview

Digital reporting turns corporate disclosures from human-readable documents into **structured, machine-readable data**. In sustainability and financial reporting, this is built on three layers:

1. **XBRL (eXtensible Business Reporting Language)** is an open XML-based standard for business data. It attaches precise, standardized meaning to each reported value.
2. **Taxonomies** are dictionaries of reportable concepts (for example, "Gross Scope 1 greenhouse gas emissions"), with their data types, relationships, labels and references to the originating standard.
3. **Regulatory formats** such as the **ESEF (European Single Electronic Format)** prescribe how reports must be packaged and tagged for filing.

For digital maturity and sustainability, this matters because ESG data moves from copy-pasted PDF tables to controlled, validated, traceable datapoints. Investors, regulators and data platforms can then consume that data without re-keying it.

**Key Points**

- XBRL separates **meaning** (the taxonomy) from **values** (the report instance).
- **Inline XBRL (iXBRL)** embeds tags inside a human-readable XHTML document, so one file serves both people and machines.
- ESEF requires iXBRL for annual financial reports of EU issuers. Sustainability tagging under the ESRS (European Sustainability Reporting Standards) is being built on the same infrastructure but is not yet mandatory.
- Taxonomy quality, data lineage and internal controls matter as much as tagging software.
- Regulatory timelines are in flux, so the detail below on ESRS and ESAP reflects the position as of 6 October 2026.

### Core Concepts

#### The XBRL Building Blocks

| Component | Role |
| --- | --- |
| **Taxonomy** | A set of schema files (`.xsd`) and linkbases defining concepts and their relationships |
| **Concept (element)** | A named reportable item with a data type and a period type (`instant` or `duration`) |
| **Linkbases** | XML files that add relationships and metadata to concepts (see below) |
| **Instance document** | The report containing facts. In iXBRL, the XHTML document itself is the instance |
| **Fact** | One reported value with its concept, entity, period, unit and optional dimensions |
| **Context** | The entity identifier, the period, and optional dimensional qualifiers |
| **Unit** | The measure of a numeric fact (for example `iso4217:EUR`, or a tonnes-of-CO₂-equivalent measure) |
| **Dimensions** | Axes, domains and members that slice a concept (for example by facility, country or scope) |
| **Extension taxonomy** | Entity-specific additions for disclosures the base taxonomy does not cover |

The five standard linkbases are:

- **Presentation**: how concepts are organized and ordered.
- **Calculation**: summation relationships used for arithmetic validation.
- **Definition**: dimensional and other structural relationships (hypercubes, axes, members).
- **Label**: human-readable names in one or more languages.
- **Reference**: citations back to the originating standard paragraph.

#### Anatomy of a Fact

Every fact answers *what, who, when, in what unit, broken down how, and how precisely*:

| Question | XBRL mechanism | Inline XBRL attribute |
| --- | --- | --- |
| What is it? | Concept | `name` |
| Who reports it? | Entity identifier (the ESEF scheme uses the LEI) | `contextRef` → context |
| When? | Period (instant or duration) | `contextRef` → context |
| In what unit? | Unit | `unitRef` |
| Broken down how? | Dimensional members | `contextRef` → context |
| How precise? | Decimals | `decimals` |
| What is displayed? | Transformation, scale and sign | `format`, `scale`, `sign` |

The displayed value relates to the underlying value by:

$$v_{\text{actual}} = \pm\, v_{\text{displayed}} \times 10^{s}$$

where $s$ is the `scale` attribute and the sign is negative when `sign="-"`.

#### Common Data Types

| Type | Typical use | Example concept (illustrative) |
| --- | --- | --- |
| Decimal with unit | Quantities | Energy consumption in MWh |
| Monetary | Currency amounts | Net revenue in EUR |
| Percentage | Ratios | Share of renewable energy |
| Integer or count | Headcount | Employees at period end |
| Boolean | Yes/no disclosures | Whether a transition plan exists |
| Enumeration | Controlled lists | Type of target |
| Text block | Narrative disclosures | Description of a policy |
| Date | Specific dates | Target year |

Period type matters. Stocks such as headcount at year-end are `instant`, while flows such as annual emissions are `duration`. Mixing them up is a frequent validation failure.

### Inline XBRL in Practice

Inline XBRL 1.1 wraps values in `ix:` elements within an XHTML report. A hidden `ix:header` holds the contexts, units and the reference to the taxonomy.

**Example**

Below is a simplified iXBRL fragment. The element names and namespace date are illustrative placeholders. The unit measure QName `utr:tCO2e` is [Unverified] and should be checked against the Unit Type Registry, and the authoritative element names must come from the taxonomy release in use.

```xml
<html xmlns="http://www.w3.org/1999/xhtml"
      xmlns:ix="http://www.xbrl.org/2013/inlineXBRL"
      xmlns:ixt="http://www.xbrl.org/inlineXBRL/transformation/2020-02-12"
      xmlns:xbrli="http://www.xbrl.org/2003/instance"
      xmlns:xbrldi="http://xbrl.org/2006/xbrldi"
      xmlns:link="http://www.xbrl.org/2003/linkbase"
      xmlns:xlink="http://www.w3.org/1999/xlink"
      xmlns:utr="http://www.xbrl.org/2009/utr"
      xmlns:esrs="http://xbrl.efrag.org/taxonomy/esrs/{release-date}"
      xmlns:ext="https://example.com/xbrl/2027">
<body>
  <div style="display:none">
    <ix:header>
      <ix:references>
        <link:schemaRef xlink:type="simple" xlink:href="entity-2027-12-31.xsd"/>
      </ix:references>
      <ix:resources>
        <!-- Entity-wide, full-year context -->
        <xbrli:context id="d2027">
          <xbrli:entity>
            <!-- Placeholder LEI, not a real identifier -->
            <xbrli:identifier scheme="http://standards.iso.org/iso/17442">529900EXAMPLE0000000</xbrli:identifier>
          </xbrli:entity>
          <xbrli:period>
            <xbrli:startDate>2027-01-01</xbrli:startDate>
            <xbrli:endDate>2027-12-31</xbrli:endDate>
          </xbrli:period>
        </xbrli:context>
        <!-- Same period, sliced by a facility dimension -->
        <xbrli:context id="d2027-facA">
          <xbrli:entity>
            <xbrli:identifier scheme="http://standards.iso.org/iso/17442">529900EXAMPLE0000000</xbrli:identifier>
          </xbrli:entity>
          <xbrli:period>
            <xbrli:startDate>2027-01-01</xbrli:startDate>
            <xbrli:endDate>2027-12-31</xbrli:endDate>
          </xbrli:period>
          <xbrli:scenario>
            <xbrldi:explicitMember dimension="ext:FacilityAxis">ext:FacilityAMember</xbrldi:explicitMember>
          </xbrli:scenario>
        </xbrli:context>
        <xbrli:unit id="tCO2e"><xbrli:measure>utr:tCO2e</xbrli:measure></xbrli:unit>
      </ix:resources>
    </ix:header>
  \</div\>

  <p>Gross Scope 1 emissions (total):
    <ix:nonFraction name="esrs:GrossScope1GreenhouseGasEmissions"
                    contextRef="d2027" unitRef="tCO2e"
                    decimals="-2" format="ixt:num-dot-decimal">21,100</ix:nonFraction> tCO2e</p>

  <p>of which Facility A:
    <ix:nonFraction name="esrs:GrossScope1GreenhouseGasEmissions"
                    contextRef="d2027-facA" unitRef="tCO2e"
                    decimals="-2" format="ixt:num-dot-decimal">12,300</ix:nonFraction> tCO2e</p>

  <ix:nonNumeric name="ext:ClimateTransitionPolicyDescription"
                 contextRef="d2027" escape="true">
    <p>Our policy commits the company to ...</p>
  </ix:nonNumeric>
</body>
</html>
```

Points to note in this fragment:

- `decimals="-2"` states that the value is accurate to the nearest hundred.
- Dimensional breakdowns live in `xbrli:scenario`. ESEF rules use scenario rather than segment, but verify against the current Reporting Manual.
- `ix:nonNumeric` with `escape="true"` tags a block of narrative text, which is how text disclosures are generally tagged.
- The `ixt:` transformation registry version permitted depends on the regulator's rules and the Reporting Manual in force.

### ESEF

#### Purpose and Legal Basis

The **European Single Electronic Format** requires issuers with securities on EU regulated markets to prepare annual financial reports in **XHTML**. Consolidated IFRS financial statements must be marked up with **Inline XBRL**. The legal basis is Commission Delegated Regulation (EU) 2019/815 (the ESEF RTS, or Regulatory Technical Standards), made under the Transparency Directive. It applied to financial years beginning on or after 1 January 2020, and Member States were allowed to defer by one year.

#### How ESEF Tagging Works

- **Base taxonomy**: the ESEF taxonomy is built on the IFRS Accounting Taxonomy, published by ESMA (European Securities and Markets Authority) with ESEF-specific files.
- **Tagging levels**: primary financial statements are tagged in detail, and notes are tagged as blocks. ESMA has consulted on detailed tagging of notes.
- **Extensions**: where the base taxonomy has no suitable element, issuers create extension elements. ESEF requires these to be **anchored** to base taxonomy elements so that comparability is preserved.
- **Entity identification**: the Legal Entity Identifier (LEI) is the entity identifier in contexts.
- **Packaging**: the filing is a ZIP report package containing the XHTML report and the extension taxonomy.

Simplified report package layout (consult the current ESEF Reporting Manual for the authoritative structure):

```text
entity-2027-12-31.zip
└── entity-2027-12-31/
    ├── META-INF/
    │   ├── taxonomyPackage.xml
    │   └── catalog.xml
    ├── reports/
    │   └── entity-2027-12-31.xhtml
    ├── entity-2027-12-31.xsd          (extension schema)
    ├── entity-2027-12-31_pre.xml      (presentation linkbase)
    ├── entity-2027-12-31_cal.xml      (calculation linkbase)
    ├── entity-2027-12-31_def.xml      (definition linkbase)
    └── entity-2027-12-31_lab-en.xml   (label linkbase)
```

#### Current ESEF Taxonomy Position

- ESMA published the 2025 ESEF XBRL taxonomy files and an updated Conformance Suite on 21 April 2026, and has said it does not plan to amend the ESEF RTS or taxonomy during 2026. The update includes both IAS 1 and IFRS 18 entry points. [generationimpact](https://generationimpact.global/?p=15454)
- ESMA has also highlighted upcoming consultations on tagging rules for sustainability disclosures and detailed tagging of notes to financial statements, improvements to the Reporting Manual, AI-supported quality assurance, and testing of tagging validation rules. [xbrl](https://www.xbrl.org/news/esma-highlights-next-steps-for-esef-and-esap/)

#### The European Single Access Point (ESAP)

ESAP is the planned EU-wide repository for financial and sustainability-related corporate information. It is being implemented in phases from 2026 through 2030. Its operating principles include harmonised submission processes, mandatory use of Legal Entity Identifiers, and a requirement that collectors transmit information to ESAP within 60 minutes. Entities should treat the LEI as core master data. [xbrl](https://www.xbrl.org/news/esma-highlights-next-steps-for-esef-and-esap/)

### Sustainability Taxonomies

#### ESRS XBRL Taxonomy

The ESRS XBRL Taxonomy is the digital representation of the ESRS, the standards required under the Corporate Sustainability Reporting Directive (CSRD, Directive (EU) 2022/2464). It is developed by EFRAG (European Financial Reporting Advisory Group) for adoption through ESMA and the European Commission.

Typical structure:

- **Cross-cutting module**: general disclosures on basis of preparation, governance, strategy, and impact, risk and opportunity management.
- **Environment modules**: climate change, pollution, water and marine resources, biodiversity and ecosystems, resource use and circular economy.
- **Social modules**: own workforce, workers in the value chain, affected communities, consumers and end-users.
- **Governance module**: business conduct.
- **Mixed content**: numeric datapoints, Booleans, enumerations and text blocks. Many narrative requirements are tagged as text blocks, while quantitative ones carry units and dimensions.
- **Entity-specific disclosures**: ESRS allows additional entity-specific information, which is handled through extension taxonomies.

The paragraph references used in the 2023 ESRS Set 1 (for example the disclosure requirement on gross Scope 1, 2, 3 and total GHG emissions) may be renumbered in the revised ESRS. Verify identifiers against the current text.

#### Status as of 6 October 2026

- On 17 September 2026 EFRAG released a draft XBRL taxonomy for the revised ESRS and opened a public consultation running to 11 November 2026. It supersedes EFRAG's August 2024 taxonomy, which was never made mandatory by ESMA and the Commission. EFRAG intends to hand over the final taxonomy to ESMA and the Commission in November 2026, aiming for formal submission by the end of the year. [linklaters](https://sustainablefutures.linklaters.com/post/102o3nj/eu-csrd-efrag-consults-on-the-draft-xbrl-taxonomy-for-the-revised-esrs)
- The revised ESRS were adopted by the Commission on 3 July 2026 and published in the Official Journal on 21 September 2026. EFRAG has not yet confirmed that the draft taxonomy aligns with the Official Journal version. [linklaters](https://sustainablefutures.linklaters.com/post/102o3nj/eu-csrd-efrag-consults-on-the-draft-xbrl-taxonomy-for-the-revised-esrs)
- The draft list of datapoints for the revised ESRS was released on 28 August 2026 for a fatal-flaw review open until 23 October 2026. [linklaters](https://sustainablefutures.linklaters.com/post/102o3nj/eu-csrd-efrag-consults-on-the-draft-xbrl-taxonomy-for-the-revised-esrs)
- The slimmed-down standards cut mandatory datapoints by more than 60%. EFRAG had to realign the taxonomy with the revised text before mandatory ESEF tagging can proceed through due process at ESMA and the Commission. [xbrl](https://www.xbrl.org/news/efrag-advances-the-revised-esrs-toward-a-digital-taxonomy/)
- Under the Omnibus I Directive, the digital tagging requirement is postponed until detailed rules are adopted. The Omnibus package narrowed CSRD to companies above 1,000 employees and €450 million turnover, and the timing of a digital reporting mandate for the roughly 6,500 remaining in-scope companies had not been settled, with an ESMA consultation expected. [accountancyeurope](https://accountancyeurope.eu/wp-content/uploads/2026/01/260129-Omnibus-explained-CSRD-factsheet.pdf)[xbrl](https://www.xbrl.org/news/csrd-revisions-and-digital-reporting-update-from-the-european-commission/)
- [Inference] Given these dates, sustainability tagging is unlikely to be mandatory before the financial year 2027 reporting cycle at the earliest. Companies should plan data models around tagging-readiness now but avoid building filings on draft taxonomy files.

#### Article 8 Taxonomy

A separate XBRL taxonomy was developed for EU Taxonomy Regulation (Article 8) disclosures, covering the alignment of economic activities with environmental objectives. This is distinct from the ESRS taxonomy. The word "taxonomy" here means a regulatory classification of activities, not an XBRL dictionary.

#### IFRS Sustainability Disclosure Taxonomy (ISSB)

- The ISSB published the IFRS Sustainability Disclosure Taxonomy to align with IFRS S1 and IFRS S2. It introduces no new requirements but makes the existing standards machine-readable. [xbrl](https://xbrl.org/?p=15379)
- The ISSB has emphasised compatibility with other digital taxonomies, including the ESRS taxonomy, to support interoperability. [xbrl](https://www.xbrl.org/news/issb-launches-ifrs-sustainability-disclosure-taxonomy/)
- The ISSB has also updated the SASB Standards XBRL taxonomy to reflect IFRS S2 consequential amendments and the international applicability project. [forvismazars](https://www.forvismazars.com/th/en/insights/doing-business-in-thailand/sustainability/updates-to-the-sasb-standards-xbrl-taxonomy)
- In South Africa, the companies registry (CIPC) added modular entry points for the ISSB taxonomy so that voluntary early adopters can tag their sustainability disclosures. [xbrl](https://www.xbrl.org/news/south-africa-takes-the-lead-on-digital-sustainability-disclosures/)

#### Taxonomy Comparison

| Taxonomy | Maintainer | Scope | Regulatory anchor |
| --- | --- | --- | --- |
| IFRS Accounting Taxonomy | IFRS Foundation | Financial statements under IFRS | Basis for the ESEF taxonomy |
| ESEF Taxonomy | ESMA | IFRS-based annual financial statements | Delegated Regulation (EU) 2019/815 |
| ESRS XBRL Taxonomy | EFRAG, for ESMA and the Commission | Sustainability statements under ESRS | CSRD; adoption pending |
| IFRS Sustainability Disclosure Taxonomy | ISSB | IFRS S1 and S2 | Adopted by jurisdictions individually |
| SASB Standards Taxonomy | ISSB | Industry-based metrics | Voluntary, or referenced by IFRS S1 |

#### Layering Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 370" width="720" height="370" role="img">
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">XBRL Taxonomy Layering (svg_diagram)</text>
<rect x="60" y="40" width="600" height="52" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="360" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Inline XBRL report package</text>
<text x="360" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">XHTML report with tagged facts, contexts, units, filed with the extension taxonomy</text>
<rect x="60" y="106" width="600" height="52" rx="6" fill="#fbcfe8" stroke="#9d174d" />
<text x="360" y="128" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Entity extension taxonomy</text>
<text x="360" y="146" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Company-specific elements, anchored to base elements</text>
<rect x="60" y="172" width="600" height="52" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="360" y="194" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Regulatory taxonomies</text>
<text x="360" y="212" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ESEF Taxonomy (ESMA) and ESRS XBRL Taxonomy (EFRAG, pending adoption)</text>
<rect x="60" y="238" width="600" height="52" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="360" y="260" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Standard-setter taxonomies</text>
<text x="360" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">IFRS Accounting, IFRS Sustainability Disclosure (ISSB), SASB Standards</text>
<rect x="60" y="304" width="600" height="52" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="360" y="326" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Technical specifications</text>
<text x="360" y="344" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">XBRL 2.1, Dimensions 1.0, Inline XBRL 1.1, Taxonomy and Report Packages</text>
<text x="680" y="100" font-family="sans-serif" font-size="11" fill="#374151">imports</text>
<text x="680" y="166" font-family="sans-serif" font-size="11" fill="#374151">extends</text>
<text x="680" y="232" font-family="sans-serif" font-size="11" fill="#374151">builds on</text>
<text x="680" y="298" font-family="sans-serif" font-size="11" fill="#374151">built on</text>
</svg>

### From Data to Filing: Reporting Pipeline

A defensible digital reporting process starts well before tagging. The pipeline below shows where controls belong.

```mermaid
flowchart LR
    A[Source systems<br/>ERP, HR, energy, facility data] --> B[Data collection and<br/>consolidation]
    B --> C[Datapoint model<br/>mapped to taxonomy concepts]
    C --> D[Controls and<br/>data quality checks]
    D --> E[Narrative drafting<br/>and review]
    E --> F[iXBRL tagging<br/>and extensions]
    F --> G[Validation<br/>spec, taxonomy, regulator rules]
    G --> H[Assurance]
    H --> I[Filing and publication<br/>OAM / ESAP]
    I --> J[Consumers<br/>investors, regulators, analytics]
    G -- errors --> F
    D -- exceptions --> B
```

Key design choices:

- **Map concepts early.** Maintain a datapoint register linking each internal metric to a taxonomy concept, period type, unit, dimensions and owner. This is the most reusable artifact in the whole process.
- **Tag late, but plan early.** The tagging step is mechanical if the datapoint model is clean.
- **Keep the model reusable.** Separating internal data models from any single taxonomy release limits rework when taxonomies are revised.

#### Example Datapoint Register Entries

| Internal metric | Concept type | Period type | Unit | Typical dimensions |
| --- | --- | --- | --- | --- |
| Scope 1 emissions | Decimal | duration | tonnes CO₂e | Facility, country |
| Total energy consumption | Decimal | duration | MWh | Energy source |
| Headcount at year end | Integer | instant | none | Gender, country |
| Share of renewable energy | Percentage | duration | pure | None |
| Transition plan adopted | Boolean | instant | none | None |
| Climate policy description | Text block | duration | none | None |

### Validation

Validation runs at several layers, and each catches different errors:

| Layer | What it checks |
| --- | --- |
| XBRL 2.1 and iXBRL 1.1 specification validity | Well-formedness, structure, valid contexts and units |
| Dimensional validity | Members belong to the right domain and hypercube |
| Calculation consistency | Totals equal the sum of components within rounding |
| Taxonomy and regulator rules | ESEF Reporting Manual rules, such as anchoring and allowed attributes |
| Business rules and formulas | Data-quality assertions (for example, sign and relationship checks) |
| Human review | Does the rendered report match the tagged facts? |

#### Calculation Validation

Calculation linkbases define relationships such as:

$$\text{Total} = \sum_i w_i \, x_i, \quad w_i \in \{+1,\,-1\}$$

A fact reported with `decimals` equal to $d$ represents a value known to within half a unit of the last significant digit:

$$x \in \left[\, x_{\text{reported}} - 0.5 \times 10^{-d},\; x_{\text{reported}} + 0.5 \times 10^{-d} \,\right]$$

A simplified rounding-based check compares the computed sum, rounded to the total's decimals $d_T$, with the reported total $T$:

$$\text{round}\left(\sum_i w_i\, x_i,\; d_T\right) = T$$

Exact inference semantics differ between specification versions (XBRL 2.1 calculations versus the Calculations 1.1 specification) and between validators, so results may vary by tool and configuration. Which version a given regulator's rules require is [Unverified] and should be confirmed in the relevant Reporting Manual.

**Example**

| Item | Underlying value | `decimals` | Reported |
| --- | --- | --- | --- |
| Facility A | 12,345.6 | -2 | 12,300 |
| Facility B | 8,765.4 | -2 | 8,800 |
| Total (Scope 1) | 21,111.0 | -2 | 21,100 |

The reported components sum to 21,100, which matches the reported total, so the check passes. If the total were tagged as 21,000, the check would fail even though the underlying data is sound. This shows why the `decimals` attribute and rounding discipline must be decided once, centrally, rather than per fact.

### Tooling

#### Open-Source Validation with Arelle

Arelle is a widely used open-source XBRL platform. Behavior and command-line options vary by version, so confirm flags against the installed release.

```bash
# Validate an ESEF report package (flags are version-dependent)
python arelleCmdLine.py \
  --file entity-2027-12-31.zip \
  --plugins validate/ESEF \
  --validate \
  --logFile validation.log
```

#### Extracting Facts from an iXBRL File

The script below demonstrates how scale, sign and period resolve in practice. It is a teaching sketch, not a full iXBRL processor. It does not apply all transformation formats (for example, formats that render zero as a dash), nested facts or continuation elements.

```python
from decimal import Decimal
from lxml import etree

NS = {
    "ix": "http://www.xbrl.org/2013/inlineXBRL",
    "xbrli": "http://www.xbrl.org/2003/instance",
}
XSI_NIL = "{http://www.w3.org/2001/XMLSchema-instance}nil"


def load_contexts(root):
    """Map context id -> period string (instant or start/end)."""
    contexts = {}
    for ctx in root.iterfind(".//xbrli:context", NS):
        period = ctx.find("xbrli:period", NS)
        instant = period.findtext("xbrli:instant", namespaces=NS)
        start = period.findtext("xbrli:startDate", namespaces=NS)
        end = period.findtext("xbrli:endDate", namespaces=NS)
        contexts[ctx.get("id")] = instant or f"{start}/{end}"
    return contexts


def extract_numeric_facts(path):
    root = etree.parse(path).getroot()
    contexts = load_contexts(root)
    for el in root.iterfind(".//ix:nonFraction", NS):
        if el.get(XSI_NIL) == "true":
            continue
        text = "".join(el.itertext()).strip().replace(",", "")
        value = Decimal(text) * (Decimal(10) ** int(el.get("scale", "0")))
        if el.get("sign") == "-":
            value = -value
        yield {
            "concept": el.get("name"),
            "period": contexts.get(el.get("contextRef")),
            "unit": el.get("unitRef"),
            "decimals": el.get("decimals"),
            "value": value,
        }


if __name__ == "__main__":
    for fact in extract_numeric_facts("reports/entity-2027-12-31.xhtml"):
        print(
            f'{fact["concept"]} | {fact["period"]} | {fact["unit"]} | '
            f'{fact["value"]:f} | decimals={fact["decimals"]}'
        )
```

**Output**

Illustrative output for the iXBRL fragment shown earlier:

```text
esrs:GrossScope1GreenhouseGasEmissions | 2027-01-01/2027-12-31 | tCO2e | 21100 | decimals=-2
esrs:GrossScope1GreenhouseGasEmissions | 2027-01-01/2027-12-31 | tCO2e | 12300 | decimals=-2
```

The two facts share the same concept and period. They are distinguished only by their dimensional context, which the simplified script above does not print.

### Governance, Controls and Assurance

- **Controls**: treat tagging as part of the financial and sustainability reporting control environment, with documented owners, change control and evidence. Late manual edits to the XHTML after tagging are a common source of mismatches between the visible report and the tagged data.
- **Version control**: pin the taxonomy release, extension files and validator versions for each filing. Store them with the filed package for reproducibility.
- **Assurance**: sustainability statements under the CSRD are subject to limited assurance, and the assurance conclusion is expected to address compliance with the digital mark-up requirements as well. The detailed practice for tagging assurance is still developing, so confirm with the assurance provider and national rules. Statutory auditors in many Member States already give an ESEF conclusion on financial statements.
- **Roles**: finance, sustainability, IT and legal teams all contribute. A named owner for the datapoint register avoids gaps between them.

### Digital Maturity Model for Digital Reporting

| Level | Description | Typical characteristics |
| --- | --- | --- |
| 1. Document-centric | Reports drafted in word processors, exported to PDF | Manual copying, no datapoint inventory |
| 2. Spreadsheet-managed | Metrics collected in spreadsheets | Datapoint list exists, limited lineage |
| 3. Data-platform based | Central data model with owners and controls | Metrics mapped to taxonomy concepts, automated checks |
| 4. Tag-ready | Taxonomy mapping, tagging and validation integrated | Repeatable filing pipeline, evidence for assurance |
| 5. Continuous and analytics-driven | Structured data reused for internal steering and external analytics | API-based collection, consumption of peer and regulator data |

For sustainability, structured reporting reduces re-keying of data and makes comparability and trend analysis possible for ESG metrics. Realized efficiency gains depend on process design, so vendor claims about specific time savings should be treated as [Unverified] until measured in your own environment.

### Regulatory Milestones

```mermaid
timeline
    title Digital Reporting Milestones for Financial and Sustainability Data
    2019 : ESEF RTS adopted as Delegated Regulation 2019/815
    2022 : CSRD adopted
    2023 : ESRS Set 1 adopted by the Commission
    2024 : ISSB taxonomy published, EFRAG draft ESRS taxonomy released
    2025 : Omnibus I proposed, stop-the-clock enacted
    2026 : Revised ESRS adopted in July, published in September, draft ESRS taxonomy consultation until 11 November
    End of 2026 : EFRAG plans taxonomy handover to ESMA and the Commission
```

### Common Pitfalls

1. **Sign errors**: values displayed as positive but semantically negative need `sign="-"`.
2. **Scale and decimals mix-ups**: displaying figures in thousands without a matching `scale` produces facts off by orders of magnitude.
3. **Wrong period type**: tagging a year-end stock as a duration, or a flow as an instant.
4. **Over-extension**: creating new elements where a base concept exists undermines comparability, and anchoring rules exist to limit it.
5. **Context sprawl**: many near-duplicate contexts make validation noisy and files heavy.
6. **Boundary inconsistencies**: mixing consolidated and entity-level data within the same context.
7. **Visible-versus-tagged drift**: edits made to the rendered report without re-tagging.
8. **Building against drafts**: filing against a consultation taxonomy that later changes.
9. **Relying only on validators**: a file can pass all technical validation and still carry wrong numbers.

### Implementation Checklist

1. Establish the scope of reporting (entities, boundaries, regulations) and the applicable standards.
2. Build the datapoint register: metric, definition, owner, source, concept, unit, period type, dimensions.
3. Decide centrally on rounding, sign conventions, units and scale.
4. Design the entity extension approach, including anchoring and naming conventions.
5. Select tagging and validation tools, and test them on prior-year or pilot data.
6. Pin taxonomy and tooling versions for each reporting cycle.
7. Integrate tagging checks into the reporting calendar, with time reserved before filing deadlines.
8. Agree an evidence package for assurance providers.
9. Monitor regulatory updates from EFRAG, ESMA, the Commission and the ISSB.

**Conclusion**

XBRL and ESEF provide the technical backbone for turning corporate disclosures into reusable data. The financial-statement side is mature, with an annual taxonomy cycle and enforcement activity focused on tagging quality. The sustainability side is still being finalized: the revised ESRS, the draft ESRS taxonomy and the Omnibus-driven tagging timeline are all moving. Organizations that invest in a clean datapoint model, central rounding and unit conventions, disciplined controls and version-pinned tooling can adapt to whichever final taxonomy and timeline emerge. The technical rules above can vary by taxonomy release, Reporting Manual version and validator, so confirm details against the current official publications before filing.

**Next Steps**

- Build a datapoint register for a pilot set of ESG metrics and map it to taxonomy concepts.
- Tag a prior-year report in a test environment and validate it with an open-source tool.
- Track the outcome of the EFRAG consultation closing on 11 November 2026 and any ESMA consultation on sustainability tagging rules.

**Related Topics**

- Inline XBRL 1.1 specification and transformation registries
- XBRL Dimensions and hypercube design
- Taxonomy extension design and anchoring
- ESEF Reporting Manual and Conformance Suite
- European Single Access Point (ESAP) and Legal Entity Identifiers
- IFRS S1/S2 and the ISSB taxonomy interoperability with ESRS
- Data lineage, internal controls and assurance for sustainability data
- Open Information Model (OIM), xBRL-JSON and xBRL-CSV