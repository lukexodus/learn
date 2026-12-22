## Employee to Vendor Matching and Entity Resolution


### Purpose and Scope

Employee-to-vendor matching is a forensic data analytics procedure that links records in the human resources (HR) master file to records in the vendor master file, and to the payments made to those vendors. Its goal is to surface undisclosed relationships between insiders and suppliers. These include shell companies, conflicts of interest, kickback arrangements, and fictitious vendors set up by staff.

**Entity resolution (ER)** is the broader discipline underneath this work. It determines whether two or more records, possibly from different systems, with different spellings and formats, refer to the same real-world entity (a person, company, bank account, or address). ER turns a fuzzy question ("is this vendor really Maria Santos?") into a measurable, repeatable, and documentable process.

**Key Points**

- A match is a **lead**, not proof. Legitimate, disclosed related-party relationships exist, and name collisions are common.
- Strong evidence comes from **non-name identifiers** (bank account, tax ID, phone, address, email, device/IP), not from names alone.
- Results must be reproducible and defensible: record source extracts, parameters, thresholds, and versions.
- Employee data (tax IDs, bank accounts, home addresses) is sensitive personal data. Handle it under legal and privacy controls.

---

### Fraud and Risk Scenarios Addressed

| Scenario | Fraud tree category (ACFE taxonomy) | Typical data footprint |
| --- | --- | --- |
| Employee owns or controls a vendor and approves its invoices | Corruption: conflicts of interest (purchasing schemes) | Shared address, phone, bank account, tax ID; same person approves invoices |
| Shell company billing | Asset misappropriation: billing schemes | Vendor with no real operations, PO box or residential address, round or just-below-threshold invoices |
| Relative or associate owns the vendor | Corruption: conflicts of interest | Shared surname, home address, emergency contact, or phone |
| Fictitious vendor created by an insider | Asset misappropriation: billing schemes | Vendor master changes by the same user who later approves payments; bank account equals an employee's account |
| Kickbacks to the buyer | Corruption: bribery / kickbacks | Pricing above market, sole-source awards, vendor linked to employee through intermediaries |
| Payroll/AP diversion | Asset misappropriation | Employee reimbursement bank account equals vendor remittance account |
| Duplicate vendor identities used to evade controls | Control circumvention | Multiple vendor IDs sharing bank account or tax ID (split invoices under approval limits) |

Actual fraud classifications and prevalence statistics vary by report edition, so consult the current ACFE Report to the Nations before quoting figures.

---

### Data Sources and Fields

| Source | Key fields | Notes |
| --- | --- | --- |
| HR / payroll master | Employee ID, legal name, former names, home address, phone, personal email, bank account (salary), tax ID, hire/term dates, department, manager | Include **terminated** staff and, where lawful, dependents or emergency contacts |
| Vendor master | Vendor ID, legal name, DBA/trade name, address(es), phone, email, bank account(s), tax ID, creation date, created-by, approved-by, status | Keep **change history** (audit log), not just current values |
| Accounts payable (AP) | Invoice ID, date, amount, GL account, approver, PO, payment ID | Needed to quantify exposure and test approval segregation |
| Procurement / sourcing | RFQ lists, bid evaluators, sole-source justifications | Detects bid rigging and favoured vendors |
| Bank / payment files | Beneficiary account, payment reference, bank name | Reveals accounts reused across payee types |
| Expense / T&E | Employee reimbursement accounts, merchant names | Employee-as-merchant overlap |
| Conflict-of-interest (COI) declarations | Disclosed related parties | Used for **suppression** and for finding undisclosed ones |
| External data | Corporate registries, beneficial ownership, sanctions/PEP lists, domain WHOIS, address validation | Adds ownership and officer-name matching |
| System logs | Vendor portal IP/device, user login, timestamps | Behavioural link: same IP or device created vendor and employee session |

---

### End-to-End Pipeline

```mermaid
flowchart TD
    A["Extract and snapshot: HR master, vendor master, AP, bank files"] --> B["Validate completeness: record counts, control totals, hash of extracts"]
    B --> C["Profile data quality: nulls, formats, duplicates, placeholders"]
    C --> D["Standardize: names, addresses, phones, IDs, legal suffixes"]
    D --> E["Candidate generation: exact keys plus blocking for fuzzy keys"]
    E --> F["Pairwise comparison: deterministic rules, fuzzy similarity, phonetic"]
    F --> G["Scoring: weighted points or Fellegi-Sunter log-odds"]
    G --> H["Clustering: connected components, graph link analysis"]
    H --> I["Enrich with transactions: approvals, amounts, thresholds, timing"]
    I --> J["Risk tiering and triage queue"]
    J --> K["Investigation: analyst review, COI check, document evidence"]
    K --> L["Disposition and feedback: tune thresholds, suppression list"]
    L --> C
```

