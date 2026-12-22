## Data Quality, Cleansing, and Validation


### Overview

**Data quality (DQ)** is the degree to which data is fit for its intended use. In Cyber-Physical Systems (CPS) and Industry 4.0, data comes from sensors, PLCs, SCADA systems, historians, MES/ERP/QMS applications, and vision or acoustic systems, and it drives dashboards, KPIs, predictive maintenance models, digital twins, regulatory records, and supervisory decisions. Bad data silently corrupts all of these.

Three related activities make up the discipline:

| Activity | Question It Answers | Typical Output |
| --- | --- | --- |
| **Profiling** | What does the data actually look like? | Statistics, distributions, gap and duplicate rates, candidate rules |
| **Validation** | Does the data conform to rules and expectations? | Pass/fail results, quality flags, reject records, metrics |
| **Cleansing (remediation)** | How do we correct, flag, or remove defects? | Corrected, standardized, or annotated data, plus an audit trail |
| **Monitoring** | Is quality holding over time? | Quality metrics, alerts, trend reports |

Industrial data differs from typical enterprise data because defects have physical causes: a loose connector, a drifting transmitter, a saturated ADC, a skewed clock, a PLC counter that wraps. Effective quality engineering combines **data engineering** (rules, pipelines, tests) with **domain knowledge** (process limits, instrument behavior, maintenance records).

### Sources of Data Quality Problems in CPS

| Layer | Typical Defects | Example |
| --- | --- | --- |
| **Sensor / transducer** | Drift, noise, bias, stuck output, saturation, aging | A thermocouple reads 2 °C high after months of drift |
| **Signal conditioning / ADC** | Quantization, clipping, wrong scaling, aliasing | A 12-bit input over a 0-200 °C span cannot resolve below about 0.05 °C |
| **PLC / controller** | Counter rollover or reset, sentinel error values, scan-time jitter | A 16-bit counter wraps from 65535 to 0 |
| **Network / transport** | Loss, duplication, reordering, delay | Retransmitted MQTT messages arrive twice |
| **Edge gateway** | Wrong tag mapping, buffering gaps, clock errors | A tag is mapped to the wrong asset after a re-commission |
| **Historian / database** | Compression artifacts, interpolation, retention limits | Deadband compression removes small variations |
| **Human entry (MES, CMMS)** | Typos, free-text variation, late or missing entries | Downtime reasons typed as "jam", "JAM", "jammed" |
| **Integration / semantics** | Unit mismatch, renamed tags, different time zones, inconsistent master data | One system reports psi and another kPa |
| **Process / context** | Non-representative operating modes, startup and shutdown transients | Data collected only during steady state |

### Data Quality Dimensions

A **dimension** is a measurable aspect of quality. Common dimensions, with industrial interpretations:

| Dimension | Definition | Industrial Example |
| --- | --- | --- |
| **Completeness** | Required data is present | Expected samples per minute actually received |
| **Validity** | Values conform to allowed formats, types, and ranges | Temperature within the sensor's physical range |
| **Accuracy** | Values agree with the true value | Reading versus calibrated reference |
| **Precision / resolution** | Granularity and repeatability of values | ADC step size, instrument repeatability |
| **Consistency** | No contradictions within or across datasets | Good count never exceeds total count; one unit per tag |
| **Uniqueness** | No unintended duplicates | One record per (asset, tag, event time) |
| **Timeliness / currentness** | Data is available when needed and reflects the present | Event-to-dashboard latency below a threshold |
| **Integrity (referential)** | Relationships between entities hold | Every `asset_id` in telemetry exists in the asset master |
| **Plausibility** | Values obey physical or process logic | Flow cannot be negative; mass balance closes |
| **Traceability / lineage** | Origin and transformations are known | Which sensor, gateway, and job produced a Gold KPI |
| **Representativeness** | Data covers the conditions the use case needs | Failure data exists for the faults a model must detect |

#### Quantifying Dimensions

**Completeness** for a periodically sampled signal over a window of length $T$ with sampling period $T_s$:

$$C = \frac{N_{received}}{N_{expected}}, \qquad N_{expected} = \left\lfloor \frac{T}{T_s} \right\rfloor$$

**Validity**, **uniqueness**, and **timeliness** follow the same ratio pattern:

$$V = \frac{N_{valid}}{N_{total}}, \qquad U = 1 - \frac{N_{dup}}{N_{total}}, \qquad R_{on\text{-}time} = \frac{\left|\{i : L_i \le L_{SLA}\}\right|}{N}$$

where $L_i = t_{available,i} - t_{event,i}$ is the event-to-availability latency of record $i$ and $L_{SLA}$ is the agreed limit.

A **composite score** weights several dimensions:

$$Q = \sum_{j=1}^{m} w_j\, q_j, \qquad \sum_{j=1}^{m} w_j = 1$$

Composite scores can hide a failing dimension (a perfect uniqueness score can offset poor completeness), so critical dimensions are usually gated individually as well.

**Example:** A 1 Hz sensor over one hour should deliver 3600 samples. If 3510 arrive, $C = 3510/3600 = 0.975$, or 97.5%. If 40 of those fail range checks, $V = 3470/3510 \approx 0.989$, and the usable fraction of the expected data is $3470/3600 \approx 0.964$.

#### Resolution and Quantization

For an $n$-bit converter spanning a full-scale range $FS$, one least significant bit (LSB) is:

$$\Delta = \frac{FS}{2^{n}}, \qquad \sigma_q = \frac{\Delta}{\sqrt{12}}$$

where $\sigma_q$ is the standard deviation of quantization error under the usual uniform-error assumption.

**Example:** A 12-bit input over a 200 °C span has $\Delta = 200/4096 \approx 0.049$ °C. Outlier detectors and flatline checks should use a tolerance of at least a few LSBs, otherwise quantized, perfectly healthy signals trigger false alarms.

Independent uncertainty contributions combine by root-sum-square (as in the Guide to the Expression of Uncertainty in Measurement, GUM):

$$u_c = \sqrt{\sum_i u_i^2}$$

### Standards and Frameworks

| Standard / Framework | Relevance |
| --- | --- |
| **ISO 8000** (data quality series) | Principles and requirements for data quality, including master data |
| **ISO/IEC 25012** | Data quality model defining a set of quality characteristics (accuracy, completeness, consistency, currentness, traceability, and others) |
| **ISO/IEC 25024** | Measurement of data quality |
| **DAMA-DMBOK** | Data management body of knowledge, including quality dimensions and governance roles |
| **ALCOA+** | Data integrity principles in regulated manufacturing: Attributable, Legible, Contemporaneous, Original, Accurate, plus Complete, Consistent, Enduring, Available |
| **OPC UA StatusCode** | Per-value quality indicator with severity classes Good, Uncertain, Bad |
| **ISO 13374** | Data processing and communication framework for condition monitoring, including data acquisition and manipulation stages |

Regulated sectors (for example pharmaceutical or food manufacturing) add electronic-record and audit-trail requirements. Consult the quality or compliance function for the exact obligations that apply to a given site.

#### Value-Level Quality Codes

