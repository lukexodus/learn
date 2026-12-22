## Falsified Confirmations and Forged Third Party Documents


### Overview and Definition

**Falsified confirmations** are replies to audit or verification requests (bank, customer, supplier, lender, custodian, legal counsel, insurer) that have been fabricated, altered, intercepted, or procured through collusion, so that they misrepresent the true balance, term, or existence of an asset, liability, or transaction. **Forged third-party documents** are fabricated or altered records that purport to originate outside the reporting entity, such as bank statements, customer purchase orders, shipping documents, warehouse receipts, contracts, and tax or regulatory certificates.

Both schemes attack the same control premise: evidence from an independent external source is more reliable than evidence generated inside the entity. A fraudster who can counterfeit the external source defeats the strongest evidence class an auditor or investigator normally relies on.

**Key Points**

- These schemes are used to support fictitious assets (cash, receivables, inventory, investments) and to conceal liabilities (side loans, guarantees, related-party debt).
- They are almost always paired with a reporting-level fraud such as fictitious revenue or overstated cash, and are the mechanism that sustains it through audit.
- They succeed mainly through **loss of control over the confirmation channel**, not through sophisticated forgery.
- Detection depends on channel control, independent sourcing of contact details, document forensics, and analytics that test whether the reported numbers are economically plausible.
- Auditing standards permit auditors to accept documents as genuine unless they have reason to believe otherwise, but require further investigation when conditions indicate a document may not be authentic.

---

### Why Third-Party Evidence Matters

Audit evidence is generally ranked by reliability. Evidence obtained directly from independent external sources ranks above evidence obtained indirectly, and both rank above evidence generated internally. Confirmations are the primary way to obtain evidence of existence for cash, receivables, and debt. Forensic examiners should treat this ranking as the attack surface: every step where management can touch the request, the address, the response, or the confirming party downgrades reliability.

| Evidence Source | Typical Reliability | How Fraud Degrades It |
| --- | --- | --- |
| Direct bank or customer reply to auditor | High | Interception, spoofed sender, colluding confirmer |
| Reply routed through management | Low to moderate | Replacement or alteration of the reply |
| Bank statement supplied by client | Low to moderate | Alteration or fabrication |
| Customer PO, contract, or shipping document in client files | Moderate to low | Fabrication, backdating, collusive counterparties |
| Online banking observed by auditor | High if session controlled | Spoofed or cloned portal, staged screen sharing |
| Management representation | Lowest | Self-serving by definition |

---

### Taxonomy of Techniques

| Technique | Mechanism | Typical Target |
| --- | --- | --- |
| Address or contact substitution | Management supplies a mailing address, email, or phone number that routes to a fraudster | Bank, customer, and lender confirmations |
| Interception of returned confirmations | Replies are delivered to the client, or the client volunteers to "collect and forward" | Receivables, cash |
| Spoofed or look-alike email | A domain similar to the real one, a forged display name, or a compromised mailbox | Electronic confirmations |
| Forged letterhead and signature | Scanned, cut-and-paste, or digitally recreated bank letters | Bank and trustee confirmations |
| Collusion with confirming party | An employee of the bank, customer, or affiliate signs a false reply | Customers, related parties, escrow agents |
| Fictitious third parties | Shell customers, shell banks, or sham custodians created or controlled by insiders | Revenue, cash, investments |
| Alteration of genuine documents | A real bank statement edited to change balances or remove transactions | Cash, debt |
| Fabricated source documents | Invented POs, invoices, bills of lading, delivery receipts, warehouse receipts | Revenue, inventory |
| Intermediary opacity | Funds or assets said to be held by a trustee or payment processor, so no direct confirmation from the ultimate holder | Escrow, trust, and acquiring balances |
| Staged verification | Fake inventory locations, rented sites, or script-trained "customers" for site visits and calls | Inventory, contract revenue |
| Negative confirmation exploitation | Fictitious debtors never reply because no real person receives the request | Receivables |

---

### Mechanics in Detail

#### Cash and Bank Confirmations

- The entity reports cash it does not have. Management supplies a fabricated or altered bank statement and arranges for the confirmation to be "confirmed" through an unverified channel.
- The bank confirmation may be real but incomplete: it lists only accounts the bank actually holds while the reported cash line is composed of other balances that cannot be confirmed.
- A related technique records fictitious interest income and accrued interest receivable on the nonexistent deposits so the financial statements appear internally coherent.

