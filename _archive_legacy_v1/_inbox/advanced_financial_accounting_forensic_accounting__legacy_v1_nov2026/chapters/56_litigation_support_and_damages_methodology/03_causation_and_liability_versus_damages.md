## Causation and Liability versus Damages


### Overview

Every civil claim that reaches a forensic accountant rests on three analytically separate questions: **liability** (did the defendant commit a legally cognizable wrong?), **causation** (did that wrong produce the harm claimed?), and **damages** (what is the harm worth in money?). Forensic accountants and damages experts work mostly on the third question, but the quality of their work depends on how the first two are framed. A flawless calculation of the wrong loss is inadmissible or worthless.

The ordering is logical, not always chronological. Liability and causation determine *whether* and *how much of* a loss is recoverable. Damages quantification determines *how large* the recoverable loss is. Experts usually model damages under stated assumptions about liability and causation, because the trier of fact (judge, jury, or arbitral tribunal) decides those issues, not the accountant.

**Key Points**

- Liability, causation, and damages are distinct elements with distinct evidence, standards, and decision-makers.
- Damages are conditional: they exist only to the extent liability and causation are found.
- Causation links the wrongful act to the specific loss claimed, so it determines which dollars belong in the damages model.
- A damages model must be consistent with the plaintiff's theory of liability (a "fit" requirement).
- The forensic accountant typically *assumes* liability but may perform *economic* causation analysis, such as isolating effects, tracing funds, or running event studies.
- Legal standards, burdens, and recoverable elements vary by jurisdiction and claim type. Counsel determines governing law, and this material is not legal advice.

### The Three Elements

#### Liability

Liability is the legal determination that the defendant breached a duty, obligation, or statute and is answerable for the consequences. It is a question of law applied to fact, decided by the trier of fact.

| Claim Type | Typical Liability Elements | Forensic Accounting Contribution to Liability Facts |
| --- | --- | --- |
| Breach of contract | Valid contract, performance or excuse, breach | Contract-compliance testing, tracing of deliveries and payments, revenue recognition facts |
| Fraud / misrepresentation | False statement, materiality, scienter, reliance | Reconstructing true financial results versus reported, identifying GAAP departures, quantifying materiality |
| Securities fraud (Rule 10b-5) | Material misstatement or omission, scienter, connection to purchase or sale, reliance, economic loss, loss causation | Restatement analysis, materiality quantification, identifying what was concealed |
| Professional negligence (e.g., audit) | Duty, breach of the standard of care, causation, damages | Comparison of work performed with professional standards (GAAS/PCAOB standards), identifying red flags |
| Breach of fiduciary duty / misappropriation | Fiduciary relationship, breach, self-dealing | Related-party and disbursement analysis, lifestyle and net-worth analysis |
| Antitrust | Violation (e.g., price fixing), antitrust injury | Market and cost analysis supporting the existence of the conduct |
| IP infringement | Valid right, infringing use | Product-sales tracing, apportionment of infringing features |

**Boundary rule:** an accountant may document accounting facts that bear on liability (a GAAP departure, a control failure, a diverted payment). Statements such as "the defendant was negligent" or "the defendant breached the contract" are legal conclusions that courts frequently restrict or exclude.

#### Causation

Causation asks whether the wrongful conduct is connected to the claimed harm. It has several layers.

| Layer | Question | Origin and Illustration |
| --- | --- | --- |
| Factual (but-for) causation | Would the harm have occurred absent the wrongful act? | Core test for most claims; the "but-for world" is the counterfactual |
| Proximate (legal) causation | Was the harm a foreseeable, sufficiently direct result? | Foreseeability limits in contract damages follow *Hadley v. Baxendale* (1854) and Restatement (Second) of Contracts §351 |
| Transaction causation (securities) | Would the plaintiff have transacted but for the misrepresentation? | Closely tied to reliance, often addressed via the fraud-on-the-market presumption (*Basic v. Levinson*, 1988) |
| Loss causation (securities) | Did the misrepresentation, not other factors, cause the economic loss? | *Dura Pharmaceuticals v. Broudo* (2005); 15 U.S.C. §78u-4(b)(4) |
| Antitrust injury / impact | Is the injury of the type the antitrust laws protect against and caused by the violation? | *Brunswick Corp. v. Pueblo Bowl-O-Mat* (1977) |
| Intervening / superseding cause | Did an independent event break the causal chain? | Defense argument; fact-intensive |

