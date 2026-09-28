## Photorespiration


### Overview

Photorespiration is a metabolic pathway triggered when RuBisCO catalyzes the oxygenation of ribulose-1,5-bisphosphate (RuBP) instead of its carboxylation. The resulting toxic byproduct, 2-phosphoglycolate, must be recycled through a multi-organelle salvage pathway spanning the chloroplast, peroxisome, and mitochondrion. This process consumes ATP and reducing power, releases previously fixed $\text{CO}_2$, and yields no net carbon gain, making it a significant drag on photosynthetic efficiency in C3 plants.

### Key Points

- Photorespiration is initiated by RuBisCO's oxygenase activity, which competes directly with its carboxylase activity for the same active site and substrate (RuBP).
- The pathway spans three organelles: the chloroplast, the peroxisome, and the mitochondrion, requiring extensive metabolite shuttling between them.
- Net outcome: for every two molecules of 2-phosphoglycolate processed, one $\text{CO}_2$ molecule is released and one 3-PGA is recovered back into the Calvin cycle, representing a 75% carbon recovery efficiency at best.
- Photorespiration is favored by high temperature, high light, and low $\text{CO}_2$/high $\text{O}_2$ conditions (e.g., during stomatal closure under drought stress).
- C4 and CAM plants have evolved carbon-concentrating mechanisms specifically to suppress photorespiration by maintaining high $\text{CO}_2$ concentrations around RuBisCO.

### Initiation: RuBisCO Oxygenation

$$RuBP + O_2 \xrightarrow{RuBisCO} 3\text{-}PGA + 2\text{-phosphoglycolate}$$

- RuBisCO's active site cannot perfectly discriminate between $\text{CO}_2$ and $\text{O}_2$ as substrates, since both compete for reaction with the same enediol intermediate of activated RuBP.
- Higher temperatures reduce RuBisCO's relative affinity for $\text{CO}_2$ over $\text{O}_2$ (lowering the specificity factor) and also reduce $\text{CO}_2$ solubility relative to $\text{O}_2$ in the aqueous stroma, compounding the shift toward oxygenation.
- One product, 3-PGA, re-enters the Calvin cycle normally; the other, 2-phosphoglycolate, is a metabolically toxic dead-end that inhibits several Calvin cycle enzymes if allowed to accumulate and must be salvaged.

### The Photorespiratory (C2) Pathway

#### Step 1: Chloroplast

- 2-phosphoglycolate is dephosphorylated by phosphoglycolate phosphatase to form glycolate, which is exported from the chloroplast to the peroxisome.

#### Step 2: Peroxisome

- Glycolate is oxidized by glycolate oxidase to glyoxylate, producing hydrogen peroxide ($\text{H}_2\text{O}_2$) as a byproduct, which is immediately detoxified by catalase.
- Glyoxylate is transaminated to glycine, using an amino group typically donated by glutamate or serine.
- Glycine is exported from the peroxisome to the mitochondrion.

#### Step 3: Mitochondrion

- Two molecules of glycine are converted to one molecule of serine by the glycine decarboxylase complex (GDC) and serine hydroxymethyltransferase (SHMT).
- This reaction releases one molecule of $\text{CO}_2$ (the source of photorespiratory carbon loss) and one molecule of $\text{NH}_3$ (ammonia), and generates NADH.
- The released ammonia must be reassimilated via the GS-GOGAT (glutamine synthetase/glutamate synthase) cycle at significant additional ATP and reducing-power cost, or nitrogen would be progressively lost from the cell.
- Serine is exported back to the peroxisome.

#### Step 4: Peroxisome (Return)

- Serine is converted back to glycerate via hydroxypyruvate as an intermediate, consuming NADH in the process.
- Glycerate is exported to the chloroplast.

#### Step 5: Chloroplast (Return)

- Glycerate is phosphorylated by glycerate kinase (consuming one ATP) to regenerate 3-PGA, which re-enters the Calvin cycle.

### Net Stoichiometry

For every two molecules of RuBP oxygenated (yielding two glycolate-derived carbons entering the pathway):

- 1 $\text{CO}_2$ is released (in the mitochondrion)
- 1 $\text{NH}_3$ is released and must be reassimilated
- 3-PGA is regenerated and returned to the Calvin cycle
- Net ATP and NADPH/NADH are consumed across the shuttling and reassimilation steps, representing a substantial energetic cost with no net carbon fixed

### Comparison: Carboxylation vs Oxygenation Outcomes

