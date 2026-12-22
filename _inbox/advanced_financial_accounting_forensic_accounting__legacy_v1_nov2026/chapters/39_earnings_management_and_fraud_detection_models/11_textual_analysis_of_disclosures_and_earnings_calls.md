## Textual Analysis of Disclosures and Earnings Calls


### Overview

**Textual analysis** applies computational linguistics, statistics, and machine learning to the narrative parts of corporate communication. These include SEC filings (10-K, 10-Q, 8-K), Management's Discussion and Analysis (MD&A), risk factors, footnotes, press releases, and **earnings conference call** transcripts and audio. Numeric screens such as accrual models and manipulation scores use only the financial statements. Text-based screens use the narrative that surrounds the numbers, which managers control with discretion.

In forensic accounting, text serves four purposes:

1. **Detecting impression management.** Examples are inflated tone, obfuscating complexity, and selective emphasis.
2. **Detecting deception cues.** Examples are linguistic patterns in spontaneous speech, such as the analyst Q&A.
3. **Detecting change.** Examples are silent edits to boilerplate, new risk language, and dropped disclosures.
4. **Triangulating numeric red flags.** Text can explain, corroborate, or contradict the signals from accrual and ratio analysis.

**Key Points**

- Narrative disclosures carry information beyond the financial statements. Their content, tone, complexity, and changes can all be measured.
- **Dictionary methods** (for example, the Loughran-McDonald finance lexicon) are transparent and reproducible. **Machine learning and transformer methods** capture context but need careful validation.
- General-purpose sentiment dictionaries misclassify many finance terms. Loughran and McDonald (2011, *Journal of Finance*) showed that a large share of words tagged negative by a general-purpose dictionary are not negative in financial usage. Terms such as "liability," "tax," "cost," and "capital" are examples.
- Complex or less readable filings have been linked to lower and less persistent earnings (Li, 2008, *Journal of Accounting and Economics*). One explanation is the **obfuscation hypothesis**: managers may hide adverse information in dense text (Bloomfield, 2008).
- The **earnings call Q&A** is less scripted than the prepared remarks, so research on deception cues concentrates on it (Larcker and Zakolyukina, 2012, *Journal of Accounting Research*).
- Text-based indicators produce many false positives and give probabilistic, not conclusive, evidence. Effect sizes, directions, and predictive power vary with sample, period, and method.
- Firms can adapt their language once it is known that machines read it, so measures can lose power over time [Inference].

### Conceptual Foundations

#### Why Narrative Disclosure Matters

Financial statements follow standardized formats, but managers have discretion over the narrative. That discretion is the source of forensic information.

| Theory | Core Idea | Textual Implication |
| --- | --- | --- |
| Obfuscation or incomplete revelation (Bloomfield, 2008) | Managers may disclose bad news in a way that is costly to decode | Lower readability and greater length when performance is poor |
| Impression management | Managers shape perception through tone, emphasis, and attribution | Abnormally positive tone relative to fundamentals |
| Cognitive load and deception psychology | Deception is mentally demanding and can alter word choice and speech patterns | Changes in pronoun use, hedging, emotion words, and specificity in spontaneous speech |
| Information content and price discovery | Language conveys information about future cash flows and risk | Tone and similarity changes associated with later returns and earnings |
| Boilerplate and "lazy" disclosure | Stable text signals stable operations; unusual edits signal something new | Large year-over-year changes in specific sections |

#### Distinguishing Information from Manipulation

A shift in tone or complexity has more than one possible explanation. A firm with deteriorating operations may legitimately use more cautious language. The forensic task is to identify language that is **abnormal given fundamentals** and then investigate. For this reason, much applied work models "expected" language from financial characteristics and treats the residual as the signal.

### Data Sources and Corpus Construction

| Source | Content | Forensic Value | Practical Notes |
| --- | --- | --- | --- |
| Form 10-K and 10-Q | Business description, risk factors (Item 1A), MD&A (Item 7), market risk (Item 7A), financial statement notes, controls (Item 9A) | Year-over-year change, tone, specificity, internal-control language | Available through SEC EDGAR; follow SEC fair-access guidance (identify yourself in the request header and respect rate limits) |
| Form 8-K | Event-driven disclosures, including Item 4.02 (non-reliance on previously issued financials) and auditor changes | Restatement and auditor-change signals | Often terse; high information density |
| Earnings press release | Management's first narrative about results | Tone management, non-GAAP emphasis | Pairs with the call that follows |
| Earnings call transcript | Prepared remarks plus analyst Q&A | Spontaneous-speech cues, evasiveness, analyst concerns | Commercial vendors provide transcripts; formats and speaker labels vary |
| Earnings call audio | Vocal characteristics | Vocal emotion and stress cues | Requires audio data; evidence is mixed |
| SEC comment letters and responses | Regulator questions and company replies | Areas of regulatory concern | Released after a delay |
| Auditor's report | Opinion, going-concern language, critical audit matters (CAMs) | Auditor-flagged risk areas | CAMs apply under PCAOB AS 3101 for applicable audits |
| Regulation G reconciliations and non-GAAP disclosures | Adjustments from GAAP to non-GAAP | Aggressive adjustments and shifting definitions | Compare definitions across periods |

