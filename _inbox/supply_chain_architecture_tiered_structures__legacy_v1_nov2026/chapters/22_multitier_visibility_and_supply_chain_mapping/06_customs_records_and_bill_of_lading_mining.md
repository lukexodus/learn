## Customs Records and Bill of Lading Mining


### Introduction and Scope

**Customs records** are declarations and cargo manifests that carriers, forwarders, importers, and exporters file with border authorities. A **bill of lading (BoL)** is the carrier-issued contract of carriage and cargo receipt that underlies most ocean manifest data. **BoL mining** is the engineering and analytical process of converting millions of semi-structured shipment records into resolved organizations, product flows, and weighted supplier-to-buyer relationships.

A focal company (the brand owner or OEM at the center of a supply network) sees only its direct (Tier-1) suppliers in its own systems. Customs records are one of the few external evidence sources that name counterparties at the transaction level. This lets analysts discover unlisted suppliers, trading intermediaries, and upstream (Tier-2 and deeper) links wherever deeper-tier trade crosses a border.

This reference covers:

- Record types and jurisdictional coverage
- BoL anatomy and interpretation rules
- A reference mining pipeline
- Parsing and validation
- Free-text and identifier extraction
- Party typing (manufacturer, trader, forwarder)
- Edge construction and tier walking
- Confidence scoring
- Analytics and anomaly patterns
- Data quality, legal, and operational considerations

### Record Types and Jurisdictional Coverage

Not all customs data is equal. Availability of named parties, values, and product codes depends on the country, mode, and vendor, and it changes over time. Verify current coverage with the data provider before designing around it.

| Source Type | Typical Content | Named Parties | Notes |
| --- | --- | --- | --- |
| Ocean import manifest (for example, US inbound vessel manifests distributed by commercial aggregators) | Shipper, consignee, notify party, description, weight, containers, ports, vessel | Usually yes, subject to confidentiality options | Manifest rules generally require a precise description or an HS number; value is typically absent |
| Import and export declarations (offered for some countries, historically including several in Asia and Latin America) | Importer, exporter, 6- to 10-digit HS code, value, quantity, origin | Often yes [Unverified: varies by country and year] | Richer than manifests because they carry value and declared HS |
| Air waybill (AWB) data | Shipper, consignee, flight, weight, pieces | Varies | Thinner coverage than ocean in many datasets |
| Rail and truck records | Consignor, consignee, equipment | Varies | Patchy coverage, mostly regional |
| Official trade statistics (UN Comtrade, Eurostat, national agencies) | Country-pair, HS, value, quantity | No | Aggregated; used for validation and mirror analysis |

**Coverage asymmetry** is the most important structural constraint. A US-focal company can see its suppliers through US inbound manifests. To see a Tier-1 supplier's own suppliers, the miner needs import records of the supplier's country with named consignees. Where that is absent (domestic purchases, or countries that do not release named data), the chain goes dark and other evidence types must fill the gap.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 830 330" width="830" height="330" role="img" aria-labelledby="t2 d2">
<title id="t2">Customs Record Tier Walking Across Jurisdictions (svg_diagram)</title>
<desc id="d2">Four supply chain tiers connected by arrows, with the customs record type that can evidence each link and a dashed link where customs data is usually absent.</desc>
<rect width="830" height="330" fill="#ffffff" />
<text x="415" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Customs Record Tier Walking Across Jurisdictions (svg_diagram)</text>
<rect x="20" y="60" width="140" height="60" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="90" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Tier-3 Supplier</text>
<rect x="235" y="60" width="140" height="60" rx="8" fill="#e8eaf6" stroke="#283593" />
<text x="305" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Tier-2 Supplier</text>
<rect x="450" y="60" width="140" height="60" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="520" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Tier-1 Supplier</text>
<rect x="665" y="60" width="140" height="60" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="735" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Focal Buyer</text>
<line x1="160" y1="90" x2="233" y2="90" stroke="#888888" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowhead)" />
<line x1="375" y1="90" x2="448" y2="90" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="590" y1="90" x2="663" y2="90" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="197" y1="90" x2="197" y2="190" stroke="#aaaaaa" stroke-dasharray="3,3" />
<line x1="412" y1="90" x2="412" y2="190" stroke="#aaaaaa" stroke-dasharray="3,3" />
<line x1="627" y1="90" x2="627" y2="190" stroke="#aaaaaa" stroke-dasharray="3,3" />
<rect x="20" y="190" width="230" height="80" rx="6" fill="#f5f5f5" stroke="#9e9e9e" stroke-dasharray="5,3" />
<text x="135" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Domestic leg (same country)</text>
<text x="135" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">often has no customs record;</text>
<text x="135" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">use ownership, IO, disclosure</text>
<rect x="300" y="190" width="230" height="80" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="415" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Tier-1 country import data</text>
<text x="415" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">consignee = Tier-1 supplier;</text>
<text x="415" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">shipper = candidate Tier-2</text>
<rect x="580" y="190" width="230" height="80" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="695" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Focal country vessel manifest</text>
<text x="695" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">consignee = focal buyer;</text>
<text x="695" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">shipper = candidate Tier-1</text>
<text x="415" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Each upstream step needs import records from the buyer's own country with named parties.</text>
</svg>

### Anatomy of a Bill of Lading Record

#### Parties and Document Layers