---

### Data Preparation and Standardization

Matching quality is dominated by preprocessing. Most missed matches come from format differences, not from weak algorithms.

**Normalization rules**

| Field | Rule | Example |
| --- | --- | --- |
| Names | Lowercase, strip accents and punctuation, collapse whitespace; keep a token list; handle `Last, First` ordering | `Dela Cruz, María` becomes `dela cruz maria` |
| Company names | Remove legal suffixes (Inc, LLC, Ltd, Corp, GmbH, S.A., Pte) and stopwords for a *match key*; keep the original for display | `MLS Consulting Services LLC` becomes `mls consulting services` |
| Addresses | Standardize street types, unit designators, directionals; remove punctuation; ideally geocode or use a postal address validation service | `42 Maple Avenue, Apt 5` and `42 Maple Ave Ste 5` both become `42 maple ave unit 5` |
| Phones | Digits only; take the last 10 (or national significant number); drop obvious placeholders (`0000000000`) | `(555) 010-2233` becomes `5550102233` |
| Bank accounts | Digits only; handle IBAN formatting and check digits; compare account plus routing/SWIFT | `0044-5566-7788` becomes `004455667788` |
| Tax IDs | Digits only; validate length and checksum where defined | `123-45-6789` becomes `123456789` |
| Emails | Lowercase; separate local part and domain; flag free-mail vs. corporate domains | `Maria.Santos@Mail.example` becomes `maria.santos@mail.example` |

**Hygiene steps**

1. **Remove placeholders and junk values.** Examples are `N/A`, `TBD`, `999999999`, and `unknown`. Matching on junk creates false positives.
2. **Build exclusion lists** for shared or generic values: company headquarters address, payroll provider bank account, registered-agent addresses, post office boxes, and common free-mail domains.
3. **Protect sensitive identifiers.** Compare tax IDs and bank accounts using salted keyed hashes (for example HMAC-SHA-256) so analysts see match flags without raw values until a case is opened.
4. **Preserve originals.** Keep both raw and normalized columns for auditability.

---

### Matching Techniques

#### Tier 1: Deterministic (Exact) Matching

Join on normalized identifiers. These produce the highest-confidence leads.

| Priority | Match on | Interpretation |
| --- | --- | --- |
| 1 | Bank account (employee salary or reimbursement account equals vendor remittance account) | Very strong; rarely innocent |
| 2 | Tax ID (employee SSN/TIN equals vendor tax ID, common for sole proprietors) | Very strong |
| 3 | Address (normalized, excluding PO boxes and exclusion list) | Strong for residential addresses |
| 4 | Phone | Moderate to strong |
| 5 | Email (exact, or employee personal email domain equals vendor email) | Moderate to strong |

#### Tier 2: Fuzzy and Phonetic Matching

Used for names and addresses that are close but not identical.

- **Edit distance (Levenshtein):** counts insertions, deletions, and substitutions.
- **Jaro-Winkler:** favors a shared prefix; effective for short personal names.
- **Token-based ratios** (token sort, token set, partial): handle reordering (`Santos Maria` vs. `Maria Santos`) and extra words.
- **N-gram similarity** (character bigrams or trigrams, TF-IDF cosine): scalable for company names.
- **Phonetic encodings** (Soundex, Metaphone, Double Metaphone): catch spelling variants (`Reyes`/`Reyez`). They are language-biased and mainly designed for English-like names, so test them on your name population.
- **Nickname and transliteration tables:** `Bob`/`Robert`, `Mohammed`/`Muhammad`.

#### Tier 3: Relational and Behavioural Signals

- Shared surname plus shared address suggests a relative.
- Vendor created or modified by the same user who approves its invoices.
- Vendor registered shortly before hire, promotion into an approving role, or first invoice.
- Vendor email domain registered recently or hosted at the same IP as an employee-linked site.
- Employee as officer, director, or registered agent in corporate registries (name matching against external data).
- Vendor portal login from the same device or IP as an employee workstation or home network [Inference: IP evidence can be noisy behind shared NATs or VPNs, so corroborate before relying on it].

