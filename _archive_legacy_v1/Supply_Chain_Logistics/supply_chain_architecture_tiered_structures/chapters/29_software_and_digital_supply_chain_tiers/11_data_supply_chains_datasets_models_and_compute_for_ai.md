## Data Supply Chains: Datasets, Models, and Compute for AI


### Definition and Scope

Data supply chain risk for AI systems refers to the exposure an organization inherits when it builds products or capabilities on top of external training datasets, pre-trained models, and third-party compute infrastructure, extending the supply chain risk model established for code, hardware, and services into a domain with distinct provenance, verification, and tampering challenges. Unlike a software dependency, which is at minimum inspectable as source code, a dataset or a trained model's internal parameters are typically opaque: an organization consuming a pre-trained model cannot straightforwardly audit what data it was trained on, what modifications were made during fine-tuning, or whether hidden behaviors were deliberately introduced during that process.

This risk category has grown in prominence alongside the broader adoption of pre-trained foundation models and open dataset repositories, and it introduces failure modes — such as data poisoning and model backdoors — that have no direct analog in traditional software supply chain risk, because the "vulnerability" is encoded in learned statistical weights rather than executable logic that can be read line by line.

### The AI Supply Chain Tier Model

```mermaid
flowchart TD
    A[Raw Data Sources - web scrapes, user data, licensed corpora] --> B[Dataset Curation & Labeling]
    B --> C[Base Model Training - Foundation Model]
    C --> D[Model Distribution - Hub/Registry]
    D --> E[Fine-Tuning / Adaptation by Consuming Org]
    E --> F[Deployed Application]
    D --> G[Direct Use of Base Model Without Fine-Tuning]
    G --> F
    H[Compute Infrastructure Provider] -.->|Underlies| C
    H -.->|Underlies| E
```

This tier model highlights a structural difference from traditional software supply chains: a consuming organization at stage E or F often has visibility into and control over only the final fine-tuning step, while the base model's training data (stage A) and training process (stage C) — where the most consequential risks are typically introduced — occurred entirely outside its observation, frequently at an organization with no direct contractual relationship to the eventual downstream consumer at all.

### Core Risk Categories

**Data Poisoning**

Deliberate injection of malicious or misleading examples into training data such that the resulting model learns incorrect, biased, or attacker-controlled behavior. This can occur at the original data collection stage (poisoning public web-scraped corpora that model trainers later ingest) or during an organization's own fine-tuning process if its fine-tuning data source is compromised.

**Model Backdoors**

Hidden behaviors deliberately trained into a model such that it behaves normally under standard evaluation but produces attacker-specified output when presented with a specific trigger input, structurally analogous to a hardware Trojan's trigger-based activation but implemented through learned model weights rather than circuit logic.

**Provenance and Licensing Uncertainty**

Difficulty verifying what data a given model or dataset was actually trained on, creating downstream legal exposure (copyright, licensing violations, regulated data misuse) and technical risk (inability to assess whether training data included known-poor-quality, biased, or unlawfully obtained sources).

**Model Supply Chain Tampering**

Compromise of the distribution channel for pre-trained models (model hub accounts, serialization format exploits, or repository-level attacks) allowing an attacker to substitute a malicious model or modified weights for a legitimately published one, analogous to a compromised software package registry.

**Compute Infrastructure Dependency**

Reliance on third-party compute providers (cloud GPU/TPU infrastructure, specialized AI training platforms) for training and inference, inheriting the same cloud concentration and control-plane risks previously discussed, but with added concern around whether the compute provider itself could access, retain, or tamper with proprietary model weights or training data during processing.

### Key Points