| Party or Layer | Meaning | Mining Implication |
| --- | --- | --- |
| Shipper | Party named as sending the cargo | Closest to the supplier but may be a trader, sourcing agent, or forwarder |
| Consignee | Party to whom cargo is consigned | May be the importer, a forwarder, a bank, or "TO ORDER" |
| Notify party | Party to be notified on arrival | Often reveals the true importer when the consignee is a placeholder |
| Master BoL | Issued by the ocean carrier, usually to a consolidator or forwarder | Parties are often forwarders; volume duplicates the house layer |
| House BoL | Issued by an NVOCC or forwarder to the actual shipper | Parties are usually the commercial counterparties |
| Straight BoL | Consigned to a named party | Consignee is reliable |
| Order BoL | Negotiable; consigned "TO ORDER" or "TO ORDER OF [BANK]" | Use notify party and flow history to find the real buyer |

**Master versus house duplication** is a core correctness issue. One physical cargo may appear as a master record (carrier to forwarder) and as one or more house records (forwarder to shippers). Summing both layers double-counts volume, and using master-level parties links the focal company to a forwarder instead of a supplier.

#### Core Fields

| Field | Description | Reliability Notes |
| --- | --- | --- |
| BoL number | Document identifier, often prefixed by the issuer's SCAC (Standard Carrier Alpha Code) | Use as a key together with the source and version |
| Container numbers | ISO 6346 identifiers | Checksum-verifiable; useful for cross-record linking |
| Vessel, voyage, ports | Carrier movement | Port codes may be free text and need standardization |
| Dates | Departure and arrival; sometimes only one | Arrival-only datasets limit transit-time analytics |
| Cargo description | Free text from the shipper or forwarder | Ranges from precise to useless |
| HS code | Declared or vendor-inferred product code | Treat as evidence with variable reliability |
| Weight and volume | Gross weight, pieces, TEU or container count | Unit errors are common |
| Party names and addresses | Free-text blocks, often with embedded phone, email, and tax IDs | Rich resolution signal |

**Example** (synthetic record; not real company data):

```json
{
  "source_record_id": "SYNTH-H-000123",
  "bol_type": "house",
  "master_bol_number": "SYNTH-M-009876",
  "carrier_scac": "ABCD",
  "vessel": "EXAMPLE TRADER",
  "voyage": "045E",
  "port_of_lading": "CNSZX",
  "port_of_unlading": "USLAX",
  "departure_date": "2026-09-02",
  "arrival_date": "2026-09-19",
  "shipper_raw": "SHENZHEN ABC ELECTRONICS CO LTD BAO AN DISTRICT TEL 86-755-12345678 EMAIL SALES@ABC-ELEC.EXAMPLE USCC 91440300MA5XXXXXXX",
  "consignee_raw": "TO ORDER",
  "notify_raw": "NORTHWIND MOBILITY INC, 100 EXAMPLE AVE, LOS ANGELES CA",
  "description": "LITHIUM ION BATTERY PACKS HS CODE 8507.60",
  "weight_kg": 18250.0,
  "containers": ["CSQU3054383", "ABCU1234567"]
}
```

Here the consignee is a placeholder, so the true buyer is recovered from the notify party. The shipper block also embeds a phone number, an email, and a tax-style identifier that can be mined.

### Reference Mining Pipeline

```mermaid
flowchart TD
    A["Raw BoL and declaration files and APIs"] --> B["Bronze layer: immutable raw landing"]
    B --> C["Parse and validate: schema, containers, weights, dates"]
    N["AIS and port-call data"] --> C
    C --> D["Deduplicate: master vs house, repeats, amendments"]
    D --> E["Text mining: HS, identifiers, contacts, care-of and manufacturer cues"]
    E --> F["Party typing: manufacturer, trader, forwarder, bank"]
    F --> G["Entity resolution: canonical parties and facilities"]
    L["Corporate and ownership data"] --> G
    G --> H["Edge construction: weighted supplier to buyer links"]
    M["Internal vendor master and POs"] --> H
    H --> I["Tier walking and confidence propagation"]
    I --> J["Knowledge graph and analytics marts"]
    J --> K["Alerts, dashboards, compliance review queues"]
```

**Stage responsibilities:**

1. **Landing:** Store raw payloads immutably with source, license, load time, and file hash. Never mutate raw data.
2. **Parsing and validation:** Enforce schema, parse dates and numbers, validate container checksums, and flag implausible weights.
3. **Deduplication:** Remove repeated records, resolve amendments (keep the latest version per record key), and remove master BoLs that are fully covered by house BoLs.
4. **Text mining:** Extract HS hints, identifiers, contact details, and "care of" or manufacturer cues from free text.
5. **Party typing:** Classify parties so that forwarders and banks do not become false suppliers.
6. **Entity resolution:** Cluster name variants into canonical organizations and facilities, with ownership data as additional evidence.
7. **Edge construction and tier walking:** Aggregate shipments into weighted edges and traverse upstream with confidence propagation.
8. **Graph and analytics:** Publish edges with evidence references and compute concentration, anomaly, and exposure metrics.

### Canonical Schema

A canonical shipment table keeps analytics independent of vendor formats:

```sql
CREATE TABLE trade.shipments_deduped (
  shipment_key       TEXT PRIMARY KEY,   -- hash of source + record id + version
  source_id          TEXT NOT NULL,
  bol_type           TEXT,               -- house, master, declaration
  master_key         TEXT,
  arrival_date       DATE,
  departure_date     DATE,
  port_lading        TEXT,               -- UN/LOCODE
  port_unlading      TEXT,
  shipper_raw        TEXT,
  consignee_raw      TEXT,
  notify_raw         TEXT,
  shipper_id         TEXT,               -- canonical entity after resolution
  consignee_id       TEXT,
  shipper_type       TEXT,               -- manufacturer, trader, forwarder, bank, unknown
  consignee_type     TEXT,
  hs6                TEXT,
  hs_source          TEXT,               -- declared, text_extracted, model_proposed
  hs_confidence      REAL,
  description        TEXT,
  weight_kg          DOUBLE PRECISION,
  teu                DOUBLE PRECISION,
  container_count    INTEGER
);
```

