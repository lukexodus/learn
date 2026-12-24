## Scope 1 Direct Emissions


### Overview

**Scope 1 emissions** are direct greenhouse gas (GHG) emissions from sources that the reporting organization owns or controls. They are the emissions an organization can most directly measure, manage, and reduce through its own operational decisions. The classification comes from the **GHG Protocol Corporate Accounting and Reporting Standard** (Corporate Standard). **ISO 14064-1:2018** covers the same emissions as "direct GHG emissions and removals" (Category 1).

Scope 1 sits inside a wider inventory. The **organizational boundary** is the set of operations whose emissions are consolidated, chosen by an equity share, financial control, or operational control approach. The **operational boundary** classifies the emission sources inside it as Scope 1 (direct), Scope 2 (purchased energy), or Scope 3 (other value-chain emissions). A source is Scope 1 only if it falls inside the organizational boundary and is directly owned or controlled.

Scope 1 emissions are usually grouped into four categories:

| Category | Definition | Typical sources |
| --- | --- | --- |
| Stationary combustion | Fuel burned in fixed equipment | Boilers, furnaces, kilns, turbines, engines, heaters, flares |
| Mobile combustion | Fuel burned in transport equipment the organization owns or controls | Fleet vehicles, forklifts, ships, aircraft, mobile machinery |
| Process emissions | Emissions from chemical or physical transformation of materials, not from fuel burned for energy | Cement calcination, ammonia, steel, glass, aluminum smelting, nitric acid |
| Fugitive emissions | Unintended or intentional releases from equipment, leaks, and venting | Refrigerant and air-conditioning leaks, SF6 in switchgear, methane from pipelines, coal mines, landfills, wastewater |

### Foundational Concepts

| Term | Definition |
| --- | --- |
| Activity data | A quantified measure of the emitting activity, such as fuel consumed, material processed, or refrigerant added |
| Emission factor (EF) | Emissions per unit of activity data, such as kg CO2 per MMBtu of fuel |
| Global Warming Potential (GWP) | A factor that converts a mass of a gas into CO2-equivalent (CO2e) over a time horizon, normally 100 years |
| Oxidation factor | The fraction of fuel carbon actually oxidized to CO2 during combustion |
| Higher heating value (HHV) / gross calorific value | Heat released including the latent heat of water vapor |
| Lower heating value (LHV) / net calorific value | Heat released excluding the latent heat of water vapor |
| Biogenic CO2 | CO2 from combustion or decomposition of biomass, reported separately from the scope totals |
| CEMS | Continuous Emissions Monitoring System, used to measure stack emissions directly |
| Mass balance | A method that calculates emissions from the difference between inputs and outputs of a substance |

**What is not Scope 1**

- Emissions from purchased electricity, steam, heating, or cooling (Scope 2).
- Employee commuting in privately owned vehicles, business travel in vehicles the organization does not own or control, and contractor operations (Scope 3).
- Leased assets, whose treatment depends on the lease type and the consolidation approach.
- Biogenic CO2, which is reported outside the scopes. CH4 and N2O from biomass combustion remain in Scope 1.
- Offsets, which are never netted against Scope 1 totals.

Electricity generated on site belongs in Scope 1 because the generating equipment is owned or controlled. The organization's own consumption of that electricity is not counted again in Scope 2. Electricity bought from the grid is Scope 2.

### Gases and Conversion to CO2e

Scope 1 inventories cover the seven Kyoto gases: CO2, CH4, N2O, HFCs, PFCs, SF6, and NF3. The total is converted to a single unit using 100-year GWPs:

$$E_{CO_2e} = \sum_{g} m_g \times GWP_g$$

Here $m_g$ is the mass of gas $g$ emitted and $GWP_g$ is its 100-year GWP.

The generic form for a source $s$ is:

$$E_{CO_2e} = \sum_{s}\sum_{g} A_s \times EF_{s,g} \times GWP_g$$

Here $A_s$ is the activity data and $EF_{s,g}$ is the emission factor for gas $g$.

GWP values depend on the IPCC Assessment Report. The reporting organization must disclose which set it applies. The values below are widely published, but verify them against the IPCC source or your reporting framework.

