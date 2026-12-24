## Commodity Traders and Processors


### Overview

Commodity traders and processors form the **mid-stream bottleneck** of most agricultural supply chains. They buy from many farms, cooperatives and aggregators, store and move bulk product across regions and oceans, transform it into ingredients (flour, oil, meal, sugar, cocoa liquor, roasted coffee, ethanol), and sell to manufacturers, feed producers, retailers and governments.

A short refresher on terms used throughout:

- **Focal firm:** the organization from whose viewpoint supply chain tiers are numbered, such as a brand owner or retailer.
- **Tier:** a position counted by relationship distance from the focal firm.
- **Aggregation (commingling):** combining product from many sources into one lot, which reduces traceability granularity unless lot genealogy is deliberately recorded.

For a branded food manufacturer, a grain merchant, oilseed crusher or cocoa grinder is typically a **Tier 1 or Tier 2 supplier**, and the farms behind it are Tier 3 or deeper. The same company can occupy several depths in the same network (for example, as a direct ingredient supplier and as the supplier of a supplier), so the tier convention must be stated explicitly.

Two roles are distinct but often combined in one corporation:

| Role | Primary activity | Primary source of value |
| --- | --- | --- |
| **Trader (merchant)** | Buys, stores, ships and sells physical commodities, manages price and logistics risk | Origination, logistics optimization, arbitrage across location, time and quality, risk management |
| **Processor** | Physically transforms the commodity (crushing, milling, refining, grinding, roasting, fermenting) | Processing margin (the spread between product values and input cost), by-product utilization |

Large agribusiness groups are commonly vertically integrated across origination, storage, processing, freight and risk management, though the degree of integration differs by company and commodity.

**Why this tier matters architecturally**

- **Narrow waist of the hourglass:** thousands to millions of farms feed a handful of crushers, mills, grinders and export terminals, so one facility's data and controls can cover a very large upstream base.
- **Origin of most commingling:** bulk handling mixes grain, oilseed and sugar from many origins and farms, which is why identity-preserved, segregated and mass-balance chain-of-custody models exist.
- **Concentration of risk:** a single port, crusher or refinery outage can propagate to many downstream manufacturers.
- **Compliance leverage point:** deforestation, sanctions, food safety and sustainability rules are most efficiently enforced at traders and processors, since they see the most volume.
- **Cold chain scope:** most bulk dry commodities are not cold chain products, but several mid-stream processes are temperature-controlled (dairy powders and butter, edible oil and cocoa butter tempering, frozen concentrates, fish meal and frozen seafood, chilled meat primary processing, and controlled-atmosphere storage of fruit).

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Physical trading | Buying and selling the actual commodity for delivery, as distinct from financial instruments. |
| Origination | Sourcing product from producers, aggregators and local markets. |
| Merchandising | Matching supply to demand, managing basis, spreads, logistics and customer contracts. |
| Basis | Cash price minus a futures price (or a benchmark), reflecting local supply, demand, quality and transport. |
| Futures contract | Standardized exchange-traded contract to buy or sell at a set price on a future date. |
| Hedging | Taking an offsetting derivative position to reduce price risk on physical inventory or commitments. |
| Forward / flat price contract | Physical contract at an agreed price for later delivery. |
| Basis contract | Physical contract that fixes the basis while leaving the futures component to be priced later. |
| Crush margin | Soybean value as products minus soybean cost (see formula below). |
| Spark spread / processing spread | General term for processing margin over input cost. |
| FOB | Free On Board; seller delivers goods on the vessel at the named port of shipment (Incoterms). |
| CIF | Cost, Insurance and Freight to the named port of destination. |
| CFR | Cost and Freight, without insurance. |
| Demurrage | Charge payable when loading or discharge exceeds the agreed laytime. |
| Laytime | Time allowed in a charter party for loading and unloading. |
| Letter of credit (LC) | Bank instrument guaranteeing payment against compliant shipping documents. |
| Bill of lading (B/L) | Document of title and receipt issued by the carrier. |
| Warehouse receipt | Document issued by a licensed warehouse evidencing deposited, graded commodity. |
| Identity preserved (IP) | Chain-of-custody model keeping product from a single specified source separate. |
| Segregated (SG) | Certified product from multiple certified sources is kept separate from non-certified product. |
| Mass balance (MB) | Certified and non-certified product are mixed, with input and output volumes reconciled on paper. |
| Book and claim | Certificates are traded separately from physical product. |
| Extraction rate (yield) | Output quantity of a product per unit of input processed. |
| By-product | A secondary output of a process (meal, hulls, bran, molasses, pomace). |
| Tolling | Processor charges a fee to process owner-supplied raw material. |
| Direct sourcing | Buyer procures from farms or aggregators with fewer or no intermediary traders. |

### Structural Model

