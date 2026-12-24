## Annuities and Perpetuities

### Overview

This item provides the complete, dedicated treatment of annuity and perpetuity valuation, extending beyond the introductory formulas already presented in Items "Time Value of Money" and "Present Value and Future Value" into the full family of annuity variants (ordinary annuities, annuities due, growing annuities) that arise from the diverse payment structures found in real TCO cost streams — subscription billing timed at period start versus period end, escalating maintenance contracts, and long-term or indefinite service commitments.

### Recap: The Standard (Ordinary) Annuity

An **ordinary annuity** is a series of equal periodic payments occurring at the *end* of each period — the standard assumption underlying the annuity formula introduced in Item "Time Value of Money."

$$PV_{\text{ordinary annuity}} = PMT \times \frac{1 - (1 + r)^{-n}}{r}$$



$$FV_{\text{ordinary annuity}} = PMT \times \frac{(1 + r)^n - 1}{r}$$

### Annuity Due: Payments at the Start of Each Period

**Annuity Due**: A series of equal periodic payments occurring at the *beginning* of each period rather than the end — the typical structure for many technology cost commitments, such as annual software licenses or subscription fees billed in advance.

Because each payment under an annuity due occurs one period earlier than under an ordinary annuity, its present value is higher by a factor of $(1+r)$:

$$PV_{\text{annuity due}} = PV_{\text{ordinary annuity}} \times (1 + r)$$



$$PV_{\text{annuity due}} = PMT \times \frac{1 - (1 + r)^{-n}}{r} \times (1 + r)$$

### Why the Ordinary/Due Distinction Matters for TCO Accuracy

A common and easily-overlooked TCO modeling error is applying the ordinary annuity formula to a cost stream that is actually structured as an annuity due (or vice versa), producing a systematically understated (or overstated) present value.

**Worked comparison**: A $12,000/year software subscription for 4 years, discounted at 6%:

| Structure | Formula | Present Value |
| --- | --- | --- |
| Ordinary annuity (paid at year-end) | $12{,}000 \times \frac{1-(1.06)^{-4}}{0.06}$ | $41,608 |
| Annuity due (paid at year-start) | $41,608 × 1.06 | $44,105 |

The $2,497 difference reflects that under the annuity-due structure, each payment is made — and therefore its cost is incurred — one period earlier, giving it less time to be discounted and therefore a higher present value. Since most SaaS and subscription billing in practice occurs in advance (at the start of the billing period), the annuity due formula is frequently the *more accurate* choice for technology TCO modeling, even though the ordinary annuity formula is more commonly presented as the default in introductory finance material.

### Growing Annuity: Escalating Periodic Payments

Directly connecting to the escalation concepts from Item "Cost Inflation, Escalation, and Deflation," many real cost streams are not flat but escalate at a constant rate each period (e.g., a maintenance contract with a built-in annual price increase clause).

**Growing Annuity**: A series of periodic payments that grow at a constant rate $g$ each period, valued using a modified present value formula.

$$PV_{\text{growing annuity}} = PMT_1 \times \frac{1 - \left(\frac{1+g}{1+r}\right)^n}{r - g} \quad \text{(valid when } r \neq g\text{)}$$

Where $PMT_1$ is the first period's payment and $g$ is the constant growth rate per period.

**Worked example**: A support contract starts at $20,000/year, escalating 5% annually for 6 years, discounted at 8%:

$$PV = 20{,}000 \times \frac{1 - \left(\frac{1.05}{1.08}\right)^6}{0.08 - 0.05} = 20{,}000 \times \frac{1 - 0.8425}{0.03} = 20{,}000 \times 5.250 \approx \$105{,}000$$

Using a flat (non-growing) annuity formula on the same nominal starting payment would materially understate the true present value, since it would fail to capture the compounding effect of the annual escalation on top of the escalating nominal cash flows themselves.

### Perpetuities: Full Treatment

**Perpetuity**: A cash flow stream that continues indefinitely, with no defined end date — introduced briefly in Item "Present Value and Future Value" and expanded here.

$$PV_{\text{perpetuity}} = \frac{PMT}{r}$$

**Growing Perpetuity**: A perpetuity in which the payment grows at a constant rate $g$ indefinitely.

$$PV_{\text{growing perpetuity}} = \frac{PMT_1}{r - g} \quad \text{(valid only when } r > g\text{)}$$