---

### Similarity Metrics

**Normalized Levenshtein similarity**, where $d_{lev}$ is the edit distance:

$$sim_{lev}(a,b) = 1 - \frac{d_{lev}(a,b)}{\max(|a|,|b|)}$$

**Jaro similarity**, where $m$ is the number of matching characters and $t$ is half the number of transpositions:

$$sim_J = \frac{1}{3}\left(\frac{m}{|s_1|} + \frac{m}{|s_2|} + \frac{m-t}{m}\right)$$

**Jaro-Winkler**, with common-prefix length $\ell \le 4$ and scaling factor $p$ (commonly $0.1$):

$$sim_{JW} = sim_J + \ell \cdot p \cdot (1 - sim_J)$$

**Jaccard similarity on character n-gram sets** $A$ and $B$:

$$J(A,B) = \frac{|A \cap B|}{|A \cup B|}$$

**Cosine similarity on TF-IDF vectors** $\vec{x}$ and $\vec{y}$ (down-weights common name tokens such as "services" or "trading"):

$$\cos(\vec{x},\vec{y}) = \frac{\vec{x}\cdot\vec{y}}{\lVert\vec{x}\rVert\,\lVert\vec{y}\rVert}$$



---

### Blocking: Making Matching Scalable

Comparing every employee with every vendor is a Cartesian product. With 20,000 employees and 50,000 vendors, that is $10^9$ pairs. **Blocking** restricts comparison to pairs sharing a cheap key.

| Block key | Example | Catches |
| --- | --- | --- |
| Phonetic surname code | Soundex of the surname | Spelling variants |
| First 3 characters of normalized name | `san` | Typos late in the string |
| Postal code plus street number | `55501 | 42` |
| Name token (alphabetic, length ≥ 3) | `santos` | Individual's name embedded in a company name |
| Sorted-neighbourhood window | Records sorted by a key, compared within a window of $w$ | Typos in the first characters |

Evaluate blocking with two measures. Let $C$ be the candidate pairs, $M$ the true matches, $E$ the employees, and $V$ the vendors:

$$\text{Reduction Ratio} = 1 - \frac{|C|}{|E|\cdot|V|} \qquad \text{Pair Completeness} = \frac{|C \cap M|}{|M|}$$

Use **multiple blocking passes** with different keys and take the union. This preserves recall when one key is corrupted.

---

### Probabilistic Matching (Fellegi-Sunter)

The Fellegi-Sunter model scores a pair by comparing how likely the observed agreement pattern is among true matches versus non-matches.

For each field $k$, define:

- $m_k = P(\text{field } k \text{ agrees} \mid \text{true match})$
- $u_k = P(\text{field } k \text{ agrees} \mid \text{non-match})$

The weight contributed by an agreement or disagreement is:

$$w_k^{agree} = \log_2\frac{m_k}{u_k} \qquad w_k^{disagree} = \log_2\frac{1-m_k}{1-u_k}$$

The total pair score is $W = \sum_k w_k$. Two thresholds divide outcomes: $W \ge T_{upper}$ is a link, $W \le T_{lower}$ is a non-link, and anything between goes to **clerical (analyst) review**.

**Illustrative parameters** (assumptions for demonstration, not empirical values):

| Field | $m$ | $u$ | Agreement weight |
| --- | --- | --- | --- |
| Bank account | 0.90 | 0.0001 | $\log_2(9000) \approx 13.1$ |
| Address | 0.60 | 0.002 | $\log_2(300) \approx 8.2$ |
| Surname | 0.80 | 0.01 | $\log_2(80) \approx 6.3$ |

Rare agreement (low $u$) carries high weight. This is why a shared common surname is weak evidence while a shared bank account is strong. In practice, estimate $m$ and $u$ with the Expectation-Maximization algorithm or from labeled pairs. Frequency-based adjustments (for example, giving `Smith` a lower weight than `Zielinski`) improve precision.

---

### Entity Resolution: Clustering and Graph Analysis

Pairwise matches must be assembled into **entities**.