Storing `hs_source` and `hs_confidence` prevents a model-proposed code from being mistaken for a declared one. In a data lake, partition by arrival month and country and store in a columnar format such as Parquet, since typical queries filter by time and group by party and product.

### Parsing and Validation

#### Container Number Checksums

An **ISO 6346** container number has a three-letter owner code, a category letter (`U`, `J`, or `Z`), a six-digit serial, and a check digit. Letters map to values that skip multiples of 11, each of the first ten characters is weighted by $2^{i}$ for position $i = 0..9$, and the check digit is the weighted sum modulo 11 (with 10 mapped to 0).

**Example** (Python):

```python
import re

_LETTER_VALUES = {}
_v = 10
for ch in "ABCDEFGHIJKLMNOPQRSTUVWXYZ":
    if _v % 11 == 0:
        _v += 1
    _LETTER_VALUES[ch] = _v
    _v += 1

def iso6346_valid(container: str) -> bool:
    c = re.sub(r"[\s\-]", "", container.upper())
    if not re.fullmatch(r"[A-Z]{3}[UJZ]\d{7}", c):
        return False
    total = 0
    for i, ch in enumerate(c[:10]):
        val = _LETTER_VALUES[ch] if ch.isalpha() else int(ch)
        total += val * (2 ** i)
    check = total % 11
    if check == 10:
        check = 0
    return check == int(c[10])

print(iso6346_valid("CSQU3054383"))
print(iso6346_valid("CSQU3054384"))
```

**Output:**

```text
True
False
```

Failing checksums usually indicate transcription errors rather than fraud, and some legacy equipment does not conform, so flag these records instead of dropping them. An air waybill number has an analogous check: its eighth serial digit is the remainder of the preceding seven-digit serial divided by 7.

#### Weight and Unit Plausibility

Weight is the main volume proxy because value is usually absent. Unit mix-ups (pounds recorded as kilograms) and typing errors produce outliers that distort edge volumes.

**Example** (Python; thresholds are heuristics to tune per dataset):

```python
import pandas as pd

MAX_KG_PER_TEU = 30_000   # generous upper bound for payload per 20-foot equivalent unit

def flag_weight_issues(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()
    teu = df["teu"].where(df["teu"] > 0)
    df["kg_per_teu"] = df["weight_kg"] / teu
    df["flag_missing_weight"] = df["weight_kg"].isna() | (df["weight_kg"] <= 0)
    df["flag_overweight"] = df["kg_per_teu"] > MAX_KG_PER_TEU
    df["flag_possible_lb_error"] = df["flag_overweight"] & (
        df["kg_per_teu"] / 2.20462 <= MAX_KG_PER_TEU
    )
    return df
```

Records flagged as probable unit errors can be corrected with a recorded rule or excluded from volume metrics. In either case, record the correction so it is auditable.

#### Deduplicating Master and House Layers

**Example** (Python; library behavior may vary by version):

```python
def drop_covered_masters(df):
    house_masters = set(df.loc[df["bol_type"] == "house", "master_key"].dropna())
    covered = (df["bol_type"] == "master") & df["shipment_key"].isin(house_masters)
    return df[~covered]
```

A more careful version matches on the master BoL number that house records point to, since master and house records carry different identifiers. Also handle amendments by keeping the highest version number for each source record key.

#### Product Code Harmonization

The **Harmonized System (HS)** is the WCO product nomenclature. It is internationally common to 6 digits, and countries extend it to 8 to 10 digits. The WCO revises it on a multi-year cycle, with the 2027 edition scheduled to take effect on 1 January 2027. When data spans an edition change, map codes to a single edition using official correlation tables, keep both the original and mapped code, and note that edition changes can split or merge codes.

### Mining Free Text and Identifiers

Party blocks and descriptions are unstructured, but they contain high-value signals: contact details, tax identifiers, declared HS codes, and cues that point to the real manufacturer or buyer.

#### Pattern Extraction

**Example** (Python):

```python
import re

HS_PATTERN = re.compile(
    r"\bH\.?S\.?\s*(?:CODE|NO\.?)?\s*[:#]?\s*(\d{4}[.\s]?\d{2}(?:[.\s]?\d{2,4})?)"
)
EMAIL = re.compile(r"[A-Z0-9._%+\-]+@[A-Z0-9.\-]+\.[A-Z]{2,}")
PHONE = re.compile(r"\b(?:TEL|PHONE|PH)\b[:.\s]*([+\d][\d\-\s()]{6,}\d)")
# Unified Social Credit Code (China): 18 characters from a restricted alphabet.
# This checks format only, not validity of the check character.
USCC = re.compile(r"\b[0-9A-HJ-NPQRTUWXY]{2}\d{6}[0-9A-HJ-NPQRTUWXY]{10}\b")
CARE_OF = re.compile(r"\b(?:C/O|CARE OF|ON BEHALF OF|FOR ACCOUNT OF)\s+([A-Z0-9 &.,'\-]{4,80})")
MANUFACTURER = re.compile(
    r"\b(?:MANUFACTURED BY|MANUFACTURER|PRODUCED BY|FACTORY)\s*[:\-]?\s*([A-Z0-9 &.,'\-]{4,80})"
)

def extract_signals(text: str) -> dict:
    t = (text or "").upper()
    emails = EMAIL.findall(t)
    return {
        "emails": emails,
        "email_domains": sorted({e.split("@")[1] for e in emails}),
        "phones": [re.sub(r"\s+", "", p) for p in PHONE.findall(t)],
        "uscc": USCC.findall(t),
        "hs_in_text": [re.sub(r"\D", "", m)[:6] for m in HS_PATTERN.findall(t)],
        "care_of": [m.strip() for m in CARE_OF.findall(t)],
        "manufacturer_cue": [m.strip() for m in MANUFACTURER.findall(t)],
    }

shipper = ("SHENZHEN ABC ELECTRONICS CO LTD BAO AN DISTRICT TEL 86-755-12345678 "
           "EMAIL SALES@ABC-ELEC.EXAMPLE USCC 91440300MA5XXXXXXX")
print({k: v for k, v in extract_signals(shipper).items() if v})
```