**Typical fraudulent entries**



```
Fictitious fixed deposits
  Dr  Cash and Bank Balances                    400,000,000
      Cr  Retained Earnings / Revenue (cumulative)              400,000,000

Fictitious interest
  Dr  Accrued Interest Receivable                20,000,000
      Cr  Interest Income                                        20,000,000
```

#### Receivables and Revenue

- Fictitious sales are recorded to shell or friendly customers. The customer "confirms" the balance through a fraud-controlled address or a colluding contact.
- Supporting documents (POs, invoices, delivery receipts, signed contracts) are fabricated to match.
- Real cash may be round-tripped through related parties to settle some receivables, so that subsequent cash receipts testing appears to pass.



```
Fictitious sale
  Dr  Accounts Receivable                        5,000,000
      Cr  Revenue                                                5,000,000

Round-tripped settlement (funds originate from an insider-controlled party)
  Dr  Cash                                       5,000,000
      Cr  Accounts Receivable                                    5,000,000
```

#### Inventory and Custody

- Warehouse receipts, third-party storage confirmations, and consignment confirmations are forged to support inventory that does not exist or is pledged elsewhere.
- Staged sites, relabeled goods, or borrowed stock are used to survive physical inspection.

#### Liability Concealment

- Side letters, guarantees, and off-book borrowings are omitted from the confirmation population or the confirming party is instructed not to disclose them.
- Lender confirmations that do not request "all arrangements, guarantees, and covenant compliance" can be accurate yet incomplete.

---

### Channel Control Failure Points

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" role="img" aria-labelledby="t2">
<title id="t2">Confirmation Channel and Interception Points (svg_diagram)</title>
<rect x="0" y="0" width="800" height="430" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222">Confirmation Channel and Interception Points (svg_diagram)</text>
<rect x="30" y="80" width="180" height="80" rx="6" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="120" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222">Auditor / Examiner</text>
<text x="120" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">Selects items, sends,</text>
<text x="120" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">receives, evaluates</text>
<rect x="590" y="80" width="180" height="80" rx="6" fill="#e9f6ea" stroke="#3f8a45" />
<text x="680" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222">Genuine Third Party</text>
<text x="680" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">Bank, customer, lender,</text>
<text x="680" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">custodian, counsel</text>
<line x1="212" y1="105" x2="588" y2="105" stroke="#2e7d32" stroke-width="2.5" marker-end="url(#ag)" />
<text x="400" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#2e7d32">Controlled path: request sent directly to independently verified address</text>
<line x1="588" y1="140" x2="212" y2="140" stroke="#2e7d32" stroke-width="2.5" marker-end="url(#ag)" />
<text x="400" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#2e7d32">Controlled path: reply returned directly to auditor</text>
<rect x="300" y="300" width="200" height="85" rx="6" fill="#fdeaea" stroke="#b33a3a" stroke-width="2" />
<text x="400" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#8a1f1f">Management / Fraudster</text>
<text x="400" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">Supplies addresses, relays mail,</text>
<text x="400" y="367" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">controls email, pressures confirmer</text>
<path d="M120 162 L120 342 L298 342" fill="none" stroke="#b33a3a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ar)" />
<text x="40" y="250" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">(A) Contact details or</text>
<text x="40" y="265" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">request handed to client</text>
<path d="M502 342 L680 342 L680 162" fill="none" stroke="#b33a3a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ar)" />
<text x="600" y="255" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">(C) Collusion or</text>
<text x="600" y="270" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">pressure on confirmer</text>
<path d="M400 298 L400 190 L214 190 L214 152" fill="none" stroke="#b33a3a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ar)" />
<text x="408" y="225" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">(B) Forged, altered, or spoofed reply</text>
<text x="408" y="240" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">returned to the auditor</text>
</svg>

