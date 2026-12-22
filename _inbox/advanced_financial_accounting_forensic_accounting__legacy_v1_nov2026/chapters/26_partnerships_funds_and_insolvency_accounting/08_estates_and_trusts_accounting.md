## Estates and Trusts Accounting


### Overview and Scope

Estate and trust accounting is the set of record-keeping, measurement, reporting, and tax-compliance practices used by **fiduciaries** (personal representatives, executors, administrators, and trustees) who hold and manage property for others. It differs from entity accounting under US GAAP in one way: the central question is not "what did the entity earn?" but "what does each beneficiary class own, and did the fiduciary handle the property properly?"

Three measurement systems run in parallel for the same assets:

1. **Fiduciary accounting** (trust and probate law): tracks **principal** (corpus) and **income** separately, so that income beneficiaries and remainder beneficiaries are treated fairly, and reports to beneficiaries or the court.
2. **Transfer tax accounting** (IRC Chapters 11 and 12): values the decedent's property at death for the federal estate tax and establishes the income tax basis of inherited property.
3. **Fiduciary income tax accounting** (IRC Subchapter J): taxes estates and non-grantor trusts as separate taxpayers, with a deduction for amounts distributed to beneficiaries, who are then taxed on them.

Forensic accountants are retained in this area for will and trust contests, breach of fiduciary duty claims, objections to accountings, missing-asset investigations, valuation disputes, tax controversies, and elder financial exploitation cases.

This reference covers:

- Fiduciary accounting mechanics and principal and income allocation
- Estate administration, inventory, charge-and-discharge account formats, and fully worked journal entries
- Federal estate tax computation, valuation, basis, and portability
- Subchapter J: distributable net income (DNI), tier rules, compressed brackets, and key elections
- Special trusts (marital, charitable remainder, liquidating) and their accounting
- A Python reperformance model, comparison with related frameworks, and forensic procedures

### Core Terminology

| Term | Definition |
| --- | --- |
| Decedent | The deceased person whose property is administered |
| Personal representative (PR) | Executor (named in a will) or administrator (court-appointed); holds legal title to probate assets as fiduciary |
| Trustee | Fiduciary holding legal title to trust property for beneficiaries under a trust instrument |
| Grantor (settlor, trustor) | Person who creates and funds a trust |
| Probate estate | Assets passing under the will or intestacy through court supervision |
| Nonprobate assets | Assets passing outside the will: joint tenancy with survivorship, beneficiary designations (IRAs, life insurance, POD/TOD accounts), and revocable trust assets |
| Gross estate | Everything includible for federal estate tax (IRC §§2031 to 2046), including many nonprobate assets |
| Principal (corpus) | Property held for the remainder beneficiaries: original assets, sale proceeds, and capital receipts |
| Income | Return on principal that the income beneficiary is generally entitled to receive |
| Fiduciary accounting income (FAI) | Income determined under the governing instrument and applicable state law (IRC §643(b)) |
| Distributable net income (DNI) | Tax-law ceiling on the distribution deduction and on the amount taxable to beneficiaries (IRC §643(a)) |
| Distribution deduction | Deduction for income distributed or required to be distributed, taken by the estate or trust (IRC §§651, 661) |
| Specific bequest | Gift of identified property or a specific sum, payable in kind or in cash |
| Residuary estate | What remains after debts, expenses, taxes, and specific and general gifts |
| Income in respect of a decedent (IRD) | Income earned by the decedent but not yet taxed at death, such as IRA balances, which receives no basis step-up (IRC §691) |
| Basic exclusion amount (BEA) | Amount of lifetime and death-time transfers shielded from federal transfer tax |
| Deceased spousal unused exclusion (DSUE) | Unused BEA of a deceased spouse that a surviving spouse can elect to use ("portability") |
| Surcharge | Court-ordered personal liability of a fiduciary to restore losses caused by breach of duty |
| Grantor trust | A trust whose income is taxed to the grantor under IRC §§671 to 679 |
| Qualified revocable trust (QRT) | A revocable trust that may elect to be treated as part of the decedent's estate under IRC §645 |

### Authoritative Guidance Map

**Property, probate, and trust law (state law governs, with uniform acts as the common source)**

- **Uniform Probate Code (UPC), Article III:** Inventory (§3-706), claims against the estate (§§3-801, 3-803), personal representative powers and compensation (§§3-715, 3-719), distribution, and closing.
- **Uniform Trust Code (UTC):** Fiduciary duties of loyalty, impartiality, prudence, and recordkeeping (§§802 to 810), and the **duty to inform and report** (§813). Limitation periods on beneficiary claims after a report are addressed in §1005.
- **Uniform Prudent Investor Act (UPIA, 1994):** Portfolio-level prudence and diversification standards.
- **Uniform Principal and Income Act (1997) (also abbreviated UPIA) and the Uniform Fiduciary Income and Principal Act (UFIPA, 2018):** Default rules for allocating receipts and disbursements between principal and income and the **power to adjust** between them. States have enacted these with variations (for example, New York EPTL Article 11-A, and California Probate Code §16300 and following).
- **Revised Uniform Fiduciary Access to Digital Assets Act (RUFADAA):** Fiduciary access to digital assets and online accounts.
- Many states prescribe account formats, statutory commission schedules, and court filing rules. These vary widely.

**Federal tax**

- **IRC Subchapter J (§§641 to 692):** Taxation of estates, trusts, and beneficiaries. Key sections: §641 (imposition of tax), §642(b) (exemption), §642(g) (no double deduction), §643 (definitions, DNI, in-kind distributions), §§651 to 652 (simple trusts), §§661 to 662 (complex trusts and estates), §663 (exclusions, 65-day election, separate share rule), §664 (charitable remainder trusts), §§671 to 679 (grantor trusts), §645 (QRT election), §691 (IRD).
- **IRC Chapters 11 and 12 (§§2001 to 2210, 2501 and following):** Estate and gift tax, including valuation (§2031), alternate valuation (§2032), deductions (§§2053, 2055, 2056), the unified credit and BEA (§2010), and portability (§2010(c)(4) and (5)).
- **IRC §1014 and §1014(f), §6035:** Basis of property acquired from a decedent and basis-consistency reporting.
- **Treasury Regulations:** §1.643(a)-3 (capital gains in DNI), §1.643(b)-1 (meaning of "income"), §1.652(b)-3 (allocation of deductions), §1.67-4 (costs subject to the §67 limitation), §1.664-1 (charitable remainder trust tiers), §301.7701-4 (trust classification, including liquidating trusts).
- **Revenue Procedure 2025-32:** 2026 inflation-adjusted amounts, including the basic exclusion amount and compressed trust brackets. Rev. Proc. 2022-32 governs late portability elections.

**Financial reporting**