**Output** (illustrative):

```text
{'emails': ['SALES@ABC-ELEC.EXAMPLE'], 'email_domains': ['ABC-ELEC.EXAMPLE'], 'phones': ['86-755-12345678'], 'uscc': ['91440300MA5XXXXXXX']}
```

Identifier regexes validate format, not truth. An 18-character alphanumeric token can occur by coincidence, so treat extracted identifiers as strong but not infallible evidence. Other jurisdictions embed their own identifiers in party blocks, such as the Indian Importer-Exporter Code (10 characters), the Brazilian CNPJ (14 digits), and the EU EORI (country prefix plus national number). Add patterns per source and verify each against a sample.

**Placeholder handling:** Detect and normalize values such as `TO ORDER`, `SAME AS CONSIGNEE`, `NONE`, and `N/A`. When the consignee is a placeholder, substitute the notify party as the effective buyer. When the consignee is a bank ("TO ORDER OF [BANK]"), treat it as a financing party, not a trading counterparty.

#### Product Classification from Descriptions

When an HS code is missing, a text classifier can propose one. Training labels can come from records that carry a declared HS code (weak supervision), which is noisy but plentiful.

**Example** (Python with scikit-learn; shown schematically with a toy corpus, since real use requires a large labeled sample):

```python
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.linear_model import LogisticRegression
from sklearn.pipeline import make_pipeline

train_text = [
    "LITHIUM ION BATTERY PACK 48V", "LI-ION BATTERIES FOR E-BIKE",
    "LITHIUM HYDROXIDE MONOHYDRATE", "BATTERY GRADE LITHIUM HYDROXIDE",
    "NON ORIENTED ELECTRICAL STEEL COIL", "NON GRAIN ORIENTED SILICON STEEL COILS",
]
train_hs6 = ["850760", "850760", "282520", "282520", "722519", "722519"]

model = make_pipeline(
    TfidfVectorizer(analyzer="char_wb", ngram_range=(3, 5)),
    LogisticRegression(max_iter=1000),
)
model.fit(train_text, train_hs6)

def propose_hs6(description: str, min_conf: float = 0.6):
    proba = model.predict_proba([description])[0]
    i = proba.argmax()
    return (model.classes_[i], float(proba[i])) if proba[i] >= min_conf else None
```

Practices that matter in production:

- Return `None` below a confidence threshold, since forced classification of vague text such as "FREIGHT ALL KINDS" creates false product links.
- Store `hs_source = model_proposed` and the confidence, and never overwrite a declared code silently.
- Evaluate by HS chapter first (the first two digits), since fine-grained codes are harder to predict from short descriptions.

### Party Typing: Separating Suppliers from Intermediaries

A forwarder or trading company recorded as the shipper can masquerade as a supplier. Party typing combines name cues with behavior features.

**Example** (Python; thresholds are heuristics to tune against a labeled sample):

```python
import pandas as pd

FORWARDER_TERMS = r"\b(?:LOGISTICS|FORWARD(?:ING|ER)?S?|FREIGHT|CARGO|SHIPPING|NVOCC|CONSOLIDAT\w*|CUSTOMS BROKER)\b"

def party_features(df: pd.DataFrame) -> pd.DataFrame:
    """df columns: shipper_id, consignee_id, hs6, norm_shipper_name"""
    g = df.groupby("shipper_id")
    feats = pd.DataFrame({
        "n_shipments": g.size(),
        "n_consignees": g["consignee_id"].nunique(),
        "n_hs_chapters": g["hs6"].apply(lambda s: s.str[:2].nunique()),
    })
    names = df.drop_duplicates("shipper_id").set_index("shipper_id")["norm_shipper_name"]
    feats["name_flag"] = names.str.contains(FORWARDER_TERMS, regex=True)
    feats["forwarder_score"] = (
        0.5 * feats["name_flag"].astype(float)
        + 0.25 * (feats["n_consignees"] >= 50).astype(float)
        + 0.25 * (feats["n_hs_chapters"] >= 15).astype(float)
    )
    return feats
```

| Signal | Suggests Forwarder or Agent | Suggests Manufacturer |
| --- | --- | --- |
| Number of distinct consignees | Very high | Low to moderate |
| Number of HS chapters shipped | Very high | Narrow, coherent product family |
| Name keywords | LOGISTICS, FREIGHT, FORWARDING | Industrial terms, product words |
| Address | Port or logistics park, shared address with many entities | Industrial zone, unique address |
| Product coherence | Random mix | Output consistent with upstream inputs |