| Gas | AR5 GWP-100 | AR6 GWP-100 |
| --- | --- | --- |
| CO2 | 1 | 1 |
| CH4 (fossil) | 30 | 29.8 |
| CH4 (non-fossil) | 28 | 27.0 |
| N2O | 265 | 273 |
| HFC-32 | 677 | 771 |
| HFC-125 | 3,170 | 3,740 |
| HFC-134a | 1,300 | 1,530 |
| CF4 (PFC-14) | 6,630 | 7,380 |
| SF6 | 23,500 | 25,200 |
| NF3 | 16,100 | 17,400 |

AR5 has two CH4 values depending on whether climate-carbon feedbacks are included, and some programs use 28 as the AR5 default. Blends are weighted by composition. For example, R-410A is roughly 50% HFC-32 and 50% HFC-125 by mass, which gives about 1,924 under AR5 (arithmetic from the table above).

Some regulatory programs prescribe the GWP set, so confirm the requirement of the program you report to. IFRS S2 refers to the most recent IPCC assessment available at the reporting date. [Unverified: amendments and jurisdictional relief on GWP use have been proposed or issued, so confirm current text.]

### Illustration of Scope 1 Sources

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" font-family="Arial, Helvetica, sans-serif">
<title>Scope 1 Direct Emission Categories and Calculation Flow (svg_diagram)</title>
<rect x="0" y="0" width="900" height="440" fill="#ffffff" stroke="#cbd5e1" />
<text x="450" y="30" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Scope 1 Direct Emission Categories (svg_diagram)</text>
<rect x="20" y="55" width="200" height="230" rx="10" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="120" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Stationary combustion</text>
<g font-size="12" fill="#0f172a" text-anchor="middle">
<text x="120" y="110">Boilers and furnaces</text>
<text x="120" y="130">Gas turbines and kilns</text>
<text x="120" y="150">On-site generators</text>
<text x="120" y="170">Flares and heaters</text>
<text x="120" y="205" font-weight="bold">Main gases</text>
<text x="120" y="225">CO2, CH4, N2O</text>
<text x="120" y="255" font-weight="bold">Data: fuel used</text>
</g>
<rect x="235" y="55" width="200" height="230" rx="10" fill="#ffedd5" stroke="#c2410c" stroke-width="2" />
<text x="335" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Mobile combustion</text>
<g font-size="12" fill="#0f172a" text-anchor="middle">
<text x="335" y="110">Owned or controlled fleet</text>
<text x="335" y="130">Forklifts and machinery</text>
<text x="335" y="150">Vessels and aircraft</text>
<text x="335" y="170">Rail equipment</text>
<text x="335" y="205" font-weight="bold">Main gases</text>
<text x="335" y="225">CO2, CH4, N2O</text>
<text x="335" y="255" font-weight="bold">Data: fuel or distance</text>
</g>
<rect x="450" y="55" width="200" height="230" rx="10" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="550" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Process emissions</text>
<g font-size="12" fill="#0f172a" text-anchor="middle">
<text x="550" y="110">Cement calcination</text>
<text x="550" y="130">Ammonia and hydrogen</text>
<text x="550" y="150">Iron, steel, aluminum</text>
<text x="550" y="170">Nitric and adipic acid</text>
<text x="550" y="205" font-weight="bold">Main gases</text>
<text x="550" y="225">CO2, N2O, PFCs</text>
<text x="550" y="255" font-weight="bold">Data: material throughput</text>
</g>
<rect x="665" y="55" width="215" height="230" rx="10" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="772" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Fugitive emissions</text>
<g font-size="12" fill="#0f172a" text-anchor="middle">
<text x="772" y="110">Refrigerant leaks</text>
<text x="772" y="130">SF6 switchgear</text>
<text x="772" y="150">Pipeline and well venting</text>
<text x="772" y="170">Landfill and wastewater</text>
<text x="772" y="205" font-weight="bold">Main gases</text>
<text x="772" y="225">HFCs, SF6, CH4</text>
<text x="772" y="255" font-weight="bold">Data: mass balance or leaks</text>
</g>
<line x1="120" y1="285" x2="120" y2="325" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<line x1="335" y1="285" x2="335" y2="325" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<line x1="550" y1="285" x2="550" y2="325" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<line x1="772" y1="285" x2="772" y2="325" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<rect x="20" y="327" width="860" height="75" rx="10" fill="#f0fdf4" stroke="#15803d" stroke-width="2" />
<text x="450" y="355" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Scope 1 total (tCO2e) = sum over sources and gases of activity x emission factor x GWP</text>
<text x="450" y="380" text-anchor="middle" font-size="12" fill="#0f172a">Reported by gas, category, facility; biogenic CO2 reported separately; offsets not netted</text>
</svg>

