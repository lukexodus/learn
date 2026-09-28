## Batch versus Streaming Data Architectures


### Overview

Batch and streaming data architectures represent two fundamentally different paradigms for processing sensor and vibration data in predictive maintenance systems. **Batch processing** collects data over a defined window and processes it as a discrete, bounded unit at scheduled intervals, while **streaming processing** ingests and processes data continuously, record-by-record or in small micro-batches, as it arrives. The choice between these architectures — or a hybrid combination of both — has significant implications for detection latency, infrastructure cost, computational complexity, and the types of fault-detection algorithms that can be practically deployed.

### Motivation: Matching Architecture to Failure Dynamics

Predictive maintenance systems must balance two competing concerns: the need to detect developing faults with enough lead time to schedule intervention, and the practical cost and complexity of continuously processing high-frequency sensor data (vibration signals are often sampled in the tens of kHz range per channel, across potentially hundreds or thousands of monitored assets). A slowly evolving fault (e.g., gradual bearing wear over weeks) may not require sub-second detection latency, favoring simpler and cheaper batch processing. A fast-developing or safety-critical fault (e.g., a sudden bearing seizure or an emerging crack under high dynamic load) may require near-real-time detection, favoring streaming architectures despite their added infrastructural complexity.

### Batch Processing Architecture

In batch processing, raw sensor data is accumulated (typically in object storage or a data lake) and processed periodically — hourly, daily, or at each maintenance cycle — as a complete, bounded dataset.

```mermaid
flowchart TD
    A[Sensors / Data Acquisition Units] --> B[Local Buffer / Edge Storage]
    B --> C[Scheduled Bulk Transfer]
    C --> D[Data Lake / Object Storage]
    D --> E[Scheduled Batch Job: Feature Extraction]
    E --> F[Feature Store / Data Warehouse]
    F --> G[Batch Model Inference: Classification / RUL]
    G --> H[Dashboard Update / Maintenance Report]
```

**Key Points**

- Processing occurs on a fixed schedule (e.g., nightly ETL jobs) or is triggered by data volume thresholds (e.g., once a full day of data has accumulated).
- Well-suited to computationally intensive analyses (e.g., large-scale FFT sweeps, wavelet decomposition across many channels, model retraining) that do not require immediate results.
- Common technologies include Apache Spark, Apache Hadoop/MapReduce, and scheduled orchestration tools such as Apache Airflow or Prefect.
- Generally simpler to implement, test, and debug than streaming pipelines, since batch jobs process a static, reproducible dataset rather than an unbounded, continuously arriving one.

### Streaming Processing Architecture

In streaming processing, data is processed as a continuous, unbounded flow, typically with processing latency on the order of seconds or less from data arrival to result availability.

```mermaid
flowchart TD
    A[Sensors / Data Acquisition Units] --> B[Message Broker: Kafka / MQTT]
    B --> C[Stream Processing Engine]
    C --> D[Windowed Feature Extraction]
    D --> E[Real-Time Model Inference]
    E --> F{Anomaly / Fault Threshold Exceeded?}
    F -->|Yes| G[Real-Time Alert / Alarm]
    F -->|No| H[Write to Time-Series Database]
    G --> H
```

**Key Points**

- Data is processed incrementally as it arrives, often using **windowing** techniques (tumbling, sliding, or session windows) to define the bounded chunks of data over which features are computed, since most feature extraction (e.g., an FFT) still requires some finite window of samples even in a streaming context.
- Common technologies include Apache Kafka (message broker), Apache Flink, Apache Spark Structured Streaming, and MQTT (for lightweight edge/IoT telemetry transport).
- Enables near-real-time alerting for rapidly developing or safety-critical faults.
- Generally more complex to implement and operate, requiring careful handling of out-of-order data, late-arriving records, and exactly-once or at-least-once processing guarantees.

### Windowing Strategies in Streaming Architectures

| Window Type | Description | Typical Use Case |
| --- | --- | --- |
| Tumbling window | Fixed-size, non-overlapping windows | Periodic feature snapshots (e.g., one FFT per 10-second window) |
| Sliding window | Fixed-size windows that overlap and advance by a smaller step | Smoother feature trends, reduced sensitivity to window boundary placement |
| Session window | Variable-length windows based on activity gaps | Event-driven or intermittent-operation equipment (e.g., machines with irregular duty cycles) |

### Comparison: Batch vs. Streaming

| Aspect | Batch Processing | Streaming Processing |
| --- | --- | --- |
| Latency | Minutes to hours (or longer) | Sub-second to a few seconds |
| Infrastructure complexity | Lower | Higher |
| Suitability for computationally heavy analysis | High (ample time budget) | Lower (must fit within processing latency budget) |
| Fault types best suited | Slowly evolving degradation (e.g., gradual wear trending) | Rapidly developing or safety-critical faults (e.g., sudden imbalance, impact events) |
| Data volume handling | Efficient for large historical datasets | Efficient for continuous high-velocity ingestion |
| Reprocessing / backfilling | Straightforward (reprocess stored batch) | More complex (requires replaying stored stream or maintaining separate batch layer) |
| Typical technologies | Spark, Hadoop, Airflow | Kafka, Flink, Spark Structured Streaming, MQTT |

### Hybrid (Lambda and Kappa) Architectures

In practice, many predictive maintenance systems do not choose exclusively one paradigm, but combine both:

- **Lambda Architecture**: Maintains parallel **batch** and **speed (streaming)** processing layers. The streaming layer provides fast, approximate real-time results, while the batch layer periodically recomputes more accurate, comprehensive results over the full historical dataset, with a serving layer merging both views. [Inference] This dual-layer approach is often adopted specifically to get low-latency alerting from the streaming path while retaining the batch path's ability to run more computationally expensive, higher-fidelity fault-detection algorithms (e.g., full EEMD decomposition) that would not fit within a streaming latency budget.
- **Kappa Architecture**: Simplifies the Lambda approach by treating all data as a stream, including historical data (replayed through the same streaming pipeline for reprocessing/backfilling), eliminating the need to maintain two separate codebases for batch and streaming logic.

```mermaid
flowchart TD
    A[Raw Sensor Data] --> B[Kafka Topic: Immutable Log]
    B --> C[Streaming Layer: Real-Time Feature Extraction and Alerting]
    B --> D[Batch Layer: Periodic Full Recomputation]
    C --> E[Serving Layer]
    D --> E
    E --> F[Unified Dashboard / API]
```

### Edge vs. Cloud Processing Considerations

Both batch and streaming architectures must also decide where processing occurs along the edge-to-cloud continuum:

- **Edge processing**: Feature extraction (or even lightweight model inference) occurs directly on or near the sensor/data acquisition hardware, reducing the volume of raw data that must be transmitted, and enabling faster local alerting independent of network connectivity.
- **Cloud/centralized processing**: Raw or lightly preprocessed data is transmitted to a centralized platform for more computationally intensive processing, model training, and cross-asset/fleet-wide analytics.

[Inference] Streaming architectures are more commonly paired with edge preprocessing than batch architectures, since reducing data volume before transmission is often necessary to make low-latency streaming feasible over constrained industrial network connections, though this is not a strict requirement of either paradigm.

### Practical Implementation Sketch (Streaming Windowed Feature Extraction)

```python
# Conceptual sketch using a streaming-style sliding window buffer;
# in production this logic would typically run within a stream
# processing engine such as Apache Flink or Spark Structured Streaming.

import numpy as np
from collections import deque

class SlidingWindowFeatureExtractor:
    """
    Maintains a sliding window buffer and computes features
    (e.g., RMS, kurtosis) each time the window advances by `step` samples.
    """
    def __init__(self, window_size, step, fs):
        self.window_size = window_size
        self.step = step
        self.fs = fs
        self.buffer = deque(maxlen=window_size)
        self.samples_since_last_compute = 0

    def add_samples(self, new_samples):
        results = []
        for sample in new_samples:
            self.buffer.append(sample)
            self.samples_since_last_compute += 1

            if (len(self.buffer) == self.window_size and
                    self.samples_since_last_compute >= self.step):
                results.append(self._compute_features())
                self.samples_since_last_compute = 0
        return results

    def _compute_features(self):
        window = np.array(self.buffer)
        rms = np.sqrt(np.mean(window ** 2))
        peak = np.max(np.abs(window))
        crest_factor = peak / (rms + 1e-12)
        return {'rms': rms, 'crest_factor': crest_factor}

# Example usage
# extractor = SlidingWindowFeatureExtractor(window_size=2048, step=512, fs=25600)
# for incoming_chunk in sensor_stream:
#     features = extractor.add_samples(incoming_chunk)
```

### Applications in Predictive Maintenance

- **Batch-oriented**: Weekly/monthly trend reports on gearbox condition indicators; large-scale historical model retraining across a fleet of assets; comprehensive analyses (e.g., EEMD, high-resolution wavelet decomposition) that are computationally too expensive for real-time processing.
- **Streaming-oriented**: Real-time alarm generation for sudden bearing seizure, real-time RMS/crest-factor threshold monitoring, live dashboards for operators overseeing safety-critical rotating equipment.
- **Hybrid**: A common industrial pattern computes lightweight statistical features (RMS, crest factor, kurtosis) in a streaming layer for immediate alerting, while more computationally intensive envelope analysis, cepstrum analysis, or deep learning inference runs in a batch layer on a slower cadence.

### Limitations and Trade-offs

- Streaming architectures introduce operational complexity around message broker configuration, exactly-once processing semantics, and handling of late or out-of-order data that batch systems do not need to address.
- Batch architectures inherently introduce detection latency proportional to the batch interval, which may be unacceptable for fast-developing or safety-critical failure modes.
- Lambda architectures require maintaining two parallel codebases (batch and streaming logic), which can lead to inconsistency between the two paths if not carefully managed; Kappa architecture mitigates this at the cost of requiring all historical reprocessing to flow through the same streaming engine.
- [Inference] The appropriate architecture choice is generally driven less by a fixed rule and more by the specific failure modes of concern, available infrastructure budget, and existing organizational tooling, since many predictive maintenance systems successfully operate with a batch-only architecture when the monitored failure modes evolve slowly enough to tolerate the resulting detection latency.

### Next Steps

- Message Broker Selection and Configuration for Industrial Telemetry (Kafka, MQTT)
- Edge Computing Architectures for Predictive Maintenance Data Pipelines
- Feature Store Design for Machine Learning Model Serving
- Lambda vs. Kappa Architecture Trade-offs in Industrial IoT Systems
- Data Retention and Storage Strategies for High-Frequency Vibration Data