1. **Build a graph.** Nodes are employee records, vendor records, and optionally attribute values (bank account, address, phone). Edges are match signals.
2. **Find connected components.** Each component is a candidate entity cluster or related-party network.
3. **Guard against chaining.** Transitive closure can link unrelated records through one shared weak attribute (for example a generic address). Mitigate by requiring a minimum edge score, excluding hub attributes, or using community detection or correlation clustering instead of plain components.
4. **Create a canonical record ("golden record").** Apply survivorship rules, such as the most recent address from the most trusted source, while preserving every source record and its lineage.
5. **Support merge and unmerge.** Cluster assignments must be reversible and logged.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" aria-labelledby="t d">
<title id="t">Employee to Vendor Link Graph (svg_diagram)</title>
<desc id="d">Employee E1001 connects to vendor V9001 through shared bank account, phone, and address nodes, and to vendor V9002 through a weak name-only link.</desc>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Employee to Vendor Link Graph (svg_diagram)</text>
<line x1="170" y1="190" x2="330" y2="95" stroke="#c0392b" stroke-width="3" />
<line x1="170" y1="190" x2="330" y2="190" stroke="#c0392b" stroke-width="3" />
<line x1="170" y1="190" x2="330" y2="285" stroke="#c0392b" stroke-width="3" />
<line x1="450" y1="95" x2="590" y2="165" stroke="#c0392b" stroke-width="3" />
<line x1="450" y1="190" x2="590" y2="190" stroke="#c0392b" stroke-width="3" />
<line x1="450" y1="285" x2="590" y2="215" stroke="#c0392b" stroke-width="3" />
<line x1="170" y1="215" x2="590" y2="335" stroke="#7f8c8d" stroke-width="2" stroke-dasharray="8 6" />
<rect x="30" y="160" width="140" height="60" rx="8" fill="#d6eaf8" stroke="#1b4f72" stroke-width="2" />
<text x="100" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Employee E1001</text>
<text x="100" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Maria L. Santos</text>
<ellipse cx="390" cy="95" rx="60" ry="28" fill="#fdebd0" stroke="#935116" stroke-width="2" />
<text x="390" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Bank account</text>
<text x="390" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">...7788</text>
<ellipse cx="390" cy="190" rx="60" ry="28" fill="#fdebd0" stroke="#935116" stroke-width="2" />
<text x="390" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Phone</text>
<text x="390" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">5550102233</text>
<ellipse cx="390" cy="285" rx="60" ry="28" fill="#fdebd0" stroke="#935116" stroke-width="2" />
<text x="390" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Address</text>
<text x="390" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">42 maple ave unit 5</text>
<rect x="590" y="160" width="150" height="60" rx="8" fill="#fadbd8" stroke="#922b21" stroke-width="2" />
<text x="665" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Vendor V9001</text>
<text x="665" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">MLS Consulting Services</text>
<rect x="590" y="310" width="150" height="50" rx="8" fill="#f2f3f4" stroke="#7f8c8d" stroke-width="2" />
<text x="665" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Vendor V9002</text>
<text x="665" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Santos Maria Consulting</text>
<text x="380" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555" transform="rotate(18 380 262)">name-only (weak)</text>
<text x="30" y="365" font-family="Arial, sans-serif" font-size="11" fill="#555555">Solid red = strong non-name identifiers; dashed grey = weak name similarity only.</text>
</svg>

---

### Scoring and Risk Prioritization

Combine match evidence with transactional context.

**Match confidence score** (additive points, configurable):

| Signal | Points |
| --- | --- |
| Bank account match | 60 |
| Tax ID match | 60 |
| Address match (not on exclusion list) | 20 |
| Email match | 20 |
| Phone match | 15 |
| Fuzzy name match | $0.2 \times$ name similarity (max 20) |

The total is capped at 100.

**Tiers:** Critical ≥ 80; High 50–79; Medium 25–49; Low < 25. Name-only matches rarely exceed Low by design.

**Exposure and behavior modifiers** (from AP data), used to rank within a tier:

- Total and recent paid amount to the matched vendor.
- The employee approved, entered, or released those payments (segregation-of-duties violation).
- Invoices clustered just under approval limits (for example, under $10,000).
- Vendor created shortly before first payment, or by the matched employee.
- Sole-source awards or no competitive bids.
- Vendor not in any approved COI disclosure.

---

### Practical Implementation (Python)

Install dependencies (library behavior may vary by version): `pip install pandas rapidfuzz jellyfish networkx`