### Scope Identification Workflow

```mermaid
flowchart TD
    A["Identify emission source"] --> B{"Is the source inside the organizational boundary?"}
    B -->|No| C["Exclude from Scopes 1 and 2 and assess under Scope 3"]
    B -->|Yes| D{"Is the source owned or controlled by the organization?"}
    D -->|No| E["Assess as Scope 2 or Scope 3"]
    D -->|Yes| F{"What causes the emission?"}
    F -->|"Fuel burned in fixed equipment"| G["Stationary combustion"]
    F -->|"Fuel burned in vehicles or mobile machines"| H["Mobile combustion"]
    F -->|"Chemical or physical transformation"| I["Process emissions"]
    F -->|"Leaks venting or equipment losses"| J["Fugitive emissions"]
    G --> K{"Is direct measurement available?"}
    H --> K
    I --> K
    J --> K
    K -->|Yes| L["Use CEMS or measured concentration and flow"]
    K -->|No| M{"Can a mass balance be closed?"}
    M -->|Yes| N["Use mass balance or stoichiometry"]
    M -->|No| O["Use activity data x emission factor"]
    L --> P["Convert gases to CO2e with GWPs"]
    N --> P
    O --> P
    P --> Q["Consolidate and report by gas and category"]
```

### Stationary Combustion

Stationary combustion is usually the largest Scope 1 category for industrial and commercial organizations. Fuel carbon is oxidized to CO2, with small amounts of CH4 and N2O depending on combustion technology and conditions.

#### Calculation Method

For fuel-based CO2 estimation:

$$E_{CO_2} = Q \times HV \times EF_{CO_2} \times OF$$

Here $Q$ is fuel quantity, $HV$ is the heating value of the fuel, $EF_{CO_2}$ is the CO2 factor per unit of energy, and $OF$ is the oxidation factor. Some factor sets already include oxidation. Check whether yours does before applying $OF$ again.

For CH4 and N2O:

$$E_{CH_4} = Q \times HV \times EF_{CH_4}, \qquad E_{N_2O} = Q \times HV \times EF_{N_2O}$$

Then convert to CO2e:

$$E_{CO_2e} = E_{CO_2} + 28 \times E_{CH_4} + 265 \times E_{N_2O}$$

The GWP values 28 and 265 are the AR5 values used in the worked example, so replace them if the organization uses a different set.

#### Illustrative Emission Factors

The values below follow the style of the U.S. EPA Emission Factors Hub (HHV basis, per MMBtu of heat input). They are illustrative. Factors change between editions, differ by country, and depend on whether they use gross or net heating values. Use the factor set required by your reporting program and record its version.

| Fuel | CO2 (kg/MMBtu) | CH4 (g/MMBtu) | N2O (g/MMBtu) |
| --- | --- | --- | --- |
| Natural gas | 53.06 | 1.0 | 0.10 |
| Distillate fuel oil No. 2 | 73.96 | 3.0 | 0.60 |
| Residual fuel oil No. 6 | 75.10 | 3.0 | 0.60 |
| Propane (LPG) | 62.87 | 3.0 | 0.60 |
| Bituminous coal | 93.28 | 11 | 1.6 |

#### Heating Value Basis

Factors derived from IPCC guidelines are generally expressed per unit of net calorific value (LHV), while many national factor sets are expressed on a gross (HHV) basis. Applying an LHV-based factor to an HHV-based fuel quantity, or the reverse, causes a systematic error of several percent. For natural gas the HHV/LHV ratio is roughly 1.11, and for liquid fuels roughly 1.06 to 1.07. [Inference: exact ratios vary with fuel composition.]

#### Specific Cases