- Most personal estates and family trusts do not prepare GAAP financial statements. Their accounts are **fiduciary accounts** on a modified cash or court-prescribed basis.
- **ASC 958 (Not-for-Profit Entities):** Charities that are beneficiaries of split-interest agreements (charitable remainder and lead trusts) apply ASC 958-30 to measure their interest.
- **ASC 205-30 (Liquidation Basis):** Liquidating and litigation trusts commonly report on the liquidation basis once liquidation is imminent.
- **ASC 810:** Consolidation analysis when a reporting entity has a controlling interest in a trust (for example, as primary beneficiary of a variable interest entity).
- **AICPA valuation standards (SSVS No. 1) and the Statement on Standards for Tax Services:** Govern practitioners who value assets or prepare fiduciary returns.

**IFRS**

IFRS has no standard for personal estates or trusts. Where a trust is a reporting entity (for example, an employee benefit trust consolidated by a sponsor), IFRS 10 and related standards apply, and jurisdictional trust law supplies the fiduciary accounting rules.

**Verification note:** Statutory section numbers, state variations, and indexed dollar amounts should be confirmed against current sources before use in a work product.

### Three Measurement Systems Compared

| Dimension | Fiduciary accounting | Transfer tax (Form 706) | Income tax (Form 1041) |
| --- | --- | --- | --- |
| Purpose | Accountability to beneficiaries and courts | Compute federal estate tax; set basis | Tax undistributed income; pass through distributed income |
| Governing law | State trust and probate law; the instrument | IRC Chapters 11 and 12 | IRC Subchapter J |
| Basis of measurement | Date-of-death values for inventory, then cost or carrying value with realized gains and losses | Fair market value at death (or six months later if elected) | Tax basis (generally stepped up to date-of-death value) |
| Key split | Principal versus income | Gross estate versus deductions | DNI versus retained income |
| Scope | Probate estate and trust assets | Probate and many nonprobate assets | Income of the estate or trust only |
| Reader | Beneficiaries, court | IRS, state tax authorities | IRS, beneficiaries (Schedule K-1) |
| Timing | Periodic accounts, final account | Nine months after death | Annual |

### Estate Administration Lifecycle

```mermaid
flowchart TD
    A["Death of decedent"] --> B["Petition for probate and appointment of personal representative"]
    B --> C["Obtain EIN, open estate account, notify institutions"]
    C --> D["Locate and secure assets; prepare inventory at date-of-death values"]
    D --> E["Notice to creditors; claims period runs"]
    E --> F["Pay allowed claims, expenses, and taxes in statutory priority"]
    F --> G["File Form 706 if required and Form 1041 each period"]
    G --> H["Interim and final accounting to beneficiaries or court"]
    H --> I["Distribute specific, general, and residuary gifts"]
    I --> J["Obtain releases, close estate, file final return"]
```

#### Key Responsibilities and Deadlines (Federal)

| Task | Typical deadline |
| --- | --- |
| Form SS-4 (EIN) and Form 56 (notice of fiduciary relationship) | At appointment |
| Inventory | UPC §3-706 contemplates three months from appointment; states vary |
| Form 706 and payment of estate tax | Nine months after death; filing extension of six months available by Form 4768, but payment extensions are separate |
| Form 8971 (basis reporting) | Within 30 days after Form 706 is filed or due (including extensions), whichever is earlier |
| Form 1041 | 15th day of the fourth month after the estate's year-end |
| Estimated tax | Estates are generally exempt for tax years ending within two years of death (IRC §6654(l)(2)) |

An estate may elect a **fiscal year** ending on the last day of any month within 12 months of death. Non-grantor trusts generally must use a calendar year.

### Fiduciary Accounting: Principal and Income

#### Why the Split Exists

A trust commonly gives income to one person (for example, a surviving spouse) and the remainder to others (for example, children). Each receipt and each expense must be placed in the correct account, because misallocation transfers wealth between beneficiary classes. A decedent's estate has the same problem: specific beneficiaries, residuary beneficiaries, and creditors each have different claims.

#### Default Allocation Rules (Based on the 1997 Uniform Act)

| Item | Default treatment |
| --- | --- |
| Cash interest, rents, and ordinary cash dividends | Income |
| Stock dividends and stock splits | Principal |
| Proceeds from sale of trust assets, including realized gains | Principal |
| Liquidating or partial-liquidation distributions from an entity | Principal |
| Capital gain dividends from regulated investment companies and REITs | Principal |
| Insurance proceeds for loss of a principal asset | Principal |
| Income accrued at the decedent's death and unpaid | Principal (it is a decedent's asset) |
| Regular trustee compensation | One-half income and one-half principal |
| Ordinary expenses of administering and preserving property (insurance, repairs, property taxes) | Income |
| Extraordinary repairs, costs of sale, litigation, principal debt repayment | Principal |
| Income tax on income | Income |
| Income tax on realized capital gains | Principal |
| Depreciation | Trustee may transfer a reasonable amount from income to principal (discretionary) |

The instrument controls over statutory defaults, and state variations exist.

#### Impartiality, the Power to Adjust, and Unitrusts

- Fiduciaries owe a duty of **impartiality** between income and remainder beneficiaries.
- Under a modern **power to adjust**, a trustee that invests for total return may reallocate between income and principal to reach a fair result, subject to statutory conditions and conflict-of-interest limits.
- A **unitrust** election pays the income beneficiary a fixed percentage of the trust's fair market value (commonly in the range of 3% to 5%, averaged over several years), regardless of how much conventional income is earned:

$$U_t = p \times \overline{FMV}_t$$

where $p$ is the unitrust percentage and $\overline{FMV}_t$ is the averaged fair market value. This reduces the pressure to chase yield at the expense of growth.

#### Estate-Specific Allocation

- A **specific gift** of property generally carries the net income and net principal receipts of that property from the date of death (under the uniform act approach).
- **Pecuniary (money) gifts** often bear interest only after a statutory waiting period, and the rate and period vary by state.
- **Residuary beneficiaries** receive what remains, after expenses, claims, and taxes are paid from principal or income as local law directs.
- Abatement rules determine the order in which gifts are reduced if assets are insufficient: generally residuary first, then general gifts, then specific gifts, subject to the will.

### Fiduciary Account Format

Courts and beneficiaries expect a **charge-and-discharge** account. A common format has these schedules, though names and numbering vary by jurisdiction:

| Component | Content |
| --- | --- |
| Summary of account | Principal and income totals: opening, receipts, disbursements, distributions, balance on hand |
| Receipts (principal) | Inventory assets and later-discovered assets at date-of-death values |
| Gains and losses on sales | Difference between proceeds and the carrying value (usually date-of-death value) |
| Disbursements (principal and income) | Debts, funeral costs, administration expenses, taxes, fiduciary and attorney fees |
| Distributions | Cash and in-kind distributions to beneficiaries, at fair value on the distribution date |
| Property on hand | Remaining assets at current carrying values |
| Income account | Interest, dividends, rents; income expenses; income distributed; undistributed income |

#### Accounting Identity

For each account (principal and income) and for the combined account:

$$\text{Opening charges} + \text{Receipts and gains} = \text{Disbursements} + \text{Distributions} + \text{Balance on hand}$$

Any break in this identity is an unexplained difference that must be resolved before filing. This identity is also the first control a forensic examiner reperforms.

### Worked Example: Estate Fiduciary Account

**Example**

Margaret Ellison dies. Her will leaves her residence to her son (specific bequest), her tangible personal property to her daughter (specific bequest), and the residue equally to the son and daughter. The estate account covers the first year. Amounts in USD, assumptions in italics where they are simplifications.

**Inventory at date of death (principal):**

| Asset | Date-of-death value |
| --- | --- |
| Cash and bank accounts | $50,000 |
| Marketable securities | $400,000 |
| Accrued interest receivable at death | $2,000 |
| Residence (mortgage-free) | $300,000 |
| Tangible personal property | $18,000 |
| **Total inventory** | **$770,000** |

**Events during the year:**

- Securities carried at $100,000 are sold for $112,000. The $12,000 gain is a principal item.
- The accrued interest of $2,000 is collected (conversion of an inventory asset, not a new receipt).
- Dividends of $9,000 and interest of $3,000 are received after death (income).
- Principal disbursements: funeral $12,000, credit card claim $5,000, final income taxes of the decedent $8,000, legal fees $15,000.
- Executor compensation of $10,000 is allocated *one-half to income and one-half to principal under assumed local law*.
- Distributions: residence ($300,000) to the son and tangible personal property ($18,000) to the daughter, both in kind. Residuary distribution of $400,000 ($200,000 each, in cash and securities). Income distribution of $6,000 ($3,000 each).

**Journal entries (fiduciary books, USD):**

| Event | Account | Debit | Credit |
| --- | --- | --- | --- |
| Record inventory | Cash | $50,000 |  |
|  | Securities | $400,000 |  |
|  | Accrued interest receivable | $2,000 |  |
|  | Residence | $300,000 |  |
|  | Tangible personal property | $18,000 |  |
|  | Estate principal (opening charge) |  | $770,000 |
| Sell securities | Principal cash | $112,000 |  |
|  | Securities |  | $100,000 |
|  | Gain on sale (principal) |  | $12,000 |
| Collect accrued interest | Principal cash | $2,000 |  |
|  | Accrued interest receivable |  | $2,000 |
| Receive dividends and interest | Income cash | $12,000 |  |
|  | Dividend income |  | $9,000 |
|  | Interest income |  | $3,000 |
| Pay principal items | Funeral expense | $12,000 |  |
|  | Claims paid (credit card) | $5,000 |  |
|  | Final income taxes of decedent | $8,000 |  |
|  | Legal fees | $15,000 |  |
|  | Executor compensation (principal half) | $5,000 |  |
|  | Principal cash |  | $45,000 |
| Pay income item | Executor compensation (income half) | $5,000 |  |
|  | Income cash |  | $5,000 |
| Distribute specific gifts | Distribution: residence (son) | $300,000 |  |
|  | Distribution: tangible property (daughter) | $18,000 |  |
|  | Residence |  | $300,000 |
|  | Tangible personal property |  | $18,000 |
| Distribute residue | Distribution: residue ($200,000 each) | $400,000 |  |
|  | Securities ($300,000) and principal cash ($100,000) |  | $400,000 |
| Distribute income | Distribution: income | $6,000 |  |
|  | Income cash |  | $6,000 |

**Output**

| Summary of account | Principal | Income | Total |
| --- | --- | --- | --- |
| Opening inventory | $770,000 |  | $770,000 |
| Gain on sale of securities | $12,000 |  | $12,000 |
| Dividends and interest |  | $12,000 | $12,000 |
| **Total charges** | **$782,000** | **$12,000** | **$794,000** |
| Funeral, claims, taxes, legal | ($40,000) |  | ($40,000) |
| Executor compensation | ($5,000) | ($5,000) | ($10,000) |
| Distributions: specific gifts | ($318,000) |  | ($318,000) |
| Distributions: residue and income | ($400,000) | ($6,000) | ($406,000) |
| **Balance on hand** | **$19,000** | **$1,000** | **$20,000** |

Check: expenses $50,000 + distributions $724,000 + balance on hand $20,000 = $794,000, which equals total charges.

#### Sources and Uses Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img" aria-label="Sources and uses of estate funds">
<title>Estate Fiduciary Account: Sources and Uses of 794,000 USD (svg_diagram)</title>
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Estate Fiduciary Account: Sources and Uses of 794,000 USD (svg_diagram)</text>
<text x="50" y="52" text-anchor="start" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Sources</text>
<rect x="50" y="60" width="678.9" height="50" fill="#4e79a7" />
<rect x="728.9" y="60" width="10.6" height="50" fill="#59a14f" />
<rect x="739.5" y="60" width="10.6" height="50" fill="#f28e2b" />
<text x="389" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Opening inventory 770,000</text>
<text x="50" y="142" text-anchor="start" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Uses</text>
<rect x="50" y="150" width="44.1" height="50" fill="#e15759" />
<rect x="94.1" y="150" width="638.3" height="50" fill="#76b7b2" />
<rect x="732.4" y="150" width="17.6" height="50" fill="#edc948" />
<text x="413" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Distributions 724,000</text>
<text x="413" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">principal 718,000 + income 6,000</text>
<text x="50" y="235" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#222222">Sources, right end: gain on sale 12,000 (green) and income receipts 12,000 (orange)</text>
<text x="50" y="255" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#222222">Uses, left end: expenses 50,000 (red), 45,000 principal and 5,000 income</text>
<text x="50" y="275" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#222222">Uses, right end: balance on hand 20,000 (yellow), 19,000 principal and 1,000 income</text>
</svg>

**Key Points**

- The collection of the $2,000 accrued interest does not appear as a new receipt. It was an inventory asset, so counting it again would overstate charges by $2,000.
- Gains and losses on sales are measured from the date-of-death value, not from the decedent's original cost, because the fiduciary's basis is stepped up under IRC §1014.
- Distribution of a **specific bequest in kind** generally does not carry out DNI under IRC §663(a)(1) and does not trigger gain to the estate. Distribution of the **residue** in kind is a different matter: it can carry out DNI, and the fiduciary should also analyze IRC §643(e) (whether the distribution is valued at basis or fair market value).
- The tax reporting for the estate (Form 1041 and Schedule K-1) is not computed in this example. It would use the tax-basis items, the executor fee deduction election (see below), and DNI.
- State law may require different statements, a different executor fee allocation, or court approval of the account.

### Transfer Tax Accounting (Federal Estate Tax)

#### Federal Estate Tax Parameters for Decedents Dying in 2026

| Item | Amount (2026) |
| --- | --- |
| Basic exclusion amount | $15,000,000 per person |
| Married couple with portability | Up to $30,000,000 combined |
| Top estate and gift tax rate | 40% |
| GST exemption | $15,000,000 |
| Annual gift tax exclusion | $19,000 per recipient |

