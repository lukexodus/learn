## Long Sequence Transformer Variants


### Overview

Standard self-attention costs $O(T^2)$ in both time and memory for sequence length $T$, which becomes prohibitive for the long run-to-failure histories common in degradation modeling — sequences spanning thousands of cycles or samples are not uncommon, and full quadratic attention over such lengths quickly exceeds practical memory budgets. Long-sequence Transformer variants modify the attention mechanism, the sequence representation, or both, to reduce this cost while retaining as much of the long-range modeling capability that motivated adopting attention in the first place. This item surveys the major families of approaches — sparse attention, low-rank/linear attention, patch-based sequence compression, and recurrence-augmented hybrids — and their applicability to predictive maintenance.

### Key Points

- **Sparse attention**: Restrict each query to attend to a structured subset of keys (local windows, fixed strides, or learned/logarithmic patterns) rather than all $T$ keys, reducing complexity to sub-quadratic.
- **Low-rank / linear attention**: Approximate the $T \times T$ attention matrix via a low-rank factorization or kernel trick, achieving $O(T)$ or $O(T \log T)$ complexity.
- **Patch/segment-based compression**: Divide the sequence into fixed-size patches before attention, reducing the effective sequence length the attention mechanism operates over (analogous to Vision Transformer patching).
- **Hierarchical/hybrid recurrence-attention models**: Combine local recurrent or convolutional processing with global attention only over compressed summaries, limiting quadratic cost to a much shorter derived sequence.
- **Trade-off dimension**: Every variant trades some degree of full pairwise interaction fidelity for computational tractability; the right choice depends on whether the degradation signal's relevant dependencies are predominantly local, periodic, or genuinely long-range and sparse.

### Complexity Landscape

| Variant family | Time complexity | Memory complexity | Mechanism |
| --- | --- | --- | --- |
| Full self-attention | $O(T^2 d)$ | $O(T^2)$ | Dense pairwise attention |
| Sparse/local-window attention | $O(Tw \cdot d)$ | $O(Tw)$ | Attend only within window $w \ll T$ |
| Strided/dilated sparse attention | $O(T\sqrt{T} d)$ (typical) | $O(T\sqrt{T})$ | Fixed structured sparsity pattern |
| ProbSparse (Informer) | $O(T \log T \cdot d)$ | $O(T \log T)$ | Attend only to top-scoring "active" queries |
| Linear attention (kernel-based) | $O(T d^2)$ | $O(Td)$ | Kernel factorization avoids explicit $T \times T$ matrix |
| Patch-based (PatchTST) | $O((T/p)^2 d)$ | $O((T/p)^2)$ | Attention over $T/p$ patches instead of $T$ raw steps |
| Hierarchical recurrence-attention | $O(T)$ local + $O(M^2)$ global, $M \ll T$ | $O(T + M^2)$ | Local RNN/CNN summarization + attention over summaries |

### Sparse Attention Patterns