**Economic causation analysis** is where forensic accountants add the most value. The task is to separate the effect of the alleged wrong from every other factor that moved the plaintiff's results, such as market trends, competitor actions, management decisions, regulation, and macroeconomic shocks.

| Method | Logic | Typical Use | Key Risk |
| --- | --- | --- | --- |
| Before-and-after | Compare performance before and after the wrongful act | Lost profits, contract breach | Ignores concurrent unrelated changes |
| Yardstick / benchmark | Compare with an unaffected comparable firm, market, or index | Lost profits, antitrust | Comparability of the benchmark |
| Market-share | But-for share multiplied by market size | Antitrust, IP | Assumes stable share absent the conduct |
| Multiple regression | Estimate the effect of a conduct variable controlling for other drivers | Overcharge, discrimination, pricing | Omitted variables, model specification |
| Difference-in-differences | Treated versus control group, pre versus post | Many claim types | Parallel-trends assumption |
| Event study | Abnormal price reaction to disclosure events | Securities loss causation | Confounding news, thin trading |
| Tracing | Follow funds or assets from source to destination | Fraud, misappropriation, asset recovery | Commingling, choice of tracing convention |
| But-for forecast | Project performance absent the wrong using plans and market data | New or unproven businesses | Forecast reliability, speculation |

Two formulas recur in this work. The first is the **difference-in-differences** estimator:

$$\hat{\delta} = \left(\bar{Y}_{T,post} - \bar{Y}_{T,pre}\right) - \left(\bar{Y}_{C,post} - \bar{Y}_{C,pre}\right)$$

where $T$ is the affected (treated) unit, $C$ is the control unit, and $\hat{\delta}$ estimates the effect attributable to the conduct.

The second is the **event study** market model:

$$R_{i,t} = \alpha_i + \beta_i R_{m,t} + \varepsilon_{i,t}, \qquad AR_{i,t} = R_{i,t} - \left(\hat{\alpha}_i + \hat{\beta}_i R_{m,t}\right)$$

The test statistic is $t = AR_{i,t} / \hat{\sigma}_{\varepsilon}$. An abnormal return that is statistically significant on a disclosure date is evidence of price impact, though it does not by itself prove the cause was the alleged fraud when other news arrived that day.

**Concurrent causes and apportionment.** When both wrongful and non-wrongful factors contribute to a loss, the damages analysis must either apportion the loss or explain why apportionment is unnecessary. Common apportionment bases include:

- **Time:** isolating the period affected by the conduct.
- **Segment:** product, customer, or geography unaffected by the conduct.
- **Statistical:** regression coefficients attributing variance to the conduct.
- **Component:** in IP cases, the incremental value of the infringing feature versus the whole product.

Whether a plaintiff must apportion, or the defendant must prove another cause, varies by jurisdiction and claim.

#### Damages

Damages are the monetary measure of recoverable harm. In civil cases the dominant objective is **compensatory**: to place the plaintiff in the position it would have occupied but for the wrong.

| Measure | Objective | Typical Claims |
| --- | --- | --- |
| Expectation (benefit of the bargain) | Plaintiff's position had the contract been performed | Contract breach, lost profits |
| Reliance | Costs incurred in reliance on the promise | Contract (alternative to expectation), promissory estoppel |
| Restitution / disgorgement / unjust enrichment | Defendant's gain rather than plaintiff's loss | Fiduciary breach, IP, regulatory enforcement |
| Out-of-pocket / inflation-based | Price paid versus true value, or inflation embedded in price | Securities fraud |
| Reasonable royalty | Hypothetical license fee (e.g., *Georgia-Pacific* factors) | Patent infringement |
| Overcharge | Price paid minus but-for competitive price, times volume | Antitrust |
| Lost earnings / economic loss | Wages and benefits, past and future | Employment, personal injury, wrongful death |
| Diminution in business value | But-for value minus actual value | Business torts, destroyed or impaired businesses |
| Direct loss and recovery costs | Misappropriated amounts net of recoveries and offsets | Embezzlement, fraud |

