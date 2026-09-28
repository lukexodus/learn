## EDI Standards: ANSI X12 and EDIFACT


Electronic Data Interchange (EDI) is the **structured, standards-based, computer-to-computer exchange of business documents** between trading partners, without manual re-keying. In MRP and ERP environments, EDI is the long-standing backbone of supply chain collaboration: purchase orders, order acknowledgments, advance ship notices, invoices, forecasts and planning schedules, inventory advice, remittance, and transport documents flow between the ERP and suppliers, customers, carriers, banks, and customs authorities.

Two families of standards dominate: **ANSI ASC X12** (developed by the Accredited Standards Committee X12, prevalent in North America) and **UN/EDIFACT** (United Nations Electronic Data Interchange for Administration, Commerce and Transport, prevalent in Europe, Asia-Pacific, and international trade). Both define **document (transaction/message) structures, segments, data elements, code lists, syntax rules, and envelopes**. They are semantically similar but syntactically and organizationally different.

This topic covers the anatomy and syntax of both standards, key documents for MRP/ERP, envelopes and control structures, acknowledgments, mapping to ERP data, transport protocols, implementation guides, testing, translation architecture, governance, modern alternatives, and practical examples. Versions, code lists, and partner-specific conventions vary; always validate against the current standard release and each trading partner's implementation guide.

### Core Concepts

**Key Points**

- EDI documents are **machine-readable, delimiter-based text** structured as hierarchies of **envelopes → transactions/messages → segments → composite elements → simple data elements**.
- A **standard** defines the *possible* structure; a **trading partner implementation guide (IG/MIG)** narrows it (which segments are used, which codes are allowed, which fields are mandatory) and is the practical contract.
- **X12 and EDIFACT are semantically parallel** (an X12 850 and an EDIFACT ORDERS both represent a purchase order) but use different syntax, envelope structures, segment names, and code lists.
- EDI is **asynchronous and batch/message-oriented**, typically exchanged via secure protocols (AS2, SFTP, VAN) with **acknowledgments** confirming receipt and syntactic validity.
- A **translator** (or mapping engine) converts between EDI and the ERP's internal formats (IDocs, flat files, XML/JSON, APIs); the mapping is where business semantics are implemented.
- Success depends on **partner onboarding discipline**: agreeing versions, mandatory fields, code values, testing, and error handling.
- EDI coexists with modern **APIs, XML/JSON B2B, and e-invoicing networks**; many enterprises run all of them.

### Terminology

| Term | Definition |
| --- | --- |
| **EDI** | Electronic exchange of structured business documents between organizations |
| **Trading partner** | An organization exchanging EDI documents (customer, supplier, carrier, bank) |
| **Transaction set (X12)** | A business document, identified by a 3-digit code (e.g., 850) |
| **Message (EDIFACT)** | A business document, identified by a 6-letter code (e.g., ORDERS) |
| **Segment** | A logical group of related data elements (e.g., a line item or party address) |
| **Data element** | Smallest unit of data (simple) or a group of related components (composite) |
| **Composite element** | Data element made up of two or more component elements |
| **Loop (X12) / Segment group (EDIFACT)** | Repeating group of segments |
| **Delimiter / separator** | Characters separating elements, components, and segments |
| **Interchange** | The outermost envelope, one transmission between sender and receiver (ISA/IEA in X12; UNB/UNZ in EDIFACT) |
| **Functional group (X12)** | Group of transaction sets of the same type within an interchange (GS/GE) |
| **Control number** | Sequence number used to detect duplicates, gaps, and reconcile acknowledgments |
| **Qualifier** | Code that defines the meaning of an adjacent data element (e.g., which party type or date type) |
| **Code list** | Controlled vocabulary for coded elements (e.g., unit of measure, currency) |
| **Implementation guide (IG/MIG)** | Partner- or industry-specific specification of how to use a standard |
| **Subset / EDI dialect** | Industry-specific restriction of a standard (e.g., automotive, retail, healthcare) |
| **VAN** | Value-added network providing mailbox-based store-and-forward EDI exchange |
| **AS2** | Internet protocol (HTTP-based, secure, signed, with MDN receipts) for EDI exchange |
| **MDN** | Message Disposition Notification, the AS2 receipt |
| **Functional acknowledgment** | Acknowledgment of receipt and syntactic acceptance (997/999 in X12; CONTRL in EDIFACT) |
| **Translator** | Software converting between EDI syntax and application formats |

### EDI in the MRP/ERP Landscape

```mermaid
flowchart LR
    subgraph Partners[Trading Partners]
        SUP[Suppliers]
        CUS[Customers]
        CAR[Carriers / 3PL]
        BNK[Banks]
        CST[Customs / Authorities]
    end

    subgraph Exchange[Exchange Layer]
        VAN[VAN Mailbox]
        AS2[AS2 / SFTP / HTTPS]
    end

    subgraph EDIHub[EDI Gateway]
        TR[Translator / Mapping Engine]
        VAL[Validation and Compliance Checks]
        PMS[Partner Management and Profiles]
        ACK[Acknowledgment Tracking]
    end

    subgraph Internal[Internal Systems]
        ERP[ERP / MRP]
        WMS[WMS]
        TMS[TMS]
        FIN[Finance / Treasury]
    end

    SUP <--> VAN
    CUS <--> AS2
    CAR <--> AS2
    BNK <--> AS2
    CST <--> AS2
    VAN <--> TR
    AS2 <--> TR
    TR --> VAL
    VAL --> ACK
    PMS --> TR
    TR <--> ERP
    TR <--> WMS
    TR <--> TMS
    TR <--> FIN
```

### Standards Bodies and Governance

| Aspect | ANSI ASC X12 | UN/EDIFACT |
| --- | --- | --- |
| **Governing body** | ANSI Accredited Standards Committee X12 (with Data Interchange Standards Association historically as secretariat) | UN/CEFACT (United Nations Centre for Trade Facilitation and Electronic Business) |
| **Geographic prevalence** | North America; also used globally by U.S.-linked trade | Europe, Asia-Pacific, international trade, customs, transport |
| **Versioning** | Version/release such as 004010, 005010 (Version.Release.Sub-release) | Directory versions such as D.96A, D.01B, D.03A (year and letter) |
| **Subsets** | Industry conventions (retail such as VICS, automotive, healthcare HIPAA implementations, others) | Subsets such as EANCOM (retail/FMCG), ODETTE (automotive Europe), VDA, EDIGAS, and others |
| **Message naming** | Numeric transaction set IDs (850, 810, 856) | Alphabetic message types (ORDERS, INVOIC, DESADV) |
| **Change process** | Periodic releases via maintenance requests | Directory releases twice yearly historically; status levels for messages |

[Inference: release cadence and adoption of specific versions vary by industry and region; partners frequently remain on older versions for years, so translators must support multiple versions concurrently.]

### Syntax and Structure

#### Common Structural Model

Both standards use a hierarchical structure:

```mermaid
flowchart TD
    A[Interchange: outermost envelope] --> B[Functional Group / Message Group]
    B --> C[Transaction Set / Message]
    C --> D[Segment]
    D --> E[Composite Data Element]
    E --> F[Component / Simple Data Element]
    D --> G[Simple Data Element]
```

| Level | ANSI X12 | UN/EDIFACT |
| --- | --- | --- |
| **Interchange envelope** | ISA … IEA | UNB … UNZ |
| **Group envelope** | GS … GE | UNG … UNE (optional) |
| **Document envelope** | ST … SE | UNH … UNT |
| **Segment** | e.g., BEG, PO1, N1 | e.g., BGM, LIN, NAD |
| **Composite element** | Yes (using component separator) | Yes (using component data element separator) |
| **Loops / groups** | Loops (e.g., PO1 loop) | Segment groups (SG1, SG2, ...) |

#### Delimiters and Special Characters

| Purpose | X12 | EDIFACT |
| --- | --- | --- |
| **Segment terminator** | Commonly `~` (defined in ISA) | `'` (apostrophe) |
| **Data element separator** | Commonly `*` (defined in ISA) | `+` |
| **Component element separator** | Commonly `>` or `:` (defined in ISA16) | `:` |
| **Repetition separator** | Commonly `^` (ISA11 in 5010) | `*` (in UNA, where supported) |
| **Release/escape character** | Not standard in X12 (avoid delimiters in data) | `?` |
| **Delimiter declaration** | Fixed positions in the ISA segment (106 characters) | Optional **UNA** service string advice segment |

**Key Points**

