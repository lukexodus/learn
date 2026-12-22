## Business to Business Integration and Supplier Portals


### Overview and Purpose

**Business to business (B2B) integration** is the set of technologies, standards, processes and agreements that let separate organizations exchange business data automatically between their information systems. In supply chains, it covers purchase orders, acknowledgments, forecasts, ship notices, invoices, inventory positions, quality records and compliance documents.

A **supplier portal** is a web-based application, operated by the buying organization or a third-party network, through which suppliers interact with the buyer's processes. Typical functions include viewing orders, confirming dates, submitting ship notices and invoices, maintaining company profiles, uploading certifications and reviewing performance scorecards.

In a **tiered supply structure**, the focal company buys from Tier 1 suppliers, who buy from Tier 2 suppliers, and so on. Partners differ widely in technical maturity. Large Tier 1 suppliers often run ERP systems with EDI or API capability. Smaller or deeper-tier suppliers frequently rely on spreadsheets, email and accounting packages. A B2B architecture must therefore offer several connectivity options at once and normalize everything into one internal representation.

**Key Points**

- B2B integration is as much about partner onboarding, agreements and governance as it is about technology.
- A supplier portal is the inclusion channel for partners that cannot integrate system to system, and a collaboration channel for those that can.
- A B2B gateway or hub decouples partner-facing formats from internal systems, so partner variety does not leak into the ERP.
- Identity, data ownership, confidentiality and auditability are architectural requirements, not afterthoughts.
- Vendor products and standards change. Verify current specifications before implementation.

### B2B Integration Scope

| Dimension | Description | Examples |
| --- | --- | --- |
| Transactional exchange | Documents that drive and confirm orders and payments | PO, PO acknowledgment, ASN, invoice, remittance advice |
| Planning collaboration | Shared forecasts, schedules and inventory signals | Forecast, call-off schedule, vendor-managed inventory data, capacity commitments |
| Logistics and visibility | Movement and status of goods | Load tender, shipment status, proof of delivery |
| Master and reference data | Shared descriptive data | Supplier profile, item and catalog data, location data, price lists |
| Compliance and quality | Evidence and certifications | Certificates of analysis, conflict minerals declarations, audit results, non-conformance reports |
| Financial | Payment and financing | E-invoicing, early payment, dynamic discounting, supply chain finance |
| Engineering collaboration | Design exchange | Drawings, specifications, change requests |

### Connectivity Options by Partner Capability

| Option | Description | Best fit | Typical limitations |
| --- | --- | --- | --- |
| Direct EDI (AS2, SFTP) | Bilateral document exchange with agreed standards | Large trading partners with EDI teams | Per-partner mapping and testing effort |
| VAN or B2B network | Intermediary routes and translates documents | Many partners, varied formats | Fees, network dependency |
| Direct API and webhooks | Real-time interfaces between systems | Digitally mature partners | Both sides must build and maintain integrations |
| Supplier portal (web forms) | Partner keys in transactions through a browser | Small suppliers without integration capability | Manual effort, entry errors, scale limits |
| Portal with bulk upload | Spreadsheet or flat-file upload with validation | Suppliers with spreadsheet-based processes | Template discipline and validation needed |
| Managed services / outsourced EDI | Provider operates the EDI connection for the supplier | Suppliers with EDI mandates but no staff | Cost passed to supplier |
| Network platform | Multi-enterprise platform where both parties are members | Buyers wanting shared infrastructure | Network membership and platform dependence |

#### Tier-Based Onboarding Strategy

| Supplier segment | Typical approach | Rationale |
| --- | --- | --- |
| Strategic, high-volume Tier 1 | EDI or API, full integration | Volume justifies integration effort and rich data exchange |
| Mid-size Tier 1 and Tier 2 | EDI via network or portal with bulk upload | Balance of cost and automation |
| Small and tail suppliers | Portal with guided forms, email-to-portal conversion | Low barrier to entry |
| Sub-tier suppliers without direct relationship | Information requested through the Tier 1 supplier, or through shared network platforms and surveys | Buyer may have no contract or system link [Inference] |

Segmenting by spend, criticality and capability avoids both over-investing in tail suppliers and under-serving critical ones.

### Reference Architecture

