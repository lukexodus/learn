## GS1 Identifiers and Data Standards


### Overview and Purpose

**GS1** is a global, not-for-profit standards organization. It maintains the most widely used system of identifiers, barcodes and data-exchange standards in retail, consumer goods, healthcare, transport and logistics, and food. A national or regional **GS1 Member Organisation (MO)** licenses identifiers to companies in its territory. The normative reference for identifiers and barcodes is the **GS1 General Specifications**, which are revised periodically, so verify the current release before implementing.

The GS1 system answers three questions, and every other GS1 standard serves one of them:

| Layer | Question | Core standards |
| --- | --- | --- |
| **Identify** | What is this thing, place, party or unit? | GTIN, GLN, SSCC, GRAI, GIAI, GSRN, GDTI and other keys |
| **Capture** | How is the identifier read from a physical object? | EAN/UPC, GS1-128, GS1 DataBar, GS1 DataMatrix, GS1 QR Code, EPC/RFID |
| **Share** | How do partners exchange data about it? | GDSN, EPCIS and CBV, GS1 EDI (EANCOM, GS1 XML), GS1 Digital Link |

In a **tiered supply structure**, the focal company buys from Tier 1 suppliers, who buy from Tier 2 suppliers, and so on. Each tier has its own ERP and its own internal item and supplier numbers. These internal numbers collide or conflict across companies, so they cannot link records across tiers. GS1 identifiers are issued from globally unique prefixes and so can be used as shared keys: a GLN names the same site and a GTIN names the same trade item in every partner's system.

**Key Points**

- GS1 identifiers are **keys** that point to data. They do not embed product attributes, and they carry no meaning about origin or ownership beyond who licensed the prefix.
- Identification, capture and sharing are separable. A company can adopt GTINs and barcodes first, then add GDSN, EPCIS or Digital Link.
- Check digits, Application Identifiers and data-carrier rules are precise and machine-checkable, so most quality defects can be caught automatically.
- Standards are updated regularly. Dates, adoption targets and regulatory timelines are version- and jurisdiction-dependent, so verify them against current GS1 and regulatory sources.

### Standards Stack

```mermaid
flowchart TD
    A[Identify with GTIN GLN SSCC and other keys] --> B[Capture with barcodes 2D codes and RFID]
    B --> C[Share with GDSN EPCIS EDI and Digital Link]
    C --> D[Business processes ordering receiving traceability recall]
    D -->|new events and updated data| B
    A -.->|keys appear in| C
```

| Standard | Layer | Purpose | Typical users |
| --- | --- | --- | --- |
| GS1 General Specifications | Identify and Capture | Key structures, AIs, barcode symbologies, placement | Everyone |
| GTIN Management Standard | Identify | Rules for when a trade item needs a new GTIN | Brand owners |
| GS1 Global Product Classification (GPC) | Share | Common product classification: segment, family, class, brick | Retailers, data pools |
| GDSN | Share | Synchronize product master data between trading partners | Brand owners, retailers |
| EPC Tag Data Standard, UHF Gen2 | Capture | RFID encodings of GS1 keys | Apparel, logistics, pharmaceuticals |
| EPCIS and CBV | Share | Event capture and query for visibility and traceability | Multi-tier chains, regulated industries |
| GS1 Digital Link | Capture and Share | Express GS1 keys as web URIs that resolve to information | Brands, consumer engagement, compliance |
| GS1 EDI (EANCOM, GS1 XML) | Share | GS1-flavored business messages | Retail and consumer goods |
| GS1 Logistic Label Guideline | Capture | SSCC-based shipping label content and layout | Shippers, carriers |
| GS1 Global Traceability Standard | Share | Process framework for tracing across the chain | Food, healthcare and others |

### GS1 Company Prefix and Key Allocation

A company becomes a GS1 member and licenses a **GS1 Company Prefix** from its MO. The prefix has **variable length**, and a shorter prefix leaves more digits for the company to assign. The first digits are the **GS1 Prefix**, which identifies the issuing MO. It does **not** indicate the country where a product was made.

The remaining digits are assigned by the licensee. For a prefix of length $p$, the allocation capacity per key is:

| Key | Digits assigned by licensee | Capacity per prefix |
| --- | --- | --- |
| GTIN-13 (item reference) | $12 - p$ | $10^{12-p}$ |
| GTIN-14 (item reference, per indicator digit) | $12 - p$ | $10^{12-p}$ |
| GLN (location reference) | $12 - p$ | $10^{12-p}$ |
| SSCC (serial reference, plus extension digit) | $16 - p$ | $10 \times 10^{16-p}$ |

For $p = 7$: $10^{5} = 100{,}000$ item references per GTIN-13 prefix, and $10 \times 10^{9} = 10^{10}$ SSCCs. For $p = 9$ only $10^{3} = 1{,}000$ item references remain, which is why prefix length is a planning decision at licensing time.

Some number ranges are reserved for restricted circulation (for example, store-internal or variable-measure schemes) or internal use. Identifiers from those ranges are **not globally unique** and must not be used for open trading.

### GS1 Identification Keys