- X12's **ISA segment is fixed-length (106 characters)**, and the delimiters are read from specific positions of the ISA; translators must parse them from each interchange rather than assume defaults.
- EDIFACT uses the **UNA** segment (e.g., `UNA:+.? '`) to declare the separators, decimal mark, release character, and terminator; if UNA is absent, defaults apply.
- Data containing a delimiter character is a frequent failure cause: EDIFACT escapes it with the release character `?`, whereas X12 requires avoiding or replacing such characters.

#### Data Element Types

| X12 Type | Meaning | EDIFACT Format | Meaning |
| --- | --- | --- | --- |
| **AN** | Alphanumeric string | `an..35` | Alphanumeric, variable up to 35 |
| **ID** | Identifier from a code list | `an3` coded | Coded value |
| **N / N0-N9** | Implied-decimal numeric (N2 means two implied decimals) | `n..15` | Numeric variable length |
| **R** | Real number with explicit decimal | `n..15` with decimal mark | Numeric with decimal |
| **DT** | Date (CCYYMMDD or YYMMDD) | `n8` / format qualifier | Date via DTM format code (e.g., 102) |
| **TM** | Time (HHMM[SS]) | `n4` / `n6` | Time via DTM format code |
| **B** | Binary | Binary | Binary data |

X12 uses the notation `type min/max` in specifications (e.g., `AN 1/30`); EDIFACT uses `an..35` (up to 35), `an35` (fixed 35), `n..15`.

**Implied-decimal caution:** an X12 `N2` element containing `12345` represents `123.45`, while an `R` element containing `123.45` includes the decimal explicitly. Mishandling this is a classic source of price and quantity errors.

### ANSI X12 in Detail

#### X12 Interchange Envelope

Layout of an X12 interchange:

```text
ISA*...*                  Interchange Control Header
  GS*...*                 Functional Group Header
    ST*850*0001~          Transaction Set Header
      ... segments ...
    SE*<count>*0001~      Transaction Set Trailer
  GE*<sets>*<groupctl>~   Functional Group Trailer
IEA*<groups>*<intctl>~    Interchange Control Trailer
```

ISA segment (16 elements, fixed widths):

| Element | Name | Length | Notes |
| --- | --- | --- | --- |
| ISA01 | Authorization Information Qualifier | 2 | Usually `00` (none) |
| ISA02 | Authorization Information | 10 | Padded with spaces |
| ISA03 | Security Information Qualifier | 2 | Usually `00` |
| ISA04 | Security Information | 10 | Padded |
| ISA05 | Interchange ID Qualifier (sender) | 2 | e.g., `ZZ` (mutually defined), `01` (DUNS), `08` (UCC/GS1) |
| ISA06 | Interchange Sender ID | 15 | Padded with spaces |
| ISA07 | Interchange ID Qualifier (receiver) | 2 |  |
| ISA08 | Interchange Receiver ID | 15 | Padded |
| ISA09 | Interchange Date | 6 | YYMMDD |
| ISA10 | Interchange Time | 4 | HHMM |
| ISA11 | Repetition Separator | 1 | (5010) e.g., `^` |
| ISA12 | Interchange Control Version Number | 5 | e.g., `00501` |
| ISA13 | Interchange Control Number | 9 | Unique sequence |
| ISA14 | Acknowledgment Requested | 1 | `0` no, `1` yes |
| ISA15 | Usage Indicator | 1 | `P` production, `T` test |
| ISA16 | Component Element Separator | 1 | e.g., `>` |

GS segment (functional group header):

| Element | Name | Notes |
| --- | --- | --- |
| GS01 | Functional Identifier Code | e.g., `PO` (purchase orders), `IN` (invoices), `SH` (ship notices) |
| GS02 | Application Sender's Code | Trading partner ID |
| GS03 | Application Receiver's Code |  |
| GS04 | Date | CCYYMMDD |
| GS05 | Time | HHMM |
| GS06 | Group Control Number | Unique within interchange |
| GS07 | Responsible Agency Code | `X` (ASC X12) |
| GS08 | Version/Release/Industry Identifier | e.g., `005010` |

#### Common X12 Transaction Sets for MRP/ERP

| Code | Name | Direction (from buyer/ERP perspective) | Purpose |
| --- | --- | --- | --- |
| **850** | Purchase Order | Outbound (buyer) / Inbound (seller) | Order goods |
| **855** | Purchase Order Acknowledgment | Inbound (buyer) | Supplier confirms/changes order |
| **860** | Purchase Order Change Request (Buyer) | Outbound | Buyer changes an order |
| **865** | PO Change Acknowledgment/Request (Seller) | Inbound | Seller confirms/proposes change |
| **830** | Planning Schedule with Release Capability | Outbound | Forecast and material releases |
| **862** | Shipping Schedule | Outbound | Firm short-term shipping requirements |
| **856** | Ship Notice/Manifest (ASN) | Inbound | Advance shipping notice |
| **810** | Invoice | Inbound (buyer) | Supplier bills |
| **820** | Payment Order/Remittance Advice | Outbound | Payment and remittance details |
| **846** | Inventory Inquiry/Advice | Inbound/outbound | Supplier or consignment inventory levels |
| **852** | Product Activity Data | Inbound | Sales/stock data from retailer/distributor |
| **824** | Application Advice | Either | Application-level acceptance/rejection |
| **997** | Functional Acknowledgment | Either | Syntax-level acknowledgment (4010/5010) |
| **999** | Implementation Acknowledgment | Either | Enhanced acknowledgment (5010) |
| **864** | Text Message | Either | Free-text communication |
| **204** | Motor Carrier Load Tender | Outbound | Transport request |
| **990** | Response to a Load Tender | Inbound | Carrier response |
| **214** | Transportation Carrier Shipment Status | Inbound | Shipment tracking |
| **210** | Motor Carrier Freight Details and Invoice | Inbound | Freight invoicing |
| **753/754** | Request for Routing Instructions / Routing Instructions | Either | Routing guide processes |
| **940** | Warehouse Shipping Order | Outbound | Instruct warehouse/3PL to ship |
| **945** | Warehouse Shipping Advice | Inbound | 3PL confirms shipment |
| **943/944** | Warehouse Stock Transfer Shipment / Receipt Advice | Either | Stock transfers |
| **947** | Warehouse Inventory Adjustment Advice | Inbound | 3PL inventory adjustments |
| **832** | Price/Sales Catalog | Inbound | Product/price catalog |
| **875/880** | Grocery Products Purchase Order / Invoice | Either | Industry-specific variants |

[Inference: the exact set in use varies by industry and trading partner; retail, automotive, and healthcare use specialized subsets.]

#### Anatomy of an X12 850 Purchase Order

Key segments of the 850 (5010 conceptual view):

| Position | Segment | Name | Usage |
| --- | --- | --- | --- |
| Header | ST | Transaction Set Header | Mandatory |
| Header | BEG | Beginning Segment for Purchase Order | Mandatory (PO number, date, purpose, type) |
| Header | CUR | Currency | Optional |
| Header | REF | Reference Identification | Optional (repeatable; qualifiers) |
| Header | PER | Administrative Communications Contact | Optional |
| Header | DTM | Date/Time Reference | Optional (requested dates) |
| Header | FOB | F.O.B. Related Instructions | Optional |
| Header | ITD | Terms of Sale/Deferred Terms | Optional |
| Header | SAC | Service, Promotion, Allowance, or Charge Information | Optional |
| Loop N1 | N1, N2, N3, N4 | Name, Address, Geographic Location | Parties: ship-to, bill-to, vendor |
| Detail Loop PO1 | PO1 | Baseline Item Data | Mandatory per line |
| Detail | PID | Product/Item Description | Optional |
| Detail | REF, DTM, PO4, MEA | References, dates, packaging, measurements | Optional |
| Detail Loop SCH | SCH | Line Item Schedule | Optional (delivery schedule) |
| Summary | CTT | Transaction Totals | Line count and hash total |
| Trailer | SE | Transaction Set Trailer | Segment count and control number |

**Sample X12 850 (5010 style, illustrative; not a certified implementation):**