#### Section-Level Targets for Forensic Review

| Section | What to Examine |
| --- | --- |
| Risk factors | New, removed, or reworded risks; generic versus firm-specific wording |
| MD&A | Explanations for revenue, margin, and accrual movements; critical accounting estimates; changes in estimate language |
| Footnotes | Revenue recognition policies, changes in estimates, related parties, contingencies, going-concern language |
| Controls section | Material weakness language; changes in remediation wording |
| Legal proceedings | Added or expanded litigation disclosure |

### Preprocessing Pipeline

1. **Retrieve and version.** Store the filing date, filing type, accession identifier, and original raw text so that results are reproducible.
2. **Strip markup.** Remove HTML, tables, and exhibits that distort word counts. Decide explicitly whether numeric tables are in or out of scope.
3. **Segment into items.** Parse items and subsections with rules or regular expressions. Filing formats vary, so validate parsing on a sample.
4. **Segment calls.** Separate prepared remarks from Q&A and tag each turn by speaker (CEO, CFO, analyst, operator).
5. **Normalize.** Lowercase, tokenize, and handle numbers, hyphens, and abbreviations consistently.
6. **Handle negation.** A positive word following "not" or "no" reverses meaning. Common practice is a window of a few preceding tokens.
7. **Handle boilerplate.** Remove standard safe-harbor text and legal disclaimers when they would swamp the signal.
8. **Build document-term representations.** Use counts, term frequency-inverse document frequency (tf-idf) weights, or embeddings, depending on the method.

**Key Points on Pitfalls**

- Parsing errors can create fake "changes" between filings, such as a missed section or duplicated text.
- Document length grows over time for many firms, so raw counts mislead. Use rates (per word) or proportions.
- The lexicon version and the vintage of text should be recorded, because results can change when either is updated.

### Core Techniques

#### Dictionary-Based Tone and Category Measures

The **Loughran-McDonald (LM) master dictionary** classifies words into finance-specific categories, including positive, negative, uncertainty, litigious, strong modal, weak modal, and constraining. It is maintained by the Notre Dame Software Repository for Accounting and Finance.

Common tone measures for a document with $P$ positive words, $N$ negative words, and $W$ total words:

$$NT = \frac{P - N}{P + N}$$



$$NT_W = \frac{P - N}{W}$$

The first is bounded between -1 and 1 and ignores document length. The second is a rate normalized by length. Report which version you use.

**Term weighting.** Loughran and McDonald (2011) propose a tf-idf variant so that very common words do not dominate. For term $i$ in document $j$ with term count $tf_{i,j} \ge 1$:

$$w_{i,j} = \frac{1 + \log(tf_{i,j})}{1 + \log(\overline{tf}_j)} \cdot \log\left(\frac{N}{df_i}\right)$$

where $\overline{tf}_j$ is the average term count in document $j$, $N$ is the number of documents in the corpus, and $df_i$ is the number of documents containing term $i$. The weight is 0 when $tf_{i,j} = 0$.

**Abnormal tone.** To isolate managerial discretion, regress tone on fundamentals and use the residual (an approach in the spirit of Huang, Teoh and Zhang, 2014, *The Accounting Review*):

$$TONE_{it} = \beta_0 + \beta' X_{it} + \epsilon_{it}$$

where $X_{it}$ includes variables such as return on assets, earnings changes, size, market-to-book, and returns. The residual $\hat{\epsilon}_{it}$ is the abnormal tone. The research design, including which controls to include, affects results.

| Category | Typical Forensic Reading | Caution |
| --- | --- | --- |
| Negative | Rising negative language can foreshadow trouble | Many firms use negative words for legitimate risk disclosure |
| Uncertainty | Hedged language can reduce accountability | Natural in volatile industries |
| Litigious | Legal exposure | Boilerplate legal text can distort counts |
| Weak modal ("may," "might," "could") | Tentative or non-committal statements | Safe-harbor language inflates counts |
| Strong modal ("will," "must") | Confident commitments | May be promotional |
| Constraining | Debt covenant or contractual limits | Useful for covenant-pressure signals |