- **Model weights are not human-auditable in the way source code is.** A reviewer can read a software dependency's source code line by line to assess intent; a trained model's parameters, numbering in the millions to trillions, provide no equivalent direct inspection path to determine whether a specific hidden behavior has been trained in, making backdoor detection fundamentally different from and generally harder than traditional code review.
- **Serialization format has been a concrete, exploited attack vector.** Certain model serialization formats (notably Python's `pickle`, historically used by frameworks including PyTorch) support arbitrary code execution upon deserialization, meaning simply loading a downloaded model file — before any inference is even run — can execute attacker-controlled code, a risk distinct from and in addition to any risk in the model's learned behavior itself.
- **Data provenance is often unverifiable, not merely undisclosed.** For very large training corpora, particularly large-scale web scrapes, even the training organization itself may lack complete, granular record of every source document's provenance, meaning "we don't know" can be a genuine technical limitation rather than only a disclosure choice, which materially limits what contractual disclosure requirements alone can achieve.
- **Backdoor triggers can be exceptionally narrow and hard to discover through testing.** A model backdoor engineered to activate only on a rare, specific input pattern will perform correctly across standard benchmark evaluation and typical production traffic, evading detection until the specific trigger condition is encountered, mirroring the trigger-based evasion challenge described for hardware Trojans.

### Model Provenance Verification Architecture

```mermaid
flowchart TD
    A[Download Pre-trained Model] --> B{From verified publisher / signed source?}
    B -->|No| C[Elevated scrutiny required]
    B -->|Yes| D{Serialization format supports code execution?}
    C --> D
    D -->|Yes - e.g., raw pickle| E[Convert to safe format or sandbox load]
    D -->|No - e.g., safetensors| F[Standard loading]
    E --> G[Behavioral Evaluation]
    F --> G
    G --> H{Evaluate against known trigger patterns / adversarial test suite}
    H -->|Anomaly detected| I[Reject / quarantine model]
    H -->|No anomaly| J[Accept for fine-tuning / deployment]
```

The introduction of formats such as `safetensors`, designed specifically to store model weights without supporting arbitrary code execution on load, directly addresses the serialization-based attack vector by architecturally removing the capability rather than relying on scanning or sandboxing a format that permits it by design.

### Example: Data Poisoning Propagating Through a Public Corpus

```mermaid
sequenceDiagram
    participant Attacker
    participant PublicWeb as Public Web / Data Source
    participant Scraper as Dataset Curator's Scraper
    participant Trainer as Foundation Model Trainer
    participant Consumer as Downstream Organization
    participant EndUser as End User

    Attacker->>PublicWeb: Publish poisoned content at scale (e.g., mislabeled examples, crafted text)
    Scraper->>PublicWeb: Ingest content into training corpus
    Scraper->>Trainer: Deliver curated dataset, poisoned examples included
    Trainer->>Trainer: Train foundation model on poisoned data
    Trainer->>Consumer: Distribute pre-trained model via hub/registry
    Consumer->>Consumer: Fine-tune on top of poisoned base model
    Consumer->>EndUser: Deploy application
    Note over EndUser: Model exhibits attacker-influenced behavior with no visibility into root cause
```

This scenario illustrates a distinguishing feature of AI supply chain risk relative to traditional software supply chains: the poisoning occurs several organizational layers removed from the eventual deploying organization, at a stage (public web content ingestion) that is both extremely difficult to fully audit given corpus scale and not within the direct contractual relationship of the downstream consumer, echoing the fourth/Nth-party visibility limitations discussed earlier in this chapter but compounded by the technical difficulty of detecting the resulting effect in model behavior.

### Mitigation Architecture

**Safe Serialization Format Adoption**

Preferring model formats such as `safetensors` that do not support code execution during deserialization, and where legacy pickle-format models must be used, loading them only within sandboxed, network-isolated environments.

**Model and Dataset Provenance Documentation**

Favoring models and datasets published with model cards, data cards, or equivalent documentation disclosing training data sources, known limitations, and evaluation methodology, and treating the absence of such documentation as an elevated-risk signal warranting additional scrutiny.

**Behavioral and Adversarial Evaluation**

Testing models against adversarial and out-of-distribution input suites specifically designed to surface anomalous or trigger-based behavior, beyond standard accuracy benchmarking on expected inputs, recognizing that standard benchmarks are not designed to detect deliberately hidden behavior.

**Signed and Verified Model Distribution**

Applying code-signing-equivalent integrity verification to model artifact distribution, where the hosting platform or publisher supports it, to detect tampering between original publication and download.

**Data Lineage Tracking for Fine-Tuning Pipelines**

Maintaining documented lineage for any organization-controlled fine-tuning or additional training data, applying data quality and access controls equivalent to those used for production data pipelines, since an organization's own fine-tuning stage is a point where it does have direct control and verification capability, unlike upstream foundation model training.

**Compute Provider Data Handling Agreements**

Contractual assurance regarding whether a compute provider retains, trains on, or otherwise processes proprietary model weights or training data submitted for training or inference, particularly relevant when using third-party managed AI training platforms rather than raw infrastructure.

### Governance Practices

- **Model risk assessment as a formal gate before production deployment**, extending existing vendor and dependency risk review processes to explicitly cover model provenance, serialization format safety, and behavioral evaluation results rather than treating model adoption as exempt from standard supply chain review.
- **Inventory and tracking of models in production use**, analogous to a Software Bill of Materials, documenting which base models, versions, and fine-tuning data sources underlie each deployed AI capability, to support rapid impact assessment if a given upstream model is later found to be compromised.
- **Defined criteria for acceptable training data sourcing**, particularly for fine-tuning data under the organization's own control, establishing data quality, licensing, and access control standards proportional to the sensitivity of the resulting model's application.
- **Ongoing monitoring for anomalous production behavior**, since pre-deployment evaluation cannot exhaustively rule out narrow, trigger-based backdoor behavior, making production monitoring for unexpected output patterns a necessary complement to pre-deployment testing rather than a redundant control. [Inference: the specific evaluation methodologies and monitoring thresholds appropriate for detecting model backdoors are an active area of technical research without fully standardized industry practice at present, so governance approaches in this area should be expected to evolve as detection techniques mature.]

### Related Topics

- Model serialization security (pickle exploitation vs. safetensors)
- Model cards and dataset documentation standards
- Adversarial machine learning and evaluation methodologies
- AI Bill of Materials (AI-BOM) concepts, extending SBOM practices to models and datasets
- Model backdoor detection research and trigger-pattern analysis
- Third Party, Fourth Party, and Nth Party Risk (applied to foundation model training data provenance)
- Compute infrastructure data handling and confidential computing for AI workloads
- Licensing and copyright risk in large-scale training corpora