```text
ISA*00*          *00*          *ZZ*BUYERERP       *ZZ*SUPPLIER01     *250402*0930*^*00501*000000101*1*P*>~
GS*PO*BUYERERP*SUPPLIER01*20250402*0930*101*X*005010~
ST*850*0001~
BEG*00*SA*4500012345**20250402~
CUR*BY*USD~
REF*IA*V-100234~
DTM*002*20250425~
N1*ST*Plant 1000 Receiving*92*1000~
N3*100 Industrial Way~
N4*Dayton*OH*45402*US~
N1*BT*Buyer Corp Accounts Payable*92*BT001~
PO1*10*500*EA*12.35*PE*BP*AX-100-450*VP*SUP-9982~
PID*F****Hydraulic valve assembly~
SCH*250*EA***002*20250425~
SCH*250*EA***002*20250509~
PO1*20*1200*EA*0.85*PE*BP*BR-220-10*VP*SUP-1123~
PID*F****Bracket, zinc plated~
SCH*1200*EA***002*20250425~
CTT*2*1700~
SE*20*0001~
GE*1*101~
IEA*1*000000101~
```

**Reading the example:**

- `BEG*00*SA*4500012345**20250402`: purpose code `00` (original), PO type `SA` (stand-alone order), PO number `4500012345`, PO date `20250402`.
- `DTM*002*20250425`: date qualifier `002` (delivery requested).
- `N1*ST*...*92*1000`: entity code `ST` (ship-to), identification code qualifier `92` (assigned by buyer), ID `1000`.
- `PO1*10*500*EA*12.35*PE*BP*AX-100-450*VP*SUP-9982`: line `10`, quantity `500`, unit `EA`, unit price `12.35`, basis of unit price `PE` (price per each), buyer's part number (`BP`), vendor part number (`VP`).
- `SCH*250*EA***002*20250425`: schedule line of `250` each requested on `20250425`.
- `CTT*2*1700`: 2 line items, hash total `1700` (sum of quantities, as agreed by the IG).
- `SE*20*0001`: 20 segments in the transaction set (counting ST through SE inclusive), control number `0001` matching ST02.

#### X12 Control Rules

| Control Structure | Rule |
| --- | --- |
| **ST02 = SE02** | Transaction set control numbers must match |
| **SE01** | Count of segments from ST to SE inclusive |
| **GS06 = GE02** | Group control number consistency |
| **GE01** | Number of transaction sets in the group |
| **ISA13 = IEA02** | Interchange control number consistency |
| **IEA01** | Number of functional groups in the interchange |
| **Uniqueness** | Interchange control numbers should be unique per sender/receiver pair to support duplicate detection and acknowledgment reconciliation |

#### X12 Loops and Hierarchies

X12 uses **loops** (repeating segment groups), commonly initiated by a specific segment (e.g., `N1` starts the party loop; `PO1` starts the line loop). Some transactions (notably the 856 ASN and 830/862 in some IGs) use a **hierarchical (HL) structure** with parent-child levels.

Example HL structure of an 856 ASN (shipment, order, pack, item):

```text
HL*1**S~                      Shipment level
TD1*CTN25*4****G*180*LB~
TD5**2*UPSN*U*Ground~
REF*BM*BOL77821~
DTM*011*20250424~
N1*SF*Supplier Corp*92*SUP01~
N1*ST*Plant 1000*92*1000~
HL*2*1*O~                     Order level
PRF*4500012345~
HL*3*2*P~                     Pack level
MAN*GM*00003456780000012345~  Serial shipping container code (SSCC)
HL*4*3*I~                     Item level
LIN**BP*AX-100-450*VP*SUP-9982~
SN1**250*EA~
```

**Key Points**

- HL segments define `HL01` (hierarchical ID), `HL02` (parent ID), and `HL03` (level code such as `S` shipment, `O` order, `P` pack, `I` item, `T` tare).
- ASN structure (shipment-order-pack-item versus shipment-order-item) is dictated by the partner's IG and varies significantly.

#### X12 Functional Acknowledgments

| Acknowledgment | Description |
| --- | --- |
| **997** | Functional Acknowledgment: confirms receipt and syntactic acceptance/rejection of functional groups and transaction sets |
| **999** | Implementation Acknowledgment: 5010 replacement for 997 with more detailed syntax and IG-level error reporting |
| **TA1** | Interchange Acknowledgment: reports interchange-level (envelope) problems |
| **824** | Application Advice: business-level acceptance/rejection (e.g., invalid part number) |

Example 997:

```text
ST*997*0001~
AK1*PO*101~                  Functional group being acknowledged: PO, group control 101
AK2*850*0001~                Transaction set 850, control 0001
AK5*A~                       Transaction set accepted
AK9*A*1*1*1~                 Group accepted: 1 set included, 1 received, 1 accepted
SE*6*0001~
```

**Reconciliation logic:** track each outbound interchange/group/transaction control number and mark it "acknowledged" when a matching 997/999 arrives; alert on missing acknowledgments after a defined timeout.

### UN/EDIFACT in Detail

#### EDIFACT Structure

```text
UNA:+.? '                 Service String Advice (optional)
UNB+...'                  Interchange Header
  UNG+...'                Functional Group Header (optional)
    UNH+...'              Message Header
      ... segments ...
    UNT+<count>+<ref>'    Message Trailer
  UNE+<msgs>+<grpref>'    Functional Group Trailer
UNZ+<msgs or groups>+<intref>'   Interchange Trailer
```

| Segment | Name | Key Data |
| --- | --- | --- |
| **UNA** | Service String Advice | Separators: component `:`, element `+`, decimal `.`, release `?`, reserved space, terminator `'` |
| **UNB** | Interchange Header | Syntax identifier and version (e.g., `UNOC:3`), sender ID/qualifier, recipient ID/qualifier, date/time, interchange control reference, application reference, test indicator |
| **UNG/UNE** | Group Header/Trailer | Message group identification (used less frequently) |
| **UNH** | Message Header | Message reference number, message type (e.g., `ORDERS:D:96A:UN:EAN008`) |
| **UNT** | Message Trailer | Segment count and message reference number |
| **UNZ** | Interchange Trailer | Count of messages/groups and interchange control reference |

The **UNH** message identifier composite: `message type : version : release : controlling agency : association assigned code`, e.g., `ORDERS:D:96A:UN:EAN008` (message ORDERS, directory D.96A, controlled by UN, EANCOM subset code).

#### EDIFACT Syntax Levels and Character Sets

| Syntax Identifier | Character Set |
| --- | --- |
| **UNOA** | Uppercase Latin letters, digits, basic punctuation |
| **UNOB** | Adds lowercase letters (uppercase/lowercase basic) |
| **UNOC** | ISO 8859-1 (Latin-1), common for Western European text |
| **UNOD/UNOE/UNOF** | ISO 8859-2/5/7 (Central European, Cyrillic, Greek) |
| **UNOW/UNOY** | Unicode-based variants in later syntax versions (version 4) |

[Inference: syntax version (2, 3, 4) and character set choices must be agreed with each partner; incorrect character set declaration causes corrupted diacritics.]

#### Common EDIFACT Messages for MRP/ERP

| Message | Name | Approx. X12 Equivalent | Purpose |
| --- | --- | --- | --- |
| **ORDERS** | Purchase Order | 850 | Place an order |
| **ORDRSP** | Purchase Order Response | 855 | Order confirmation |
| **ORDCHG** | Purchase Order Change Request | 860 | Change an order |
| **DELFOR** | Delivery Schedule | 830 | Forecast / delivery schedule |
| **DELJIT** | Delivery Just in Time | 862 | Short-term firm shipping schedule |
| **DESADV** | Despatch Advice | 856 | Advance ship notice |
| **RECADV** | Receiving Advice | 861 | Goods receipt confirmation |
| **INVOIC** | Invoice | 810 | Invoice / credit note (by message function) |
| **REMADV** | Remittance Advice | 820 | Payment remittance details |
| **PAYORD / PAYMUL** | Payment Order / Multiple Payment Order | 820 (banking variants) | Payment instructions |
| **INVRPT** | Inventory Report | 846 | Inventory levels |
| **SLSRPT** | Sales Data Report | 852 | Sales/stock data |
| **PRICAT** | Price/Sales Catalogue | 832 | Catalog and prices |
| **PARTIN** | Party Information | (no direct) | Trading partner master data |
| **CONTRL** | Syntax and Service Report | 997/999 | Syntax acknowledgment |
| **APERAK** | Application Error and Acknowledgement | 824 | Application-level advice |
| **IFTMIN** | Instruction Message (transport) | 204 | Transport instruction |
| **IFTSTA** | International Multimodal Status Report | 214 | Shipment status |
| **IFCSUM** | Forwarding and Consolidation Summary | (various) | Consolidated shipment |
| **CUSDEC / CUSRES** | Customs Declaration / Response | (customs) | Import/export declaration |
| **IFTMBF / IFTMBC** | Booking Request / Confirmation | 300/301 (ocean) | Freight booking |
| **QUALITY / QALITY** | Quality Data Message | (various) | Quality data exchange |
| **MSCONS** | Metered Services Consumption Report | (utilities) | Metering data |