The diagram shows a representative agricultural commodity flow through traders and processors, from aggregation to manufacturers, with the control overlays that run across it. Tier numbers are relative to a branded manufacturer focal firm, and conventions vary.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1040 470" width="100%" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Commodity Trader and Processor Structure (svg_diagram)</title>
<text x="520" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Commodity Trader and Processor Structure (svg_diagram)</text>
<text x="520" y="44" text-anchor="middle" font-size="11" fill="currentColor">Material flow (downstream)</text>
<line x1="20" y1="52" x2="1020" y2="52" stroke="currentColor" stroke-width="1.5" marker-end="url(#ct-arrow)" />
<rect x="20" y="70" width="150" height="170" rx="8" fill="#c8e6c9" stroke="#555" />
<text x="95" y="92" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">TIER 3 AND BELOW</text>
<text x="95" y="112" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Farms</text>
<text x="95" y="140" text-anchor="middle" font-size="11" fill="#1a1a1a">Smallholders and</text>
<text x="95" y="156" text-anchor="middle" font-size="11" fill="#1a1a1a">large commercial farms</text>
<text x="95" y="172" text-anchor="middle" font-size="11" fill="#1a1a1a">Plantations, ranches</text>
<rect x="190" y="70" width="150" height="170" rx="8" fill="#fff9c4" stroke="#555" />
<text x="265" y="92" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">ORIGINATION</text>
<text x="265" y="112" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Aggregators</text>
<text x="265" y="140" text-anchor="middle" font-size="11" fill="#1a1a1a">Cooperatives, elevators,</text>
<text x="265" y="156" text-anchor="middle" font-size="11" fill="#1a1a1a">local buying stations,</text>
<text x="265" y="172" text-anchor="middle" font-size="11" fill="#1a1a1a">collectors</text>
<rect x="360" y="70" width="150" height="170" rx="8" fill="#ffe0b2" stroke="#555" />
<text x="435" y="92" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">TIER 2</text>
<text x="435" y="112" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Traders</text>
<text x="435" y="140" text-anchor="middle" font-size="11" fill="#1a1a1a">Merchants, silos,</text>
<text x="435" y="156" text-anchor="middle" font-size="11" fill="#1a1a1a">export terminals,</text>
<text x="435" y="172" text-anchor="middle" font-size="11" fill="#1a1a1a">freight, hedging</text>
<rect x="530" y="70" width="150" height="170" rx="8" fill="#ffcc80" stroke="#555" />
<text x="605" y="92" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">TIER 1 OR 2</text>
<text x="605" y="112" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Processors</text>
<text x="605" y="140" text-anchor="middle" font-size="11" fill="#1a1a1a">Crushers, mills,</text>
<text x="605" y="156" text-anchor="middle" font-size="11" fill="#1a1a1a">refiners, grinders,</text>
<text x="605" y="172" text-anchor="middle" font-size="11" fill="#1a1a1a">roasters, sugar mills</text>
<rect x="700" y="70" width="150" height="170" rx="8" fill="#e1f5fe" stroke="#555" />
<text x="775" y="92" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">TIER 1</text>
<text x="775" y="112" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Manufacturers</text>
<text x="775" y="140" text-anchor="middle" font-size="11" fill="#1a1a1a">Food, feed, biofuel,</text>
<text x="775" y="156" text-anchor="middle" font-size="11" fill="#1a1a1a">ingredient blenders,</text>
<text x="775" y="172" text-anchor="middle" font-size="11" fill="#1a1a1a">co-packers</text>
<rect x="870" y="70" width="150" height="170" rx="8" fill="#fce4ec" stroke="#555" />
<text x="945" y="92" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">FOCAL FIRM</text>
<text x="945" y="112" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Brand or Retailer</text>
<text x="945" y="140" text-anchor="middle" font-size="11" fill="#1a1a1a">Sets specifications,</text>
<text x="945" y="156" text-anchor="middle" font-size="11" fill="#1a1a1a">sourcing policies,</text>
<text x="945" y="172" text-anchor="middle" font-size="11" fill="#1a1a1a">sustainability targets</text>
<line x1="171" y1="155" x2="189" y2="155" stroke="currentColor" stroke-width="1.5" marker-end="url(#ct-arrow)" />
<line x1="341" y1="155" x2="359" y2="155" stroke="currentColor" stroke-width="1.5" marker-end="url(#ct-arrow)" />
<line x1="511" y1="155" x2="529" y2="155" stroke="currentColor" stroke-width="1.5" marker-end="url(#ct-arrow)" />
<line x1="681" y1="155" x2="699" y2="155" stroke="currentColor" stroke-width="1.5" marker-end="url(#ct-arrow)" />
<line x1="851" y1="155" x2="869" y2="155" stroke="currentColor" stroke-width="1.5" marker-end="url(#ct-arrow)" />
<path d="M95,242 C95,282 435,282 435,242" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#ct-arrow)" />
<text x="265" y="298" text-anchor="middle" font-size="11" fill="currentColor">Direct sourcing (bypasses collectors)</text>
<rect x="20" y="312" width="1000" height="28" rx="6" fill="#b3e5fc" stroke="#555" />
<text x="520" y="330" text-anchor="middle" font-size="11" fill="#1a1a1a">Logistics overlay: trucks, rail, barges, ports, ocean freight, bulk storage, temperature-controlled handling where needed</text>
<rect x="20" y="350" width="1000" height="28" rx="6" fill="#f3e5f5" stroke="#555" />
<text x="520" y="368" text-anchor="middle" font-size="11" fill="#1a1a1a">Risk and finance overlay: futures hedging, letters of credit, insurance, inventory finance, sanctions screening</text>
<rect x="20" y="388" width="1000" height="28" rx="6" fill="#e8f5e9" stroke="#555" />
<text x="520" y="406" text-anchor="middle" font-size="11" fill="#1a1a1a">Traceability and compliance layer: lot codes, chain of custody, geolocation, due diligence, certificates</text>
<text x="520" y="440" text-anchor="middle" font-size="11" font-style="italic" fill="currentColor">Typical shape: many farms, a few trading and processing hubs, many manufacturers, one focal firm</text>
</svg>

A flow-level view of a representative oilseed (soybean) chain, showing physical routes, by-products and the points where identity is lost:

```mermaid
flowchart LR
    F["Farms"] --> E["Country elevators and local buyers"]
    F --> CO["Cooperatives"]
    E --> T["Merchant silos and terminals"]
    CO --> T
    T -->|"river, rail, truck"| P["Export port elevator"]
    P -->|"ocean freight"| D["Destination port"]
    D --> CR["Crushing plant"]
    T -->|"domestic"| CR
    CR --> M["Soybean meal"]
    CR --> O["Crude soybean oil"]
    CR --> H["Hulls"]
    M --> FD["Feed mills"]
    O --> RF["Refinery"]
    RF --> FO["Edible oil and shortening"]
    RF --> BD["Biodiesel and renewable fuels"]
    FD --> LV["Livestock, poultry, aquaculture"]
    FO --> FM["Food manufacturers"]
    LV --> MP["Meat, dairy and egg processors"]
    FM --> R["Retailers and foodservice"]
    MP --> R
```

### Trader Archetypes and Business Models

