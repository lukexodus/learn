## Supplier Master Data Quality and Entity Resolution


**Supplier master data** is the set of core records that describe the organizations a company buys from: names, identifiers, addresses, contacts, banking details, classifications and relationships. **Data quality** is the degree to which that data is complete, valid, unique, consistent, accurate and current enough for its intended use. **Entity resolution** (also called record linkage, deduplication, entity matching or identity resolution) is the process of deciding which records, across one or many sources, refer to the same real-world entity.

In multitier supply chain mapping, a *tier* is a step away from the buyer: Tier 1 suppliers sell directly to the buyer, Tier 2 suppliers sell to Tier 1, and so on. A mapping program collects supplier information from ERP systems, procurement and payment tools, supplier questionnaires, customs and shipping records, certifications, public registries and news. Every one of those sources names the same company differently. Without reliable resolution, the supply chain graph either **fragments** (one company appears as five nodes, hiding concentration and screening hits) or **collapses** (two different companies merge into one, creating false risk and wrong liability).

---

### Why Supplier Master Data Breaks Down in Multitier Contexts

- **Many source systems.** Mergers and acquisitions leave multiple ERP instances. Procurement, accounts payable, contract management, quality and logistics systems each keep their own supplier lists.
- **Account is not entity.** A "vendor account" is a purchasing artifact created per company code, purchasing organization or business unit. One legal entity can hold many accounts, and one account can be reused for several legal entities in error. Many ERP products model general data, company-level data, purchasing data and bank data in separate structures, so the same supplier is naturally stored several times.
- **Legal entity, site and trading name get mixed.** A plant, a trading name, a remit-to address or a factoring company can be entered as "the supplier."
- **Sub-tier data is sparse and unstructured.** Tier 2 and deeper suppliers often arrive as a free-text name and a country, from questionnaires, bills of materials, certificates or customs records.
- **Multilingual and multi-script names.** One company can appear in local script, a transliteration and an English translation.
- **Change over time.** Names, addresses, bank accounts, ownership and legal forms change, and acquired companies keep old records alive.

Consequences for the supply chain graph:

| Failure | Effect on multitier visibility |
| --- | --- |
| Duplicate nodes for one company | Understated spend concentration, missed sanctions or watchlist hits, duplicated risk assessments |
| False merge of two companies | Wrong risk attached to a supplier, wrong parent, incorrect screening outcomes |
| Site mistaken for legal entity | Wrong jurisdiction, liability and ownership analysis |
| Stale or invalid identifiers | Failed registry lookups and broken links to hierarchy data |
| Missing sub-tier resolution | Tier 2 and Tier 3 exposure remains invisible or double-counted |

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| Source record | A supplier row as stored in one source system, with its own local ID |
| Master entity (canonical entity) | The resolved real-world organization that one or more source records describe |
| Golden record | The consolidated, best-available view of a master entity |
| Crosswalk (xref) | Mapping from each source system's record ID to the master entity ID |
| Match / link | A decision that two records refer to the same entity (or a stated relationship) |
| Blocking | Restricting comparisons to candidate pairs that share some cheap key, to avoid comparing all pairs |
| Deterministic matching | Rule-based matching on exact or normalized keys |
| Probabilistic matching | Statistical scoring that weighs agreement and disagreement on multiple fields |
| Clustering | Grouping pairwise matches into entity groups |
| Survivorship | Rules that choose which source value wins in the golden record |
| Data steward | Person responsible for reviewing and correcting master data |
| Legal Entity Identifier (LEI) | A 20-character ISO 17442 code identifying a legal entity, issued under the Global Legal Entity Identifier system |
| DUNS number | A 9-digit company identifier issued by Dun & Bradstreet |

---

### Supplier Data Model for Resolution

Resolution works best when source records, master entities and decisions are separate, linked structures. Keeping source data untouched allows merges to be reversed.

```mermaid
erDiagram
    SOURCE_RECORD ||--o{ CROSSWALK : "is mapped by"
    MASTER_ENTITY ||--o{ CROSSWALK : "is represented by"
    MASTER_ENTITY ||--o{ ENTITY_IDENTIFIER : "has"
    MASTER_ENTITY ||--o{ SITE : "operates"
    MASTER_ENTITY ||--o{ ENTITY_ALIAS : "known as"
    SOURCE_RECORD ||--o{ MATCH_DECISION : "is compared in"
    MASTER_ENTITY ||--o{ ENTITY_RELATIONSHIP : "relates as subject"
    SOURCE_RECORD {
        string source_system
        string source_record_id PK
        string raw_name
        string raw_address
        string country
        string tax_id
        timestamp extracted_at
    }
    CROSSWALK {
        string source_system
        string source_record_id
        string master_id FK
        date valid_from
        date valid_to
        string method
        decimal confidence
    }
    MASTER_ENTITY {
        string master_id PK
        string legal_name
        string legal_form
        string jurisdiction
        string status
        string lineage_note
    }
    ENTITY_IDENTIFIER {
        string master_id FK
        string scheme
        string value
        boolean validated
        date last_verified
    }
    ENTITY_ALIAS {
        string master_id FK
        string alias
        string alias_type
    }
    SITE {
        string site_id PK
        string master_id FK
        string address
        decimal latitude
        decimal longitude
    }
    MATCH_DECISION {
        string left_record_id
        string right_record_id
        string outcome
        decimal score
        string decided_by
        timestamp decided_at
    }
    ENTITY_RELATIONSHIP {
        string subject_master_id FK
        string object_master_id FK
        string relationship_type
        decimal confidence
    }
```

#### Attributes and Their Matching Value