#### Anatomy of an EDIFACT ORDERS Message

Common segments (conceptual, D.96A / EANCOM style):

| Segment | Name | Usage |
| --- | --- | --- |
| **UNH** | Message Header | Mandatory |
| **BGM** | Beginning of Message | Document/message name code (e.g., `220` order), document number, message function (`9` original) |
| **DTM** | Date/Time/Period | Order date (`137`), requested delivery date (`2`) with format code |
| **FTX** | Free Text | Notes |
| **SG1 RFF/DTM** | Reference | Contract, quote, customer reference |
| **SG2 NAD** | Name and Address | Buyer (`BY`), supplier (`SU`), delivery party (`DP`), invoicee (`IV`) |
| **SG3/SG5** | Contacts, communication | Optional |
| **SG7 CUX** | Currencies | Order currency |
| **SG8 PAT** | Payment terms | Optional |
| **SG11 TOD** | Terms of delivery (Incoterms) | Optional |
| **SG25 LIN** | Line Item | Line number, item identification |
| **PIA** | Additional Product ID | Buyer/supplier item numbers |
| **IMD** | Item Description | Description |
| **QTY** | Quantity | Ordered quantity with qualifier (`21` ordered) |
| **SG29 PRI** | Price Details | Unit price with qualifier (`AAA` net price) |
| **SG30 RFF** | Line-level references | Optional |
| **SG28 DTM/SCC** | Delivery schedule | Optional |
| **UNS** | Section Control | Separates detail from summary (`S`) |
| **CNT** | Control Total | e.g., number of lines |
| **UNT** | Message Trailer | Segment count and reference |

**Sample EDIFACT ORDERS (illustrative; not a certified implementation):**

```text
UNA:+.? '
UNB+UNOC:3+BUYERERP:ZZZ+SUPPLIER01:ZZZ+250402:0930+000000101++ORDERS++++1'
UNH+1+ORDERS:D:96A:UN:EAN008'
BGM+220+4500012345+9'
DTM+137:20250402:102'
DTM+2:20250425:102'
NAD+BY+1000::92'
NAD+SU+V-100234::92'
NAD+DP+1000::92++Plant 1000 Receiving+100 Industrial Way+Dayton++45402+US'
CUX+2:USD:9'
LIN+1++AX-100-450:BP'
PIA+1+SUP-9982:SA'
IMD+F++:::Hydraulic valve assembly'
QTY+21:500:EA'
DTM+2:20250425:102'
PRI+AAA:12.35::PE'
LIN+2++BR-220-10:BP'
PIA+1+SUP-1123:SA'
IMD+F++:::Bracket, zinc plated'
QTY+21:1200:EA'
PRI+AAA:0.85::PE'
UNS+S'
CNT+2:2'
UNT+21+1'
UNZ+1+000000101'
```

**Reading the example:**

- `UNA:+.? '` declares component separator `:`, element separator `+`, decimal mark `.`, release character `?`, and terminator `'`.
- `UNB+UNOC:3+...`: syntax identifier `UNOC` version `3`; sender/recipient IDs with qualifier `ZZZ` (mutually defined); date/time; interchange control reference `000000101`; application reference `ORDERS`.
- `UNH+1+ORDERS:D:96A:UN:EAN008`: message reference `1`, message type `ORDERS`, directory `D.96A`, agency `UN`, association code `EAN008` (EANCOM).
- `BGM+220+4500012345+9`: document name code `220` (order), document number `4500012345`, message function `9` (original).
- `DTM+137:20250402:102`: date qualifier `137` (document date), value `20250402`, format `102` (CCYYMMDD).
- `NAD+BY+1000::92`: party qualifier `BY` (buyer), ID `1000`, code list agency `92` (assigned by buyer).
- `QTY+21:500:EA`: quantity qualifier `21` (ordered quantity), value `500`, unit `EA`.
- `PRI+AAA:12.35::PE`: price qualifier `AAA` (net price), amount, price type, and unit basis.
- `UNT+21+1`: 21 segments in the message (UNH through UNT inclusive), message reference `1`.
- `UNZ+1+000000101`: one message in the interchange, control reference matches UNB.

#### EDIFACT Control Rules

| Control Structure | Rule |
| --- | --- |
| **UNH reference = UNT reference** | Message reference numbers must match |
| **UNT count** | Segments from UNH to UNT inclusive |
| **UNB reference = UNZ reference** | Interchange control references match |
| **UNZ count** | Number of messages (or groups, if UNG used) in the interchange |
| **Uniqueness** | Interchange control reference should be unique per sender/recipient pair |

#### EDIFACT Acknowledgments

| Message | Purpose |
| --- | --- |
| **CONTRL** | Syntax and service report: acknowledges/rejects interchange, groups, messages with error codes |
| **APERAK** | Application-level error and acknowledgment: business validation results |

Example CONTRL (simplified):

```text
UNH+1+CONTRL:D:3:UN'
UCI+000000101+SUPPLIER01:ZZZ+BUYERERP:ZZZ+7'
UCM+1+ORDERS:D:96A:UN+7'
UNT+4+1'
```

Action codes in `UCI`/`UCM` (e.g., `7` acknowledged, `4` rejected) indicate acceptance status; error segments (`UCS`, `UCD`) identify the failing segment/element.

### X12 vs. EDIFACT Comparison

| Dimension | ANSI X12 | UN/EDIFACT |
| --- | --- | --- |
| **Governing organization** | ANSI ASC X12 | UN/CEFACT |
| **Regional strength** | North America | Europe, international/global trade, customs |
| **Document identifier** | 3-digit transaction set (850) | 6-letter message type (ORDERS) |
| **Segment tag** | 2–3 characters (BEG, PO1) | 3 letters (BGM, LIN) |
| **Segment terminator** | `~` (defined in ISA) | `'` |
| **Element separator** | `*` | `+` |
| **Component separator** | `>` or `:` | `:` |
| **Interchange envelope** | ISA/IEA | UNB/UNZ |
| **Group envelope** | GS/GE (required) | UNG/UNE (optional) |
| **Document envelope** | ST/SE | UNH/UNT |
| **Delimiter declaration** | Positions in fixed-length ISA | UNA segment (optional) |
| **Escape/release char** | None | `?` |
| **Repeating structure** | Loops | Segment groups |
| **Hierarchy** | HL segments (in some transactions) | Nesting via segment groups; `CPS` (consignment packing sequence) in DESADV |
| **Code lists** | X12 code lists | UN/EDIFACT code lists (UNCL) |
| **Syntax acknowledgment** | 997 / 999, TA1 | CONTRL |
| **Application acknowledgment** | 824 | APERAK |
| **Numeric representation** | N (implied decimal) and R (explicit) | Explicit decimals via decimal mark |
| **Dates** | CCYYMMDD in DT elements; DTM with qualifiers | DTM composite with format code (102 = CCYYMMDD, 203 = CCYYMMDDHHMM) |
| **Character set** | Basic/extended sets (defined by version and agreement) | Syntax identifiers UNOA–UNOF, UNOW/UNOY |
| **Industry subsets** | VICS (retail), automotive (AIAG), HIPAA and others | EANCOM (retail), ODETTE/VDA (automotive), EDIGAS, and others |

#### Semantic Mapping: Purchase Order Fields

| Business Concept | X12 850 | EDIFACT ORDERS | Typical ERP Field |
| --- | --- | --- | --- |
| PO number | BEG03 | BGM02 | PO number |
| PO date | BEG05 | DTM+137 | Document date |
| Purpose/function | BEG01 | BGM03 | Original/change/cancel indicator |
| Currency | CUR02 | CUX (SG7) | Document currency |
| Buyer / ship-to / vendor party | N1 loop (BY, ST, VN qualifiers) | NAD (BY, DP, SU qualifiers) | Partner functions |
| Line number | PO101 | LIN01 | Item number |
| Ordered quantity | PO102 | QTY (21) | Order quantity |
| Unit of measure | PO103 | QTY component 3 | Order unit |
| Unit price | PO104 | PRI | Net price |
| Buyer part number | PO106/107 (BP) | LIN03 / PIA | Material number |
| Vendor part number | PO108/109 (VP) | PIA (SA) | Vendor material number |
| Requested delivery date | DTM (002/010) or SCH06 | DTM+2 | Schedule line date |
| Line description | PID05 | IMD | Short text |
| Total lines | CTT01 | CNT (2) | Control total |