```mermaid
flowchart TD
    A["Select items for confirmation (auditor)"] --> B["Source confirmer contact details independently"]
    B --> C{"Contact details match client master data?"}
    C -- "No" --> D["Investigate discrepancy and use independent details"]
    C -- "Yes" --> E["Send request directly (auditor controlled)"]
    D --> E
    E --> F{"Reply received directly from confirmer?"}
    F -- "No reply" --> G["Second request, then alternative procedures"]
    F -- "Via client or unusual channel" --> H["Treat as unreliable and re-perform via independent channel"]
    F -- "Yes" --> I{"Authenticity checks pass? headers, signer, format, call-back"}
    I -- "No" --> J["Escalate as potential fraud, preserve evidence"]
    I -- "Yes" --> K{"Reply agrees with records?"}
    K -- "No" --> L["Reconcile differences, test for cutoff, error, or fraud"]
    K -- "Yes" --> M["Corroborate with subsequent cash, shipping, and bank data"]
    G --> M
    H --> E
```

---

### Standards and Legal Framework

| Source | Relevance |
| --- | --- |
| PCAOB AS 2310 (The Auditor's Use of Confirmation) | Confirmation procedures, auditor control of requests, positive versus negative confirmations, alternative procedures for nonresponses |
| PCAOB AS 1105 (Audit Evidence) | Evidence from independent external sources is more reliable than internally generated evidence |
| ISA 505 / AU-C 505 (External Confirmations) | Auditor maintains control over selection, sending, and receipt; management refusal must be evaluated; doubts about reliability require further procedures |
| ISA 500 / AU-C 500 | Reliability of information used as audit evidence and authenticity of documents |
| ISA 240 / AU-C 240 / PCAOB AS 2401 | Fraud risk responses; further investigation if documents appear inauthentic or modified |
| ISA 315 (Revised) / PCAOB AS 2110 | Risk assessment, including fraud risk related to evidence |
| SOX §302 / §906 | Officer certification of financial statements |
| SOX §404 | Management's assessment of internal control over financial reporting |
| Exchange Act Rules 13b2-1 and 13b2-2 | Prohibit falsifying books and records and misleading auditors |
| Exchange Act Rule 10b-5 | Antifraud liability for false statements in connection with securities |
| 18 U.S.C. §1519 and §1348 | Falsification of records in federal matters and securities fraud (counsel should confirm applicability) |

Specific paragraph-level requirements are revised periodically, so cite the current version in engagement documentation. Standards also vary by jurisdiction.

**Negative confirmations** (reply only if the balance is wrong) provide weaker evidence, because silence cannot distinguish a real agreeing customer from a nonexistent one. They are generally insufficient alone when the assessed risk of material misstatement is not low.

---

### Worked Example 1: Implied Interest Yield on Reported Cash

**Scenario:** A listed company reports large cash and bank balances supported by bank confirmations that were routed through management. Reported figures:

| Item | Amount |
| --- | --- |
| Average reported cash and deposits | $800,000,000 |
| Reported interest income | $16,000,000 |
| Prevailing market deposit rate | 6.5% |
| Outstanding borrowings | $100,000,000 |
| Cost of borrowing | 9.0% |

**Step 1: Compute the implied yield.**

$$y_{\text{implied}} = \frac{\text{Interest income}}{\text{Average cash and deposits}} = \frac{16{,}000{,}000}{800{,}000{,}000} = 2.0\%$$

**Step 2: Compute the expected interest income at market rates.**

$$E[\text{Interest}] = 800{,}000{,}000 \times 0.065 = 52{,}000{,}000$$

**Step 3: Compute the unexplained shortfall.**

$$\text{Shortfall} = 52{,}000{,}000 - 16{,}000{,}000 = 36{,}000{,}000$$

**Output**

| Test | Result | Interpretation |
| --- | --- | --- |
| Implied yield vs market | 2.0% vs 6.5% | The reported balance earns roughly one-third of the expected return |
| Cash alongside high-cost debt | $800M cash, $100M debt at 9% | Economically unusual to hold idle cash while paying more to borrow |
| Confirmation route | Via management | Reliability reduced |

Each indicator alone has innocent explanations (restricted cash, non-interest-bearing accounts, timing of deposits). Together they justify re-performing the confirmation through an independent channel and tracing the deposits to bank-originated records. **Implied-yield and cash-plus-debt anomalies were among the observable patterns in the Satyam matter** (see case studies).

---

### Worked Example 2: Receivables Confirmation Outcomes

**Scenario:** Accounts receivable total $60,000,000. The examiner selects 40 balances totaling $30,000,000 (50% coverage by value) and sends direct positive confirmations.

| Outcome | Count | Value | Required Response |
| --- | --- | --- | --- |
| Agreed, received directly | 22 | $13,500,000 | Test authenticity of a subset (headers, signer) |
| Agreed, but returned through client or with unusual sender | 4 | $3,200,000 | Treat as unreliable and re-confirm independently |
| Disagreement reported | 5 | $2,100,000 | Reconcile for timing, error, or fraud |
| No reply, alternative procedures possible | 6 | $4,800,000 | Examine subsequent cash, shipping documents, and contracts |
| Returned undeliverable | 3 | $6,400,000 | Verify customer existence in registries, address validity, and cash origin |

The 13 balances in the last three rows plus the 4 unreliable agreed replies deserve priority, as nondelivery and unusual channels are common signatures of fictitious debtors. If the 3 undeliverable items ($6,400,000) prove to be fictitious, the amount is a known misstatement and also a fraud indicator whose implications extend beyond the amount: it affects the reliability of management representations, the unsampled population, and other assertions.

For error (not fraud) evaluation, a ratio projection of sampled exceptions can be used:

$$\text{Projected misstatement} = \frac{\text{Sample misstatement}}{\text{Sample value}} \times \text{Population value}$$

For example, $1.2M of misstatement in a $30M sample projects to $\frac{1.2}{30} \times 60 = 2.4$ (in millions) over a $60M population. **Statistical projection is not an appropriate way to dismiss fraud**: any intentional misstatement is a qualitative matter and normally requires expanded procedures regardless of amount.

---

### Case Studies

Figures below are approximate and drawn from public regulatory, court, and investigative records. Confirm details against primary sources before using them in a report.

**ZZZZ Best (1986-1987)**

- A carpet-cleaning company reported large revenues from fictitious insurance-restoration contracts.
- Forged contracts, bogus third-party documents, and staged site visits were used to deceive the auditor.
- Lessons: documents supplied by the client are not independent evidence, and site visits must be unannounced and controlled by the examiner.

**Parmalat (2003)**

- A bank balance of approximately €3.95 billion (about $4.9 billion) at a Cayman subsidiary was reported as held at a major U.S. bank.
- The confirmation supporting the balance was reportedly forged using document manipulation and fax transmission, and the bank denied the account existed.
- Lessons: confirmation received through a non-direct channel, together with a high balance and an offshore subsidiary, should have triggered independent verification of the document and the channel.

**Satyam Computer Services (2009)**

- Management confessed to overstating cash and bank balances by roughly ₹5,000 crore (around $1 billion) and to inflating revenue and fictitious receivables.
- Bank statements and fixed deposit documents were reportedly forged, and the interest income on the reported balances did not correspond to the reported cash level.
- Regulators alleged the audit process did not retain adequate control over how confirmations were obtained.
- Lessons: the implied-yield test, cash held alongside borrowings, and channel control are practical detection tools.

**Wirecard (2020)**

- The company disclosed that approximately €1.9 billion of balances said to be held in escrow or trust arrangements could not be verified, and Philippine banks stated that documents presented as confirmations were not genuine.
- A significant part of the balances were purportedly held through trustees rather than directly by banks, which increased reliance on intermediaries.
- Lessons: balances held via third-party intermediaries require direct confirmation from the ultimate custodian and independent access to bank records, and consistent trustee confirmations are not a substitute.

**Key Points**

- Each case combined a large, hard-to-verify balance with a compromised confirmation channel.
- In several matters, the amount was large relative to total assets and was not corroborated by cash flow or earnings patterns.

---

### Red Flags and Fraud Indicators

**Confirmation channel indicators**

| Indicator | Rationale |
| --- | --- |
| Client insists on mailing, collecting, or "assisting" with confirmations | Control of the channel |
| Confirmer address, email, or fax differs from independent sources | Redirected route |
| Confirmation returned from a free-mail domain or a look-alike domain | Spoofing |
| Reply not on expected letterhead or from an unexpected branch or officer | Forgery or collusion |
| Identical wording, fonts, or formatting across supposedly different confirmers | Same author |
| Replies received unusually quickly or all at once | Prepared in advance |
| Fax or photocopy where original was requested, with fax header missing or inconsistent | Document manipulation |
| Confirmer's signer is not on the authorized signer list | Unauthorized or fictitious signatory |
| Reply lists only a subset of accounts, or contains reservations | Incomplete disclosure |

**Document-level indicators**

- Bank statements with inconsistent fonts, misaligned figures, edited PDF structure, or running balances that do not recompute.
- Statement balances that agree exactly with the ledger every period, with no reconciling items.
- Documents with creation or modification dates after their stated issue dates, or created in consumer editing software.
- Sequential gaps or irregular numbering in invoices, POs, or delivery documents.
- Signed delivery receipts with identical handwriting or signatures across unrelated customers.
- IBAN or account identifiers that fail checksum validation or whose bank code does not match the stated bank.

**Contextual indicators**

- Large balances with a counterparty in a secrecy jurisdiction, or held through a trustee, escrow agent, or affiliate.
- Customers without a web presence, registry record, or physical premises, or sharing addresses, phone numbers, or bank accounts with insiders.
- Cash balances that earn less than market returns or coexist with expensive debt.
- Receivables with weak subsequent cash collection, or settlement only from third parties unrelated to the customer.
- Management resistance to auditor contact with third parties, or restricted access to banks, customers, or custodians.
- Revenue growth not supported by cash flow, tax filings, VAT or sales tax data, or logistics records.

---

### Forensic Detection Methodology

#### Step 1: Establish Control of the Channel

1. Select confirmation items and define the population, including nil balances, closed accounts, and off-balance-sheet arrangements.
2. Source every confirmer's contact details from independent references (bank switchboard, public registry, the confirmer's own website, prior independent correspondence) and reconcile them to client master data.
3. Send requests directly, and instruct replies to return directly to the examiner.
4. Log request date, method, address, reply date, reply method, sender, and signer for every item.
5. If an electronic confirmation platform is used, verify the platform's authentication of the responding institution. Behavior and assurance levels vary by provider and region.