```mermaid
flowchart LR
    subgraph Partners
        P1[Large suppliers: EDI and API]
        P2[Mid-size suppliers: network or bulk upload]
        P3[Small suppliers: web portal]
        P4[Carriers and 3PLs]
    end
    subgraph Edge
        E1[B2B gateway and EDI translator]
        E2[API gateway]
        E3[Supplier portal front end]
        E4[Identity provider and partner directory]
    end
    subgraph Integration
        I1[Canonical mapping and validation]
        I2[Orchestration and business rules]
        I3[Event broker]
        I4[Partner and agreement registry]
        I5[Monitoring and audit store]
    end
    subgraph Internal
        S1[ERP and procurement]
        S2[Planning]
        S3[WMS and TMS]
        S4[Quality and compliance]
        S5[MDM]
        S6[Analytics]
    end
    P1 --> E1
    P1 --> E2
    P2 --> E1
    P3 --> E3
    P4 --> E2
    E3 --> E4
    E2 --> E4
    E1 --> I1
    E2 --> I1
    E3 --> I1
    I1 --> I2
    I2 --> I3
    I3 --> S1
    I3 --> S2
    I3 --> S3
    I3 --> S4
    S5 --> I1
    I3 --> S6
    I4 -.-> I1
    I5 -.-> I2
```

#### Core Components

| Component | Responsibility |
| --- | --- |
| B2B gateway | Terminate partner protocols (AS2, SFTP, HTTPS), manage certificates, route messages, acknowledge receipt |
| EDI translator and mapper | Convert between EDI syntax and canonical documents, validate against implementation guides |
| API gateway | Authenticate, authorize, throttle and monitor partner API traffic |
| Supplier portal | Human interface for transactions, collaboration, onboarding and performance |
| Identity and access management | Partner identities, user lifecycle, single sign-on, role and organization scoping |
| Partner and agreement registry | Partner profiles, connectivity settings, document versions, acknowledgment rules, test status |
| Canonical model and mapping layer | One internal representation per business object, decoupled from partner formats |
| Orchestration and rules | Validation, enrichment, routing, exception handling, human-in-the-loop tasks |
| Monitoring and audit | Message tracking, business-level alerts, immutable audit trail |
| MDM integration | Source of supplier, item and location master data, and recipient of supplier-maintained updates after approval |

### Partner Onboarding

Onboarding is often the main bottleneck for B2B adoption. A repeatable, staged process shortens time to value.

```mermaid
flowchart TD
    A[Supplier identified or invited] --> B[Registration and legal entity validation]
    B --> C[Compliance and risk screening]
    C --> D[Commercial setup: terms, tax, banking]
    D --> E{Connectivity method}
    E -- EDI --> F[Exchange implementation guide and maps]
    E -- API --> G[Issue credentials and sandbox access]
    E -- Portal --> H[Create users and assign roles]
    F --> I[Test cycle with sample documents]
    G --> I
    H --> I
    I --> J{Test passed?}
    J -- No --> K[Fix mapping or data issues]
    K --> I
    J -- Yes --> L[Production go-live with hypercare]
    L --> M[Ongoing monitoring and periodic recertification]
```

| Stage | Key activities | Typical artifacts |
| --- | --- | --- |
| Registration | Collect legal name, tax IDs, registration numbers, DUNS or LEI, addresses, contacts | Supplier profile, identity evidence |
| Screening | Sanctions and restricted-party checks, financial health, ESG and cyber questionnaires | Risk assessment, approvals |
| Commercial setup | Payment terms, bank details verified through an independent channel, tax forms, incoterms | Vendor master record, contract references |
| Connectivity setup | Select channel, exchange technical profile, certificates, credentials | Trading partner agreement, technical profile |
| Testing | Send and receive test documents, validate mappings, test error scenarios | Test scripts, sign-off record |
| Go-live | Switch to production, monitor closely for a defined period | Cutover plan, hypercare log |
| Maintenance | Certificate renewals, recertification, performance reviews, offboarding | Review records |

Bank detail changes are a well-known fraud vector. Verify changes through an independent, previously established contact channel and require dual approval.

#### Trading Partner Registry Schema