### Code Lists and Qualifiers

Qualifiers and code lists are the core of EDI semantics; the same field means different things depending on the qualifier.

| Concept | X12 Examples | EDIFACT Examples |
| --- | --- | --- |
| **Party type** | `ST` ship-to, `BT` bill-to, `VN` vendor, `SF` ship-from | `DP` delivery party, `IV` invoicee, `SU` supplier, `BY` buyer |
| **Identification qualifier** | `01` DUNS, `08` GS1/UCC, `92` assigned by buyer, `ZZ` mutually defined | `9` GLN (EAN), `92` assigned by buyer, `ZZZ` mutually defined |
| **Date qualifier** | `002` delivery requested, `011` shipped, `036` expiration | `2` delivery date requested, `137` document date, `35` delivery date actual |
| **Unit of measure** | `EA` each, `PC` piece, `KG` kilogram, `LB` pound | `EA`/`PCE` each/piece, `KGM` kilogram, `LBR` pound (UN/ECE Rec. 20 codes) |
| **Currency** | ISO 4217 (`USD`, `EUR`) | ISO 4217 |
| **Country** | ISO 3166 | ISO 3166 |
| **Price basis** | `PE` per each, `CT` contract, etc. | `AAA` net price, `AAB` gross price, etc. |
| **Payment terms** | ITD codes (`01` basic, `08` basic discount offered) | PAT codes |
| **Reason/status codes** | AK/824 code lists | CONTRL/APERAK code lists |

**Key Points**

- **UOM code mapping** is a frequent error area: X12 commonly uses `EA`, `PC`, `KG`, `LB`; EDIFACT/UN/ECE Recommendation 20 uses `PCE`, `KGM`, `LBR`, `MTR`, `LTR`. Maintain **cross-reference tables** per partner.
- **Qualifier explosion:** always confirm which qualifier values the trading partner IG permits; using an unlisted qualifier causes rejection even if the standard allows it.
- Code list versions are tied to the standard version; when partners upgrade, code values can change or be deprecated.

### Implementation Guides and Subsets

The base standard is deliberately flexible; real exchanges follow an **implementation guide**.

| IG Element | Purpose |
| --- | --- |
| **Version and transaction/message list** | Which standard version and documents are used |
| **Segment usage** | Mandatory, conditional, or not used per segment |
| **Element usage** | Required, optional, or not used, with allowed code values |
| **Loops/group limits** | Maximum repeats for lines, parties, schedules |
| **Business rules** | e.g., "SCH date required when PO1 quantity is split", tolerance rules |
| **Sample documents** | Reference examples for testing |
| **Acknowledgment requirements** | 997/999/CONTRL expectations and timing (SLA) |
| **Identification** | Qualifier/ID combinations, ISA/GS/UNB addressing |
| **Communications** | Protocol, certificates, schedules, test/production identifiers |
| **Testing and certification** | Required test scenarios and go-live process |

Well-known industry subsets include EANCOM (GS1, retail/FMCG on EDIFACT), ODETTE and VDA (European automotive), AIAG (North American automotive), VICS (retail on X12), and various logistics and healthcare subsets. [Inference: subset names, ownership, and status may change; confirm current specifications with the relevant industry body.]

### Transport and Communication Protocols

| Protocol | Description | Security | Receipts | Typical Use |
| --- | --- | --- | --- | --- |
| **VAN (Value-Added Network)** | Store-and-forward mailboxes operated by a provider | Provider-managed; partner authentication | Provider audit trail; interchange acknowledgments | Multi-partner connectivity, legacy environments |
| **AS2** | HTTP/HTTPS-based, S/MIME encrypted and signed, with MDN | Signing and encryption certificates; TLS | Signed MDN provides non-repudiation of receipt | Retail, manufacturing, direct partner exchange |
| **AS4** | Web-services-based successor (ebMS 3.0 profile) | WS-Security, signing/encryption | Receipts via ebMS | Government and European e-business networks |
| **SFTP/FTPS** | Secure file transfer | SSH keys or TLS certificates | File-level only (needs EDI acks) | Common, simple bilateral exchange |
| **HTTPS/API upload** | Partner or network-provided APIs | TLS, tokens | Application-defined | Cloud EDI providers |
| **OFTP2** | Odette File Transfer Protocol v2 | Signing/encryption | Signed receipts | European automotive |
| **X.400** | Legacy messaging service | Provider-defined | Delivery reports | Legacy European use [Inference: declining] |
| **Email (SMTP) with S/MIME** | Emailed EDI attachments | S/MIME | Limited | Small/legacy scenarios |

```mermaid
sequenceDiagram
    participant B as Buyer EDI Gateway
    participant S as Supplier EDI Gateway

    B->>B: Translate ERP PO to X12 850 or EDIFACT ORDERS
    B->>B: Sign and encrypt (AS2)
    B->>S: HTTPS POST (AS2 message)
    S->>S: Verify signature, decrypt
    S-->>B: Signed MDN (receipt)
    S->>S: Validate syntax, generate acknowledgment
    S->>B: 997/999 or CONTRL
    S->>S: Translate to supplier ERP order
    S->>B: 855 or ORDRSP (application response)
```

**Key Points**

- **Three acknowledgment layers exist:** transport receipt (AS2 MDN / SFTP success), syntax acknowledgment (997/999/CONTRL), and application acknowledgment (855/ORDRSP/824/APERAK). Each answers a different question.
- An MDN proves the message arrived intact at the partner's AS2 endpoint; it does **not** prove the ERP accepted the order.

### Translation and Mapping Architecture

```mermaid
flowchart LR
    A[Inbound EDI File] --> B[Envelope Parsing and Delimiter Detection]
    B --> C[Syntax Validation vs Standard and IG]
    C -- Fail --> D[Generate 997/999/CONTRL Reject]
    C -- Pass --> E[Generate 997/999/CONTRL Accept]
    C -- Pass --> F[Map EDI to Canonical / ERP Format]
    F --> G[Business Validation: item exists, price, UOM, dates]
    G -- Fail --> H[Error Queue and Application Advice 824/APERAK]
    G -- Pass --> I[Post to ERP: IDoc / API / File]
    I --> J[Confirmation and Audit Log]
```

#### Translator Responsibilities

| Function | Description |
| --- | --- |
| **Envelope handling** | Parse ISA/GS/ST or UNA/UNB/UNH, detect delimiters, manage control numbers |
| **Syntax validation** | Check segment order, mandatory elements, data types, lengths, code lists, and IG rules |
| **Mapping** | Convert between EDI and internal formats using visual maps or scripts |
| **Enveloping** | Build outbound interchange/group/document envelopes with correct control numbers |
| **Partner profile management** | Store IDs, qualifiers, versions, delimiters, acknowledgment rules, endpoints |
| **Acknowledgment generation/reconciliation** | Produce and match 997/999/CONTRL and track overdue acks |
| **Duplicate detection** | Reject or flag repeated control numbers |
| **Archival and audit** | Retain original documents and processing history for compliance |
| **Error handling and alerts** | Route failures to operators with clear diagnostics |
| **Monitoring** | Dashboards for volumes, failures, acknowledgment status |

#### Internal Formats on the ERP Side

| Internal Representation | Notes |
| --- | --- |
| **IDoc-style intermediate documents** | Segment-based ERP interchange formats (e.g., ORDERS05, DESADV01, INVOIC02 in SAP ecosystems) |
| **Flat files / CSV** | Legacy or simple integrations |
| **XML/JSON canonical** | Neutral intermediate format used by iPaaS and hubs |
| **API payloads** | OData/REST/SOAP calls to ERP services |
| **Staging tables** | Database-based landing zones before posting |

#### Mapping Example: X12 850 to Canonical JSON (Python)

This example parses a simplified X12 850 (no full compliance engine) and maps it to a canonical structure.