#### Readability and Complexity

The **Gunning Fog Index** estimates the years of formal education needed to understand a text on first reading:

$$Fog = 0.4\left(\frac{W}{S} + 100 \cdot \frac{C}{W}\right)$$

where $W$ is the word count, $S$ the sentence count, and $C$ the count of "complex" words (three or more syllables). Li (2008) used Fog and related measures to link lower readability to lower and less persistent earnings.

Loughran and McDonald (2014, *Journal of Finance*) criticize standard readability formulas for business text because many multi-syllable words (such as "company," "financial," or "management") are not hard for investors to understand. They propose using **10-K file size** as a simple, transparent proxy for disclosure burden.

| Measure | Idea | Strength | Weakness |
| --- | --- | --- | --- |
| Fog Index | Sentence length and word complexity | Widely used, easy to compute | Inflated by common finance terms |
| Flesch-Kincaid grade level | Syllables and sentence length | Easy to compute | Same weakness as Fog |
| File size | Total bytes of the filing | Robust, no parsing assumptions | Reflects exhibits and formatting too |
| Bog Index | Combines sentence length, pet words, and other style features | Tailored to financial prose | Requires specialized implementation |

#### Document Similarity and Change Detection

Represent each document as a vector of term counts or tf-idf weights, then measure **cosine similarity**:

$$\cos\theta = \frac{\mathbf{A}\cdot\mathbf{B}}{\|\mathbf{A}\|\,\|\mathbf{B}\|}$$

A value of 1 means identical term profiles; lower values mean greater change. Cohen, Malloy and Nguyen (2020, *Journal of Finance*, "Lazy Prices") reported that firms making large year-over-year changes to 10-K and 10-Q language tended to underperform later, and that the market responded slowly to the change. Exact magnitudes depend on specification.

Other similarity and change measures include:

- Jaccard similarity on word or phrase sets.
- Minimum edit distance on sentences.
- Sentence-level diffing to locate precisely which sentences were added or deleted.
- Embedding-based similarity that captures meaning rather than wording.

**Forensic use.** Compare each section to its own prior version and to peer firms' versions. A change in the risk-factor section combined with unchanged operations deserves attention. A change confined to the controls or revenue-recognition language deserves a closer look.

Hoberg and Lewis (2017, *Journal of Corporate Finance*) examined whether fraudulent firms produce abnormal MD&A disclosure relative to industry peers, which supports using peer-relative text benchmarks.

#### Specificity, Forward-Looking Statements, and Hedging

- **Specificity.** Counts of numbers, dates, names, and quantitative detail in an explanation. Vague explanations of results can signal evasion.
- **Forward-looking statements.** Li (2010, *Journal of Accounting Research*) used a naive Bayes classifier to measure the information content of forward-looking statements in filings.
- **Hedging.** Counts of weak modals and tentative language.
- **Non-GAAP prominence.** Share of the narrative devoted to adjusted measures relative to GAAP measures.

#### Topic Modeling

**Latent Dirichlet Allocation (LDA)** treats each document as a mixture of latent topics and each topic as a distribution over words. It lets a researcher measure what a filing is about without a predefined dictionary.

Brown, Crowley and Elliott (2020, *Journal of Accounting Research*) used topic content from 10-K text to detect financial misreporting. The idea is that misreporting firms may allocate attention differently across topics from comparable honest firms. Topic choices, number of topics, and preprocessing all affect results.

#### Supervised Machine Learning

| Approach | Description | Notes |
| --- | --- | --- |
| Bag-of-words plus regularized logistic regression | Words or n-grams as features, with L1 or L2 penalty | Interpretable; baseline |
| Naive Bayes | Probabilistic word-based classifier | Fast; used in forward-looking statement classification |
| Tree ensembles | Boosted trees on text-derived and financial features | Often combined with numeric accrual and ratio variables |
| Word embeddings and sentence embeddings | Dense vectors capturing context | Need domain-specific training or fine-tuning |
| Fine-tuned transformers (for example, FinBERT-style models) | Pretrained language models adapted to financial text | Often outperform dictionaries on sentiment benchmarks but need validation on the target task |
| Large language models used zero-shot or few-shot | Prompted classification, summarization, and extraction | Behavior may vary across model versions; consider look-ahead bias if the model's training data includes post-event information [Inference] |

