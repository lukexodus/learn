## Visualization Tools for Condition Monitoring Data


### Overview

Visualization tools translate raw and processed condition monitoring data — vibration spectra, trend lines, alarm states, sensor fleets — into interpretable visual representations for engineers, technicians, and reliability teams. In predictive maintenance, effective visualization bridges the gap between model outputs (predictions, anomaly scores, RUL estimates) and actionable maintenance decisions, and is often the deciding factor in whether a data science system gains operational trust and adoption on the plant floor.

### Role in the Predictive Maintenance Pipeline

```mermaid
flowchart TD
    A[Sensor Data and Model Outputs] --> B{Visualization Purpose}
    B --> C[Exploratory Analysis - Jupyter/Notebooks]
    B --> D[Static Reporting - Matplotlib/Seaborn Figures]
    B --> E[Interactive Dashboards - Plotly Dash/Grafana]
    B --> F[Real-Time Monitoring - Streaming Dashboards]
    C --> G[Insight Generation]
    D --> G
    E --> H[Operational Decision Support]
    F --> H
```

### Core Libraries and Tools by Category

**Key Points**

- **Matplotlib** — foundational Python plotting library; low-level but highly customizable, standard for static publication-quality figures and spectral plots
- **Seaborn** — built on Matplotlib, provides statistical visualization defaults (distributions, correlation heatmaps) with less boilerplate
- **Plotly** — interactive, browser-based charts (zoom, hover tooltips) usable in notebooks, web apps, and dashboards
- **Plotly Dash** — Python framework for building full interactive web dashboards without JavaScript
- **Bokeh** — alternative interactive visualization library, well-suited to large/streaming datasets
- **Grafana** — industry-standard open-source dashboarding tool for time-series monitoring, commonly paired with InfluxDB/Prometheus/TimescaleDB in industrial IoT contexts
- **Kibana** — visualization layer for the Elastic Stack, often used when sensor/log data is stored in Elasticsearch
- **PI Vision** (AVEVA/OSIsoft) — proprietary visualization tool tightly integrated with the PI System, widely deployed in existing industrial historian environments
- **Power BI / Tableau** — business intelligence tools sometimes used for maintenance KPI reporting and executive dashboards rather than raw signal-level visualization

### Static Visualization with Matplotlib: Vibration Spectrum Plot

```python
import matplotlib.pyplot as plt
import numpy as np

def plot_fft_spectrum(freqs, magnitude, fault_frequencies=None):
    fig, ax = plt.subplots(figsize=(10, 5))
    ax.plot(freqs, magnitude, linewidth=0.8, color="steelblue")

    if fault_frequencies:
        for name, freq in fault_frequencies.items():
            ax.axvline(x=freq, color="red", linestyle="--", alpha=0.6)
            ax.text(freq, ax.get_ylim()[1]*0.9, name, rotation=90, fontsize=8)

    ax.set_xlabel("Frequency (Hz)")
    ax.set_ylabel("Amplitude")
    ax.set_title("Vibration Spectrum with Bearing Fault Frequencies")
    ax.grid(alpha=0.3)
    return fig

fig = plot_fft_spectrum(freqs, magnitude, fault_frequencies={"BPFO": 87.3, "BPFI": 132.7})
```

Overlaying known bearing fault frequencies (BPFO, BPFI, BSF, FTF) directly on the spectrum plot is a standard diagnostic technique, allowing engineers to visually confirm whether spectral peaks align with expected fault signatures.

### Statistical Visualization with Seaborn

```python
import seaborn as sns
import pandas as pd

# Correlation heatmap across sensor features
corr_matrix = sensor_df.corr()
fig, ax = plt.subplots(figsize=(10, 8))
sns.heatmap(corr_matrix, annot=True, cmap="coolwarm", center=0, ax=ax)
ax.set_title("Sensor Feature Correlation Matrix")

# Distribution comparison: healthy vs. degraded states
sns.violinplot(data=sensor_df, x="condition_label", y="rms_value")
```

Correlation heatmaps are commonly used during exploratory analysis to identify redundant sensor features before model training, while violin/box plots reveal whether a feature's distribution meaningfully separates healthy and degraded operating states.

### Interactive Visualization with Plotly

```python
import plotly.graph_objects as go
import plotly.express as px

# Interactive spectrogram (time-frequency heatmap)
fig = go.Figure(data=go.Heatmap(
    z=spectrogram_magnitude,
    x=time_bins,
    y=frequency_bins,
    colorscale="Viridis"
))
fig.update_layout(
    title="Vibration Spectrogram (svg_diagram)",
    xaxis_title="Time (s)",
    yaxis_title="Frequency (Hz)"
)
fig.show()

# Interactive trend with anomaly highlighting
fig = px.line(trend_df, x="timestamp", y="temperature", title="Bearing Temperature Trend")
fig.add_scatter(
    x=anomaly_df["timestamp"], y=anomaly_df["temperature"],
    mode="markers", marker=dict(color="red", size=8),
    name="Detected Anomaly"
)
```