| Key | Full name | Identifies | Structure (summary) | Length |
| --- | --- | --- | --- | --- |
| GTIN | Global Trade Item Number | Trade item at any packaging level | [Indicator] + Company Prefix + Item Reference + Check Digit | 8, 12, 13 or 14 |
| GLN | Global Location Number | Party, legal entity, function, physical or digital location | Company Prefix + Location Reference + Check Digit | 13 |
| SSCC | Serial Shipping Container Code | Logistic unit (pallet, parcel, container load) | Extension Digit + Company Prefix + Serial Reference + Check Digit | 18 |
| GRAI | Global Returnable Asset Identifier | Returnable asset type or individual asset (pallet, crate, keg) | Company Prefix + Asset Type + Check Digit, optional serial | 14 + serial |
| GIAI | Global Individual Asset Identifier | An individual fixed or movable asset | Company Prefix + Individual Asset Reference | Variable |
| GSRN | Global Service Relation Number | Recipient or provider of a service | Company Prefix + Service Reference + Check Digit | 18 |
| GDTI | Global Document Type Identifier | A document type, optionally an individual document | Company Prefix + Document Type + Check Digit, optional serial | 13 + serial |
| GINC | Global Identification Number for Consignment | A consignment (freight forwarder or carrier grouping) | Company Prefix + Consignment Reference | Variable |
| GSIN | Global Shipment Identification Number | A shipment (shipper-to-consignee grouping) | Company Prefix + Shipper Reference + Check Digit | 17 |
| GCN | Global Coupon Number | A coupon | Company Prefix + Coupon Reference + Check Digit, optional serial | 13 + serial |
| CPID | Component and Part Identifier | A component or part, typically for manufacturers | Company Prefix + Reference | Variable |
| GMN | Global Model Number | A product model (for example, medical devices) | Company Prefix + Model Reference + Check Characters | Variable |

#### GTIN

A **trade item** is anything priced, ordered or invoiced at any point in the supply chain. Each packaging level that is traded needs its own GTIN.

| Format | Digits | Typical carrier | Notes |
| --- | --- | --- | --- |
| GTIN-8 | 8 | EAN-8 | For small items with insufficient space, allocated under specific MO rules |
| GTIN-12 | 12 | UPC-A, UPC-E | UPC-E is a zero-suppressed carrier form that expands to a GTIN-12 |
| GTIN-13 | 13 | EAN-13 | Dominant retail format outside North America |
| GTIN-14 | 14 | ITF-14, GS1-128, 2D codes | First digit is the **indicator digit** |

In databases and messages, normalize to **14 digits** by left-padding with zeros. The shorter forms exist only on the symbol. The padded value is the canonical GTIN in GS1 Application Identifier (01) and in GS1 Digital Link.

The GTIN-14 **indicator digit** takes values 1 to 8 to distinguish packaging levels of the same product (inner pack, case, and so on), and 9 for variable-measure trade items. A case GTIN-14 is built from the first 12 digits of the contained item's GTIN (the number without its check digit), with an indicator digit prepended and a new check digit computed. A GTIN-13 case code that is **not** derived this way is equally valid. The indicator-digit construction is a convenience, not an obligation, and many companies assign unrelated GTIN-13 values to cases.

When a new GTIN is required is defined in the GS1 **GTIN Management Standard**. The summary below is illustrative, so follow the current standard for edge cases:

| Change | New GTIN typically required? |
| --- | --- |
| Different brand, or net content outside a permitted tolerance | Yes |
| New packaging configuration (for example, 6-pack versus 12-pack) | Yes |
| Different form, flavor or functional variant | Yes |
| Different size or material with a customer-visible effect | Yes |
| Minor label text correction with no impact on the trade item | Usually no |
| Price change | No (price is not part of identity) |

#### GLN

A GLN identifies parties and locations in a granular, hierarchical way:

| GLN usage | Example |
| --- | --- |
| Legal entity | The supplier's registered company |
| Function | Purchasing department, accounts payable |
| Physical location | A plant, warehouse, store, dock door or storage bin |
| Digital location | A system endpoint for exchanging messages |

Sub-locations inside a site (docks, bays, bins) can be addressed with a **GLN extension component** (Application Identifier 254) appended to the base GLN, instead of licensing a separate GLN for each. Best practice is to give each legally distinct site its own GLN, and to avoid reusing one GLN for several unrelated purposes.

#### SSCC

An SSCC identifies a **logistic unit** whose contents and movement are tracked. It is assigned when the unit is built. The SSCC is typically linked to its contents (in an advance ship notice or an aggregation event), not to the products. Because the SSCC is serialized per unit, the same pallet configuration receives a different SSCC each time. General Specifications recommend not reusing an SSCC for a minimum period (commonly cited as at least 12 months), so confirm the exact rule in the current release.

#### Identifier Hierarchy for a Shipment

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img" aria-labelledby="gs1h-title">
<title id="gs1h-title">GS1 Identifier Hierarchy for a Shipment (svg_diagram)</title>
<rect x="0" y="0" width="900" height="380" fill="#fafafa" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">GS1 Identifier Hierarchy for a Shipment (svg_diagram)</text>
<rect x="20" y="50" width="540" height="250" rx="8" fill="#fff6e8" stroke="#b26a00" stroke-width="1.5" />
<text x="35" y="75" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5c3800">Logistic unit: pallet, SSCC 106141412345678908 (48 cases)</text>
<rect x="45" y="95" width="490" height="185" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="1.5" />
<text x="60" y="120" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1f4d22">Trade item: case, GTIN-14 10614141123459 (12 each per case)</text>
<rect x="70" y="140" width="440" height="115" rx="8" fill="#e8f0fe" stroke="#335599" stroke-width="1.5" />
<text x="85" y="165" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#223355">Trade item: each, GTIN-13 0614141123452</text>
<text x="85" y="190" font-family="Arial, sans-serif" font-size="11" fill="#333333">Carried on the product as EAN-13 for retail point of sale scanning.</text>
<text x="85" y="210" font-family="Arial, sans-serif" font-size="11" fill="#333333">Lot and expiry can be added with Application Identifiers 10 and 17.</text>
<text x="85" y="230" font-family="Arial, sans-serif" font-size="11" fill="#333333">Padded to 14 digits (00614141123452) in data exchange.</text>
<rect x="610" y="60" width="270" height="70" rx="8" fill="#fde8e8" stroke="#a02020" stroke-width="1.5" />
<text x="625" y="85" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5a1212">Ship-from location</text>
<text x="625" y="105" font-family="Arial, sans-serif" font-size="12" fill="#111111">GLN 0614141000012</text>
<text x="625" y="122" font-family="Arial, sans-serif" font-size="11" fill="#333333">Supplier plant</text>
<rect x="610" y="230" width="270" height="70" rx="8" fill="#fde8e8" stroke="#a02020" stroke-width="1.5" />
<text x="625" y="255" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5a1212">Ship-to location</text>
<text x="625" y="275" font-family="Arial, sans-serif" font-size="12" fill="#111111">GLN 5012345000015</text>
<text x="625" y="292" font-family="Arial, sans-serif" font-size="11" fill="#333333">Buyer distribution center</text>
<line x1="745" y1="130" x2="745" y2="228" stroke="#444444" stroke-width="1.5" marker-end="url(#gs1arr)" />
<text x="755" y="185" font-family="Arial, sans-serif" font-size="11" fill="#222222">pallet ships to</text>
<text x="20" y="335" font-family="Arial, sans-serif" font-size="12" fill="#222222">48 cases x 12 each = 576 each on the pallet. The SSCC identifies the pallet itself, the GTINs identify the trade items inside it.</text>
<text x="20" y="355" font-family="Arial, sans-serif" font-size="12" fill="#222222">GLNs identify the parties and sites at both ends. All values are sample identifiers with valid check digits.</text>
</svg>