- **Combined heat and power (CHP):** The emissions from burning fuel in the CHP unit are Scope 1. If heat or electricity is sold to a third party, the buyer reports it as Scope 2. The organization may allocate emissions between outputs for reporting, and must document the allocation method.
- **Biomass and biofuels:** Report the CO2 from combustion separately as biogenic CO2. Report CH4 and N2O from biomass combustion in Scope 1.
- **Flaring:** Include CO2 from combustion, residual CH4 from incomplete combustion, and N2O.
- **Backup generators:** Include them, even if they run rarely.

### Mobile Combustion

Mobile combustion covers fuel burned in vehicles and equipment that the organization owns or controls under its consolidation approach.

#### Calculation Methods

**Fuel-based method (preferred where fuel data exist):**

$$E_{CO_2} = Q_{fuel} \times EF_{CO_2,fuel}$$

CO2 depends almost entirely on the carbon content of the fuel, so fuel data give the most accurate result.

**Distance-based method (when only mileage is known):**

$$E_{CO_2e} = D \times EF_{CO_2e,\,per\ distance}$$

Here $D$ is distance traveled. This method is less accurate because fuel economy varies with vehicle, load, and driving conditions.

CH4 and N2O from on-road vehicles depend on vehicle type, model year, and emission control technology, so they are usually estimated from distance or from fuel with technology-specific factors. They are a small share of total mobile emissions but should not be ignored when factors are available.

Illustrative CO2 factors (EPA style): motor gasoline about 8.78 kg CO2 per US gallon, and diesel about 10.21 kg CO2 per US gallon. Verify against the current edition of your factor source.

#### Specific Cases

- **Leased vehicles:** Treatment depends on the lease type and the consolidation approach. Under operational control, a lessee with operating authority commonly reports leased vehicles in Scope 1, while under other approaches they may fall into Scope 3 (upstream leased assets). Document the interpretation.
- **Aviation, marine, and rail:** Use sector-specific factors, and note that aviation sometimes requires separate treatment of non-CO2 climate effects. Non-CO2 effects are generally outside the GHG Protocol inventory.
- **Biofuel blends:** Split blended fuels into fossil and biogenic portions, reporting fossil CO2 in Scope 1 and biogenic CO2 separately.
- **Electric vehicles:** Charging electricity is Scope 2, not Scope 1.

### Process Emissions

Process emissions arise when materials are chemically or physically transformed, regardless of the fuel burned to supply heat. Sector examples:

| Sector | Representative process emissions |
| --- | --- |
| Cement and lime | CO2 from calcination of carbonates (CaCO3 → CaO + CO2) |
| Iron and steel | CO2 from reduction of iron ore with carbon, and from carbon in electrodes and fluxes |
| Ammonia and hydrogen | CO2 from steam methane reforming |
| Nitric and adipic acid | N2O as a by-product |
| Aluminum | CO2 from anode consumption and PFCs (CF4, C2F6) from anode effects |
| Semiconductors | PFCs, HFCs, SF6, and NF3 from etching and chamber cleaning |
| Glass and ceramics | CO2 from carbonate raw materials |

#### Calculation Methods

**Stoichiometric method (for carbonate decomposition):**

$$E_{CO_2} = m_{carbonate} \times purity \times \frac{M_{CO_2}}{M_{carbonate}} \times f_{calcined}$$

For pure CaCO3, the ratio $M_{CO_2}/M_{CaCO_3}$ is about $44.01/100.09 \approx 0.44$. Here $f_{calcined}$ is the fraction of carbonate calcined.

**Carbon mass balance:**

$$E_{CO_2} = \left(\sum m_{in}\,C_{in} - \sum m_{out}\,C_{out}\right) \times \frac{44.01}{12.011}$$

Here $m$ is mass and $C$ is the carbon mass fraction of each input and output stream. The ratio 44.01/12.011 ≈ 3.664 converts carbon mass to CO2 mass.

**Direct measurement:** Use CEMS or periodic stack testing where required or where accuracy demands it.

**Emission factor method:** Use sector-specific factors per unit of product when stream data are unavailable. Treat this as the lowest-accuracy option.

Process emissions should be reported separately from combustion emissions even when both occur in the same equipment, such as a cement kiln where the fuel burned for heat gives combustion emissions and the limestone gives process emissions.

### Fugitive Emissions

Fugitive emissions are releases that are unintended or not captured by a stack, including leaks, venting, and equipment losses.

