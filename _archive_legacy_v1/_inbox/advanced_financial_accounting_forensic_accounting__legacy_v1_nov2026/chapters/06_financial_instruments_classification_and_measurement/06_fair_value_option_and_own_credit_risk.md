## Fair Value Option and Own Credit Risk

### Overview and Scope

The **Fair Value Option (FVO)** lets an entity measure a financial instrument at fair value, with changes recognized in profit or loss (FVTPL), even though the instrument's default classification would be amortized cost or fair value through other comprehensive income (FVOCI). **Own credit risk** is the part of a financial liability's fair value change caused by a change in the issuer's own creditworthiness. When a company's credit deteriorates, the market value of its liabilities falls, which mechanically produces an accounting gain. When its credit improves, the result is an accounting loss.

This topic sits where classification, measurement, valuation, presentation, regulatory capital, and earnings quality meet. For forensic accountants it is a recurring source of estimation risk, earnings volatility, and management discretion.

Key frameworks:

- **IFRS 9** *Financial Instruments*: FVO for assets (4.1.5), FVO for liabilities (4.2.2), hybrid contracts (4.3.5), own credit presentation (5.7.7–5.7.8), application guidance (B5.7.5–B5.7.20), and credit exposures (6.7).
- **IFRS 13** *Fair Value Measurement*: the fair value of a liability reflects non-performance risk, which includes the entity's own credit risk.
- **IFRS 7** *Financial Instruments: Disclosures*: disclosures for designated liabilities and credit-risk effects (paras 9–11).
- **US GAAP ASC 825-10** *Financial Instruments*: the FVO election (25) and own credit presentation in OCI for FVO liabilities (45), as amended by ASU 2016-01.
- **US GAAP ASC 820**: fair value measurement, including non-performance risk of liabilities.

### Conceptual Foundations

**Accounting mismatch** means a measurement or recognition inconsistency that arises when related assets and liabilities are measured on different bases. An example is a fixed-rate loan at amortized cost funded by a liability whose fair value moves with the same driver. The inconsistency produces artificial profit or loss volatility.

**Fair value of a liability** is the price paid to transfer the liability to a market participant, so it embeds the issuer's credit standing. A liability issued at par with a 5% coupon is worth less than par if the issuer's spread widens, because investors demand a higher yield. The issuer could theoretically buy it back at a discount.

**The "own credit paradox"** is the counterintuitive gain that arises when an issuer's credit worsens. Critics argue it conveys misleading information, since the entity is weaker and the gain is unlikely to be realized unless the liability is repurchased at the lower price. The IASB (IFRS 9, 2010) and the FASB (ASU 2016-01) responded by moving the credit-risk portion out of profit or loss and into OCI for designated liabilities.

### Fair Value Option under IFRS 9

#### Financial assets (IFRS 9, para 4.1.5)

At initial recognition, an entity may irrevocably designate a financial asset as FVTPL if doing so eliminates or significantly reduces an accounting mismatch. This applies only to assets that would otherwise be measured at amortized cost or FVOCI. The election for equity investments to present FV changes in OCI (para 5.7.5) is a separate, irrevocable election and is not the FVO.

#### Financial liabilities (IFRS 9, para 4.2.2)

At initial recognition, an entity may irrevocably designate a financial liability at FVTPL when either of the following applies:

1. **Accounting mismatch**: designation eliminates or significantly reduces a measurement or recognition inconsistency.
2. **Fair-value-managed group**: a group of financial liabilities, or of financial assets and liabilities, is managed and its performance evaluated on a fair value basis under a documented risk management or investment strategy. Information about the group must also be provided internally to key management personnel on that basis.

#### Hybrid contracts (IFRS 9, para 4.3.5)

If a contract contains one or more embedded derivatives and its host is not an asset within the scope of IFRS 9 (for example a structured note liability), the entity may designate the **entire hybrid contract** at FVTPL. The alternative is bifurcation: the host stays at amortized cost and the embedded derivative is at FVTPL. The election is unavailable if the embedded derivative does not significantly modify the cash flows, or if separation is clearly prohibited. Under whole-contract designation, own credit effects flow through the own credit rules. Under bifurcation, the amortized-cost host reflects no own credit fair value changes.

#### Credit exposures (IFRS 9, para 6.7)

This is a related, FVO-like election. An entity managing credit risk on a loan, loan commitment, or similar exposure with a credit derivative may designate that exposure at FVTPL. Unlike the standard FVO, this can be done after initial recognition and can be discontinued.