| Archetype | Description | Typical strengths | Typical constraints |
| --- | --- | --- | --- |
| Global multi-commodity merchant | Origination, storage, freight and trading across many commodities and regions | Scale, information advantage, logistics control, financing capacity | Reputation and regulatory scrutiny, concentration risk |
| Integrated agribusiness / processor-trader | Combines origination and trading with large processing assets | Margin capture across stages, by-product use | Capital intensity, asset-specific risk |
| Regional or national merchant | Focuses on a country or region and a few commodities | Local relationships, flexible origination | Limited access to global freight and financing |
| Commodity specialist | Focused on one commodity (cocoa, coffee, cotton, sugar, grain) | Deep market expertise | Narrow diversification |
| Cooperative-owned processor/marketer | Farmer-owned entity that processes or markets member product | Member alignment, patronage | Governance and capital constraints |
| State trading enterprise | Government entity handling procurement, stockholding or exports | Food security role, policy tool | Political influence, market distortion risk |
| Broker / agent | Matches buyers and sellers for a fee without taking title | Low capital, information role | Limited control of physical flow |
| Digital trading platform | Online marketplace or origination app | Price transparency, reach | Adoption and liquidity |
| Tolling processor | Processes customer-owned raw material for a fee | Asset utilization | Margin dependence on volume |

**Margin structure:** physical traders usually earn thin per-unit margins and rely on high volume, logistics efficiency and risk management. Processors earn a spread that varies with raw material prices, product demand and by-product values, which can be volatile.

### Physical Trading Mechanics

**Contract types**

| Contract | Price setting | Common use |
| --- | --- | --- |
| Flat price (fixed) | Agreed outright | Certainty for both parties |
| Basis (fixed basis, futures to be fixed) | Basis agreed now, futures component fixed later | Producers and merchants managing futures timing |
| Hedge-to-arrive | Futures fixed now, basis set later | Locking futures with flexible basis |
| Minimum price | Floor price with upside participation | Producer risk protection |
| Formula or index-linked | Price tied to a published index | Long-term supply, biofuel feedstock |
| Cost-plus / tolling | Processing fee on owner-supplied material | Capacity utilization |
| Forward contract with premium | Price plus origin, quality or sustainability premium | Differentiated or certified supply |

**Incoterms (illustrative selection):**

| Term | Risk transfer point | Typical seller costs | Typical buyer costs |
| --- | --- | --- | --- |
| EXW | Seller's premises | Minimal | Nearly all transport |
| FCA | Handed to carrier | Export clearance | Main carriage, import |
| FOB | On board vessel at origin port | Origin inland costs, loading | Ocean freight, insurance, destination |
| CFR | On board vessel (cost to destination port) | Ocean freight | Insurance, discharge, import |
| CIF | On board vessel (cost, insurance, freight) | Ocean freight, minimum insurance | Discharge, import |
| DAP | Delivered at named place | Transport to destination | Import clearance, unloading |

Incoterms specify which party bears cost and risk at which point, but they do not by themselves transfer title or define payment terms, so contracts specify these separately. Incoterms rules are published by the International Chamber of Commerce, and the current edition is Incoterms 2020.

**Quality and contract standards**

- Grain, oilseed and feed trades are commonly governed by trade association contract forms (for example GAFTA and NAEGA forms), which define quality, inspection, arbitration and default procedures [Inference: specific form usage varies by commodity, route and counterparty].
- Quality is established by independent inspection at loading (weight, grade, moisture, foreign matter, mycotoxins, GMO status where relevant).
- Disputes commonly go to trade arbitration rather than courts.

**Typical shipping documents:** commercial invoice, bill of lading, certificate of origin, phytosanitary certificate, weight and quality certificates, fumigation certificate, insurance certificate, and sustainability or chain-of-custody certificates where applicable.

### Price Risk and Hedging

**Flat price decomposition**

$$P_{cash} = P_{futures} + B$$

where $B$ is the basis. Basis typically narrows or widens with local supply, storage cost, transport, quality and demand.

**Basis change and hedge outcome.** A merchant buys physical product and sells futures against it. The net realized margin $\Pi$ on a hedged position with quantity $Q$ is approximately:

$$\Pi = Q \cdot (B_{sell} - B_{buy}) - C_{carry}$$

where $B_{buy}$ and $B_{sell}$ are basis at purchase and sale and $C_{carry}$ is the cost of carrying the commodity per unit.

**Example (illustrative):** a merchant buys 5,000 tonnes of corn at a basis of -$15/t and sells at +$5/t. Carry cost is $8/t:

$$\Pi = 5000 \times (5 - (-15)) - 5000 \times 8 = 100{,}000 - 40{,}000 = \$60{,}000$$

If the futures hedge is lifted at the same time as the physical sale, futures gains and losses broadly offset the physical flat price move and the margin is driven mainly by basis and carry. A mismatch in timing, quantity or grade between physical and futures positions leaves **basis risk**, **timing risk** or **quality risk** unhedged.

**Hedge ratio (minimum variance).** For correlation $\rho$ between changes in cash and futures prices, and standard deviations $\sigma_S$ and $\sigma_F$:

$$h^{*} = \rho \cdot \frac{\sigma_S}{\sigma_F}$$

**Example (illustrative):** with $\rho = 0.9$, $\sigma_S = 1.2$ and $\sigma_F = 1.0$, the ratio is $h^{*} = 1.08$. Contract sizes are discrete, so the exact quantity is rounded, and real ratios shift over time.

**Cost of carry and storage economics.** Storing a commodity is attractive when the forward premium covers storage, interest and shrink:

$$F_{T} - S \geq c_{storage} + S \cdot r \cdot \tau + c_{shrink}$$

where $F_T$ is the forward price at delivery time $T$, $S$ is the current spot price, $c_{storage}$ is storage cost, $r$ is the annualized interest rate, and $\tau$ is storage duration in years.

**Example (illustrative):** for spot at $300/t, storage at $0.20/t per month over 6 months ($1.20/t), interest at 8\% per year over 0.5 years ($12/t) and shrink of $1/t, carry cost is $14.20/t. A forward premium above $14.20/t covers the cost.