An **OPC UA StatusCode** is a 32-bit value whose two most significant bits encode severity: `00` Good, `01` Uncertain, `10` Bad. The remaining bits carry sub-status detail. OPC Classic DA used a quality byte in which the top two bits similarly distinguish good, uncertain, and bad. A pipeline should map source-specific codes onto a small common vocabulary and keep the original code for diagnostics.

| Source Indication | Mapped Pipeline Quality |
| --- | --- |
| Severity Good | `good` |
| Severity Uncertain (for example sensor out of calibration, substituted value) | `uncertain` |
| Severity Bad (for example sensor failure, communication loss) | `bad` |

### Data Quality Lifecycle

```mermaid
flowchart LR
    A["1. Profile<br/>Understand data"] --> B["2. Define rules<br/>Ranges, schema, contracts"]
    B --> C["3. Validate<br/>Gate each layer"]
    C -->|pass| D["Publish to consumers"]
    C -->|fail| E["4. Cleanse / quarantine<br/>Flag, fix, or reject"]
    E --> C
    D --> F["5. Monitor<br/>Metrics, SLOs, alerts"]
    F --> G["6. Root-cause and improve<br/>Fix at the source"]
    G --> B
```

Core principles:

1. **Never destroy raw data.** Store raw values immutably and derive cleaned values in a separate layer, so any cleansing logic can be corrected and replayed.
2. **Flag before fixing.** Attach quality flags to records, and let consumers decide how to treat them.
3. **Fix at the source when possible.** Repairing a loose wire, recalibrating a transmitter, or correcting a tag mapping removes the defect for every consumer.
4. **Make every correction explainable.** Record what changed, why, by which rule version, and when.
5. **Treat rules as code.** Version, review, test, and deploy them like software.
6. **Distinguish faults from real events.** An extreme value may be a sensor fault or a genuine process upset, and discarding real upsets removes exactly the information many analytics need.

### Data Profiling

**Profiling** computes descriptive statistics and structural checks to learn what the data contains before rules are written.

| Profile Item | Purpose |
| --- | --- |
| Null and missing rate per tag | Find unreliable sources |
| Min, max, percentiles | Propose range limits |
| Distinct count and cardinality | Detect constants, enumerations, and key problems |
| Sampling interval distribution | Detect jitter, drops, and irregular reporting |
| Longest constant run | Find stuck sensors and stale gateways |
| Duplicate rate on the natural key | Detect retransmission or double ingestion |
| Value pattern checks (regex) | Validate identifiers and codes |
| Cross-tag correlation | Identify redundant or inconsistent signals |
| Timestamp checks | Future dates, backward steps, naive timestamps |

**Example:** A profiling function for one tag's time series.

```python
import numpy as np
import pandas as pd

def profile_series(s: pd.Series, expected_period: pd.Timedelta) -> dict:
    """s: numeric Series with a sorted, tz-aware DatetimeIndex."""
    dt = s.index.to_series().diff().dropna()
    span = s.index[-1] - s.index[0]
    n_expected = int(span / expected_period) + 1

    # Longest run of identical consecutive values (potential stuck sensor)
    changed = s.diff().ne(0) | s.diff().isna()
    run_id = changed.cumsum()
    run_len = run_id.groupby(run_id).transform("size")

    return {
        "n_rows": int(len(s)),
        "completeness": len(s) / n_expected,
        "null_rate": float(s.isna().mean()),
        "dup_timestamps": int(s.index.duplicated().sum()),
        "min": float(s.min()), "max": float(s.max()),
        "p01": float(s.quantile(0.01)), "p99": float(s.quantile(0.99)),
        "dt_median_s": dt.median().total_seconds(),
        "dt_p99_s": dt.quantile(0.99).total_seconds(),
        "max_gap_s": dt.max().total_seconds(),
        "longest_constant_run_samples": int(run_len.max()),
        "non_monotonic_ts": int((dt <= pd.Timedelta(0)).sum()),
    }
```

Profiles should be computed per operating mode (running, idle, startup), because pooled statistics blur the behavior of each mode.

### Common Industrial Defects: Detection and Remediation

| Defect | Detection | Typical Remediation | Caveat |
| --- | --- | --- | --- |
| **Missing values / gaps** | Gap threshold on sample spacing; completeness metric | Leave null, hold last value for a bounded time, or interpolate short gaps | Long gaps should not be filled; mark imputed values |
| **Duplicates** | Count on (asset, tag, event time) | Keep one record per key | Decide which copy wins (for example latest ingested) |
| **Out-of-range values** | Range check against physical limits | Null and flag | Process alarm limits are not validity limits |
| **Sentinel / error codes** | Match known values (for example 32767, -9999) | Convert to null and flag | Sentinels differ per vendor and device |
| **Spikes** | Hampel filter, rate-of-change limit | Remove and flag, or replace with local median | May be a real event; corroborate |
| **Flatline / stuck value** | Constant value longer than a plausible duration | Flag; exclude from analytics | Some signals are legitimately constant (idle states) |
| **Drift / bias** | Compare to reference or redundant sensor; CUSUM | Recalibrate with a gain and offset valid for a period | Needs calibration records |
| **Noise** | Spectral or variance analysis | Filter (median, moving average, low-pass) | Filtering delays and attenuates peaks |
| **Saturation / clipping** | Values pinned at limits | Flag as censored | True value is unknown beyond the limit |
| **Unit or scale mismatch** | Compare distributions across sources; metadata checks | Convert via mapping table | Missing metadata is the root problem |
| **Counter rollover / reset** | Negative deltas | Modulus correction or reset handling | Reset and rollover look alike by value alone |
| **Timestamp errors** | Future dates, backward jumps, offset to arrival time | Normalize to UTC, correct skew, reorder | Naive timestamps may be unrecoverable |
| **Late / out-of-order data** | Arrival time versus event time | Upsert by key; recompute affected windows | Needs idempotent processing |
| **Inconsistent categories** | Distinct-value review | Standardize via mapping or master data | Free text may need fuzzy matching |
| **Referential breaks** | Anti-join to master data | Quarantine and notify a data steward | Master data may lag commissioning |

#### Detector Mathematics

**Range check:**

$$x_{min} \le x_t \le x_{max}$$

**Rate-of-change check**, with $\dot{x}_{max}$ derived from the physical dynamics of the process:

$$\frac{|x_t - x_{t-1}|}{t_t - t_{t-1}} \le \dot{x}_{max}$$

**Interquartile range (IQR) fence:** a point is flagged if it lies outside:

$$\left[\,Q_1 - 1.5\,\mathrm{IQR},\; Q_3 + 1.5\,\mathrm{IQR}\,\right], \qquad \mathrm{IQR} = Q_3 - Q_1$$

**Z-score:**

$$z_t = \frac{x_t - \mu}{\sigma}$$

The mean and standard deviation are themselves distorted by outliers, so the z-score is fragile for contaminated data.

**Hampel filter:** a robust alternative. Within a sliding window, let $\tilde{x}$ be the median and $\mathrm{MAD} = \mathrm{median}(|x_j - \tilde{x}|)$ the median absolute deviation. A point is flagged when:

$$|x_i - \tilde{x}| > k \cdot 1.4826 \cdot \mathrm{MAD}$$