| Attribute | Discriminating power | Volatility | Common pitfalls |
| --- | --- | --- | --- |
| Registration number plus jurisdiction | Very high | Low | Formats differ by country, issuing authority must be included, and the same number can repeat across registries |
| Tax or VAT ID | Very high | Low to medium | Group VAT numbers, format variations, sole proprietors, and numbers shared by branches |
| LEI | Very high where present | Low | Many suppliers have none. Code may be lapsed. Check status |
| DUNS number | High | Low | Different DUNS for branches and headquarters. Vendor-specific linkage logic |
| Legal name | Medium | Medium | Translations, abbreviations, legal-form variants, typos, truncation |
| Trade name / DBA | Low to medium | Medium | Common words, shared brands across entities |
| Postal address | Medium | Medium | Formatting variants, shared industrial parks, registered-agent addresses |
| Postal code | Medium | Low | Shared by many entities, requires country-specific format handling |
| Phone | Medium | Medium | Switchboards, shared offices, formatting |
| Email domain | Medium | Low | Free-mail domains and shared groups carry little signal |
| Website domain | Medium to high | Low | Parked or redirected domains, group-wide sites |
| Bank account (IBAN) | High | Medium | Factoring and payment agents, shared accounts, sensitive data |
| Contact names | Low | High | Personal data, turnover |

---

### Data Quality Dimensions and Metrics

| Dimension | Definition | Supplier example | Example metric |
| --- | --- | --- | --- |
| Completeness | Required fields are populated | Country, registration number and address present | $\frac{\text{required fields populated}}{\text{required fields}}$ |
| Validity | Values conform to format or checksum rules | IBAN, LEI and GLN pass checksum, country is a valid ISO 3166 code | $\frac{\text{records passing rules}}{N}$ |
| Uniqueness | One record per real-world entity | No duplicate accounts for one legal entity | Duplication rate $D=1-\frac{E}{N}$, where $E$ is distinct entities and $N$ is records |
| Consistency | Values agree within a record and across systems | Country matches the tax ID prefix and currency | Share of records with no cross-field or cross-system conflicts |
| Accuracy | Values match an authoritative source | Legal name matches the registry | Sampled agreement rate against a registry |
| Timeliness | Data is recent enough | Verified within the last 12 months | Share verified within a target interval |
| Referential integrity | Links point to existing records | No bank accounts or sites without a supplier | Orphan record count |
| Resolution rate | Source records or spend linked to a verified master entity | Spend resolved to a legal entity with an identifier | $\frac{\sum_i s_i q_i}{\sum_i s_i}$ |

In the last metric, $s_i$ is the spend of supplier $i$ and $q_i$ is 1 if it is resolved and verified, otherwise 0. Weighting by spend focuses effort where exposure is largest. The ISO 8000 family of standards addresses data quality and master data exchange, and general data management frameworks use similar dimension sets. Which dimensions matter most depends on the use: sanctions screening depends on accuracy and completeness of names and identifiers, while spend analytics depends on uniqueness.

#### Validation Rules With Checksums

Many identifiers have built-in check digits that catch typing errors cheaply.

```python
def _to_digits(s: str) -> str:
    return "".join(str(int(ch, 36)) for ch in s)   # A=10 ... Z=35, digits unchanged

def iban_valid(iban: str) -> bool:
    s = iban.replace(" ", "").upper()
    if not (15 <= len(s) <= 34) or not s.isalnum():
        return False
    return int(_to_digits(s[4:] + s[:4])) % 97 == 1      # ISO 13616 mod-97

def lei_valid(lei: str) -> bool:
    s = lei.strip().upper()
    if len(s) != 20 or not s.isalnum():
        return False
    return int(_to_digits(s)) % 97 == 1                  # ISO 7064 MOD 97-10

def gln_valid(gln: str) -> bool:
    if len(gln) != 13 or not gln.isdigit():
        return False
    body, check = gln[:-1], int(gln[-1])
    total = sum(int(d) * (3 if i % 2 == 0 else 1)        # GS1 weights 3,1,3,1...
                for i, d in enumerate(reversed(body)))
    return (10 - total % 10) % 10 == check

print(iban_valid("DE89 3704 0044 0532 0130 00"))   # documented sample IBAN
print(iban_valid("DE89370400440532013001"))        # last digit altered
print(lei_valid("5493001ABCDEFGH12357"))           # synthetic, syntactically valid
print(lei_valid("5493001ABCDEFGH12358"))           # check digit corrupted
print(gln_valid("4006381333931"))                  # GS1 sample number
```

**Output**



```
True
False
True
False
True
```

A passing checksum proves only that the code is well formed. It does not prove the code is registered, active or belongs to the named supplier. Registry lookups (for example the EU VAT validation service for EU VAT numbers, or the LEI database for LEI status) are needed for existence and ownership of the code.

---

### Standardization and Normalization

Matching quality depends heavily on cleaning before comparison. Splink's documentation advises that input data should be standardised, with consistent column names and formatting such as lowercasing and punctuation cleanup. Keep the original raw values alongside the normalized values so that decisions stay auditable. [pypi](https://pypi.org/project/splink/4.0.0.dev5)

Typical normalization steps for supplier names:

1. Unicode normalization and diacritic folding for a *matching key* only. Preserve the original text and original script.
2. Case folding.
3. Removing punctuation inside abbreviations (`G.M.B.H.` becomes `gmbh`) and replacing other punctuation with spaces.
4. Extracting parenthetical qualifiers such as city names into a separate field.
5. Splitting the **legal form** (GmbH, Ltd, Sdn Bhd) from the core name. ISO 20275 provides standardized legal form codes.
6. Expanding common abbreviations (`intl`, `mfg`).
7. Transliteration of non-Latin names for comparison, while keeping the native-script name as the authoritative value.
8. Address parsing and standardization per country, with postal code formats and geocoding where possible. Open-source address parsers trained on open map data exist for this purpose.