**Fact versus amount.** Courts commonly distinguish the *fact* of damage (which must be established with reasonable certainty) from the *amount* (which may be a reasonable approximation, particularly where the defendant's wrong created the uncertainty). Leading authorities include *Story Parchment Co. v. Paterson Parchment Paper Co.* (1931) and *Bigelow v. RKO Radio Pictures* (1946). Lost-profit claims for new or unproven ventures face the heaviest scrutiny.

**Lost profits mechanics.** The standard construction is:

$$\text{Lost Profits} = \left(R^{BF} - R^{A}\right) - \left(C^{BF}_{inc} - C^{A}_{inc}\right)$$

where $R^{BF}$ is but-for revenue, $R^{A}$ is actual revenue, and the cost terms capture only *incremental* (avoided or avoidable) costs. Fixed costs that continued regardless of the wrong are not deducted. Mitigation earnings are already reflected in actual results.

**Time value, interest, and taxes.**

- Past losses are usually accumulated forward to the valuation (judgment) date with prejudgment interest. The rate is set by statute, contract, or court discretion.
- Future losses are discounted to present value at a rate matching the risk of the lost cash flows:

$$PV = \sum_{t=1}^{T} \frac{CF_t}{(1+r)^t}$$

- Tax treatment (pre-tax versus after-tax damages) depends on jurisdiction and on how the award will be taxed. State the assumption explicitly.
- Claiming both lost profits in perpetuity and diminution in business value usually double counts the same stream.

**Limiting doctrines** that reduce or cap damages independently of how much loss occurred:

- **Mitigation / avoidable consequences:** the plaintiff must take reasonable steps to limit loss. The defendant typically bears the burden of proving failure to mitigate.
- **Foreseeability:** contract damages are limited to losses within the parties' reasonable contemplation (*Hadley*; UCC §2-715 for consequential damages in sales).
- **Contractual limitations:** liability caps, consequential-damages waivers, and liquidated damages can govern the maximum or the method.
- **Statutory caps:** for example, the 90-day lookback cap on securities damages under 15 U.S.C. §78u-4(e).
- **Collateral source rule:** many jurisdictions do not reduce damages for insurance or other third-party compensation, though subrogation may apply.
- **Offsets and credits:** value received by the plaintiff, recoveries, and settlements with other parties.

### How the Three Elements Fit Together

| Dimension | Liability | Causation | Damages |
| --- | --- | --- | --- |
| Core question | Was there a legally actionable wrong? | Did the wrong cause this harm? | How much is the recoverable harm? |
| Decider | Trier of fact applying law | Trier of fact, informed by expert analysis | Trier of fact, informed by expert quantification |
| Typical standard of proof | Preponderance (civil) | Preponderance | Fact: reasonable certainty; amount: reasonable approximation |
| Dominant discipline | Law, accounting and auditing standards | Economics, statistics, tracing | Valuation, financial analysis |
| Primary forensic output | Accounting facts, standards comparison | Isolation of effects, apportionment factors | Dollar estimate or range |
| Consequence of failure | No recovery | No recovery for unlinked losses | Reduced or speculative award |

```mermaid
flowchart TD
    A["Alleged wrongful act"] --> B{"Liability established?"}
    B -- "No" --> X["No recovery: damages not reached"]
    B -- "Yes" --> C{"Causation of the claimed harm?"}
    C -- "No" --> X
    C -- "Partly" --> D["Apportion harm: wrongful vs. unrelated factors"]
    C -- "Yes" --> E["Quantify but-for damages"]
    D --> E
    E --> F["Adjust: mitigation, offsets, caps, discounting, interest"]
    F --> G["Damages award or range"]
```

**The causation factor in the damages formula.** Causation can be written explicitly into the quantification. Let $\Delta\pi_t = \pi_t^{BF} - \pi_t^{A}$ be the but-for minus actual profit in period $t$, let $\phi_t \in [0,1]$ be the share of that shortfall attributable to the wrongful conduct, let $V$ be the valuation date, $i$ the prejudgment interest rate, and $r$ the discount rate:

$$D = \sum_{t \le V} \phi_t \, \Delta\pi_t \, (1+i)^{V-t} \; + \; \sum_{t > V} \phi_t \, \Delta\pi_t \, (1+r)^{-(t-V)}$$

This shows why causation and damages cannot be cleanly separated in practice. A weak causation analysis drives $\phi_t$ toward zero, while an overstated $\phi_t$ inflates damages without any change in the arithmetic.

**Model fit.** The damages model must measure only harm consistent with the liability theory. In *Comcast Corp. v. Behrend* (2013), the Supreme Court held that a class-wide damages model must be consistent with the plaintiff's theory of liability. A model that captures losses from theories the court has rejected does not show that damages are measurable on a class-wide basis.

**Bifurcation.** Courts sometimes split trials into a liability phase and a damages phase. Experts may then be asked to prepare damages under alternative liability findings, so the model needs to be modular.

### Role and Boundaries of the Forensic Accountant

| Appropriate | Generally Inappropriate |
| --- | --- |
| Quantifying losses under stated assumptions | Opining that the defendant is legally liable |
| Performing economic or statistical analysis isolating effects of the conduct | Opining on legal causation or intent (scienter) |
| Presenting alternative damages scenarios tied to alternative findings | Advocating a single number untethered from the record |
| Documenting accounting facts (GAAP departures, tracing results) | Stating legal conclusions in the expert report |
| Testing alternative explanations for the loss | Ignoring obvious competing causes |

**Admissibility.** In U.S. federal courts, Federal Rule of Evidence 702 (amended effective December 1, 2023) requires the proponent to show that it is more likely than not that the expert's testimony rests on sufficient facts, uses reliable methods, and reflects a reliable application of those methods to the facts. Relevant authorities include *Daubert v. Merrell Dow* (1993), *General Electric v. Joiner* (1997, rejecting opinions connected to data only by the expert's say-so), and *Kumho Tire v. Carmichael* (1999, extending the gatekeeping role to non-scientific experts). Damages opinions are commonly challenged for failing to account for alternative causes, relying on unsupported assumptions, or not matching the liability theory. Outcomes vary by court and facts.