```sql
CREATE TABLE trading_partner (
  partner_id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  legal_name        TEXT NOT NULL,
  duns_number       CHAR(9),
  lei               CHAR(20),
  status            TEXT NOT NULL CHECK (status IN
                      ('INVITED','REGISTERED','SCREENING','TESTING','ACTIVE','SUSPENDED','OFFBOARDED')),
  tier_hint         SMALLINT,               -- informational; tier is relative to a buyer
  onboarding_segment TEXT                   -- STRATEGIC, MIDSIZE, TAIL
);

CREATE TABLE partner_channel (
  channel_id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  partner_id        BIGINT NOT NULL REFERENCES trading_partner,
  channel_type      TEXT NOT NULL CHECK (channel_type IN
                      ('EDI_AS2','EDI_SFTP','EDI_VAN','API','WEBHOOK','PORTAL','BULK_UPLOAD')),
  endpoint          TEXT,
  certificate_expiry DATE,
  environment       TEXT NOT NULL CHECK (environment IN ('TEST','PRODUCTION')),
  is_active         BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE partner_document_agreement (
  agreement_id      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  partner_id        BIGINT NOT NULL REFERENCES trading_partner,
  document_type     TEXT NOT NULL,          -- PO, ASN, INVOICE, FORECAST ...
  standard          TEXT NOT NULL,          -- X12, EDIFACT, JSON_API, PORTAL_FORM
  standard_version  TEXT,
  direction         TEXT NOT NULL CHECK (direction IN ('INBOUND','OUTBOUND')),
  ack_required      BOOLEAN NOT NULL DEFAULT TRUE,
  ack_deadline_hours INT,
  effective_from    DATE NOT NULL,
  effective_to      DATE
);

CREATE TABLE partner_test_result (
  partner_id        BIGINT NOT NULL REFERENCES trading_partner,
  document_type     TEXT NOT NULL,
  test_date         DATE NOT NULL,
  result            TEXT NOT NULL CHECK (result IN ('PASS','FAIL','PARTIAL')),
  notes             TEXT,
  PRIMARY KEY (partner_id, document_type, test_date)
);
```

A query that surfaces channels at risk of certificate expiry:

```sql
SELECT p.legal_name, c.channel_type, c.certificate_expiry
FROM partner_channel c
JOIN trading_partner p ON p.partner_id = c.partner_id
WHERE c.is_active
  AND c.certificate_expiry IS NOT NULL
  AND c.certificate_expiry <= CURRENT_DATE + INTERVAL '30 days'
ORDER BY c.certificate_expiry;
```

### Supplier Portal Capabilities

| Capability area | Functions | Integration touchpoints |
| --- | --- | --- |
| Registration and profile | Self-registration, profile maintenance, document upload, change requests | MDM, ERP vendor master, screening services |
| Order collaboration | View POs, acknowledge, propose date or quantity changes, view change history | ERP purchase order and schedule line tables |
| Forecast and schedule visibility | View planning schedules, call-offs, consumption | Planning systems, ERP scheduling agreements |
| Shipment notification | Create ASN, print labels, attach documents | WMS, TMS, visibility platform |
| Invoicing | Create invoice against PO or receipt, upload invoice, track payment status | ERP accounts payable, e-invoicing networks |
| Inventory and consignment | Report stock, view consumption, vendor-managed inventory replenishment | WMS, ERP consignment stock |
| Quality | View inspection results, respond to non-conformances, submit corrective action reports | QMS |
| Compliance | Maintain certificates, declarations, audit evidence with expiry tracking | Compliance repository |
| Performance | View scorecards on delivery, quality, responsiveness | Analytics platform |
| Collaboration | Messaging, task lists, issue tracking | Workflow engine |
| Sub-tier declaration | Declare own suppliers and sites for multi-tier mapping | Supply network graph, MDM |

#### Portal Design Considerations

| Concern | Guidance |
| --- | --- |
| Usability | Design for infrequent and non-technical users, minimize required fields, provide inline validation and clear error messages |
| Bulk operations | Offer template upload with row-level validation reports, since suppliers with many lines will not tolerate line-by-line entry |
| Localization | Language, date, number and address formats, time zones, local tax and invoicing rules |
| Accessibility | Follow accessibility standards such as WCAG, and test on slow connections and mobile devices |
| Notifications | Email and in-app alerts for new orders, changes and approaching deadlines, with controls to avoid overload |
| Delegation | Allow supplier administrators to manage their own users and roles |
| Auditability | Record who changed what and when, retain history of order confirmations and changes |
| Performance and availability | Plan for peaks such as month-end invoicing and seasonal order surges |
| Support | Provide documentation, help desk and training materials for partners |