The $15,000,000 figure was set by the 2025 budget reconciliation law (Public Law 119-21) and is indexed for inflation after 2026. Later-year amounts will differ and should be confirmed in the relevant annual revenue procedure. States may have separate estate or inheritance taxes with much lower thresholds.

#### Gross Estate to Tax

Computation sequence:

1. **Gross estate:** All property the decedent owned or controlled at death, valued at fair market value on the date of death (or on the alternate valuation date). Includes probate and many nonprobate assets: life insurance owned by the decedent (§2042), jointly held property (§2040), retained interests (§§2036 to 2038), powers of appointment (§2041), and certain gifts made within three years of death (§2035).
2. **Deductions:** Funeral and administration expenses and claims (§2053), losses during administration (§2054), charitable bequests (§2055), and the marital deduction for property passing to a US-citizen spouse (§2056).
3. **Taxable estate** = gross estate less deductions.
4. **Tentative tax** on the taxable estate plus adjusted taxable gifts, using the unified rate schedule of §2001(c).
5. **Credit:** The unified credit equals the tentative tax on the applicable exclusion amount (basic exclusion plus any DSUE).

$$ET = \max\left(0,\; R(TE + AG) - GT - R(BEA + DSUE)\right)$$

where $R(\cdot)$ is the §2001(c) rate schedule, $TE$ is the taxable estate, $AG$ is adjusted taxable gifts, and $GT$ is gift tax payable on post-1976 gifts. For amounts above one million dollars:

$$R(x) = 345{,}800 + 0.40\,(x - 1{,}000{,}000)$$

When the taxable estate plus adjusted taxable gifts exceeds the applicable exclusion amount and all of it is taxed at the top marginal rate, the tax simplifies to 40% of the excess.

#### Valuation Rules

- **Fair market value:** The price at which property would change hands between a willing buyer and seller, neither under compulsion, both with reasonable knowledge of the facts.
- **Alternate valuation date (§2032):** Six months after death, available only if the election reduces both the gross estate and the estate tax. Property sold or distributed within six months is valued at that date.
- **Closely held business interests and real estate:** Typically require a qualified appraisal. Discounts for lack of marketability and lack of control can be significant and are a frequent audit and litigation target.
- **Special-use valuation (§2032A) and conservation easements:** Elective provisions with recapture rules.
- **Deferral (§6166):** Estate tax attributable to a closely held business can be paid in installments if the business exceeds 35% of the adjusted gross estate.

#### Basis and Reporting After Death

- Property acquired from a decedent generally takes a basis equal to date-of-death (or alternate valuation date) fair market value (IRC §1014). Exceptions include IRD assets (such as IRAs) and certain property gifted to the decedent within one year of death.
- When Form 706 is required, the executor reports final estate-tax values to the IRS and to beneficiaries on **Form 8971 and its Schedule A** (IRC §6035). Beneficiaries cannot use a basis higher than the reported value (IRC §1014(f)).
- **IRD (§691):** The recipient reports the income when received. A deduction under §691(c) may offset part of the income tax for the estate tax paid on that item.
- **Portability:** The executor elects to transfer the unused BEA to the surviving spouse by timely filing Form 706. A late election is available in certain cases (Rev. Proc. 2022-32).

### Worked Example: Federal Estate Tax Computation

**Example**

A decedent dies in 2026, survived by a spouse. No lifetime taxable gifts were made. Amounts in USD.

| Gross estate component | Value |
| --- | --- |
| Residence | $2,400,000 |
| Brokerage account | $9,000,000 |
| Traditional IRA (IRD) | $3,000,000 |
| Closely held business interest | $7,000,000 |
| Life insurance (owned by decedent; payable to spouse) | $2,000,000 |
| Cash | $600,000 |
| **Gross estate** | **$24,000,000** |

| Deductions | Amount |
| --- | --- |
| Debts (mortgage and other) | $400,000 |
| Funeral and administration expenses | $600,000 |
| Marital deduction (life insurance to spouse) | $2,000,000 |
| Charitable bequest | $1,000,000 |
| **Total deductions** | **$4,000,000** |

**Computation:**

- Taxable estate: $24,000,000 − $4,000,000 = $20,000,000
- Tentative tax: $345{,}800 + 0.40 \times (20{,}000{,}000 - 1{,}000{,}000) = 7{,}945{,}800$
- Applicable credit: $345{,}800 + 0.40 \times (15{,}000{,}000 - 1{,}000{,}000) = 5{,}945{,}800$
- Estate tax: $7,945,800 − $5,945,800 = **$2,000,000** (equal to 40\% of the $5,000,000 excess over the exclusion)

**Output**

| Step | Result |
| --- | --- |
| Gross estate | $24,000,000 |
| Taxable estate | $20,000,000 |
| Tentative tax | $7,945,800 |
| Unified credit | $5,945,800 |
| Federal estate tax due | $2,000,000 |
| Adjusted gross estate (gross estate less debts and expenses) | $23,000,000 |
| Business interest as share of adjusted gross estate | 30.4% |

**Key Points**

- Because the taxable estate exceeds the exclusion, no DSUE is available to pass to the surviving spouse.
- The business interest is 30.4% of the adjusted gross estate, which is below the 35% threshold, so §6166 installment deferral is not available on these facts. The estate must plan liquidity for the $2,000,000 payment due nine months after death.
- The IRA is included in the gross estate at full value but receives no basis step-up. Beneficiaries owe ordinary income tax as they withdraw it, subject to a possible §691(c) deduction.
- An accounting for the estate must record the estate tax liability as a principal disbursement. Many instruments or state statutes apportion estate tax among beneficiaries rather than charging it entirely to the residue, so the allocation clause matters.

### Fiduciary Income Taxation (Subchapter J)

#### Entities and Filing Mechanics

| Entity | Tax treatment | Annual exemption | Return and reporting |
| --- | --- | --- | --- |
| Decedent's estate | Separate taxpayer; distribution deduction | $600 | Form 1041; fiscal year may be elected |
| Simple trust | Must distribute all income currently; no charitable gifts; capital gains generally taxed to trust | $300 | Form 1041; calendar year |
| Complex trust | Any trust not meeting the simple trust test | $100 | Form 1041; calendar year |
| Grantor trust | Income taxed to grantor | None | Grantor's return, with alternative reporting methods available under the regulations |
| Charitable remainder trust | Exempt from income tax; beneficiary taxed under four-tier rules | Not applicable | Form 5227 |
| Qualified revocable trust with §645 election | Treated as part of estate during the election period | As estate | Form 8855 election; Form 1041 |

#### Distributable Net Income

DNI is the cap on both the trust's distribution deduction and the beneficiaries' taxable amount, and it determines the character of what flows through. Simplified:

$$DNI = TI + EX + DD - CG_{corpus} + TEI_{net}$$