**Market structure signals:** a futures curve with later contracts priced above nearer ones is called *contango* and supports storage. The opposite shape is *backwardation*, which discourages holding inventory.

### Processing Economics and Yields

Processors convert a raw commodity into several co-products. Margin depends on the value of all outputs against input and conversion cost.

**General processing margin per tonne of input:**

$$M = \sum_{j} y_j \cdot P_j - P_{in} - C_{conv}$$

where $y_j$ is the yield of product $j$ per unit input, $P_j$ its price, $P_{in}$ the input price, and $C_{conv}$ the conversion cost per unit input.

**Soybean crush margin (board crush) example.** Typical yields are about 0.22 tonnes of oil and about 0.78 tonnes of meal per tonne of beans on a rough basis, though actual yields depend on bean quality and plant (for example, 44% vs. 48% protein meal and hull handling).

Illustrative prices: soybeans $420/t, meal $380/t, oil $1,000/t, conversion cost $25/t.

$$M = 0.22 \times 1000 + 0.78 \times 380 - 420 - 25 = 220 + 296.4 - 445 = \$71.4\text{/t}$$

[Inference] Actual plant margins vary with moisture, protein content, plant efficiency, freight, by-product handling and financing, so board-style margins are indicative rather than a plant P&L.

**Extraction rates and by-products (indicative, vary by variety, quality and plant):**

| Commodity | Primary products | By-products | Indicative yield note |
| --- | --- | --- | --- |
| Wheat | Flour | Bran, germ, middlings | Flour extraction is often in the range of about 72 to 78% for white flour |
| Soybean | Oil, meal | Hulls, lecithin | About 18 to 20% oil by weight in beans, with a typical extraction fraction near 0.19 to 0.22 |
| Rapeseed / canola | Oil, meal | Hulls | Oil content about 40 to 45% by weight |
| Sugarcane | Sugar | Bagasse, molasses | Cane sugar recovery varies widely by region and season |
| Sugar beet | Sugar | Pulp, molasses | Sugar content typically in the mid-to-high teens by weight |
| Palm fruit | Crude palm oil, kernel | Empty fruit bunches, palm kernel meal | Oil extraction rate depends strongly on ripeness and time from harvest |
| Cocoa beans | Cocoa liquor, butter, powder | Shells | Butter share depends on bean and process |
| Coffee cherry | Green coffee | Husks, pulp | Dry processing and wet processing differ in yield |
| Corn (wet milling) | Starch, syrup, oil, gluten | Fiber, steep liquor | Product slate depends on plant configuration |
| Corn (dry milling) | Ethanol, distillers grains | Corn oil | Ethanol yield per bushel varies by plant |
| Milk | Powder, butter, cheese, whey | Buttermilk, permeate | Yield depends on fat and solids content |

**Mass balance across a process.** Input mass $m_{in}$, products $m_j$, losses and moisture removal:

$$m_{in} = \sum_j m_j + m_{loss} + m_{evap}$$

**Moisture shrink on drying.** Grain is dried to a storage moisture; the dry matter is conserved. For initial wet mass $W_0$ at moisture $M_0$ (percent) dried to $M_1$ (percent):

$$W_1 = W_0 \cdot \frac{100 - M_0}{100 - M_1}$$

**Example (illustrative):** drying 1,000 kg of maize from 20% to 14% moisture:

$$W_1 = 1000 \times \frac{80}{86} \approx 930.2 \text{ kg}$$

The roughly 69.8 kg of water removed is a shrink that must be priced and accounted for in contracts, along with the drying energy cost.

**Capacity utilization and unit cost.** A plant with fixed annual cost $F$, variable cost $v$ per tonne, capacity $K$ and utilization $u$:

$$c_{unit} = v + \frac{F}{uK}$$

**Example (illustrative):** with $F = \$20$ million, $K = 1.5$ million tonnes and $v = \$10$/t, unit cost is about $31.1/t at 60\% utilization, while it is about $24.8/t at 90% utilization. This is why processors protect throughput with continuous origination, forward sales and tolling.

### Storage, Handling and Cold Chain Interfaces

Most bulk dry commodities are ambient chain products. Storage quality depends on **moisture, temperature, aeration and pest control**, not refrigeration, though temperature management still matters.

| Commodity | Typical mid-stream storage | Key control variables | Cold chain relevance |
| --- | --- | --- | --- |
| Grains (wheat, corn, rice) | Flat storage, silos, bunkers, hermetic bags | Moisture, grain temperature, insect and mold control | Aeration cooling and fumigation, rarely refrigeration |
| Oilseeds | Silos | Moisture, oil quality, free fatty acid | Temperature monitoring to detect heating |
| Edible oils and fats | Insulated or heated tanks | Temperature to maintain pumpability and avoid oxidation | Heated or temperature-controlled tanks |
| Sugar (raw/refined) | Warehouses, bulk stores | Humidity, caking, moisture | Humidity control |
| Cocoa beans | Warehouses | Moisture and mold, pest control | Ventilated warehouses, ambient |
| Coffee (green) | Warehouses, bags, GrainPro-type liners | Moisture and humidity | Climate control for specialty lots |
| Dairy powders, butter, cheese | Temperature-controlled stores | Temperature, humidity | Chilled or frozen stores for butter and cheese |
| Meat, poultry, fish | Cold stores and freezers | Temperature, time | Core cold chain commodity |
| Frozen concentrates and pulps | Freezers | Frozen storage temperature | Core cold chain commodity |
| Fruit (controlled atmosphere) | CA rooms | Temperature, O$_2$, CO$_2$ | Core cold chain for stored apples and pears |

**Grain temperature and insect risk.** Stored grain warms when respiration and insect activity generate heat, and moisture migration can create hotspots. Operators monitor with temperature cables, aerate when ambient air is cooler than grain, and manage moisture before storage. Safe storage moisture limits differ by grain and duration, so local standards govern.

**Safe storage time (planning approximation).** For stored grain, higher moisture and temperature shorten safe storage life, and the relationship is commonly summarized in published storage-life tables rather than a single formula. [Inference: a typical guideline is that a roughly 10 °C rise cuts safe storage time substantially, but the exact factor depends on grain, moisture and local data.]