**Applicability caveat**: True perpetuities are rare in technology TCO contexts, since most systems, contracts, and infrastructure have a finite useful life or contract term. Perpetuity formulas are most appropriately used as an approximation for very long, indefinite-appearing commitments (e.g., a permanent data-retention obligation with no defined sunset), or as a terminal-value approximation appended to the end of a finite explicit forecast period, a technique common in broader corporate valuation but requiring careful justification when applied to a specific TCO model.

### Comparative Summary Table

| Structure | Payment Timing | Payment Pattern | Duration | Formula Basis |
| --- | --- | --- | --- | --- |
| Ordinary Annuity | End of period | Constant | Finite | Standard annuity formula |
| Annuity Due | Start of period | Constant | Finite | Ordinary annuity × (1+r) |
| Growing Annuity | End of period (typically) | Grows at rate $g$ | Finite | Modified geometric series formula |
| Perpetuity | End of period (typically) | Constant | Indefinite | $PMT / r$ |
| Growing Perpetuity | End of period (typically) | Grows at rate $g$ | Indefinite | $PMT_1 / (r - g)$ |

### Illustrative Diagram: Selecting the Correct Annuity Structure (svg_diagram)

```mermaid
flowchart TD
    A[Recurring Cost Stream Identified] --> B{Does the payment amount change over time?}
    B -->|No, constant amount| C{Payments occur at start or end of each period?}
    B -->|Yes, grows at a constant rate| D{Finite or indefinite duration?}
    C -->|End of period| E[Ordinary Annuity Formula]
    C -->|Start of period| F[Annuity Due Formula: Ordinary times 1+r]
    D -->|Finite| G[Growing Annuity Formula]
    D -->|Indefinite| H[Growing Perpetuity Formula]
    E --> I[Present Value of Cost Stream]
    F --> I
    G --> I
    H --> I
```

### Practical Guidance for TCO Model Construction

1. **Verify payment timing before selecting a formula**: Confirm whether contracts and subscriptions in the model are billed in advance (annuity due) or in arrears (ordinary annuity) — this detail is often specified in vendor contract terms and materially affects the present value
2. **Apply growing annuity formulas when escalation clauses exist**: Rather than modeling each escalating year as a separate manual line-item discount calculation (as shown in Item "Present Value and Future Value"), the growing annuity formula provides a more efficient closed-form calculation when the escalation rate is genuinely constant
3. **Reserve perpetuity approximations for genuinely open-ended commitments**: Avoid using perpetuity formulas as a shortcut for long-but-finite horizons where the explicit period-by-period approach (Item "Present Value and Future Value") remains more accurate and more transparent to stakeholders reviewing the model

**Example**

An organization is evaluating a 5-year cloud storage contract billed annually in advance at $25,000/year, with no escalation clause, against an alternative contract billed annually in arrears at the same nominal $25,000/year rate, both at a 7% discount rate.

Applying the annuity due formula to the advance-billed contract and the ordinary annuity formula to the arrears-billed contract reveals that despite identical nominal payment amounts, the advance-billed contract has a higher present-value cost (since each payment is effectively made earlier, giving the organization one less year to use that capital elsewhere) — a distinction a TCO model using only the ordinary annuity formula for both contracts would fail to capture, potentially causing the organization to underestimate the true cost of the advance-billed option relative to the arrears-billed alternative.

**Key Points**

- Ordinary annuities assume end-of-period payments; annuities due assume start-of-period payments and have a present value higher by a factor of (1+r) — a distinction that matters since most SaaS and subscription billing occurs in advance
- Growing annuities value escalating periodic payment streams over a finite horizon using a modified geometric-series formula, more efficient than discounting each escalating year individually
- Perpetuity and growing perpetuity formulas value indefinite cash flow streams, but should be reserved for genuinely open-ended commitments rather than used as a shortcut for long, finite TCO horizons
- Correctly identifying payment timing (start vs. end of period) and payment pattern (flat vs. growing) before selecting a formula is essential to avoid systematically over- or under-stating a recurring cost stream's true present value

**Related Topics**

- Time Value of Money
- Present Value and Future Value
- Cost Inflation, Escalation, and Deflation
- Discount Rate Selection Methodology
- Contract Renewal Pricing Risk in SaaS Agreements
- Net Present Value and Internal Rate of Return