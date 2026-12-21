## Scope 2 Location Based and Market Based Methods

### Overview

**Scope 2 emissions** are indirect greenhouse gas (GHG) emissions from the generation of purchased or acquired electricity, steam, heating, or cooling that the reporting organization consumes. The emissions physically occur at the power plant or heat source, but they are counted in the buyer's inventory because the buyer's demand causes them.

The **GHG Protocol Scope 2 Guidance** (2015, an amendment to the Corporate Accounting and Reporting Standard) requires two methods, and organizations with operations in markets that offer contractual instruments must report both:

1. **Location-based method:** reflects the average emissions intensity of the grids where energy consumption physically occurs.
2. **Market-based method:** reflects the emissions from the electricity that the organization has chosen to buy, using contractual instruments, supplier-specific data, or a residual mix.

The two methods answer different questions. Location-based asks how carbon-intensive the grid is where the organization operates. Market-based asks what the organization's purchasing decisions are worth in emissions terms.

Two related concepts underpin this topic. The **organizational boundary** is the set of operations whose emissions an organization consolidates (by equity share, financial control, or operational control). **Scope 1** covers direct emissions from owned or controlled sources. Scope 2 includes only energy that crosses the organizational boundary as a purchase or acquisition. Electricity generated and consumed on site is Scope 1 at the generator, and it is not counted again in Scope 2.

### Foundational Concepts

| Term | Definition |
| --- | --- |
| Activity data | Quantity of energy consumed, usually in kWh or MWh for electricity and MWh, GJ, or MMBtu for heat and cooling |
| Grid emission factor (grid-average EF) | Average emissions per unit of electricity generated or consumed in a defined grid region, in tCO2e/MWh or kgCO2e/kWh |
| Energy attribute certificate (EAC) | A tradable instrument that conveys the attributes of one unit of electricity generation (such as fuel source and emission rate) separately from the electricity |
| Contractual instrument | Any contract that conveys energy attribute claims, including EACs, power purchase agreements (PPAs), and supplier contracts |
| Supplier-specific (utility-specific) EF | Emission rate of the electricity a particular supplier provides, calculated from its own generation and purchases |
| Residual mix | Emission factor for the electricity left in a market after all tracked attribute claims have been removed |
| Market boundary | Geographic area within which instruments can be validly applied to consumption (for example, a country or a multi-country certificate market) |
| Transmission and distribution (T&D) losses | Electricity lost between generation and consumption, reported by the end user in Scope 3 Category 3 (fuel- and energy-related activities not in Scope 1 or 2) |
| Dual reporting | Reporting both a location-based and a market-based Scope 2 total |
| CO2e | Carbon dioxide equivalent, using 100-year Global Warming Potentials (GWPs) |

**What counts as Scope 2**

- Purchased grid electricity consumed by the organization's facilities, data centers, and owned or controlled fleets of electric vehicles charged at its sites.
- Purchased steam, district heating, and district cooling.
- Electricity acquired through private wires, direct lines, or on-site generation owned by a third party (for example, an on-site solar array under a power purchase arrangement).

**What does not count as Scope 2**

- Fuel burned on site for heat (Scope 1).
- Upstream emissions of fuels used to generate the purchased energy (Scope 3 Category 3).
- Electricity that the organization generates on site and consumes (Scope 1 at the generator).
- Electricity bought for resale to end users. Utilities report T&D losses on their own networks in Scope 2 under the Scope 2 Guidance. Verify the treatment of resold energy against the current guidance.