#### Portal-to-Back-End Flow: Supplier Confirms a Purchase Order

```mermaid
sequenceDiagram
    participant U as Supplier user
    participant P as Supplier portal
    participant I as Identity provider
    participant G as Integration layer
    participant E as Buyer ERP
    participant N as Notification service
    U->>P: Sign in
    P->>I: Authenticate and fetch organization scope
    I-->>P: Token with organization and roles
    U->>P: Open purchase order 4500012345
    P->>G: Request order for supplier organization
    G->>E: Read order lines and schedule
    E-->>G: Order data
    G-->>P: Order data filtered to this supplier
    U->>P: Confirm line 10 with revised date
    P->>G: Submit acknowledgment with idempotency key
    G->>E: Update confirmed date
    E-->>G: Accepted, or rejected with reason
    G-->>P: Result
    G->>N: Notify buyer planner of date change
    P-->>U: Show confirmation status
```

### Identity, Access and Security

#### Identity Model

Supplier portals deal with **external identities** that belong to partner organizations. The usual pattern separates the organization from its users:

| Concept | Description |
| --- | --- |
| Organization (tenant) | The supplier legal entity or site group, linked to the vendor master |
| User | A person who works for the supplier, belongs to one or more organizations |
| Role | Permissions bundle (order viewer, invoice submitter, administrator) |
| Delegated administration | Supplier admin invites and removes their own users |
| Federation | Large suppliers sign in with their own identity provider via SAML or OpenID Connect |
| Machine identity | Client credentials or certificates for system-to-system access |

Every data query must be scoped by organization so one supplier can never see another supplier's orders, prices or forecasts. Enforce this at the data access layer, not only in the user interface.

```sql
-- Row-level scoping pattern (PostgreSQL row-level security, illustrative)
ALTER TABLE purchase_order ENABLE ROW LEVEL SECURITY;

CREATE POLICY supplier_isolation ON purchase_order
  USING (supplier_party_id = current_setting('app.supplier_party_id')::bigint);
```

The application sets `app.supplier_party_id` from the verified token at the start of each request. Behavior depends on database configuration and connection pooling, so test the isolation explicitly.

#### Threats and Controls

| Threat | Typical control |
| --- | --- |
| Credential theft and account takeover | Multi-factor authentication, anomaly detection, session limits |
| Business email compromise and bank detail fraud | Out-of-band verification of banking changes, dual approval, change history |
| Cross-tenant data exposure | Organization-scoped authorization, automated tests for isolation |
| Malicious file upload | Size and type limits, malware scanning, storage outside the web root |
| API abuse and scraping | Rate limiting, quotas, schema validation |
| Message tampering or replay | Signed messages, TLS, timestamps and nonce checks |
| Insider misuse | Least privilege, access reviews, audit logging |
| Third-party compromise (supply chain cyber risk) | Supplier security questionnaires, minimum control requirements, monitoring of partner connections |
| Data exfiltration | Data classification, field-level masking, download controls |

Security expectations should appear in the supplier agreement and be proportionate to the data and access involved. Frameworks such as ISO/IEC 27001 and the NIST Cybersecurity Framework are common references for control expectations.

#### Data Protection and Confidentiality

- Classify data exchanged (public, internal, confidential, restricted) and apply handling rules per class.
- Separate commercially sensitive information, such as prices and forecasts, so only authorized roles and organizations can see it.
- Respect data residency and personal data rules that apply to contact details and user records. Requirements vary by jurisdiction.
- Define retention and deletion schedules for documents, logs and uploaded files.

### Canonical Mapping and Validation

The integration layer converts every inbound channel into a canonical business object, applies validation, then publishes events. Validation should be layered:

| Layer | Checks | Example |
| --- | --- | --- |
| Syntax | Well-formed message, required fields present | Valid EDI envelope or JSON schema |
| Reference data | Codes exist in managed lists | Unit of measure, country, currency |
| Business rules | Consistency with internal state | ASN refers to an open PO line, quantity within tolerance |
| Master data | Entities exist and are active | Supplier site active, item not obsolete |
| Duplicate detection | Same document not processed twice | Idempotency key or document control number |