#### Refrigerants and Fluorinated Gases

For refrigeration, air-conditioning, fire suppression, and electrical equipment, the main methods are:

**Mass balance (inventory) method:**

$$E_{refrigerant} = (I_{begin} + P + T_{in} - I_{end} - T_{out}) + (C_{begin} - C_{end})$$

Here $I$ is the inventory in storage, $P$ is purchases, $T_{in}$ and $T_{out}$ are transfers into and out of the organization, and $C$ is the total nameplate capacity of equipment. The result is a mass of gas that must then be multiplied by the GWP of each gas or blend component.

**Screening or simplified method:** Apply an equipment-specific annual leak rate to the refrigerant charge. The IPCC and GHG Protocol publish default ranges by equipment type, such as commercial refrigeration, chillers, and residential air conditioning. [Unverified: default leak rates differ by source and edition, and actual rates depend on equipment age and maintenance.]

**Recharge-based method:** Treat the refrigerant added at servicing as a proxy for the amount leaked, assuming equipment was fully charged previously.

SF6 in gas-insulated switchgear is handled the same way, using a mass balance of the gas stored, added, and recovered.

#### Methane and Other Fugitive Sources

| Source | Typical estimation approach |
| --- | --- |
| Oil and gas systems | Component counts with emission factors, direct measurement, optical gas imaging, or satellite and aerial surveys |
| Coal mining | Ventilation air methane and degasification measurement, or factors by coal rank and mining method |
| Landfills | First-order decay models or gas collection measurements with a capture efficiency adjustment |
| Wastewater treatment | Degradable organic load multiplied by a methane conversion factor for the treatment system |
| Agriculture | Enteric fermentation, manure management, and soil N2O estimated from herd, feed, and soil data, using IPCC tiers |

Methane's high GWP makes small leaks significant in CO2e terms. Direct measurement programs, including leak detection and repair (LDAR), often reveal emissions that factor-based estimates miss.

### Estimation Approach Hierarchy

Methods generally trade effort for accuracy. The IPCC describes this as a tier system:

| Tier | Description | Typical accuracy |
| --- | --- | --- |
| Tier 1 | Default activity data and default emission factors | Lowest |
| Tier 2 | Country or fuel-specific factors | Moderate |
| Tier 3 | Facility-specific measurement, plant-level data, or continuous monitoring | Highest |

Preference order for individual sources is usually direct measurement or well-closed mass balance, then facility-specific data with site-specific factors, then default factors with activity data. Choose the method on materiality: apply the most accurate methods to the largest sources and accept simpler methods for small ones, documenting the reasoning.

### Worked Example

**Example**

A manufacturing company reports Scope 1 for one year under operational control. All facilities are inside the organizational boundary. The data and assumptions are:

| Source | Activity data | Factor or method |
| --- | --- | --- |
| Natural gas boilers | 200,000 MMBtu | 53.06 kg CO2/MMBtu, 1.0 g CH4/MMBtu, 0.10 g N2O/MMBtu |
| Diesel delivery fleet | 100,000 US gallons | 10.21 kg CO2/gallon (CH4 and N2O omitted for simplicity) |
| Limestone calcination | 5,000 t limestone, 98% CaCO3, fully calcined | 0.44 t CO2 per t CaCO3 |
| Refrigerant R-410A | Opening inventory 300 kg, purchases 180 kg, closing inventory 360 kg, no transfers, no capacity change | Mass balance, GWP 1,924 (AR5, 50/50 HFC-32 and HFC-125) |

GWPs used for gases: CH4 = 28 and N2O = 265 (AR5). Factors are illustrative.

Implementation:

```python
GWP_AR5 = {"CO2": 1, "CH4": 28, "N2O": 265}


def stationary(fuel_mmbtu, ef_co2_kg, ef_ch4_g, ef_n2o_g):
    """Return tCO2e from fuel combustion."""
    co2_t = fuel_mmbtu * ef_co2_kg / 1_000
    ch4_t = fuel_mmbtu * ef_ch4_g / 1_000_000
    n2o_t = fuel_mmbtu * ef_n2o_g / 1_000_000
    return (co2_t * GWP_AR5["CO2"]
            + ch4_t * GWP_AR5["CH4"]
            + n2o_t * GWP_AR5["N2O"])


def mobile(fuel_gal, ef_co2_kg_per_gal):
    """Return tCO2 from fuel-based mobile combustion (CO2 only)."""
    return fuel_gal * ef_co2_kg_per_gal / 1_000


def process_calcination(limestone_t, purity, co2_per_t_caco3, f_calcined=1.0):
    """Return tCO2 from carbonate decomposition."""
    return limestone_t * purity * co2_per_t_caco3 * f_calcined


def refrigerant_mass_balance(inv_begin, purchases, inv_end,
                             transfers_in=0, transfers_out=0,
                             cap_begin=0, cap_end=0):
    """Return kg of refrigerant emitted."""
    return (inv_begin + purchases + transfers_in - inv_end - transfers_out
            + (cap_begin - cap_end))


results = {
    "Stationary combustion": stationary(200_000, 53.06, 1.0, 0.10),
    "Mobile combustion": mobile(100_000, 10.21),
    "Process emissions": process_calcination(5_000, 0.98, 0.44),
    "Fugitive emissions": refrigerant_mass_balance(300, 180, 360) * 1_924 / 1_000,
}

total = sum(results.values())

print(f"{'Category':<24}{'tCO2e':>10}{'Share':>8}")
for name, value in results.items():
    print(f"{name:<24}{value:>10,.1f}{value / total:>8.1%}")
print(f"{'Total':<24}{total:>10,.1f}{1:>8.1%}")
```

**Output**



```
Category                     tCO2e   Share
Stationary combustion     10,622.9   75.7%
Mobile combustion          1,021.0    7.3%
Process emissions          2,156.0   15.4%
Fugitive emissions           230.9    1.6%
Total                     14,030.8  100.0%
```

Console formatting and floating-point rounding may vary by environment.

Step-by-step verification of the main figures:

- **Stationary CO2:** $200{,}000 \times 53.06 / 1000 = 10{,}612$ t.
- **Stationary CH4:** $200{,}000 \times 1.0 / 10^6 = 0.2$ t, which is $0.2 \times 28 = 5.6$ tCO2e.
- **Stationary N2O:** $200{,}000 \times 0.10 / 10^6 = 0.02$ t, which is $0.02 \times 265 = 5.3$ tCO2e.
- **Mobile:** $100{,}000 \times 10.21 / 1000 = 1{,}021$ tCO2.
- **Process:** $5{,}000 \times 0.98 \times 0.44 = 2{,}156$ tCO2.
- **Fugitive:** $300 + 180 - 360 = 120$ kg of R-410A, which is $120 \times 1{,}924 / 1000 \approx 230.9$ tCO2e.

Interpretation:

- Stationary combustion dominates (about three quarters of the total), so improvements in boiler efficiency or fuel switching have the largest effect.
- Methane and nitrous oxide from gas combustion contribute only about 11 tCO2e of the 10,623 total, which shows that CO2 drives combustion emissions while CH4 and N2O are minor.
- The refrigerant leak is small in mass (120 kg) but contributes about 231 tCO2e because of the high GWP of the blend.
- The result would change under different GWP sets and factor editions, so the inventory must record both.

### Uncertainty and Data Quality

Each Scope 1 estimate carries uncertainty from the activity data, the emission factor, and the GWP. For independent sources, uncertainty can be combined using the root-sum-of-squares approach (the simple error-propagation method used in GHG Protocol guidance):

$$U_{total} = \frac{\sqrt{\sum_{i} (U_i \times E_i)^2}}{\left|\sum_{i} E_i\right|}$$

Here $U_i$ is the relative uncertainty (as a fraction) of source $i$ and $E_i$ is its emissions. This formula assumes independent sources and can understate uncertainty if errors are correlated, such as a shared emission factor.

Typical data quality indicators to record for each source:

| Indicator | Question |
| --- | --- |
| Measurement basis | Metered, invoiced, estimated, or modeled? |
| Temporal coverage | Does it cover the full reporting period? |
| Geographic and technological fit | Does the factor match the fuel, region, and technology? |
| Completeness | Are all facilities and fuel types included? |
| Reliability | Is the data traceable to invoices, meters, or calibrated instruments? |

### Reporting Requirements

Core disclosures for Scope 1 under the GHG Protocol Corporate Standard and similar frameworks include:

- Total Scope 1 emissions in tCO2e, and separately by gas where available.
- Breakdown by category, facility, business unit, or country as appropriate.
- Consolidation approach and organizational boundary.
- Base year, the rationale, and the recalculation policy.
- Methodologies, emission factor sources, GWP set, and heating value basis.
- Biogenic CO2 reported separately.
- Exclusions with justification, and any known data limitations.
- Intensity metrics such as tCO2e per unit of revenue, product, or floor area, if relevant.

| Framework or program | Scope 1 relevance (summary) |
| --- | --- |
| GHG Protocol Corporate Standard | Scope 1 is mandatory for conformance |
| ISO 14064-1:2018 | Direct emissions and removals reported as Category 1, with documented methods and uncertainty |
| IFRS S2 (ISSB) | Requires disclosure of gross Scope 1 emissions, split between the consolidated accounting group and other investees |
| ESRS E1 (CSRD) | Requires gross Scope 1 emissions, with breakdown such as emissions from regulated emission trading schemes |
| CDP | Asks for Scope 1 by gas, country, business division, facility, or activity |
| EPA GHGRP (U.S., 40 CFR Part 98) | Facility-level mandatory reporting above thresholds, with prescribed methods by source category |
| EU ETS Monitoring and Reporting Regulation | Installation-level monitoring with tiered methodologies and verification |

[Unverified: sustainability disclosure standards and regulatory requirements are being amended and delayed in several jurisdictions, so confirm the text and applicable dates before reporting.]

Regulatory facility-level methods can differ from voluntary corporate inventory methods. When both apply, reconcile them and explain differences, for example thresholds, source categories, or GWP sets.

### Decarbonizing Scope 1

Scope 1 reduction levers target the source of each category.

| Category | Abatement levers |
| --- | --- |
| Stationary combustion | Energy efficiency, heat recovery, electrification of heat (heat pumps, electric boilers), fuel switching (biomethane, hydrogen, biomass), carbon capture and storage |
| Mobile combustion | Fleet electrification, route optimization, telematics-driven efficiency, low-carbon fuels, modal shift |
| Process emissions | Process redesign, alternative materials (for example clinker substitution in cement), hydrogen-based reduction in steelmaking, N2O abatement catalysts, carbon capture |
| Fugitive emissions | Leak detection and repair, low-GWP refrigerants, leak-tight equipment, SF6 alternatives, methane capture and flaring or utilization, refrigerant recovery and reclamation |

Several practical points apply:

- **Electrification shifts emissions from Scope 1 to Scope 2.** Net benefit depends on the carbon intensity of the electricity supply, so pair electrification with clean power procurement.
- **Refrigerant transitions** are driven partly by the Kigali Amendment to the Montreal Protocol, which phases down HFC production and consumption, and by national regulations. [Unverified: phase-down schedules and equipment rules differ by country.]
- **Carbon capture** reduces reported emissions only if captured and stored CO2 is measured, verified, and accounted for under the applicable rules. Do not net removals against the gross total.
- Targets should reference the same organizational boundary and base year as the inventory.

### Digital Maturity and Data Systems

Scope 1 accuracy depends on how well fuel, process, and equipment data are captured and governed.

| Scope 1 data domain | Typical digital sources |
| --- | --- |
| Fuel consumption | Utility and fuel invoices, ERP purchasing records, fuel-card data, tank telemetry, flow meters |
| Fleet activity | Telematics, fuel-card platforms, fleet management systems |
| Process data | Historians, SCADA, laboratory information systems, production planning systems |
| Refrigerants and F-gases | Maintenance management systems, service logs, gas cylinder tracking |
| Direct measurement | CEMS, optical gas imaging, continuous methane monitors, satellite and aerial methane detection |

Illustrative maturity progression [Inference: not a formal standard]:

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Annual spreadsheet collection, defaults only, limited documentation |
| 2. Documented | Written methodology, central factor library, facility-level data requests |
| 3. Integrated | Fuel, fleet, and maintenance data feed the carbon-accounting system through integrations |
| 4. Automated | Sensor and meter data flow automatically, with validation rules, anomaly detection, and version-controlled emission factors |
| 5. Assured and continuous | Near-real-time dashboards, audit-ready data lineage, assurance-ready controls, and machine-readable disclosure |