#### Other Keys

- **GRAI and GIAI** support reusable assets such as pallets, roll containers, kegs and tooling. GRAI typically identifies an asset type or an individual returnable asset, and GIAI an individual asset such as a machine.
- **GSRN** identifies a person or party in a service relationship, used in healthcare and loyalty-style scenarios.
- **GDTI** identifies document types, for example a certificate of analysis template or an individual document with a serial.
- **GINC and GSIN** support forwarding and consignee-level grouping in transport.
- **CPID** (component and part identifier) addresses manufacturers' need to identify parts that are not traded as consumer products.
- **GMN** identifies a model, used for example in regulated medical-device contexts.

### Check Digit Calculation

GTIN, GLN, SSCC and several other numeric keys end in a **modulo-10 check digit** with alternating weights of 3 and 1, starting with weight 3 on the digit nearest the check digit:

$$CD = \bigl(10 - (S \bmod 10)\bigr) \bmod 10, \qquad S = \sum_{i=1}^{n} w_i \, d_i, \qquad w_i = \begin{cases} 3 & i \text{ odd} \\ 1 & i \text{ even} \end{cases}$$

Here $d_i$ is the $i$-th digit of the body (the key without its check digit), counted from the **right**, and $n$ is the body length.

**Worked example** for body `061414112345` (the first 12 digits of a GTIN-13), counting from the right: `5,4,3,2,1,1,4,1,4,1,6,0` with weights `3,1,3,1,3,1,3,1,3,1,3,1`:

| Digit (right to left) | 5 | 4 | 3 | 2 | 1 | 1 | 4 | 1 | 4 | 1 | 6 | 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weight | 3 | 1 | 3 | 1 | 3 | 1 | 3 | 1 | 3 | 1 | 3 | 1 |
| Product | 15 | 4 | 9 | 2 | 3 | 1 | 12 | 1 | 12 | 1 | 18 | 0 |

$S = 78$, so $CD = (10 - 8) \bmod 10 = 2$, giving GTIN-13 `0614141123452`.

```python
def gs1_check_digit(body: str) -> int:
    """Modulo-10 check digit with alternating weights 3,1 from the right of the body."""
    if not body.isdigit():
        raise ValueError("body must be numeric")
    total = sum(int(d) * (3 if i % 2 == 0 else 1)
                for i, d in enumerate(reversed(body)))
    return (10 - total % 10) % 10

def is_valid_key(key: str) -> bool:
    return key.isdigit() and len(key) >= 2 and gs1_check_digit(key[:-1]) == int(key[-1])

print(gs1_check_digit("061414112345"))        # GTIN-13 body
print(gs1_check_digit("1061414112345"))       # GTIN-14 body (indicator digit 1)
print(gs1_check_digit("10614141234567890"))   # SSCC body
print(gs1_check_digit("061414100001"))        # GLN body
print(gs1_check_digit("501234500001"))        # GLN body
```

**Output**

```text
2
9
8
2
5
```

#### Error Detection Properties

The weighted mod-10 scheme detects every single-digit error. For an adjacent transposition of digits $a$ and $b$ (one with weight 3 and the other with weight 1), the sum changes by $2(b - a)$. The error goes undetected only when $2(b-a) \equiv 0 \pmod{10}$, that is, when $|a - b| = 5$.

```python
undetected = sum(1 for a in range(10) for b in range(10)
                 if a != b and (2 * (b - a)) % 10 == 0)
total = sum(1 for a in range(10) for b in range(10) if a != b)
print(undetected, total, round(undetected / total, 3))
```

**Output**

```text
10 90 0.111
```

About 11% of adjacent transpositions of distinct digits (pairs such as 0 and 5, or 2 and 7) go undetected, so check digits reduce keying errors but do not replace master data validation against a registry.

### Application Identifiers and Element Strings

A GTIN or SSCC alone is often not enough. Lot, expiry, serial number, quantity and destination are needed too. **Application Identifiers (AIs)** are numeric prefixes that tell a reader what the following data means and how long it is. An **element string** is an AI plus its data, and a barcode can carry several concatenated element strings.

| AI | Title | Format | Length type |
| --- | --- | --- | --- |
| 00 | SSCC | N18 | Fixed |
| 01 | GTIN | N14 | Fixed |
| 02 | GTIN of contained trade items | N14 | Fixed |
| 10 | Batch or lot number | X..20 | Variable |
| 11 | Production date (YYMMDD) | N6 | Fixed |
| 13 | Packaging date (YYMMDD) | N6 | Fixed |
| 15 | Best before date (YYMMDD) | N6 | Fixed |
| 17 | Expiration date (YYMMDD) | N6 | Fixed |
| 21 | Serial number | X..20 | Variable |
| 37 | Count of trade items contained | N..8 | Variable |
| 310n | Net weight in kg, $n$ = decimal places | N6 | Fixed |
| 400 | Customer purchase order number | X..30 | Variable |
| 410 | Ship-to GLN | N13 | Fixed |
| 414 | Physical location GLN | N13 | Fixed |
| 420 | Ship-to postal code | X..20 | Variable |
| 8003 | GRAI | N14 plus X..16 | Variable |
| 8004 | GIAI | X..30 | Variable |
| 8018 | GSRN of recipient | N18 | Fixed |

