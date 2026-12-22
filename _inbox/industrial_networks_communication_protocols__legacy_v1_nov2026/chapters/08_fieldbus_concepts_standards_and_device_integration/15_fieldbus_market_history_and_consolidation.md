## Fieldbus Market History and Consolidation


The fieldbus market grew out of a simple goal: replace one pair of wires per signal (4–20 mA analog loops and parallel I/O wiring) with a shared digital network. In practice it produced one of the most fragmented standards landscapes in industrial technology. A decade of competing consortia and national standards in the 1990s ended in a compromise that placed many technologies in one standard. A later wave of Industrial Ethernet then shifted most new installations to a smaller group of Ethernet-based protocols. This reference traces that history, explains the mechanisms of consolidation, summarizes the available market data, and describes what the history means for engineers managing mixed, long-lived installations.

Figures from market studies are estimates by the organizations that publish them. They have defined scopes and should not be read as exact installed-base counts. Dates for older technologies are approximate, and sources differ on exact release years.

### Scope and Terminology

| Term | Meaning in this reference |
| --- | --- |
| Fieldbus | A digital, bidirectional, multi-drop (or daisy-chained) serial communication system between field devices and controllers, standardized in the IEC 61158 family |
| Industrial Ethernet | Ethernet-based industrial protocols (for example PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, POWERLINK, CC-Link IE) with real-time extensions or profiles |
| Consolidation | Reduction in the number of competing technologies or organizations, through standardization compromises, consortium mergers, technology substitution, or market concentration |
| New nodes | Newly installed network-connected devices or machines in a period, the unit used by the market studies cited here |
| Installed base | All devices in operation, which changes much more slowly than new-node shares |

### Historical Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img" aria-label="Timeline of fieldbus eras and milestones from 1975 to 2026">
<rect x="0" y="0" width="800" height="330" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Fieldbus Eras and Milestones (svg_diagram)</text>
<line x1="106" y1="100" x2="106" y2="290" stroke="#dddddd" stroke-width="1" />
<line x1="239" y1="100" x2="239" y2="290" stroke="#dddddd" stroke-width="1" />
<line x1="372" y1="100" x2="372" y2="290" stroke="#dddddd" stroke-width="1" />
<line x1="505" y1="100" x2="505" y2="290" stroke="#dddddd" stroke-width="1" />
<line x1="637" y1="100" x2="637" y2="290" stroke="#dddddd" stroke-width="1" />
<rect x="40" y="40" width="159" height="52" fill="#e8e8ff" stroke="#5a4fb5" stroke-width="1.5" />
<text x="119" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Analog loops and</text>
<text x="119" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">early digital</text>
<rect x="199" y="40" width="93" height="52" fill="#fff2cc" stroke="#b58900" stroke-width="1.5" />
<text x="245" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Competing</text>
<text x="245" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">buses</text>
<rect x="292" y="40" width="80" height="52" fill="#ffe0cc" stroke="#c0581c" stroke-width="1.5" />
<text x="332" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Fieldbus</text>
<text x="332" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">wars</text>
<rect x="372" y="40" width="159" height="52" fill="#dbe8ff" stroke="#2f5da8" stroke-width="1.5" />
<text x="451" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Industrial Ethernet</text>
<text x="451" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">emerges</text>
<rect x="531" y="40" width="186" height="52" fill="#d9f2d9" stroke="#2e7d32" stroke-width="1.5" />
<text x="624" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Ethernet dominance</text>
<text x="624" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">and convergence</text>
<line x1="40" y1="200" x2="770" y2="200" stroke="#444444" stroke-width="2" />
<line x1="93" y1="200" x2="93" y2="216" stroke="#444444" stroke-width="1.5" />
<text x="93" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1979 Modbus</text>
<line x1="173" y1="200" x2="173" y2="178" stroke="#444444" stroke-width="1.5" />
<text x="173" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">~1985 HART</text>
<line x1="226" y1="200" x2="226" y2="216" stroke="#444444" stroke-width="1.5" />
<text x="226" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">~1989 PROFIBUS</text>
<line x1="292" y1="200" x2="292" y2="148" stroke="#444444" stroke-width="1.5" />
<text x="292" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1994 Fieldbus Foundation</text>
<line x1="359" y1="200" x2="359" y2="178" stroke="#444444" stroke-width="1.5" />
<text x="359" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1999 IEC 61158</text>
<line x1="372" y1="200" x2="372" y2="216" stroke="#444444" stroke-width="1.5" />
<text x="372" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">2000 EtherNet/IP</text>
<line x1="412" y1="200" x2="412" y2="244" stroke="#444444" stroke-width="1.5" />
<text x="412" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">~2003 EtherCAT</text>
<line x1="571" y1="200" x2="571" y2="178" stroke="#444444" stroke-width="1.5" />
<text x="571" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">2015 FieldComm Group</text>
<line x1="611" y1="200" x2="611" y2="216" stroke="#444444" stroke-width="1.5" />
<text x="611" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">2018 APL, OPC UA FX</text>
<line x1="717" y1="200" x2="717" y2="148" stroke="#444444" stroke-width="1.5" />
<text x="717" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">2026 Ethernet ~79%</text>
<text x="106" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">1980</text>
<text x="239" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">1990</text>
<text x="372" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">2000</text>
<text x="505" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">2010</text>
<text x="637" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">2020</text>
</svg>