Practices that support reliable Scope 1 data:

- Maintain an **emission factor library** with source, edition, and effective dates, and record which version each calculation used.
- Keep **data lineage** from reported totals back to invoices, meter readings, or stream analyses.
- Apply **validation rules**, such as unit checks, range checks, and period-over-period variance tests.
- Maintain an **equipment and refrigerant register** with charge sizes and service history.
- Calibrate meters and document calibration.
- Apply **change control** to methodology updates, and restate affected years when a material correction is made.

### Common Pitfalls

- Mixing HHV-based and LHV-based factors or fuel quantities.
- Applying an oxidation factor twice, or ignoring it when the factor set does not include it.
- Mixing units, such as US gallons with liters, or short tons with metric tonnes.
- Counting purchased electricity or steam in Scope 1.
- Double counting CHP fuel emissions or on-site generation.
- Including biogenic CO2 in the Scope 1 total, or omitting CH4 and N2O from biomass combustion.
- Leaving out refrigerants, SF6, and other fluorinated gases because they are small in mass despite large CO2e impact.
- Omitting backup generators, flaring, venting, or small facilities without a documented materiality assessment.
- Using the wrong GWP set or mixing sets across categories and years.
- Treating process emissions as combustion emissions, or reporting only the fuel portion in process-intensive sectors.
- Changing methods or factor editions between years without restating comparatives.
- Netting offsets, removals, or purchased certificates against Scope 1.

### Best Practices Checklist

1. Fix the organizational boundary and consolidation approach before collecting data.
2. Build a complete source register covering stationary, mobile, process, and fugitive sources for every facility.
3. Define the estimation method for each source, using the highest practical tier for material sources.
4. Document emission factor sources, versions, heating value basis, and GWP set.
5. Collect activity data from primary records, and reconcile fuel purchases against inventory and consumption where possible.
6. Separate biogenic CO2 from fossil emissions, and report CH4 and N2O from biomass in Scope 1.
7. Include all seven Kyoto gases, or document which are excluded and why.
8. Perform QA/QC checks, quantify uncertainty, and record data quality ratings.
9. Maintain a base year and a recalculation policy, and restate when structural changes or material errors occur.
10. Align reduction targets and reporting boundaries with the inventory boundary.
11. Preserve an audit trail for every calculation and assumption.
12. Review the Scope 1 inventory annually and after every acquisition, divestment, or major process change.

**Key Points**

- Scope 1 covers direct emissions from owned or controlled sources, and it splits into stationary combustion, mobile combustion, process emissions, and fugitive emissions.
- The core calculation is activity data times an emission factor times a GWP, summed over sources and gases. Higher-tier methods use direct measurement, mass balance, or stoichiometry.
- Emission factor basis (HHV or LHV), oxidation factor, units, and GWP set can each shift results by several percent or more, so they must be documented and kept consistent.
- Process emissions and fugitive emissions are easy to miss. Refrigerants and other fluorinated gases have large CO2e impact even in small masses.
- Biogenic CO2 is reported separately, and offsets and removals are never netted against Scope 1 totals.
- Electrification moves emissions from Scope 1 to Scope 2, so reduction plans must consider both scopes.
- Reliable Scope 1 reporting depends on governed data: metered activity data, a versioned emission factor library, traceable lineage, and defined recalculation rules.
- Reporting frameworks and regulatory programs differ in boundaries, methods, and GWP requirements, and many are under revision, so confirm current requirements before reporting.

**Related Topics**

- Organizational and operational boundaries
- Scope 2 market-based and location-based accounting
- Scope 3 category screening and materiality assessment
- Emission factor databases and selection (EPA, IPCC, DEFRA, national inventories)
- GWP sets and metric choices (AR5 vs. AR6, GWP* debate)
- Refrigerant management and Kigali Amendment compliance
- Methane measurement, LDAR, and satellite monitoring
- Industrial process decarbonization (cement, steel, ammonia, chemicals)
- Carbon capture, utilization, and storage accounting
- Uncertainty analysis and inventory QA/QC
- Base year selection and recalculation policy
- Regulatory monitoring and reporting (EPA GHGRP, EU ETS MRR)
- Assurance of GHG inventories (ISO 14064-3, ISAE 3410)