#### Step 2: Authenticate the Reply

- Call back using a number obtained independently, and speak with a person other than the signer when possible.
- Validate the signer's authority against the bank's authorized signatory list or the customer's corporate records.
- Compare layout, wording, and format against genuine items obtained directly from the same institution.
- Analyze email headers and authentication results (see the code example below).
- Analyze document metadata and structure for evidence of editing.

#### Step 3: Corroborate With Independent Data

| Assertion | Independent Corroboration |
| --- | --- |
| Cash exists | Observed online banking access under examiner control; direct bank statement downloads; central bank or regulator records; interest and fee reasonableness |
| Receivable exists | Subsequent cash receipts traced to the payor's own bank account; shipping and logistics data (carrier tracking, port or customs records); customer registry and tax filings |
| Revenue occurred | Delivery evidence from third-party carriers, customer usage logs, VAT or sales tax returns, inbound customer payments |
| Inventory exists | Examiner-controlled physical counts; warehouse operator confirmations obtained directly; third-party storage inspections |
| Debt is complete | Lender confirmations requesting all arrangements; credit bureau and registry searches; legal charge registries; bank loan-level data |
| Investments exist | Confirmation from the ultimate custodian or central depository, not only from an intermediary |

#### Step 4: Analytics

Combine analytics that test economic plausibility with those that test document and channel patterns.