Purda and Skillicorn (2015, *Contemporary Accounting Research*) combined bag-of-words features with accounting variables to assess fraud detection and reported that text added information beyond the financial variables.

### Earnings Call Analysis

#### Structure of a Call

An earnings call has two segments with different forensic properties:

| Segment | Character | Forensic Interpretation |
| --- | --- | --- |
| Prepared remarks | Scripted, reviewed by investor relations and legal staff | Best for tone management and strategic framing |
| Question-and-answer | Spontaneous, unscripted responses to analysts | Better for spontaneous-speech cues, evasion, and unprepared reactions |

Matsumoto, Pronk and Roelofsen (2011, *The Accounting Review*) found that the Q&A portion contains incremental information beyond the prepared presentation, and that its informativeness differs with firm characteristics.

#### Deception Cues in Executive Speech

Larcker and Zakolyukina (2012) built linguistic models from CEO and CFO responses in the Q&A, labeling calls linked to later restatements as potentially deceptive. They studied categories such as:

- General-knowledge references and shareholder-value references
- Positive and negative emotion words, including extreme versions
- Pronoun use (first-person singular, first-person plural, third-person)
- Hesitation, certainty, and tentative words
- Assent and negation words

The authors reported that the models had modest but statistically significant predictive ability. Reported associations include more references to general knowledge and fewer references to shareholder value among deceptive executives. Directions and strengths of individual cues can differ by role (CEO versus CFO) and by sample, so verify against the original paper before relying on a specific cue.

**Key Points**

- Deception cues are probabilistic. Honest speakers can show the same patterns when nervous or uncertain.
- Cues should be evaluated relative to the same executive's baseline in prior calls where possible.
- Language in a single call is weak evidence. Patterns across multiple calls and corroborating numeric red flags carry more weight.

#### Call-Level Indicators

| Indicator | How to Compute | Red-Flag Pattern |
| --- | --- | --- |
| Q&A net tone versus prepared-remarks net tone | $NT_{Q\&A} - NT_{prepared}$ | Prepared remarks much more positive than spontaneous answers |
| Abnormal tone | Residual from tone-on-fundamentals regression | Persistently positive residual |
| Analyst-question negativity | Net tone of analyst questions | Analysts increasingly skeptical while management tone stays upbeat |
| Answer length and directness | Words per answer; overlap between question terms and answer terms | Long answers with low overlap with the question |
| Hedging rate | Weak-modal and uncertainty words per 1,000 words | Rising hedging while results are described as strong |
| Pronoun pattern | Rates of first-person singular, first-person plural, and third-person pronouns | Shift from "I" to "we" or "they" when discussing problems [Inference] |
| Topic avoidance | Topics raised by analysts that go unanswered | Repeated deflection on a specific topic, such as receivables or reserves |
| Non-GAAP emphasis | Share of mentions of adjusted versus GAAP measures | Increasing reliance on adjusted metrics |
| Manager-specific optimism | Executive-specific persistent tone relative to peers | Davis, Ge, Matsumoto and Zhang (2015, *Review of Accounting Studies*) find that individual managers have persistent tone styles, so baseline per executive |

#### Vocal and Audio Cues

Mayew and Venkatachalam (2012, *Journal of Finance*) analyzed managers' vocal emotion in earnings calls and found associations with future performance and returns. Hobson, Mayew and Venkatachalam (2012, *Journal of Accounting Research*) studied vocal markers of cognitive dissonance as indicators of misreporting. Results here are mixed and depend on the voice-analysis software. Treat vocal features as exploratory and validate before using them in any formal analysis.

### Worked Examples

#### Example 1: Net Tone Comparison

**Example**

Cascade Holdings (hypothetical) has the following counts in the Q&A section of two consecutive quarterly calls.

| Metric | Prior Quarter | Current Quarter |
| --- | --- | --- |
| Total words | 4,000 | 4,000 |
| Positive words ($P$) | 90 | 60 |
| Negative words ($N$) | 70 | 120 |

$$NT_{prior} = \frac{90 - 70}{90 + 70} = 0.125$$



$$NT_{current} = \frac{60 - 120}{60 + 120} = -0.333$$

Rate-based version:

$$NT_{W,prior} = \frac{20}{4000} = 0.0050 \qquad NT_{W,current} = \frac{-60}{4000} = -0.0150$$

**Output**

| Measure | Prior | Current | Change |
| --- | --- | --- | --- |
| Net tone (bounded) | 0.125 | -0.333 | -0.458 |
| Net tone (per word) | 0.0050 | -0.0150 | -0.0200 |