`N` means numeric and `X` means alphanumeric from the GS1 AI-encodable character set. `..20` means up to 20 characters. Dates use `YYMMDD`. The day may be `00` where the day is not specified, and the General Specifications define how the two-digit year resolves to a century.

#### Human-Readable and Encoded Forms

The **human-readable interpretation** shows AIs in parentheses, for example `(01)10614141123459(17)281231(10)L2611A`. The parentheses are **not** encoded. Inside the symbol, the data is concatenated without them. For GS1-128, GS1 DataMatrix and GS1 QR Code, the symbol begins with a **symbology identifier or FNC1 start function** that marks the data as GS1 element strings (a reader reports it as, for example, `]C1` for GS1-128).

**Variable-length** element strings must be followed by the **FNC1 separator** (shown as ASCII GS, `0x1D`, in reader output) unless they are last. Fixed-length strings need no separator. A common practice is to place variable-length data last to avoid separators.

```text
Human readable:  (01)10614141123459(17)281231(10)L2611A(21)SN0001
Reader output:   ]d2 01 10614141123459 17 281231 10 L2611A <GS> 21 SN0001
                 (fixed-length AIs 01 and 17 need no separator; AI 10 is
                  variable length and not last, so a separator follows it)
```

```python
FIXED = {"00": 18, "01": 14, "02": 14, "11": 6, "13": 6, "15": 6, "17": 6, "20": 2}
VARIABLE_MAX = {"10": 20, "21": 20, "37": 8, "240": 30, "241": 30, "400": 30}
GS = "\x1d"   # FNC1 as reported by most readers

def parse_element_strings(data: str):
    out, i = [], 0
    while i < len(data):
        ai = next((data[i:i+n] for n in (2, 3)
                   if data[i:i+n] in FIXED or data[i:i+n] in VARIABLE_MAX), None)
        if ai is None:
            raise ValueError(f"unknown AI at position {i}")
        i += len(ai)
        if ai in FIXED:
            val, i = data[i:i + FIXED[ai]], i + FIXED[ai]
        else:
            j = data.find(GS, i)
            j = len(data) if j == -1 else j
            val, i = data[i:j], j + 1
            if len(val) > VARIABLE_MAX[ai]:
                raise ValueError(f"AI {ai} value too long")
        out.append((ai, val))
    return out

scan = "0110614141123459" + "17281231" + "10L2611A" + GS + "21SN0001"
for ai, val in parse_element_strings(scan):
    print(f"({ai}){val}")
```

**Output**

```text
(01)10614141123459
(17)281231
(10)L2611A
(21)SN0001
```

This parser uses a deliberately small AI table. Production parsers should load the complete, current AI table from GS1 (including format and check-digit validation rules), and behavior may vary by reader and middleware configuration.

### Data Carriers

| Carrier | Encodes | Typical use | Notes |
| --- | --- | --- | --- |
| EAN-13, UPC-A, EAN-8, UPC-E | GTIN only | Retail point of sale | Cannot carry lot, serial or expiry |
| ITF-14 | GTIN-14 only | Outer cartons not scanned at retail POS | Uses bearer bars for print robustness on corrugate |
| GS1-128 | Any AI data | Logistic labels, cases, pallets | Linear symbology with variable length |
| GS1 DataBar (Omnidirectional, Stacked, Limited, Expanded) | GTIN, and AI data in Expanded variants | Small items, fresh produce, coupons | Limited carries GTINs with indicator digit 0 or 1 only |
| GS1 DataMatrix | Any AI data, 2D | Healthcare, small items, direct part marking | Compact, high data capacity |
| GS1 QR Code | AI data or a GS1 Digital Link URI | Consumer engagement, 2D at point of sale | Must use the GS1 mode of QR Code |
| GS1 DotCode | Any AI data, 2D | High-speed printing | Used for example on fast production lines |
| GS1 Composite | Linear symbol plus 2D component | Items needing extra data beside the GTIN | Rare outside specific sectors |
| EPC UHF RFID (Gen2) | EPC encodings of GS1 keys | Bulk reads, no line of sight | See the EPC section |

#### Selection Guidance

| Situation | Typical choice |
| --- | --- |
| Consumer package scanned at checkout | EAN-13 or UPC-A, with a move toward 2D codes carrying the GTIN |
| Case or carton for warehouse scanning, GTIN only | ITF-14 or GS1-128 |
| Case needing lot and expiry | GS1-128 or GS1 DataMatrix |
| Pallet label with SSCC | GS1-128 |
| Small pharmaceutical pack with lot, serial, expiry | GS1 DataMatrix |
| Product needing consumer-facing information and POS scanning | GS1 QR Code with Digital Link |

GS1 has promoted a global transition in which retail point-of-sale systems become able to scan 2D barcodes alongside the linear barcode (commonly called "Sunrise 2027", with a target of end-2027). Readiness is market-dependent, so check the current GS1 guidance for your region.

#### Print Quality and Placement

- Barcode quality is graded by standard methods, ISO/IEC 15416 for linear and ISO/IEC 15415 for 2D symbols, and the General Specifications define minimum grades and dimensional tolerances per application.
- Symbols have a nominal module width (the X-dimension) and a permitted magnification range. For example, EAN-13 has a nominal X-dimension of 0.33 mm. Verify current values in the General Specifications.
- Logistic labels carry the SSCC, and pallet labels are typically placed on two adjacent sides at a prescribed height range (commonly cited as roughly 400 to 800 mm above the pallet base). Verify against the GS1 Logistic Label Guideline.
- Verify print quality at the point of printing with a verifier, not only with a scanner, because a symbol that scans in a lab may fail in a distribution center.