```python
import re
import unicodedata

LEGAL_FORMS = {
    ("co", "ltd"): "CO LTD", ("sdn", "bhd"): "SDN BHD",
    ("gmbh",): "GMBH", ("ag",): "AG", ("ltd",): "LTD", ("limited",): "LTD",
    ("llc",): "LLC", ("inc",): "INC", ("corp",): "CORP", ("plc",): "PLC",
    ("bv",): "BV", ("nv",): "NV",
}
ABBREVIATIONS = {"intl": "international", "mfg": "manufacturing",
                 "svcs": "services", "grp": "group"}

def strip_diacritics(text: str) -> str:
    decomposed = unicodedata.normalize("NFKD", text)
    return "".join(ch for ch in decomposed if not unicodedata.combining(ch))

def normalize_supplier_name(raw: str):
    """Return (core_name, legal_form, qualifier). Keep `raw` untouched elsewhere."""
    text = strip_diacritics(raw).casefold()
    qualifier = " ".join(re.findall(r"\(([^)]*)\)", text)).strip() or None
    text = re.sub(r"\([^)]*\)", " ", text)       # drop parenthetical qualifiers
    text = text.replace("&", " and ")
    text = text.replace(".", "")                  # G.M.B.H. -> gmbh, Ltd. -> ltd
    text = re.sub(r"[^\w\s]", " ", text)          # remaining punctuation -> space
    tokens = text.split()

    legal_form = None
    for form_tokens, label in LEGAL_FORMS.items():  # multi-token forms listed first
        n = len(form_tokens)
        if len(tokens) > n and tuple(tokens[-n:]) == form_tokens:
            legal_form = label
            tokens = tokens[:-n]
            break

    tokens = [ABBREVIATIONS.get(t, t) for t in tokens]
    return " ".join(tokens), legal_form, qualifier

for s in ["Alder Komponenten GmbH", "ALDER KOMPONENTEN G.M.B.H.",
          "Alder Components GmbH (Munich)", "Müller & Söhne Mfg. Intl. Ltd.",
          "Precision Foundry Sdn. Bhd."]:
    print(f"{s!r:40} -> {normalize_supplier_name(s)}")
```

**Output**



```
'Alder Komponenten GmbH'                 -> ('alder komponenten', 'GMBH', None)
'ALDER KOMPONENTEN G.M.B.H.'             -> ('alder komponenten', 'GMBH', None)
'Alder Components GmbH (Munich)'         -> ('alder components', 'GMBH', 'munich')
'Müller & Söhne Mfg. Intl. Ltd.'         -> ('muller and sohne manufacturing international', 'LTD', None)
'Precision Foundry Sdn. Bhd.'            -> ('precision foundry', 'SDN BHD')
```

Note: the final line of the actual program output is a 3-tuple, `('precision foundry', 'SDN BHD', None)`; it is shortened above for layout only.

Cautions (behavior is jurisdiction-dependent):

- Legal-form suffix lists are not universal. `SA` and `AG` have different meanings in different countries, so use the jurisdiction as context and avoid stripping a token that is part of a distinctive name.
- Stripping legal forms improves name matching but must not be used to merge entities. `Alder Komponenten GmbH` and `Alder Komponenten AG` are different legal entities.
- Translation is not normalization. `Komponenten` and `Components` will not match on string similarity, which is why identifiers and addresses are essential.

---

### Entity Resolution Pipeline

```mermaid
flowchart TD
    A["Ingest source records with lineage"] --> B["Standardize names, addresses and identifiers"]
    B --> C["Validate identifiers: checksum and registry lookup"]
    C --> D["Deterministic match on strong identifiers"]
    D --> E["Blocking: generate candidate pairs"]
    E --> F["Compare fields: similarity features"]
    F --> G["Score pairs: probabilistic or ML model"]
    G --> H{"Score band"}
    H -- "Above upper threshold" --> I["Auto-match"]
    H -- "Between thresholds" --> J["Steward review queue"]
    H -- "Below lower threshold" --> K["Non-match"]
    J --> L["Decision stored as constraint"]
    I --> M["Cluster with constraints"]
    L --> M
    M --> N["Survivorship: build golden record"]
    N --> O["Publish master IDs and crosswalk"]
    O --> P["Monitor quality and retrain"]
    P --> B
```

#### Deterministic Matching

Exact rules on strong identifiers give fast, explainable matches:

- Same LEI.
- Same registration number *and* same jurisdiction.
- Same validated VAT or tax ID.
- Same DUNS number (subject to how branches and headquarters are coded).

Rules are cascaded from strongest to weakest, and each match records which rule fired. Deterministic matching has high precision but low recall on records with missing or inconsistent identifiers, which is the usual situation for sub-tier data.

#### Blocking

Comparing every pair of $n$ records requires $\binom{n}{2}=\frac{n(n-1)}{2}$ comparisons. For 1,000,000 records that is about $5.0\times10^{11}$ pairs, which is impractical. Blocking restricts comparison to pairs that share at least one key.

Common blocking keys for supplier data:

- Country combined with the first characters of the normalized name.
- Country combined with postal code.
- Phonetic codes of the first name token (Soundex or Double Metaphone), noting that phonetic codes are English-centric.
- Identifier equality (VAT, registration number).
- Token or n-gram signatures, including MinHash-based locality-sensitive hashing.
- Approximate nearest neighbor search on text embeddings.

Use several blocking passes so that a pair missed by one rule is caught by another. Two metrics describe blocking quality, where $C$ is the candidate pair set:

$$RR=1-\frac{|C|}{\binom{n}{2}},\qquad PC=\frac{|\text{true matches in }C|}{|\text{true matches}|}$$

$RR$ (reduction ratio) measures how many comparisons are avoided and $PC$ (pairs completeness) measures how many true matches survive blocking. Blocking can only lower recall, never raise it, so measure $PC$ on a labeled sample.

#### String Similarity Measures

| Measure | Idea | Good for | Weakness |
| --- | --- | --- | --- |
| Normalized Levenshtein | Edit distance: $1-\frac{d_{lev}}{\max(\lvert a\rvert,\lvert b\rvert)}$ | Typos, short strings | Penalizes word reorder and appended words |
| Jaro-Winkler | Matching characters and transpositions, boosted for shared prefix | Short names, typos | Over-scores names with long shared prefixes |
| Token Jaccard | $\frac{\lvert A\cap B\rvert}{\lvert A\cup B\rvert}$ on word sets | Word reordering | Ignores spelling variants within tokens |
| TF-IDF cosine | Weights rare tokens higher | Common words like "international" | Needs corpus statistics |
| Monge-Elkan / soft TF-IDF | Token-level fuzzy matching | Organization names with abbreviations | Higher compute cost |
| Character n-grams (trigrams) | Overlap of character substrings | Spelling variants and blocking | Noisy on short strings |
| Phonetic codes | Sound-alike encoding | Transliterated names | Language-specific |

For Jaro similarity $sim_j$, the Winkler adjustment adds a prefix bonus:

$$sim_{jw}=sim_j+\ell\,p\,(1-sim_j)$$

where $\ell$ is the common prefix length (capped at 4) and $p$ is a scaling factor, commonly 0.1.

Example scores on normalized names (computed with straightforward implementations of each measure):

| Name A | Name B | Normalized Levenshtein | Jaro-Winkler | Token Jaccard |
| --- | --- | --- | --- | --- |
| alder komponenten | alder komponenten vertriebs | 0.63 | 0.93 | 0.67 |
| alder komponenten | alder components | 0.82 | 0.94 | 0.33 |
| international business machines | business machines international | 0.16 | 0.77 | 1.00 |
| acme tooling | acme tooling | 1.00 | 1.00 | 1.00 |

The first row shows why name similarity alone is dangerous: a sales subsidiary scores 0.93 on Jaro-Winkler against its manufacturing sibling even though they are different legal entities. The third row shows that character-based and token-based measures disagree on reordered names.

#### Probabilistic Matching (Fellegi-Sunter)

The Fellegi-Sunter model is the classic statistical framework for record linkage. For each compared field $k$, a comparison produces an agreement level $\gamma_k$ (for example exact match, high similarity, low similarity, different, or missing). Define:

- $m_k=P(\gamma_k\mid\text{match})$: probability of this agreement level among true matches.
- $u_k=P(\gamma_k\mid\text{non-match})$: probability of this agreement level among non-matches.
- $\lambda$: prior probability that a random pair is a match.

The partial match weight for a field is a log likelihood ratio:

$$w_k=\log_2\frac{m_k}{u_k}$$

Assuming the fields are conditionally independent given match status, the posterior log odds are the prior log odds plus the sum of the partial weights:

$$\log_2\frac{P(M\mid\gamma)}{1-P(M\mid\gamma)}=\log_2\frac{\lambda}{1-\lambda}+\sum_{k}w_k$$

Pairs above an upper threshold are matches, pairs below a lower threshold are non-matches, and pairs in between go to clerical review.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" aria-labelledby="t2">
<title id="t2">Match Weight Decision Bands (svg_diagram)</title>
<rect width="760" height="250" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Match Weight Decision Bands (svg_diagram)</text>
<rect x="40" y="60" width="220" height="70" fill="#f8d7da" stroke="#333333" />
<rect x="260" y="60" width="240" height="70" fill="#fff3cd" stroke="#333333" />
<rect x="500" y="60" width="220" height="70" fill="#d4edda" stroke="#333333" />
<g font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<text x="150" y="92" font-weight="bold">Non-match</text>
<text x="150" y="112" font-size="11">Keep separate</text>
<text x="380" y="92" font-weight="bold">Clerical review</text>
<text x="380" y="112" font-size="11">Steward queue or soft link</text>
<text x="610" y="92" font-weight="bold">Match</text>
<text x="610" y="112" font-size="11">Auto-merge or auto-link</text>
</g>
<line x1="40" y1="150" x2="730" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#axarr)" />
<g stroke="#333333" stroke-width="2">
<line x1="260" y1="130" x2="260" y2="162" />
<line x1="500" y1="130" x2="500" y2="162" />
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="260" y="180">Lower threshold</text>
<text x="500" y="180">Upper threshold</text>
<text x="385" y="220">Total match weight (log2 odds), increasing to the right</text>
</g>
</svg>

**Example**

The numbers below are illustrative values chosen to show the arithmetic, not measured from real data.

| Evidence | $m$ | $u$ | Weight $w=\log_2(m/u)$ |
| --- | --- | --- | --- |
| Prior (1 in 100,000 pairs match) | n/a | n/a | $-16.61$ |
| Names highly similar | 0.90 | 0.01 | $+6.49$ |
| Same country | 0.98 | 0.20 | $+2.29$ |
| Same postal code | 0.80 | 0.002 | $+8.64$ |
| Same VAT ID | 0.70 | 0.00001 | $+16.10$ |

| Combination | Total log2 odds | Match probability |
| --- | --- | --- |
| Names only | $-10.12$ | about 0.0009 |
| Names, country, postal code | $+0.82$ | about 0.64 |
| Names, country, postal code, VAT ID | $+16.91$ | about 0.99999 |