### Illustration of the Two Methods

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Scope 2 Location-Based and Market-Based Methods (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" stroke="#cbd5e1" />
<text x="450" y="30" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Scope 2 Dual Reporting Flow (svg_diagram)</text>
<rect x="300" y="50" width="300" height="60" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="450" y="76" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Activity data</text>
<text x="450" y="96" text-anchor="middle" font-size="12" fill="#0f172a">MWh of electricity, steam, heat, cooling by site</text>
<line x1="380" y1="110" x2="220" y2="150" stroke="#334155" stroke-width="2" marker-end="url(#a2)" />
<line x1="520" y1="110" x2="680" y2="150" stroke="#334155" stroke-width="2" marker-end="url(#a2)" />
<rect x="20" y="152" width="400" height="230" rx="10" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="220" y="178" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Location-based method</text>
<g font-size="12" fill="#0f172a" text-anchor="middle">
<text x="220" y="204">Question: how carbon-intensive is the local grid?</text>
<text x="220" y="232" font-weight="bold">Emission factor</text>
<text x="220" y="250">Grid-average EF for the region of consumption</text>
<text x="220" y="278" font-weight="bold">Typical sources</text>
<text x="220" y="296">National or sub-national grid inventories</text>
<text x="220" y="324" font-weight="bold">Responds to</text>
<text x="220" y="342">Efficiency, site choice, grid decarbonization</text>
<text x="220" y="368">Does not reflect purchasing choices</text>
</g>
<rect x="480" y="152" width="400" height="230" rx="10" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="680" y="178" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Market-based method</text>
<g font-size="12" fill="#0f172a" text-anchor="middle">
<text x="680" y="204">Question: what energy did we choose to buy?</text>
<text x="680" y="232" font-weight="bold">Emission factor hierarchy</text>
<text x="680" y="250">EACs, PPAs, supplier-specific, residual mix, grid average</text>
<text x="680" y="278" font-weight="bold">Typical sources</text>
<text x="680" y="296">Certificate registries, contracts, residual mix publishers</text>
<text x="680" y="324" font-weight="bold">Responds to</text>
<text x="680" y="342">Procurement choices plus efficiency</text>
<text x="680" y="368">Requires quality criteria to avoid double counting</text>
</g>
<line x1="220" y1="382" x2="220" y2="410" stroke="#334155" stroke-width="2" marker-end="url(#a2)" />
<line x1="680" y1="382" x2="680" y2="410" stroke="#334155" stroke-width="2" marker-end="url(#a2)" />
<rect x="20" y="412" width="860" height="44" rx="8" fill="#f0fdf4" stroke="#15803d" stroke-width="2" />
<text x="450" y="439" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Two Scope 2 totals reported side by side (tCO2e), with methods, factors, and instruments disclosed</text>
</svg>

### Location-Based Method

#### Principle

The location-based method multiplies energy consumed by the average emission factor of the grid supplying that energy. It ignores certificates, contracts, and supplier choices. Two organizations in the same grid with identical consumption report identical location-based emissions.

#### Formula

$$E_{loc} = \sum_{i} A_i \times EF_{grid,i}$$

Here $A_i$ is the consumption at site $i$ (MWh) and $EF_{grid,i}$ is the grid-average factor for the grid serving site $i$ (tCO2e/MWh).

Where factor sets publish gases separately, convert to CO2e using the organization's chosen GWP set:

$$EF_{grid,CO_2e} = EF_{CO_2} + GWP_{CH_4} \times EF_{CH_4} + GWP_{N_2O} \times EF_{N_2O}$$

#### Grid Factor Hierarchy

The Scope 2 Guidance encourages the most geographically and temporally specific data available, in roughly this order:

1. Local or sub-national grid factors (for example, regional subgrids within a country).
2. National grid-average factors.
3. Regional or continental averages when national data are unavailable.

Common factor sources include national environmental agencies and energy departments, the International Energy Agency (IEA) emission factors database, and the European Environment Agency (EEA). Examples of national and sub-national sets include U.S. EPA eGRID subregions and UK DESNZ (formerly BEIS) conversion factors. [Unverified: dataset names, editions, and coverage change between releases, so confirm the current edition and licensing terms.]

#### Practical Notes

- **Generation vs. consumption basis:** Some factors are per unit of net generation, and some include grid imports or T&D losses. Record which basis the factor uses.
- **Vintage:** Grid factors are published with a lag, often a year or more. Use the most recent available edition and disclose the data year. [Inference: lag varies by dataset.]
- **Annual vs. finer resolution:** Annual averages are standard practice. Monthly, hourly, or marginal factors may be used for analysis, but should be labeled and kept separate from the reported inventory unless the reporting program permits them.
- **T&D losses:** The end user reports energy lost in T&D in Scope 3 Category 3, not Scope 2. If $\ell$ is the fraction of electricity entering the grid that is lost, then:

$$E_{T\&D} = A \times \frac{\ell}{1-\ell} \times EF_{grid}$$

Many factor sets publish a ready-made T&D loss factor, which avoids this calculation. Conventions differ, so verify the basis of the factor you use.

### Market-Based Method

#### Principle

The market-based method calculates emissions from the electricity the organization contractually claims. Each MWh consumed is assigned an emission factor according to the instrument or data source that backs it. Consumption with no instrument backing falls to supplier-specific data, the residual mix, or, as a last resort, the grid average.

#### Formula

$$E_{mkt} = \sum_{i}\sum_{k} A_{i,k} \times EF_{i,k}, \qquad \sum_{k} A_{i,k} = A_i$$

Here $A_{i,k}$ is the portion of site $i$'s consumption covered by emission-factor source $k$ (an instrument, a supplier-specific rate, the residual mix, or the grid average). The constraint ensures that every MWh is assigned exactly one factor.

#### Emission Factor Hierarchy

The Scope 2 Guidance sets a hierarchy of preference for market-based emission factors:

| Priority | Source | Notes |
| --- | --- | --- |
| 1 | Energy attribute certificates, or equivalent instruments conveyed with contracts | RECs, GOs, REGOs, I-RECs, and similar; bundled or unbundled |
| 2 | Direct contracts for specified generation (such as physical or virtual PPAs) | Must meet the quality criteria |
| 3 | Supplier- or utility-specific emission rate | Must be calculated and disclosed on a consistent basis, with no double counting |
| 4 | Residual mix | Preferred fallback when available for the market |
| 5 | Other grid-average factors | Last resort, with disclosure that it may double count claims |

If the organization can only use grid-average factors for the market-based method (because no instruments, supplier data, or residual mix exist), the Scope 2 Guidance expects it to say so. In that case the two totals will be equal for that part of the portfolio.

#### Scope 2 Quality Criteria

For a contractual instrument to be used in the market-based method, the Guidance sets quality criteria. In summary, an instrument must:

1. Convey the GHG emission rate attribute of the electricity it represents.
2. Be the only instrument that carries that attribute claim for that quantity of electricity (a unique claim, so no double counting).
3. Be tracked, redeemed, retired, or cancelled by or on behalf of the reporting organization.
4. Be issued and redeemed as close as possible to the period of energy consumption to which it is applied.
5. Be sourced from the same market in which the reporting organization's electricity-consuming operations are located.

The Guidance's own text defines these criteria and the supporting disclosure requirements, so consult it directly when assessing a specific instrument. [Unverified: the wording and numbering of criteria in your edition may differ from this summary.]

#### Instrument Types

| Instrument | Description | Considerations |
| --- | --- | --- |
| Unbundled EACs (RECs, GOs, REGOs, I-RECs) | Certificates purchased separately from the electricity | Quality varies by registry, vintage, and market boundary |
| Bundled EACs | Certificates sold together with electricity delivery | Typical in utility green tariffs |
| Physical PPA | Contract for electricity from a specific facility, often with a direct connection | Clear link to a source, with certificates transferred or retired |
| Virtual (financial) PPA | Contract for difference settled financially, usually with certificates delivered | Instrument validity depends on certificate transfer and retirement |
| Utility green tariff | Utility product backed by tracked renewable supply | Must meet the quality criteria and be disclosed |
| Supplier-specific rate | Emission rate of the supplier's overall fuel mix | Acceptable if calculated consistently and without double counting |

**Treatment of renewable instruments:** A renewable energy instrument for wind or solar generation carries a zero combustion emission rate. Biogenic CO2 from biomass is reported outside the scope totals, while CH4 and N2O from biomass combustion remain in Scope 2. Upstream lifecycle emissions are not part of the Scope 2 emission rate.

#### Residual Mix

The residual mix prevents double counting between the organization's claims and the claims of others. It starts with the full generation mix and removes everything already claimed through certificates and supplier disclosures:

$$EF_{res} = \frac{E_{total} - E_{claimed}}{G_{total} - G_{claimed}}$$

Here $E_{total}$ and $G_{total}$ are the emissions and net generation of the market (adjusted for imports and exports). $E_{claimed}$ and $G_{claimed}$ are the emissions and generation whose attributes have been claimed elsewhere.

Because renewable attributes are removed from the pool, the residual mix is usually more carbon-intensive than the grid average in markets with significant certificate sales. Residual mixes are published in some regions, for example the AIB European Residual Mix and Green-e residual mix for U.S. regions. [Unverified: publishers, coverage, and calculation rules change by year.]

#### Market-Based Decision Logic

```mermaid
flowchart TD
    A["Quantify electricity consumed per site and period"] --> B{"Are valid contractual instruments held for this consumption?"}
    B -->|Yes| C["Apply instrument emission rate: EAC, PPA, or green tariff"]
    B -->|No| D{"Is a supplier-specific emission rate available?"}
    C --> E{"Is all consumption covered?"}
    E -->|Yes| K["Aggregate market-based emissions"]
    E -->|No| D
    D -->|Yes| F["Apply supplier-specific emission rate"]
    D -->|No| G{"Is a residual mix published for the market?"}
    F --> K
    G -->|Yes| H["Apply residual mix"]
    G -->|No| I["Apply grid-average factor and disclose the limitation"]
    H --> K
    I --> K
    K --> L["Report alongside the location-based total"]
```

### Steam, Heat, and Cooling

The dual reporting requirement applies primarily to electricity. For steam, heat, and cooling, the Guidance asks for a method comparable to the market-based approach where supplier-specific data exist.

**District heating or steam from a supplier:**

$$E = A_{heat} \times EF_{heat}$$

Here $EF_{heat}$ is the supplier-specific or network-average factor, preferably per unit of heat delivered (including network losses where the supplier reports them).

**Estimating from fuel inputs** when the supplier gives fuel data but not an emission rate:

$$EF_{heat} = \frac{EF_{fuel}}{\eta_{boiler}}$$

Here $EF_{fuel}$ is emissions per unit of fuel energy and $\eta_{boiler}$ is the boiler efficiency.

**Combined heat and power (CHP) allocation:** Allocation methods split a plant's fuel emissions between heat and electricity. In the efficiency method, the heat share of fuel input is:

$$S_{H} = \frac{H/\eta_{H}}{H/\eta_{H} + P/\eta_{P}}$$

Here $H$ is heat output, $P$ is electrical output, and $\eta_H$ and $\eta_P$ are reference efficiencies for separate heat and power production. Other methods (energy, work potential) give different results. The organization must document which method it uses.

**District cooling:**

$$EF_{cool} = \frac{EF_{input}}{COP}$$

Here $EF_{input}$ is the emission factor of the input energy (such as electricity) and $COP$ is the coefficient of performance of the cooling plant.

### Comparing the Methods

| Criterion | Location-based | Market-based |
| --- | --- | --- |
| Question answered | How carbon-intensive is the grid where we operate? | What energy did we choose to buy? |
| Emission factor | Grid average | Instrument, supplier-specific, residual mix, or grid average |
| Reflects renewable procurement | No | Yes |
| Reflects efficiency and demand reduction | Yes | Yes |
| Reflects grid decarbonization | Yes | Partly (through residual mix and supplier rates) |
| Main data risk | Factor vintage and regional granularity | Instrument validity, double counting, availability of residual mix |
| Typical disclosure | Factor source, year, grid region | Instruments, quality criteria, residual mix source, share covered |
| Suitable for | Understanding physical exposure and tracking grid-driven change | Evaluating procurement strategy and supplier engagement |
| Common critique | Does not credit clean energy purchases | May credit purchases that do not change grid emissions (additionality, timing, location) |

**Why both are needed**

- Market-based figures alone can hide a carbon-intensive physical footprint.
- Location-based figures alone do not reward organizations that procure clean energy.
- The two figures together show whether reductions come from using less energy, from buying cleaner energy, or from the grid changing.

**Reporting rules of thumb**

- Report both totals whenever the organization has operations in markets with contractual instruments or supplier-specific data.
- Where only one method is meaningful (for example, no instruments or residual mix exist in a market), report the location-based figure for both and disclose this.
- Never add the two totals together.
- Report separately from Scope 2: biogenic CO2, offsets (which are not netted against Scope 2), and any removals.

### Worked Example

**Example**

An organization reports Scope 2 for one year under operational control. It has three electricity sites and one district-heating site. All factors are illustrative.

| Site | Consumption | Grid EF (tCO2e/MWh) | Market-based coverage |
| --- | --- | --- | --- |
| A (market with RECs) | 20,000 MWh | 0.40 | 12,000 MWh covered by retired RECs (EF 0); 8,000 MWh at residual mix 0.50 |
| B (market with GOs) | 15,000 MWh | 0.35 | 6,000 MWh covered by GOs (EF 0); 4,000 MWh at supplier-specific rate 0.20; 5,000 MWh at residual mix 0.45 |
| C (no instruments or residual mix available) | 10,000 MWh | 0.60 | 10,000 MWh at grid average 0.60 |
| District heat | 3,000 MWh | 0.15 (network factor) | 3,000 MWh at supplier-specific 0.15 |

Assumptions: all instruments meet the quality criteria, are in the same market as the consuming site, and cover the reporting year. The district-heating factor is the same under both methods because no separate instruments exist.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Segment:
    mwh: float
    ef: float          # tCO2e per MWh
    kind: str          # "EAC", "supplier", "residual", "grid", "heat"


@dataclass(frozen=True)
class Site:
    name: str
    consumption_mwh: float
    grid_ef: float
    segments: tuple
    carrier: str = "electricity"

    def location_based(self) -> float:
        return self.consumption_mwh * self.grid_ef

    def market_based(self) -> float:
        covered = sum(s.mwh for s in self.segments)
        if abs(covered - self.consumption_mwh) > 1e-9:
            raise ValueError(f"{self.name}: segments must cover all consumption")
        return sum(s.mwh * s.ef for s in self.segments)


sites = [
    Site("A", 20_000, 0.40,
         (Segment(12_000, 0.00, "EAC"), Segment(8_000, 0.50, "residual"))),
    Site("B", 15_000, 0.35,
         (Segment(6_000, 0.00, "EAC"),
          Segment(4_000, 0.20, "supplier"),
          Segment(5_000, 0.45, "residual"))),
    Site("C", 10_000, 0.60,
         (Segment(10_000, 0.60, "grid"),)),
    Site("Heat", 3_000, 0.15,
         (Segment(3_000, 0.15, "heat"),), carrier="heat"),
]

print(f"{'Site':<8}{'MWh':>9}{'Location':>12}{'Market':>12}")
for s in sites:
    print(f"{s.name:<8}{s.consumption_mwh:>9,.0f}"
          f"{s.location_based():>12,.1f}{s.market_based():>12,.1f}")

total_mwh = sum(s.consumption_mwh for s in sites)
loc = sum(s.location_based() for s in sites)
mkt = sum(s.market_based() for s in sites)
print(f"{'Total':<8}{total_mwh:>9,.0f}{loc:>12,.1f}{mkt:>12,.1f}")

elec_mwh = sum(s.consumption_mwh for s in sites if s.carrier == "electricity")
eac_mwh = sum(seg.mwh for s in sites for seg in s.segments if seg.kind == "EAC")
print(f"Market vs location: {(mkt - loc) / loc:.1%}")
print(f"EAC-covered electricity: {eac_mwh / elec_mwh:.1%} of {elec_mwh:,.0f} MWh")
```

**Output**



```
Site          MWh    Location      Market
A          20,000     8,000.0     4,000.0
B          15,000     5,250.0     3,050.0
C          10,000     6,000.0     6,000.0
Heat        3,000       450.0       450.0
Total      48,000    19,700.0    13,500.0
Market vs location: -31.5%
EAC-covered electricity: 40.0% of 45,000 MWh
```

Console formatting and floating-point rounding may vary by environment.

Step-by-step verification:

- **Site A location-based:** $20{,}000 \times 0.40 = 8{,}000$ tCO2e.
- **Site A market-based:** $12{,}000 \times 0 + 8{,}000 \times 0.50 = 4{,}000$ tCO2e.
- **Site B location-based:** $15{,}000 \times 0.35 = 5{,}250$ tCO2e.
- **Site B market-based:** $6{,}000 \times 0 + 4{,}000 \times 0.20 + 5{,}000 \times 0.45 = 0 + 800 + 2{,}250 = 3{,}050$ tCO2e.
- **Site C (both methods):** $10{,}000 \times 0.60 = 6{,}000$ tCO2e.
- **District heat (both methods):** $3{,}000 \times 0.15 = 450$ tCO2e.
- **Totals:** location-based $= 8{,}000 + 5{,}250 + 6{,}000 + 450 = 19{,}700$ tCO2e. Market-based $= 4{,}000 + 3{,}050 + 6{,}000 + 450 = 13{,}500$ tCO2e.

Interpretation:

- The market-based total is about 31.5% lower than the location-based total, driven entirely by procurement at Sites A and B.
- Site C is identical under both methods because no instruments or residual mix exist there. Its 6,000 tCO2e is 44% of the market-based total and is the largest remaining reduction opportunity.
- Site A's market-based figure uses a residual mix (0.50) that is higher than its grid average (0.40). This is expected where renewable attributes have been sold off to other buyers.
- Reporting only the market-based figure would hide the fact that the organization's physical electricity use sits on grids emitting 19,700 tCO2e of attributable emissions.

### Boundaries, Allocation, and Special Cases

| Situation | Treatment (summary) |
| --- | --- |
| Leased space where the tenant pays for electricity | Included in the tenant's Scope 2 if the tenant is within the boundary under its consolidation approach and has operational responsibility. Verify with the lease terms and the control criteria |
| Leased space where electricity is bundled into rent | Often treated as Scope 3 (upstream leased assets) for the tenant, depending on the consolidation approach |
| Shared building with sub-metering | Allocate by metered consumption where available, otherwise by floor area or occupancy, and document the rule |
| On-site generation consumed on site | Scope 1 at the generator. Not counted again in Scope 2 |
| On-site solar owned by a third party (PPA) | Electricity acquired from the third party is Scope 2. Certificates must be retained by the buyer to claim zero market-based emissions |
| Net metering or export to grid | Report net purchased electricity and track certificates retained or sold. Exported electricity and sold certificates cannot also be claimed |
| Electric vehicle charging at owned sites | Scope 2 for the electricity consumed. Public charging used by company vehicles may fall under Scope 3 depending on boundary |
| Data center colocation | Scope 2 or Scope 3 depending on whether the organization controls the facility. Providers often report both methods, so request the factor basis |
| Multi-country operations | Apply the right grid factor and instrument market to each site. Do not apply certificates across market boundaries |

### Status of the Scope 2 Revision

The 2015 Scope 2 Guidance remains the operative text for GHG Protocol-based reporting, and the revision is listed as being in consultation. A public consultation draft of the revised guidance was released in October 2025, with hourly matching of contractual instruments among the most consequential proposals. A second consultation round was reported as running in 2026. One secondary source expects finalization in 2027 to 2028. [Unverified: timing and final content are subject to change.] [GHG Protocol Scope 2 Guidance — Reference +2](https://greencalculus.com/standards/ghg-protocol-scope-2-guidance/)

Proposals under discussion include:

- **Hourly matching:** contractual instruments would need to be matched to consumption by hour rather than by year.
- **Deliverability:** instruments would need to be physically deliverable to the location where the electricity is consumed, and each instrument could support only a single claim. [normative](https://normative.io/insight/what-the-ghg-protocol-scope-2-review-means-for-corporate-renewable-energy-strategy/)
- **Transition provisions:** exemption thresholds for smaller organizations and a legacy clause or delayed effective date to respect existing long-term contracts have been proposed, with details not finalized. [holtara](https://www.holtara.com/insights/ghgp-scope-2-revision-explained/)

Practical implications [Inference: based on draft proposals and subject to change]:

- Hourly or interval consumption data would become a core input rather than an optional analytic.
- Unbundled annual certificates could lose value in some markets, and PPA structures would need to specify temporal and geographic matching.
- Organizations should keep current reporting under the 2015 rules and prepare data and contracts for stricter rules.

Hourly matching is an accounting rule and is distinct from a 24/7 carbon-free energy target, which is a voluntary procurement goal.

### Alignment with Frameworks and Programs

| Framework or program | Scope 2 relevance (summary) |
| --- | --- |
| GHG Protocol Scope 2 Guidance (2015) | Dual reporting, quality criteria for market-based instruments, and disclosure requirements |
| ISO 14064-1:2018 | Reports indirect emissions from imported energy (Category 2) with documented methods, and permits location-based and other approaches under its own rules |
| IFRS S2 (ISSB) | Requires location-based Scope 2 emissions and information about contractual instruments that convey attributes |
| ESRS E1 (CSRD) | Requires gross Scope 2 emissions both location-based and market-based |
| CDP | Asks for location-based and market-based totals, factor sources, and instrument details |
| RE100 | Sets technical criteria for renewable electricity claims by member companies, such as market boundary and vintage |
| SBTi | Scope 2 targets can be set on either method, subject to the program's current criteria |

[Unverified: sustainability disclosure standards and target-setting criteria are being revised and delayed in several jurisdictions, so confirm the current text and effective dates before reporting.]

### Uncertainty and Data Quality

| Source of uncertainty | Method affected | Notes |
| --- | --- | --- |
| Grid factor accuracy and vintage | Location-based, and market-based fallback | Grid factors change annually and are published with a lag |
| Regional granularity | Location-based | National averages can mask large sub-national differences |
| Metering and billing data | Both | Estimated bills, missing months, and meter errors |
| Instrument validity | Market-based | Registry quality, vintage, double issuance, market-boundary mismatch |
| Residual mix availability | Market-based | In some markets it does not exist, so the grid average is used |
| Allocation | Both | Shared buildings, CHP, and sub-metering assumptions |

For independent sources, the root-sum-of-squares combination from GHG Protocol uncertainty guidance applies:

$$U_{total} = \frac{\sqrt{\sum_{i} (U_i \times E_i)^2}}{\left|\sum_{i} E_i\right|}$$

Here $U_i$ is the relative uncertainty of source $i$ and $E_i$ is its emissions. Shared emission factors create correlation, so this can understate uncertainty.

### Reduction Strategies

Scope 2 reductions come from three levers: using less energy, buying cleaner energy, and generating clean energy on site.

| Lever | Effect on location-based | Effect on market-based |
| --- | --- | --- |
| Energy efficiency and demand reduction | Reduces | Reduces |
| Electrification of heat and transport (replaces Scope 1 and Scope 3 emissions) | Increases Scope 2, depending on grid | Increases Scope 2, depending on supply |
| On-site generation | Reduces purchased electricity | Reduces purchased electricity |
| Grid decarbonization (outside the organization's control) | Reduces | Reduces through residual mix and supplier rates |
| Unbundled EAC purchases | No effect | Reduces |
| PPAs and green tariffs | No direct effect | Reduces |
| Moving load to cleaner grids or times | Reduces | May reduce |

Considerations:

- **Additionality:** Purchases that fund new capacity can change the generation mix. Purchases that only reassign existing attributes reduce reported emissions without necessarily changing grid emissions. Report how procurement relates to new supply when disclosing claims.
- **Electrification trade-off:** Moving Scope 1 combustion to electricity raises Scope 2, so the net result depends on supply carbon intensity.
- **Demand flexibility and storage:** Shifting load to lower-carbon hours helps most where hourly or marginal signals are used, and may become more relevant under hourly matching.
- **Targets:** Define the target on one method, state it, and keep the boundary and base year consistent with the inventory.

### Digital Maturity and Data Systems

| Data domain | Typical digital sources |
| --- | --- |
| Consumption | Utility bills, smart meters, interval data, building management systems, energy management platforms |
| Grid emission factors | Versioned factor libraries, national datasets, commercial or open real-time grid data providers |
| Contractual instruments | Registry accounts, broker statements, PPA settlement data |
| Supplier data | Supplier disclosures, green tariff documentation |
| Site and entity master data | Facility register, ownership and control records, lease terms |
| Evidence | Certificate retirement records, redemption statements, invoices |

Illustrative maturity progression [Inference: not a formal standard]:

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Annual spreadsheet, one national factor applied broadly, instruments unverified |
| 2. Documented | Written methodology, site-level factors, retirement evidence retained |
| 3. Integrated | Bills and meters feed a carbon-accounting system, with versioned factors for both methods |
| 4. Automated | Interval data, automated factor updates, instrument-to-consumption matching by period and market |
| 5. Assured and granular | Hourly matching capability, registry integration, audit-ready lineage, and machine-readable disclosure |

Practices that support reliable Scope 2 data:

- Keep a **factor library** with source, edition, data year, and basis (generation or consumption).
- Maintain a **certificate ledger** that ties each retired instrument to site, volume, vintage, market, and period.
- Reconcile billed energy with metered data, and flag estimated bills.
- Apply **validation rules** such as unit checks (kWh vs MWh), range checks, and period-over-period variance tests.
- Store both methods' calculations and inputs so either can be reproduced.
- Maintain change control for factor updates and restate comparatives for material methodology changes.

### Common Pitfalls

- Reporting only one method when dual reporting applies.
- Applying certificates across market boundaries, or retiring certificates from a different period without justification.
- Counting a certificate or PPA twice, or selling certificates while still claiming zero emissions for the same energy.
- Using a grid-average factor in the market-based method when a residual mix is available.
- Treating PPAs as automatically valid without checking that attributes were transferred and retired.
- Mixing units (kWh, MWh, GJ, MMBtu) or factor bases (generation vs. consumption, gross vs. net).
- Applying a national average where a more specific regional factor exists.
- Counting on-site generation that is consumed on site in Scope 2, or ignoring third-party-owned on-site arrays.
- Putting T&D losses in Scope 2 instead of Scope 3 Category 3.
- Using inconsistent GWP sets across years or between electricity and other scopes.
- Adding location-based and market-based figures together.
- Ignoring steam, heating, and cooling purchases.
- Setting targets on one method and reporting progress on the other.
- Failing to document the interpretation of leases and shared buildings.

### Best Practices Checklist

1. Set the organizational boundary and consolidation approach before collecting energy data.
2. Build a site register with energy meters, suppliers, tariff types, and grid regions.
3. Report both methods and state the factor source, edition, and data year for each.
4. Apply the market-based hierarchy consistently and document why each instrument qualifies under the quality criteria.
5. Retain certificate retirement evidence matched to site, period, volume, and market.
6. Use the most granular defensible grid factors, and keep marginal or hourly analyses separate from the reported inventory unless the program permits them.
7. Report T&D losses in Scope 3 Category 3, and cover steam, heat, and cooling.
8. Quantify uncertainty and record data quality for each site.
9. Track the Scope 2 revision and test whether hourly consumption data and contracts would support future rules.
10. Align targets, base year, and recalculation policy with the chosen method.
11. Maintain an audit trail from reported totals back to bills, meters, factors, and instruments.
12. Review the inventory annually and after acquisitions, divestments, contract changes, or factor edition changes.

**Key Points**

- Scope 2 covers indirect emissions from purchased electricity, steam, heating, and cooling. Dual reporting of location-based and market-based totals is the core requirement of the GHG Protocol Scope 2 Guidance.
- Location-based emissions equal consumption times a grid-average factor. Market-based emissions equal consumption times the emission factor of the instrument, supplier rate, residual mix, or grid average that backs each MWh.
- The market-based hierarchy is EACs and contracts, supplier-specific rates, residual mix, then grid average. Instruments must satisfy quality criteria such as unique claims, retirement, timing, and same-market sourcing.
- The residual mix prevents double counting by removing already-claimed attributes from the market pool.
- The two totals show different things and must never be added. Differences between them reveal the effect of procurement choices.
- The worked example shows a market-based total about 31.5% below the location-based total, with the remaining emissions concentrated at the site that had no instruments available.
- The revision of the Scope 2 Guidance under consultation proposes hourly matching, deliverability, and unique-claim requirements, but the 2015 Guidance remains operative and timing is unverified.
- Reliable Scope 2 reporting depends on governed data: interval consumption, a versioned factor library, a certificate ledger, and defined recalculation rules.

**Related Topics**

- Organizational and operational boundaries
- Scope 1 direct emissions
- Scope 3 Category 3 and T&D loss accounting
- Energy attribute certificates and registries (RECs, GOs, REGOs, I-RECs)
- Power purchase agreements: physical, virtual, and sleeved structures
- Residual mix calculation and publishers
- Hourly matching and 24/7 carbon-free energy
- Marginal vs. average emission factors
- Combined heat and power allocation methods
- Renewable energy target programs (RE100 and similar)
- Setting science-based targets for Scope 2
- Smart metering and interval data management
- Assurance of GHG inventories (ISO 14064-3, ISAE 3410)