where $TI$ is taxable income after the distribution deduction, $EX$ is the exemption, $DD$ is the distribution deduction, $CG_{corpus}$ is net capital gain allocated to corpus (excluded), and $TEI_{net}$ is tax-exempt interest net of allocable expenses. The distribution deduction for a complex trust or estate is:

$$DD = \min\left(D,\; DNI - TEI_{net}\right)$$

where $D$ is the total of income required to be distributed currently plus other amounts properly paid, credited, or required to be distributed.

**Capital gains** are generally excluded from DNI and taxed to the trust, unless they are (a) allocated to income under the instrument or local law, (b) allocated to corpus but consistently treated as part of a distribution, or (c) actually distributed or used to determine the amount distributed (Treas. Reg. §1.643(a)-3).

**Tier rules (IRC §662(a)):** Tier 1 is income required to be distributed currently. Tier 2 is all other amounts properly paid, credited, or required to be distributed. Tier 1 beneficiaries absorb DNI first. Tier 2 beneficiaries share what DNI remains. Distributions beyond DNI are tax-free to the recipient (a return of principal).

**Separate share rule (§663(c)):** If a trust has substantially separate and independent shares for different beneficiaries, DNI is computed separately for each share.

**65-day election (§663(b)):** The fiduciary can treat distributions made in the first 65 days of a tax year as made on the last day of the preceding year.

```mermaid
flowchart TD
    R["Receipts of estate or trust"] --> FAI["Fiduciary accounting income: instrument and state law"]
    R --> TIN["Gross taxable income: IRC section 61 items"]
    TIN --> ADJ["Subtract deductions, exemption, and capital gains allocated to corpus"]
    ADJ --> DNI["Distributable net income"]
    FAI --> DIST["Distributions: tier 1 then tier 2"]
    DIST --> DD["Distribution deduction: lesser of distributions and DNI"]
    DNI --> DD
    DD --> BEN["Beneficiaries: taxable on DNI carried out, with character retained, via Schedule K-1"]
    DD --> RET["Retained income: taxed to estate or trust at compressed rates"]
```

#### Compressed Rate Schedule (Tax Years Beginning in 2026)

| Taxable income | Rate |
| --- | --- |
| First $3,300 | 10% |
| $3,300 to $11,700 | 24% |
| $11,700 to $16,000 | 35% |
| Over $16,000 | 37% |

Rates were reported from Rev. Proc. 2025-32 and should be confirmed against the IRS publication. The net investment income tax (3.8%) applies to the undistributed net investment income of estates and trusts above the dollar amount at which the top bracket begins.

**Compression illustration.** A trust that retains $60,000 of ordinary income pays tax of $330 + 0.24 \times 8{,}400 + 0.35 \times 4{,}300 + 0.37 \times 44{,}000 = \$20{,}131$, an average rate of 33.6%. This is why trusts often distribute income to beneficiaries in lower brackets, and why timing of distributions is a planning and a forensic issue.

#### Key Elections and Rules

| Item | Rule | Consequence |
| --- | --- | --- |
| §642(g) | Expenses deductible for estate tax (§2053) cannot also be deducted for income tax unless a waiver statement is filed | Choose the return with the higher tax savings. A $100,000 expense saves $40,000 on Form 706 for a taxable estate and up to $37,000 on Form 1041, so the estate return is usually better where estate tax is payable |
| §67(e) | Costs that would not commonly be incurred outside a trust or estate are not subject to the miscellaneous itemized deduction limit | Fiduciary fees and certain administration costs are fully deductible against income, whereas investment advisory fees are generally not (Knight v. Commissioner, 552 U.S. 181 (2008), and Treas. Reg. §1.67-4) |
| §645 | A QRT can elect to be treated as part of the estate | Allows a fiscal year and combined reporting during the election period |
| §643(e) | Election to recognize gain on in-kind distributions, so that the distribution is deducted at fair market value | Changes the carry-out amount and the beneficiary's basis |
| §642(h) | On final-year termination, unused loss carryovers and excess deductions pass to the beneficiaries | Must be allocated and reported on Schedule K-1 |
| Pecuniary bequests satisfied with appreciated property | Estate or trust recognizes gain as if it sold the property | Gain is the difference between fair market value at distribution and basis |
| Specific bequest (§663(a)(1)) | A gift of a specific sum or specific property paid in no more than three installments does not carry out DNI | The estate takes no distribution deduction and the beneficiary has no income |

### Worked Example: Complex Trust DNI

**Example**

A non-grantor trust has a calendar-year 2026 result. The instrument requires all fiduciary accounting income to be paid to Beneficiary A, and permits discretionary principal distributions to Beneficiary B. The trustee fee is charged entirely to income under the instrument, and is a fully deductible cost under §67(e). Amounts in USD.

| Item | Amount |
| --- | --- |
| Taxable interest | $20,000 |
| Qualified dividends | $30,000 |
| Net long-term capital gain (allocated to principal, retained) | $40,000 |
| Trustee fee | $10,000 |
| Exemption (complex trust) | $100 |
| Distribution to A (tier 1, required) | $40,000 |
| Discretionary principal distribution to B (tier 2) | $15,000 |

**Computation:**

- Fiduciary accounting income: $20,000 + $30,000 − $10,000 = $40,000
- Taxable income before distribution deduction: $20,000 + $30,000 + $40,000 − $10,000 − $100 = $79,900
- DNI: $79,900 + $100 − $40,000 (capital gain excluded) = $40,000
- Distribution deduction: lesser of total distributions ($55,000) and DNI ($40,000) = $40,000
- Trust taxable income: $79,900 − $40,000 = $39,900 (all net capital gain)
- Tier allocation: tier 1 absorbs all $40,000 of DNI, leaving none for tier 2

**Output**

| Result | Amount |
| --- | --- |
| DNI | $40,000 |
| Distribution deduction | $40,000 |
| Trust taxable income (capital gain retained) | $39,900 |
| Regular federal tax on retained gain, per 2026 thresholds (0% to $3,300, 15\% to $16,250, 20% above) | $6,672.50 |
| Beneficiary A, Schedule K-1 interest (net of allocated fee) | $16,000 |
| Beneficiary A, Schedule K-1 ordinary and qualified dividends (net of allocated fee) | $24,000 |
| Beneficiary B, taxable amount | $0 (return of principal) |

**Key Points**

- The fee deduction is allocated pro rata between interest ($4,000) and dividends ($6,000). Other permissible allocation methods may exist, and the allocation changes character on the Schedule K-1.
- Beneficiary B receives $15,000 with no income tax consequence, because tier 1 consumed all DNI. If the trust had distributed the capital gain or treated it as part of a distribution, DNI would have increased and tax would have shifted to the beneficiaries.
- Regular tax shown excludes the net investment income tax and state taxes. The capital gain rate thresholds are reported figures from the 2026 revenue procedure and should be confirmed.
- Tax accounting income ($79,900 before the distribution deduction) and fiduciary accounting income ($40,000) differ by the $40,000 gain and the exemption. The trustee must reconcile them in the records.