**Structured Sparsity Comparison (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320">
<rect x="0" y="0" width="900" height="320" fill="#ffffff" />
<text x="450" y="22" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Attention Sparsity Patterns (svg_diagram)</text>


<text x="120" y="50" font-family="sans-serif" font-size="12" text-anchor="middle">Full (dense)</text>

<g transform="translate(60,60)">

<rect x="0" y="0" width="120" height="120" fill="none" stroke="`#374151`" />

<rect x="0" y="0" width="120" height="120" fill="`#1e40af`" opacity="0.7" />

</g>



<text x="330" y="50" font-family="sans-serif" font-size="12" text-anchor="middle">Local window</text>

<g transform="translate(270,60)">

<rect x="0" y="0" width="120" height="120" fill="none" stroke="`#374151`" />

<polygon points="0,0 120,0 120,20 20,120 0,120" fill="`#065f46`" opacity="0.7" />

</g>



<text x="540" y="50" font-family="sans-serif" font-size="12" text-anchor="middle">Strided / dilated</text>

<g transform="translate(480,60)">

<rect x="0" y="0" width="120" height="120" fill="none" stroke="`#374151`" />

<g fill="`#b45309`" opacity="0.7">

<rect x="0" y="0" width="15" height="120" />

<rect x="30" y="0" width="15" height="120" />

<rect x="60" y="0" width="15" height="120" />

<rect x="90" y="0" width="15" height="120" />

</g>

</g>



<text x="750" y="50" font-family="sans-serif" font-size="12" text-anchor="middle">ProbSparse (active queries)</text>

<g transform="translate(690,60)">

<rect x="0" y="0" width="120" height="120" fill="none" stroke="`#374151`" />

<rect x="10" y="10" width="100" height="6" fill="`#991b1b`" opacity="0.8" />

<rect x="10" y="40" width="100" height="6" fill="`#991b1b`" opacity="0.8" />

<rect x="10" y="90" width="100" height="6" fill="`#991b1b`" opacity="0.8" />

</g>

<text x="450" y="250" font-family="sans-serif" font-size="11" fill="#6b7280" text-anchor="middle">
Colored regions = query-key pairs actually computed; blank = skipped (assumed negligible attention weight)
</text>
</svg>

**Local window attention** restricts each query at position $i$ to attend only within $[i-w, i+w]$:

$$\text{Attention}_{local}(q_i) = \text{softmax}\left(\frac{q_i K_{[i-w:i+w]}^\top}{\sqrt{d_k}}\right)V_{[i-w:i+w]}$$

reducing complexity to $O(Tw)$. This suits degradation signals where the dominant dependencies are local (short-term transients, immediate sensor correlations), but risks missing rare, temporally distant precursor events unless combined with a global mechanism.

**Strided/dilated attention** attends to positions at fixed intervals (e.g., every $k$-th position), analogous to dilated convolutions, providing coarse long-range coverage at reduced cost, often combined with local windows in a hybrid pattern (as in Longformer's sliding-window-plus-global-token design).

### ProbSparse Self-Attention (Informer)

Informer observes that attention score distributions are typically dominated by a small subset of "active" queries whose attention distribution deviates significantly from uniform, while most queries produce near-uniform (low-information) attention weights. ProbSparse attention identifies the top-$u$ most informative queries via a sparsity measurement:

$$M(q_i, K) = \max_j \frac{q_i k_j^\top}{\sqrt{d_k}} - \frac{1}{T}\sum_{j=1}^{T} \frac{q_i k_j^\top}{\sqrt{d_k}}$$

and computes full attention only for the top-$u$ queries by this measure (with $u = O(\log T)$), while the remaining queries receive the mean value vector as an approximation. This achieves $O(T \log T)$ complexity while [Inference] retaining most of the modeling benefit in practice for sequences where informativeness genuinely concentrates in a subset of queries — a property that should be verified rather than assumed for a given degradation dataset, since some degradation signals may have more uniformly distributed relevance.

### Linear / Kernelized Attention

Linear attention variants (e.g., Linformer, Performer) reformulate the softmax attention computation to avoid explicitly materializing the $T \times T$ matrix. One common approach approximates the softmax kernel via a feature map $\phi(\cdot)$:

$$\text{softmax}(q^\top k) \approx \phi(q)^\top \phi(k)$$

allowing the attention computation to be reordered using the associativity of matrix multiplication:

$$\left(\phi(Q)\phi(K)^\top\right)V = \phi(Q)\left(\phi(K)^\top V\right)$$

The right-hand side computes $\phi(K)^\top V$ first (an $O(Td^2)$ operation independent of a $T \times T$ intermediate), reducing overall complexity to $O(Td^2)$ — linear in sequence length. The approximation quality depends on the chosen feature map $\phi$, and different choices (random Fourier features, ELU+1 kernels) trade off approximation fidelity against computational simplicity.

### Patch-Based Sequence Compression (PatchTST-style)

Rather than modifying the attention mechanism itself, patch-based approaches reduce the sequence length attention operates over by first segmenting the raw sequence into patches:

$$X \in \mathbb{R}^{T \times d} \rightarrow X_{patched} \in \mathbb{R}^{(T/p) \times (pd)}$$

with patch length $p$ and stride $s \leq p$ (overlapping if $s < p$). Attention then operates over $T/p$ patch tokens rather than $T$ raw timesteps, reducing the $T \times T$ attention matrix to a $(T/p) \times (T/p)$ matrix — a quadratic reduction in the patching factor $p$. This is directly analogous to health-indicator or segment-level windowing approaches used with recurrent architectures, applied specifically to make attention computationally tractable at long horizons. Channel-independent patching (treating each sensor channel as a separate univariate sequence processed by shared model weights, as in PatchTST) additionally avoids the parameter growth associated with modeling all channel interactions explicitly, though it forgoes directly modeling cross-channel dependencies within the attention mechanism itself.

### Hierarchical Recurrence-Attention Hybrids

A local encoder (small RNN, 1D-CNN, or windowed self-attention) first compresses short local segments into per-segment summary vectors; a global attention mechanism then operates only over this much shorter sequence of summaries. If the raw sequence has $T$ timesteps segmented into $M$ segments ($M \ll T$), the quadratic cost applies only to $M$, while local processing of each segment is linear. This design is well suited to degradation data with a natural cycle-level or maintenance-interval-level granularity, since the local encoder can absorb high-frequency within-cycle detail while the global attention layer reasons over the coarser degradation trajectory.

### Example: Local Window Attention Implementation

```python
import torch
import torch.nn as nn
import torch.nn.functional as F

class LocalWindowAttention(nn.Module):
    def __init__(self, d_model, num_heads, window_size):
        super().__init__()
        self.window_size = window_size
        self.num_heads = num_heads
        self.d_k = d_model // num_heads
        self.W_q = nn.Linear(d_model, d_model)
        self.W_k = nn.Linear(d_model, d_model)
        self.W_v = nn.Linear(d_model, d_model)
        self.W_o = nn.Linear(d_model, d_model)

    def build_local_mask(self, T, device):
        idx = torch.arange(T, device=device)
        dist = (idx.unsqueeze(0) - idx.unsqueeze(1)).abs()
        return dist <= self.window_size  # (T, T) boolean, True = allowed

    def forward(self, x):
        batch_size, T, _ = x.shape
        Q = self.W_q(x).view(batch_size, T, self.num_heads, self.d_k).transpose(1, 2)
        K = self.W_k(x).view(batch_size, T, self.num_heads, self.d_k).transpose(1, 2)
        V = self.W_v(x).view(batch_size, T, self.num_heads, self.d_k).transpose(1, 2)

        scores = torch.matmul(Q, K.transpose(-2, -1)) / (self.d_k ** 0.5)

        mask = self.build_local_mask(T, x.device)  # (T, T)
        scores = scores.masked_fill(~mask, float('-inf'))

        attn = F.softmax(scores, dim=-1)
        out = torch.matmul(attn, V)
        out = out.transpose(1, 2).contiguous().view(batch_size, T, -1)
        return self.W_o(out)
```

### Example: Patch Embedding for PatchTST-Style Input

```python
import torch
import torch.nn as nn

class PatchEmbedding(nn.Module):
    def __init__(self, patch_len, stride, d_model, n_channels):
        super().__init__()
        self.patch_len = patch_len
        self.stride = stride
        # channel-independent: same projection applied per channel
        self.proj = nn.Linear(patch_len, d_model)

    def forward(self, x):
        # x: (batch, n_channels, T)
        batch_size, n_channels, T = x.shape
        # unfold into overlapping patches
        patches = x.unfold(dimension=2, size=self.patch_len, step=self.stride)
        # patches: (batch, n_channels, n_patches, patch_len)
        n_patches = patches.size(2)
        patches = patches.reshape(batch_size * n_channels, n_patches, self.patch_len)
        embedded = self.proj(patches)  # (batch*n_channels, n_patches, d_model)
        return embedded.view(batch_size, n_channels, n_patches, -1)
```

### Output

For a run-to-failure sequence of $T=3000$ raw samples, applying full self-attention would require materializing a $3000 \times 3000$ attention matrix per head (9M entries). A patch-based approach with `patch_len=30, stride=15` reduces this to roughly 199 patch tokens, yielding a $199 \times 199$ attention matrix (~40K entries) — over two orders of magnitude reduction — while a local window variant with `window_size=50` bounds each query to at most 101 keys, achieving linear scaling in $T$ at the cost of not directly modeling dependencies beyond the window without an additional global mechanism.

### Selecting a Variant for Predictive Maintenance

```mermaid
flowchart TD
    A[Long degradation sequence] --> B{Dependencies predominantly local or global?}
    B -->|Mostly local, short transients| C[Local window attention]
    B -->|Periodic / duty-cycle structure| D[Strided or auto-correlation attention]
    B -->|Sparse but critical long-range events| E[ProbSparse / top-k attention]
    B -->|Need full long-range coverage, budget-constrained| F[Linear / kernelized attention]
    B -->|Natural cycle-level granularity available| G[Hierarchical recurrence-attention hybrid]
    B -->|Moderate reduction acceptable, preserve locality| H[Patch-based compression]
```

### Common Pitfalls

- Selecting a sparse or local attention pattern without first confirming (e.g., via full-attention weight visualization on a subset of data) that the actual degradation-relevant dependencies are indeed local or structured, rather than genuinely long-range and irregular.
- Choosing patch length/stride for patch-based compression without validating against the physical scale of degradation-relevant events, risking a patch boundary that splits a meaningful transient across two patches inconsistently.
- Assuming linear attention approximations preserve full-attention accuracy uniformly; approximation quality is kernel- and data-dependent, and degradation should be checked against a full-attention baseline on a representative subset before deploying only the efficient variant.
- Applying long-sequence variants to already-short windowed inputs (e.g., 30–50 cycle windows) where standard full self-attention is computationally trivial — the added architectural complexity provides no benefit and adds unnecessary implementation risk in that regime.

### Comparison Summary

| Variant | Preserves full pairwise interaction | Handles periodicity explicitly | Implementation complexity | Best fit |
| --- | --- | --- | --- | --- |
| Local window | No (bounded range) | No | Low | Locally dominant dependencies |
| Strided/dilated | Partial | Partial | Low–moderate | Mixed local + coarse long-range |
| ProbSparse | Approximate (top-k queries) | No | Moderate | Sparse, concentrated informativeness |
| Linear/kernelized | Approximate (kernel factorization) | No | Moderate–high | Need long-range at linear cost |
| Patch-based (PatchTST) | Full, but over compressed tokens | No (unless combined with decomposition) | Low–moderate | General-purpose long-sequence efficiency |
| Hierarchical recurrence-attention | Full at summary level only | Can be engineered via segment design | Moderate–high | Natural multi-scale granularity present |

**Related Topics**

- Informer ProbSparse Attention and Autoformer Auto-Correlation Mechanisms
- PatchTST Channel-Independent Patch Embedding Design
- Kernelized and Linear Attention Approximations (Performer, Linformer)
- Longformer-Style Sliding Window Plus Global Token Attention
- Hierarchical Encoder Design for Multi-Scale Degradation Signals
- Empirical Benchmarking Methodology for Long-Sequence Model Selection