### GS1 Digital Link

**GS1 Digital Link** expresses GS1 keys and attributes as a web URI, so one 2D code or NFC tag can serve both supply chain scanners and consumer smartphones.

```text
https://id.example.com/01/10614141123459/10/L2611A/21/SN0001?17=281231
```

| URI part | Meaning |
| --- | --- |
| `id.example.com` | Domain operated by the brand owner or a service provider (an **resolver**) |
| `/01/10614141123459` | Primary key: AI 01 with the 14-digit GTIN |
| `/10/L2611A` | Key qualifier: lot |
| `/21/SN0001` | Key qualifier: serial number |
| `?17=281231` | Data attribute: expiry date as a query parameter |

For a GTIN, the permitted qualifiers appear in a defined order (consumer product variant, lot, then serial), and the key must be the 14-digit form. A **resolver** receives the request and redirects it to the most appropriate destination, which can depend on a requested **link type** (for example, a product information page or certification information) and on language or other context. A scanner in a warehouse can extract the GTIN, lot and serial from the same URI that a phone opens in a browser.

```python
from urllib.parse import quote

def digital_link(domain, gtin14, lot=None, serial=None, expiry=None):
    uri = f"https://{domain}/01/{gtin14}"
    if lot:
        uri += f"/10/{quote(lot, safe='')}"
    if serial:
        uri += f"/21/{quote(serial, safe='')}"
    if expiry:
        uri += f"?17={expiry}"
    return uri

print(digital_link("id.example.com", "10614141123459",
                   lot="L2611A", serial="SN0001", expiry="281231"))
```

**Output**

```text
https://id.example.com/01/10614141123459/10/L2611A/21/SN0001?17=281231
```

Operating a resolver and keeping destinations current is an ongoing responsibility. Check current GS1 guidance on conformant resolvers and hosting options, since services and conformance rules evolve.

### EPC and RFID Encodings

The **Electronic Product Code (EPC)** is the RFID-oriented representation of GS1 keys, defined in the **EPC Tag Data Standard**. Tags operate over the UHF air interface standardized as ISO/IEC 18000-63 (EPC Gen2). Common schemes include SGTIN (serialized GTIN), SSCC, SGLN (GLN with extension), GRAI and GIAI.

An EPC has a **pure identity URI** form used in data exchange. For our sample keys (company prefix `0614141`):

| GS1 key | Pure identity EPC |
| --- | --- |
| GTIN-14 `10614141123459` plus serial 400 | `urn:epc:id:sgtin:0614141.112345.400` |
| SSCC `106141412345678908` | `urn:epc:id:sscc:0614141.1234567890` |
| GLN `0614141000012` with extension 0 | `urn:epc:id:sgln:0614141.00001.0` |

In the SGTIN form, the indicator digit moves in front of the item reference (`1` + `12345` = `112345`), and the check digit is dropped. In the SSCC form, the extension digit is combined with the serial reference (`1` + `234567890`) and the check digit is dropped. Check digits are recomputed when converting back to the barcode form.

RFID complements barcodes by supporting bulk reads without line of sight. Reliability depends on tag placement, materials (metal and liquids interfere) and read-zone design, so pilot testing in the actual environment is standard practice.

### Sharing Master Data: GDSN

The **Global Data Synchronisation Network (GDSN)** is a standards-based network for synchronizing trade item master data. Brand owners (information providers) publish item data once, and subscribing trading partners receive it and keep it current. Participants connect through certified **data pools**, and a **GS1 Global Registry** records which items exist and who has subscribed.

```mermaid
sequenceDiagram
    participant S as Supplier information provider
    participant SD as Supplier data pool
    participant GR as GS1 Global Registry
    participant RD as Recipient data pool
    participant R as Retailer or buyer
    S->>SD: Load item data with GTIN GLN and target market
    SD->>GR: Register the item
    R->>RD: Subscribe by supplier GLN and target market
    RD->>GR: Forward subscription
    GR->>SD: Route subscription to source data pool
    SD->>RD: Catalogue item notification
    RD->>R: Deliver item data
    R->>RD: Confirmation with accepted or review status
    RD->>SD: Confirmation returned to supplier
```

#### Core GDSN Concepts

| Concept | Description |
| --- | --- |
| Information provider | The party publishing the data, identified by GLN |
| Data recipient | The party subscribing to data |
| Target market | Country or region for which the item data is valid |
| Trade item hierarchy | Linked packaging levels, each with its own GTIN and a child quantity |
| Trade item unit descriptor | Role of a level, such as base unit or each, pack or inner pack, case, pallet, display shipper |
| Global Product Classification (GPC) | Standard classification with segment, family, class and brick, each brick having defined attributes and values |
| Message types | Notification, subscription and confirmation messages, plus add, change and correct operations on items |
| Data quality | Validation rules in the data pool and checks against the GDSN rules, with errors returned to the publisher |

Illustrative, simplified item record (not a schema-valid GDSN message):

```json
{
  "informationProviderGln": "0614141000012",
  "targetMarketCountryCode": "608",
  "gtin": "00614141123452",
  "tradeItemUnitDescriptor": "BASE_UNIT_OR_EACH",
  "brandName": "ExampleBrand",
  "gpcBrickCode": "<GPC brick code>",
  "netContent": { "value": 500, "unit": "GRM" },
  "grossWeight": { "value": 0.56, "unit": "KGM" },
  "dimensions": { "heightMm": 160, "widthMm": 70, "depthMm": 70 },
  "parentLinks": [
    { "gtin": "10614141123459", "descriptor": "CASE", "childQuantity": 12 }
  ],
  "effectiveDateTime": "2026-11-07T00:00:00+08:00"
}
```