### Special Trusts and Their Accounting

| Trust type | Accounting and reporting features |
| --- | --- |
| Marital trust and QTIP (§2056(b)(7)) | Surviving spouse must receive all income at least annually; remainder included in the spouse's estate (§2044). Principal and income allocation drives whether the marital deduction is preserved |
| Credit shelter (bypass) trust | Funded with up to the exclusion amount to use the first decedent's exemption; not taxed in the survivor's estate if properly structured. Allocation and valuation at funding are the accounting focus |
| Irrevocable life insurance trust (ILIT) | Receives insurance proceeds outside the estate; the premium funding by gifts and Crummey notices need tracing |
| Special needs trust | Disbursements must be tested against benefit eligibility rules; detailed disbursement ledgers are standard |
| Grantor retained annuity trust (GRAT) | Annuity payments and the zeroed-out valuation are tracked against the Section 7520 rate in effect at funding |
| Charitable remainder trust (CRT) | Exempt from income tax; payout to non-charitable beneficiary under tier rules |
| Liquidating or litigation trust | Often classified as a grantor trust (Treas. Reg. §301.7701-4(d)); commonly reports under the liquidation basis |
| Bankruptcy estate | Chapter 7 trustee accounts for receipts and disbursements under court and US Trustee reporting rules; an individual debtor's estate may be a separate taxpayer under IRC §1398 |

#### Charitable Remainder Trust Mechanics

A **charitable remainder annuity trust (CRAT)** pays a fixed annual amount (at least 5% and no more than 50% of the initial fair market value). A **charitable remainder unitrust (CRUT)** pays a fixed percentage of the trust's value revalued annually:

$$P_t = p \times FMV_t$$

For a $1,000,000 CRUT with a 5\% payout, the first-year payment is $50,000. The remainder interest must be at least 10% of the initial value at funding, and the term is for life or a term of up to 20 years.

**Four-tier rule (Treas. Reg. §1.664-1(d)):** The beneficiary's payment is deemed to come from trust income in this order: (1) ordinary income, (2) capital gain, (3) other income (such as tax-exempt), and (4) trust corpus. Within each tier, higher-taxed income is deemed distributed first. A CRT is not itself income taxed, but its unrelated business taxable income incurs a 100% excise tax.

The charity that is the remainder beneficiary reports its interest under ASC 958-30. Measurement and timing depend on whether the charity is the trustee and whether the gift is revocable.

### Presentation, Reporting, and Disclosure

| Audience | Report | Typical content |
| --- | --- | --- |
| Court | Account of personal representative or trustee | Charge-and-discharge schedules, proposed distributions, fee request |
| Beneficiaries | Annual report (UTC §813 requires at least annual information) and notice of trust existence | Assets, liabilities, receipts, disbursements, trustee compensation, distributions |
| IRS | Form 706, Form 8971, Form 1041, Schedules K-1, Form 709 for gifts | Values, elections, DNI, basis |
| State | Estate or inheritance tax return, probate inventory | State-specific |
| Charitable beneficiaries and sponsors | GAAP or tax-basis disclosures | ASC 958-30 or consolidation analysis |

Good practice includes a reconciliation of fiduciary accounting income to taxable income, a rolled-forward asset schedule at current carrying values, a documented allocation memorandum for any discretionary decision (power to adjust, fee allocation, unitrust election), and the basis report delivered to each beneficiary.

### Python Implementation

The model reperforms the estate tax computation, the fiduciary account roll-forward, the trust DNI and tier allocation, bracket compression, and a valuation discount sensitivity. It is simplified: it ignores state taxes, the net investment income tax, deferred items, multiple beneficiary classes, and DSUE. Results depend on the stated inputs and the 2026 parameters, and floating-point formatting may differ across environments.

```python
# Reperformance model: estate tax, fiduciary account roll-forward, trust DNI, trust bracket compression
# Simplified; amounts in USD. Rate schedule per IRC section 2001(c); 2026 figures per Rev. Proc. 2025-32.

SCHEDULE = [  # (lower bound, tax at lower bound, marginal rate)
    (0, 0, 0.18), (10_000, 1_800, 0.20), (20_000, 3_800, 0.22), (40_000, 8_200, 0.24),
    (60_000, 13_000, 0.26), (80_000, 18_200, 0.28), (100_000, 23_800, 0.30),
    (150_000, 38_800, 0.32), (250_000, 70_800, 0.34), (500_000, 155_800, 0.37),
    (750_000, 248_300, 0.39), (1_000_000, 345_800, 0.40),
]

def tentative_tax(base):
    for lo, base_tax, rate in reversed(SCHEDULE):
        if base > lo:
            return base_tax + rate * (base - lo)
    return 0.0

def estate_tax(taxable_estate, adj_gifts=0, gift_tax_paid=0, bea=15_000_000, dsue=0):
    tentative = tentative_tax(taxable_estate + adj_gifts)
    credit = tentative_tax(bea + dsue)
    return tentative, credit, max(0.0, tentative - gift_tax_paid - credit)

# ---- 1. Federal estate tax (decedent dying in 2026)
gross = {"Residence": 2_400_000, "Brokerage": 9_000_000, "IRA": 3_000_000,
         "Closely held business": 7_000_000, "Life insurance": 2_000_000, "Cash": 600_000}
deductions = {"Debts": 400_000, "Funeral and administration": 600_000,
              "Marital": 2_000_000, "Charitable": 1_000_000}
taxable_estate = sum(gross.values()) - sum(deductions.values())
tentative, credit, tax = estate_tax(taxable_estate)
print(f"Taxable estate {taxable_estate:,.0f} | tentative tax {tentative:,.0f} | credit {credit:,.0f} | tax {tax:,.0f}")

adj_gross = sum(gross.values()) - deductions["Debts"] - deductions["Funeral and administration"]
share = gross["Closely held business"] / adj_gross
print(f"Business / adjusted gross estate = {share:.2%} (section 6166 needs more than 35%)")

# ---- 2. Fiduciary account roll-forward (principal and income)
inventory = 50_000 + 400_000 + 2_000 + 300_000 + 18_000
gain_on_sale = 112_000 - 100_000
principal_exp = 12_000 + 5_000 + 8_000 + 15_000 + 5_000
income_rec = 9_000 + 3_000
income_exp = 5_000
specific = 300_000 + 18_000
residue_paid = 400_000
income_paid = 6_000

principal_end = inventory + gain_on_sale - principal_exp - specific - residue_paid
income_end = income_rec - income_exp - income_paid
sources = inventory + gain_on_sale + income_rec
uses = principal_exp + income_exp + specific + residue_paid + income_paid + principal_end + income_end
print(f"Principal on hand {principal_end:,} | income on hand {income_end:,} | sources {sources:,} | uses {uses:,}")

# ---- 3. Complex trust: DNI, tiers, distribution deduction
interest, dividends, ltcg, fee, exemption = 20_000, 30_000, 40_000, 10_000, 100
fai = interest + dividends - fee                       # fiduciary accounting income
taxable_before_dd = interest + dividends + ltcg - fee - exemption
dni = taxable_before_dd + exemption - ltcg             # capital gain excluded (allocated to corpus)
tier1, tier2 = 40_000, 15_000
dist_deduction = min(tier1 + tier2, dni)
tier1_dni = min(tier1, dni)
tier2_dni = min(tier2, dni - tier1_dni)
trust_taxable = taxable_before_dd - dist_deduction
k1_interest = interest - fee * interest / (interest + dividends)
k1_dividends = dividends - fee * dividends / (interest + dividends)
gain_tax = 0.15 * (16_250 - 3_300) + 0.20 * (trust_taxable - 16_250)
print(f"FAI {fai:,} | DNI {dni:,} | deduction {dist_deduction:,} | tier 2 DNI {tier2_dni:,} | trust taxable {trust_taxable:,}")
print(f"Beneficiary A K-1: interest {k1_interest:,.0f}, dividends {k1_dividends:,.0f} | regular tax on retained gain {gain_tax:,.2f}")

# ---- 4. Compressed trust brackets, tax years beginning in 2026
BRACKETS = [(0, 0.10), (3_300, 0.24), (11_700, 0.35), (16_000, 0.37)]

def trust_tax(income):
    tax = 0.0
    for i, (lo, rate) in enumerate(BRACKETS):
        hi = BRACKETS[i + 1][0] if i + 1 < len(BRACKETS) else float("inf")
        if income > lo:
            tax += (min(income, hi) - lo) * rate
    return tax

for ti in (3_300, 11_700, 16_000, 60_000):
    t = trust_tax(ti)
    print(f"Retained ordinary income {ti:>7,}: tax {t:>9,.2f} ({t / ti:.2%})")

# ---- 5. Valuation discount sensitivity
base_value = 10_000_000
for disc in (0.20, 0.35):
    print(f"Discount {disc:.0%}: reported value {base_value * (1 - disc):,.0f}")
delta = base_value * (0.35 - 0.20)
print(f"Value difference {delta:,.0f} | estate tax at 40%: {0.40 * delta:,.0f} | basis effect at 23.8%: {0.238 * delta:,.0f}")
```