**Professional standards.** Forensic accountants following AICPA standards (the Statement on Standards for Forensic Services and related consulting and valuation standards) must observe objectivity, sufficient relevant data, and documentation requirements. Verify the currently effective versions for the engagement.

**Standard assumption language (template).**

> I have been asked to assume, for purposes of my analysis only, that Defendant is liable and that the alleged conduct caused the losses claimed. I express no opinion on liability or legal causation. Where I performed economic analysis to isolate the effects of the alleged conduct from other factors, I describe those procedures and results in [section reference].

**Expert report content.** In U.S. federal civil litigation, Federal Rule of Civil Procedure 26(a)(2)(B) requires a written report containing a complete statement of opinions and their basis, the facts or data considered, exhibits, qualifications, a list of prior testimony, and compensation.

### Engagement Workflow

1. **Scope the engagement.** Confirm the claims, the parties, the date of the alleged wrongful act, and whether the assignment includes any causation analysis beyond quantification.
2. **Identify the theory of liability.** Obtain counsel's statement of the elements and the specific acts alleged, so the damages model fits.
3. **Define the damages period.** Set the start (first effect of the wrong), the end (cessation of effect or a cut-off), and the valuation date.
4. **Build a factual timeline.** Align the wrongful acts with financial results, disclosures, and unrelated events.
5. **Construct the but-for scenario.** Select the baseline period, forecasting drivers, benchmark, or control group, and document why they represent the world without the wrong.
6. **Test alternative causes.** Identify and analyze other explanations (market, competitors, management decisions, plaintiff's own conduct, regulation, supply shocks).
7. **Quantify.** Compute lost revenue, deduct avoided costs, apply causation or apportionment factors, and add other recoverable amounts.
8. **Adjust.** Reflect mitigation, offsets, caps, taxes, prejudgment interest, and discounting.
9. **Test sensitivity.** Vary key assumptions and present results under alternative findings of fact.
10. **Document and report.** Preserve workpapers, data sources, and assumptions, and prepare the report in line with professional standards and procedural rules.

**Common data sources:** general ledger and subledgers, financial statements, budgets and forecasts, contracts, bank records, sales and cost data, industry and market data, trading data, and deposition testimony.

### Worked Examples

#### Example 1: Breach of a Supply Contract (Lost Profits)

**Example**

Alder Manufacturing alleges that its supplier delivered nonconforming components throughout 2024, damaging its sales. Assume liability is established for purposes of the analysis. The facts:

- 2023 revenue: $20.0M. Variable costs are 55% of revenue, so the incremental (contribution) margin is 45%.
- Industry benchmark growth for 2024: +4% (yardstick).
- Actual 2024 revenue: $16.4M.
- A customer, Gamma, left in 2024 because of its own plant relocation, which the evidence shows was unrelated to the defects: $1.1M of 2024 revenue.
- Direct costs caused by the defects (rework, warranty, expedited freight): $0.35M + $0.12M = $0.47M.
- Expected lost revenue from lingering reputational effects: $2.0M in 2025 and $0.8M in 2026.
- Discount rate 12%, valuation date December 31, 2024, with year-end cash flows (simplifying assumption).

**Step 1: Total revenue shortfall.** But-for revenue is $20.0 \times 1.04 = 20.8$ ($M). Shortfall is $20.8 - 16.4 = 4.4$ ($M).

**Step 2: Causation filter.** Removing the unrelated Gamma loss leaves $3.3M attributable to the breach.

**Step 3: Past damages.** Lost contribution margin is $3.3 \times 0.45 = 1.485$ ($M). Adding $0.47M of direct costs gives $1.955M.

**Step 4: Future damages.** Lost margin is $0.90M in 2025 and $0.36M in 2026. Discounted:

$$PV = \frac{0.90}{1.12} + \frac{0.36}{1.12^{2}} \approx 0.8036 + 0.2870 = 1.0906 \text{ (\$M)}$$

**Step 5: Total.** Approximately $3.05M.

The revenue bridge below shows where causation, rather than arithmetic, decides the number.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 380" width="680" role="img" aria-labelledby="bridgeTitle">
<title id="bridgeTitle">Revenue Bridge (svg_diagram)</title>
<text x="340" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Revenue Bridge: But-For to Actual, USD millions (svg_diagram)</text>
<line x1="40" y1="300" x2="640" y2="300" stroke="currentColor" stroke-width="1" />
<rect x="60" y="92" width="100" height="208" fill="#4C78A8" stroke="currentColor" />
<rect x="200" y="92" width="100" height="11" fill="#9E9E9E" stroke="currentColor" />
<rect x="340" y="103" width="100" height="33" fill="#E45756" stroke="currentColor" />
<rect x="480" y="136" width="100" height="164" fill="#54A24B" stroke="currentColor" />
<line x1="160" y1="92" x2="200" y2="92" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="300" y1="103" x2="340" y2="103" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="440" y1="136" x2="480" y2="136" stroke="currentColor" stroke-dasharray="4 3" />
<text x="110" y="82" text-anchor="middle" font-size="14" fill="currentColor">20.8</text>
<text x="250" y="82" text-anchor="middle" font-size="14" fill="currentColor">-1.1</text>
<text x="390" y="95" text-anchor="middle" font-size="14" fill="currentColor">-3.3</text>
<text x="530" y="128" text-anchor="middle" font-size="14" fill="currentColor">16.4</text>
<text x="110" y="322" text-anchor="middle" font-size="12" fill="currentColor">But-for revenue</text>
<text x="110" y="338" text-anchor="middle" font-size="12" fill="currentColor">(2023 x 1.04)</text>
<text x="250" y="322" text-anchor="middle" font-size="12" fill="currentColor">Unrelated cause</text>
<text x="250" y="338" text-anchor="middle" font-size="12" fill="currentColor">(customer Gamma)</text>
<text x="390" y="322" text-anchor="middle" font-size="12" fill="currentColor">Breach-attributable</text>
<text x="390" y="338" text-anchor="middle" font-size="12" fill="currentColor">shortfall</text>
<text x="530" y="322" text-anchor="middle" font-size="12" fill="currentColor">Actual revenue</text>
<text x="530" y="338" text-anchor="middle" font-size="12" fill="currentColor">(2024)</text>
<text x="340" y="366" text-anchor="middle" font-size="12" fill="currentColor">Only the breach-attributable bar supports the lost-profit claim.</text>
</svg>

The same model in code, including alternative causation findings:

```python
def damages(growth, other_cause_loss, margin=0.45, extra_costs=470_000, r=0.12,
            base_rev=20_000_000, actual_rev=16_400_000,
            future_lost_rev=(2_000_000, 800_000)):
    but_for = base_rev * (1 + growth)
    shortfall = but_for - actual_rev
    attributable = shortfall - other_cause_loss          # causation filter
    past = attributable * margin + extra_costs           # incremental margin + direct costs
    future_pv = sum(lr * margin / (1 + r) ** t
                    for t, lr in enumerate(future_lost_rev, start=1))
    return attributable, past, future_pv, past + future_pv

scenarios = {
    "A": (0.04, 1_100_000),  # base: 4% benchmark, Gamma loss unrelated
    "B": (0.04, 0),          # Gamma loss also attributed to the breach
    "C": (0.00, 1_100_000),  # flat benchmark, Gamma loss unrelated
}

for label, (g, other) in scenarios.items():
    a, p, f, t = damages(g, other)
    print(f"{label}: attributable={a:,.0f}; past={p:,.0f}; future_pv={f:,.0f}; total={t:,.0f}")
```

**Output**

```text
A: attributable=3,300,000; past=1,955,000; future_pv=1,090,561; total=3,045,561
B: attributable=4,400,000; past=2,450,000; future_pv=1,090,561; total=3,540,561
C: attributable=2,500,000; past=1,595,000; future_pv=1,090,561; total=2,685,561
```

Whether the $1.1M Gamma loss is attributed to the breach moves damages by $495,000 ($1.1\text{M} \times 45\%$). The choice of benchmark growth rate moves damages by roughly $360,000. Neither is an accounting calculation. Both are causation judgments that should be explicitly supported and tested. The model also treats the future lost revenue and the direct costs as fully attributable ($\phi_t = 1$), which would need its own support in practice.

#### Example 2: Securities Fraud (Loss Causation and Statutory Cap)

**Example**

A company's stock fell from $50.00 to $42.00 on a corrective disclosure. Analysis shows:

- Expected decline from market and industry movement (market model): $1.00.
- Abnormal decline: $7.00.
- Unrelated information released the same day (separately identified guidance reduction), judged to explain $1.00 of the abnormal decline.
- Fraud-related price impact (inflation per share): $6.00. This disaggregation involves judgment and should be disclosed with its basis.
- Shares purchased at an average of $50.00 and held through the disclosure: 1,000,000.
- Mean trading price during the 90 days after the corrective disclosure: $44.50.

**Calculation**

The out-of-pocket inflation measure gives $6.00 per share, or $6.0M. The PSLRA 90-day lookback (15 U.S.C. §78u-4(e)) caps per-share damages at purchase price minus the 90-day mean trading price:

$$\min\left(6.00,\; 50.00 - 44.50\right) = 5.50$$

Damages are therefore $5.50 × 1,000,000 = $5.5M. The cap binds because the stock partly recovered after the disclosure. This example is simplified. Actual class-wide computations model trading patterns, in-and-out traders, and multiple disclosure dates, and treatment varies by case.

#### Example 3: Employee Embezzlement (Tracing and Offsets)

**Example**

An accounts-payable clerk created a fictitious vendor and caused 18 monthly payments of $42,000.

- Total payments to the fictitious vendor: $18 \times 42{,}000 = 756{,}000$.
- Investigation finds $30,000 of these payments relate to goods genuinely delivered to the company (value received, so not a loss).
- Bank clawbacks recovered $48,000.
- Investigation costs: $65,000 (recoverability depends on the claim and jurisdiction).

**Calculation**

Liability rests on fraud or conversion. Causation is established by tracing each payment through the vendor's bank account to accounts controlled by the clerk. Because the company would not have made these payments but for the scheme, the payments are caused by the wrong, except where real value was received.

$$\text{Net loss} = 756{,}000 - 30{,}000 - 48{,}000 = 678{,}000$$

Adding recoverable investigation costs gives $743,000. A fidelity-bond payment received by the company would normally be handled under the collateral source rule or subrogation principles, which vary by jurisdiction, and is not netted here.

### Common Errors and Remedies

| Error | Consequence | Remedy |
| --- | --- | --- |
| Treating the entire decline as caused by the wrong | Overstated damages, exclusion risk | Isolate unrelated causes; apply apportionment |
| Deducting no avoided costs | Gross rather than net losses | Perform an incremental cost analysis |
| Mismatch between the model and the liability theory | Model rejected for lack of fit | Confirm the theory and elements with counsel before modeling |
| Unsupported but-for assumptions | Speculative damages | Anchor to contemporaneous plans, benchmarks, and data |
| Double counting (lost profits plus lost business value) | Overlapping recovery | Choose one consistent measure or reconcile explicitly |
| Ignoring mitigation | Overstated loss | Document actual mitigation and reasonable alternatives |
| Using hindsight inconsistently | Challenges to reliability | Apply a consistent, disclosed approach (jurisdictions differ on hindsight data) |
| Drawing legal conclusions in the report | Testimony limited or excluded | Use assumption language and limit opinions to financial analysis |
| Confusing correlation with causation | Weak or reversible findings | Test with controls, alternative explanations, and robustness checks |
| Failing to present alternatives | Binary exposure if findings differ | Provide scenario-based damages tied to alternative findings |

### Specialized Contexts

- **Professional liability (audit):** The plaintiff must connect the audit failure to the loss. Questions include whether the client would have acted differently had the auditor reported properly, and which post-failure losses are attributable to the audit rather than to the underlying business. Defenses such as *in pari delicto* and the status of "deepening insolvency" theories (rejected by Delaware courts, for example) vary by jurisdiction.
- **Regulatory enforcement:** Remedies such as disgorgement are tied to net profits from the violation (*Liu v. SEC*, 2020), so the analysis focuses on defendant's gains and legitimate expenses rather than the plaintiff's loss.
- **Criminal restitution and loss calculations:** Causation standards typically require both factual and proximate causation. Loss measures differ from civil damages and are statute-specific.
- **Intellectual property:** Lost profits in patent cases follow frameworks such as the *Panduit* factors, and reasonable royalties follow *Georgia-Pacific*, under 35 U.S.C. §284. Apportionment to the patented feature is central.
- **Employment:** Back pay and front pay depend on termination causation, interim earnings, and mitigation efforts.

**Conclusion**

Liability determines whether a claim exists, causation determines which losses belong to it, and damages determine what those losses are worth. A forensic accountant who keeps these elements distinct, states assumptions plainly, isolates the effect of the wrongful conduct from competing causes, and presents results under alternative findings produces analysis that is more admissible, more persuasive, and more useful to counsel and the trier of fact. Most damages disputes are really causation disputes in disguise, so the strongest reports make the causal logic explicit.

**Related Topics**

- But-for scenario construction and counterfactual modeling
- Lost profits quantification and incremental cost analysis
- Discount rate selection and prejudgment interest
- Event study methodology and loss causation in securities litigation
- Regression and econometric methods for damages estimation
- Apportionment and disaggregation of concurrent causes
- Fund tracing methods (lowest intermediate balance, first-in-first-out)
- Admissibility standards (Rule 702, *Daubert*) and expert report preparation
- Mitigation, offsets, and collateral source rules
- Reasonable royalty and IP damages frameworks
- Business valuation as a damages measure
- Sensitivity and scenario analysis for litigation models