**Interpretation.** Tone in the spontaneous Q&A deteriorated sharply. If the prepared remarks stayed upbeat, the gap between scripted and spontaneous tone widens and warrants a closer look at which analyst questions drove the negative language.

#### Example 2: Readability

**Example**

A 500-word MD&A excerpt:

| Metric | Prior Year | Current Year |
| --- | --- | --- |
| Words $W$ | 500 | 500 |
| Sentences $S$ | 28 | 25 |
| Complex words $C$ | 65 | 90 |

Current year:

$$Fog = 0.4\left(\frac{500}{25} + 100 \cdot \frac{90}{500}\right) = 0.4(20 + 18) = 15.2$$

Prior year:

$$Fog = 0.4\left(\frac{500}{28} + 100 \cdot \frac{65}{500}\right) = 0.4(17.857 + 13) \approx 12.34$$

**Output**

| Year | Fog Index |
| --- | --- |
| Prior | 12.34 |
| Current | 15.20 |

The excerpt became harder to read by roughly 2.9 grade levels. Under the obfuscation hypothesis this is a prompt to check whether the section covers deteriorating results, but because Fog is inflated by ordinary finance vocabulary, compare against the firm's own history and industry peers before reading anything into the number.

#### Example 3: Document Similarity

**Example**

Two term-count vectors over four risk-factor terms:

- Prior year: $\mathbf{A} = [3, 1, 0, 2]$
- Current year: $\mathbf{B} = [2, 0, 1, 2]$

$$\mathbf{A}\cdot\mathbf{B} = 6 + 0 + 0 + 4 = 10$$



$$\|\mathbf{A}\| = \sqrt{9 + 1 + 0 + 4} = \sqrt{14} \approx 3.742 \qquad \|\mathbf{B}\| = \sqrt{4 + 0 + 1 + 4} = 3$$



$$\cos\theta = \frac{10}{3.742 \times 3} \approx 0.891$$

**Output**

Cosine similarity is about 0.891. In practice similarity is computed on thousands of terms and compared with the firm's historical distribution and with peers. A value that is low relative to the firm's own year-over-year history marks the section for sentence-level diffing.

#### Example 4: Abnormal Tone Screening

**Example**

A regression of Q&A tone on fundamentals predicts a net tone of 0.05 for a firm. The observed value is 0.20, and the residual standard deviation across industry peers is 0.08.

$$\hat{\epsilon} = 0.20 - 0.05 = 0.15 \qquad z = \frac{0.15}{0.08} = 1.875$$

**Output**

The firm's tone is about 1.9 standard deviations more positive than fundamentals predict. This alone is not a conclusion. It prioritizes the firm for review of receivables, reserves, and non-GAAP adjustments.

### Python Implementation