Lessons from the arithmetic:

- **The prior matters.** In a large file, a pair that looks similar on names still starts from very low odds. Name similarity alone is rarely enough.
- **Rare agreement is strong evidence.** A VAT ID match is worth far more than a country match because $u$ is tiny.
- **Missing is not disagreement.** A missing identifier should have its own agreement level with a weight near zero, not be treated as a mismatch.
- **Term frequency adjustments** make agreement on a rare value (a distinctive name token or postal code) count for more than agreement on a common one.
- **Conditional independence is an approximation.** Address, city and postal code are correlated, so naive summation can overstate confidence. Choose comparisons that are not highly correlated, or model correlated fields jointly.

Parameters $m$ and $u$ can be estimated without labeled data using the Expectation-Maximization (EM) algorithm, and can be refined with labeled pairs.

#### Machine Learning, Embeddings and LLM-Assisted Matching

- **Supervised pairwise classifiers** (logistic regression, gradient-boosted trees) use similarity scores and agreement flags as features. They need labeled pairs, which active learning can reduce by asking a steward to label only the most informative pairs. Open-source tools such as dedupe and Zingg are built around this approach.
- **Embedding retrieval** converts names and addresses into vectors and uses approximate nearest neighbor search to generate candidates that character-level blocking misses, such as translations and abbreviations.
- **Deep matching models** classify record pairs directly from text and can capture patterns like abbreviation and reordering, at the cost of training data, compute and reduced explainability.
- **Large language models** can adjudicate borderline pairs by reading structured evidence (names, addresses, identifiers, source context) and returning a decision with a rationale. [Inference] This is most defensible as reviewer assistance on a small uncertain band, with the evidence, model version and output logged. Outputs can vary between runs and can sound confident while wrong, so avoid using them as the sole basis for an automatic merge.

#### Managed Services