**Storage capacity and turnover.** Warehouse turnover $\theta$ over a period is:

$$\theta = \frac{V_{throughput}}{\bar{S}}$$

where $V_{throughput}$ is the volume moved and $\bar{S}$ is the average stored volume. Higher turnover reduces carrying cost per tonne.

**Cold store capacity (illustrative).** A cold store for 12,000 pallet positions with an average utilization of 85% holds about 10,200 pallets. If 60% of the pallets are frozen at or below minus 18 °C and 40% chilled, the two zones need different refrigeration systems and defrost and door-discipline procedures.

**Marine and inland transport.** Bulk grain and oilseeds move by barge, rail, truck and dry-bulk vessel. Containerized and reefer shipping is used for higher-value or perishable items (coffee, cocoa butter, fruit, frozen products). Reefer containers are generally designed to maintain, not to pull down, product temperature, so pre-cooling before loading is essential.

**Temperature-sensitive handling in processing.** Examples include chilling of milk before pasteurization, tempering of chocolate and cocoa butter, cold-pressed oil handling, cooling of freshly slaughtered carcasses, and blast freezing of seafood and fruit pulps. Exact set-points depend on the process and regulation.

### Traceability, Chain of Custody and Commingling

Trading and processing is where identity most often gets lost. Bulk silos, ship holds and process vessels mix product from many farms and countries.

**Chain-of-custody models and consequences**

| Model | Physical mixing | What can be claimed | Typical use |
| --- | --- | --- | --- |
| Identity preserved | None | Product from a single known source | Specialty, premium or regulated lots |
| Segregated | Certified only with certified | Product originates only from certified sources | Certified commodities |
| Mass balance | Allowed | Certified volume sold does not exceed certified volume purchased, over a defined period | Many sustainable commodity programs |
| Book and claim | Not linked | Support for sustainable production through certificates | Supplement or entry-level support |

**Mass-balance ledger.** For a facility with certified inputs $I_c(t)$, certified outputs $O_c(t)$, and an allowable carryover:

$$\sum_{t \in \text{period}} O_c(t) \leq \sum_{t \in \text{period}} I_c(t) \cdot y + B_{0}$$

where $y$ is the process yield for that product stream and $B_0$ is the opening certified balance. The period length, allocation rules and yield method are set by the specific certification scheme.

**Example (illustrative):** a refinery receives 1,000 t of certified crude oil in a month and 3,000 t of non-certified oil. It processes all of it at a 98% overall yield, so output is 3,920 t. The certified claim cap is $1000 \times 0.98 = 980$ t.

**Fraction of farms in a lot.** If lots form at an elevator or terminal from deliveries of average size $\bar{q}$, a lot of size $L$ contains approximately:

$$n_{sources} \approx \frac{L}{\bar{q}}$$

Large terminal lots can therefore contain thousands of sources, and recall scope or due diligence checks apply to the full set unless sub-lots and genealogy are recorded.

**Lot genealogy across transformation.** A transformation event consumes input lots and creates output lots:

$$\text{Output lot } L_{out} = f(\{L_{in}^{(1)}, \dots, L_{in}^{(n)}\}, \text{recipe}, \text{time})$$

Capturing these events is the basis of forward and backward trace.

**Example: transformation event in EPCIS 2.0 style**

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-11-15T08:00:00Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "TransformationEvent",
        "eventTime": "2026-11-14T22:10:00.000+00:00",
        "eventTimeZoneOffset": "+00:00",
        "inputQuantityList": [
          { "epcClass": "urn:epc:class:lgtin:4012345.100001.SOY-IN-1114", "quantity": 4200, "uom": "TNE" },
          { "epcClass": "urn:epc:class:lgtin:4012345.100001.SOY-IN-1115", "quantity": 1800, "uom": "TNE" }
        ],
        "outputQuantityList": [
          { "epcClass": "urn:epc:class:lgtin:4012345.200001.MEAL-1114", "quantity": 4680, "uom": "TNE" },
          { "epcClass": "urn:epc:class:lgtin:4012345.200002.OIL-1114", "quantity": 1320, "uom": "TNE" }
        ],
        "bizStep": "urn:epcglobal:cbv:bizstep:commissioning",
        "disposition": "urn:epcglobal:cbv:disp:active",
        "readPoint": { "id": "urn:epc:id:sgln:4012345.00020.0" },
        "bizLocation": { "id": "urn:epc:id:sgln:4012345.00020.0" }
      }
    ]
  }
}
```

This example is simplified and illustrative. Real implementations must validate against the published EPCIS schema and the partners' agreed profile, and bulk commodity flows often use different identifiers (such as batch or vessel numbers) than retail GTINs.

**Example: mass-balance ledger check in Python**

```python
from dataclasses import dataclass

@dataclass
class Movement:
    month: str
    kind: str      # "in" or "out"
    certified: bool
    tonnes: float

YIELD = 0.98       # assumed overall process yield (illustrative)
opening_balance = 0.0

movements = [
    Movement("2026-09", "in",  True,  1000),
    Movement("2026-09", "in",  False, 3000),
    Movement("2026-09", "out", True,   600),
    Movement("2026-09", "out", False, 3320),
]

certified_in  = sum(m.tonnes for m in movements if m.kind == "in"  and m.certified)
certified_out = sum(m.tonnes for m in movements if m.kind == "out" and m.certified)
cap = certified_in * YIELD + opening_balance

