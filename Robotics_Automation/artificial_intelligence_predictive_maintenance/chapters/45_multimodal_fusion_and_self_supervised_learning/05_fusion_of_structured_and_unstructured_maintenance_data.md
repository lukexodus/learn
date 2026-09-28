## Fusion of Structured and Unstructured Maintenance Data

### Overview

Maintenance operations generate two fundamentally different data types that are rarely fused effectively in practice: **structured data** (sensor time series, CMMS/EAM database fields, work-order metadata, spare-parts inventory records) and **unstructured data** (free-text technician notes, maintenance logs, inspection reports, manuals, images/videos from inspections). Fusing these two data types combines the precise, quantitative signal of structured sensor and transactional data with the rich contextual and causal information embedded in unstructured text and images — information that is frequently the *only* record of root cause, since a technician's free-text note ("bearing seized due to grease contamination from failed seal") often captures diagnostic detail that structured fields (a dropdown "failure mode: mechanical") cannot express.

### Why Fusion Is Necessary

**Key Points**

- Structured sensor data indicates *that* something is anomalous but rarely explains *why* — a vibration spike does not by itself distinguish between imbalance, misalignment, and bearing wear.
- Unstructured maintenance logs contain the "why" (root cause), but are inconsistently written, contain domain-specific jargon and abbreviations, and are not directly queryable or usable as model input without processing.
- CMMS structured fields (failure codes, downtime duration, parts replaced) are often filled in hastily or with default/placeholder values, making them individually unreliable — the accompanying free-text note frequently corrects or clarifies what the structured field alone would suggest.
- Combining both allows a model to associate specific sensor signatures with specific, textually-confirmed root causes, producing far richer training labels than sensor data or structured fields alone.

### Data Sources and Characteristics

| Data Type | Category | Examples | Key Challenge |
| --- | --- | --- | --- |
| Sensor time series | Structured | Vibration, temperature, current | High volume, needs feature extraction |
| CMMS/EAM fields | Structured | Failure code, downtime hours, part number | Inconsistent taxonomy, missing values |
| Work-order free text | Unstructured | "Replaced bearing, noise was getting worse" | Domain jargon, abbreviations, typos |
| Inspection reports | Unstructured | PDF/Word narrative reports | Variable structure, embedded images/tables |
| Technician images | Unstructured | Photos of corrosion, spalling, leaks | Requires vision models for feature extraction |
| Equipment manuals | Unstructured | OEM documentation, fault code tables | Long documents, requires retrieval for relevant excerpts |

### Processing Pipeline for Unstructured Text

Free-text maintenance notes require a dedicated NLP pipeline before fusion is possible.

**1. Text Normalization and Domain-Specific Preprocessing**

- Expansion of maintenance-specific abbreviations (e.g., "brg" → "bearing", "vib" → "vibration", "repl" → "replaced").
- Spelling correction tuned to the domain vocabulary rather than general English, since generic spell-checkers frequently "correct" valid technical terms into unrelated words.

**2. Named Entity Recognition (NER) for Maintenance Domain**

A domain-adapted NER model extracts structured entities from free text:

- **Component**: bearing, seal, impeller, coupling
- **Failure Mode**: wear, fatigue, corrosion, contamination
- **Action**: replaced, lubricated, realigned, inspected
- **Symptom**: noise, vibration, leak, overheating

**3. Text Embedding**

The normalized, entity-tagged text is embedded using a transformer-based language model, ideally one fine-tuned or adapted to the maintenance/industrial domain vocabulary (general-purpose embeddings can under-represent the semantic distinctions between closely related technical failure modes):

$$\mathbf{e}_{text} = \text{LM}(\text{tokenize}(\text{normalized text}))$$

**4. Root-Cause / Failure-Mode Classification**

The embedded text can itself be classified into a standardized failure taxonomy (e.g., ISO 14224 failure mode categories), providing a cleaned, consistent label to associate with the corresponding sensor data window — directly addressing the unreliability of manually-entered CMMS failure codes noted above.

### Fusion Architecture

```mermaid
flowchart TD
    A[Sensor Time Series] --> A1[Time-Series Encoder]
    B[CMMS Structured Fields] --> B1[Tabular Encoder / Embedding Layer]
    C[Free-Text Maintenance Notes] --> C1[NLP Preprocessing + NER]
    C1 --> C2[Text Embedding via Language Model]
    D[Inspection Images] --> D1[Vision Encoder]
    A1 --> E[Fusion Layer: Concatenation / Cross-Attention]
    B1 --> E
    C2 --> E
    D1 --> E
    E --> F[Joint Representation]
    F --> G[Root-Cause Classification]
    F --> H[RUL Estimation]
    F --> I[Maintenance Recommendation Generation]
```

**Tabular structured data** (CMMS fields, part numbers, downtime durations) is encoded via standard techniques — categorical embeddings for discrete fields, normalized scalars for numeric fields — following the same general approach as tabular deep learning pipelines.