The constant 1.4826 scales MAD to approximate the standard deviation for normally distributed data, and $k = 3$ is a common starting value.

**CUSUM (cumulative sum)** detects small sustained shifts such as drift. With target $\mu_0$, slack $k$, and decision threshold $h$:

$$S_t^{+} = \max\!\left(0,\; S_{t-1}^{+} + (x_t - \mu_0 - k)\right), \qquad S_t^{-} = \max\!\left(0,\; S_{t-1}^{-} + (\mu_0 - x_t - k)\right)$$

An alarm is raised when $S_t^{+} > h$ or $S_t^{-} > h$. A common convention sets $k$ near $0.5\sigma$ and $h$ near $4\sigma$ to $5\sigma$ [Inference: values are rules of thumb and should be tuned on real data].

**Counter rollover** for a counter with modulus $M$:

$$\Delta c_t = \begin{cases} c_t - c_{t-1} & c_t \ge c_{t-1} \\ c_t + M - c_{t-1} & \text{otherwise} \end{cases}$$

This assumes a true wrap. A reset (power cycle, order change) produces the same negative step, so robust pipelines add a plausibility bound on $\Delta c_t$ or use a reset event or flag from the controller.

**Example:** Reusable detector functions.

```python
import numpy as np
import pandas as pd

def flag_range(s: pd.Series, lo: float, hi: float) -> pd.Series:
    return (s < lo) | (s > hi)

def flag_rate(s: pd.Series, max_rate_per_s: float) -> pd.Series:
    dt = s.index.to_series().diff().dt.total_seconds()
    return (s.diff().abs() / dt) > max_rate_per_s

def flag_hampel(s: pd.Series, window: int = 11, k: float = 3.0,
                min_scale: float = 0.0) -> pd.Series:
    """min_scale (engineering units) prevents false alarms on quantized signals
    where MAD collapses to zero; set it to a few LSBs."""
    med = s.rolling(window, center=True, min_periods=1).median()
    mad = s.rolling(window, center=True, min_periods=1).apply(
        lambda w: np.median(np.abs(w - np.median(w))), raw=True)
    scale = np.maximum(1.4826 * mad, min_scale)
    return (s - med).abs() > k * scale

def flag_flatline(s: pd.Series, min_duration: pd.Timedelta, tol: float = 0.0) -> pd.Series:
    changed = (s.diff().abs() > tol) | s.diff().isna()
    run_id = changed.cumsum()
    t = s.index.to_series()
    duration = t.groupby(run_id).transform(lambda x: x.max() - x.min())
    return duration >= min_duration

def find_gaps(s: pd.Series, expected_period: pd.Timedelta, factor: float = 3.0) -> pd.DataFrame:
    dt = s.index.to_series().diff()
    gaps = dt[dt > factor * expected_period]
    out = pd.DataFrame({"gap_end": gaps.index, "duration": gaps.values})
    out["gap_start"] = out["gap_end"] - out["duration"]
    return out

def cusum_flags(x: np.ndarray, target: float, k: float, h: float) -> np.ndarray:
    s_hi = s_lo = 0.0
    flags = np.zeros(len(x), dtype=bool)
    for i, v in enumerate(x):
        s_hi = max(0.0, s_hi + (v - target - k))
        s_lo = max(0.0, s_lo + (target - v - k))
        flags[i] = (s_hi > h) or (s_lo > h)
    return flags
```

Library behavior and performance vary by version. The rolling-apply form of the Hampel filter is clear but slow for very large series, where a vectorized or compiled implementation is preferable.

#### Validity Limits versus Alarm Limits

A frequent design error is to reuse process alarm or trip limits as validity limits. A value above a high-alarm setpoint is **valid data** describing an abnormal process state. Validity limits should derive from the sensor's measurable range and physical impossibility, while alarm limits belong to process monitoring.

| Limit Type | Purpose | Source | Action When Exceeded |
| --- | --- | --- | --- |
| **Sensor validity range** | Is the reading physically credible? | Datasheet, calibration span, physics | Flag or reject the reading |
| **Process operating range** | Is the process in its normal envelope? | Process engineering | Report and analyze |
| **Alarm / trip limits** | Is intervention needed? | Safety and operations | Alarm; the data remains valid |

### Validation

**Validation** applies explicit rules to data and records the outcome. It is most effective when layered, with cheap structural checks first and expensive semantic checks later.

| Validation Level | Scope | Examples |
| --- | --- | --- |
| **Schema / structural** | Fields, types, nullability | Required fields present; timestamp parses; value is numeric |
| **Constraint (field-level)** | Single field | Range, enumeration, regex, length |
| **Cross-field (record-level)** | Several fields in one record | `end_ts > start_ts`; `good_count <= total_count` |
| **Temporal / sequence** | Ordered records | Monotonic counters; rate-of-change; no gaps beyond threshold |
| **Referential** | Across tables | Asset exists in master; product code is valid |
| **Cross-source** | Across systems | MES production count agrees with PLC counter within tolerance |
| **Physical / model-based** | Process laws | Mass and energy balance; efficiency not above 100% |
| **Statistical** | Distributions | Mean shift, null-rate jump, drift index |

#### Validation Outcomes

| Severity | Typical Action |
| --- | --- |
| **Info** | Record the metric; no data change |
| **Warning** | Flag the record and alert if the rate exceeds a threshold |
| **Error** | Quarantine the record (dead-letter) with reason and original payload |
| **Critical** | Block publication of the batch or table; page the owner |

#### Where Checks Belong

```mermaid
flowchart LR
    S["Sources"] --> G1{"Gate 1: Edge<br/>Plausibility, quality mapping,<br/>buffering"}
    G1 --> BR[("Raw / Bronze<br/>immutable")]
    BR --> G2{"Gate 2: Ingest<br/>Schema, contract,<br/>dedupe"}
    G2 --> SI[("Validated / Silver")]
    SI --> G3{"Gate 3: Business<br/>Rules, referential,<br/>balance"}
    G3 --> GO[("Curated / Gold")]
    GO --> G4{"Gate 4: Serve<br/>Freshness, drift, SLO"}
    G4 --> C["Consumers"]
    G1 -. reject .-> Q[("Quarantine")]
    G2 -. reject .-> Q
    G3 -. reject .-> Q
```