#### Irrevocability and timing

- Designation must occur at initial recognition (except under para 6.7).
- Designation is irrevocable. Reclassifying out of FVTPL is not permitted for designated items.
- Designation must be supported by contemporaneous documentation of the mismatch or the fair value management strategy.

### Fair Value Option under US GAAP

ASC 825-10 is broader than IFRS 9. An entity may elect fair value for many recognized financial assets and liabilities, and for certain firm commitments and written loan commitments, **without demonstrating an accounting mismatch**.

- **Instrument-by-instrument election**: generally applied to an entire instrument, not a portion.
- **Election dates (ASC 825-10-25)**: initial recognition, and certain events that create a new basis of accounting or remeasurement event, such as a business combination or loss of control.
- **Irrevocable** once made, unless a new election date occurs.
- **Excluded items (ASC 825-10-15-4)** include consolidated subsidiary investments, consolidated VIE interests, pension and other postretirement obligations, lease-related balances, bank deposit liabilities, and instruments classified as equity by the issuer.
- **Hybrids**: ASC 815-15-25-4 permits fair value election for an entire hybrid instrument with an embedded derivative that would otherwise require bifurcation.

### Own Credit Risk Accounting

#### IFRS 9 presentation model

For a financial liability designated at FVTPL under paragraph 4.2.2 or 4.3.5, the total fair value change is split:

- The portion **attributable to changes in the liability's credit risk** goes to **OCI**.
- The **remainder** goes to **profit or loss**.