```python
import re
import numpy as np
import pandas as pd
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity

# Illustrative mini-lexicons only. In practice, load the full Loughran-McDonald master dictionary.
LEX = {
    "positive": {"achieve", "improve", "strong", "gain", "profitable", "success", "opportunity", "enhance"},
    "negative": {"loss", "decline", "impairment", "adverse", "weak", "default", "failure", "restate"},
    "uncertainty": {"approximately", "may", "might", "uncertain", "possible", "depend", "believe", "could"},
}
NEGATORS = {"no", "not", "never", "none", "neither", "nobody", "nothing", "cannot"}
FIRST_SING = {"i", "me", "my", "mine"}
FIRST_PLUR = {"we", "us", "our", "ours"}
THIRD = {"he", "she", "they", "them", "their", "its"}

def tokenize(text: str):
    return re.findall(r"[a-z]+(?:'[a-z]+)?", text.lower())

def split_sentences(text: str):
    return [s for s in re.split(r"(?<=[.!?])\s+", text.strip()) if s]

def count_syllables(word: str) -> int:
    """Heuristic vowel-group syllable counter; approximate."""
    groups = re.findall(r"[aeiouy]+", word.lower())
    n = len(groups)
    if word.lower().endswith("e") and not word.lower().endswith(("le", "ee")) and n > 1:
        n -= 1
    return max(n, 1)

def fog_index(text: str) -> float:
    sents, toks = split_sentences(text), tokenize(text)
    if not sents or not toks:
        return float("nan")
    complex_words = sum(1 for t in toks if count_syllables(t) >= 3)
    return 0.4 * (len(toks) / len(sents) + 100 * complex_words / len(toks))

def tone_metrics(tokens):
    pos = neg = unc = 0
    for i, t in enumerate(tokens):
        window = tokens[max(0, i - 3):i]
        negated = any(w in NEGATORS or w.endswith("n't") for w in window)
        if t in LEX["positive"]:
            if negated:
                neg += 1          # "not strong" is treated as negative
            else:
                pos += 1
        elif t in LEX["negative"]:
            neg += 1
        if t in LEX["uncertainty"]:
            unc += 1
    w = max(len(tokens), 1)
    return {
        "pos": pos, "neg": neg,
        "net_tone": (pos - neg) / (pos + neg) if (pos + neg) else 0.0,
        "net_tone_w": (pos - neg) / w,
        "uncertainty_rate": unc / w,
    }

def pronoun_rates(tokens):
    w = max(len(tokens), 1)
    return {
        "first_sing": sum(t in FIRST_SING for t in tokens) / w,
        "first_plur": sum(t in FIRST_PLUR for t in tokens) / w,
        "third": sum(t in THIRD for t in tokens) / w,
    }

def split_call(transcript: str):
    """Split prepared remarks from Q&A. Assumes a recognizable Q&A marker; verify per vendor format."""
    m = re.search(r"question[- ]and[- ]answer", transcript, flags=re.I)
    if not m:
        return transcript, ""
    return transcript[:m.start()], transcript[m.end():]

def call_features(transcript: str) -> dict:
    prepared, qa = split_call(transcript)
    out = {}
    for name, part in (("prep", prepared), ("qa", qa)):
        toks = tokenize(part)
        out.update({f"{name}_{k}": v for k, v in tone_metrics(toks).items()})
        out.update({f"{name}_{k}": v for k, v in pronoun_rates(toks).items()})
        out[f"{name}_fog"] = fog_index(part) if part.strip() else float("nan")
        out[f"{name}_words"] = len(toks)
    out["tone_gap"] = out["prep_net_tone"] - out["qa_net_tone"]   # scripted vs spontaneous
    return out

def doc_similarity(prev_text: str, curr_text: str, corpus=None) -> float:
    """TF-IDF cosine similarity. Fit IDF on a larger corpus when available."""
    vec = TfidfVectorizer(stop_words="english", ngram_range=(1, 2), sublinear_tf=True)
    vec.fit(corpus if corpus is not None else [prev_text, curr_text])
    X = vec.transform([prev_text, curr_text])
    return float(cosine_similarity(X[0], X[1])[0, 0])

def abnormal_tone(df: pd.DataFrame, tone_col: str, controls: list) -> pd.Series:
    """Residual of tone regressed on fundamentals (pooled OLS with intercept)."""
    d = df.dropna(subset=[tone_col] + controls)
    X = np.column_stack([np.ones(len(d))] + [d[c].to_numpy() for c in controls])
    beta, *_ = np.linalg.lstsq(X, d[tone_col].to_numpy(), rcond=None)
    resid = d[tone_col].to_numpy() - X @ beta
    return pd.Series(resid, index=d.index, name="abnormal_tone")

def peer_zscore(df: pd.DataFrame, col: str, group=("sic2", "fyear")) -> pd.Series:
    g = df.groupby(list(group))[col]
    return (df[col] - g.transform("mean")) / g.transform("std")

def precision_at_k(y_true, scores, k: int) -> float:
    """Share of true positives among the top-k scored firms; useful for low base rates."""
    order = np.argsort(-np.asarray(scores))[:k]
    return float(np.mean(np.asarray(y_true)[order]))
```

**Usage Notes**

- The mini-lexicons above are for illustration. Production use requires the full LM master dictionary, with word forms and inflections handled consistently.
- The syllable counter is a heuristic and will miscount some words. Use a library or pronunciation dictionary when precision matters.
- Validate the Q&A splitter on each vendor's transcript format. Markers and speaker labels vary.
- Fit tf-idf IDF weights on a representative corpus, not on two documents, when computing similarity for research.
- Record library versions and lexicon versions. Output can change with preprocessing choices.