The **medallion architecture** referenced above is a layered lakehouse pattern: Bronze holds raw as-received data, Silver holds cleaned and conformed data, and Gold holds business-level aggregates. Placing a validation gate between layers keeps defects from propagating.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 340" width="880" height="340" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Data Quality Gates Across the Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="880" height="340" fill="#ffffff" />
<text x="440" y="24" text-anchor="middle" font-size="15" font-weight="bold">Data Quality Gates Across the Pipeline (svg_diagram)</text>
<rect x="10" y="90" width="90" height="56" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="55" y="114" text-anchor="middle" font-weight="bold">Sources</text>
<text x="55" y="132" text-anchor="middle" font-size="11">PLC, IIoT, MES</text>
<rect x="120" y="90" width="90" height="56" rx="8" fill="#fff4e0" stroke="#c77700" stroke-width="2" />
<text x="165" y="114" text-anchor="middle" font-weight="bold">Gate 1</text>
<text x="165" y="132" text-anchor="middle" font-size="11">Edge checks</text>
<rect x="230" y="90" width="90" height="56" rx="6" fill="#f3d9c4" stroke="#8a4b1f" />
<text x="275" y="114" text-anchor="middle" font-weight="bold">Bronze</text>
<text x="275" y="132" text-anchor="middle" font-size="11">Raw, immutable</text>
<rect x="340" y="90" width="90" height="56" rx="8" fill="#fff4e0" stroke="#c77700" stroke-width="2" />
<text x="385" y="114" text-anchor="middle" font-weight="bold">Gate 2</text>
<text x="385" y="132" text-anchor="middle" font-size="11">Schema, dedupe</text>
<rect x="450" y="90" width="90" height="56" rx="6" fill="#dfe3e8" stroke="#4a5568" />
<text x="495" y="114" text-anchor="middle" font-weight="bold">Silver</text>
<text x="495" y="132" text-anchor="middle" font-size="11">Validated</text>
<rect x="560" y="90" width="90" height="56" rx="8" fill="#fff4e0" stroke="#c77700" stroke-width="2" />
<text x="605" y="114" text-anchor="middle" font-weight="bold">Gate 3</text>
<text x="605" y="132" text-anchor="middle" font-size="11">Rules, balance</text>
<rect x="670" y="90" width="90" height="56" rx="6" fill="#fdf3c4" stroke="#a08400" />
<text x="715" y="114" text-anchor="middle" font-weight="bold">Gold</text>
<text x="715" y="132" text-anchor="middle" font-size="11">Curated KPIs</text>
<rect x="780" y="90" width="90" height="56" rx="6" fill="#e6f6ea" stroke="#2f855a" />
<text x="825" y="114" text-anchor="middle" font-weight="bold">Consumers</text>
<text x="825" y="132" text-anchor="middle" font-size="11">BI, ML, twin</text>

<line x1="100" y1="118" x2="118" y2="118" stroke="#333" stroke-width="1.5" marker-end="url(#dqa)" />
<line x1="210" y1="118" x2="228" y2="118" stroke="#333" stroke-width="1.5" marker-end="url(#dqa)" />
<line x1="320" y1="118" x2="338" y2="118" stroke="#333" stroke-width="1.5" marker-end="url(#dqa)" />
<line x1="430" y1="118" x2="448" y2="118" stroke="#333" stroke-width="1.5" marker-end="url(#dqa)" />
<line x1="540" y1="118" x2="558" y2="118" stroke="#333" stroke-width="1.5" marker-end="url(#dqa)" />
<line x1="650" y1="118" x2="668" y2="118" stroke="#333" stroke-width="1.5" marker-end="url(#dqa)" />
<line x1="760" y1="118" x2="778" y2="118" stroke="#333" stroke-width="1.5" marker-end="url(#dqa)" />

<rect x="340" y="214" width="320" height="46" rx="6" fill="#fde8e8" stroke="#c53030" />
<text x="500" y="234" text-anchor="middle" font-weight="bold">Quarantine / dead-letter</text>
<text x="500" y="251" text-anchor="middle" font-size="11">Rejects with reason code and original payload</text>

<polyline points="165,146 165,237 338,237" fill="none" stroke="#c53030" stroke-width="1.3" stroke-dasharray="5,3" marker-end="url(#dqa)" />
<line x1="385" y1="146" x2="385" y2="212" stroke="#c53030" stroke-width="1.3" stroke-dasharray="5,3" marker-end="url(#dqa)" />
<line x1="605" y1="146" x2="605" y2="212" stroke="#c53030" stroke-width="1.3" stroke-dasharray="5,3" marker-end="url(#dqa)" />

<rect x="10" y="290" width="860" height="32" rx="6" fill="#f4f4f4" stroke="#555" />
<text x="440" y="311" text-anchor="middle" font-size="12">Monitoring across all stages: freshness | volume | null rate | drift | lineage | alerts</text>
</svg>

#### Schema and Record Validation Examples

**Example:** Record-level validation with Pydantic (version 2 syntax; the field-constraint keyword for regular expressions differs in version 1).

```python
from datetime import datetime, timedelta, timezone
from typing import Literal
from pydantic import BaseModel, Field, field_validator, ValidationError

class Reading(BaseModel):
    asset_id: str = Field(pattern=r"^[a-z0-9\-]+$")
    tag: str = Field(min_length=1)
    value: float
    unit: Literal["degC", "kPa", "rpm", "mm/s"]
    ts: datetime
    quality: Literal["good", "uncertain", "bad"]

    @field_validator("ts")
    @classmethod
    def ts_must_be_aware_and_not_future(cls, v: datetime) -> datetime:
        if v.tzinfo is None:
            raise ValueError("naive timestamp")
        if v > datetime.now(timezone.utc) + timedelta(minutes=5):
            raise ValueError("timestamp in the future")
        return v

def validate_batch(rows: list[dict]):
    good, rejects = [], []
    for r in rows:
        try:
            good.append(Reading(**r))
        except ValidationError as e:
            rejects.append({"payload": r, "errors": e.errors(include_url=False)})
    return good, rejects
```

**Example:** DataFrame-level validation with Pandera. Dtype strings and options vary by pandas and Pandera versions.

```python
import pandera as pa
from pandera import Column, Check, DataFrameSchema

schema = DataFrameSchema(
    {
        "asset_id": Column(str, nullable=False),
        "tag": Column(str, nullable=False),
        "value": Column(float, Check.in_range(-50, 1500), nullable=False),
        "event_ts": Column("datetime64[ns, UTC]", nullable=False),
        "quality": Column(str, Check.isin(["good", "uncertain", "bad"])),
    },
    unique=["asset_id", "tag", "event_ts"],
    strict=True,
)

try:
    validated = schema.validate(df, lazy=True)       # lazy=True collects all failures
except pa.errors.SchemaErrors as err:
    failures = err.failure_cases                     # DataFrame of failed checks and rows
```

**Example:** Set-based SQL checks, which scale to large tables. Function names such as `EXTRACT(EPOCH ...)` vary by engine.

```sql
-- Uniqueness on the natural key
SELECT asset_id, tag, event_ts, COUNT(*) AS n
FROM   silver.telemetry
GROUP  BY asset_id, tag, event_ts
HAVING COUNT(*) > 1;

-- Referential integrity against the asset master
SELECT t.asset_id, COUNT(*) AS orphan_rows
FROM   silver.telemetry t
LEFT   JOIN ref.asset a ON a.asset_id = t.asset_id
WHERE  a.asset_id IS NULL
GROUP  BY t.asset_id;

-- Cross-field consistency
SELECT *
FROM   silver.production_hourly
WHERE  good_count > total_count OR run_s > planned_s;

-- Freshness per asset
SELECT asset_id, MAX(event_ts) AS latest_event
FROM   silver.telemetry
GROUP  BY asset_id
HAVING MAX(event_ts) < CURRENT_TIMESTAMP - INTERVAL '15' MINUTE;
```