AWS Entity Resolution is one managed option. It offers rule-based, machine-learning-powered and data-service-provider matching workflows, and it only works with structured data. It generates a match ID for processed records, and records sharing a match ID are related. Confidence is shown through a rule number for rule-based matching and a confidence score for ML-based matching. Its matching model reviews input fields such as name, email, phone number, date of birth and address, and it can process new data incrementally and integrates with AWS Clean Rooms so parties can resolve entities without sharing raw data. [aws.amazon.com +4](https://aws.amazon.com/pt/entity-resolution/faqs/)

[Inference] Because those documented fields are person-oriented, test any managed service on a labeled sample of legal-entity names, addresses and identifiers before adopting it for supplier data, and confirm supported regions and field types in current documentation.

#### Clustering Pairwise Matches

Pairwise decisions must be combined into entity groups. Simple transitive closure (connected components) is risky because **chaining** can join distinct entities: A matches B and B matches C, even though A and C differ.

The damage of one wrong link grows quickly. A cluster of size $s$ contains $\binom{s}{2}$ record pairs. One false link between clusters of sizes $a$ and $b$ creates $ab$ false pairs. Mitigations:

- Set a higher threshold for the clustering step than for pair scoring.
- Use clustering algorithms that need stronger internal agreement (for example, correlation clustering or hierarchical clustering with a cut threshold).
- Cap cluster size and send oversized clusters to review.
- Apply **cannot-link constraints**, for example: two records with different non-null registration numbers in the same jurisdiction are different entities unless a steward overrides, and any pair a steward previously rejected stays separate.
- Apply **must-link constraints** for confirmed matches so they survive reprocessing.

#### Match Outcome Taxonomy

Resolution is not only "same or different." Related entities must be linked without being merged.

| Outcome | Meaning | Action in the supply chain graph |
| --- | --- | --- |
| SAME_ENTITY | Same legal entity | Merge into one master entity |
| ALIAS | Trade name, former name or translation of the same entity | Add as alias on the master entity |
| BRANCH_OF | Branch or establishment of one legal entity | Attach as site or branch, no separate legal entity |
| SAME_SITE | Same physical location, possibly different legal entities | Link to one site node, keep entities separate |
| RELATED_ENTITY | Parent, subsidiary or affiliate | Create an ownership or affiliation edge, never a merge |
| DIFFERENT | Distinct entities | Keep separate, store negative decision |
| UNDECIDED | Insufficient evidence | Queue for review or enrichment |

Ownership relationships come from hierarchy data (LEI relationship records, commercial family trees, registries) and are modeled as edges between master entities. Merging a parent with its subsidiary would destroy the ownership structure that multitier risk analysis depends on.

---

### Evaluating Resolution Quality

#### Pairwise Metrics

Compare predicted match pairs to labeled true pairs:

$$P=\frac{TP}{TP+FP},\qquad R=\frac{TP}{TP+FN},\qquad F_1=\frac{2PR}{P+R}$$

Pairwise metrics can be inflated or distorted by large clusters because pair counts grow quadratically.

#### Cluster Metrics

B-cubed metrics evaluate each record against its predicted cluster $C(i)$ and its true cluster $L(i)$:

$$P_i=\frac{|C(i)\cap L(i)|}{|C(i)|},\qquad R_i=\frac{|C(i)\cap L(i)|}{|L(i)|}$$

The final scores average $P_i$ and $R_i$ over all records. The adjusted Rand index and variation of information are also used for cluster agreement.

#### Choosing the Threshold by Cost

A false merge and a false split have different business costs. If $C_{FP}$ is the cost of a false merge and $C_{FN}$ is the cost of a missed match, the expected-cost-minimizing rule is to declare a match when the match probability $p$ exceeds:

$$p^{*}=\frac{C_{FP}}{C_{FP}+C_{FN}}$$

If a false merge is nine times as costly as a missed match, $p^{*}=0.9$. Sanctions screening may tolerate more false merges (to avoid missing a listed entity), while payment consolidation or legal contracting may need a higher bar. Different use cases can legitimately use different thresholds on the same scores.

#### Building Evaluation Data

- Sample pairs by score band, not only the top-scoring pairs, so errors near the threshold are visible.
- Stratify by source system, country, script and spend band, since performance differs across them.
- Use pairs linked by validated identifiers (same LEI, same registration number) as an approximate truth set, but remember they are biased toward well-documented suppliers.
- Estimate recall from labeled pairs that include matches outside the blocks.
- Keep a fixed regression set of hard pairs and rerun it after every model or rule change.
- Version model artefacts with run metadata. Splink's guidance suggests retraining only when justified, such as annually or on material data changes, and keeping versioned model files with inputs, configuration and code version. [algolia](https://docsearch.algolia.com/mcp/docs/repo/moj-analytical-services/splink)

---

### Golden Records, Survivorship and Crosswalks

#### Survivorship Rules

For each attribute, define which value wins. Rules are usually attribute-specific, not record-level.

| Attribute | Preferred source | Tie-break |
| --- | --- | --- |
| Legal name | Registry or verified identifier record | Most recent verified |
| Legal form and jurisdiction | Registry | Most complete |
| Registration number, tax ID | Validated against registry | Most frequently reported |
| Registered address | Registry | Most recent |
| Remit-to / bank account | Accounts payable system after verification | Most recently verified, with change controls |
| Operating site addresses | Procurement and logistics systems | Union of valid sites, not a single winner |
| Contacts | Most recently confirmed | Most recent update |
| Classification codes | Procurement taxonomy owner | Most specific |

```python
import pandas as pd

SOURCE_RANK = {"registry": 1, "erp_de": 2, "p2p": 3, "questionnaire": 4, "customs": 5}

def survive(records: pd.DataFrame, field: str):
    """Pick the winning value for one attribute within one cluster."""
    candidates = records.dropna(subset=[field]).copy()
    if candidates.empty:
        return None
    candidates["rank"] = candidates["source_system"].map(SOURCE_RANK).fillna(99)
    candidates = candidates.sort_values(["rank", "last_verified"],
                                        ascending=[True, False])
    return candidates.iloc[0][field]
```

#### Persistent Identity and Reversibility

- **Never reuse master IDs.** A merge retires one ID with a redirect to the survivor, and a split creates new IDs with lineage back to the original.
- **Keep the crosswalk effective-dated** so that reports can be reproduced "as of" a date.
- **Allow unmerge.** Source records are retained unchanged, so a wrong merge can be reversed by editing the crosswalk.
- **Store every decision** (automatic or manual) with method, score, user and time.

---

### Resolving Sub-Tier and External Data

Sub-tier data differs from internal master data in ways that change the approach.

- **Dedupe versus link.** Within an internal file, the task is deduplication. For external names (from questionnaires, bills of materials, customs data), the task is usually **reconciliation to a reference**: link each incoming record to a master entity or to an authoritative registry record. Many tools distinguish deduplication only, linking between sources only, and both together.
- **Thin evidence.** Often only a name and country are available. Splink's documentation notes it is not designed for linking a single column that is just a bag of words, such as a table with only a company name, and that it performs best with several columns that are not highly correlated. The same logic applies to any probabilistic method: collect more attributes (address, identifiers, website, product category, port) before trusting a link. [github](https://github.com/hrmnjt/splink)[pypi](https://pypi.org/project/splink/4.0.0.dev7)
- **Truncation and field limits.** Shipping and customs data often carries names truncated by field-length limits and inconsistent abbreviations.
- **Multilingual and multi-script names.** One company may appear as a native-script legal name, a transliteration and an English translation. Treat the registered local-script name as the authority, store transliterations as aliases, and be cautious with English-oriented phonetic algorithms. Cross-lingual embeddings can help candidate generation [Inference].
- **Site-level matching.** Address similarity can be combined with geographic distance between geocoded points. Industrial parks and shared addresses mean address agreement alone does not imply the same entity.

#### Soft Links for Uncertain Matches

When evidence is incomplete, do not force a merge. Store an explicit **possible-same-as** edge with a probability and keep the records separate. Downstream analysis can then either apply a threshold or compute expected values. For example, if a candidate link has probability $p_i$ of connecting a supplier to a risk factor with exposure $r_i$:

$$E[\text{exposure}]=\sum_i p_i\,r_i$$

This keeps uncertainty visible instead of hiding it inside a hard merge.

---

### Worked Example

Five fictional records for one supply chain relationship need resolving.

| ID | Source | Raw name | Normalized core / legal form | Country | Postcode | VAT ID |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | ERP (DE) | Alder Komponenten GmbH | alder komponenten / GMBH | DE | 80331 | DE123456789 |
| 2 | ERP (US) | ALDER KOMPONENTEN G.M.B.H. | alder komponenten / GMBH | DE | 80331 | missing |
| 3 | Procure-to-pay | Alder Components GmbH (Munich) | alder components / GMBH | DE | 80331 | DE123456789 |
| 4 | Questionnaire | Alder Komponenten Vertriebs GmbH | alder komponenten vertriebs / GMBH | DE | 80335 | DE987654321 |
| 5 | Customs | ALDER KOMPONENTEN | alder komponenten / none | missing | missing | missing |

Reasoning:

- **Records 1 and 2** match on name, legal form, country and postcode. The missing VAT ID is neutral, not a conflict.
- **Record 3** has a different spelling (translated word), but a matching VAT ID and postcode dominate the weak name evidence, so it joins the cluster.
- **Record 4** has a high name similarity (Jaro-Winkler about 0.93) but a different, present VAT ID and a different postcode. Conflicting strong identifiers keep it as a separate legal entity. The shared name stem and nearby address justify a possible-related link, pending ownership evidence from hierarchy data.
- **Record 5** matches on name only. With name-only evidence the probability stays very low in the earlier arithmetic (about 0.0009), so it remains unresolved and is queued for enrichment, such as shipper address or product category.

**Output**

Illustrative result (example figures for explanation, not produced by running code):



```
Master M-100231: records 1, 2, 3   Alder Komponenten GmbH (DE, VAT DE123456789)
Master M-100232: record 4          Alder Komponenten Vertriebs GmbH (DE, VAT DE987654321)
Relationship:    M-100232 POSSIBLE_RELATED_TO M-100231 (shared name stem, nearby address; ownership unverified)
Unresolved:      record 5 (customs alias, name-only evidence) -> enrichment queue
```

---

### Implementation With Splink

Splink is an open-source Python library. It is based on the Fellegi-Sunter model for probabilistic record linkage and deduplication, can run on DuckDB for local work or on backends such as AWS Athena or Spark for 100 million records or more, and supports unsupervised learning, so no training data is required for model training. Models trained in Splink 3 are compatible with Splink 4. Install with `pip install splink`. The API below follows the Splink 4 quickstart style, and names can change between versions, so confirm against the documentation for the installed release. [Splink Documentation +3](https://docsearch.algolia.com/mcp/docs/repo/moj-analytical-services/splink)

```python
import pandas as pd
import splink.comparison_library as cl
from splink import DuckDBAPI, Linker, SettingsCreator, block_on

# Columns after normalization: unique_id, source_system, name_core, name_prefix,
# legal_form, country, postcode, city, vat_id, email_domain, registration_no, last_verified
df = pd.read_parquet("supplier_records_normalized.parquet")

settings = SettingsCreator(
    link_type="dedupe_only",
    comparisons=[
        cl.JaroWinklerAtThresholds("name_core", [0.95, 0.88]),
        cl.ExactMatch("legal_form"),
        cl.ExactMatch("country"),
        cl.ExactMatch("postcode").configure(term_frequency_adjustments=True),
        cl.ExactMatch("city"),
        cl.ExactMatch("vat_id"),
        cl.ExactMatch("email_domain").configure(term_frequency_adjustments=True),
    ],
    blocking_rules_to_generate_predictions=[
        block_on("country", "postcode"),
        block_on("vat_id"),
        block_on("country", "name_prefix"),   # name_prefix = first 4 chars of name_core
    ],
    retain_intermediate_calculation_columns=True,
)

db_api = DuckDBAPI()
linker = Linker(df, settings, db_api)

# 1) Prior: how common are true matches? Use a high-precision deterministic rule.
linker.training.estimate_probability_two_random_records_match(
    [block_on("vat_id")], recall=0.7
)
# 2) u-probabilities from random pairs (most random pairs are non-matches).
linker.training.estimate_u_using_random_sampling(max_pairs=1e6)
# 3) m-probabilities by EM, using different blocking rules per session.
linker.training.estimate_parameters_using_expectation_maximisation(
    block_on("country", "postcode")
)
linker.training.estimate_parameters_using_expectation_maximisation(
    block_on("country", "name_prefix")
)

pairs = linker.inference.predict(threshold_match_probability=0.5)
clusters = linker.clustering.cluster_pairwise_predictions_at_threshold(pairs, 0.95)
df_clusters = clusters.as_pandas_dataframe()

# Post-processing: cannot-link check on registration numbers
records = df.merge(df_clusters[["unique_id", "cluster_id"]], on="unique_id")
conflicts = (
    records.dropna(subset=["registration_no"])
    .groupby(["cluster_id", "country"])["registration_no"]
    .nunique()
    .reset_index(name="distinct_reg_nos")
)
review_queue = conflicts[conflicts["distinct_reg_nos"] > 1]
```

Notes (behavior may vary by version and data):

- A field used in a blocking rule is constant within the blocked pairs, so its $m$ values cannot be learned in that EM session. Run several sessions with different blocking rules so that each comparison is estimated at least once.
- The match probability threshold for predictions (0.5 above) is only for candidate output. The cluster threshold (0.95) controls how confident a link must be to join a cluster. Tune both against labeled data and the cost-based threshold described earlier.
- Splink handles scoring and clustering. Standardization, identifier validation, survivorship, crosswalk management and steward workflows are separate components that must be built or provided by an MDM platform.
- Run the pipeline incrementally by comparing new records against existing master entities, with periodic full re-clustering to catch drift.

---

### Governance and Operating Model

#### Prevent Duplicates at the Source

- **Match-on-create service.** When a user requests a new supplier, a search-and-match API returns candidate existing entities with scores and evidence. High-confidence duplicates block creation. Uncertain cases proceed with a flag.
- **Validation at entry.** Checksum validation, registry lookups, sanctions screening and mandatory fields (country, legal form, identifier, or a documented reason for absence).
- **Controlled change.** Name, bank account and address changes follow approval workflows, with call-back verification for bank changes.

#### Roles and Workflow

| Role | Responsibility |
| --- | --- |
| Data owner (procurement or supply chain leadership) | Accountable for supplier data quality targets and policy |
| Data steward | Reviews uncertain matches, resolves conflicts, maintains rules |
| Compliance / risk | Defines screening and ownership data requirements |
| IT / data engineering | Pipelines, match services, model operations, monitoring |
| Suppliers | Provide and attest to identity and ownership information |

Prioritize the steward queue by exposure and uncertainty. A heuristic, [Inference], is to rank pairs by spend, risk rating and closeness of the match probability to 0.5, since those are the cases where a human decision changes outcomes most.

#### MDM Architecture Styles

| Style | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Registry | Hub holds IDs and crosswalk, data stays in source systems | Fast to deploy, minimal disruption | Weaker control over source data quality |
| Consolidation | Hub builds golden records for analytics, read-mostly | Good for reporting and mapping | Sources are not corrected automatically |
| Coexistence | Golden records are synchronized back to sources | Improves quality in operational systems | Complex synchronization and conflict handling |
| Centralized (transactional) | Hub is the system of record, sources consume it | Strongest consistency and control | Highest change effort and process dependence |

Many supply chain mapping programs start with a registry or consolidation style and move toward coexistence for critical suppliers.

#### Privacy and Security

- Names of sole proprietors, contact details and some beneficial owner data are personal data under regimes such as the EU General Data Protection Regulation. Minimize collection, restrict access and document the lawful basis and retention period.
- Bank account data is sensitive and a fraud target. Restrict viewing, and match on masked or hashed forms where possible.
- When several organizations need to match supplier lists without exposing them, privacy-preserving techniques apply: salted or keyed hashes of strong identifiers (low-entropy identifiers remain open to dictionary attacks), Bloom-filter encodings for fuzzy fields, and clean-room environments.

#### Risk Signals Surfaced by Resolution

Resolution results can reveal anomalies. These are signals for review, not proof of wrongdoing:

- The same bank account on supplier records with different names.
- Near-duplicate names with different tax IDs, which may indicate duplicate payments or false identities.
- A supplier address that matches an employee's address (possible conflict of interest).
- A recent bank change on a long-dormant account.
- Many supplier records sharing one address or registered agent.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Matching on name alone | High false-merge rate | Require corroborating attributes or identifiers |
| Treating missing values as mismatches | Missed matches | Model "missing" as a separate neutral level |
| Merging parent and subsidiary | Destroyed ownership structure | Use the outcome taxonomy and relationship edges |
| Stripping legal forms and merging | Different legal entities collapsed | Keep legal form as a comparison field |
| Transitive-closure chaining | Giant wrong clusters | Cluster thresholds, constraints, size caps |
| No unmerge path | Errors become permanent | Retain source records, effective-dated crosswalk |
| Ignoring identifier staleness | Wrong registry data attached | Store verification date and status |
| Single global threshold | Poor fit for different uses | Use cost-based thresholds per use case |
| Evaluating only on easy cases | Overstated accuracy | Stratified, score-banded labeled samples |
| Overwriting history | No audit trail | Bitemporal records and logged decisions |
| Over-reliance on automated or LLM decisions | Silent errors | Human review of uncertain band, logging and sampling |

---

### Practical Checklist

- Define the unit of resolution: legal entity, site or account, and keep them as separate object types.
- Retain raw source values and lineage for every record.
- Validate identifiers by checksum and by registry lookup, and store status and verification date.
- Standardize names, legal forms, addresses and scripts before comparison.
- Use strong identifiers for deterministic matches, probabilistic scoring for the rest, and blocking with multiple passes.
- Treat conflicting strong identifiers as negative evidence, and record steward rejections as constraints.
- Choose thresholds from business costs and measure precision and recall on stratified labeled samples.
- Represent related entities with relationship edges and uncertain matches with probability-bearing soft links.
- Keep persistent master IDs, effective-dated crosswalks and the ability to unmerge.
- Prevent duplicates at onboarding with a match-on-create service.
- Measure spend-weighted resolution rate, duplication rate, freshness and steward backlog.

**Key Points**

- Supplier master data quality is the foundation for multitier visibility: fragmented or falsely merged entities distort concentration, screening and ownership analysis.
- Entity resolution combines standardization, identifier validation, blocking, similarity scoring, classification, clustering and survivorship. No single technique is sufficient.
- Strong identifiers (LEI, registration number with jurisdiction, validated tax ID) are the most reliable evidence. Name similarity alone is weak because of translations, abbreviations and related-but-distinct entities.
- The Fellegi-Sunter framework turns field agreement into additive log-odds weights, and the prior makes name-only evidence insufficient in large files.
- Pairwise matching is not enough: use constraints, cluster controls and a match outcome taxonomy that separates same-entity from related-entity.
- Quality must be measured with labeled, stratified data, using precision and recall and cost-based thresholds that match each use case.
- Governance (match-on-create, stewardship, versioned models, reversible merges and privacy controls) determines whether the data stays good after the first cleanup.

**Conclusion**

Reliable supplier resolution is an engineering and governance discipline, not a one-time cleansing project. A durable approach keeps source data intact, validates identifiers, applies layered matching with explicit uncertainty, separates "same entity" from "related entity," and records every decision so it can be audited and reversed. Combined with ownership and hierarchy data, the resolved master entities become the stable nodes on which tiered supply chain maps, risk screening and concentration analysis can be built.

**Related Topics**

- Legal Entity Hierarchies and Ownership Structures
- Supplier Onboarding, Attestation and Verification
- Sanctions and Restricted Party Screening
- Sub-Tier Supplier Discovery and Bill of Materials Tracing
- Customs and Trade Data Analytics for Supplier Discovery
- Address Parsing, Geocoding and Site-Level Mapping
- Graph Databases and Supply Chain Network Modeling
- Master Data Governance Frameworks and Data Stewardship
- Privacy-Preserving Record Linkage and Data Clean Rooms
- Supplier Fraud Detection and Duplicate Payment Controls
- Active Learning and Model Operations for Matching
- Continuous Monitoring and Supplier Data Refresh