## ISO Standards for Condition Monitoring


### Overview

Condition monitoring and diagnostics of machines is governed primarily by a family of standards developed by ISO/TC 108/SC 5, providing a common vocabulary, reference architecture, and procedural guidance for setting up condition-based maintenance programs. These standards do not mandate a specific vendor technology or algorithm, but instead define an interoperable, vendor-neutral framework — covering general program setup, data-processing architecture, communication protocols, vibration-specific measurement procedures, and prognostics — so that condition monitoring systems built by different manufacturers can exchange data and be evaluated against a common structure. For AI-based predictive maintenance systems specifically, these standards matter because they define both the reference architecture a machine-learning pipeline is typically expected to fit into and the terminology used when reporting diagnostic conclusions to other systems or stakeholders.

### The Core Standards Family

**Key Points**

- ISO 17359:2018 provides guidance for condition monitoring and diagnostics of machines using parameters such as vibration, temperature, tribology, flow rate, contamination, power and speed typically associated with performance, condition and quality criteria, and sets out general procedures to be considered when setting up a condition monitoring programme for all machines. [ansi](https://webstore.ansi.org/standards/din/diniso173592018)
- ISO 17359:2018 supersedes the earlier ISO 13380 standard, with the current edition published in 2018 across 32 pages, covering references to related standards including vibration condition monitoring, prognostics, fault tree analysis, and failure mode and effects analysis. [saiglobal](https://infostore.saiglobal.com/en-au/standards/iso-17359-2018-584383_saig_iso_iso_1338193/)
- ISO 13374 is the multi-part standard specifically governing the data-processing, communication, and presentation architecture for condition monitoring systems — effectively the "software architecture" standard of the family.
- ISO 13379-1 and ISO 13379-2 address data interpretation and diagnostics techniques, with Part 1 giving general guidelines and Part 2 specifically addressing data-driven applications — the latter being the most directly relevant sub-standard for AI/ML-based diagnostic approaches. [accuristech](https://store.accuristech.com/ashrae/subgroups/28610)
- ISO 18129 addresses approaches for performance diagnosis, and ISO 22096 addresses acoustic emission as a specific condition monitoring technique, reflecting the modality-specific standards that sit alongside the general-guideline documents. [accuristech](https://store.accuristech.com/ashrae/subgroups/28610)

### ISO 17359: The Program-Level Framework

ISO 17359 is the entry point of the standards family, functioning as an overview document that a maintenance organization uses when first establishing a condition monitoring program. It introduces the concept of directing condition monitoring activities towards root cause failure modes and describes the generic approach to setting warning and alarm criteria, carrying out diagnosis, and referencing associated international standards required in this process. [din](https://6sku3uaup9f9.din.de/en/standard/din-iso-17359/142736097)

Its scope spans the full lifecycle of a condition monitoring program:

- Selecting which parameters to monitor (vibration, temperature, tribology/oil analysis, flow rate, contamination, power, speed) based on the specific failure modes relevant to the monitored asset class.
- Establishing baseline, warning, and alarm thresholds.
- Structuring the escalation path from raw parameter deviation through diagnosis to maintenance action.
- Referencing the more detailed, technique-specific standards (vibration measurement procedures, acoustic emission, oil analysis) that provide implementation-level detail beyond what ISO 17359 itself specifies.

### ISO 13374: Reference Architecture for Data Processing and Presentation

ISO 13374 defines an open, vendor-neutral **reference processing architecture** structured as a sequential pipeline of functional blocks, which is the standard's most directly relevant contribution for AI-based predictive maintenance system design:

The architecture defines Data Acquisition (DA) blocks, Data Manipulation (DM) blocks, State Detection (SD) blocks, Health Assessment (HA) blocks, Prognostic Assessment (PA) blocks, and Advisory Generation (AG) blocks, along with block configuration and interfaces to external systems. [ansi](https://webstore.ansi.org/preview-pages/ISO/preview_ISO+13374-2-2007.pdf)

```mermaid
flowchart LR
    A[Data Acquisition - DA] --> B[Data Manipulation - DM]
    B --> C[State Detection - SD]
    C --> D[Health Assessment - HA]
    D --> E[Prognostic Assessment - PA]
    E --> F[Advisory Generation - AG]
    F --> G[External Systems / CMMS / Human Decision-Maker]
```

Mapping this reference architecture to a machine-learning-based predictive maintenance pipeline:

| ISO 13374 Block | Typical AI/ML Equivalent |
| --- | --- |
| Data Acquisition (DA) | Sensor sampling, signal digitization |
| Data Manipulation (DM) | Feature extraction, preprocessing, windowing, normalization |
| State Detection (SD) | Anomaly detection, threshold/statistical process control |
| Health Assessment (HA) | Fault classification model, severity scoring |
| Prognostic Assessment (PA) | Remaining Useful Life (RUL) estimation, degradation trend modeling |
| Advisory Generation (AG) | Maintenance recommendation, work-order generation logic |

The standard is split across multiple parts, each addressing a distinct layer of this architecture:

- ISO 13374-1 establishes the general guidelines for the overall series, defining the reference architecture and terminology shared across all parts. [ansi](https://webstore.ansi.org/preview-pages/ISO/preview_ISO+13374-1-2003.pdf)
- ISO 13374-2 (Data processing) specifies detailed requirements for the Data Manipulation, State Detection, Health Assessment, and Prognostic Assessment blocks.
- ISO 13374-3 specifies requirements for data communication for the open condition monitoring and diagnostics (CM&D) reference information architecture and reference processing architecture, facilitating interoperability of CM&D systems between software systems from different vendors. [scc-ccn](https://scc-ccn.ca/standardsdb/standards/8152733)
- ISO 13374-4 details requirements for presentation of information for technical analysis and decision support, covering how diagnostic/prognostic data, health information, advisories, and recommendations should be displayed on computer displays and in written report formats to end-users. [scc-ccn](https://scc-ccn.ca/standardsdb/standards/8160078)

This architectural decomposition is directly useful when designing an AI-based system: it provides a standard vocabulary for describing which pipeline stage a given model or module occupies (e.g., "our anomaly detector implements the State Detection block; our RUL regression model implements Prognostic Assessment"), which aids both internal system design clarity and external interoperability claims.

### ISO 13379: Data Interpretation and Diagnostics Techniques

ISO 13379-1 provides general guidelines for data interpretation and diagnostics techniques, while ISO 13379-2 specifically addresses data-driven applications. This two-part structure is significant for AI/ML practitioners: [accuristech](https://store.accuristech.com/ashrae/subgroups/28610)

- **Part 1 (General guidelines)**: covers the general principles of diagnostic reasoning applied to condition monitoring data, independent of whether the underlying technique is rule-based, statistical, or model-based.
- **Part 2 (Data-driven applications)**: is the sub-standard most directly addressing statistical and machine-learning-based diagnostic techniques, making it the natural reference point when documenting how a trained classifier or anomaly-detection model fits within the broader ISO condition-monitoring framework. [Inference: because ISO standards in this family are intentionally technology-agnostic at the general-guideline level, exact requirements for validating a specific ML model's diagnostic outputs against Part 2 should be confirmed directly against the current published text rather than assumed from the title alone.]

### Complementary Technique-Specific and Related Standards

Beyond the core 17359/13374/13379 trio, several adjacent standards are commonly referenced within a condition monitoring program:

- ISO 13373-1 covers vibration condition monitoring general procedures, part of the broader vibration-specific sub-series, relevant whenever vibration is a primary monitored modality. [saiglobal](https://infostore.saiglobal.com/en-au/standards/iso-17359-2018-584383_saig_iso_iso_1338193/)
- ISO 13381-1 covers prognostics general guidelines, providing the standard's treatment of Remaining Useful Life estimation and degradation forecasting — directly relevant to any RUL model's documentation and validation approach. [saiglobal](https://infostore.saiglobal.com/en-au/standards/iso-17359-2018-584383_saig_iso_iso_1338193/)
- ISO 22096 addresses acoustic emission as a condition monitoring and diagnostics technique, relevant to multimodal systems incorporating acoustic/ultrasonic sensing. [accuristech](https://store.accuristech.com/ashrae/subgroups/28610)
- ISO 18129 addresses approaches for performance diagnosis, covering diagnosis based on overall machine performance metrics rather than only vibration/thermal/acoustic signatures. [accuristech](https://store.accuristech.com/ashrae/subgroups/28610)
- Related standards commonly cross-referenced within an ISO 17359-based program include IEC 61025 (Fault Tree Analysis), IEC 60812 (Failure Mode and Effects Analysis / FMEA), and ISO 14694 (industrial fan balance quality and vibration levels), illustrating how condition monitoring standards interconnect with broader reliability-engineering standards. [saiglobal](https://infostore.saiglobal.com/en-au/standards/iso-17359-2018-584383_saig_iso_iso_1338193/)

### Practical Application: Aligning an AI Pipeline with ISO 13374

**Example**

A predictive maintenance vendor building a vibration-based bearing fault detection system for a pump fleet documents their pipeline against the ISO 13374 reference architecture as follows:



```
DA (Data Acquisition): 25.6 kHz accelerometer sampling via edge DAQ unit
DM (Data Manipulation): Windowing (2s), envelope spectrum extraction,
                        feature computation (RMS, kurtosis, BPFO/BPFI energy)
SD (State Detection):  Statistical threshold + autoencoder reconstruction
                        error anomaly flag
HA (Health Assessment): Gradient-boosted classifier -> fault type +
                        severity score (ISO 13379-2 data-driven technique)
PA (Prognostic Assessment): RUL regression model -> estimated days-to-failure
                        (per ISO 13381-1 prognostics guidelines)
AG (Advisory Generation): Auto-generated CMMS work order with
                        recommended inspection priority
```

This mapping is useful both for internal architecture documentation and when a client or auditor asks how the AI system's outputs correspond to the standard's defined stages — a common requirement in regulated or safety-critical industrial contexts.

### Standards Currency and Version Awareness

**Key Points**

- The earlier ISO 17359:2011 edition has since been withdrawn, with the current edition being ISO 17359:2018, which supersedes both ISO 13380 and the earlier draft ISO/DIS 17359 — practitioners should verify they are referencing the current edition rather than a withdrawn prior version. [dinmedia](https://www.dinmedia.de/en/standard/iso-17359/141756545)[saiglobal](https://infostore.saiglobal.com/en-au/standards/iso-17359-2018-584383_saig_iso_iso_1338193/)
- ISO 13379-1:2012 has itself been replaced by a more recent 2025 edition, illustrating that this standards family continues to be actively revised; documentation referencing a specific ISO 13379-1 edition should confirm which edition is current at time of use. [accuristech](https://store.accuristech.com/ashrae/subgroups/28610)
- Because full standard texts are only available through ISO or accredited national standards bodies (not freely reproducible), an organization building compliance documentation should obtain the current official text directly rather than relying solely on secondary summaries.

### Conclusion

The ISO 17359 / ISO 13374 / ISO 13379 family of standards, developed under ISO/TC 108/SC 5, provides the vendor-neutral vocabulary and reference architecture underpinning condition monitoring and diagnostics programs, from initial program setup through data processing, communication, presentation, and diagnostic interpretation. For AI-based predictive maintenance systems specifically, ISO 13374's six-block reference architecture (Data Acquisition, Data Manipulation, State Detection, Health Assessment, Prognostic Assessment, Advisory Generation) offers a standard structural framework for describing where machine-learning components fit within the broader system, while ISO 13379-2's explicit focus on data-driven diagnostic applications provides the most direct standards touchpoint for documenting statistical and ML-based techniques against established industry guidance.

**Next Steps**

- Mapping Machine-Learning Pipeline Stages to the ISO 13374 Reference Architecture in Detail
- ISO 13381-1 Prognostics Guidelines and Their Application to RUL Model Validation
- ISO 13379-2 Data-Driven Diagnostic Techniques and Compliance Documentation
- Vibration-Specific Standards (ISO 13373 Series) for Sensor Placement and Measurement Procedure
- Integrating FMEA (IEC 60812) and Fault Tree Analysis (IEC 61025) with AI-Based Root Cause Systems
- Tracking Standards Revisions and Edition Currency for Long-Lived Predictive Maintenance Deployments