$$\text{Implied yield} = \frac{\text{Interest income}}{\text{Average cash and deposits}}$$



$$\text{DSO} = \frac{\text{Average accounts receivable}}{\text{Revenue}} \times \text{Days in period}$$



$$\text{Confirmation coverage} = \frac{\text{Value of balances reliably confirmed or alternatively verified}}{\text{Total population value}}$$

Additional tests:

- Cash flow to earnings: sustained profit with weak operating cash flow suggests unsupported revenue or cash.
- Customer concentration and shared attribute analysis (addresses, phone numbers, bank accounts, directors) against the vendor and employee master files.
- Subsequent receipts analysis: identify the source bank account and the party paying, and flag cash originating from related parties or accounts of intermediaries.
- Counterparty network analysis to find circular flows and shared control.
- Date analysis comparing document dates with system dates, shipping dates, and period ends.

#### SQL Example: Shared Attributes and Confirmation Mismatch

SQL dialect and function names vary, and the table and column names are illustrative. Columns ending in `_norm` are assumed to be normalized (uppercase, punctuation stripped).

```sql
-- 1. Customers sharing address, phone, or bank account with employees or vendors
SELECT c.customer_id, c.customer_name, 'EMPLOYEE' AS linked_type,
       e.employee_id AS linked_id, 'ADDRESS' AS match_on
FROM customer_master c
JOIN employee_master e ON c.address_norm = e.address_norm
UNION ALL
SELECT c.customer_id, c.customer_name, 'EMPLOYEE', e.employee_id, 'BANK_ACCT'
FROM customer_master c
JOIN employee_master e ON c.bank_account_norm = e.bank_account_norm
UNION ALL
SELECT c.customer_id, c.customer_name, 'VENDOR', v.vendor_id, 'ADDRESS'
FROM customer_master c
JOIN vendor_master v ON c.address_norm = v.address_norm;

-- 2. Confirmations whose response channel differs from independently sourced contact data
SELECT l.confirmation_id,
       l.counterparty_id,
       l.sent_to_email,
       l.reply_from_email,
       l.reply_channel,
       i.verified_domain
FROM confirmation_log l
JOIN independent_contact_register i
  ON i.counterparty_id = l.counterparty_id
WHERE l.reply_channel <> 'DIRECT'
   OR LOWER(SUBSTR(l.reply_from_email, INSTR(l.reply_from_email, '@') + 1))
      <> LOWER(i.verified_domain);
```