| Period | Milestone | Significance |
| --- | --- | --- |
| 1960s–1970s | Pneumatic signals and 4–20 mA analog current loops with one wire pair per signal | Established the point-to-point wiring model that fieldbus later aimed to replace |
| 1979 (approx.) | Modbus, a serial master-slave register protocol from a PLC vendor | Simple, openly documented, and still widely used |
| Early 1980s | Bitbus is described as the oldest commonly used fieldbus technology | Early example of a shared digital bus in industrial control |
| Mid-1980s (approx.) | HART: digital communication superimposed on 4–20 mA loops | Backward compatible with analog wiring, which gave it a very large installed base in process plants |
| Late 1980s (approx.) | National and vendor buses: PROFIBUS (Germany), FIP/WorldFIP (France), P-NET (Denmark), Interbus, CAN, SERCOS | Regional standards efforts and vendor ecosystems that later competed in international standardization |
| 1992 | The Interoperable Systems Project (ISP) was launched in August 1992 by companies including Yokogawa, Rosemount, and Siemens, while WorldFIP, backed by Honeywell and Allen-Bradley, formed a competing camp | The process-automation standards split that drove the fieldbus wars |
| 1994 | ISP and WorldFIP North America merged in September 1994 to form the Fieldbus Foundation | First major consortium consolidation |
| 1996–1998 | H1 technology was demonstrated in October 1996 and the first H1 products were registered in September 1998 | FOUNDATION Fieldbus H1 reached products |
| 1999 | A Memorandum of Understanding signed on July 16, 1999 by leading vendors ended years of dispute over what the draft IEC 61158 standard would contain | Political settlement that accommodated competing technologies |
| Dec 1999 – 2000 | IEC 61158 was established in December 1999 and took effect in January 2000 | One international standard that contained multiple protocol "types" |
| 1999–2003 (approx.) | Ethernet-based industrial protocols appear: Modbus TCP, EtherNet/IP, PROFINET, POWERLINK, EtherCAT | Start of the shift away from dedicated serial fieldbuses |
| 2000s | IEC 61158 and the IEC 61784 profile series expand to cover real-time Ethernet and more types | Standards catch up with market developments |
| 2009 | The Fieldbus Foundation joined the expanded Field Device Integration (FDI) industry initiative in December 2009 | Consolidation of device integration technologies |
| 2015 | HART Communication Foundation and Fieldbus Foundation combined into FieldComm Group (sources differ on announcement and completion dates) | Consolidation of the process-automation organizations |
| 2018 | The APL Project agreement for Ethernet-APL was established in 2018, backed by FieldComm Group, ODVA, OPC Foundation, and PI. The OPC Foundation's Field Level Communications initiative started in November 2018. | Cross-organization cooperation instead of competing physical layers |
| 2023–2026 | Fieldbus technologies represented 14% of new nodes in the 2026 study, down from 17% in 2025 | Industrial Ethernet dominance in factory automation [bafybeiemxf5abjwjbikoz4mc3a3dla6ual3jsgpdr4cjr3oz3evfyavhwq.ipfs.4everland.io +9](https://bafybeiemxf5abjwjbikoz4mc3a3dla6ual3jsgpdr4cjr3oz3evfyavhwq.ipfs.4everland.io/wiki/BITBUS.html) |

### Drivers of Fragmentation

| Driver | Description |
| --- | --- |
| Different technical needs | Process plants need intrinsic safety, long distances, bus power, and long lifecycles. Factory automation needs short cycles and compact devices. Motion control needs microsecond-level synchronization. One protocol could not optimize all three. |
| Commercial interests | Large suppliers had controllers, device portfolios, and engineering tools tied to their own buses, so open standardization threatened their ecosystems. |
| National and regional initiatives | Several European countries and the United States promoted their own standards. One camp backed the IEC 61158 proposals, while Cenelec's EN 50170 embraced PROFIBUS, P-NET, and WorldFIP, with PROFIBUS-PA complying with both. |
| Slow standardization | The IEC effort aimed at a single universally accepted standard dragged on for more than a decade, and manufacturers formed their own organizations to introduce digital communication in the meantime. |
| Installed-base protection | Users wanted continuity for existing plants, so legacy buses stayed in production and in standards. |
| Consortium business model | Each technology had its own conformance tests, logos, and membership structures, which gave each group a stake in survival. [edn](https://www.edn.com/?p=4360277)[itmedia](https://monoist.itmedia.co.jp/mn/articles/2502/27/news001.html) |

### The Fieldbus Wars and the IEC 61158 Compromise

#### The Dispute

The core conflict in the 1990s concerned which fieldbus technology would become the international standard for process and factory automation. The main camps were the ISP and WorldFIP lines of the process world (merged into the Fieldbus Foundation), the PROFIBUS community, and various national and vendor technologies. The merged Fieldbus Foundation pursued a technology that is effectively a subset of the IEC proposals, while the PROFIBUS group worked through the European Cenelec route. The completion of the H1 low-speed bus specification in 1997 left two process fieldbus standards, FOUNDATION Fieldbus and PROFIBUS PA, side by side. [itmedia](https://monoist.itmedia.co.jp/mn/articles/2502/27/news001.html)

#### The Settlement

The final IEC standard accommodated all of the competing fieldbus systems by defining eight protocol sets called types. This was a political outcome as much as a technical one: instead of selecting one winner, the standard documented several. Interoperability between types was not part of the result. It was left to the consortia behind each type, and conformance and certification stayed within each technology community. [electronicspecifier](https://www.electronicspecifier.com/?p=78693)

| IEC 61158 type (first edition) | Technology |
| --- | --- |
| Type 1 | FOUNDATION Fieldbus H1 |
| Type 2 | ControlNet |
| Type 3 | PROFIBUS |
| Type 4 | P-NET |
| Type 5 | FOUNDATION Fieldbus HSE (High Speed Ethernet) |
| Type 6 | SwiftNet (developed for Boeing and since withdrawn) |
| Type 7 | WorldFIP |
| Type 8 | Interbus [4everland](https://bafybeiemxf5abjwjbikoz4mc3a3dla6ual3jsgpdr4cjr3oz3evfyavhwq.ipfs.4everland.io/wiki/BITBUS.html) |

Later editions added more types as real-time Ethernet and other technologies were incorporated. Published summaries of later editions list, among others, FF H1 (Type 9), PROFINET (Type 10), TCnet (Type 11), EtherCAT (Type 12), Ethernet POWERLINK (Type 13), EPA (Type 14), Modbus-RTPS (Type 15), SERCOS I and II (Type 16), Vnet/IP (Type 17), CC-Link (Type 18), SERCOS III (Type 19), and HART (Type 20). Edition contents and type numbering should be checked against the current standard. [magtechjournal](https://zte.magtechjournal.com/CN/Y2019/V17/I2/51)

#### Communication Profile Families

The IEC 61784 series adds communication profile families (CPFs) that specify which protocol subsets and options a given technology uses. For example, the fieldbus part maps FOUNDATION Fieldbus to CPF 1, CIP to CPF 2, PROFIBUS to CPF 3, P-Net to CPF 4, WorldFIP to CPF 5, Interbus to CPF 6, CC-Link to CPF 8, HART to CPF 9, and SERCOS to CPF 16, while the real-time Ethernet part covers families such as EtherNet/IP, PROFINET, EtherCAT, POWERLINK, and SERCOS III. [magtechjournal](https://zte.magtechjournal.com/CN/Y2019/V17/I2/51)

**Key Points**

- IEC 61158 is a container for many technologies, not a single interoperable bus.
- A product claiming IEC 61158 compliance still belongs to one specific type or profile family.
- The standard recorded the market's fragmentation, and the market, not the standard, later reduced it.

### Consolidation Mechanisms

#### 1. Consortium Mergers and Alliances

```mermaid
flowchart LR
    ISP["ISP (1992)"] --> FF["Fieldbus Foundation (1994)"]
    WFNA["WorldFIP North America"] --> FF
    FF --> FCG["FieldComm Group (2015)"]
    HCF["HART Communication Foundation"] --> FCG
    PNO["PROFIBUS User Organization"] --> PI["PROFIBUS and PROFINET International (PI)"]
    DNET["DeviceNet"] --> CIP["CIP family (ODVA)"]
    CNET["ControlNet"] --> CIP
    ENIP["EtherNet/IP"] --> CIP
    FF -.-> FDI["FDI initiative (IEC 62769)"]
    HCF -.-> FDI
    PI -.-> FDI
    OPCF["OPC Foundation"] -.-> FDI
    FCG --> APL["APL Project (2018)"]
    PI --> APL
    ODVA["ODVA"] --> APL
    OPCF --> APL
```

| Consolidation | Result |
| --- | --- |
| ISP and WorldFIP North America merged into the Fieldbus Foundation in 1994 | One process-automation fieldbus consortium instead of two competing ones |
| Fieldbus Foundation and HART Communication Foundation into FieldComm Group (about 2015) | One organization covering FOUNDATION Fieldbus, HART, and device integration |
| ODVA's CIP family | A common application layer and object model across DeviceNet, ControlNet, and EtherNet/IP |
| PROFIBUS and PROFINET under one organization (PI) | One user organization for the serial technology and its Ethernet successor |
| FDI initiative | Combined device-integration technologies of several organizations (see below) |
| APL Project | Standards organizations FieldComm Group, ODVA, OPC Foundation, and PI worked together with industrial project members on a shared Ethernet physical layer for process plants [Wikipedia](https://en.wikipedia.org/wiki/Fieldbus_Foundation)[issuu](https://issuu.com/iebmedia/docs/ieb125-final/52) |

#### 2. Standards-Level Consolidation

- Withdrawal of technologies that failed to gain adoption (for example SwiftNet in IEC 61158).
- Profile families (IEC 61784) that group related options.
- Common device-integration standards: Electronic Device Description Language (EDDL), Field Device Tool (FDT), and Field Device Integration (FDI, IEC 62769). FDI was developed as a unification of the EDDL and FDT approaches.

#### 3. Technology Substitution: Fieldbus to Industrial Ethernet

Industrial Ethernet offered higher bandwidth, standard IT infrastructure, easier integration with enterprise systems, and a common physical layer. The competition moved from "which fieldbus" to "which Ethernet-based protocol." A small number of protocols captured most new nodes (see market data below), while many smaller Ethernet technologies stayed regional or niche.

#### 4. Physical-Layer Convergence

Ethernet-APL is a clear example of convergence in process automation. It is based on the 10BASE-T1L single-pair Ethernet standard (IEEE 802.3cg-2019) with extensions for process industries. It is a physical layer that supports EtherNet/IP, HART-IP, OPC UA, PROFINET, or other higher-level protocols, so competing protocols can share one infrastructure. [segger](https://www.segger.com/products/connectivity/emnet/ethernet-apl/)[computer-automation](https://www.computer-automation.de/industrial-communication/ethernet-apl-is-here-.htm)

#### 5. Information-Model Convergence

OPC UA is increasingly used as a common information and integration layer. The first OPC UA Field eXchange (FX) specifications laid the foundation for field-level use, with later extensions planned for controller-to-device and device-to-device scenarios. Product availability and maturity should be verified for each project. [Unverified: current certified product coverage.] [opcfoundation](https://opcconnect.opcfoundation.org/?p=3956)

### Market Data

The most cited public series is the annual study by HMS Networks. It focuses on newly installed nodes in factory automation worldwide, where each node is a device or machine connected to an industrial control network. The results are one supplier's estimates. They do not cover process automation specifically, and they measure new installations, not the installed base. [geartechnologyindia](https://geartechnologyindia.com/?p=9257)

#### Industrial Ethernet Share of New Nodes

| Study year | Industrial Ethernet share | Fieldbus share | Wireless share | Notes |
| --- | --- | --- | --- | --- |
| 2015 | 34% | 66% | not listed | PROFINET and EtherNet/IP at 8% each of the total market |
| 2016 | 38% | not listed | 4% (first time on the chart) | PROFIBUS 17%, Modbus 7%, CC-Link 6% of the total market |
| 2024 | 71% | not listed | not listed | PROFINET 23%, EtherNet/IP 21%, EtherCAT 16% |
| 2025 | 76% | 17% | 7% | PROFINET 27% |
| 2026 | 79% | 14% | 7% | PROFINET 30%, EtherNet/IP 25%, EtherCAT 20% [Industrial network shares according to HMS +15](https://automationworld.com/home/news/13313046/industrial-network-shares-according-to-hms) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img" aria-label="Bar chart of industrial Ethernet share of new nodes by HMS study year">
<rect x="0" y="0" width="700" height="360" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Industrial Ethernet Share of New Nodes (svg_diagram)</text>
<line x1="60" y1="300" x2="660" y2="300" stroke="#444444" stroke-width="2" />
<line x1="60" y1="240" x2="660" y2="240" stroke="#dddddd" stroke-width="1" />
<line x1="60" y1="180" x2="660" y2="180" stroke="#dddddd" stroke-width="1" />
<line x1="60" y1="120" x2="660" y2="120" stroke="#dddddd" stroke-width="1" />
<line x1="60" y1="60" x2="660" y2="60" stroke="#dddddd" stroke-width="1" />
<line x1="60" y1="60" x2="60" y2="300" stroke="#444444" stroke-width="2" />
<text x="52" y="304" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">0%</text>
<text x="52" y="244" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">25%</text>
<text x="52" y="184" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">50%</text>
<text x="52" y="124" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">75%</text>
<text x="52" y="64" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">100%</text>
<rect x="90" y="218.4" width="70" height="81.6" fill="#9db8e8" stroke="#2f5da8" stroke-width="1.5" />
<text x="125" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">34%</text>
<text x="125" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2015</text>
<rect x="200" y="208.8" width="70" height="91.2" fill="#9db8e8" stroke="#2f5da8" stroke-width="1.5" />
<text x="235" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">38%</text>
<text x="235" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2016</text>
<rect x="310" y="129.6" width="70" height="170.4" fill="#7fbf7f" stroke="#2e7d32" stroke-width="1.5" />
<text x="345" y="121" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">71%</text>
<text x="345" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2024</text>
<rect x="420" y="117.6" width="70" height="182.4" fill="#7fbf7f" stroke="#2e7d32" stroke-width="1.5" />
<text x="455" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">76%</text>
<text x="455" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2025</text>
<rect x="530" y="110.4" width="70" height="189.6" fill="#7fbf7f" stroke="#2e7d32" stroke-width="1.5" />
<text x="565" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">79%</text>
<text x="565" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2026</text>
<text x="350" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">HMS Networks studies, new nodes in factory automation. Study years 2017 to 2023 are not shown.</text>
</svg>

#### Leading Industrial Ethernet Protocols

| Study year | PROFINET | EtherNet/IP | EtherCAT |
| --- | --- | --- | --- |
| 2023 | 18% | 18% | 12% |
| 2024 | 23% | 21% | 16% |
| 2025 | 27% | 23% | 17% |
| 2026 | 30% | 25% | 20% [24885 industrial network market shares +11](https://www.crown.co.za/electricity-control/industry-4-0-iiot/24885-industrial-network-market-shares) |

#### Regional Differences

In the 2023 study, EtherNet/IP, PROFINET, and EtherCAT led in Europe and the Middle East, the US market was dominated by EtherNet/IP with EtherCAT gaining share, and Asia was fragmented with PROFINET leading, followed by EtherNet/IP, CC-Link/CC-Link IE Field, EtherCAT, PROFIBUS, and Modbus. In the 2025 report, PROFINET and EtherCAT were growing in China, while CC-Link IE kept a strong regional position. [crown](https://www.crown.co.za/electricity-control/industry-4-0-iiot/24885-industrial-network-market-shares)[timestech](https://timestech.in/?p=370826)

#### The Legacy Fieldbus Decline

PI's own figures showed PROFIBUS new-node installations falling from 1.1 million in 2024 to 1.0 million in 2025, a decline of about 9%. The relative change is: [magazine-industry-usa](https://magazine-industry-usa.com/news/111925-industrial-ethernet-in-eight-of-ten-new-nodes-%E2%80%93-fieldbus-decline-accelerates-according-to-hms-networks%E2%80%99-annual-analysis)

$$\Delta = \frac{N_{2025} - N_{2024}}{N_{2024}} = \frac{1.0 - 1.1}{1.1} \approx -9.1\%$$

### Quantitative View of the Transition

#### Market Growth

HMS expects roughly 7.7% average annual growth in newly installed nodes over the next five years. With growth rate $g$, a five-year growth factor is: [computer-automation](https://www.computer-automation.de/industrial-communication/market-analysis--industrial-networks-industrial-ethernet-reaches-79-.htm)

$$F = (1+g)^{5} = 1.077^{5} \approx 1.449$$

so annual new-node volume would be about 45% higher after five years if the estimate holds. The share of fieldbus nodes can fall while their absolute volume is still large, because the total market is growing.

#### Average Share Shift

From the 2015 study (34%) to the 2026 study (79%), the Industrial Ethernet share increased by 45 percentage points over 11 years:

$$\frac{79 - 34}{2026 - 2015} \approx 4.1\ \text{percentage points per year}$$

#### A Logistic Adoption Curve

Technology adoption often follows an S-shaped (logistic) curve. With share $s(t)$, steepness $k$, and midpoint year $t_0$:

$$s(t) = \frac{1}{1 + e^{-k(t - t_0)}}$$

Taking the logit transform $\ln\frac{s}{1-s}$ makes the relationship linear in $t$, so $k$ and $t_0$ can be fitted by least squares.

**Example**

The following Python script fits the curve to the five published Industrial Ethernet shares above. It is a simple descriptive exercise. It is not a forecast model, and the underlying shares are estimates.

```python
import math

# HMS Networks study year -> Industrial Ethernet share of new nodes (factory automation)
data = {2015: 0.34, 2016: 0.38, 2024: 0.71, 2025: 0.76, 2026: 0.79}

xs = list(data.keys())
ys = [math.log(s / (1 - s)) for s in data.values()]   # logit transform

n = len(xs)
mx, my = sum(xs) / n, sum(ys) / n
k = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sum((x - mx) ** 2 for x in xs)
b = my - k * mx
t0 = -b / k

def share(year):
    return 1 / (1 + math.exp(-(k * year + b)))

print(f"k  = {k:.4f} per year")
print(f"t0 = {t0:.1f} (share = 50%)")
for yr in (2020, 2024, 2026, 2030, 2035):
    print(yr, f"{share(yr) * 100:.1f}%")
```

**Output**

```plaintext
k  = 0.1796 per year
t0 = 2018.7 (share = 50%)
2020 55.7%
2024 72.1%
2026 78.7%
2030 88.3%
2035 94.9%
```

The fit reproduces the observed 2024 to 2026 values closely (72.1% against 71%, and 78.7% against 79%) and places the 50% crossover around 2018 to 2019. Values for 2030 and 2035 are extrapolations. [Speculation: the share could saturate below the curve's asymptote because the remaining fieldbus base includes long-lived process and legacy installations, and because the studies cover factory automation only.]

### Process Automation versus Factory Automation

The two domains consolidated differently.

| Aspect | Factory / discrete automation | Process automation |
| --- | --- | --- |
| Early dynamics | Many vendor buses and national standards, fast-moving machine cycles | Two main process fieldbus camps (FOUNDATION Fieldbus and PROFIBUS PA), plus HART on analog loops |
| Dominant outcome | Rapid shift to a small set of Industrial Ethernet protocols | Slower change, with HART persisting widely and fieldbus adoption concentrated in specific large projects |
| Example of scale | Large annual new-node volumes tracked by market studies | The largest FOUNDATION Fieldbus installations of 2006, at NanHai and SECCO in China, each connected around 15,000 devices |
| Safety | Safety protocols layered over the main networks | FOUNDATION for SIF met the IEC 61508 requirements up to SIL 3 |
| Next step | Industrial Ethernet with TSN and OPC UA | Ethernet-APL with PROFINET, EtherNet/IP, HART-IP, or OPC UA [4everland](https://bafybeiemxf5abjwjbikoz4mc3a3dla6ual3jsgpdr4cjr3oz3evfyavhwq.ipfs.4everland.io/wiki/BITBUS.html)[Wikipedia](https://www.wikipedia.org/wiki/Fieldbus_Foundation) |

[Inference] Process-industry adoption of digital fieldbus was slower for several reasons: long plant lifecycles and conservative change management, the sufficiency of HART for many instrument tasks, intrinsic-safety and power constraints, engineering complexity, and the cost of migrating working loops. Ethernet-APL is aimed at removing the physical-layer limitations of earlier Ethernet in this domain. It provides 10 Mbit/s full-duplex communication over distances up to 1,000 m and includes intrinsic safety capabilities. [moxa](https://moxa.com/en/technologies/ethernet-apl)

### Convergence by Layer

Consolidation is uneven across the communication stack.

| Layer | Convergence status |
| --- | --- |
| Physical layer | Strong convergence on Ethernet (IEEE 802.3), with single-pair Ethernet and Ethernet-APL extending it to field devices |
| Real-time data link and cyclic protocols | Still several competing protocols (PROFINET, EtherNet/IP, EtherCAT, and others), with TSN as a possible common basis |
| Application profiles | Remain protocol-specific |
| Information model | OPC UA increasingly used across protocols |
| Device integration | EDDL, FDT, and FDI coexist, with FDI designed to combine EDDL and FDT strengths |
| Functional safety | Separate safety protocols per ecosystem (PROFIsafe, CIP Safety, FSoE, and others) |
| Sensor level | IO-Link and similar technologies for simple devices |

### Implications for Engineers

| Topic | Practical consequence |
| --- | --- |
| Installed base | PROFIBUS, Modbus RTU, HART, and other legacy systems will remain in plants for years, so engineers need gateway, proxy, and migration skills |
| Technology selection | Choose technologies with healthy ecosystems: active consortia, certified product lines, and multiple suppliers |
| Lifecycle planning | Track vendor support and spare-parts availability for legacy buses, and plan migrations at scheduled shutdowns |
| Mixed networks | Expect several protocols, and use OPC UA, gateways, and common device-integration tools to bridge them |
| Reading market data | Check scope (new nodes or installed base, factory or process, global or regional) before applying a statistic |
| Standards claims | Treat "IEC 61158 compliant" as a statement about one type, not as a guarantee of interoperability |

#### Technology Lifecycle Indicators (Illustrative)

| Status indicator | Examples | Basis |
| --- | --- | --- |
| Growing share of new nodes | PROFINET, EtherNet/IP, EtherCAT | The HMS studies cited above |
| Declining new-node volume | PROFIBUS | PI's reported decline from 1.1 to 1.0 million new nodes |
| Withdrawn from standards | SwiftNet | Described as since withdrawn from IEC 61158 |
| Emerging | Ethernet-APL, OPC UA FX | Specifications and demonstrations, with product breadth still developing [Unverified] |
| Persistent niche or regional | CC-Link IE (Asia), Modbus variants | Regional strength noted in the 2023 and 2025 studies [magazine-industry-usa](https://magazine-industry-usa.com/news/111925-industrial-ethernet-in-eight-of-ten-new-nodes-%E2%80%93-fieldbus-decline-accelerates-according-to-hms-networks%E2%80%99-annual-analysis)[4everland](https://bafybeiemxf5abjwjbikoz4mc3a3dla6ual3jsgpdr4cjr3oz3evfyavhwq.ipfs.4everland.io/wiki/BITBUS.html) |

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "Fieldbus is obsolete" | Fieldbus share of new nodes has fallen, but large installed bases remain and new nodes still exist in the market studies |
| "IEC 61158 created one standard fieldbus" | It documented several technologies as separate types and profiles |
| "Industrial Ethernet means one protocol" | Several incompatible protocols share Ethernet hardware |
| "Market share equals installed base" | The cited studies measure new nodes in a year, not total devices in operation |
| "The market studies cover all industries" | They focus on factory automation, so process-industry adoption can differ |
| "All Ethernet protocols perform alike" | Cycle time, determinism, topology, and configuration effort differ between protocols |

**Conclusion**

The fieldbus market history is a story of fragmentation, political compromise, and then technological replacement. National and vendor buses in the 1980s led to the fieldbus wars of the 1990s, which ended in an IEC 61158 settlement that listed many technologies instead of choosing one. Consolidation then came from consortium mergers, shared device-integration standards, and above all the shift to Industrial Ethernet, which by the latest HMS study accounts for roughly four of every five new nodes in factory automation, led by PROFINET, EtherNet/IP, and EtherCAT. Process automation is moving along a slower path, with HART still prominent and Ethernet-APL providing a shared physical layer for the next generation. Engineers should plan for mixed, long-lived installations, read market data with its scope in mind, and choose technologies by ecosystem strength and lifecycle outlook.

**Related Topics**

- IEC 61158 and IEC 61784 structure: types, communication profile families, and conformance
- PROFIBUS and PROFINET: technology lineage and migration paths
- CIP family (DeviceNet, ControlNet, EtherNet/IP) and ODVA
- FOUNDATION Fieldbus H1 and HSE: architecture and project experience
- HART: digital communication on analog loops, HART-IP, and WirelessHART
- Industrial Ethernet real-time mechanisms: RT, IRT, TSN, and distributed clocks
- Ethernet-APL and single-pair Ethernet
- OPC UA, OPC UA FX, and field-level integration
- Device integration technologies: EDDL, FDT/DTM, and FDI
- Legacy fieldbus migration: gateways, proxies, and staged replacement
- Industrial wireless technologies and their share of new nodes
- Standards organizations and consortia in industrial automation