### Forensic Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" width="700" height="250" role="img" aria-label="Textual analysis forensic pipeline (svg_diagram)">
<title>Textual Analysis Forensic Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="700" height="250" fill="#ffffff" />
<text x="350" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Textual Analysis Forensic Pipeline (svg_diagram)</text>
<rect x="15" y="80" width="120" height="80" fill="#dbe9f6" stroke="#555555" />
<text x="75" y="110" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">1. Collect</text>
<text x="75" y="128" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Filings, calls,</text>
<text x="75" y="143" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">press releases</text>
<rect x="155" y="80" width="120" height="80" fill="#e8e0f3" stroke="#555555" />
<text x="215" y="110" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">2. Parse</text>
<text x="215" y="128" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Sections, speakers,</text>
<text x="215" y="143" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">tokens</text>
<rect x="295" y="80" width="120" height="80" fill="#fff2cc" stroke="#555555" />
<text x="355" y="110" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">3. Measure</text>
<text x="355" y="128" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Tone, Fog, change,</text>
<text x="355" y="143" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">topics, cues</text>
<rect x="435" y="80" width="120" height="80" fill="#fde7b0" stroke="#555555" />
<text x="495" y="110" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">4. Benchmark</text>
<text x="495" y="128" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Own history, peers,</text>
<text x="495" y="143" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">fundamentals</text>
<rect x="575" y="80" width="110" height="80" fill="#f6c6c0" stroke="#555555" />
<text x="630" y="110" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">5. Investigate</text>
<text x="630" y="128" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Link to accounts,</text>
<text x="630" y="143" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">test transactions</text>
<line x1="135" y1="120" x2="153" y2="120" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="275" y1="120" x2="293" y2="120" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="415" y1="120" x2="433" y2="120" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="555" y1="120" x2="573" y2="120" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="350" y="205" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Text signals prioritize firms and sections; they do not prove misstatement</text>
<text x="350" y="225" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Corroborate with numeric screens and account-level evidence</text>
</svg>

```mermaid
flowchart TD
    A["Define scope: firm, period, documents"] --> B["Retrieve filings, transcripts, press releases"]
    B --> C["Parse sections and speakers"]
    C --> D["Compute features: tone, Fog, similarity, hedging, topics"]
    D --> E["Estimate expected language from fundamentals"]
    E --> F["Compute abnormal measures and peer z-scores"]
    F --> G{"Extreme or persistent anomaly?"}
    G -->|"No"| H["Routine monitoring"]
    G -->|"Yes"| I["Locate responsible sections and sentences"]
    I --> J{"Corroborated by numeric screens?"}
    J -->|"Accruals, receivables, cash flow divergence"| K["Targeted account-level procedures"]
    J -->|"No corroboration"| L["Expand text review and document rationale"]
    K --> M["Recompute indicators on adjusted data"]
    L --> M
    M --> N["Report findings and escalate if warranted"]
```

#### Step-by-Step Application

1. **Define the question.** Is the goal screening many firms, or investigating one firm's disclosures?
2. **Build the corpus.** Include at least several years of filings and calls so that each firm has a baseline.
3. **Compute section-level features.** Examine risk factors, MD&A, and the Q&A separately, since aggregate measures can hide anomalies.
4. **Benchmark against peers and the firm's own history.** Use industry-year distributions and executive-specific baselines.
5. **Model expected language.** Regress tone and complexity on fundamentals, and analyze residuals.
6. **Locate the driving sentences.** Diff versions and extract the specific passages behind a flagged score.
7. **Corroborate.** Cross-check with accrual measures, receivables and inventory trends, auditor changes, and non-GAAP reconciliation changes.
8. **Document.** Record the data vintage, lexicons, parameters, and rationale so results are reproducible and defensible.

#### Combining Text and Numeric Signals

| Numeric Signal | Corroborating Textual Signal | Interpretation |
| --- | --- | --- |
| High accrual ratio and rising receivables | Vague MD&A explanation of revenue growth; abnormally positive tone | Possible aggressive revenue recognition |
| Falling cash conversion | Increasing non-GAAP emphasis; hedging in Q&A on cash flow questions | Possible quality-of-earnings concern |
| Rising Dechow F-Score or Beneish M-Score | Large changes in revenue recognition and estimates language | Possible policy or estimate shifts |
| Rising distress indicators (such as a falling Altman Z-Score) | Increased uncertainty and constraining language; new going-concern or covenant language | Pressure and incentive context |
| Auditor change or material weakness | Reworded controls language; evasive answers on controls in Q&A | Possible control environment problems |

### Evaluation and Validation

#### Low Base Rates and Labels

Misstatement is rare, so even a good classifier produces many false positives. Typical labels include SEC Accounting and Auditing Enforcement Releases (AAERs), restatements, and Item 4.02 non-reliance filings. Each label has a different bias. AAERs capture only enforcement cases, and restatements include unintentional errors.

| Metric | Why It Matters |
| --- | --- |
| Area under the ROC curve (AUC) | Rank-ordering ability independent of threshold |
| Precision at top-$k$ | Practical for audit and investigation capacity limits |
| Precision-recall curve | More informative than ROC when positives are rare |
| Decile lift and capture rate | Share of true cases captured in the top decile of scores |
| Cost-weighted error | Reflects different costs of false positives and false negatives |