```python
import re
import unicodedata
import pandas as pd
import jellyfish
import networkx as nx
from rapidfuzz import fuzz

# ---------- 1. Normalization ----------
LEGAL_SUFFIXES = {"inc", "incorporated", "llc", "ltd", "limited", "corp",
                  "corporation", "co", "company", "plc", "gmbh", "sa",
                  "pte", "llp", "lp"}
ADDR_MAP = {"street": "st", "avenue": "ave", "road": "rd", "boulevard": "blvd",
            "drive": "dr", "suite": "unit", "ste": "unit",
            "apartment": "unit", "apt": "unit"}
PLACEHOLDERS = {"", "na", "n a", "tbd", "unknown", "none"}

def strip_accents(s: str) -> str:
    return "".join(c for c in unicodedata.normalize("NFKD", s)
                   if not unicodedata.combining(c))

def norm_text(s) -> str:
    if pd.isna(s):
        return ""
    s = strip_accents(str(s)).lower()
    s = re.sub(r"[^a-z0-9\s]", " ", s)
    s = re.sub(r"\s+", " ", s).strip()
    return "" if s in PLACEHOLDERS else s

def norm_vendor_name(s) -> str:
    tokens = [t for t in norm_text(s).split() if t not in LEGAL_SUFFIXES]
    return " ".join(tokens)

def norm_address(s) -> str:
    s = norm_text(s)
    if re.search(r"\bp o box\b|\bpo box\b|\bpobox\b", s):
        return ""  # exclude PO boxes: shared and low-signal
    return " ".join(ADDR_MAP.get(t, t) for t in s.split())

def norm_digits(s, min_len=6) -> str:
    if pd.isna(s):
        return ""
    d = re.sub(r"\D", "", str(s))
    if len(set(d)) <= 1:          # all same digit = placeholder
        return ""
    return d if len(d) >= min_len else ""

def norm_phone(s) -> str:
    d = norm_digits(s, min_len=7)
    return d[-10:] if d else ""

def norm_email(s) -> str:
    return "" if pd.isna(s) else str(s).strip().lower()

def prep_employees(df):
    o = df.copy()
    o["full_name_norm"] = o["full_name"].map(norm_text)
    o["surname_norm"] = o["surname"].map(norm_text)
    o["address_n"] = o["address"].map(norm_address)
    o["phone_n"] = o["phone"].map(norm_phone)
    o["bank_n"] = o["bank_account"].map(norm_digits)
    o["tax_n"] = o["tax_id"].map(norm_digits)
    o["email_n"] = o["email"].map(norm_email)
    return o

def prep_vendors(df):
    o = df.copy()
    o["vendor_name_norm"] = o["vendor_name"].map(norm_vendor_name)
    o["address_n"] = o["address"].map(norm_address)
    o["phone_n"] = o["phone"].map(norm_phone)
    o["bank_n"] = o["bank_account"].map(norm_digits)
    o["tax_n"] = o["tax_id"].map(norm_digits)
    o["email_n"] = o["email"].map(norm_email)
    return o

# ---------- 2. Candidate generation and comparison ----------
def exact_matches(emp, ven, col, label):
    left = emp.loc[emp[col] != "", ["emp_id", col]].rename(columns={col: "k"})
    right = ven.loc[ven[col] != "", ["vendor_id", col]].rename(columns={col: "k"})
    m = left.merge(right, on="k")
    m["signal"] = label
    return m[["emp_id", "vendor_id", "signal"]]

def name_matches(emp, ven, threshold=88):
    e = emp.loc[emp["surname_norm"].str.len() >= 3,
                ["emp_id", "full_name_norm", "surname_norm"]].copy()
    e["blk"] = e["surname_norm"].map(lambda s: jellyfish.soundex(s.split()[-1]))

    v = ven[["vendor_id", "vendor_name_norm"]].copy()
    v["tok"] = v["vendor_name_norm"].map(
        lambda s: [t for t in s.split() if t.isalpha() and len(t) >= 3])
    v = v.explode("tok").dropna(subset=["tok"])
    v["blk"] = v["tok"].map(jellyfish.soundex)
    v = v.drop(columns="tok").drop_duplicates()

    cand = e.merge(v, on="blk")                       # blocked candidate pairs
    cand["name_score"] = [fuzz.token_set_ratio(a, b) for a, b in
                          zip(cand["full_name_norm"], cand["vendor_name_norm"])]
    hits = cand[cand["name_score"] >= threshold].copy()
    hits["signal"] = "name"
    return hits[["emp_id", "vendor_id", "signal", "name_score"]]

# ---------- 3. Scoring ----------
WEIGHTS = {"bank_account": 60, "tax_id": 60, "address": 20,
           "email": 20, "phone": 15}

def risk_score(row) -> int:
    pts = sum(WEIGHTS.get(s, 0) for s in row["signals"])
    if "name" in row["signals"]:
        pts += round(0.2 * row["name_score"])
    return min(pts, 100)

def tier(score: int) -> str:
    return ("Critical" if score >= 80 else "High" if score >= 50
            else "Medium" if score >= 25 else "Low")

def run_matching(emp_raw, ven_raw):
    emp, ven = prep_employees(emp_raw), prep_vendors(ven_raw)
    parts = [
        exact_matches(emp, ven, "bank_n", "bank_account"),
        exact_matches(emp, ven, "tax_n", "tax_id"),
        exact_matches(emp, ven, "address_n", "address"),
        exact_matches(emp, ven, "phone_n", "phone"),
        exact_matches(emp, ven, "email_n", "email"),
        name_matches(emp, ven),
    ]
    pairs = pd.concat(parts, ignore_index=True)
    agg = (pairs.groupby(["emp_id", "vendor_id"])
                .agg(signals=("signal", lambda s: sorted(set(s))),
                     name_score=("name_score", "max"))
                .reset_index())
    agg["risk_score"] = agg.apply(risk_score, axis=1)
    agg["tier"] = agg["risk_score"].map(tier)
    return emp, ven, agg.sort_values("risk_score", ascending=False)

# ---------- 4. Graph clustering ----------
def build_clusters(agg, ven):
    G = nx.Graph()
    for r in agg.itertuples():
        G.add_edge(f"E:{r.emp_id}", f"V:{r.vendor_id}", score=r.risk_score)
    # vendor-to-vendor links through shared strong attributes
    for col in ["bank_n", "tax_n", "phone_n", "address_n"]:
        for _, grp in ven[ven[col] != ""].groupby(col):
            ids = grp["vendor_id"].tolist()
            for a, b in zip(ids, ids[1:]):
                G.add_edge(f"V:{a}", f"V:{b}", score=0, via=col)
    return [sorted(c) for c in nx.connected_components(G)]

# ---------- 5. Sample run (synthetic data) ----------
employees = pd.DataFrame([
    ["E1001", "Maria L. Santos", "Santos", "42 Maple Avenue, Apt 5",
     "(555) 010-2233", "0044-5566-7788", "111-22-3333", "maria.s@mail.example"],
    ["E1002", "John Peters", "Peters", "9 Harbor Road",
     "555-010-9911", "0099-0011-2233", "222-33-4444", "jpeters@mail.example"],
    ["E1003", "Daniel Reyes", "Reyes", "77 Pine Street",
     "555-010-4455", "0012-3456-7890", "123-45-6789", "dreyes@mail.example"],
], columns=["emp_id", "full_name", "surname", "address", "phone",
            "bank_account", "tax_id", "email"])

vendors = pd.DataFrame([
    ["V9001", "MLS Consulting Services LLC", "42 Maple Ave Ste 5",
     "555-010-2233", "004455667788", "98-7654321", "billing@mls.example"],
    ["V9002", "Santos Maria Consulting", "500 Commerce Way",
     "555-010-7777", "0055-1111-2222", "98-1111111", "info@smc.example"],
    ["V9003", "J. Peters Trading", "21 Dock Lane",
     "555-010-8888", "009900112233", "98-2222222", "jp@trading.example"],
    ["V9004", "Acme Office Supplies Inc", "100 Industrial Drive",
     "555-010-3030", "0077-8888-9999", "98-3333333", "ar@acme.example"],
    ["V9005", "Daniel Reyes", "310 Cedar Court",
     "555-010-6060", "0066-5544-3322", "123456789", "dr@reyes.example"],
], columns=["vendor_id", "vendor_name", "address", "phone",
            "bank_account", "tax_id", "email"])

emp, ven, results = run_matching(employees, vendors)
print(results.to_string(index=False))
print(build_clusters(results, ven))
```