The target market `608` is the ISO 3166-1 numeric code for the Philippines. GDSN carries a large attribute set whose required fields depend on the target market, product category and recipient requirements.

**Key Points**

- GDSN synchronizes **product master data**. It does not carry transactions such as orders and invoices.
- A GTIN must be unique and linked to a correct hierarchy before publication, or downstream orders will reference the wrong packaging level.
- Data recipients can subscribe selectively, for example by GLN, target market or GPC category.

### Sharing Event Data: EPCIS and CBV

**EPCIS** (Electronic Product Code Information Services) is the GS1 standard for capturing and sharing **supply chain events**, standardized as ISO/IEC 19987. The **Core Business Vocabulary (CBV)**, ISO/IEC 19988, standardizes values such as business steps and dispositions. Every event answers **what, when, where, why** (and, in newer versions, **how**, using sensor data).

| Dimension | Meaning | Examples |
| --- | --- | --- |
| What | Identified objects | SGTIN, SSCC, LGTIN class with quantity |
| When | Event time and recording time, with time zone offset | `2026-11-07T09:30:00.000+08:00` |
| Where | Read point and business location | SGLN of a dock or site |
| Why | Business step and disposition | `shipping`, `receiving`, `in_transit` |

EPCIS 2.0 added JSON and JSON-LD bindings alongside XML, a REST-style capture and query interface, and sensor data support.

| Event type | Typical use |
| --- | --- |
| ObjectEvent | Observe objects at a point (receiving, shipping, commissioning) |
| AggregationEvent | Pack or unpack objects into a parent (cases onto a pallet) |
| TransactionEvent | Associate objects with a business transaction (PO or ASN) |
| TransformationEvent | Inputs consumed and outputs produced (manufacturing) |
| AssociationEvent | Associate objects with something that is not a container (for example, an asset) |

Illustrative aggregation event (a single event element, shown outside its EPCIS document wrapper):

```json
{
  "type": "AggregationEvent",
  "eventTime": "2026-11-07T09:30:00.000+08:00",
  "eventTimeZoneOffset": "+08:00",
  "action": "ADD",
  "parentID": "urn:epc:id:sscc:0614141.1234567890",
  "childQuantityList": [
    { "epcClass": "urn:epc:class:lgtin:0614141.112345.L2611A", "quantity": 48 }
  ],
  "bizStep": "packing",
  "disposition": "in_progress",
  "readPoint": { "id": "urn:epc:id:sgln:0614141.00001.0" },
  "bizLocation": { "id": "urn:epc:id:sgln:0614141.00001.0" }
}
```

This event records 48 cases of lot `L2611A` being packed onto the pallet with the sample SSCC. Exact JSON field names, context declarations and vocabulary forms follow the published EPCIS and CBV versions.

#### Traceability Across Tiers

```mermaid
flowchart LR
    T2[Tier 2 supplier commissions lot and SSCC] --> T1[Tier 1 supplier receives then transforms]
    T1 --> OEM[Focal company receives and builds]
    OEM --> DC[Distribution ships to customers]
    DC --> CU[Customer receives]
    CU -.->|recall query by lot or GTIN| DC
    DC -.-> OEM
    OEM -.-> T1
    T1 -.-> T2
```

The common traceability principle is **one step up, one step down**. Each party records what it received from whom and what it shipped to whom, using shared identifiers (GTIN and lot, SSCC, GLN). A recall then walks the chain link by link, because every party can name its direct neighbors. Where tiers do not share events directly, the focal company depends on Tier 1 to supply or relay upstream data. Genuine end-to-end tracing across all tiers is only as good as the weakest link's data [Inference].

### GS1 Identifiers in EDI and Messaging

GS1 keys appear in business messages as qualified identifiers. **EANCOM** is a GS1 subset of UN/EDIFACT with defined usage guidelines, and **GS1 XML** (Business Message Standards) provides XML equivalents.

Illustrative X12 fragments:

```text
N1*ST*Buyer DC*UL*5012345000015~
PO1*10*600*EA*4.20**UK*10614141123459~
MAN*GM*106141412345678908~
```

Here `UL` is the X12 qualifier for a Global Location Number, `UK` for a 14-digit GTIN, and `GM` in the `MAN` segment marks an SSCC-18.

Illustrative EDIFACT fragments:

```text
NAD+ST+5012345000015::9'
LIN+1++10614141123459:SRV'
PAC+1++52'
GIN+BJ+106141412345678908'
```

In EDIFACT, `::9` indicates a GS1 code-list agency for the party identifier and `GIN+BJ` identifies a serial shipping container code. `LIN` item number type code `SRV` denotes a GTIN in EANCOM, while `EN` is the older EAN qualifier. Qualifier values and code lists vary by message version and implementation guide, so confirm them against the partner's guide.

| Message element | GS1 key typically used |
| --- | --- |
| Ship-from, ship-to, bill-to party | GLN |
| Ordered or shipped item | GTIN (14-digit canonical) |
| Packaging or handling unit | SSCC |
| Returnable asset in a delivery | GRAI |
| Message-level lot and expiry | Batch and date fields aligned with AIs 10 and 17 |

### Logistic Label and SSCC Lifecycle

| Stage | Action | Data produced |
| --- | --- | --- |
| Assignment | Generate the next SSCC from the company's serial reference sequence, compute the check digit | SSCC record |
| Build | Assign contents to the unit | Aggregation of SSCC and GTIN, lot, quantity |
| Label | Print a GS1-128 label with SSCC and any required AIs, verify quality | Label |
| Notify | Send the SSCC and contents in the advance ship notice | ASN |
| Receive | Scan the SSCC, match to the ASN, confirm contents | Receipt event |
| Break down | Unpack or repack, assign new SSCCs for new units | New aggregation records |
| Archive | Keep SSCC and event history for audit and the minimum non-reuse period | History |

SSCC allocation should be **centralized or partitioned** (each printing site owns a distinct serial range) so two sites cannot issue the same number.