print(f"Certified credit cap: {cap:.1f} t")
print(f"Certified outputs claimed: {certified_out:.1f} t")
print(f"Remaining balance: {cap - certified_out:.1f} t")
print("Within cap" if certified_out <= cap else "EXCEEDS cap: investigate")
```

**Output**



```
Certified credit cap: 980.0 t
Certified outputs claimed: 600.0 t
Remaining balance: 380.0 t
Within cap
```

Certification programs differ in the period over which balances may be carried, whether balances may roll forward, and whether input and output must be at the same facility, so use the applicable scheme rules in production code.

**Direct-sourcing traceability map.** Some processors and traders publish lists of mills, silos or sourcing regions and maintain supplier registers. Tracing to the farm is easier where the trader has direct purchasing programs, farmer registries and geolocation data, and harder where product comes from open-market spot purchases through multiple dealers. A common pattern is to track **to the first collection point or mill** (sometimes called traceability to the mill or to the aggregation point) as the reliable baseline, and extend to the plantation or farm for higher-risk commodities.

### Regulatory, Compliance and Sustainability Landscape

| Domain | Instrument or practice | Implication for traders and processors |
| --- | --- | --- |
| Deforestation | EU Regulation 2023/1115 (EUDR) | Requires due diligence and geolocation of production plots for cattle, cocoa, coffee, oil palm, rubber, soya and wood, and derived products. Application dates have been postponed more than once, so verify the current status. |
| Food safety | HACCP, GFSI-benchmarked schemes (FSSC 22000, BRCGS, SQF, IFS), national preventive-controls rules | Applies to processors and food-grade stores. Feed schemes (for example GMP+) cover feed ingredients. |
| Mycotoxins and contaminants | Maximum levels set by national and regional authorities and Codex | Testing at receipt, blending constraints, rejection and diversion rules |
| Traceability | EU General Food Law (EC) 178/2002, US FSMA rules, national rules | One-step-back, one-step-forward records at minimum |
| Sanctions and trade controls | National and multilateral sanctions regimes, export bans, quotas | Counterparty screening, vessel and route screening, license checks |
| Plant health | Phytosanitary certificates, fumigation standards | Required for cross-border movement of plant products |
| GMO | Authorization and labeling regimes | Segregation and testing for non-GMO or GMO-free claims |
| Anti-corruption and anti-money-laundering | National laws and international conventions | Third-party due diligence for agents and intermediaries |
| Human rights and labor | Due diligence laws and frameworks (for example OECD guidance, UN Guiding Principles) | Supply chain risk assessment and remediation |
| Sustainability certification | RSPO, RTRS, ProTerra, Rainforest Alliance, Fairtrade, ISCC | Chain-of-custody models and audit obligations |
| Biofuel and renewable feedstocks | Sustainability and greenhouse gas rules (for example EU Renewable Energy Directive) | Feedstock proof of origin and emissions accounting |
| Competition law | Merger and conduct rules | Limits on information exchange and market behavior |

Regulatory text, thresholds and effective dates change. Treat this table as an orientation map and verify current official sources before relying on it for compliance.

### Risk Architecture

| Risk | Description | Typical mitigations |
| --- | --- | --- |
| Price risk | Adverse flat price or spread movement | Futures, options, swaps, forward sales, natural hedges |
| Basis risk | Cash and futures prices diverge | Basis contracts, location and grade matching |
| Counterparty and credit risk | Buyer or seller defaults | Letters of credit, credit insurance, margining, diversification |
| Performance and default risk | Seller fails to deliver, often when prices rise | Performance guarantees, vetted origination networks, arbitration clauses |
| Logistics risk | Port congestion, river levels, rail disruption, weather | Multiple routes, storage buffers, chartering flexibility |
| Quality risk | Moisture, mycotoxins, contamination, off-spec lots | Inspection at origin and destination, blending limits, testing |
| Geopolitical and policy risk | Export bans, tariffs, sanctions, conflict | Origin diversification, scenario planning, trade compliance |
| Climate and supply risk | Droughts, floods, pests | Sourcing diversification, forward cover, insurance |
| FX and interest risk | Currency and funding cost movements | FX forwards, interest hedges |
| Asset risk | Crush plant or terminal outage | Maintenance, redundancy, business interruption insurance |
| Reputation and sustainability risk | Association with deforestation or labor abuse | Supplier codes, monitoring, remediation, transparency |
| Concentration risk (system-level) | A few facilities dominate flows | Buyer-side multi-sourcing and visibility into mid-stream hubs |
| Fraud risk | Mislabeling, certificate fraud, adulteration | Document verification, laboratory testing, audits, mass-balance reconciliation |

**Value-at-risk style approximation (parametric) for an unhedged position.** For position value $V$, daily volatility $\sigma$, confidence factor $z$ (for example 1.65 for 95% one-sided) and horizon $h$ days:

$$\text{VaR} \approx z \cdot \sigma \cdot V \cdot \sqrt{h}$$

**Example (illustrative):** for a $20 million position with daily volatility of 1.4\% over 5 days at 95\%: $1.65 \times 0.014 \times 20{,}000{,}000 \times \sqrt{5} \approx \$1.03$ million. [Inference] Parametric VaR assumes normally distributed returns and understates tail risk during market disruptions, so firms supplement it with stress tests.

### Buyer Governance and Engagement Models

A focal firm can govern traders and processors through several approaches.

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Spot purchasing | Buy at market, minimal commitment | Flexibility | Little visibility or leverage |
| Long-term supply agreements | Multi-year contracts with quality and sustainability terms | Predictability, ability to specify standards | Price renegotiation, reduced flexibility |
| Supplier code of conduct and policy | Requirements on sourcing, deforestation, labor | Scalable baseline | Requires verification |
| Direct sourcing programs | Buyer funds sourcing from specified farmer groups | High visibility | Limited scale, cost to serve |
| Joint ventures / vertical integration | Buyer co-owns or owns processing assets | High control | Capital and operational complexity |
| Sector platforms and landscape initiatives | Collective action by multiple buyers and traders | Shared costs, pre-competitive collaboration | Slow, free-rider issues |
| Certification and chain-of-custody requirements | Require specific certified inputs | Audit-backed claims | Mass balance may not give physical traceability |
| Transparency programs | Require mill lists, plot data, risk assessments | Evidence for due diligence | Data quality and verification effort |

Power asymmetries run both ways: concentrated traders and processors may hold market power over producers, while very large retailers and brand owners may hold power over traders. Competition and unfair-trading-practice rules in some jurisdictions address specific behaviors.

### Digital and Data Architecture

| Capability | Typical technology | Notes |
| --- | --- | --- |
| Trade and risk management (CTRM) | CTRM systems for positions, contracts, logistics and P&L | Core system for merchants |
| Market data | Exchange feeds, price assessments, weather and satellite data | Inputs to hedging and origination |
| Contract management | Digital contracts, templates, clause libraries | Reduces dispute risk |
| Trade finance | LC platforms, electronic bills of lading, supply-chain finance | Speeds documentation and funding |
| Logistics visibility | Vessel tracking, rail and barge tracking, port calls | Demurrage and ETA management |
| Quality data | Laboratory information systems, inspection reports, NIR analyzers | Links quality to lots |
| Traceability and compliance | Supplier registries, plot geolocation, chain-of-custody ledgers, due diligence statements | Needed for deforestation and certification rules |
| Plant operations | SCADA, MES, historians, yield and energy monitoring | Process control and margin optimization |
| Sustainability analytics | Emissions accounting, land-use risk screening | Scope 3 and customer reporting |

**Reference architecture**

```mermaid
flowchart TD
    MD["Market data and price feeds"] --> CTRM["CTRM: positions, contracts, P and L"]
    FARM["Supplier and farm registry"] --> TRC["Traceability and compliance engine"]
    PLOT["Plot geolocation and risk screening"] --> TRC
    LAB["Lab and inspection data"] --> TRC
    CTRM --> LOG["Logistics and vessel scheduling"]
    LOG --> TRC
    PLANT["Plant MES and SCADA"] --> TRC
    TRC --> CERT["Certificates and mass-balance ledger"]
    TRC --> DD["Due diligence statements and customer reports"]
    CTRM --> FIN["Trade finance and treasury"]
    CERT --> API["Customer and regulator data API"]
    DD --> API
    API --> BUY["Manufacturer, brand and retailer systems"]