**Trading companies** are harder: they have narrower product mixes than forwarders but still are not the factory. Cues include names containing "TRADING" or "IMPORT EXPORT", addresses in commercial districts, many shippers' goods under one name, and registry data indicating no production activity. For compliance-driven mapping, a Tier-1 trader should trigger a request to identify the underlying factory, since the manifest alone cannot.

### Entity Resolution for Shipment Parties

**Entity resolution** decides which records refer to the same real-world organization or facility. For BoL data it is the most error-prone step: a false merge fabricates a supplier link, and a missed merge fragments a supplier's volume across several names.

A pipeline that works well on shipment data:

1. **Normalize:** Apply NFKC Unicode normalization, uppercase, strip punctuation and legal suffixes (CO, LTD, INC, GMBH, and similar), transliterate non-Latin scripts, and keep the raw name.
2. **Block:** Use several blocking keys so each true pair shares at least one block: country plus name prefix, sorted-token key, phonetic key, identifier, email domain, phone number, and postal code.
3. **Score pairs:** Combine string similarity (token sort ratio, character n-gram cosine) with agreement on identifiers, phone, email domain, and address. Rare agreeing values carry more weight than common ones.
4. **Cluster:** Use connected components or correlation clustering, and guard against transitive chains that join unrelated entities.
5. **Survive:** Choose canonical attributes using source trust and recency, and retain every raw variant as an alias.

**Shared contact signals are powerful.** Two differently spelled names that share a phone number, a corporate email domain, or an identifier are very likely the same organization. Exclude free-mail domains and forwarder contact details, or they will cause false merges.

**Parent resolution** links facilities and trade names to legal entities and corporate groups using ownership data. This is needed to roll volume up to the group level and to apply ownership-based sanctions screening.

### Building Supplier-to-Buyer Edges

Once parties are resolved and typed, aggregate shipments into weighted, evidence-backed edges. Exclude shipments where either side is a forwarder or bank, or re-attribute them to the commercial party where the house-level record reveals one.

**Example** (SQL; syntax varies by dialect):

```sql
CREATE TABLE trade.supply_edges AS
WITH monthly AS (
  SELECT shipper_id, consignee_id, hs6,
         DATE_TRUNC('month', arrival_date) AS month,
         COUNT(*)       AS n_shipments,
         SUM(weight_kg) AS kg,
         SUM(teu)       AS teu
  FROM trade.shipments_deduped
  WHERE shipper_type  NOT IN ('forwarder', 'bank')
    AND consignee_type NOT IN ('forwarder', 'bank')
  GROUP BY 1, 2, 3, 4
)
SELECT shipper_id, consignee_id, hs6,
       SUM(n_shipments) AS n_shipments,
       COUNT(*)         AS active_months,
       SUM(kg)          AS total_kg,
       SUM(teu)         AS total_teu,
       MIN(month)       AS first_seen,
       MAX(month)       AS last_seen
FROM monthly
GROUP BY 1, 2, 3;
```

Useful edge metrics:

- **Regularity:** $R = \dfrac{m_{active}}{m_{span}}$, where $m_{active}$ is the number of months with at least one shipment and $m_{span}$ is the number of months between first and last sighting, inclusive. High regularity suggests a standing commercial relationship.
- **Inter-arrival variability:** $CV = \dfrac{\sigma_{\Delta}}{\mu_{\Delta}}$, where $\Delta$ is the gap between successive shipments. A low value suggests scheduled replenishment.
- **Recency:** Months since `last_seen`. Edges that have gone quiet should decay in confidence.
- **Volume proxy:** Weight, TEU, and container count. Where an HS-level unit value is known, estimated value is $\hat{V} = W \cdot \bar{u}_{HS}$, and it must be reported with stated uncertainty since manifest weight is an imperfect value proxy.

**Multi-commodity and LCL cargo:** A consolidated (LCL) container can carry several shippers' goods, and a BoL may list several commodity lines. Allocate weight across lines where line-level weights exist. Otherwise mark the volume as mixed and exclude it from per-product metrics.

### Tier Walking and Confidence Propagation

**Tier walking** traverses edges upstream from the focal company: shippers into the focal company are candidate Tier-1 suppliers, shippers into those suppliers are candidate Tier-2, and so on. The path confidence is commonly approximated as the product of edge confidences, which assumes independent edges and therefore tends to understate dependence between correlated evidence:

$$c(\text{path}) = \prod_{e \in \text{path}} c_e$$

**Example** (Python):

```python
import pandas as pd

def walk_upstream(edges: pd.DataFrame, focal_id: str, max_tier: int = 3,
                  min_edge_conf: float = 0.5, min_path_conf: float = 0.3):
    """edges columns: shipper_id, consignee_id, hs6, confidence"""
    frontier = {focal_id: 1.0}
    seen = {focal_id}
    rows = []
    for tier in range(1, max_tier + 1):
        found = {}   # supplier -> (path_conf, buyer, hs6)
        for buyer, buyer_conf in frontier.items():
            inbound = edges[(edges["consignee_id"] == buyer)
                            & (edges["confidence"] >= min_edge_conf)]
            for r in inbound.itertuples(index=False):
                if r.shipper_id in seen:
                    continue
                c = buyer_conf * r.confidence
                if c >= min_path_conf and c > found.get(r.shipper_id, (0,))[0]:
                    found[r.shipper_id] = (c, buyer, r.hs6)
        for supplier, (c, buyer, hs6) in found.items():
            rows.append({"tier": tier, "supplier": supplier, "buyer": buyer,
                         "hs6": hs6, "path_conf": round(c, 3)})
        frontier = {s: v[0] for s, v in found.items()}
        seen |= set(found)
        if not frontier:
            break
    return pd.DataFrame(rows)
```