```python
def parse_x12(raw: str):
    seg_term = raw[105]          # ISA is 106 chars; char at index 105 is segment terminator
    elem_sep = raw[3]            # element separator follows 'ISA'
    comp_sep = raw[104]          # ISA16 component separator
    segments = [s.strip() for s in raw.split(seg_term) if s.strip()]
    return [s.split(elem_sep) for s in segments], comp_sep

def map_850_to_canonical(segments):
    order = {"header": {}, "parties": [], "lines": []}
    current_line = None

    for seg in segments:
        tag = seg[0]

        if tag == "BEG":
            order["header"]["poNumber"] = seg[3]
            order["header"]["poDate"] = seg[5]
            order["header"]["purpose"] = {"00": "ORIGINAL", "05": "REPLACE"}.get(seg[1], seg[1])

        elif tag == "CUR" and len(seg) > 2:
            order["header"]["currency"] = seg[2]

        elif tag == "N1":
            order["parties"].append({"role": seg[1], "name": seg[2],
                                     "idQualifier": seg[3] if len(seg) > 3 else None,
                                     "id": seg[4] if len(seg) > 4 else None})

        elif tag == "PO1":
            current_line = {
                "lineNo": seg[1],
                "qty": float(seg[2]),
                "uom": seg[3],
                "unitPrice": float(seg[4]),
                "identifiers": {},
                "schedules": [],
            }
            # Product ID qualifier/value pairs start at position 6 (PO106, PO107, ...)
            for i in range(6, len(seg) - 1, 2):
                current_line["identifiers"][seg[i]] = seg[i + 1]
            order["lines"].append(current_line)

        elif tag == "SCH" and current_line is not None:
            current_line["schedules"].append({
                "qty": float(seg[1]), "uom": seg[2], "date": seg[6] if len(seg) > 6 else None
            })

    return order
```

**Output (abbreviated):**

```json
{
  "header": {"poNumber": "4500012345", "poDate": "20250402", "purpose": "ORIGINAL", "currency": "USD"},
  "parties": [
    {"role": "ST", "name": "Plant 1000 Receiving", "idQualifier": "92", "id": "1000"},
    {"role": "BT", "name": "Buyer Corp Accounts Payable", "idQualifier": "92", "id": "BT001"}
  ],
  "lines": [
    {"lineNo": "10", "qty": 500.0, "uom": "EA", "unitPrice": 12.35,
     "identifiers": {"BP": "AX-100-450", "VP": "SUP-9982"},
     "schedules": [{"qty": 250.0, "uom": "EA", "date": "20250425"},
                   {"qty": 250.0, "uom": "EA", "date": "20250509"}]}
  ]
}
```

**Key Points**

- This parser is a teaching sketch: production translators handle loops, HL hierarchies, repetition separators, optional/conditional segments, version differences, and IG validation.
- Delimiters are read from the ISA rather than hard-coded.
- The quantity/price conversion uses `float` for brevity; production financial handling should use decimal types to avoid rounding errors.

#### Mapping Example: Canonical to EDIFACT ORDERS (Python)

```python
def to_edifact_orders(order, sender, receiver, ctrl_ref):
    esc = lambda s: (s.replace("?", "??").replace("'", "?'")
                       .replace("+", "?+").replace(":", "?:"))
    segs = []
    segs.append(f"UNH+1+ORDERS:D:96A:UN:EAN008")
    segs.append(f"BGM+220+{esc(order['header']['poNumber'])}+9")
    segs.append(f"DTM+137:{order['header']['poDate']}:102")
    segs.append(f"CUX+2:{order['header']['currency']}:9")

    for p in order["parties"]:
        role = {"ST": "DP", "BT": "IV", "VN": "SU"}.get(p["role"], "BY")
        segs.append(f"NAD+{role}+{esc(p['id'])}::92")

    for ln in order["lines"]:
        segs.append(f"LIN+{ln['lineNo']}++{esc(ln['identifiers'].get('BP',''))}:BP")
        if "VP" in ln["identifiers"]:
            segs.append(f"PIA+1+{esc(ln['identifiers']['VP'])}:SA")
        segs.append(f"QTY+21:{ln['qty']:g}:{ln['uom']}")
        segs.append(f"PRI+AAA:{ln['unitPrice']:.2f}::PE")

    segs.append("UNS+S")
    segs.append(f"CNT+2:{len(order['lines'])}")
    segs.append(f"UNT+{len(segs)+1}+1")            # count includes UNH..UNT

    body = "'".join(segs) + "'"
    unb = f"UNB+UNOC:3+{sender}:ZZZ+{receiver}:ZZZ+250402:0930+{ctrl_ref}"
    return f"UNA:+.? '{unb}'{body}UNZ+1+{ctrl_ref}'"
```

**Key Points**

- The release character `?` must be applied to data containing `'`, `+`, `:`, or `?` itself.
- The `UNT` segment count includes `UNH` and `UNT`; the sketch computes it from the segment list.
- The UOM in the example is passed through; real mappings translate ERP UOM to UN/ECE codes via cross-reference tables.

#### Validation Rules Example (Python)

```python
def validate_850(order, master_data):
    errors = []
    h = order["header"]

    if not h.get("poNumber"):
        errors.append(("E001", "BEG03 PO number missing"))
    if h.get("currency") not in master_data["currencies"]:
        errors.append(("E002", f"Unsupported currency {h.get('currency')}"))

    seen_lines = set()
    for ln in order["lines"]:
        if ln["lineNo"] in seen_lines:
            errors.append(("E010", f"Duplicate line number {ln['lineNo']}"))
        seen_lines.add(ln["lineNo"])

        material = master_data["material_xref"].get(ln["identifiers"].get("BP"))
        if material is None:
            errors.append(("E011", f"Unknown buyer part {ln['identifiers'].get('BP')} on line {ln['lineNo']}"))

        if ln["uom"] not in master_data["uom_map"]:
            errors.append(("E012", f"Unmapped UOM {ln['uom']} on line {ln['lineNo']}"))

        sched_total = sum(s["qty"] for s in ln["schedules"])
        if ln["schedules"] and abs(sched_total - ln["qty"]) > 1e-9:
            errors.append(("E013", f"Schedule qty {sched_total} != line qty {ln['qty']} on line {ln['lineNo']}"))

        if ln["unitPrice"] < 0:
            errors.append(("E014", f"Negative price on line {ln['lineNo']}"))

    return errors
```

**Key Points**

- **Syntactic validation** (structure) is distinct from **business validation** (master data, tolerances). Syntax errors produce 997/999/CONTRL rejections; business errors typically produce 824/APERAK or a business-level 855/ORDRSP with reject codes.
- Partners often expect **specific error codes**; IGs define the codes to return.

### Inbound and Outbound Processes in MRP/ERP

#### Outbound: Purchase Orders and Forecasts to Suppliers

```mermaid
flowchart TD
    A[MRP Run Creates Planned Orders] --> B[Buyer Converts to POs or Scheduling Agreements]
    B --> C[ERP Output Determination Triggers EDI]
    C --> D[Extract to IDoc / Canonical Message]
    D --> E[Translator Maps to 850 / ORDERS or 830 / DELFOR]
    E --> F[Envelope, Sign, Transmit via AS2 / VAN]
    F --> G[Track Acknowledgments 997 / CONTRL and 855 / ORDRSP]
    G --> H{Ack Received in SLA?}
    H -- No --> I[Alert Buyer / Resend]
    H -- Yes --> J[Update PO Confirmation Data in ERP]
```

#### Inbound: ASN, Invoice, and Order Acknowledgment from Suppliers

```mermaid
flowchart TD
    A[Supplier Sends 856 / DESADV] --> B[Translator Validates and Acks]
    B --> C[Map to Inbound Delivery / Expected Receipt in ERP]
    C --> D[Warehouse Receives Against ASN]
    D --> E[Goods Receipt Posted]
    A2[Supplier Sends 810 / INVOIC] --> B2[Translator Validates and Acks]
    B2 --> C2[Map to Vendor Invoice]
    C2 --> D2[Three-Way Match: PO, GR, Invoice]
    D2 -- Match --> E2[Post Invoice for Payment]
    D2 -- Mismatch --> F2[Exception Workflow]
```

Three-way match tolerance logic (conceptual):

$$\left| \frac{P_{inv} - P_{po}}{P_{po}} \right| \le \tau_{price} \quad \land \quad \left| \frac{Q_{inv} - Q_{gr}}{Q_{gr}} \right| \le \tau_{qty}$$

where $P_{inv}$ is invoice unit price, $P_{po}$ is PO price, $Q_{inv}$ is invoiced quantity, $Q_{gr}$ is goods receipt quantity, and $\tau_{price}$, $\tau_{qty}$ are tolerance thresholds (business-defined).

#### Planning Schedules: 830/DELFOR and 862/DELJIT

Forecast and material release documents communicate demand horizons:

| Aspect | Details |
| --- | --- |
| **Firm horizon** | Quantities the buyer commits to; supplier should produce/ship |
| **Trade-off (semi-firm) horizon** | Quantities the supplier should plan material for; limited flexibility |
| **Forecast (planning) horizon** | Non-binding projections |
| **Cumulative quantities** | Running totals shipped/received used to reconcile |
| **Discrete vs. cumulative** | Schedules can be expressed per period or cumulative; misinterpretation causes over/under supply |

Cumulative reconciliation:

$$CUM_{required}(t) = CUM_{received}(t_0) + \sum_{i=1}^{t} D_i$$

where $D_i$ is demand in period $i$, and the supplier compares its cumulative shipped quantity with $CUM_{required}$ to determine the remaining requirement [Inference: exact cumulative conventions and reset rules are defined in each customer's IG and vary by industry].

Example X12 830 fragment (illustrative):

```text
BFR*05**A*DL*20250402*20250630*20250402~
N1*ST*Plant 1000*92*1000~
LIN**BP*AX-100-450*VP*SUP-9982~
UIT*EA~
QTY*38*4200~
FST*250*C*D*20250425~
FST*250*C*D*20250509~
FST*500*D*W*20250516~
FST*800*A*W*20250601~
```

Here `QTY*38` gives the cumulative quantity received, `FST` segments provide forecast quantity, forecast qualifier (`C` firm, `D` planning/forecast, `A` immediate), timing qualifier (`D` discrete day, `W` week), and date. [Inference: code meanings shown are typical; verify against the exact version and IG.]

### Advanced Topics

#### Handling Changes and Cancellations

| Scenario | X12 | EDIFACT |
| --- | --- | --- |
| **Original order** | BEG01 = `00` | BGM03 = `9` |
| **Replace/change** | BEG01 = `05` (replace) or use 860 | BGM03 = `5` (replace) or ORDCHG |
| **Cancel** | BEG01 = `03` (delete) or 860 with cancel codes | BGM03 = `1` (cancellation) |
| **Acknowledge with changes** | 855 with line-level ACK codes | ORDRSP with line action codes |

Conflicts arise when the supplier has already shipped; the IG defines cutoffs and freeze windows.

#### Duplicate and Sequence Handling

- **Duplicate interchange detection:** compare sender/receiver/control number (and optionally content hash).
- **Gaps:** missing control numbers may indicate lost documents; reconcile with the partner.
- **Ordering:** EDI has no inherent ordering guarantee across interchanges; use document dates, change sequence numbers, or version fields in the business logic.

Idempotent inbound handler sketch:

```python
def process_inbound(interchange):
    key = (interchange.sender_id, interchange.receiver_id, interchange.control_number)
    if seen_store.exists(key):
        send_ack(interchange, status="ACCEPTED_DUPLICATE")   # ack but do not reprocess
        return "DUPLICATE"
    seen_store.add(key)
    ...
```

#### Test and Production Indicators

- X12: ISA15 `T` (test) or `P` (production).
- EDIFACT: UNB test indicator element (value `1` indicates test).

Never route test interchanges into production posting; enforce with environment-specific partner profiles and validation.

#### Character Sets and Localization

| Concern | Guidance |
| --- | --- |
| **Special characters (ä, é, ñ, Cyrillic, CJK)** | EDIFACT: declare the appropriate syntax identifier (UNOC, UNOE, UNOW/UNOY); X12: limited by the character set agreed and version (extended character sets exist but adoption varies) |
| **Delimiters in free text** | Escape (EDIFACT) or sanitize (X12) |
| **Decimal marks** | EDIFACT UNA defines the decimal mark (`.` or `,`); ensure the mapping honors it |
| **Time zones** | Dates/times are often local without zone; agree on a convention or use zone-carrying qualifiers |
| **Address formats** | Map to country-specific fields carefully |

#### Version Migration (e.g., X12 4010 to 5010; EDIFACT D.96A to D.01B)

Migrating versions requires:

1. **Gap analysis** of segment/element differences and code list changes.
2. **Map redevelopment** (often forked from existing maps).
3. **Partner coordination** (dual-support period, cutover schedule).
4. **Acknowledgment changes** (e.g., 997 → 999 in X12 5010 environments).
5. **Regression testing** with representative and edge-case documents.
6. **Parallel operation** and reconciliation.

#### Legal, Audit, and Compliance

| Concern | Consideration |
| --- | --- |
| **Legal validity of electronic documents** | Trading partner agreements define that EDI documents are binding; jurisdictions vary [Inference: consult legal counsel] |
| **Retention** | Retain originals and acknowledgments per statutory and contractual rules |
| **Non-repudiation** | AS2 signed MDNs and message logs support evidence |
| **Tax and e-invoicing regulations** | Some countries mandate specific invoice formats or clearance models beyond generic EDI |
| **Data protection** | Personal data in partner contacts or shipping addresses must follow privacy requirements |
| **Segregation of duties** | Control who can change maps, partner profiles, and certificates |

### Testing and Certification

```mermaid
flowchart TD
    A[Obtain Partner IG and Sample Files] --> B[Configure Partner Profile: IDs, qualifiers, versions, protocol]
    B --> C[Develop / Adapt Maps]
    C --> D[Unit Test Maps with Sample and Edge Cases]
    D --> E[Connectivity Test: AS2/SFTP/VAN, certificates]
    E --> F[Syntax Validation Test: envelopes, acks 997/999/CONTRL]
    F --> G[End-to-End Business Test: PO to ASN to Invoice]
    G --> H[Partner Certification / Sign-off]
    H --> I[Parallel or Pilot Production]
    I --> J[Go-Live and Hypercare]
```

| Test Category | Purpose | Examples |
| --- | --- | --- |
| **Connectivity** | Verify transport and security | AS2 partner profiles, certificate exchange, SFTP keys |
| **Syntax** | Envelope, segment, and element validation | Missing mandatory elements, wrong lengths, invalid codes |
| **Semantic/business** | ERP posting logic | Unknown material, closed PO, wrong UOM |
| **Acknowledgment** | Correct generation and reconciliation | 997/999/CONTRL accept and reject scenarios |
| **Volume/performance** | Peak loads | Month-end invoice bursts, large 830 schedules |
| **Negative testing** | Robustness | Duplicate interchanges, truncated files, bad delimiters, wrong encoding |
| **Version/regression** | Upgrade safety | Compare outputs before/after map changes |
| **Recovery** | Resilience | Resend, reprocess, out-of-order documents |

Sample test matrix for the 850:

| Case | Input Variation | Expected Result |
| --- | --- | --- |
| T01 | Minimal valid order, 1 line | Accepted; ERP sales/purchase order created |
| T02 | Multi-line with schedules | Lines and schedule lines mapped correctly |
| T03 | Split delivery dates | Schedule lines aggregated to quantity |
| T04 | Unknown buyer part | 824/APERAK reject with code; no ERP document |
| T05 | Unsupported UOM | Reject with UOM error code |
| T06 | Duplicate ISA control number | Duplicate flagged; no reprocessing |
| T07 | Delimiter in description | Handled (EDIFACT release char / X12 sanitation) |
| T08 | Replacement PO (BEG01 = 05) | Existing order updated; change logged |
| T09 | Cancellation | Order cancelled or flagged per rules |
| T10 | Segment count mismatch (SE01) | Syntax rejection (997/999/CONTRL) |

### Monitoring and Operations

| Capability | Description |
| --- | --- |
| **Document tracking** | Track each document from receipt through ERP posting with correlation IDs (PO number, ASN number, invoice number) |
| **Acknowledgment monitoring** | Alert when 997/999/CONTRL/MDN not received within SLA |
| **Error queues** | Central queue with reason codes, ownership, and reprocess controls |
| **Volume/latency dashboards** | Documents per partner per hour; end-to-end latency |
| **Partner scorecards** | Acceptance rates, error rates, late ASNs, invoice accuracy |
| **Certificate management** | Expiry monitoring for AS2/TLS/S-MIME certificates |
| **Archive search** | Retrieve original and translated documents by key fields |
| **Runbooks** | Standard procedures for resend, replay, partner outage, map hotfix |

Key operational metrics:

$$AckRate = \frac{N_{acks\ received\ in\ SLA}}{N_{documents\ sent}} \times 100\%$$



$$RejectRate = \frac{N_{rejected}}{N_{received}} \times 100\%$$



$$STPRate = \frac{N_{auto\text{-}processed\ without\ manual\ touch}}{N_{received}} \times 100\%$$

where $STPRate$ is the straight-through processing rate, a primary EDI efficiency indicator.

### Onboarding Trading Partners

| Step | Activity |
| --- | --- |
| 1. **Scope** | Determine required documents (850, 855, 856, 810...) and direction |
| 2. **Obtain IG** | Receive partner specifications and sample files |
| 3. **Exchange identifiers** | ISA/GS/UNB IDs and qualifiers, test/production values |
| 4. **Agree transport** | AS2/VAN/SFTP endpoints, certificates, IP allow-lists |
| 5. **Configure profile** | Partner record with versions, delimiters, ack rules |
| 6. **Build/adapt maps** | Reuse base maps and apply partner-specific rules |
| 7. **Test** | Connectivity, syntax, business scenarios |
| 8. **Certify** | Partner sign-off or scorecard approval |
| 9. **Go-live** | Production cutover with hypercare |
| 10. **Sustain** | Monitor KPIs, manage changes and certificate renewals |

Partner profile representation (YAML, illustrative):

```yaml
partner:
  id: SUPPLIER01
  name: "Supplier Corp"
  standard: X12
  version: "005010"
  identifiers:
    isa_qualifier: ZZ
    isa_id: "SUPPLIER01     "
    gs_id: "SUPPLIER01"
  delimiters:
    element: "*"
    segment: "~"
    component: ">"
    repetition: "^"
  transport:
    protocol: AS2
    endpoint: https://edi.supplier.example/as2
    mdn: signed_sync
    encryption: AES256
    signing: SHA256
  documents:
    outbound: [850, 860, 830, 820]
    inbound: [855, 856, 810, 997]
  acknowledgments:
    functional: 997
    timeout_minutes: 240
    application: 855
  uom_crosswalk: uom_x12_supplier01
  environments:
    test:  { isa15: T, isa_id: "SUPPLIER01T    " }
    prod:  { isa15: P, isa_id: "SUPPLIER01     " }
```

### Modern Context: EDI Alongside APIs and New Standards

| Trend | Description | Relationship to EDI |
| --- | --- | --- |
| **API-based B2B** | REST/JSON APIs for real-time order, availability, and tracking | Complements EDI; often used for real-time queries while EDI handles bulk documents |
| **XML standards** | UBL, cXML, RosettaNet, GS1 XML, OAGIS | Alternative document formats used in specific ecosystems |
| **E-invoicing networks** | Peppol, national clearance systems (regulated) | Regulated invoice exchange may replace or wrap EDI invoices |
| **Cloud EDI / B2B networks** | Managed translation and connectivity services | Reduces infrastructure ownership; common in mid-market |
| **iPaaS with B2B modules** | Integration platforms embedding EDI capabilities | Consolidates EDI with app integration |
| **Blockchain/shared ledgers** | Proposed for supply chain transparency | Adjunct rather than replacement [Inference: adoption remains limited and varies] |
| **JSON representations of X12/EDIFACT** | Tools convert EDI to JSON/XML for developer-friendly processing | Same semantics, easier tooling |
| **Real-time event notifications** | Webhooks/events for status updates | Supplement batch EDI |

[Inference: many large enterprises continue to run X12/EDIFACT for years because of installed partner bases, contractual requirements, and reliability, even while adding APIs.]

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the standard as the specification | Rejected documents; endless partner rework | Always build to the partner IG, not just the base standard |
| Hard-coded delimiters | Parse failures on partners using different separators | Read delimiters from ISA/UNA per interchange |
| Ignoring release character (EDIFACT) | Truncated or corrupted data | Escape `?`, `'`, `+`, `:` in data |
| Delimiter characters in X12 free text | Broken segments | Sanitize or replace disallowed characters before enveloping |
| Implied decimal misinterpretation | Price/quantity off by orders of magnitude | Honor N vs. R types; unit-test numeric conversion |
| UOM and code mismatches | ERP posting errors, wrong quantities | Maintain per-partner cross-reference tables; validate before posting |
| Confusing acknowledgment layers | False confidence that orders were accepted | Monitor MDN, 997/999/CONTRL, and application acks separately |
| Non-unique control numbers | Duplicate detection failures, ack mismatch | Use reliable sequence generators per sender/receiver pair |
| Segment count errors (SE01/UNT01) | Syntax rejections | Compute counts programmatically in enveloping logic |
| Time zone/date ambiguity | Wrong due dates | Agree date/time conventions; normalize in maps |
| Wrong ID qualifiers (ZZ vs. 01 vs. 08) | Partner cannot route or accept | Verify qualifier/ID pairs in partner profile testing |
| No duplicate protection | Double orders/payments | Duplicate detection plus idempotent ERP posting |
| Insufficient negative testing | Production surprises | Include malformed, boundary, and error-scenario tests |
| Version drift among partners | Multiple map versions to maintain | Version-aware maps; retire old versions with partner agreement |
| Unmonitored acknowledgment timeouts | Lost orders unnoticed | Automated overdue-ack alerts and resend procedures |
| Certificate expiry | Sudden AS2 outages | Certificate monitoring with advance renewal workflow |
| Manual re-keying of rejects | Error-prone, slow | Structured error queues with correction and reprocess tooling |
| Overcustomized maps per partner | High maintenance | Canonical model and reusable map components; partner-specific overrides only where required |
| Ignoring cumulative quantity logic in schedules | Shortages or overshipments | Explicit reconciliation of cumulative quantities and reset rules |
| Sending test data to production | Bad transactions in live ERP | Enforce test/production indicators and separate endpoints |
| No archive of originals | Weak audit and dispute resolution | Retain raw inbound/outbound documents with metadata |

### Governance Checklist

- Trading partner agreements and implementation guides collected and version-controlled.
- Partner profiles document IDs, qualifiers, versions, delimiters, transport, and acknowledgment SLAs.
- Standard versions and code list versions supported are inventoried per partner.
- Canonical or reference mapping strategy defined; UOM, currency, and code cross-reference tables governed by data owners.
- Syntax and business validation rules documented, tested, and mapped to error codes.
- Control number generation is unique, monitored, and recoverable after failure.
- Three-layer acknowledgment monitoring (transport, syntax, application) implemented with alerts.
- Duplicate detection and idempotent ERP posting implemented.
- Test/production separation enforced technically and procedurally.
- Certificates, keys, and endpoints managed with expiry monitoring and rotation procedures.
- Archive and retention aligned to legal and audit requirements.
- Segregation of duties for map changes, partner onboarding, and production releases.
- Operational runbooks, on-call ownership, and escalation paths defined.
- Metrics dashboard covers STP rate, reject rate, ack rate, latency, and partner scorecards.
- Version upgrade and partner migration plan maintained.
- Disaster recovery and failover tested for gateway, translator, and connectivity components.

### Conclusion

ANSI X12 and UN/EDIFACT are the two foundational EDI standards that continue to carry a large share of B2B transactions in manufacturing, retail, logistics, and finance. They share a common conceptual architecture of enveloped interchanges, documents composed of segments and elements, code-list-driven semantics, and layered acknowledgments, but they differ in syntax, envelope conventions, terminology, regional adoption, and governance. For MRP and ERP programs, the practical challenge is less about parsing the syntax than about **mapping business semantics accurately**, honoring **trading partner implementation guides**, managing **code lists, units of measure, and qualifiers**, enforcing **control-number and acknowledgment discipline**, and building **monitoring and exception handling** that keeps orders, ASNs, schedules, and invoices flowing with high straight-through processing. Organizations increasingly pair EDI with APIs, XML formats, iPaaS platforms, and regulated e-invoicing networks, so a durable design uses a canonical internal model, partner-profile-driven configuration, and clear governance, while recognizing that specific standard versions, code values, and partner conventions vary and must always be validated against current specifications and each partner's requirements.

### Related Topics

- EDI Translation, Mapping, and Gateway Architecture
- AS2, AS4, SFTP, and VAN Connectivity for B2B
- Trading Partner Onboarding and Implementation Guides
- IDocs and ERP Inbound/Outbound Interface Processing
- E-Invoicing Standards (Peppol, UBL, National Clearance Models)
- XML and JSON B2B Standards (cXML, RosettaNet, GS1 XML, OAGIS)
- Supplier Collaboration: Forecasts, Scheduling Agreements, and VMI
- Advance Ship Notice and Receiving Automation
- Integration Platform as a Service and Cloud B2B Networks
- Integration Monitoring, Acknowledgment Tracking, and Error Handling