Loan commitments and financial guarantee contracts designated at FVTPL are not subject to the OCI presentation. [Inference: this reflects the standard's scoping of paras 5.7.7–5.7.8 to designated liabilities. Verify against the paragraph text for the applicable version.]

Own credit amounts recognized in OCI are **never recycled** to profit or loss, even on derecognition. The entity may transfer the cumulative amount within equity.

#### The accounting mismatch exception

If presenting own credit in OCI would **create or enlarge an accounting mismatch in profit or loss**, the entire fair value change goes to profit or loss. This is assessed **once, at initial recognition**, and is not reassessed. An example is a mortgage lender whose bond funding mirrors the prepayment and credit behavior of fair-valued loans, so that gains and losses on the two offset in profit or loss.

```mermaid
flowchart TD
    A["Liability designated at FVTPL (IFRS 9 4.2.2 or 4.3.5)"] --> B{"Loan commitment or financial guarantee?"}
    B -- Yes --> C["Entire fair value change in profit or loss"]
    B -- No --> D{"Would OCI presentation of own credit create or enlarge a P&L mismatch? (assessed at initial recognition)"}
    D -- Yes --> C
    D -- No --> E["Split total fair value change"]
    E --> F["Own credit portion to OCI"]
    E --> G["Remainder to profit or loss"]
    F --> H["Derecognition: no recycling; transfer within equity permitted"]
```

#### US GAAP presentation model

Under ASC 825-10-45, for liabilities under the FVO, the portion of the total change in fair value caused by a change in **instrument-specific credit risk** is recognized in OCI. The remainder goes to net income. There is **no accounting mismatch exception**. A key difference from IFRS is that if the liability is **settled before maturity**, the cumulative own-credit amount in AOCI is **reclassified to net income**.

#### Items outside the OCI model

- **Held-for-trading liabilities and derivative liabilities** (not designated): the effect of own credit (often called debit valuation adjustment, DVA, for derivatives) stays in profit or loss under both frameworks.
- **Amortized-cost liabilities**: own credit changes are not recognized at all, though fair value disclosures reflect them.

### Measuring the Credit Risk Component

#### IFRS 9 default method (B5.7.16–B5.7.20)

The default approach attributes to credit risk the portion of the fair value change that is **not due to changes in observable (benchmark) market rates**. One acceptable procedure is:

1. At the start of the period, compute the liability's internal rate of return $r_0$ from its observed fair value and its contractual cash flows.
2. Subtract the benchmark rate $b_0$ (for example the swap rate for the same tenor) to obtain the **instrument-specific spread**:

$$s_0 = r_0 - b_0$$

3. At the end of the period, discount the remaining contractual cash flows at the end-of-period benchmark rate plus the *starting* spread:

$$PV_1 = \sum_{t} \frac{CF_t}{(1 + b_1 + s_0)^t}$$

4. The credit-risk portion of the change is the difference between that present value and the observed fair value $FV_1$. For a liability, a positive result is a gain:

$$\text{Credit gain} = PV_1 - FV_1$$

The remaining change, taken from the rolled-forward fair value (unchanged conditions) to $PV_1$, is the market-risk portion presented in profit or loss.

If the default method does not faithfully represent the credit-risk change, for example for unit-linked liabilities or where other factors dominate, the entity must use an alternative method. Under the default construction, the "credit" portion captures any instrument-specific spread, so liquidity-related premia may be bundled in [Inference].

#### Duration approximation

A quick reasonableness check for forensic review:

$$\Delta FV_{credit} \approx -D_{mod} \cdot FV \cdot \Delta s$$

This ignores convexity, so it differs from the exact result for large spread moves.

#### Typical own credit spread inputs

- Own CDS spreads (observable but possibly illiquid)
- Spreads on the entity's own quoted bonds, relative to benchmark
- Proxy CDS curves or comparable-issuer curves when own market data is absent
- Internal funding-transfer-pricing curves (more subjective, often Level 3 under the fair value hierarchy)

### Worked Calculation

**Example**

An entity issues, on 1 January 20X1, a 3-year bond with face value $1,000,000 and an annual 5% coupon paid on 31 December. The bond is issued at par and designated at FVTPL. Facts:

- Benchmark rate at issue $b_0 = 3.00\%$, so $r_0 = 5.00\%$ and $s_0 = 2.00\%$.
- On 31 December 20X1, after paying the first coupon, the benchmark rate is $b_1 = 4.00\%$ and the market-implied spread is $s_1 = 3.50\%$. Fair value is observed by discounting remaining cash flows at 7.50%.
- Remaining cash flows: $50,000 (20X2) and $1,050,000 (20X3).

Derivation:

- Rolled-forward fair value under unchanged conditions: $1,000,000.
- Observed $FV_1$ at 7.50%: $955,110.87.
- $PV_1$ at $b_1 + s_0 = 6.00\%$: $981,666.07.
- Market-risk gain (profit or loss): $1,000,000.00 − $981,666.07 = $18,333.93.
- Own credit gain (OCI): $981,666.07 − $955,110.87 = $26,555.20.
- Total liability reduction: $44,889.13.

Duration check: $D_{mod} \approx 1.84$, $\Delta s = 1.50\%$, base $981,666 gives about $27,115 versus the exact $26,555. The difference is attributable to convexity.

Journal entry (IFRS 9, ignoring tax and the coupon, which is booked as interest or within net fair value results according to policy):

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Financial liability at FVTPL | 44,889.13 |  |
| OCI: own credit reserve |  | 26,555.20 |
| Profit or loss: net gain on designated liabilities |  | 18,333.93 |

Early settlement contrast: if the bond is repurchased on 31 December 20X1 at its fair value of $955,110.87, the carrying amount equals the price, so no further profit or loss arises at derecognition.

- **IFRS 9**: the $26,555.20 stays in equity and is not recycled (a transfer within equity is permitted).
- **US GAAP (ASC 825-10)**: the $26,555.20 in AOCI is reclassified to net income on settlement.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 210" width="640" height="210" role="img">
<title>Split of Fair Value Gain on Designated Liability (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold">Split of Fair Value Gain on Designated Liability (svg_diagram)</text>
<text x="320" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Total reduction in liability: 44,889.13</text>
<rect x="60" y="64" width="212" height="44" fill="#93c5fd" stroke="#1f2937" />
<rect x="272" y="64" width="308" height="44" fill="#fcd34d" stroke="#1f2937" />
<text x="166" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">18,333.93</text>
<text x="426" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">26,555.20</text>
<line x1="166" y1="108" x2="166" y2="140" stroke="#1f2937" />
<line x1="426" y1="108" x2="426" y2="140" stroke="#1f2937" />
<text x="166" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Market (benchmark) risk</text>
<text x="166" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Profit or loss</text>
<text x="426" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Own credit risk</text>
<text x="426" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">OCI (no recycling under IFRS 9)</text>
</svg>

**Python reproduction (illustrative)**

```python
from typing import List, Tuple

CashFlows = List[Tuple[float, float]]  # (time in years, amount)

def pv(cfs: CashFlows, rate: float) -> float:
    return sum(amount / (1 + rate) ** t for t, amount in cfs)

def solve_rate(cfs: CashFlows, target_pv: float,
               lo: float = -0.5, hi: float = 1.0, tol: float = 1e-12) -> float:
    # Bisection: PV decreases as the rate increases
    for _ in range(200):
        mid = (lo + hi) / 2
        if pv(cfs, mid) > target_pv:
            lo = mid
        else:
            hi = mid
        if hi - lo < tol:
            break
    return (lo + hi) / 2

# Inputs
cfs_start = [(1, 50_000), (2, 50_000), (3, 1_050_000)]
fv_start, bench_start = 1_000_000.0, 0.03
cfs_end = [(1, 50_000), (2, 1_050_000)]
bench_end = 0.04
fv_end = pv(cfs_end, 0.075)          # stands in for the observed market price

r0 = solve_rate(cfs_start, fv_start)
s0 = r0 - bench_start
pv_end_orig_spread = pv(cfs_end, bench_end + s0)
fv_end_unchanged = pv(cfs_end, r0)   # roll-forward under unchanged conditions

market_gain = fv_end_unchanged - pv_end_orig_spread
credit_gain = pv_end_orig_spread - fv_end

print(f"Initial IRR (r0): {r0:.4%}")
print(f"Instrument-specific spread (s0): {s0:.4%}")
print(f"Observed FV at end: {fv_end:,.2f}")
print(f"PV at end using benchmark_end + s0: {pv_end_orig_spread:,.2f}")
print(f"Gain from market risk (P&L): {market_gain:,.2f}")
print(f"Gain from own credit risk (OCI): {credit_gain:,.2f}")
print(f"Total: {market_gain + credit_gain:,.2f}")
```

**Output**

```text
Initial IRR (r0): 5.0000%
Instrument-specific spread (s0): 2.0000%
Observed FV at end: 955,110.87
PV at end using benchmark_end + s0: 981,666.07
Gain from market risk (P&L): 18,333.93
Gain from own credit risk (OCI): 26,555.20
Total: 44,889.13
```

Behavior may vary by environment and floating-point precision, so the last cent can differ. The method shown is one acceptable implementation of the IFRS 9 default approach. Production valuation requires accurate day counts, curve construction, embedded options, and entity-specific policy.

### IFRS and US GAAP Comparison

| Dimension | IFRS 9 | US GAAP (ASC 825-10) |
| --- | --- | --- |
| Eligibility for assets | Only if it eliminates or significantly reduces an accounting mismatch | Broad election, no mismatch needed |
| Eligibility for liabilities | Mismatch, fair-value-managed group, or hybrid (4.3.5) | Broad election, with listed exclusions |
| Timing | Initial recognition only (except para 6.7) | Initial recognition or defined election dates |
| Own credit presentation | OCI for credit-risk portion | OCI for instrument-specific credit risk |
| Mismatch exception | Yes: all in profit or loss if OCI creates or enlarges a mismatch | None |
| Recycling of own credit | Not recycled; transfer within equity permitted | Reclassified to net income on settlement before maturity |
| Derivative and trading liabilities | Own credit stays in profit or loss | Own credit (DVA) stays in net income |
| Fair value basis | IFRS 13: non-performance risk | ASC 820: non-performance risk |

### Regulatory Capital Interaction

Own credit gains and losses are generally not considered a reliable source of loss-absorbing capital. The Basel III framework requires banks to **derecognize from Common Equity Tier 1 (CET1)** unrealised gains and losses on fair-valued liabilities that result from changes in the bank's own credit risk. The EU Capital Requirements Regulation (Article 33) contains a similar prudential filter, and also covers DVA on derivative liabilities. The filter means that accounting profit and regulatory capital move differently when a bank's own spread changes.

### Disclosure Requirements

**IFRS 7 (paras 9–11, with 10A)** requires, for designated liabilities:

- Cumulative change in fair value attributable to own credit risk
- Difference between carrying amount and the amount contractually payable at maturity
- Transfers of cumulative gains or losses within equity, with reasons
- Amounts in OCI realised on derecognition
- Methods used to determine own credit effects, and reasons if the entity believes the disclosure does not faithfully represent them

For designated loans or receivables, the disclosures also cover the maximum credit exposure, mitigation by credit derivatives, and the credit-attributable fair value change.

**ASC 825-10-50** requires the reasons for FVO elections, the effect on earnings and OCI, the difference between fair value and contractual principal for liabilities, and information about the method used to measure instrument-specific credit risk.

### Forensic Accounting Perspective

Because own credit effects are estimate-driven, counterintuitive, and large during stress, they attract manipulation and misstatement. [Inference: the patterns below are risk indicators, not proof of intent.]

| Red flag | Why it matters | Test or procedure |
| --- | --- | --- |
| Elections of FVO shortly before expected credit deterioration | May be opportunistic timing to capture gains (more feasible under US GAAP, where no mismatch criterion applies) | Compare election date to trade date, credit events, and internal risk reports |
| Backdated or thin designation documentation | IFRS designation must occur at initial recognition and is irrevocable | Inspect timestamps, approvals, and metadata of designation memos |
| Own credit spreads from unobservable inputs (Level 3) | Management judgment drives the OCI versus profit or loss split | Benchmark against own CDS, own bond yields, and peer curves |
| Gains growing as the entity weakens | May mask underlying deterioration in earnings | Reconcile OCI own credit movement to CDS changes (see formula below) |
| Method changes in credit-risk isolation | Can shift amounts between OCI and profit or loss | Compare methodology year over year and review change approvals |
| Misuse of the mismatch exception | Moves own credit between OCI and profit or loss for presentation effect | Test whether a true offsetting P&L relationship existed at inception |
| Inconsistent spreads across FVO liabilities and derivative DVA | Suggests selective or arbitrary curve use | Compare curves across valuation systems |
| Gains from repurchases at a discount | Realised, but after prior unrealised OCI recognition (IFRS: no recycling) | Trace OCI reserve to P&L and equity transfers |
| Missing or boilerplate disclosures | Obscures magnitude and method | Check IFRS 7 and ASC 825 disclosure checklists |

**Data analytics test.** For each period, estimate expected own credit OCI as $-D_{mod}\cdot FV\cdot\Delta s$ using a market-observed spread change, then compare with the reported OCI. Large unexplained residuals, especially in one direction, warrant inquiry.

Relevant auditing standards include ISA 540 (Revised) on accounting estimates and PCAOB AS 2501 and AS 2502 on estimates and fair value measurements.

### Common Pitfalls

- Treating the FVO as available after initial recognition (IFRS).
- Applying the OCI model to derivative or trading liabilities that are not designated.
- Recycling own credit to profit or loss under IFRS 9 on derecognition (it is not permitted).
- Reassessing the mismatch exception after initial recognition.
- Ignoring the settlement-before-maturity recycling required by US GAAP.
- Using benchmark rate changes that are inconsistent with the cash flows' tenor.
- Confusing own credit risk (liability side) with expected credit loss on assets.

**Key Points**

- The FVO permits FVTPL measurement of instruments that would otherwise be at amortized cost or FVOCI. IFRS 9 restricts it to mismatch elimination, fair-value-managed groups, and hybrids; US GAAP permits a broad, irrevocable instrument-level election.
- A liability's fair value includes the issuer's own credit risk, so deteriorating credit creates accounting gains and improving credit creates accounting losses.
- For designated liabilities, IFRS 9 and US GAAP present the own credit portion in OCI. IFRS 9 prohibits recycling, while US GAAP recycles on settlement before maturity.
- IFRS 9 reverts the whole fair value change to profit or loss if OCI presentation creates or enlarges a mismatch, assessed at initial recognition.
- The default IFRS 9 method isolates credit risk by holding the instrument-specific spread constant at the start-of-period level and updating the benchmark rate.
- Regulatory regimes (Basel III, EU CRR) filter own credit gains and losses out of CET1.
- Forensic risk centres on election timing, Level 3 spread inputs, method consistency, misuse of the mismatch exception, and disclosure quality.

**Conclusion**

The Fair Value Option and own credit risk rules attempt to balance faithful representation of a liability's market value against the reporting paradox of profiting from one's own deterioration. Understanding the eligibility criteria, the OCI-versus-profit-or-loss split, the measurement mechanics, and the IFRS and US GAAP differences enables accurate reporting, and also supports the skeptical review of elections, valuation inputs, and disclosures that forensic work requires.

**Related Topics**

- IFRS 13 and ASC 820 fair value hierarchy and non-performance risk
- Debit valuation adjustment (DVA) and credit valuation adjustment (CVA) for derivatives
- Embedded derivative bifurcation and hybrid instrument classification
- Hedge accounting versus fair value designation as alternatives for managing mismatches
- Credit exposure designation at FVTPL (IFRS 9, para 6.7)
- Prudential filters and CET1 treatment of fair value reserves
- Audit of fair value estimates (ISA 540 Revised, PCAOB AS 2502)
- Earnings management through fair value elections and valuation inputs
- Debt extinguishment and repurchase accounting