#### Data-Driven Rule Catalogs

Hard-coding thresholds in every job leads to inconsistent behavior. A rule catalog keyed by **tag class** lets one definition apply to many instances, such as every motor winding temperature.

```yaml
# rules/tag_classes.yaml (illustrative)
tag_classes:
  motor_winding_temperature:
    unit: degC
    valid_range: [-20, 220]       # sensor validity, not alarm limits
    max_rate_per_s: 5
    flatline_max_s: 600
    expected_period_s: 1
    sentinels: [32767, -32768]
  line_pressure:
    unit: kPa
    valid_range: [0, 1600]
    max_rate_per_s: 200
    flatline_max_s: 1800
    expected_period_s: 1
```

Thresholds should come from datasheets, calibration spans, process knowledge, and historical percentiles, and be reviewed when equipment or instrumentation changes.

### Cross-Sensor and Physical-Model Validation

Some defects are invisible to single-signal checks but obvious when signals are compared.

**Redundancy and voting.** With three redundant sensors, a reading is suspect if it deviates from the median of the three by more than a tolerance $\delta$:

$$|x_i - \mathrm{median}(x_1, x_2, x_3)| > \delta$$

**Physical consistency.** Conservation laws constrain related measurements. For a node with inflows and outflows, the balance residual is $r = \sum \dot{m}_{in} - \sum \dot{m}_{out}$, which should be near zero within measurement uncertainty.

**Data reconciliation** adjusts measurements minimally so that constraints hold exactly. For measurements $x$ with independent variances $\sigma_i^2$ (covariance $\Sigma = \mathrm{diag}(\sigma_i^2)$) and linear constraints $A\hat{x} = 0$, weighted least squares minimizes:

$$\min_{\hat{x}} \sum_i \left(\frac{x_i - \hat{x}_i}{\sigma_i}\right)^2 \quad \text{s.t.} \quad A\hat{x} = 0$$

with closed-form solution:

$$\hat{x} = x - \Sigma A^{T}\left(A \Sigma A^{T}\right)^{-1} A x$$

The **global test** for gross errors uses residual $r = Ax$ and $V = A\Sigma A^{T}$:

$$\gamma = r^{T} V^{-1} r$$

Under the assumption of normally distributed random errors and no gross error, $\gamma$ follows a chi-square distribution with degrees of freedom equal to the number of independent constraints. A value above the chosen critical value suggests at least one faulty measurement.

**Example:** A splitter has measured inflow $F_1 = 100$ and outflows $F_2 = 60$, $F_3 = 45$ (same units), each with $\sigma = 2$. With $A = [1, -1, -1]$, the residual is $r = 100 - 60 - 45 = -5$. Then $V = 4 + 4 + 4 = 12$ and $\gamma = 25/12 \approx 2.08$. The 95% critical value for one degree of freedom is about 3.84, so no gross error is indicated. Reconciliation gives $\hat{x} \approx [101.67,\ 58.33,\ 43.33]$, which satisfies $101.67 - 58.33 - 43.33 \approx 0$. Each value moves in proportion to its variance.

### Cleansing

**Cleansing** corrects, standardizes, or neutralizes defects after detection. The guiding rule is to **flag, then fix**, retaining the original value and a record of every change.

#### Quality Flags as Bitmasks

A compact, queryable way to carry multiple defect indicators on each record is an integer bitmask:

| Flag | Value | Meaning |
| --- | --- | --- |
| `SENTINEL` | 1 | Value matched a known error code |
| `BAD_QUALITY` | 2 | Source quality indicated bad or unusable |
| `OUT_OF_RANGE` | 4 | Failed validity range |
| `RATE` | 8 | Exceeded rate-of-change limit |
| `SPIKE` | 16 | Statistical outlier removed |
| `IMPUTED` | 32 | Value was filled, not measured |

A record with `dq_flags = 34` is bad quality (2) and imputed (32). A filter such as `dq_flags & 32 = 0` selects only measured values.

#### Missing Data Strategies

| Strategy | Description | Use When | Risk |
| --- | --- | --- | --- |
| **Leave null** | Keep the gap explicit | Default; models and aggregations can handle missingness | Downstream code must tolerate nulls |
| **Zero-order hold** | Repeat the last value for a bounded time | Slowly varying or step signals | Hides outages if unbounded |
| **Linear interpolation** | Connect neighbors with a straight line | Short gaps in smooth signals | Invents values; flatters smoothness |
| **Model-based** | Seasonal, regression, or state-estimator imputation | Structured signals with strong dynamics | Complexity; model error |
| **Drop** | Remove the record or window | Missingness is excessive | Biases the sample if missingness is not random |

Linear interpolation between neighboring valid samples $(t_a, x_a)$ and $(t_b, x_b)$ is:

$$\hat{x}(t) = x_a + \frac{t - t_a}{t_b - t_a}\,(x_b - x_a)$$

A gap should only be filled when it is short relative to the signal dynamics. [Inference] A practical limit is a few sampling periods and well below the process time constant, with the exact threshold chosen per tag. For machine learning, imputing from future samples (interpolation, backfill) can leak information that would not exist in real-time scoring, so training and serving pipelines must apply the same causal logic.

#### Noise Reduction

| Method | Characteristic |
| --- | --- |
| **Moving average** | Simple; blurs edges; introduces delay |
| **Median filter** | Removes impulsive noise; preserves steps better than the mean |
| **Exponential smoothing** | Recursive and cheap; $y_t = \alpha x_t + (1-\alpha) y_{t-1}$ |
| **Savitzky-Golay** | Local polynomial fit; preserves peak shapes better than a moving average |
| **Low-pass filtering** | Frequency-domain control; phase delay must be considered |

For exponential smoothing at sampling period $T_s$, the equivalent time constant is:

$$\tau = \frac{-T_s}{\ln(1-\alpha)} \approx \frac{T_s}{\alpha} \quad \text{(small } \alpha\text{)}$$

Smoothing should be applied thoughtfully: it can suppress the very transients (spikes, impacts, vibration signatures) that diagnostic analytics rely on, so denoise a copy and keep the unsmoothed signal available.

**Aliasing** cannot be repaired by cleansing. If a signal with highest frequency content $f_{max}$ is sampled at $f_s < 2 f_{max}$ without an adequate anti-aliasing filter, the information is already corrupted at acquisition, and the fix is to change the acquisition configuration.

#### Drift Correction by Calibration

A two-point calibration gives a gain $g$ and offset $b$ such that $x_{corr} = g\,x_{raw} + b$. With reference values $r_1, r_2$ and corresponding sensor readings $m_1, m_2$:

$$g = \frac{r_2 - r_1}{m_2 - m_1}, \qquad b = r_1 - g\,m_1$$

**Example:** A transmitter reads 0.8 at a 0 reference and 99.2 at a 100 reference. Then $g = 100/98.4 \approx 1.0163$ and $b \approx -0.813$. A raw reading of 50.0 corrects to about 50.0 (1.0163 × 50.0 − 0.813 ≈ 50.0), while a raw 99.2 corrects to 100.0.

Corrections must be applied per **calibration validity period** taken from maintenance records, never retroactively across periods with different calibrations. The correction method and parameters belong in the audit trail.