**Output**

```text
Taxable estate 20,000,000 | tentative tax 7,945,800 | credit 5,945,800 | tax 2,000,000
Business / adjusted gross estate = 30.43% (section 6166 needs more than 35%)
Principal on hand 19,000 | income on hand 1,000 | sources 794,000 | uses 794,000
FAI 40,000 | DNI 40,000 | deduction 40,000 | tier 2 DNI 0 | trust taxable 39,900
Beneficiary A K-1: interest 16,000, dividends 24,000 | regular tax on retained gain 6,672.50
Retained ordinary income   3,300: tax    330.00 (10.00%)
Retained ordinary income  11,700: tax  2,346.00 (20.05%)
Retained ordinary income  16,000: tax  3,851.00 (24.07%)
Retained ordinary income  60,000: tax 20,131.00 (33.55%)
Discount 20%: reported value 8,000,000
Discount 35%: reported value 6,500,000
Value difference 1,500,000 | estate tax at 40%: 600,000 | basis effect at 23.8%: 357,000
```

### Comparison with Related Frameworks

| Framework | Entity or object | Measurement | Beneficiary protection | Typical output |
| --- | --- | --- | --- | --- |
| Fiduciary accounting (estates and trusts) | Estate or trust | Date-of-death value, then carrying value; principal and income split | Impartiality and accountability to beneficiary classes | Charge-and-discharge account |
| Federal estate tax | Decedent's gross estate | Fair market value (death or alternate date) | Not applicable (tax compliance) | Form 706, Form 8971 |
| Subchapter J | Estate or non-grantor trust | Tax basis; DNI | Pass-through of character to beneficiaries | Form 1041, Schedule K-1 |
| Liquidation basis (ASC 205-30) | Entity or liquidating trust in imminent liquidation | Expected realizable and settlement amounts | Owners and creditors | Net assets in liquidation |
| Partnership liquidation and waterfalls | Partnership or fund | Capital accounts, contractual priorities | Partners by contract | Distribution schedule |
| Bankruptcy estate accounting | Debtor's estate | Court-supervised receipts and disbursements | Creditors by statutory priority | Trustee reports and final report |
| Charity as split-interest beneficiary (ASC 958-30) | Charitable organization | Present value of expected future cash flows | Not applicable | Contribution revenue and split-interest balances |

### Forensic Accounting Perspective

Estates and trusts concentrate the conditions for fraud and error: trust-based relationships, vulnerable decedents and beneficiaries, discretionary fiduciary power, thin oversight, and valuation that rests on judgment. Many matters arise from financial elder abuse, poorly documented administrations, or genuine disputes about allocation.

#### Red Flags

| Area | Red flag | Why it matters |
| --- | --- | --- |
| Inventory completeness | Assets on prior tax returns, statements, or property records that are missing from the inventory | Missing or diverted assets |
| Income-implied assets | Interest or dividend income on the decedent's last returns implies a higher asset base than the inventory shows | Unreported accounts or transfers before death |
| Pre-death transfers | Large withdrawals, gifts, or retitling by an agent under a power of attorney or by a caregiver | Possible exploitation, undue influence, or voidable transfers |
| Valuation | Appraisal discounts that appear unsupported, or appraisers selected by an interested party | Understated estate value, basis consequences |
| Self-dealing | Sale of estate property to the fiduciary or a relative, loans to or from the fiduciary | Breach of loyalty duty |
| Commingling | Estate or trust funds deposited in the fiduciary's personal accounts | Misappropriation risk |
| Fees | Compensation or attorney fees above statutory schedules or reasonable levels; fee paid before approval | Overcharging |
| Allocation | Principal and income allocation shifts value to one beneficiary class (for example, fees charged entirely to income) | Breach of impartiality |
| Timing | Distributions made before the claims period expires or before taxes are reserved | Fiduciary exposure to unpaid creditors and taxes |
| Investment | Retention of a concentrated or illiquid position without documented rationale | Possible breach of prudence |
| Accounting integrity | Opening charges plus receipts do not equal disbursements, distributions, and balance on hand | Unreconciled differences or unrecorded activity |
| Tax | No Form 706 or Form 1041 filed despite thresholds being met; §642(g) election inconsistent between returns | Penalties; inconsistent positions |
| Digital assets | Cryptocurrency or online accounts not located or not inventoried | Unreported assets |
| Beneficiary reporting | No annual reports, or reports that omit schedules | Weakens the limitation defense and signals concealment |

#### Quantified Illustration 1: Principal and Income Misallocation