```

[Inference] Electronic bills of lading and distributed ledgers have been piloted and adopted in parts of trade documentation, but adoption is uneven, and for traceability the limiting factor is typically data capture at origin rather than the choice of ledger technology.

### Design Methodology

For a focal firm mapping or governing a commodity chain, or for a trader or processor designing its own network:

1. **Define commodity scope and product flows:** list raw commodities, derived ingredients and by-products for the product family in question.
2. **Map the mid-stream nodes:** identify traders, silos, terminals, crushers, mills, refineries and ports, with legal entities and site identifiers.
3. **Determine tier convention:** state whether tiers follow contractual hops or physical handling, and how multi-tier appearances are handled.
4. **Identify bottlenecks:** rank nodes by volume share and substitutability. Control and data capture at these nodes yield the greatest coverage.
5. **Select chain-of-custody model per commodity and claim:** match model to the claim to be made.
6. **Specify data requirements:** supplier registry fields, lot genealogy events, origin evidence, lab results, certificates and due diligence documentation.
7. **Design contract structures:** price formula, quality specification, sustainability clauses, audit rights, remedies and arbitration.
8. **Set risk limits:** position limits, counterparty limits, concentration limits by node and region.
9. **Plan storage and logistics:** capacity, turnover, quality preservation, temperature-controlled interfaces and contingency routes.
10. **Define KPIs and test:** run mock traces, mass-balance reconciliations and scenario stress tests, then extend visibility where tests fail.

### Worked Example: Cocoa Chain from Origin to a Chocolate Manufacturer

**Example**

A confectionery brand (focal firm) sources cocoa liquor and butter for a private-label product line.

| Layer | Entity | Role |
| --- | --- | --- |
| Focal firm | Confectionery brand | Specifies quality, sustainability and traceability requirements |
| Tier 1 | Chocolate manufacturer (co-packer) | Converts liquor, butter, powder and sugar into finished product |
| Tier 2 | Cocoa grinder-processor | Roasts and grinds beans, presses butter and powder |
| Tier 2 | Cocoa trader and exporter | Buys beans from cooperatives and exporters, manages freight and risk |
| Origination | Cooperatives, buying agents, village collectors | Collect, ferment-check, dry-check and bulk beans |
| Tier 3 and below | Smallholder cocoa farms | Grow, harvest, ferment and dry beans |

**Flow and control points (illustrative)**

| Step | Control point | Data captured |
| --- | --- | --- |
| Farm to buying agent | Moisture and visual quality check, weigh | Farmer ID, plot ID, weight, grade, price |
| Cooperative warehouse | Lot formation, bagging, labeling | Lot code, member list, moisture reading |
| Trader export warehouse | Sampling, fumigation, quality certificate | Container lot, sampling report |
| Port and vessel | Loading, bill of lading | B/L number, vessel, container IDs |
| Grinder receiving | Inspection, cut test, moisture and defect sampling | Intake lot, quality results |
| Grinding and pressing | Transformation event | Liquor, butter and powder lots linked to bean lots |
| Manufacturer | Production batch | Finished lot linked to liquor and butter lots |

**Yield cascade (illustrative).** Starting from 1,000 kg of beans with 8% shell and 4% process loss (including moisture and residue), the usable nib fraction is approximately 1000 × (1 − 0.08) × (1 − 0.04) = 883.2 kg of nibs. [Inference] Real nib yields vary by bean quality, bean size and roasting approach.

If the nibs are pressed into about 55% butter and 45% cake (typical order of magnitude, depends on press settings and product type), butter output is $883.2 \times 0.55 \approx 485.8$ kg and cake is about 397.4 kg.

**Chain-of-custody claim example.** The brand wants a claim that its product contains cocoa from certified sources.

| Model | Physical meaning | Brand claim |
| --- | --- | --- |
| Segregated | Certified beans kept apart through grinding | Product contains only certified cocoa |
| Mass balance | Certified and non-certified are mixed in grinding | Equivalent volume of certified cocoa was purchased on the brand's behalf |
| Book and claim | No physical link | Support for certified production through certificates |

**Trace-back scenario (illustrative).** An elevated contaminant result is found on a finished lot. The manufacturer identifies the liquor and butter lots in the batch, the grinder identifies the intake bean lots and exporters, the trader provides container and warehouse lot data, and the cooperative's registry provides the member deliveries and plots. If lots were closed at a limited size and genealogy was recorded at each step, the scope narrows to a bounded set of cooperatives and farms. If lots were pooled at the trader or terminal without sub-lot records, the scope expands to the whole pool and the trace may stop at the aggregation point rather than the farm.

**Cold chain interface:** beans themselves are stored in ventilated, ambient warehouses with moisture and pest control. The cold chain starts at cocoa butter and liquor tempering, finished chocolate warehousing and distribution to climate-sensitive markets, where temperature excursions can cause fat bloom or product damage. Exact limits depend on formulation and the buyer's specification.

### Performance Metrics

| Metric | Definition | Why it matters |
| --- | --- | --- |
| Origin traceability coverage | Share of volume traceable to first collection point, mill, or farm | Due diligence readiness |
| Plot geolocation coverage | Share of volume from plots with valid geodata | Regulatory compliance |
| Mass-balance reconciliation variance | $\left\lvert \sum Q_{out} - y\sum Q_{in}\right\rvert / (y\sum Q_{in})$ | Data integrity and fraud detection |
| Processing margin | $M$ per tonne | Plant profitability |
| Capacity utilization | $u = V_{processed}/K$ | Unit cost driver |
| Extraction yield variance | Actual vs. expected product yield | Process efficiency, quality issues |
| Inventory turnover | $\theta = V_{throughput}/\bar{S}$ | Working capital efficiency |
| Demurrage and detention cost | Cost per tonne shipped | Logistics efficiency |
| On-time-in-full (OTIF) | Share of orders delivered on time and complete | Customer service |
| Quality claim rate | Share of shipments with quality disputes | Quality control effectiveness |
| Contract default or washout rate | Share of contracts not performed | Counterparty reliability |
| Hedge effectiveness | Reduction in P&L variance due to hedging | Risk management quality |
| Certified volume ratio | Share of volume under a certification and chain-of-custody model | Sustainability program coverage |
| Scope 3 intensity by commodity | Emissions per tonne of product | Climate reporting |
| Time to trace | Time from trigger to list of affected lots and sources | Recall speed |

### Common Pitfalls

- **Treating a trader as a transparent pipe:** traders and processors actively blend, store and re-sell, so their records, not the upstream farm's, often determine what can be proven.
- **Confusing mass balance with physical traceability:** a mass-balance claim supports volume equivalence, not the presence of a specific source's product in a specific lot.
- **Ignoring basis and quality risk when "hedged":** a futures hedge covers flat price, not location, grade, timing or counterparty risk.
- **Assuming tier numbers are fixed:** the same company may appear at several depths, and the convention must be documented.
- **Overlooking by-product flows:** meals, hulls, molasses and shells carry their own origin and compliance claims and enter feed and energy chains.
- **Cold chain assumptions for bulk goods:** most dry commodities do not need refrigeration, but moisture, temperature and pest control still determine storage life, and some derived products (dairy, meat, fish, pulps, butter) are fully cold chain products.
- **Relying on certificates alone:** certificates need verification, mass-balance checks and spot audits.
- **Scope gaps for indirect suppliers:** due diligence rules often extend to upstream suppliers the focal firm does not contract directly.
- **Ignoring concentration at ports and terminals:** a single choke point can disrupt many chains regardless of how many traders appear to supply them.
- **Using indicative yields as plant data:** extraction rates, margins and storage limits shown in reference tables vary by variety, season, equipment and standards, so system behavior and actual results may differ.
- **Assuming regulations are static:** dates, thresholds and scope of deforestation, traceability and sustainability rules change, so verify the current text.

**Key Points**

- Commodity traders and processors are the narrow waist of agricultural supply chains, converting many small farm lots into standardized bulk flows and ingredients, and they are where commingling, price risk, logistics risk and compliance leverage concentrate.
- Traders earn thin margins from origination, logistics and risk management, while processors earn a spread over input cost, with by-product values materially affecting profitability.
- Price risk is managed with futures and basis contracts, but a hedge leaves basis, quality, timing and counterparty risk, so risk architecture must cover more than flat price.
- Processing economics depend on yields, utilization and by-product markets, so capacity utilization and throughput security shape commercial behavior.
- Most bulk commodity storage is ambient but still needs strict moisture, temperature and pest control, and cold chain applies to dairy, meat, fish, pulps, butter and controlled-atmosphere fruit.
- Chain-of-custody models (identity preserved, segregated, mass balance, book and claim) determine what can honestly be claimed about product origin, and mass balance does not guarantee physical presence of specific source product.
- Regulations on deforestation, food safety, sanctions and due diligence are pushing traceability and plot-level data upstream through traders and processors, and their dates and details change.
- Buyers can govern this tier through contracts, direct sourcing, certification, transparency requirements and sector platforms, and should verify the data with mock traces and mass-balance reconciliations.

**Conclusion**

Traders and processors connect fragmented farm production to standardized industrial demand, and their architecture combines physical logistics, financial risk management, transformation economics and compliance data. A well-designed chain treats these firms as high-leverage control points: it records lot genealogy through every blend and transformation, selects chain-of-custody models that match the claims being made, hedges beyond flat price, and keeps storage and cold chain interfaces explicit. Focal firms and mid-stream operators that measure traceability coverage, mass-balance variance, margin drivers and time to trace can see where their visibility is real and where it is only assumed.

**Related Topics**

- Chain-of-Custody Models and Mass Balance Accounting
- Futures, Basis and Hedging in Agricultural Markets
- Oilseed Crushing and Edible Oil Refining
- Grain Storage, Aeration and Quality Preservation
- Cocoa, Coffee and Sugar Supply Chain Structures
- Port, Terminal and Bulk Shipping Logistics
- Incoterms, Trade Finance and Documentary Credits
- Deforestation Due Diligence and Plot Geolocation
- Mycotoxin and Contaminant Management in Bulk Commodities
- Dairy Processing and Cold Chain Interfaces
- Food Fraud and Certificate Integrity
- Scope 3 Emissions Accounting for Agricultural Commodities
- Commodity Trading and Risk Management Systems
- Supply Chain Concentration and Systemic Risk