### Applying GS1 in Tiered Supply Chains

#### Mapping GS1 Keys to Master Data

| Master data domain | Internal key | GS1 key for exchange | Notes |
| --- | --- | --- | --- |
| Item | Item number | GTIN per packaging level | One internal item can map to several GTINs (each, case, pallet) |
| Supplier site and own sites | Site code | GLN | Distinguish legal entity from physical location |
| Customer ship-to | Customer site code | GLN | Delivery points and docks can use extensions |
| Shipment unit | Handling unit number | SSCC | Unique per unit, not per product |
| Reusable packaging | Asset type or ID | GRAI or GIAI | Supports returnable-asset balances |
| Component without consumer packaging | Internal part number | GTIN if traded, otherwise CPID or a partner-agreed number | GTINs are for trade items, not every internal part |

GS1 does not define bills of material. The BOM remains internal or partner-agreed, and GS1 keys identify the traded components and locations that the BOM lines refer to.

#### Reference DDL for GS1 Identifier Management (PostgreSQL syntax)

```sql
CREATE TABLE gs1_company_prefix (
  prefix            TEXT PRIMARY KEY CHECK (prefix ~ '^[0-9]{4,12}$'),
  licensee_party_id BIGINT NOT NULL,
  issuing_mo        TEXT,
  valid_from        DATE NOT NULL,
  valid_to          DATE
);

CREATE TABLE item_gtin (
  gtin14          CHAR(14) PRIMARY KEY CHECK (gtin14 ~ '^[0-9]{14}$'),
  item_id         BIGINT NOT NULL,
  packaging_level TEXT NOT NULL CHECK (packaging_level IN
                    ('EACH','INNER_PACK','CASE','PALLET','DISPLAY','MIXED')),
  child_gtin14    CHAR(14) REFERENCES item_gtin(gtin14),
  child_qty       INT CHECK (child_qty > 0),
  status          TEXT NOT NULL DEFAULT 'ACTIVE',
  effective_from  DATE NOT NULL,
  effective_to    DATE,
  CHECK ((child_gtin14 IS NULL) = (child_qty IS NULL))
);

CREATE TABLE location_gln (
  gln         CHAR(13) PRIMARY KEY CHECK (gln ~ '^[0-9]{13}$'),
  location_id BIGINT NOT NULL,
  gln_type    TEXT NOT NULL CHECK (gln_type IN
                ('LEGAL_ENTITY','FUNCTION','PHYSICAL_LOCATION','DIGITAL_LOCATION')),
  parent_gln  CHAR(13) REFERENCES location_gln(gln)
);

CREATE TABLE logistic_unit (
  sscc          CHAR(18) PRIMARY KEY CHECK (sscc ~ '^[0-9]{18}$'),
  issued_by_gln CHAR(13) NOT NULL REFERENCES location_gln(gln),
  created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
  parent_sscc   CHAR(18) REFERENCES logistic_unit(sscc)
);

CREATE TABLE logistic_unit_content (
  sscc        CHAR(18) NOT NULL REFERENCES logistic_unit(sscc),
  gtin14      CHAR(14) NOT NULL REFERENCES item_gtin(gtin14),
  lot_number  TEXT NOT NULL DEFAULT '',
  expiry_date DATE,
  quantity    NUMERIC(18,6) NOT NULL CHECK (quantity > 0),
  PRIMARY KEY (sscc, gtin14, lot_number)
);
```

Store identifiers as **text or fixed-width character columns**, never as integers, since leading zeros are significant. The regular-expression checks above verify format only. Validate check digits in application code or with a database function.

### Governance, Licensing and Data Quality

| Topic | Guidance |
| --- | --- |
| Licensing | Obtain GS1 Company Prefixes directly from the MO. Prefixes bought or transferred through third parties may not be recognized by partners or verifiable as yours, and some retailers verify prefix ownership |
| Prefix capacity planning | Choose prefix length with the long-term number of items, locations and serial units in mind |
| Ownership | Assign a named steward for GTIN allocation, GLN management and SSCC allocation |
| Allocation rules | Document when a new GTIN is required, using the GTIN Management Standard |
| Lifecycle | Retire rather than reuse GTINs. Observe minimum reuse intervals set by the standard (verify the current period) |
| Registry and verification | GS1 offers registry and verification services (for example, Verified by GS1) to confirm that a prefix or GTIN was issued by a GS1 MO, and coverage varies by market |
| Data quality | Validate check digits on entry, enforce hierarchy consistency (case quantity times each equals pallet quantity), compare physical dimensions with published data |
| Change control | Version GDSN publications, notify partners of changes before the effective date |
| Regulatory alignment | Some sectors mandate GS1 identifiers or 2D data carriers (for example, pharmaceutical serialization rules and medical-device unique device identification, where GS1 operates as an issuing agency). Requirements and dates vary by jurisdiction and change over time, so verify the current rule |

#### Quality Metrics

$$\text{Scan success rate} = \frac{\text{successful first-pass scans}}{\text{total scan attempts}}$$



$$\text{Hierarchy consistency} = \frac{\text{parent-child links with matching quantities}}{\text{total parent-child links}}$$



$$\text{Key validity} = \frac{\text{keys passing format and check-digit tests}}{\text{total keys}}$$

Track them per supplier and per tier to find where relabeling, coaching or master data cleansing is needed.

### Worked Example

**Example**

BikeCo's Tier 1 supplier WheelWorks ships a pallet of wheel-hub kits to BikeCo's distribution center. All identifiers are illustrative, with valid check digits.

| Role | Key | Value |
| --- | --- | --- |
| Each (kit) | GTIN-13 | `0614141123452` |
| Case of 12 kits | GTIN-14 | `10614141123459` |
| Pallet of 48 cases | SSCC | `106141412345678908` |
| Supplier plant | GLN | `0614141000012` |
| Buyer distribution center | GLN | `5012345000015` |