#### Python Example: Email Header, PDF Metadata, and IBAN Checks

```python
import re
from email import policy
from email.parser import BytesParser
from pypdf import PdfReader


def analyze_eml(path: str, expected_domain: str) -> dict:
    """Flag basic spoofing indicators in a saved confirmation email (.eml)."""
    with open(path, "rb") as fh:
        msg = BytesParser(policy=policy.default).parse(fh)

    def domain_of(addr: str) -> str:
        m = re.search(r"@([A-Za-z0-9.\-]+)", addr or "")
        return m.group(1).lower() if m else ""

    from_dom = domain_of(msg.get("From", ""))
    reply_dom = domain_of(msg.get("Reply-To", ""))
    return_dom = domain_of(msg.get("Return-Path", ""))
    auth = (msg.get("Authentication-Results") or "").lower()

    flags = {
        "from_domain_mismatch": from_dom != expected_domain.lower(),
        "reply_to_differs": bool(reply_dom) and reply_dom != from_dom,
        "return_path_differs": bool(return_dom) and return_dom != from_dom,
        "spf_not_pass": "spf=pass" not in auth,
        "dkim_not_pass": "dkim=pass" not in auth,
        "dmarc_not_pass": "dmarc=pass" not in auth,
        "received_hops": len(msg.get_all("Received", [])),
    }
    return flags


def analyze_pdf(path: str) -> dict:
    """Flag basic structural indicators of editing in a PDF document."""
    reader = PdfReader(path)
    meta = reader.metadata or {}
    with open(path, "rb") as fh:
        raw = fh.read()

    created = meta.get("/CreationDate")
    modified = meta.get("/ModDate")
    return {
        "producer": meta.get("/Producer"),
        "creator": meta.get("/Creator"),
        "created": created,
        "modified": modified,
        "dates_differ": bool(created and modified and created != modified),
        # More than one %%EOF marker suggests incremental saves (edited after creation)
        "eof_markers": raw.count(b"%%EOF"),
        "page_count": len(reader.pages),
    }


def iban_is_valid(iban: str) -> bool:
    """ISO 13616 mod-97 checksum test. Passing does not prove the account exists."""
    s = re.sub(r"\s+", "", iban).upper()
    if not re.fullmatch(r"[A-Z]{2}[0-9]{2}[A-Z0-9]{11,30}", s):
        return False
    rearranged = s[4:] + s[:4]
    digits = "".join(str(int(ch, 36)) for ch in rearranged)
    return int(digits) % 97 == 1


if __name__ == "__main__":
    print(analyze_eml("confirmation_reply.eml", "examplebank.com"))
    print(analyze_pdf("bank_statement.pdf"))
    print(iban_is_valid("GB82 WEST 1234 5698 7654 32"))
```

**Output** (illustrative, hypothetical data)

| Check | Result | Reading |
| --- | --- | --- |
| `from_domain_mismatch` | True | Sender domain differs from the bank's verified domain |
| `reply_to_differs` | True | Replies would go to a different mailbox |
| `dkim_not_pass`, `spf_not_pass` | True | Sender authentication failed |
| `eof_markers` | 3 | PDF was saved incrementally after creation |
| `iban_is_valid` | True | Format checks pass, which says nothing about account existence |