**Output**

Illustrative result for the synthetic data above. Exact similarity values and row ordering of ties can vary with library versions.

| emp_id | vendor_id | signals | name_score | risk_score | tier |
| --- | --- | --- | --- | --- | --- |
| E1001 | V9001 | address, bank_account, phone | n/a | 95 | Critical |
| E1003 | V9005 | name, tax_id | 100 | 80 | Critical |
| E1002 | V9003 | bank_account | n/a | 60 | High |
| E1001 | V9002 | name | ~92 | 18 | Low |

Reading the results:

- **E1001 / V9001:** three independent non-name identifiers match even though the names share nothing. This is the classic shell-company footprint and would be missed by a name-only comparison.
- **E1003 / V9005:** the tax ID and the name both match, which is consistent with a sole-proprietor vendor who is also an employee.
- **E1002 / V9003:** a shared bank account alone is severe enough for the High tier, even though name similarity (~70) falls below the 88 threshold.
- **E1001 / V9002:** a reordered name with no other corroboration. It stays Low and is reviewed only if capacity allows.

---

### Practical Implementation (SQL)

PostgreSQL-style syntax. Function names vary by database platform.

```sql
-- Normalize identifiers once, materialize for reuse
CREATE TEMP TABLE e_norm AS
SELECT emp_id,
       REGEXP_REPLACE(bank_account, '[^0-9]', '', 'g') AS bank_n,
       REGEXP_REPLACE(tax_id,       '[^0-9]', '', 'g') AS tax_n,
       RIGHT(REGEXP_REPLACE(phone,  '[^0-9]', '', 'g'), 10) AS phone_n,
       LOWER(TRIM(email)) AS email_n
FROM hr_employee;

CREATE TEMP TABLE v_norm AS
SELECT vendor_id,
       REGEXP_REPLACE(bank_account, '[^0-9]', '', 'g') AS bank_n,
       REGEXP_REPLACE(tax_id,       '[^0-9]', '', 'g') AS tax_n,
       RIGHT(REGEXP_REPLACE(phone,  '[^0-9]', '', 'g'), 10) AS phone_n,
       LOWER(TRIM(email)) AS email_n
FROM vendor_master;

-- Deterministic matches with a signal label
SELECT e.emp_id, v.vendor_id, 'bank_account' AS signal
FROM e_norm e JOIN v_norm v ON e.bank_n = v.bank_n
WHERE e.bank_n <> '' AND LENGTH(e.bank_n) >= 6
UNION ALL
SELECT e.emp_id, v.vendor_id, 'tax_id'
FROM e_norm e JOIN v_norm v ON e.tax_n = v.tax_n
WHERE e.tax_n <> '' AND LENGTH(e.tax_n) >= 6;

-- Fuzzy name candidate search using the pg_trgm extension
-- (requires: CREATE EXTENSION pg_trgm;)
SELECT e.emp_id, v.vendor_id,
       similarity(e.full_name_norm, v.vendor_name_norm) AS trigram_sim
FROM e_names e
JOIN v_names v ON e.full_name_norm % v.vendor_name_norm   -- trigram index
WHERE similarity(e.full_name_norm, v.vendor_name_norm) >= 0.5;

-- Context test: payments to matched vendors approved by the matched employee
SELECT m.emp_id, m.vendor_id,
       COUNT(*)           AS invoices,
       SUM(p.amount)      AS total_paid,
       SUM(CASE WHEN p.approved_by = m.emp_id THEN p.amount ELSE 0 END)
                          AS paid_on_own_approval
FROM match_results m
JOIN ap_payments p ON p.vendor_id = m.vendor_id
GROUP BY m.emp_id, m.vendor_id
ORDER BY paid_on_own_approval DESC;
```