This version assigns each node its minimum tier. A supplier that appears at several depths through different products keeps only its shallowest position, which can hide indirect dependencies. Production systems store all qualifying paths.

#### Temporal and Product Plausibility Checks

A candidate Tier-2 link is more credible when it is consistent with how goods actually transform:

- **Product plausibility:** The upstream HS code should plausibly be an input to the downstream HS code (for example, lithium hydroxide into battery cells). Build a plausibility table from bill-of-materials knowledge, input-output tables, or co-occurrence statistics learned from confirmed chains.
- **Timing:** Upstream shipments should precede downstream shipments by a plausible processing lag. The lag can be estimated by cross-correlating monthly inbound and outbound volume series.

**Example** (Python):

```python
import numpy as np

def best_lag(inbound: np.ndarray, outbound: np.ndarray, max_lag: int = 6):
    """Return (lag, correlation) maximizing corr(inbound[t], outbound[t + lag]).
    Inputs are equal-length monthly series; detrend them first to avoid spurious correlation."""
    best = (0, -1.0)
    for lag in range(0, max_lag + 1):
        a = inbound[: len(inbound) - lag] if lag else inbound
        b = outbound[lag:]
        if len(a) < 6 or a.std() == 0 or b.std() == 0:
            continue
        r = np.corrcoef(a, b)[0, 1]
        if r > best[1]:
            best = (lag, r)
    return best
```

Trending or seasonal series produce spurious correlations, so difference or detrend before using the lag as evidence. A stable lag raises confidence but does not prove a causal link.

### Confidence Scoring

Each inferred edge needs a calibrated probability that the relationship is real. A naive Bayes combination of evidence items $e_k$ for a link $L$ works on the log-odds scale (natural logarithm):

$$\text{logit}(p) = \text{logit}(p_0) + \sum_{k} \ln \frac{P(e_k \mid L)}{P(e_k \mid \neg L)}$$

where $p_0$ is the prior link probability for that product and country pair, and $p = 1 / (1 + e^{-\text{logit}(p)})$. The independence assumption is rarely fully true, so calibrate against a validated sample and measure with the Brier score:

$$BS = \frac{1}{N} \sum_{i=1}^{N} (p_i - o_i)^2$$

where $o_i \in \{0,1\}$ is the validated outcome. Lower is better.

| Evidence | Illustrative Strength [Inference] | Comment |
| --- | --- | --- |
| Repeated shipments across many months | High | Strongest single signal |
| Single shipment | Low to medium | Could be a one-off or an agent |
| Shipper appears in internal vendor master or purchase orders | High | Direct corroboration for Tier-1 |
| Shared contact or identifier with a known supplier | Medium to high | Confirms identity more than the relationship |
| Consistent input-to-output lag | Medium | Needs a long enough series |
| Product plausibility only | Low | A prior, not proof |
| Supplier self-declaration | High | Subject to completeness |

The strengths in the table are illustrative, not benchmarked. Calibrate them against links you have validated.

### Analytics on Mined Shipment Data

#### Concentration at Every Tier

For a buyer and product, let $s_i$ be supplier $i$'s share of inbound volume in percent. The **Herfindahl-Hirschman Index (HHI)** and the effective number of suppliers are:

$$HHI = \sum_{i=1}^{N} s_i^2, \qquad N_{eff} = \frac{10000}{HHI}$$

**Example** (SQL; syntax varies by dialect):

```sql
WITH inbound AS (
  SELECT consignee_id, hs6, shipper_id, SUM(weight_kg) AS kg
  FROM trade.shipments_deduped
  WHERE arrival_date >= DATE '2026-01-01'
  GROUP BY 1, 2, 3
), shares AS (
  SELECT consignee_id, hs6, shipper_id,
         100.0 * kg / SUM(kg) OVER (PARTITION BY consignee_id, hs6) AS share_pct
  FROM inbound
)
SELECT consignee_id, hs6,
       SUM(share_pct * share_pct)            AS hhi,
       10000.0 / SUM(share_pct * share_pct)  AS effective_suppliers
FROM shares
GROUP BY 1, 2
ORDER BY hhi DESC;
```

Compute concentration at each tier. A diversified Tier-1 base that depends on a single Tier-3 source is a hidden single point of failure.

#### New Supplier and Switching Detection

**Example** (SQL):

```sql
SELECT consignee_id, hs6, shipper_id, MIN(arrival_date) AS first_seen
FROM trade.shipments_deduped
GROUP BY 1, 2, 3
HAVING MIN(arrival_date) >= CURRENT_DATE - INTERVAL '90 days';
```

A "new" supplier is only new relative to the dataset's coverage window. Check that the source's history actually extends before the window, or a coverage gap will be mistaken for onboarding.

#### Flow Anomalies

A rolling z-score on a supplier's monthly volume flags sudden drops or surges:

$$z_t = \frac{x_t - \mu_{t-w:t-1}}{\sigma_{t-w:t-1}}$$

Seasonal products need a same-month-last-year baseline or seasonal decomposition (such as STL) before applying thresholds. Fill months with no shipments with zero so the window sees them. A threshold such as $z_t < -2.5$ is a starting point to tune against false-alert tolerance.

#### Capacity and Plausibility Checks

Compare a supplier's observed annualized volume of a product with a capacity estimate from public sources, satellite or facility data, or peer benchmarks. A ratio well above 1 suggests either relabeled third-party goods or unreported capacity:

$$P = \frac{\text{observed annualized kg}}{\text{estimated capacity kg}}$$

#### Origin Masking and Shared-Contact Clusters

Entities that appear unrelated by name can share phone numbers or email domains. This pattern merits review when it spans countries or follows a change in shipping origin.

**Example** (SQL):

```sql
SELECT contact_type, contact_value,
       COUNT(DISTINCT party_id) AS n_parties,
       COUNT(DISTINCT country)  AS n_countries
FROM trade.party_contacts
WHERE contact_type IN ('email_domain', 'phone')
GROUP BY contact_type, contact_value
HAVING COUNT(DISTINCT party_id) > 1 AND COUNT(DISTINCT country) > 1
ORDER BY n_parties DESC;
```

Exclude free-mail domains and shared forwarder contacts first. These patterns inform compliance review and are not proof of wrongdoing. Tariff and trade-remedy rules vary by jurisdiction, so validate findings with the supplier and qualified counsel.

#### Route and Lead-Time Metrics

Where both departure and arrival dates exist, transit time is $T = t_{arrival} - t_{departure}$. Track its distribution per port pair and carrier. Joining ports to chokepoints (for example, canals and straits) gives the share of a supplier's flow passing each chokepoint, which feeds exposure scoring. Vessel and port-call data can corroborate or correct manifest dates.

### Worked Example

**Example** (entirely fictional entities and illustrative numbers):

A US-based focal buyer, Fabrikam Appliances Inc, wants to map its supply of AC motors (HS 8501.52) two tiers deep.

**Step 1: Tier-1 discovery.** US inbound manifest records resolve Fabrikam as consignee (some via the notify party where the consignee reads "TO ORDER"). Shippers include "HAIPHONG DELTA MOTORS JSC", "DELTA MOTORS HAIPHONG JOINT STOCK COMPANY" (same phone number and email domain, so merged by entity resolution), and "PACIFIC STAR LOGISTICS", a forwarder appearing on master BoLs only. After master and house deduplication and party typing, the forwarder is excluded.

**Step 2: Tier-1 edge.** Delta Motors has 14 shipments across 9 active months over a 12-month window, totaling 126,000 kg, and matches Fabrikam's internal vendor master. With prior $p_0 = 0.05$ and illustrative likelihood ratios of 40 (repeated shipments), 8 (vendor master match), and 3 (product plausibility):

$$\text{logit}(p) = \ln\frac{0.05}{0.95} + \ln 40 + \ln 8 + \ln 3 \approx -2.944 + 3.689 + 2.079 + 1.099 = 3.923$$



$$p = \frac{1}{1 + e^{-3.923}} \approx 0.98$$

**Step 3: Tier-2 discovery.** Import declarations from the supplier's country (assumed available from a data vendor) show "GWANGYANG ELECTRICAL STEEL CO LTD" shipping non-oriented electrical steel (HS 7225.19) to Delta Motors: 5 shipments across 4 months. Likelihood ratios of 10 (moderate repetition), 3 (product plausibility), and 2 (consistent estimated lag of about 2 months [illustrative]) give:

$$\text{logit}(p) \approx -2.944 + 2.303 + 1.099 + 0.693 = 1.151, \qquad p \approx 0.76$$

**Step 4: Path confidence.**

$$c(\text{path}) = 0.98 \times 0.76 \approx 0.74$$

| Tier | Supplier | Ships To | Product (HS) | Evidence | Edge Confidence |
| --- | --- | --- | --- | --- | --- |
| 1 | Haiphong Delta Motors JSC | Fabrikam Appliances | AC motors (8501.52) | 14 shipments, 9 active months, vendor master match | 0.98 |
| 2 | Gwangyang Electrical Steel | Haiphong Delta Motors | Electrical steel (7225.19) | 5 shipments, 4 months, plausible lag | 0.76 |

**Step 5: Concentration at Tier-2.** Delta's inbound electrical steel is 300,000 kg from Gwangyang, 150,000 kg from a second mill, and 50,000 kg from a third, which gives shares of 60%, 30%, and 10%:

$$HHI = 60^2 + 30^2 + 10^2 = 3600 + 900 + 100 = 4600, \qquad N_{eff} = \frac{10000}{4600} \approx 2.17$$

**Step 6: Coverage and action.** If 126,000 kg of Fabrikam's 140,000 kg of inbound AC motors is traced to a named Tier-1 supplier, the mapping coverage ratio is 0.90. The Tier-2 edge at 0.76 should be validated through a disclosure request to Delta Motors before it drives a sourcing decision, because that link carries the most concentration risk with the least certainty.

### Data Quality Issues and Mitigations

| Issue | Description | Mitigation |
| --- | --- | --- |
| Intermediary parties | Forwarders, traders, and agents appear as shipper or consignee | Party typing, notify-party use, house-level records, supplier confirmation |
| Confidential consignees | Some importers obtain confidential treatment of their names in manifest datasets | Treat as unknown, not zero; avoid inferring absence of a relationship |
| Master and house duplication | Same cargo counted twice | Deduplicate before computing volume |
| Vague or empty descriptions | Cannot classify product | Keep "unknown product" status; do not force a code |
| Unreliable HS codes | Inferred or incorrect | Store code source and confidence; cross-check with description |
| Weight unit errors | Pounds recorded as kilograms, typos | Plausibility flags, recorded corrections |
| Missing value | Manifests rarely carry value | Unit-value estimates with uncertainty |
| Coverage gaps | Missing countries, modes, or time periods | Document coverage per source; flag unmapped regions |
| Name noise | Spelling variants, transliteration, truncation | Multi-key blocking, identifier and contact matching |
| Amendments and late filings | Records change after first publication | Versioned keys; keep the latest valid version |
| Timeliness | Feeds lag shipments by days to weeks | Label data freshness on every metric |