Illustrative canonical ASN payload:

```json
{
  "documentType": "ADVANCE_SHIP_NOTICE",
  "asnNumber": "ASN-98812",
  "supplierSiteCode": "WW-01",
  "shipToLocationCode": "PLT-MNL",
  "shipDate": "2026-11-07",
  "estimatedArrival": "2026-11-12",
  "carrier": "SCAC-EXMP",
  "lines": [
    {
      "poNumber": "4500012345",
      "poLine": 10,
      "itemNumber": "WHL-A",
      "shippedQty": 200,
      "uom": "EA",
      "lotNumber": "L-2026-1107-A",
      "handlingUnitId": "SSCC-EXAMPLE-001"
    }
  ]
}
```

Illustrative validation of tolerance for an ASN line against the open PO quantity:

```python
def validate_asn_line(open_qty, shipped_qty, over_tol_pct=5.0):
    """Return (ok, reason). Tolerances come from the agreement or item master."""
    if shipped_qty <= 0:
        return False, "NON_POSITIVE_QUANTITY"
    max_allowed = open_qty * (1 + over_tol_pct / 100.0)
    if shipped_qty > max_allowed:
        return False, "EXCEEDS_OVER_DELIVERY_TOLERANCE"
    return True, "OK"

print(validate_asn_line(200, 200))
print(validate_asn_line(200, 215))
```

**Output**

```text
(True, 'OK')
(False, 'EXCEEDS_OVER_DELIVERY_TOLERANCE')
```

With a 5% tolerance on an open quantity of 200, the maximum accepted quantity is $200 \times 1.05 = 210$, so 215 is rejected.

### Collaboration Models

| Model | Description | Typical data | Notes |
| --- | --- | --- | --- |
| Transactional exchange | Orders, confirmations, shipments, invoices | Documents | Foundation for all other models |
| Collaborative planning | Buyer shares forecast, supplier shares capacity and commitments | Forecast, capacity, constraints | Variants include collaborative planning, forecasting and replenishment (CPFR) practices |
| Vendor-managed inventory (VMI) | Supplier monitors buyer inventory and replenishes | Stock levels, consumption, min and max | Requires trusted, timely inventory data |
| Consignment | Supplier-owned stock held at buyer site until consumed | Consumption notifications, stock reports | Invoice triggered by consumption |
| Kanban and pull signals | Replenishment signals from consumption | Pull signals, card status | Electronic kanban through portal or API |
| Supplier-managed quality | Shared inspection data and corrective actions | Quality results, certificates | Links to QMS |
| Multi-tier collaboration | Buyer shares demand signals and visibility requests beyond Tier 1 | Demand, inventory, risk signals | Depends on Tier 1 cooperation and agreements [Inference] |

#### Forecast Accuracy Feedback

Shared forecasts are more useful when accuracy is measured and fed back. Weighted absolute percentage error over periods $t = 1 \dots n$ is

$$WAPE = \frac{\sum_{t=1}^{n} |A_t - F_t|}{\sum_{t=1}^{n} A_t}$$

where $A_t$ is actual demand and $F_t$ is the forecast. For actuals of 100, 120, 80 and forecasts of 110, 100, 90, the absolute errors are 10, 20, 10, totaling 40, against actual demand of 300, so $WAPE = 40/300 \approx 0.133$ (13.3%). Publishing this to suppliers helps them decide how much buffer capacity to hold.

### Performance Measurement and Scorecards

Portals commonly expose supplier scorecards. Common metrics:

| Metric | Definition |
| --- | --- |
| On-time delivery (OTD) | Share of order lines received on or before the agreed date, within a window |
| In-full rate | Share of lines received at the ordered quantity within tolerance |
| OTIF | Share of lines both on time and in full |
| Defect rate | Defective units per million received (ppm) or percent rejected |
| Responsiveness | Time to acknowledge orders or respond to changes |
| ASN accuracy | Share of ASNs matching the received goods |
| Invoice accuracy | Share of invoices passing match without correction |
| Compliance currency | Share of required certificates valid and current |

$$OTIF = \frac{\text{lines on time and in full}}{\text{total lines received}}$$



$$\text{Defect rate (ppm)} = \frac{\text{defective units}}{\text{units received}} \times 10^6$$

A weighted composite score supports comparison:

$$S = \sum_j w_j \, s_j, \qquad \sum_j w_j = 1$$

Weights and thresholds are organizational policy choices. State metric definitions precisely (grace windows, partial deliveries, which date counts) so suppliers can reproduce the calculation.

```sql
-- OTIF by supplier for a period, using received lines (illustrative schema)
SELECT s.legal_name,
       COUNT(*) AS lines_received,
       SUM(CASE WHEN r.receipt_date <= po.promised_date
                 AND r.received_qty >= po.ordered_qty * 0.98
                THEN 1 ELSE 0 END) * 1.0 / COUNT(*) AS otif
FROM goods_receipt_line r
JOIN purchase_order_line po ON po.po_line_id = r.po_line_id
JOIN supplier s             ON s.supplier_id = po.supplier_id
WHERE r.receipt_date >= DATE '2026-10-01'
  AND r.receipt_date <  DATE '2026-11-01'
GROUP BY s.legal_name
ORDER BY otif;
```

The 98% quantity threshold is an example tolerance, not a standard.

### Multi-Tier Visibility Through B2B Channels

Buyers generally contract with Tier 1 only, so deeper visibility has to be assembled through cooperation.

| Approach | Description | Considerations |
| --- | --- | --- |
| Supplier declaration via portal | Tier 1 suppliers register their own suppliers and sites | Quality varies, requires incentives and agreements |
| Cascaded requests | Buyer asks Tier 1 to collect data from Tier 2 | Depends on supplier effort and goodwill |
| Shared network platforms | Multi-enterprise networks where several tiers participate | Network effects, platform dependence |
| Third-party data and mapping services | External providers infer relationships from trade, filings and other data | Confidence varies, so store provenance and confidence per relationship [Inference] |
| Industry data ecosystems | Federated data-sharing frameworks in specific sectors | Maturity and adoption vary by industry [Inference] |

Store sub-tier relationships as edges with source, confidence and validity dates, and keep each party's proprietary structures under that party's ownership, because suppliers often treat bills of materials and sub-supplier identities as confidential. Data-sharing agreements should state purpose, permitted use, retention and confidentiality.

### Governance and Operating Model

| Topic | Guidance |
| --- | --- |
| Ownership | Assign an accountable owner for the B2B platform, for each partner relationship and for each interface contract |
| Standards policy | Define supported standards and versions, retire deprecated ones on a published schedule |
| Change management | Notify partners of schema or portal changes in advance, provide sandboxes and migration windows |
| Agreements | Combine commercial terms with a technical profile and operational service levels |
| Service levels | Targets for acknowledgment time, message processing, portal availability, support response |
| Incident management | Defined escalation for failed transmissions, expired certificates, partner outages |
| Cost model | Decide who pays for network fees, translation and onboarding, and be aware of the effect on small suppliers |
| Metrics | Share of spend and transactions on automated channels, onboarding cycle time, first-pass match rate, error rate by partner |
| Continuity | Backup channels (for example, portal fallback when EDI is down), documented manual procedures |

#### Operational Indicators

$$\text{Automation rate} = \frac{\text{documents processed without manual touch}}{\text{documents received}}$$



$$\text{Error rate by partner} = \frac{\text{rejected documents}}{\text{documents received}}$$

Tracking both by partner reveals where mapping fixes, partner coaching or an alternative channel will help most.

### Worked Example

**Example**

BikeCo operates a B2B hub and a supplier portal. All figures are illustrative.

| Supplier | Segment | Annual PO lines | Chosen channel |
| --- | --- | --- | --- |
| WheelWorks | Strategic Tier 1 | 40,000 | EDI (X12 850, 855, 856, 810) over AS2 |
| FrameCraft | Strategic Tier 1 | 25,000 | REST APIs with webhooks |
| DriveTech | Mid-size Tier 1 | 6,000 | EDI through a network provider |
| RimForm | Tier 2 supplier that also supplies BikeCo directly | 900 | Portal with bulk upload |
| SpokeLine | Small supplier | 300 | Portal web forms |

#### Step 1: Channel Mix by Volume

Total lines are $40000 + 25000 + 6000 + 900 + 300 = 72200$. Lines on automated system-to-system channels (EDI and API) are $40000 + 25000 + 6000 = 71000$.