---

### Evaluating Matching Performance

Without ground truth, report quality honestly through sampling and seeding.

$$\text{Precision} = \frac{TP}{TP+FP} \qquad \text{Recall} = \frac{TP}{TP+FN} \qquad F_1 = \frac{2PR}{P+R}$$

| Technique | How it works |
| --- | --- |
| **Seeded test records** | Insert known synthetic employee/vendor pairs with controlled corruption (typos, reordered names, formatting differences) into a test copy; measure recall |
| **Stratified clerical review** | Analysts label a random sample from each score band; estimate precision per band |
| **Precision at k** | Share of the top $k$ ranked alerts that are confirmed; guides how deep the team can work the queue |
| **Alert yield by signal** | Track which signals produce confirmed findings; retire or reweight weak ones |
| **Sensitivity analysis** | Re-run with different thresholds and show how alert counts change |

Recall is hard to measure in the wild because unknown matches are unknown. Seeding and cross-checking against independent sources (for example COI declarations, registries) provide partial evidence.

---

### Common Pitfalls and False Positives

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| Common-name collisions | `Garcia`, `Smith`, `Nguyen` in both lists | Frequency (IDF) weighting; require a second signal |
| Short-name or subset inflation | Token-set ratios return 100 when one name is a subset of the other | Minimum token length; require full surname plus a given-name or initial match |
| Shared generic addresses | Corporate HQ, virtual offices, registered agents, PO boxes, co-working spaces | Exclusion lists; count how many unrelated entities share the value and down-weight hubs |
| Disclosed relationships | Approved related-party vendors | Suppression list tied to COI declarations with expiry dates |
| Transitive chaining | One weak edge merges two unrelated clusters | Minimum edge score; hub exclusion; community detection |
| Placeholder values | `0000000`, `N/A`, a default bank account | Placeholder filters and frequency checks |
| Name changes | Marriage, legal change, trade names (DBA) | Maintain alias and former-name fields; match on stable identifiers |
| Transliteration and scripts | Non-Latin names, varying romanization | Normalize with Unicode; use language-aware phonetics and alias tables |
| Stale data | Current-only snapshots miss historical overlaps | Match against history tables and terminated employees |
| Overconfidence in scores | Treating a score as a finding | Always corroborate with transaction context and documentary evidence |