#### Standardization and Matching

| Task | Technique |
| --- | --- |
| Unit normalization | Mapping table (for example `degF` to `degC`, `psi` to `kPa`) |
| Case, whitespace, encoding | Trim, normalize Unicode, standardize case |
| Category harmonization | Lookup tables for states, reason codes, shift codes |
| Asset name matching | Normalize punctuation, then exact match against the asset master; fuzzy matching with review for leftovers |
| Timestamp normalization | Parse with explicit zone, convert to UTC, store the original representation if needed |
| Free-text maintenance notes | Keyword or classification mapping to controlled vocabularies |

Standard conversion relationships:

$$T_{^\circ C} = (T_{^\circ F} - 32) \cdot \frac{5}{9}, \qquad P_{kPa} = 6.894757 \cdot P_{psi}$$

#### Timestamp Quality

Timestamps are the backbone of time-series quality. A single measurement can carry several times: the **device time** (when the sensor sampled), the **gateway time**, the **broker time**, and the **ingestion time**. Analytics should use the device or source event time, and retain the others for diagnostics.

| Problem | Detection | Remedy |
| --- | --- | --- |
| Naive (zone-less) timestamps | Parse check | Assign the documented zone, convert to UTC |
| Daylight-saving ambiguity | Repeated or missing local hours | Store and process in UTC |
| Clock skew | Systematic offset between event and arrival time | Estimate and correct the offset; fix time synchronization |
| Future timestamps | Event time later than arrival time plus tolerance | Reject or flag |
| Backward steps | Non-monotonic sequences within one source | Reorder by event time; flag resets |
| Irregular spacing | Spacing statistics | Resample to a regular grid where needed |

A simple skew estimate takes the offset between arrival and device times over a window:

$$\hat{\theta} = \mathrm{median}\left(t_{recv,i} - t_{dev,i}\right)$$

This includes transport delay, so the estimate is biased upward by typical latency. [Inference] A low percentile of the difference is often a better estimate of pure clock offset because the minimum-latency messages best approximate zero delay. The durable fix is proper time synchronization (NTP or, for tight requirements, IEEE 1588 Precision Time Protocol), whose achievable accuracy depends on network and hardware.

#### Example: An End-to-End Cleansing Function

This function applies checks in a fixed order (the first failing check wins), blanks flagged values, regularizes to a fixed grid, and fills only short gaps while marking imputed samples. The raw values remain in the upstream raw layer.

```python
from dataclasses import dataclass
import numpy as np
import pandas as pd

F_SENTINEL, F_BAD_Q, F_RANGE, F_SPIKE, F_RATE, F_IMPUTED = 1, 2, 4, 16, 8, 32

@dataclass
class TagRule:
    lo: float
    hi: float
    max_rate_per_s: float
    period: str = "1s"
    max_interp_gap: int = 3            # samples
    hampel_min_scale: float = 0.1      # engineering units, a few LSBs
    sentinels: tuple = (-9999.0, 9999.0, 32767.0, -32768.0)

def _hampel(s, window=11, k=3.0, min_scale=0.0):
    med = s.rolling(window, center=True, min_periods=1).median()
    mad = s.rolling(window, center=True, min_periods=1).apply(
        lambda w: np.median(np.abs(w - np.median(w))), raw=True)
    return (s - med).abs() > k * np.maximum(1.4826 * mad, min_scale)

def _rate(s, max_rate_per_s):
    dt = s.index.to_series().diff().dt.total_seconds()
    return (s.diff().abs() / dt) > max_rate_per_s

def cleanse_series(df: pd.DataFrame, rule: TagRule) -> pd.DataFrame:
    """df: UTC DatetimeIndex; columns 'value' (float) and 'quality' (str)."""
    d = df.sort_index()
    d = d[~d.index.duplicated(keep="last")].copy()
    d["dq_flags"] = 0

    def mark(mask: pd.Series, flag: int):
        hit = mask & (d["dq_flags"] == 0)          # first failing check wins
        d.loc[hit, "dq_flags"] = flag

    mark(d["value"].isin(rule.sentinels), F_SENTINEL)
    mark(d["quality"] != "good", F_BAD_Q)
    mark((d["value"] < rule.lo) | (d["value"] > rule.hi), F_RANGE)

    # Spike check on survivors, then rate check on what remains
    ok = d["dq_flags"] == 0
    spike = pd.Series(False, index=d.index)
    spike.loc[ok] = _hampel(d.loc[ok, "value"], min_scale=rule.hampel_min_scale)
    mark(spike, F_SPIKE)

    ok = d["dq_flags"] == 0
    rate = pd.Series(False, index=d.index)
    rate.loc[ok] = _rate(d.loc[ok, "value"], rule.max_rate_per_s)
    mark(rate, F_RATE)

    d.loc[d["dq_flags"] != 0, "value"] = np.nan

    # Regularize to a fixed grid; OR the flags within each bin
    g = d["value"].resample(rule.period).mean()
    bins = d.index.floor(rule.period)
    fl = (d["dq_flags"].groupby(bins)
            .agg(lambda x: int(np.bitwise_or.reduce(x.to_numpy())))
            .reindex(g.index, fill_value=0))

    # Fill only gaps no longer than max_interp_gap samples
    isna = g.isna()
    gap_len = isna.groupby((~isna).cumsum()).transform("sum")
    fillable = isna & (gap_len <= rule.max_interp_gap)
    interp = g.interpolate(method="time", limit_area="inside")
    clean = g.where(~fillable, interp)
    imputed = fillable & clean.notna()
    fl = fl.where(~imputed, fl | F_IMPUTED)

    return pd.DataFrame({"value": clean, "dq_flags": fl.astype(int)})
```

The fill step identifies each run of missing samples and fills it only if the whole run is short. This avoids a common behavior of a plain interpolation limit, which fills the first few samples of a long gap and leaves the rest.

**Example:** Illustrative input for a motor winding temperature (period 1 s, valid range −20 to 220 °C, sentinel 32767, `max_interp_gap = 3`).

| Time | Raw Value | Raw Quality | Note |
| --- | --- | --- | --- |
| 08:00:00 | 71.2 | good |  |
| 08:00:01 | 71.3 | good |  |
| 08:00:02 | 32767 | good | Sentinel |
| 08:00:03 | 71.5 | good |  |
| 08:00:04 | 71.4 | bad | Source flagged bad |
| 08:00:05 | (no sample) |  | Dropout |
| 08:00:06 | 71.8 | good |  |
| 08:00:07 | 250.0 | good | Out of range |
| 08:00:08 | 72.0 | good |  |

**Output** (illustrative, interpolated values rounded):



```
ts        value  dq_flags
08:00:00  71.2   0
08:00:01  71.3   0
08:00:02  71.4   33     (SENTINEL + IMPUTED)
08:00:03  71.5   0
08:00:04  71.6   34     (BAD_QUALITY + IMPUTED)
08:00:05  71.7   32     (IMPUTED; no sample received)
08:00:06  71.8   0
08:00:07  71.9   36     (OUT_OF_RANGE + IMPUTED)
08:00:08  72.0   0
```