### Evaluation of the Mining Pipeline

| Metric | Definition | Use |
| --- | --- | --- |
| Entity resolution precision and recall | Measured on a labeled sample of party pairs | Controls false and missed links |
| Party typing accuracy | Agreement with a labeled set of forwarders, traders, and manufacturers | Prevents intermediary-as-supplier errors |
| HS proposal accuracy | Chapter-level and 6-digit accuracy on declared-code holdout | Controls product mislabeling |
| Edge validation rate | Share of inferred edges confirmed by suppliers or internal data | Calibrates confidence |
| Brier score | Mean squared error of edge probabilities | Measures calibration |
| Mapping coverage ratio | Traced inbound volume divided by total inbound volume | Shows how much is visible |
| Depth reached | Deepest tier with evidence-backed links | Shows visibility reach |
| Data freshness | Age of the newest record per source | Prevents stale alerts |

Evaluate on a sample stratified by country, product, and entity size, since errors concentrate in non-Latin names, small firms, and countries with sparse records.

### Legal, Compliance, and Governance Considerations

- **Licensing:** Commercial datasets often restrict redistribution, derived-dataset resale, and some uses. Review the terms before building shared or customer-facing products.
- **Confidentiality rules:** In the United States, importers may request confidential treatment of certain vessel manifest information under customs regulations (see 19 CFR 103.31). Vendors handle this differently, so check the current rules and the vendor's treatment.
- **Personal data:** Party fields for sole traders may contain personal data subject to privacy law such as GDPR. Apply minimization and retention rules.
- **Forced-labor and sanctions screening:** Programs such as the US Uyghur Forced Labor Prevention Act (UFLPA) and ownership-based sanctions rules make sub-tier tracing and ownership roll-up important. Name-only screening produces false positives and false negatives, so resolve entities and ownership first, and route matches to human review.
- **Antitrust sensitivity:** Do not pool supplier-level price or volume information among competitors through shared platforms without legal review.
- **Auditability:** Retain source records, extraction outputs, and match decisions so any inferred link can be reconstructed.

This section is general information and not legal advice. Requirements vary by jurisdiction and change over time.

### Operational Practices

- **Idempotent, incremental loads:** Key each record by source, record ID, and version so reloads and amendments do not duplicate data.
- **Schema drift monitoring:** Vendors change file layouts. Validate schemas on every load and fail loudly.
- **Incremental entity resolution:** Assign new records to existing clusters where possible, and queue ambiguous cases for review instead of re-clustering everything.
- **Human review queue:** Route mid-score entity pairs and low-confidence, high-exposure edges to analysts, and feed their decisions back as labels.
- **Evidence on every edge:** Store the shipment keys, first and last sighting, and rule or model versions that produced each edge.
- **Reproducibility:** Version code, models, and reference tables (concordances, forwarder lists) alongside the data.
- **Refresh cadence:** Re-run mapping regularly, because supplier relationships and routes change and old edges should decay.

### Best Practices

1. Keep raw data immutable and every transformation reproducible.
2. Deduplicate master and house layers and correct unit errors before computing any volume metric.
3. Type parties before building edges so intermediaries do not become suppliers.
4. Resolve entities using identifiers and contact signals in addition to names, and use multiple blocking keys.
5. Store evidence and confidence on every edge, and never present an inferred link as confirmed.
6. Treat missing and confidential records as unknowns, and document coverage per country and mode.
7. Prioritize validation by risk: confirm low-confidence links on high-concentration or high-exposure paths first.
8. Pair mining with supplier engagement, because shipment data estimates the network and suppliers hold the ground truth.

**Key Points**

- Customs and BoL records are among the few external sources that name counterparties at transaction level, which makes them central to seeing beyond Tier-1.
- Tier walking works only where the buyer's country supplies named import records. Domestic legs require other evidence.
- Master versus house duplication, placeholder consignees, and forwarder parties are the main sources of false links and distorted volumes.
- Free-text mining of party blocks and descriptions (identifiers, contacts, HS hints, care-of cues) materially improves entity resolution and product coverage.
- Confidence should be modeled per edge, propagated along paths, and calibrated against validated links.
- Concentration, anomaly, plausibility, and shared-contact analytics convert mined links into risk signals, and every metric should state its data freshness and coverage.

**Conclusion**

BoL mining converts messy, intermediary-laden shipment records into an evidence-backed picture of who supplies whom and how much flows between them. The reliable method is staged: validate and deduplicate records, mine free text, classify parties, resolve entities, aggregate weighted edges, and walk tiers upstream with calibrated confidence. Because coverage, confidentiality, and intermediaries limit what the data can show, the result should be treated as a probabilistic map that is measured, audited, and continually corrected through supplier confirmation and complementary data sources.

**Related Topics**

- Entity Resolution at Scale and Master Data Management
- Corporate Hierarchy and Beneficial Ownership Mapping
- Supplier Self-Disclosure Programs and Tier-N Questionnaires
- Official Trade Statistics and Mirror Analysis
- Knowledge Graph Modeling for Supply Networks
- Forced-Labor Traceability and Sanctions Screening Analytics
- Vessel Tracking, Port-Call Data, and Container Visibility
- Product Classification and HS Code Harmonization
- Input-Output Models for Upstream Dependency Estimation
- Supply Chain Risk Scoring and Disruption Simulation