$$\text{Automated share} = \frac{71000}{72200} \approx 0.983$$

```python
volumes = {"WheelWorks": 40000, "FrameCraft": 25000, "DriveTech": 6000,
           "RimForm": 900, "SpokeLine": 300}
automated = ["WheelWorks", "FrameCraft", "DriveTech"]
total = sum(volumes.values())
auto = sum(volumes[s] for s in automated)
print(total, auto, round(auto / total, 3))
print(len(volumes) - len(automated), "suppliers on portal channels")
```

**Output**

```text
72200 71000 0.983
2 suppliers on portal channels
```

About 98.3% of lines are processed system to system, even though two of five suppliers (40% of the supplier count) use the portal. This shows why a single portal can serve many partners while a small number of integrations carries most of the volume.

#### Step 2: Onboarding Pipeline Check

SpokeLine registers, passes screening, is given a portal organization with two users, and completes a test cycle with a sample PO confirmation and ASN. The partner status progresses `INVITED → REGISTERED → SCREENING → TESTING → ACTIVE`. The certificate-expiry query is not relevant to portal users, but applies to the three EDI and API channels.

#### Step 3: ASN Validation at the Portal

SpokeLine enters an ASN line for PO 4500012345 line 10 with a quantity of 215 against an open quantity of 200. With the 5% over-delivery tolerance from the agreement, the maximum is 210, so the portal rejects the line with `EXCEEDS_OVER_DELIVERY_TOLERANCE` and shows the supplier the allowed maximum. The supplier corrects the quantity to 200 and resubmits. The integration layer publishes a canonical `shipment.created` event consumed by ERP, WMS and the visibility platform.

#### Step 4: Scorecard Computation

For October, WheelWorks had 3,400 lines received, of which 3,230 were on time and in full.

$$OTIF = \frac{3230}{3400} = 0.95$$

The portal displays 95.0% with the metric definition and a drill-down to the 170 lines that missed. Because the definition and drill-down are visible, the supplier can verify the figure and respond with corrective actions.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Portal-only strategy for high-volume partners | Manual effort, delays, entry errors | Offer EDI or API to partners whose volume justifies integration |
| EDI-only mandate for all suppliers | Small suppliers excluded or non-compliant | Provide portal, managed EDI or bulk upload options |
| Partner-specific logic scattered in internal systems | High change cost, fragility | Central mapping layer with a canonical model |
| Weak organization-level data isolation | Suppliers see each other's data | Row-level scoping, automated isolation tests |
| Bank detail changes accepted without verification | Payment fraud | Independent verification and dual approval |
| No test cycle or partner certification | Production errors at go-live | Staged onboarding with sign-off |
| Ignoring certificate and credential expiry | Sudden connection failures | Expiry monitoring and rotation procedures |
| Unclear scorecard definitions | Disputes and mistrust | Publish definitions, allow drill-down |
| Portal designed for buyer processes, not supplier usability | Low adoption, workarounds by email | Usability testing with real suppliers, bulk tools |
| Treating sub-tier data as equally reliable as Tier 1 transactions | Overconfident risk analysis | Store provenance and confidence per relationship |
| No fallback when a channel fails | Order flow stops | Backup channels and documented manual procedures |
| No exit or offboarding process | Orphaned accounts and stale access | Offboarding workflow, periodic access reviews |

**Conclusion**

Business to business integration and supplier portals form the external interface of a supply chain information architecture. Effective designs combine multiple connectivity channels (EDI, APIs, networks, portals) behind a B2B gateway and canonical mapping layer, so partner variety does not reach internal systems. Partner onboarding, identity and access control, validation, monitoring and clear agreements determine whether the technology delivers reliable data. In tiered supply structures, portals and shared platforms also provide the inclusion path for smaller suppliers and a practical, if imperfect, route to sub-tier visibility.

**Related Topics**

- EDI standards, implementation guides and partner certification
- API design, gateways and partner developer portals
- Event-driven integration and webhook delivery reliability
- Supplier lifecycle management and onboarding automation
- Supplier risk management and sub-tier mapping
- Identity federation, OAuth 2.0 and OpenID Connect for external users
- E-invoicing frameworks and three-way match automation
- Vendor-managed inventory and collaborative planning practices
- Third-party cyber risk management in supply chains
- Master data synchronization between portals and MDM