Of 9 expected samples, 8 arrived (completeness 88.9%), but only 5 were valid measurements (usable fraction 55.6%). Completeness alone would have hidden the problem.

#### Outliers: Fault or Event?

Removing outliers blindly can erase real information. Corroborate before discarding:

| Evidence | Suggests |
| --- | --- |
| Single-sample excursion, neighbors normal, other related sensors normal | Sensor or transmission fault |
| Excursion sustained and consistent with related signals (for example current rises with temperature) | Real process event |
| Value pinned at a rail or sentinel | Instrument or conversion fault |
| Coincides with a logged event (startup, order change, maintenance) | Operational transient; label rather than delete |

For anomaly detection and failure prediction models, the "outliers" are often the training signal, so such points should be labeled and retained, with cleansing applied to a derived copy.

### Quality Flags Through Transformations

Quality should propagate through aggregations. For a time window with expected sample count $N_{exp}$ and $N_{good}$ good samples:

$$q_{window} = \frac{N_{good}}{N_{exp}}$$

A window might be labeled `good` if $q_{window} \ge 0.95$, `uncertain` if between 0.5 and 0.95, and `bad` otherwise. [Inference] These thresholds are illustrative and should be set per use case. Aggregated KPIs such as hourly OEE should carry the quality of their inputs, so consumers can see that a number was computed from partial data.

### Reference and Master Data Quality

Telemetry quality depends on the quality of the **context** that gives it meaning.

| Reference Data | Quality Risk | Control |
| --- | --- | --- |
| **Asset hierarchy** (site, area, line, cell) | Outdated after re-layout; duplicate assets | Single governed master; history-preserving versions |
| **Tag dictionary** (tag, unit, scaling, range) | Missing unit or wrong scaling | Mandatory fields; change approval |
| **Calibration records** | Missing dates or parameters | Link to CMMS; validity periods |
| **Product and recipe data** | Version mismatches | Versioned, effective-dated records |
| **Shift and calendar** | Time-zone and holiday errors | Single calendar source |

A **slowly changing dimension (SCD) Type 2** keeps each version of a master record with validity dates, so historical data is evaluated against the context that applied at that time.

### Statistical Monitoring and Drift

Continuous monitoring catches quality degradation that static rules miss.

**Control chart for null or reject rate (p-chart).** With average defect proportion $\bar{p}$ and $n$ records per period, the upper control limit is:

$$UCL = \bar{p} + 3\sqrt{\frac{\bar{p}(1-\bar{p})}{n}}$$

A period whose defect rate exceeds the UCL signals a statistically unusual change.

**Population Stability Index (PSI)** compares a current distribution to a reference over $B$ bins, where $p_i$ and $q_i$ are the current and reference bin proportions:

$$PSI = \sum_{i=1}^{B}\left(p_i - q_i\right)\ln\frac{p_i}{q_i}$$

Rule-of-thumb interpretations (below roughly 0.1 stable, above roughly 0.25 significant shift) are common but [Inference] conventional rather than universal. Kolmogorov-Smirnov tests and similar methods serve the same purpose. Drift can come from process changes, seasonal effects, recalibration, firmware updates, or silent sensor degradation, so a drift alert prompts investigation rather than automatic correction.

**Example:** Hourly quality metrics table (syntax varies by engine).

```sql
CREATE TABLE gold.dq_metrics_hourly AS
SELECT  t.asset_id,
        t.tag,
        date_trunc('hour', t.event_ts)                                   AS hour_ts,
        COUNT(*)                                                         AS n_received,
        3600.0 / r.expected_period_s                                     AS n_expected,
        COUNT(*) / (3600.0 / r.expected_period_s)                        AS completeness,
        SUM(CASE WHEN t.dq_flags = 0 THEN 1 ELSE 0 END) * 1.0
            / NULLIF(COUNT(*), 0)                                        AS validity,
        AVG(EXTRACT(EPOCH FROM (t.ingested_at - t.event_ts)))            AS mean_latency_s
FROM    silver.telemetry t
JOIN    ref.tag_rules    r ON r.tag = t.tag
GROUP   BY t.asset_id, t.tag, date_trunc('hour', t.event_ts), r.expected_period_s;
```

Duplicates can push the completeness ratio above 1.0, which is itself a useful indicator and another reason to monitor uniqueness separately.

### Operating Patterns for Reliable Quality

#### Write-Audit-Publish

The **write-audit-publish (WAP)** pattern writes new data to an isolated staging location, runs validation (the audit), and publishes only if the audit passes. Consumers never see unvalidated data.

```mermaid
flowchart TB
    W["Write batch to staging<br/>(isolated table or branch)"] --> A{"Audit<br/>Run validation suite"}
    A -->|all critical checks pass| P["Publish<br/>(atomic swap or merge)"]
    A -->|critical failure| H["Hold batch + alert owner"]
    H --> R["Investigate, fix rule or source"]
    R --> W
    P --> C["Consumers read published data"]
```

How isolation and atomic publication are implemented depends on the storage and table format, so verify the capabilities of the chosen platform.

#### Quarantine and Replay

Rejected records go to a **quarantine** (dead-letter) table holding the original payload, reject reason, rule identifier, and timestamps. A steward can then correct the rule, mapping, or master data and **replay** quarantined records through the pipeline. Silent dropping makes defects invisible.

#### Idempotent, Parameterized Validation

Validation and cleansing jobs should be **idempotent** (rerunning with the same input yields the same final state) and parameterized by data interval rather than by "now". This allows safe retries and reprocessing of historical windows after a rule changes.

#### Testing the Quality Logic

| Test Type | Purpose |
| --- | --- |
| **Unit tests** | Detector and transform functions on small synthetic series |
| **Property tests** | Invariants (cleansing is idempotent; flags only increase) |
| **Fault injection** | Insert known spikes, gaps, drift, duplicates, and confirm detection |
| **Regression tests** | Compare outputs before and after a rule change on fixed inputs |
| **Contract tests** | Producers and consumers agree on schema and semantics |

```python
import numpy as np
import pandas as pd

def test_hampel_detects_injected_spike():
    idx = pd.date_range("2026-10-06", periods=200, freq="1s", tz="UTC")
    x = pd.Series(50 + np.random.default_rng(0).normal(0, 0.1, 200), index=idx)
    x.iloc[100] += 25                                  # injected fault
    flags = flag_hampel(x, window=11, k=3.0, min_scale=0.05)
    assert bool(flags.iloc[100])
    assert flags.mean() < 0.05                         # few false positives
```

### Governance and Organization

| Element | Description |
| --- | --- |
| **Data owner** | Accountable for a dataset's quality and fitness (for example the line or process owner) |
| **Data steward** | Maintains definitions, rules, and resolves quarantined issues |
| **Data custodian / platform team** | Operates the pipelines and infrastructure |
| **Data contract** | Versioned agreement on schema, semantics, freshness, and quality targets between producer and consumer |
| **Quality SLOs** | Measurable targets, for example completeness at least 99% for critical tags, event-to-availability latency below an agreed limit |
| **Issue workflow** | Detect, triage, assign, fix at source, verify, close, with a record of root cause |
| **Change management** | Reviewed changes to rules, tag mappings, and calibration parameters |
| **Audit trail** | Immutable log of corrections, rule versions, and approvals |