These tests are triage indicators. Legitimate mail forwarding, mailing lists, and corporate PDF workflows can trigger similar results, and failed authentication on a forwarded email does not by itself prove forgery. Header and metadata behavior varies by mail system and PDF software. [Inference] Generative AI tools can produce convincing documents, and metadata or visual cues alone may become less reliable over time, so independent channel verification should remain the primary control.

---

### Investigation and Evidence Handling

1. **Preserve evidence.** Secure original emails with full headers, native files, envelopes, fax logs, and courier records, with chain of custody under counsel's direction.
2. **Do not alert the suspects.** Limit communications about suspected documents to counsel and a controlled team until evidence is secured.
3. **Contact the purported issuer directly.** Use independently sourced contact points and request a written statement on whether the document or reply was issued. Counsel should oversee such contacts, especially where banks have confidentiality obligations.
4. **Reconstruct the true position.** Rebuild balances from bank-originated data, regulator records, and counterparty books to quantify the misstatement.
5. **Trace the document's creation.** Identify the computer, user, software, templates, and time of creation using forensic images and file system artifacts.
6. **Identify participants.** Establish who requested, prepared, transmitted, and benefited from each document, and whether any confirming party employee was involved.
7. **Assess intent and materiality.** Consider concealment, repetition, and compensation links, together with quantitative and qualitative materiality. Conclusions about intent belong to counsel and the fact finder.
8. **Evaluate scope.** If one forged document is found, extend testing to related balances, other periods, other counterparties, and management's representations.

---

### Preventive and Detective Controls

**Preventive**

- Treat the confirmation process as an examiner-controlled function: independent sourcing of contact data, direct sending, direct receipt.
- Maintain a centralized register of bank accounts, authorized signatories, and custodial arrangements, owned by treasury and reviewed independently.
- Require bank account opening and closing to be approved by the board or audit committee delegate, and confirm all accounts with the institutions directly.
- Restrict the ability of the finance team to produce or alter documents that purport to come from third parties, and use platforms with authenticated counterparties where possible.
- Require customer onboarding verification (registry check, address validation, credit report) independent of sales.

**Detective**

- Reconcile bank balances daily or weekly using bank-originated data feeds rather than uploaded statements.
- Run recurring analytics on implied yields, subsequent receipts, shared attributes, and document irregularities.
- Perform surprise, examiner-controlled customer calls and site visits.
- Have internal audit independently confirm a sample of balances and review exceptions.
- Provide an audit committee whistleblower channel that includes finance and treasury employees.

**Governance**

- Audit committees should ask directly: which balances rely on intermediaries, who controls the confirmation channel, and what balances could not be independently confirmed.
- Large, unusual balances held by trustees, escrow agents, or affiliates should trigger enhanced procedures and written explanation of why they are held that way.

---

### Reporting and Documentation

A defensible work product should include:

- Population, selection method, and the independent sources used for contact data.
- Complete confirmation log with channels, dates, and results.
- Authentication tests performed and their outcomes, with evidence copies and hash values.
- Reconstruction of true balances and the effect on each financial statement line item.
- Distinction between facts, inferences, and unresolved items, with any uncertain claim labeled [Inference] or [Unverified].
- Limitations such as unavailable records, unresponsive counterparties, or legal restrictions on contacting banks.

**Conclusion**

Falsified confirmations and forged third-party documents convert a nonexistent or misdescribed position into apparently independent evidence. They succeed mainly where the examiner does not control the channel, accepts a document at face value, or does not test whether reported balances are economically plausible. Effective response combines direct and independently sourced confirmation, authentication of replies, corroboration with bank-originated and logistics data, and analytics that test the reasonableness of cash, yield, receivables, and counterparties. Evidence of one forged document should widen the scope of the engagement, because it undermines the reliability of management's other representations.

**Related Topics**

- Fictitious Revenue and Sham Customers
- Cash Existence and Bank Reconciliation Fraud
- Round-Tripping and Circular Transactions
- Management Override of Controls
- Digital Forensics and Document Authentication
- Email Forensics and Business Email Compromise
- Inventory Fraud and Site Verification
- Related-Party Transaction Concealment
- Off-Balance-Sheet Liabilities and Undisclosed Debt
- Audit Evidence, Skepticism, and Alternative Procedures
- Interviewing and Interrogation in Fraud Examinations