Plotly's interactivity (pan, zoom, hover tooltips showing exact values) is particularly useful for spectrogram and long-duration trend inspection, where static images make it difficult to examine specific time windows or frequency bands closely.

### Building Interactive Dashboards with Dash

```python
from dash import Dash, dcc, html, Input, Output
import plotly.express as px

app = Dash(__name__)

app.layout = html.Div([
    html.H1("Machine Condition Monitoring Dashboard"),
    dcc.Dropdown(id="machine-selector", options=machine_id_options, value=machine_id_options[0]["value"]),
    dcc.Graph(id="sensor-trend-graph"),
    dcc.Interval(id="refresh-interval", interval=60*1000)  # refresh every 60s
])

@app.callback(
    Output("sensor-trend-graph", "figure"),
    Input("machine-selector", "value"),
    Input("refresh-interval", "n_intervals")
)
def update_graph(selected_machine, n):
    filtered_df = fetch_latest_sensor_data(selected_machine)
    fig = px.line(filtered_df, x="timestamp", y="value", color="sensor_name")
    return fig

if __name__ == "__main__":
    app.run(debug=True)
```

The `dcc.Interval` component triggers periodic callback execution, enabling near-real-time dashboard refresh without full page reload, a common pattern for live condition monitoring displays.

### Grafana for Time-Series Monitoring

Grafana is widely used in industrial settings because it connects directly to time-series databases commonly used for sensor telemetry (InfluxDB, Prometheus, TimescaleDB) without requiring custom application code.

```mermaid
flowchart LR
    A[PLC/SCADA Sensors] --> B[MQTT/OPC-UA Gateway]
    B --> C[Time-Series Database - InfluxDB/TimescaleDB]
    C --> D[Grafana Dashboard]
    D --> E[Real-Time Panels - Gauges, Trends, Alerts]
    D --> F[Alert Notifications - Email, Slack, PagerDuty]
```

Example Grafana alert rule concept (configured via UI or provisioning YAML):

```yaml
alert:
  name: "Bearing Temperature High"
  condition: "avg() OF query(A, 5m, now) IS ABOVE 85"
  notifications:
    - email
    - slack
```

[Unverified] Exact Grafana alerting syntax and configuration schema differ across Grafana versions (legacy alerting vs. unified alerting introduced in Grafana 8+); the current version's documentation should be consulted when implementing alert rules.

### Visualizing Model Outputs: Anomaly Scores and RUL Predictions

```python
import matplotlib.pyplot as plt

fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(12, 8), sharex=True)

ax1.plot(timestamps, sensor_values, color="gray", alpha=0.7)
ax1.set_ylabel("Sensor Value")
ax1.set_title("Raw Signal with Anomaly Score Overlay")

ax2.plot(timestamps, anomaly_scores, color="darkred")
ax2.axhline(y=threshold, color="black", linestyle="--", label="Alert Threshold")
ax2.fill_between(timestamps, anomaly_scores, threshold,
                   where=(anomaly_scores > threshold), color="red", alpha=0.3)
ax2.set_ylabel("Anomaly Score")
ax2.legend()
```

Stacked subplots aligning raw signal against derived anomaly scores or RUL curves on a shared time axis is a standard pattern that lets reviewers visually correlate model outputs with the underlying signal behavior that triggered them.

### Fleet-Level Visualization: Health Overview Dashboards

For monitoring many assets simultaneously, aggregate visual encodings are preferred over per-asset trend lines:

```python
import plotly.express as px

fig = px.scatter(
    fleet_health_df,
    x="days_since_last_maintenance",
    y="predicted_rul",
    color="health_status",  # e.g., Healthy, Warning, Critical
    size="criticality_score",
    hover_data=["machine_id", "location"],
    title="Fleet Health Overview (svg_diagram)"
)
```

Color-coded health status (commonly a traffic-light scheme: green/yellow/red) combined with bubble size for asset criticality allows maintenance planners to triage attention across large equipment fleets at a glance.

### 3D and Spatial Visualization

For equipment with multiple sensor locations (e.g., multi-point vibration monitoring on a turbine), 3D or spatial layouts can convey which physical location is degrading:

```python
import plotly.graph_objects as go

fig = go.Figure(data=go.Scatter3d(
    x=sensor_positions_x, y=sensor_positions_y, z=sensor_positions_z,
    mode="markers",
    marker=dict(
        size=8,
        color=current_severity_values,
        colorscale="RdYlGn_r",
        colorbar=dict(title="Severity")
    )
))
fig.update_layout(title="Equipment Sensor Severity Map (svg_diagram)")
```