$$\text{Precision@}k = \frac{\text{true positives among top } k}{k}$$

#### Avoiding Common Errors

- **Look-ahead bias.** Use only text available at the time of the decision. Restated filings and later-added metadata can leak information.
- **Time-based splits.** Train on earlier years and test on later years, not random splits across firm-years.
- **Label timing.** Misstatement periods and enforcement dates differ by years. Align the text to the misstatement period, not the discovery date.
- **Template and industry effects.** Industry-specific language can drive classification. Control for industry and year.
- **Multiple testing.** Many text features and many specifications raise the risk of spurious findings. Use out-of-sample tests and report all specifications examined.
- **Lexicon sensitivity.** Run the analysis with more than one dictionary and report differences.

### Limitations and Pitfalls

#### Statistical and Measurement Issues

- **Context.** Dictionary methods ignore sarcasm, irony, and syntax beyond simple negation, and treat every occurrence of a word the same way.
- **Domain and period drift.** Language conventions change. Models trained on one period or industry may degrade elsewhere.
- **Boilerplate and legal text.** Safe-harbor and standard legal language distort counts of uncertainty and weak modal words.
- **Length effects.** Longer filings produce more words in every category. Use rates and control for length.
- **Parsing errors.** Imperfect section extraction can produce false "changes."
- **Weak predictive power at the firm level.** Published models report modest incremental predictive ability, so a flagged firm is a lead, not a finding.

#### Interpretive and Practical Issues

- **Intent.** Language patterns do not distinguish deliberate deception from nervousness, poor communication, or genuine uncertainty.
- **Adaptive behavior.** Firms may adjust language when it is known that algorithms read it. Cao, Jiang, Yang and Zhang (2020) document that firms tailor language to machine readers, which can weaken measures over time [Inference on generalization].
- **Executive and speaker heterogeneity.** Speaking style, language fluency, and personality vary. Use within-speaker baselines.
- **Transcript quality.** Transcription errors, speaker misattribution, and missing sections affect results. Vendor formats differ.
- **Legal and ethical use.** Treat text-based flags as investigative leads. Avoid accusing individuals on the basis of linguistic scores alone, and respect licensing terms for transcripts and data.
- **Model risk with LLMs.** Outputs can vary across versions, and prompts and models may have been exposed to the events under study. Validate against human-labeled samples and keep versioned records.

### Practical Checklist

| Question | Evidence to Gather |
| --- | --- |
| Is the tone abnormal given performance? | Residual from tone-on-fundamentals regression; peer z-score |
| Did disclosure complexity rise while performance fell? | Fog, file size, sentence-level changes |
| Did specific sections change materially? | Section-level cosine similarity versus prior year and peers |
| Is the Q&A inconsistent with the prepared remarks? | Tone gap; unanswered analyst topics |
| Are explanations specific or vague? | Counts of numbers, dates, named drivers |
| Do text flags align with numeric red flags? | Accrual, receivables, cash conversion, F-Score, M-Score |
| Are executive patterns unusual for that person? | Within-executive baseline across prior calls |
| Is the signal robust to method choices? | Alternate lexicons, section definitions, and peer sets |

**Conclusion**

Textual analysis extends the forensic toolkit from the numbers to the narrative around them. Dictionary-based tone, readability, similarity, topic, and speech-cue measures each capture a different dimension of how managers communicate, and the earnings call Q&A offers a window into less scripted behavior. These measures work best as relative, peer-adjusted, and history-adjusted screens that point investigators toward specific sections, calls, and accounts. Because language is context-dependent, adaptive, and only modestly predictive at the individual-firm level, text-based flags should be corroborated with numeric screens such as accrual and cash flow divergence analysis and tested against transaction-level evidence before any conclusion is drawn.

**Related Topics**

- Loughran-McDonald finance dictionaries and lexicon construction
- Readability measures and the obfuscation hypothesis
- Year-over-year filing similarity and the "Lazy Prices" effect
- Topic modeling and latent Dirichlet allocation for disclosure analysis
- Financial-domain transformers (FinBERT-style models) and LLM-based extraction
- Vocal emotion and speech-cue analysis in earnings calls
- Non-GAAP disclosure analysis and Regulation G reconciliations
- Critical audit matters, going-concern language, and auditor-report text analytics
- Dechow F-Score, Beneish M-Score, and accrual-based fraud screens
- Evaluating rare-event fraud classifiers: AAER labels, look-ahead bias, and precision at top-k