---

### Investigation Workflow and Evidence Handling

1. **Triage** by tier and exposure. Review Critical and High alerts first.
2. **Validate identifiers** against source documents: vendor onboarding forms, W-9 or equivalent, bank letters, contracts.
3. **Check disclosures:** COI declarations, related-party registers, and procurement conflict forms.
4. **Test transactions:** approvals, segregation of duties, pricing versus market, deliverables received, duplicate or split invoices.
5. **Corroborate externally:** corporate registry (officers, incorporation date), beneficial ownership, domain registration, site visit or confirmation by independent third parties.
6. **Document:** extract date, source system, record counts and hashes, query text, parameters, software versions, and analyst dispositions. Keep a defensible audit trail.
7. **Escalate** through legal counsel before interviews or any action against an employee. Follow counsel's direction on privilege and evidence preservation.
8. **Feed back:** label outcomes and update thresholds, weights, and suppression lists.

**Legal, privacy, and ethical considerations**

- Employee tax IDs, bank details, and home addresses are personal data. Confirm legal basis, proportionality, notice requirements, and cross-border transfer rules under applicable data protection law (for example GDPR or local equivalents), and involve legal and privacy officers before launching.
- Restrict access by role, mask raw identifiers, and log all queries.
- Use matching outputs as investigative leads. Employment decisions should rest on corroborated evidence and proper process.
- Accounting and audit standards require consideration of fraud risk and management override, for example ISA 240 and PCAOB AS 2110 and AS 2401. Matching can support those procedures but does not replace professional judgment.

---

### Preventive and Continuous Monitoring Controls

| Control | Description |
| --- | --- |
| Pre-onboarding screening | Run every new vendor and every changed bank account against the HR master before first payment |
| Periodic full re-matching | Scheduled (for example monthly or quarterly) comparison including terminated employees |
| Segregation of duties | Different people create vendors, approve vendors, enter invoices, and release payments |
| Bank account change verification | Call-back to independently sourced contact numbers |
| COI attestation | Annual and event-driven employee declarations, compared to procurement data |
| Vendor master audit logging | Immutable change history with user, timestamp, and old/new values |
| Analytics dashboards | Alert counts, aging, dispositions, and false-positive rates for management oversight |

---

**Conclusion**

Employee-to-vendor matching works best as a layered approach. Careful standardization comes first. Deterministic joins on bank account, tax ID, address, and phone follow, supplemented by fuzzy and phonetic name matching through blocked candidate generation. Probabilistic or point-based scoring ranks the results, and graph clustering exposes related-party networks. Transaction context turns raw matches into prioritized leads. Strong governance (documented parameters, validated data completeness, privacy safeguards, and measured precision and recall) is what makes the output defensible in an audit or legal proceeding.

**Related Topics**

- Benford's Law and digit analysis for invoice populations
- Duplicate payment and split-invoice detection
- Vendor master data quality and golden-record management
- Link analysis and network graph visualization for fraud rings
- Procurement fraud analytics: bid rigging and sole-source patterns
- Segregation-of-duties and access-rights conflict analytics
- Machine-learning entity resolution (supervised pair classifiers, active learning, embeddings)
- Beneficial ownership and corporate registry analysis
- Related-party transaction disclosure and testing
- Digital evidence preservation and chain of custody for analytics work