### SVG Diagram: Condition Monitoring Dashboard Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360">
<text x="20" y="24" font-size="14" font-weight="bold" fill="#222">Condition Monitoring Dashboard Layout (svg_diagram)</text>
<rect x="20" y="40" width="290" height="140" fill="#eef3fb" stroke="#4a6fa5" stroke-width="1.5" />
<text x="30" y="58" font-size="11" fill="#333">Sensor Trend (Time Series)</text>
<polyline points="30,150 60,130 90,140 120,110 150,120 180,95 210,105 240,85 270,100 290,90" fill="none" stroke="#2b6cb0" stroke-width="2" />
<rect x="330" y="40" width="290" height="140" fill="#fbeeee" stroke="#a54a4a" stroke-width="1.5" />
<text x="340" y="58" font-size="11" fill="#333">Vibration Spectrum (FFT)</text>
<rect x="345" y="150" width="6" height="20" fill="#a54a4a" />
<rect x="365" y="120" width="6" height="50" fill="#a54a4a" />
<rect x="385" y="160" width="6" height="10" fill="#a54a4a" />
<rect x="405" y="100" width="6" height="70" fill="#c53030" />
<rect x="425" y="145" width="6" height="25" fill="#a54a4a" />
<rect x="445" y="155" width="6" height="15" fill="#a54a4a" />
<text x="400" y="95" font-size="8" fill="#c53030">BPFO</text>
<rect x="20" y="200" width="290" height="140" fill="#eefbf1" stroke="#4aa56a" stroke-width="1.5" />
<text x="30" y="218" font-size="11" fill="#333">Fleet Health Status</text>
<circle cx="60" cy="270" r="14" fill="#48bb78" />
<circle cx="110" cy="270" r="14" fill="#48bb78" />
<circle cx="160" cy="270" r="18" fill="#ecc94b" />
<circle cx="215" cy="270" r="22" fill="#e53e3e" />
<circle cx="270" cy="270" r="12" fill="#48bb78" />
<text x="30" y="325" font-size="9" fill="#555">Size = Criticality, Color = Health State</text>
<rect x="330" y="200" width="290" height="140" fill="#fdf6e3" stroke="#b58900" stroke-width="1.5" />
<text x="340" y="218" font-size="11" fill="#333">RUL / Anomaly Score</text>
<polyline points="345,320 375,310 405,300 435,275 465,255 495,220 525,190" fill="none" stroke="#b58900" stroke-width="2" />
<line x1="345" y1="260" x2="600" y2="260" stroke="#c53030" stroke-dasharray="4,3" stroke-width="1.5" />
<text x="500" y="255" font-size="8" fill="#c53030">Alert Threshold</text>
</svg>

### Common Pitfalls

- **Overloading dashboards with excessive panels**: too many simultaneous visualizations can obscure the specific signal that requires attention; prioritization based on alert severity or role-specific views is generally more effective
- **Using static plots for real-time monitoring needs**: Matplotlib figures require manual regeneration and are unsuited to live operational monitoring; interactive/streaming tools (Dash, Grafana, Bokeh) are more appropriate for that use case
- **Mismatched color encoding conventions**: inconsistent use of color (e.g., red meaning "critical" in one dashboard and "informational" in another) across an organization's tools can create confusion and slower response during incidents
- **Ignoring axis scaling and truncation**: truncated y-axes or inconsistent scaling across comparative trend plots can visually exaggerate or understate the severity of a condition change
- **Neglecting domain-expert-review context**: presenting raw model outputs (e.g., anomaly score alone) without the corresponding raw signal or physical fault frequency reference reduces technician ability to validate and trust the output

### Example: Complete Visualization Workflow

```python
import matplotlib.pyplot as plt
import numpy as np

def condition_report(signal, freqs, magnitude, anomaly_scores, threshold, fault_freqs):
    fig, axes = plt.subplots(3, 1, figsize=(12, 10))

    axes[0].plot(signal, color="steelblue", linewidth=0.7)
    axes[0].set_title("Raw Vibration Signal")

    axes[1].plot(freqs, magnitude, color="darkgreen")
    for name, f in fault_freqs.items():
        axes[1].axvline(f, color="red", linestyle="--", alpha=0.5)
        axes[1].text(f, max(magnitude)*0.9, name, rotation=90, fontsize=7)
    axes[1].set_title("Frequency Spectrum with Fault Reference Lines")

    axes[2].plot(anomaly_scores, color="darkred")
    axes[2].axhline(threshold, color="black", linestyle="--")
    axes[2].set_title("Anomaly Score Over Time")

    plt.tight_layout()
    return fig
```

**Related Topics**

- Human factors and UX design principles for maintenance technician-facing dashboards
- Real-time streaming architectures (Kafka, MQTT) feeding live visualization tools
- Alerting and notification systems tied to visualized thresholds
- SCADA/HMI integration with predictive maintenance visualization layers
- Explainable AI visualizations (SHAP plots, attention heatmaps) for model transparency
- Industrial historian systems (PI System, Wonderware) and their native visualization tools
- Accessibility and color-blind-safe palette design for critical alert visualizations