A trust pays $24,000 per year in regular trustee compensation. Under the default uniform act rule, one-half ($12,000) is charged to income. If the trustee charges 100% to income, the income beneficiary receives $12,000 less each year and the remainder beneficiaries correspondingly benefit.

| Basis | Charged to income per year | Cumulative over 5 years |
| --- | --- | --- |
| Default rule (one-half) | $12,000 | $60,000 |
| Trustee practice (100%) | $24,000 | $120,000 |
| **Shift from income beneficiary to remainder** | **$12,000** | **$60,000** |

Whether the trustee's practice was proper depends on the instrument and local law.

#### Quantified Illustration 2: Valuation Discount Sensitivity

A closely held interest has an undiscounted indicated value of $10,000,000. The estate reports it with a 35\% discount ($6,500,000). A supportable discount is assumed to be 20% ($8,000,000).

| Measure | Reported (35%) | Supportable (20%) | Difference |
| --- | --- | --- | --- |
| Value included in gross estate | $6,500,000 | $8,000,000 | $1,500,000 |
| Federal estate tax effect at 40% (estate above exclusion) |  |  | $600,000 |
| Basis effect: gain at a combined 23.8% rate if the interest is sold at undiscounted value |  |  | $357,000 |

The lower value reduces estate tax but also lowers the basis for later sale. The two effects partly offset, which is why an estate's valuation position must be considered for both returns. The percentages are illustrative, and no particular discount is assumed correct.

#### Reperformance Procedures

1. Obtain the will, codicils, trust instruments and amendments, powers of attorney, letters of appointment, and any court orders. Confirm the fiduciary's authority and the governing allocation and fee provisions.
2. Reconstruct a date-of-death balance sheet from statements, titles, appraisals, insurance records, retirement account records, and property tax rolls. Compare it with the filed inventory and Form 706.
3. Test completeness: reconcile the decedent's last three years of income tax returns, Forms 1099, and Schedule B yields to the asset base using the relationship $\text{Implied asset base} = \text{Income} \div \text{Yield}$.
4. Examine the three years before death (and longer where state law permits) for transfers, retitling, changes of beneficiary, and powers-of-attorney activity. Check gift tax returns and the three-year inclusion rule.
5. Perform a proof of cash: trace all deposits and disbursements through the estate or trust accounts and confirm that opening charges plus receipts equal disbursements, distributions, and balance on hand.
6. Reperform the principal and income allocation for each receipt and expense under the instrument and local statute. Quantify the effect of any departures on each beneficiary class.
7. Test expenses against invoices, court fee applications, statutory commission schedules, and approvals. Identify payments to related parties.
8. Test distributions against the instrument, abatement rules, claims deadlines, and tax reserves. Agree in-kind distributions to valuations on the distribution date.
9. Reperform tax filings: gross estate and deductions on Form 706, §642(g) election statement, Form 8971 values against appraisals, DNI and Schedule K-1 amounts, and the §663(b) and §645 elections.
10. Evaluate valuation support for hard-to-value assets (closely held businesses, real estate, art, digital assets) and review the appraiser's independence and methodology.
11. Review investment management against the prudence and diversification duties, including documentation of any retention decisions.
12. Confirm that required notices and annual reports were given to beneficiaries and evaluate the completeness of the disclosures and any limitation-period consequences under state law.

### Common Pitfalls

- Recording collection of accrued income at death as a new receipt instead of the conversion of an inventory asset.
- Using the decedent's original cost rather than the date-of-death value to measure gains and losses on sale.
- Charging all trustee fees to income or all to principal without a basis in the instrument or statute.
- Treating distributable net income as equal to fiduciary accounting income.
- Including capital gains in DNI automatically, or excluding them without testing the three exceptions.
- Taking the same administration expense on both Form 706 and Form 1041 without the §642(g) waiver.
- Applying the specific-bequest exception to a gift that is paid in more than three installments or that is not ascertainable at death.
- Ignoring that satisfying a pecuniary bequest with appreciated property triggers gain.
- Failing to file Form 706 solely to elect portability when the estate is below the filing threshold and the surviving spouse might need the DSUE.
- Assuming IRA assets receive a basis step-up.
- Distributing assets before the creditor claims period ends and before tax liabilities are reserved.
- Overlooking state estate or inheritance tax, which can apply at far lower thresholds than federal tax.

### Accuracy Notes and Limitations

- The worked examples use simplified, stated assumptions. Actual administrations involve multiple beneficiary classes, contingent claims, state-specific formats and fees, and tax items not shown.
- The 2026 federal amounts (basic exclusion of $15,000,000, annual gift exclusion of $19,000, and the compressed trust brackets) come from the 2026 inflation adjustments in Rev. Proc. 2025-32 and the 2025 reconciliation law as reported. The capital gain thresholds for estates and trusts are reported figures. All indexed amounts change annually and should be confirmed against the IRS publication.
- Uniform acts are defaults that states modify, and the instrument controls over defaults. The allocations in this reference are those of the 1997 uniform act and may differ in a given state, including states that adopted the 2018 successor act [Inference: adoption status varies and was not verified state by state].
- The allocation of fiduciary fees among classes of income for DNI purposes under Treas. Reg. §1.652(b)-3 allows judgment, and the pro rata method used here is one permissible approach [Inference].
- Statutory references, case citations, and filing deadlines are for orientation and should be verified against current sources. Nothing in this reference is legal or tax advice.
- Code behavior may vary with the Python version and floating-point handling.

**Conclusion**

Estates and trusts accounting combines three systems: fiduciary accounting that protects every beneficiary class through a disciplined principal and income split, transfer tax accounting that values property at death and sets basis, and Subchapter J income taxation that routes taxable income through DNI to beneficiaries or leaves it taxed at compressed rates in the entity. Competence means reperforming the account identity, the allocation rules, the estate tax computation, and the DNI and tier mechanics. For forensic work, the highest-yield tests are inventory completeness against prior returns and income-implied assets, proof of cash through the fiduciary accounts, independent reperformance of principal and income allocation, valuation support, and testing of distributions against claims, taxes, and the governing instrument.

**Related Topics**

- Uniform Principal and Income Act and Uniform Fiduciary Income and Principal Act: allocation rules and the power to adjust
- Total return and unitrust conversion for trusts
- Federal estate tax valuation: discounts, alternate valuation, and §2032A
- Portability and the deceased spousal unused exclusion
- Generation-skipping transfer tax and dynasty trusts
- Grantor trust rules (IRC §§671 to 679) and income tax reporting methods
- Charitable remainder and charitable lead trusts: tier rules and ASC 958-30
- Liquidating trusts, litigation trusts, and the liquidation basis of accounting
- Bankruptcy estate accounting and trustee final reports
- Fiduciary litigation: surcharge, objections to accounts, and limitation periods
- Elder financial exploitation investigation and powers-of-attorney analysis
- Closely held business valuation for estate and gift tax purposes