#### Step 1: Validate the Keys Before Sending the ASN

```python
def gs1_check_digit(body):
    total = sum(int(d) * (3 if i % 2 == 0 else 1)
                for i, d in enumerate(reversed(body)))
    return (10 - total % 10) % 10

def is_valid(key, expected_len):
    return (key.isdigit() and len(key) == expected_len
            and gs1_check_digit(key[:-1]) == int(key[-1]))

checks = [
    ("Each (GTIN-13)", "0614141123452", 13),
    ("Case (GTIN-14)", "10614141123459", 14),
    ("Pallet (SSCC)", "106141412345678908", 18),
    ("Ship-from (GLN)", "0614141000012", 13),
    ("Ship-to (GLN)", "5012345000015", 13),
    ("Typo (GTIN-13)", "0614141123453", 13),
]
for label, key, n in checks:
    print(f"{label}: {key} -> {is_valid(key, n)}")

print("14-digit form of each:", "0614141123452".zfill(14))
print("Each on pallet:", 48 * 12)
```

**Output**

```text
Each (GTIN-13): 0614141123452 -> True
Case (GTIN-14): 10614141123459 -> True
Pallet (SSCC): 106141412345678908 -> True
Ship-from (GLN): 0614141000012 -> True
Ship-to (GLN): 5012345000015 -> True
Typo (GTIN-13): 0614141123453 -> False
14-digit form of each: 00614141123452
Each on pallet: 576
```

The mistyped GTIN fails because its check digit should be 2, not 3. The pallet holds $48 \times 12 = 576$ each.

#### Step 2: Pallet Label

WheelWorks prints a GS1-128 label for the pallet, with the SSCC and content data:

```text
(00)106141412345678908
(02)10614141123459(37)48
(10)L2611A
```

AI 02 gives the GTIN of the contained cases, AI 37 the count of cases, and AI 10 the lot. Because AI 37 and AI 10 are variable length, an FNC1 separator follows AI 37 within the symbol, and the labeling software inserts it automatically.

#### Step 3: Advance Ship Notice and Events

1. The ASN (EDI or API) lists ship-from GLN, ship-to GLN, the SSCC, and for the pallet content the case GTIN, lot and quantity 48.
2. WheelWorks emits an EPCIS aggregation event (shown in the EPCIS section) at packing and an object event with business step `shipping` at dispatch.
3. At BikeCo's dock, a scan of the SSCC retrieves the ASN contents, so the warehouse system receives the 48 cases without opening the pallet. The receipt posts as an object event with business step `receiving`.
4. If lot `L2611A` is later recalled, BikeCo's query by lot and GTIN identifies the SSCC and the receiving location. WheelWorks's own records then link the lot to its upstream suppliers.

#### Step 4: Digital Link for Consumer and Compliance Use

The brand can also print a 2D code encoding `https://id.example.com/01/00614141123452/10/L2611A`. Warehouse scanners extract GTIN and lot, while a consumer's phone resolves the same URI to a product information page.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Storing GTIN or GLN as numbers | Leading zeros lost, keys corrupted by spreadsheets | Store as text, import with text column types |
| Mixed GTIN lengths in databases | Failed matches between 12, 13 and 14 digit forms | Normalize to 14 digits for storage and exchange |
| Reusing one GTIN for a changed product | Wrong orders, recall confusion | Follow the GTIN Management Standard and retire old GTINs |
| Case and each sharing one GTIN | Quantity errors at receiving | One GTIN per packaging level, with hierarchy data |
| Using internal item numbers where a GTIN is required | Partner rejection, manual rework | Maintain GTIN cross-reference as managed master data |
| Reusing an SSCC too soon | Ambiguous history, tracking errors | Central allocation and minimum reuse period |
| Missing FNC1 after variable-length AIs | Misparsed barcode data | Use certified labeling software and test reads |
| Treating the GS1 Prefix as country of origin | Wrong compliance conclusions | Use explicit country-of-origin attributes |
| One GLN for several unrelated sites or functions | Ambiguous delivery and billing | Separate GLNs for legal entity, sites and functions |
| Buying prefixes from resellers | Partner verification failures | License directly from the GS1 MO |
| No check digit validation on manual entry | Undetected keying errors | Validate at entry, interface and load |
| Printing without verification | Unscannable labels in the field | Verify with graded verifiers at the printing point |
| Unmaintained Digital Link destinations | Dead links on packaging | Resolver governance and monitoring |
| Assuming all partners support the same GS1 standards at the same level | Integration gaps | Support GDSN, EDI and portal options by partner capability |
| Treating a two-digit year in AI dates naively | Wrong century for expiry dates | Apply the century rule from the General Specifications |

**Conclusion**

GS1 identifiers and data standards give supply chain partners a shared, globally unique vocabulary: GTINs for trade items, GLNs for parties and places, SSCCs for logistic units, and further keys for assets, documents and services. Barcodes and RFID tags carry those keys on physical objects, Application Identifiers add lot, serial and date data, and GDSN, EPCIS, EDI and Digital Link let partners share master data and events keyed to the same identifiers. In tiered supply structures these keys are what allow Tier 2, Tier 1 and focal-company systems to refer to the same item, site and shipment unit without relying on each other's internal numbering. Reliable results depend on disciplined allocation, check-digit and hierarchy validation, verified print quality, and ongoing governance as the standards and regulations evolve.

**Related Topics**

- GTIN Management Standard and packaging hierarchy design
- GS1 Application Identifier table and barcode symbology selection
- GDSN data pools, attribute requirements and data quality rules
- EPCIS 2.0 capture and query implementation and CBV vocabularies
- GS1 Digital Link resolvers and 2D barcodes at retail point of sale
- EPC Tag Data Standard and RFID deployment planning
- EANCOM and GS1 XML message implementation
- Logistic label design, SSCC allocation and verification
- Regulatory traceability and serialization requirements by industry
- Master data models for items, suppliers, locations and bills of materials