Many quality programs cite a "1-10-100" cost escalation (cost grows sharply the later a defect is found). [Unverified] The figures are a heuristic rather than a measured law, but the direction is well supported in practice: catching defects at the source or the first gate is cheaper than correcting analyses and decisions built on bad data.

In regulated environments, corrections to records must be attributable, justified, and traceable, and original data must be preserved (ALCOA+ principles). Confirm the specific electronic-record requirements with the site's quality and compliance functions.

### Quality and Machine Learning

| Concern | Guidance |
| --- | --- |
| **Label quality** | Verify failure and downtime labels against maintenance logs; late or inconsistent labeling is a leading source of weak models |
| **Train-serve skew** | Apply identical cleansing and feature logic offline and online |
| **Leakage** | Avoid imputation or smoothing that uses future samples when the model will score in real time |
| **Missingness as signal** | Keep indicator features (was this imputed?) when missingness correlates with state |
| **Class imbalance and representativeness** | Ensure rare faults are represented; do not clean them away |
| **Drift monitoring** | Track input distributions (PSI, KS) and model performance against ground truth |
| **Sensor degradation** | Monitor the health of inputs, since a failing sensor can look like a model failure |

### Security and Safety Considerations

- **Data integrity as a security property.** Tampered or injected sensor data can mislead operators and models. Authentication, authorization, and integrity protection on the data path (for example TLS and signed or access-controlled publishers) complement quality checks.
- **Anomalous but valid-looking data.** Statistical checks can reveal injected values that violate physical consistency (for example a temperature that contradicts related flows and powers).
- **Analytics-layer cleansing is not a safety function.** Safety-critical plausibility checks, voting (for example 2-out-of-3 sensor logic), and trips must run in safety-rated controllers according to functional safety practice. Data cleaned for analytics must never feed back into protection or closed-loop control without independent validation.
- **Least privilege.** Cleansing jobs should read raw data and write only to curated locations, and no job should hold write access to production control systems.

### Tooling Landscape

[Inference] Tool capabilities and APIs change quickly, so verify features and versions against current documentation before selection.

| Function | Example Tools |
| --- | --- |
| Schema and record validation | JSON Schema, Pydantic, Avro or Protobuf schemas |
| DataFrame validation | Pandera |
| Declarative data tests | Great Expectations, Soda, dbt tests, Deequ (Spark) |
| Drift and data profiling | Evidently, profiling libraries, custom SQL |
| Streaming validation | Spark Structured Streaming, Apache Flink, Kafka Streams |
| Edge validation and contextualization | Node-RED, edge DataOps platforms, custom gateway services |
| Orchestration | Apache Airflow, Dagster, Prefect |
| Lineage and metadata | OpenLineage, data catalogs |
| Master data management | MDM platforms, governed reference tables |

### Common Pitfalls

- **Cleansing in place:** Overwriting raw data destroys evidence and prevents reprocessing.
- **Deleting instead of flagging:** Consumers cannot judge or override decisions they cannot see.
- **Confusing alarm limits with validity limits:** Valid abnormal readings are discarded exactly when they matter most.
- **Treating every outlier as an error:** Real process upsets and early fault signatures are removed.
- **Unbounded imputation:** Long gaps filled with held or interpolated values hide outages and create false stability.
- **Ignoring quantization:** Detectors with zero tolerance flag healthy, low-resolution signals.
- **Smoothing before diagnostics:** Filters erase impulses and shift peak timing.
- **Ignoring timestamps:** Skew, naive times, and daylight-saving errors misalign signals and corrupt joins and labels.
- **Rollover and reset confusion:** Counter wraps produce enormous false production counts.
- **Static thresholds forever:** Equipment, recipes, and instrumentation change, and so should the rules.
- **Silent drops:** Without quarantine and metrics, quality problems stay invisible.
- **Composite scores that hide failures:** A high average can mask a critical dimension failure.
- **Fixing downstream only:** Repeatedly cleaning the same defect downstream is costlier than correcting its source.
- **Using analytics cleansing for safety decisions:** Safety functions belong in safety-rated control systems.
- **Retroactive calibration correction:** Applying one calibration across periods that had different calibrations introduces errors.

**Key Points**

- **Data quality** is fitness for use, measured through dimensions such as completeness, validity, accuracy, consistency, uniqueness, timeliness, integrity, and plausibility.
- **Profiling** informs rule design, **validation** gates data at each layer, **cleansing** remediates defects, and **monitoring** keeps quality visible over time.
- Keep **raw data immutable**, flag defects with explicit codes (for example bitmask flags), and record every correction in an audit trail.
- Industrial defects include gaps, duplicates, spikes, flatlines, drift, saturation, sentinel values, unit errors, counter rollover, and timestamp problems, each with specific detectors such as range, rate-of-change, Hampel, CUSUM, and run-length checks.
- **Validity limits** (sensor credibility) are distinct from **alarm limits** (process intervention), and the first should never be replaced by the second.
- **Cross-sensor and physics-based validation** (voting, mass balance, data reconciliation with a global test) catches errors that single-signal checks miss.
- Fill only **short gaps**, mark imputed values, and avoid leakage-prone imputation for machine learning.
- Use **write-audit-publish**, **quarantine and replay**, idempotent parameterized jobs, and tested rules to make quality enforcement reliable.
- **Governance** (ownership, stewardship, data contracts, SLOs, change control) turns one-off cleanups into a sustained capability, and regulated sites add ALCOA+ and electronic-record obligations.
- Analytics-layer validation does not replace **safety-rated plausibility and voting** in controllers, and cleansed data must not drive protective or closed-loop control without independent validation.

**Conclusion**

Data quality in CPS and Industry 4.0 is an engineering discipline rather than a one-time cleanup. Defects originate in physical instruments, controllers, networks, and human processes, so effective programs combine measurement-aware detection, layered validation gates, transparent and reversible cleansing, and continuous monitoring with clear ownership. Preserving raw data, flagging instead of silently altering, validating against physics as well as syntax, and fixing problems at their source keep the downstream dashboards, KPIs, and models trustworthy. Quality rules, thresholds, and calibration logic are living artifacts, and they require the same versioning, testing, and review as any other production software.

**Related Topics**

- Measurement uncertainty and instrument calibration management
- Sensor fault detection and diagnosis (FDD)
- Time synchronization (NTP, IEEE 1588 PTP) and timestamp governance
- Process data reconciliation and gross error detection
- Time-series anomaly detection and robust statistics
- Imputation methods for multivariate time series
- Data contracts, schema registries, and schema evolution
- Great Expectations, Soda, Deequ, and dbt testing patterns
- Write-audit-publish and table-format branching
- Data lineage, metadata management, and OpenLineage
- Master data management for asset and product hierarchies
- Data drift and concept drift monitoring for industrial ML
- ALCOA+ data integrity and electronic records in regulated manufacturing
- Functional safety and sensor voting architectures (for example 2oo3)
- OPC UA information modeling and StatusCode handling