| Feature | Carboxylation (Calvin cycle) | Oxygenation (Photorespiration) |
| --- | --- | --- |
| Substrate | $\text{CO}_2$ | $\text{O}_2$ |
| Products | 2x 3-PGA | 1x 3-PGA + 1x 2-phosphoglycolate |
| Organelles involved | Chloroplast only | Chloroplast, peroxisome, mitochondrion |
| Net carbon outcome | Carbon fixed | Carbon partially lost as CO2 |
| Energy cost | ATP + NADPH consumed productively | ATP + NADPH/NADH consumed with no net gain |
| Nitrogen cycling | None | NH3 released, requires reassimilation |

### Evolutionary and Physiological Context

- Photorespiration is considered a vestige of RuBisCO's evolutionary origin in an ancient atmosphere with far higher $\text{CO}_2$ and negligible $\text{O}_2$ concentrations, an environment in which oxygenase activity carried little cost.
- Despite its apparent inefficiency, photorespiration is not merely wasteful: it plays roles in nitrogen metabolism, redox balancing (dissipating excess reducing power under high light), and protecting the photosynthetic apparatus from photoinhibition when Calvin cycle activity is otherwise limited. [Inference: the relative importance of these protective roles versus the pathway simply being an unavoidable consequence of RuBisCO's chemistry is debated in the literature.]
- C4 photosynthesis addresses this inefficiency by spatially separating initial carbon fixation (via PEP carboxylase, which does not react with $\text{O}_2$) from RuBisCO activity, concentrating $\text{CO}_2$ in bundle sheath cells where RuBisCO operates.
- CAM photosynthesis achieves a similar effect through temporal separation, fixing $\text{CO}_2$ at night and concentrating it during the day when stomata are closed.

### Diagram: Photorespiratory (C2) Pathway Across Organelles (svg_diagram)

```mermaid
flowchart TD
    subgraph Chloroplast1["Chloroplast (svg_diagram)"]
        RuBP["RuBP + O2 (RuBisCO)"] --> PG["2-phosphoglycolate"]
        PG --> Glycolate["Glycolate"]
    end

    subgraph Peroxisome1["Peroxisome (svg_diagram)"]
        Glycolate --> Glyoxylate["Glyoxylate + H2O2"]
        Glyoxylate --> Glycine["Glycine"]
    end

    subgraph Mitochondrion["Mitochondrion (svg_diagram)"]
        Glycine -->|"2 Glycine, GDC/SHMT"| Serine["Serine + CO2 + NH3"]
    end

    subgraph Peroxisome2["Peroxisome (svg_diagram)"]
        Serine --> Hydroxypyruvate["Hydroxypyruvate"]
        Hydroxypyruvate --> Glycerate["Glycerate"]
    end

    subgraph Chloroplast2["Chloroplast (svg_diagram)"]
        Glycerate -->|"+ATP"| PGA3["3-PGA"]
        PGA3 --> CalvinCycle["Back to Calvin cycle"]
    end
```

### Example

During midday on a hot, dry day, a C3 plant closes its stomata to limit water loss. This restricts $\text{CO}_2$ diffusion into the leaf while \text{O}_2}
 produced by ongoing photosynthesis accumulates in the intercellular air spaces. As the internal $\text{CO}_2$:$\text{O}_2$ ratio drops, RuBisCO increasingly catalyzes oxygenation of RuBP. Each oxygenation event commits carbon to the photorespiratory pathway, where it is shuttled through the peroxisome and mitochondrion, ultimately releasing a portion of it back as $\text{CO}_2$ and consuming additional ATP for ammonia reassimilation and glycerate phosphorylation — reducing the plant's net photosynthetic carbon gain even though light and enzymatic machinery remain fully active.

### Conclusion

Photorespiration is an energetically costly consequence of RuBisCO's imperfect substrate specificity, recovering only a fraction of the carbon it processes while consuming significant ATP and reducing power. Its prevalence under hot, dry, high-light conditions has been a major evolutionary pressure driving the emergence of C4 and CAM carbon-concentrating strategies, and it remains a key target in efforts to improve crop photosynthetic efficiency.

### Related Topics

- RuBisCO specificity factor and carboxylation/oxygenation kinetics
- C4 photosynthesis and PEP carboxylase-based carbon concentration
- CAM photosynthesis and nocturnal carbon fixation
- Glycine decarboxylase complex (GDC) structure and mechanism
- GS-GOGAT nitrogen reassimilation cycle
- Engineering synthetic photorespiratory bypass pathways in crops