**Alignment challenge**: sensor time series is continuous and high-frequency, while maintenance log entries are sparse, irregular events (a work order might be created once every several weeks). The standard alignment approach is to associate each maintenance log entry with the sensor data window immediately preceding it (e.g., the 24–72 hours before the logged event), under the assumption that this window contains the sensor signature that led to or accompanied the described failure.

### Retrieval-Augmented Approaches

For unstructured knowledge sources that are too large to embed as a single vector per document (equipment manuals, historical fault-code tables, standard operating procedures), **retrieval-augmented generation (RAG)** is the standard architecture:

1. The unstructured corpus (manuals, historical logs) is chunked and embedded into a vector database.
2. At inference time, given a current sensor anomaly plus its embedding, the system retrieves the top-$k$ most semantically similar historical maintenance records or manual excerpts.
3. The retrieved text is provided as context to a language model, which generates a synthesized diagnostic recommendation grounded in both the current sensor evidence and retrieved historical precedent.

$$\text{Retrieved}_k = \text{TopK}_{d \in \mathcal{D}}\left(\text{sim}(\mathbf{e}_{query}, \mathbf{e}_d)\right)$$

This architecture is particularly valuable for **root-cause explanation** generation, since it grounds the model's output in retrieved, verifiable historical evidence rather than relying purely on parametric knowledge, and it allows including a citation back to the specific historical work order that supports the suggested diagnosis. [Inference: response quality depends heavily on retrieval corpus coverage and embedding quality; sparse or poorly-tagged historical logs will degrade retrieval relevance.]

### Example: Fusing Sensor Data with Work-Order Text for Root-Cause Attribution

**Example**

1. **Structured input**: vibration RMS trend showing gradual increase over 3 weeks; CMMS field "failure_code: UNSPECIFIED" (uninformative default value).
2. **Unstructured input**: work order free text — "pump making grinding noise, found bearing race pitted, grease was black and gritty, seal likely failed weeks earlier allowing contamination."
3. **NER extraction**: Component = bearing race; Failure Mode = pitting, contamination; Root Cause = seal failure; Symptom = grinding noise.
4. **Fusion**: sensor embedding (gradual RMS + high-frequency envelope peaks) is concatenated/cross-attended with the text embedding of the extracted entities.
5. **Output**: a corrected, standardized failure-mode label replacing the uninformative CMMS default, paired with the sensor signature, added to the training set for future automated root-cause classification.

**Output**



```
Asset ID: PUMP-2291
Sensor Signature: Gradual RMS increase (21 days), high-frequency envelope peak at 3.2x shaft speed
Original CMMS Field: failure_code = UNSPECIFIED
Text-Derived Root Cause: Seal Failure -> Lubricant Contamination -> Bearing Race Pitting
Standardized Failure Mode (ISO 14224): Mechanical - Bearing - Contamination-Induced Wear
Confidence: 0.88 (derived from text-sensor cross-attention alignment score)
```

### Common Pitfalls

- **Treating CMMS structured fields as ground truth without cross-checking free text**: structured failure codes are frequently defaulted, mis-selected, or left blank under time pressure, and using them uncritically as training labels propagates this noise directly into any downstream model.
- **Generic (non-domain) text embeddings**: general-purpose language model embeddings can conflate industrial jargon with unrelated general-English meanings, and are typically improved substantially by domain adaptation or fine-tuning on maintenance corpora.
- **Losing sensor-to-text temporal alignment**: incorrect assumptions about which sensor window corresponds to which log entry (e.g., misjudging typical reporting delay) can associate the wrong sensor signature with a given root cause.
- **Ignoring images and embedded tables in inspection reports**: text-only pipelines discard photographic evidence (e.g., of corrosion or spalling patterns) that a vision encoder could otherwise incorporate into the fused representation.
- **Overreliance on retrieval without validation**: a RAG-based diagnostic system can retrieve superficially similar but causally unrelated historical cases if the embedding space does not sufficiently distinguish between similar symptoms with different underlying causes.

### Conclusion

Fusing structured sensor/CMMS data with unstructured maintenance text and imagery closes a critical gap in predictive maintenance systems: structured data indicates *that* an anomaly is occurring, while unstructured data — particularly technician free-text notes — frequently contains the only reliable record of *why*. NLP-based entity extraction, domain-adapted text embeddings, and retrieval-augmented architectures allow this rich but messy unstructured context to be systematically combined with sensor signals, producing better root-cause classification, more reliable training labels, and more actionable maintenance recommendations than either data type could support alone.

**Next Steps**

- Domain-Adapted Language Models for Industrial Maintenance Text
- Named Entity Recognition Pipelines for Technician Log Normalization
- Retrieval-Augmented Generation for Automated Root-Cause Diagnosis
- Standardizing Failure Taxonomies (ISO 14224) Across Heterogeneous CMMS Systems
- Vision-Language Fusion for Inspection Photo Analysis
- Building Training Labels from Noisy CMMS Data via Text-Sensor Cross-Validation