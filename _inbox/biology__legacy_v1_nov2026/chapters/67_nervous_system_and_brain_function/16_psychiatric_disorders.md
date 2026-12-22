## Psychiatric Disorders


### Overview

**Psychiatric disorders** (mental disorders) are clinically significant syndromes involving disturbances in cognition, emotion regulation, or behavior that reflect dysfunction in psychological, biological, or developmental processes and that cause distress or impairment. Diagnosis rests on standardized symptom-based criteria, principally the **DSM-5-TR** (American Psychiatric Association) and the **ICD-11** (World Health Organization), because validated biological diagnostic tests do not currently exist for most conditions. Causes are multifactorial: polygenic risk, early development, stress and adversity, substance exposure, medical illness, and social context interact across the lifespan, and the same risk factors often contribute to several diagnoses.

**Key Points**

- Psychiatric disorders are common. Global surveys estimate that roughly one in eight people live with a mental disorder at any time, and lifetime prevalence of at least one disorder is considerably higher (estimates vary by country, instrument, and definition).
- Diagnoses are **categorical constructs defined by symptom clusters**. Comorbidity is the rule, and there is substantial genetic overlap across diagnoses (for example, schizophrenia, bipolar disorder, and major depression).
- Neurobiological findings are **group-level, small to moderate in effect, and not diagnostic** for individuals. Alterations are described in circuits for emotion, reward, cognitive control, and threat processing, in neuromodulator systems, in stress-axis regulation, and in synaptic and immune function.
- Heritability is substantial for many disorders (roughly 40% for major depression, 60–80% for bipolar disorder, schizophrenia, autism, and ADHD in twin studies), but risk is highly polygenic, with individual variants of small effect.
- Treatment combines psychotherapy, pharmacotherapy, neuromodulation, and psychosocial support. Response is variable, and treatment decisions require individualized clinical evaluation.
- Alternative frameworks (such as **RDoC** and **HiTOP**) seek to describe psychopathology through dimensions and transdiagnostic mechanisms, not only categories.

```mermaid
flowchart TD
    G["Genetic risk (polygenic, rare variants)"] --> N["Neurodevelopment and brain circuits"]
    E["Environment: adversity, trauma, infection, substances, urbanicity"] --> N
    E --> S["Stress systems: HPA axis, inflammation"]
    G --> S
    N --> C["Circuit dysfunction: emotion, reward, control, perception"]
    S --> C
    C --> SYM["Symptoms and behavior"]
    SYM --> F["Functional impairment and distress"]
    P["Protective factors: support, coping, treatment"] -.-> C
    P -.-> F
    F -->|"feedback: stress, isolation, substance use"| E
```

### Classification and Diagnosis

#### Diagnostic Systems

| System | Features |
| --- | --- |
| **DSM-5-TR** | Categorical criteria, with specifiers for severity and course; chapters organized by disorder family and, loosely, developmental and neurobiological relatedness |
| **ICD-11** | WHO classification used for health statistics worldwide; includes a dedicated chapter for mental, behavioral, and neurodevelopmental disorders and a separate chapter for sleep–wake disorders |
| **RDoC (Research Domain Criteria; NIMH)** | Research framework that organizes constructs into domains (negative valence, positive valence, cognitive systems, social processes, arousal/regulatory systems, sensorimotor systems) studied across units of analysis from genes to behavior |
| **HiTOP (Hierarchical Taxonomy of Psychopathology)** | Empirical dimensional model with a general psychopathology factor ("p-factor"), broad spectra (internalizing, thought disorder, disinhibited and antagonistic externalizing, detachment, somatoform), and narrower syndromes |

**Limitations of categorical diagnosis.** Moderate reliability for some diagnoses (in DSM-5 field trials, reliability for major depression and generalized anxiety was lower than for conditions such as autism or schizophrenia), heterogeneity within categories (two people with the same diagnosis can share few symptoms), arbitrary thresholds between normal variation and disorder, and high comorbidity.

#### Clinical Assessment

- **Psychiatric interview and mental status examination:** Appearance, behavior, speech, mood and affect, thought process and content, perception (hallucinations), cognition, insight, and judgment.
- **Structured and semi-structured instruments:** SCID-5, MINI; symptom scales such as PHQ-9 (depression), GAD-7 (anxiety), HAM-D and MADRS (depression severity), YMRS (mania), PANSS (schizophrenia), Y-BOCS (obsessive-compulsive symptoms), and CAPS-5 (PTSD).
- **Medical differential diagnosis:** Thyroid disease, B12 deficiency, anemia, infections, autoimmune encephalitis, epilepsy, delirium, neurodegenerative disease, substance intoxication or withdrawal, and medication effects can produce psychiatric presentations. Laboratory testing and neuroimaging are used to **rule out** medical causes and are not used to diagnose primary psychiatric disorders.
- **Risk assessment:** Systematic evaluation of suicidality, violence risk, and capacity, which guides the level of care.

**Example**

The following Python code scores a PHQ-9 questionnaire and maps the total to the conventional severity bands. It illustrates how screening scores are computed. A screening score is not a diagnosis.

```python
def phq9_severity(item_scores):
    """item_scores: list of nine integers (0-3), per the PHQ-9 response scale."""
    if len(item_scores) != 9 or any(s not in (0, 1, 2, 3) for s in item_scores):
        raise ValueError("PHQ-9 requires nine items scored 0-3")
    total = sum(item_scores)
    if total <= 4:
        band = "minimal"
    elif total <= 9:
        band = "mild"
    elif total <= 14:
        band = "moderate"
    elif total <= 19:
        band = "moderately severe"
    else:
        band = "severe"
    # Item 9 (thoughts of self-harm) warrants clinical follow-up whenever > 0
    flag_item9 = item_scores[8] > 0
    return total, band, flag_item9

for scores in ([0, 1, 0, 1, 0, 0, 1, 0, 0],
               [2, 2, 1, 2, 1, 2, 2, 1, 0],
               [3, 3, 2, 3, 2, 3, 3, 2, 1]):
    total, band, flag = phq9_severity(scores)
    print(f"total={total:>2}  severity={band:<18} item9_follow_up={flag}")
```

**Output**

```text
total= 3  severity=minimal            item9_follow_up=False
total=13  severity=moderate           item9_follow_up=False
total=22  severity=severe             item9_follow_up=True
```

Cutoffs of 5, 10, 15, and 20 are the conventional severity thresholds. A common screening cutoff for probable depression is a total of 10 or higher, and positive screens require clinical interview for diagnosis.

### Neurobiological Foundations

#### Genetics

- **Twin and family studies** show moderate-to-high heritability for most major disorders.
- **Genome-wide association studies (GWAS)** have identified hundreds of loci for schizophrenia, bipolar disorder, depression, ADHD, and autism. Each has a small effect, and risk is summarized by **polygenic risk scores (PRS)**, which currently explain a limited share of variance and have limited predictive value for individuals.
- **Rare variants:** Copy number variants (for example, 22q11.2 deletion, 16p11.2 deletion and duplication, 15q11-13 abnormalities) and rare coding variants (for example, *SETD1A*, *GRIN2A*, and *SHANK3*) confer large but non-specific risk across schizophrenia, autism, intellectual disability, and epilepsy.
- **Cross-disorder overlap:** Genetic correlations are high between schizophrenia and bipolar disorder, and moderate between depression, anxiety, and ADHD. Cross-disorder analyses support partially shared risk architecture.
- **Gene–environment interplay:** Interactions and correlations (for example, genetic risk influencing exposure to adversity) are well documented conceptually, but specific candidate gene-by-environment findings (such as *5-HTTLPR* × stress) have not replicated reliably.

#### Neurotransmitter and Neuromodulator Systems

| System | Roles | Disorder links (simplified, with caveats) |
| --- | --- | --- |
| **Dopamine** | Reward prediction error, salience attribution, motivation, motor control | Elevated striatal presynaptic dopamine synthesis and release in psychosis; reduced reward-related signaling in depression and anhedonia; implicated in ADHD, addiction |
| **Serotonin (5-HT)** | Mood, impulse control, sleep, appetite | Target of SSRIs; simple "low serotonin" causation of depression is not supported by the evidence |
| **Noradrenaline** | Arousal, vigilance, stress response | Anxiety, PTSD hyperarousal, ADHD |
| **Glutamate** | Excitatory transmission, plasticity | NMDA receptor hypofunction models of schizophrenia (phencyclidine and ketamine effects); ketamine and esketamine produce rapid antidepressant effects |
| **GABA** | Inhibition, cortical rhythms | Anxiety (benzodiazepines act at GABA-A receptors); parvalbumin interneuron abnormalities in schizophrenia |
| **Acetylcholine** | Attention, learning | Muscarinic agonists show antipsychotic-like effects (xanomeline–trospium approved for schizophrenia in some regions) |
| **Endogenous opioids and endocannabinoids** | Reward, pain, stress | Substance use, mood regulation |
| **Oxytocin, CRH, neuropeptides** | Social behavior, stress | Anxiety and trauma-related disorders (research stage) |

Single-neurotransmitter explanations are oversimplified. Systems interact, and receptor subtype, brain region, and circuit context determine effects.

#### Brain Circuits

| Circuit or region | Function | Implicated in |
| --- | --- | --- |
| **Amygdala–prefrontal (vmPFC) circuit** | Threat detection and its regulation | Anxiety disorders, PTSD, depression |
| **Cortico-striato-thalamo-cortical loops** | Habit, action selection, cognitive control | OCD, Tourette syndrome, ADHD, addiction |
| **Mesolimbic reward circuit (VTA, nucleus accumbens)** | Motivation and reward | Addiction, depression (anhedonia), psychosis (aberrant salience) |
| **Default mode network** | Self-referential thought, rumination | Depression, schizophrenia, anxiety (altered connectivity) |
| **Frontoparietal control and salience networks** | Cognitive control, switching | Schizophrenia, bipolar disorder, ADHD, mood disorders |
| **Subgenual anterior cingulate cortex (sgACC)** | Mood and autonomic regulation | Treatment-resistant depression (target of deep brain stimulation research) |
| **Hippocampus** | Context, memory, stress regulation | PTSD, depression, schizophrenia (volume reductions reported in group studies) |
| **Thalamus and cerebellum** | Integration and coordination | Psychosis (dysconnectivity findings) |

#### Stress Systems, Immune Function, and Neuroplasticity

- **HPA axis:** Chronic stress and early adversity alter glucocorticoid signaling. Findings differ by disorder (hypercortisolism in a subset of depression, lower cortisol and enhanced negative feedback in some PTSD cohorts).
- **Inflammation:** A subset of people with depression show elevated CRP and cytokines. Evidence for causality is mixed, and anti-inflammatory trials are inconclusive. Genetic association of the *C4* complement locus with schizophrenia supports an immune link (see below).
- **Neuroplasticity:** Reduced neurotrophic signaling (BDNF), dendritic simplification in prefrontal cortex and hippocampus in chronic stress models, and rapid synaptogenesis after ketamine are among the proposed mechanisms. The causal significance of each in humans remains debated.
- **Gut–brain axis and microbiome:** Associations have been reported. Causal and clinical significance is not established [Speculation].

#### Neurodevelopmental Perspective

Many disorders have origins in early brain development. Prenatal exposures (infection, malnutrition, maternal stress, certain medications), obstetric complications, and adverse childhood experiences (abuse, neglect) raise risk. Adolescence is the period of peak onset for most disorders, a time of synaptic pruning, prefrontal maturation, and hormonal change, and about half of lifetime mental disorders begin by about age 14 and about three-quarters by about age 24 (large epidemiological estimates).

### Schizophrenia Spectrum Disorders

**Schizophrenia** is a chronic psychotic disorder with a lifetime prevalence of roughly 0.3–1%. Onset is typically in late adolescence to early adulthood.

#### Clinical Features

| Domain | Examples |
| --- | --- |
| **Positive symptoms** | Hallucinations (often auditory voices), delusions, disorganized speech and behavior |
| **Negative symptoms** | Diminished emotional expression, avolition, alogia, anhedonia, social withdrawal |
| **Cognitive symptoms** | Deficits in processing speed, working memory, attention, verbal memory, and executive function; a major determinant of functional outcome |

DSM-5-TR requires at least two characteristic symptoms (at least one being delusions, hallucinations, or disorganized speech) for a significant part of one month, with continuous signs for at least six months. Related diagnoses include schizophreniform disorder, schizoaffective disorder, delusional disorder, brief psychotic disorder, and substance- or medication-induced psychosis. The **prodrome** (attenuated symptoms and functional decline) and **clinical high-risk** states precede psychosis in some people, and only a minority of those identified as high risk transition to psychosis.

#### Neurobiology

- **Dopamine hypothesis:** Evolved from "hyperdopaminergia" to a model of **dysregulated striatal presynaptic dopamine** (increased synthesis capacity and release on PET imaging) producing **aberrant salience**, with prefrontal hypodopaminergia proposed for negative and cognitive symptoms. Antipsychotics block D2 receptors, and clinical potency correlates with D2 affinity.
- **Glutamate/NMDA hypofunction:** NMDA receptor antagonists (ketamine) induce positive, negative, and cognitive-like symptoms in healthy volunteers. Anti-NMDA receptor encephalitis, an autoimmune condition, can mimic acute psychosis.
- **GABAergic interneuron deficits:** Reduced parvalbumin interneuron markers in postmortem cortex are linked to impaired gamma oscillations and working memory.
- **Synaptic pruning and *C4*:** Sekar and colleagues (2016) found that schizophrenia risk is associated with structural variation of the complement component 4 gene (*C4A*), with greater *C4A* expression, and complement-mediated microglial synaptic pruning is a proposed mechanism. This is a hypothesis supported by genetic and model-organism data, and its role in human adolescent pruning is not proven.
- **Genetics:** GWAS (the Psychiatric Genomics Consortium) identified over a hundred risk loci, including the major histocompatibility complex region, *DRD2*, and genes in glutamatergic and synaptic pathways. Rare variants in *SETD1A* and others, and the 22q11.2 deletion (about 25% develop psychosis), confer high risk.
- **Brain imaging:** Group-level findings include enlarged ventricles, reduced cortical thickness and gray matter volume (frontal, temporal), hippocampal volume reduction, white-matter integrity changes, and altered functional connectivity. These overlap with healthy controls and cannot diagnose individuals.
- **Environmental risk factors:** Cannabis use (especially high-potency and early, heavy use), urban upbringing, migration, childhood trauma, and prenatal infection or famine.

#### Treatment

| Approach | Details |
| --- | --- |
| **Second-generation antipsychotics** (e.g., risperidone, olanzapine, quetiapine, aripiprazole, paliperidone, lurasidone, brexpiprazole, cariprazine) | D2 (partial) antagonism, with 5-HT2A activity; reduce positive symptoms; metabolic adverse effects (weight gain, dyslipidemia, diabetes risk) vary by agent |
| **First-generation antipsychotics** (e.g., haloperidol, chlorpromazine) | Strong D2 blockade; higher risk of extrapyramidal symptoms, hyperprolactinemia, and **tardive dyskinesia** |
| **Clozapine** | Most effective agent for treatment-resistant schizophrenia and reduces suicide risk; requires monitoring (agranulocytosis, myocarditis, seizures, metabolic effects) |
| **Long-acting injectable antipsychotics** | Improve adherence and may reduce relapse |
| **Muscarinic agents (xanomeline–trospium)** | Non-D2 mechanism; recent approval in some regions; long-term data are accumulating |
| **Psychosocial interventions** | Coordinated specialty care for first-episode psychosis, cognitive-behavioral therapy for psychosis, family psychoeducation, supported employment, cognitive remediation |
| **Neuromodulation** | Electroconvulsive therapy for refractory cases or catatonia; transcranial magnetic stimulation has limited and inconsistent evidence for negative symptoms and hallucinations |

Negative and cognitive symptoms respond poorly to existing drugs. Early intervention improves outcomes, and duration of untreated psychosis is associated with prognosis.

### Mood Disorders

#### Major Depressive Disorder (MDD)

**Core features:** At least two weeks of depressed mood and/or loss of interest or pleasure (anhedonia), with additional symptoms such as changes in sleep or appetite, fatigue, worthlessness or guilt, impaired concentration, psychomotor change, and suicidal ideation, causing impairment. Lifetime prevalence is on the order of 10–20% in many surveys, and women are diagnosed about twice as often as men.

**Subtypes and specifiers:** Melancholic, atypical, psychotic, peripartum onset, seasonal pattern, anxious distress, and catatonia. **Persistent depressive disorder (dysthymia)** involves chronic low-grade depression for at least two years. **Premenstrual dysphoric disorder** and **disruptive mood dysregulation disorder** are additional DSM-5 depressive diagnoses.

**Neurobiology (summary of findings with caveats):**

- Altered activity and connectivity in the sgACC, dorsolateral and ventromedial prefrontal cortex, amygdala, insula, and default mode network. Rumination is associated with default mode hyperconnectivity.
- Reduced ventral striatal reward responsiveness underlying anhedonia.
- Reduced hippocampal volume in group meta-analyses, which may be a consequence and a risk factor.
- Monoamine, glutamatergic, HPA axis, inflammatory, circadian, and neuroplasticity systems are all implicated. **Monoamine deficiency** is not a sufficient explanation, as shown by the delayed clinical onset of antidepressants and the lack of consistent monoamine depletion findings in untreated patients.
- Genetics: Over a hundred loci identified in large GWAS. Heritability about 35–40%.
- Environmental: Early adversity, chronic stress, loss, medical illness, and social isolation.

**Treatment:**

| Modality | Examples and notes |
| --- | --- |
| **Psychotherapy** | Cognitive behavioral therapy (CBT), behavioral activation, interpersonal therapy, and mindfulness-based cognitive therapy (for relapse prevention); efficacy comparable to antidepressants for mild-to-moderate depression in many trials |
| **SSRIs and SNRIs** | Sertraline, escitalopram, fluoxetine, venlafaxine, duloxetine; first-line for many patients. Benefits appear over weeks. Effect sizes versus placebo are modest on average, with larger benefit in more severe depression. Common adverse effects include nausea, sexual dysfunction, and sleep changes. Discontinuation symptoms can occur, and a boxed warning concerns increased suicidal thoughts in young people early in treatment, which requires monitoring |
| **Other antidepressants** | Bupropion, mirtazapine, vortioxetine, tricyclics, MAO inhibitors (with dietary and drug-interaction restrictions) |
| **Augmentation** | Atypical antipsychotics, lithium, thyroid hormone; esketamine nasal spray for treatment-resistant depression, given under supervision |
| **Ketamine/esketamine** | Rapid (hours to days) antidepressant effects through glutamatergic mechanisms; durability, dissociation, abuse potential, and long-term safety require careful management |
| **Neuromodulation** | **Electroconvulsive therapy (ECT)**: among the most effective treatments for severe, psychotic, or catatonic depression, with cognitive side effects (often transient memory problems). **Repetitive transcranial magnetic stimulation (rTMS)** for treatment-resistant depression, including accelerated protocols (such as theta-burst stimulation). Vagus nerve stimulation and deep brain stimulation are investigational or limited use |
| **Psychedelic-assisted therapy (psilocybin, MDMA)** | Under clinical investigation, with regulatory status that varies and is changing by jurisdiction; evidence quality, blinding challenges, and expectancy effects are active concerns |
| **Lifestyle and light therapy** | Exercise has supportive evidence, and bright light therapy is established for seasonal pattern |

About one-third of patients do not remit after the first antidepressant trial, as indicated by the STAR*D trial, and cumulative remission rates rise with subsequent steps (the exact figures are debated because of methodological critiques).

**Suicide risk.** Depression is a major risk factor for suicide. Risk assessment, safety planning, and means restriction are core practices. Anyone in crisis should contact local emergency services or a crisis line immediately.

#### Bipolar Disorders

**Bipolar I disorder** is defined by at least one **manic episode** (at least one week of abnormally elevated or irritable mood with increased energy, decreased need for sleep, grandiosity, pressured speech, racing thoughts, distractibility, and risky behavior, or any duration if hospitalization is needed). **Bipolar II disorder** involves hypomania (at least four days, without marked impairment) and major depressive episodes. **Cyclothymic disorder** involves chronic fluctuating subthreshold symptoms. Lifetime prevalence of the bipolar spectrum is about 1–3%.

**Neurobiology:** Very high heritability, circadian and sleep disruption, dysregulated reward and emotion circuits (amygdala–prefrontal), mitochondrial and calcium signaling hypotheses, and altered white-matter connectivity.

**Treatment:**

- **Mood stabilizers:** **Lithium** (the gold-standard maintenance treatment, with anti-suicide effect; requires monitoring of serum levels, renal and thyroid function, with narrow therapeutic index), valproate (avoid in pregnancy because of teratogenicity), lamotrigine (maintenance, more effective against depressive poles; slow titration to reduce risk of serious rash).
- **Antipsychotics:** Olanzapine, quetiapine, risperidone, aripiprazole, cariprazine, and lurasidone for acute mania or bipolar depression.
- **Antidepressant monotherapy** is generally avoided in bipolar disorder because of the risk of mood switching.
- **Psychosocial:** Psychoeducation, family-focused therapy, interpersonal and social rhythm therapy, and sleep regularity.
- **ECT** is effective for severe mania and depression.

### Anxiety, Trauma, and Obsessive-Compulsive Spectrum Disorders

#### Anxiety Disorders

**Anxiety** is anticipation of future threat, and **fear** is the response to immediate threat. Anxiety disorders are the most common class of psychiatric disorders and typically begin in childhood or adolescence.

| Disorder | Core features |
| --- | --- |
| **Generalized anxiety disorder** | Excessive, hard-to-control worry about multiple domains for at least six months, with tension, restlessness, fatigue, poor concentration, sleep disturbance |
| **Panic disorder** | Recurrent, unexpected panic attacks (abrupt surges of intense fear with palpitations, dyspnea, dizziness, fear of dying) followed by persistent concern or behavior change |
| **Agoraphobia** | Fear and avoidance of situations from which escape may be difficult |
| **Social anxiety disorder** | Marked fear of social scrutiny and negative evaluation |
| **Specific phobias** | Excessive fear of a specific object or situation (animals, heights, blood-injection-injury) |
| **Separation anxiety disorder, selective mutism** | Typically childhood onset |

**Neurobiology:** Hyperreactive amygdala and insula responses to threat, reduced prefrontal regulation, BNST involvement in sustained anxiety, altered GABA, serotonin, and noradrenergic signaling, and behavioral inhibition as a developmental temperament risk. Learning models emphasize fear conditioning, impaired extinction, and overgeneralization of fear.

**Treatment:** CBT with exposure is a first-line treatment. SSRIs and SNRIs are first-line pharmacotherapy. Buspirone, pregabalin (in some regions), and beta-blockers (for performance anxiety) are additional options. **Benzodiazepines** provide rapid relief, but carry risks of tolerance, dependence, withdrawal, cognitive impairment, and misuse, so long-term use is generally discouraged.

#### Post-Traumatic Stress Disorder (PTSD) and Related Conditions

**PTSD** follows exposure to actual or threatened death, serious injury, or sexual violence, with **intrusion** symptoms (flashbacks, nightmares), **avoidance**, negative changes in cognition and mood, and **hyperarousal** and reactivity, lasting more than one month. Most people exposed to trauma do not develop PTSD (lifetime prevalence about 6–8% in the general population in many countries, with higher rates after interpersonal violence). **Acute stress disorder** occurs within the first month, **adjustment disorder** follows identifiable stressors, and **complex PTSD** (an ICD-11 diagnosis) adds disturbances in self-organization (affect dysregulation, negative self-concept, relational difficulties).

**Neurobiology:** Amygdala hyperreactivity, reduced vmPFC and hippocampal function in group studies, impaired fear extinction and contextual discrimination, noradrenergic hyperactivity, and altered HPA feedback (often enhanced glucocorticoid sensitivity). Risk is influenced by genetics, prior adversity, trauma severity, and social support after trauma.

**Treatment:** Trauma-focused psychotherapies (prolonged exposure, cognitive processing therapy, EMDR) have the strongest evidence. SSRIs (sertraline, paroxetine) and venlafaxine are pharmacological first-line options. Prazosin is used for nightmares in some patients with mixed evidence. MDMA-assisted therapy has undergone phase 3 trials, and regulatory review outcomes and safety concerns (including study conduct issues) are evolving. Single-session psychological debriefing shortly after trauma is not recommended because it has not shown benefit and may be harmful.

#### Obsessive-Compulsive and Related Disorders

**Obsessive-compulsive disorder (OCD):** Recurrent intrusive thoughts (obsessions) and repetitive behaviors or mental acts (compulsions) performed to reduce distress, taking more than one hour a day or causing impairment. Lifetime prevalence is about 1–3%. Related disorders include body dysmorphic disorder, hoarding disorder, trichotillomania (hair-pulling), and excoriation (skin-picking) disorder.

**Neurobiology:** Hyperactivity in cortico-striato-thalamo-cortical circuits (orbitofrontal cortex, anterior cingulate, caudate), deficits in response inhibition and habit/goal-directed balance, and serotonergic and glutamatergic involvement. Heritability is substantial.

**Treatment:** **Exposure and response prevention (ERP)** is the first-line psychotherapy. SSRIs at higher doses and for longer durations than in depression, and clomipramine, are pharmacological options. Augmentation with antipsychotics can help some patients. Deep brain stimulation (FDA humanitarian device exemption for severe, refractory OCD in some jurisdictions) and TMS are options in selected cases.

### Neurodevelopmental Disorders

| Disorder | Core features | Neurobiology and notes |
| --- | --- | --- |
| **Autism spectrum disorder (ASD)** | Persistent deficits in social communication and interaction, plus restricted, repetitive behaviors and sensory differences, with onset in early development | Highly heritable (about 70–90% in twin studies), hundreds of implicated genes (*CHD8*, *SHANK3*, *SCN2A*, *SYNGAP1*), convergence on synaptic function and gene regulation; excitation-inhibition imbalance and altered connectivity hypotheses; no reliable biomarker. Vaccines do not cause autism, a conclusion supported by large epidemiological studies |
| **ADHD** | Persistent inattention and/or hyperactivity-impulsivity across settings with onset before age 12 | Heritability about 70–80%; dopaminergic and noradrenergic systems; delayed cortical maturation and frontostriatal and default mode differences at group level; stimulant medications (methylphenidate, amphetamines) and non-stimulants (atomoxetine, guanfacine) alongside behavioral interventions |
| **Intellectual disability** | Deficits in intellectual and adaptive functioning with developmental onset | Genetic (Down syndrome, fragile X), prenatal, perinatal, and environmental causes |
| **Specific learning disorder, communication disorders** | Reading, writing, math difficulties, language impairments | Reduced left-hemisphere reading network function in dyslexia |
| **Tic disorders and Tourette syndrome** | Motor and vocal tics | Cortico-striato-thalamo-cortical circuit dysfunction; dopamine modulation; behavioral therapy (CBIT) and medications |

Early identification and supportive services (educational, speech and language, occupational, behavioral) improve outcomes. Diagnostic rates have risen, driven by greater awareness, broader criteria, and improved detection, and the relative contribution of each factor is debated.

### Substance Use and Addictive Disorders

**Substance use disorder (SUD)** in DSM-5-TR is diagnosed by the number of criteria met (impaired control, social impairment, risky use, and pharmacological criteria such as tolerance and withdrawal) in a 12-month period, with severity mild (2–3), moderate (4–5), or severe (6 or more). Gambling disorder is the main behavioral addiction recognized in DSM-5-TR.

#### Neurobiology

Koob and Volkow describe an **addiction cycle** with three stages:

1. **Binge/intoxication:** Drug-induced dopamine and opioid release in the nucleus accumbens and basal ganglia reinforces use, and cues become motivationally salient (incentive sensitization).
2. **Withdrawal/negative affect:** Reduced reward function and recruitment of stress systems (CRF and dynorphin in the extended amygdala) generate dysphoria and drive negative reinforcement.
3. **Preoccupation/anticipation (craving):** Impaired prefrontal executive control, with glutamatergic drive from the prefrontal cortex and hippocampus, contributes to relapse.

A transition from goal-directed to habitual and compulsive use involves a shift from ventral to dorsal striatal control. Genetic factors account for about 40–60% of risk variance, and adolescence is a period of heightened vulnerability.

#### Substance-Specific Features and Treatments

| Substance class | Main mechanism | Medical treatments and approaches |
| --- | --- | --- |
| **Alcohol** | GABA-A potentiation, NMDA inhibition | Withdrawal can be life-threatening (seizures, delirium tremens) and requires medical management; naltrexone, acamprosate, disulfiram, and others for relapse prevention |
| **Opioids** | μ-opioid receptor agonism | **Opioid agonist therapy** (methadone, buprenorphine) reduces mortality and is first-line; naltrexone (extended-release); naloxone reverses overdose |
| **Stimulants (cocaine, amphetamines)** | Block or reverse dopamine/noradrenaline transporters | No approved medication for stimulant use disorder; contingency management has the strongest behavioral evidence |
| **Nicotine** | Nicotinic acetylcholine receptor agonism | Nicotine replacement, varenicline, bupropion, plus behavioral support |
| **Cannabis** | CB1 receptor agonism | Psychosocial treatments; cannabis use disorder and its links to psychosis risk with high-potency products are subjects of continuing research |
| **Sedatives (benzodiazepines)** | GABA-A positive modulation | Gradual supervised taper; abrupt cessation can cause seizures |

Effective approaches include motivational interviewing, CBT, contingency management, mutual-help groups, and harm reduction (such as syringe services and naloxone distribution). Co-occurring psychiatric disorders are common and require integrated treatment.

### Personality, Eating, Sleep, and Other Disorders

#### Personality Disorders

Enduring patterns of inner experience and behavior that deviate from cultural expectations, grouped in DSM-5-TR as Cluster A (odd/eccentric: paranoid, schizoid, schizotypal), Cluster B (dramatic/erratic: antisocial, borderline, histrionic, narcissistic), and Cluster C (anxious/fearful: avoidant, dependent, obsessive-compulsive). The alternative DSM-5 model and ICD-11 use dimensional severity and trait domains. **Borderline personality disorder** (emotional instability, unstable relationships, self-harm, fear of abandonment) has strong evidence for specialized psychotherapies, including **dialectical behavior therapy (DBT)**, mentalization-based treatment, and schema-focused therapy. Medications play an adjunctive role for specific symptoms.

#### Eating Disorders

| Disorder | Features |
| --- | --- |
| **Anorexia nervosa** | Restriction of energy intake leading to significantly low body weight, intense fear of gaining weight, and disturbance in body experience; high medical morbidity and mortality |
| **Bulimia nervosa** | Recurrent binge eating with compensatory behaviors (vomiting, laxatives, fasting, excessive exercise) |
| **Binge-eating disorder** | Recurrent binge eating without regular compensatory behaviors |
| **ARFID** | Avoidant/restrictive food intake without body image concerns |

Neurobiological research implicates altered reward and interoceptive processing and cognitive control differences, with strong genetic contributions. Treatment is based on family-based treatment for adolescents with anorexia nervosa, enhanced CBT (CBT-E), and medical and nutritional rehabilitation. Medical stabilization can be urgent. Anyone concerned about an eating disorder should seek care from a qualified clinician.

#### Sleep-Wake, Somatic Symptom, Dissociative, and Neurocognitive Disorders

- **Insomnia and other sleep-wake disorders** commonly co-occur with and often precede mood and anxiety disorders. CBT for insomnia (CBT-I) is first-line.
- **Somatic symptom and functional neurological disorders:** Distressing physical symptoms with disproportionate thoughts, feelings, or behaviors. Functional neurological disorder involves genuine neurological symptoms (weakness, seizures, movement disorders) from altered nervous system function, diagnosed on positive clinical signs, with physiotherapy and psychological therapy as treatments.
- **Dissociative disorders:** Depersonalization/derealization, dissociative amnesia, dissociative identity disorder, associated with trauma history and diagnostic controversy in some cases.
- **Delirium and neurocognitive disorders** (dementias) are addressed in neurology and geriatric psychiatry because of their overlap with psychiatric presentations.

### Psychiatric Disorders Across the Lifespan

| Stage | Key considerations |
| --- | --- |
| **Childhood** | Neurodevelopmental disorders, anxiety, disruptive behavior disorders (oppositional defiant, conduct); parent-mediated and school-based interventions |
| **Adolescence** | Peak onset of mood, anxiety, psychotic, eating, and substance use disorders; self-harm and suicide are leading causes of death; developmental sensitivity of reward and social processing |
| **Perinatal period** | Postpartum depression (about 1 in 7 births), perinatal anxiety, and postpartum psychosis (a psychiatric emergency, especially with bipolar disorder history); treatment decisions weigh maternal and fetal risk |
| **Midlife** | Mood disorders, substance use, and stress-related disorders; medical comorbidity |
| **Later life** | Depression, late-life anxiety, delirium, and dementia-related neuropsychiatric symptoms; polypharmacy and altered pharmacokinetics; late-onset psychosis requires medical and neurological evaluation |

### Treatment Principles

#### Pharmacological Classes (Summary)

| Class | Representative agents | Primary mechanisms | Principal cautions |
| --- | --- | --- | --- |
| **SSRIs/SNRIs** | Sertraline, escitalopram, venlafaxine | Block serotonin (and noradrenaline) reuptake transporters | Activation and suicidality warning in young people, sexual dysfunction, hyponatremia, bleeding risk with anticoagulants, serotonin syndrome in combination with other serotonergic agents |
| **Antipsychotics** | Aripiprazole, olanzapine, clozapine | D2 antagonism or partial agonism, 5-HT2A and other receptors | Metabolic syndrome, extrapyramidal symptoms, tardive dyskinesia, QT prolongation, neuroleptic malignant syndrome (rare) |
| **Mood stabilizers** | Lithium, valproate, lamotrigine, carbamazepine | Multiple (e.g., inositol and GSK-3 effects for lithium; sodium channel and GABA effects for anticonvulsants) | Lithium toxicity and renal effects; teratogenicity (valproate) |
| **Benzodiazepines and Z-drugs** | Lorazepam, diazepam, zolpidem | GABA-A positive allosteric modulation | Dependence, falls, respiratory depression with opioids and alcohol |
| **Stimulants and non-stimulants for ADHD** | Methylphenidate, amphetamine, atomoxetine | Dopamine and noradrenaline modulation | Appetite suppression, cardiovascular effects, misuse potential |
| **Glutamatergic agents** | Ketamine, esketamine | NMDA receptor antagonism | Dissociation, blood pressure elevation, abuse potential |

Medication choice requires individualized evaluation, including comorbidities, pregnancy, drug interactions, and patient preference. **Pharmacogenomic testing** (for example, *CYP2D6* and *CYP2C19* genotyping) can inform dosing for some drugs, and evidence that it improves clinical outcomes is mixed. Abrupt discontinuation of many psychiatric drugs can cause withdrawal or relapse, and changes should be supervised by a prescriber.

#### Psychotherapy

| Therapy | Core approach | Main indications |
| --- | --- | --- |
| **Cognitive behavioral therapy (CBT)** | Identify and modify unhelpful thoughts and behaviors | Depression, anxiety, OCD (as ERP), insomnia, psychosis, eating disorders |
| **Exposure-based therapies** | Graded confrontation with feared stimuli to promote extinction | Phobias, PTSD, panic, OCD |
| **Dialectical behavior therapy (DBT)** | Skills for distress tolerance, emotion regulation, interpersonal effectiveness | Borderline personality disorder, self-harm |
| **Interpersonal therapy (IPT)** | Focus on relationship and role transitions | Depression |
| **Psychodynamic therapy** | Explore unconscious patterns and relationships | Depression, personality disorders (evidence varies by condition) |
| **Acceptance and commitment therapy (ACT), mindfulness-based approaches** | Psychological flexibility and values-guided behavior | Anxiety, depression, chronic pain |
| **Family and couple interventions** | Address family communication and support | Schizophrenia, bipolar disorder, adolescent eating disorders |
| **Motivational interviewing and contingency management** | Enhance motivation; reinforce abstinence | Substance use disorders |

Common factors (therapeutic alliance, expectancy, empathy) contribute substantially to outcomes across therapies. Digital and internet-delivered CBT can expand access.

#### Brain Stimulation and Emerging Treatments

| Intervention | Notes |
| --- | --- |
| **ECT** | Brief generalized seizure under anesthesia and muscle relaxation; highly effective for severe depression, mania, catatonia, and some psychosis; memory side effects; stigma exceeds the risk profile |
| **rTMS, theta-burst stimulation** | Noninvasive cortical stimulation (typically left dorsolateral prefrontal cortex for depression) |
| **DBS, VNS, focused ultrasound** | Invasive or emerging approaches for refractory conditions |
| **Psychedelics and entactogens** | Psilocybin, MDMA, LSD under clinical trials; research questions include durability, safety, therapeutic context, and trial blinding |
| **Digital therapeutics, measurement-based care, AI tools** | Evidence still emerging; require validation, privacy protections, and clinical oversight |

#### Treatment Response Modeling

The relationship between treatment and symptom change can be summarized as a standardized effect size. **Cohen's d** compares the mean difference between groups to the pooled standard deviation:

$$d = \frac{\bar{x}_{treatment} - \bar{x}_{control}}{s_{pooled}},\qquad s_{pooled} = \sqrt{\frac{(n_1-1)s_1^2 + (n_2-1)s_2^2}{n_1+n_2-2}}$$

The **number needed to treat (NNT)** is the reciprocal of the absolute difference in response rates:

$$NNT = \frac{1}{p_{treatment} - p_{control}}$$

**Example**

```python
import numpy as np

def cohens_d(m1, s1, n1, m2, s2, n2):
    sp = np.sqrt(((n1 - 1) * s1**2 + (n2 - 1) * s2**2) / (n1 + n2 - 2))
    return (m1 - m2) / sp

# Hypothetical trial: mean improvement on a depression scale (higher = more improvement)
d = cohens_d(m1=11.0, s1=7.5, n1=150, m2=8.5, s2=7.5, n2=150)

# Hypothetical response rates
p_treat, p_ctrl = 0.52, 0.38
nnt = 1 / (p_treat - p_ctrl)

print(f"Cohen's d = {d:.2f}")
print(f"NNT = {nnt:.1f}")
```

**Output**

```text
Cohen's d = 0.33
NNT = 7.1
```

The values are hypothetical. A d of about 0.3 is conventionally "small-to-moderate," and effect sizes of this magnitude are typical for antidepressant versus placebo comparisons in aggregate analyses. Group averages mask substantial individual variation, and small average effects can include some people with large benefit.

### Risk, Prevention, and Public Health

- **Suicide:** A leading cause of death among young people worldwide. Risk factors include prior attempts, mood and substance use disorders, hopelessness, access to lethal means, and acute stressors. Prevention includes **means restriction**, safety planning, crisis lines, follow-up after discharge, and evidence-based treatments (such as CBT for suicide prevention, dialectical behavior therapy, lithium in mood disorders, and clozapine in schizophrenia). Asking about suicide does not increase risk. People in crisis should contact local emergency services or a crisis line without delay.
- **Prevention levels:** Universal (school-based programs), selective (high-risk groups such as children of parents with depression), and indicated (early symptoms).
- **Early intervention services:** Specialized first-episode psychosis programs improve functioning.
- **Social determinants:** Poverty, discrimination, adverse childhood experiences, violence, social isolation, and migration stress elevate risk. Access to care is limited in many regions, with a large treatment gap, particularly in low- and middle-income countries.
- **Physical health:** People with serious mental illness have markedly reduced life expectancy (often 10–20 years in some studies), mostly because of cardiovascular and metabolic disease, smoking, and unequal healthcare.
- **Stigma and discrimination:** Reduce help-seeking and worsen outcomes. Anti-stigma efforts and contact-based education show benefit.

### Research Methods

| Method | Application |
| --- | --- |
| **Epidemiology and large cohorts (e.g., registries, UK Biobank, longitudinal birth cohorts)** | Prevalence, risk factors, trajectories |
| **Twin, family, and GWAS studies** | Heritability, risk loci, polygenic scores, Mendelian randomization |
| **Structural and functional MRI, DTI, PET, EEG/MEG** | Group-level circuit and receptor findings; large consortium meta-analyses (e.g., ENIGMA) show small effects |
| **Postmortem and single-cell transcriptomics** | Cell-type-specific alterations |
| **iPSC-derived neurons and organoids** | Patient-derived cellular models of risk variants |
| **Animal models (stress paradigms, genetic models, pharmacological models)** | Mechanistic circuit work; limited ability to model uniquely human symptoms such as hallucinations or rumination |
| **Randomized controlled trials and meta-analyses** | Treatment efficacy; placebo response is large in many psychiatric trials |
| **Computational psychiatry** | Reinforcement learning, Bayesian and predictive-coding models of symptoms (e.g., aberrant precision weighting in psychosis) |
| **Network analysis of symptoms** | Models disorders as interacting symptom networks |
| **Experience sampling and digital phenotyping** | Ecological momentary assessment of mood and behavior via smartphones and wearables |
| **Biomarker and machine learning prediction** | Prognosis and treatment response; clinical utility still limited, with concerns about generalizability and bias |

### Limitations, Controversies, and Open Questions

- **Validity of diagnostic categories:** Symptom-based categories may not map onto distinct biological entities, and boundaries between normal and disordered experience are debated.
- **Biomarkers:** No clinically validated biomarker currently diagnoses a major psychiatric disorder or reliably predicts individual treatment response.
- **Monoamine hypotheses:** Chemical imbalance explanations are oversimplifications. Evidence for the role of serotonin in depression is contested, and antidepressant mechanisms are not fully understood.
- **Efficacy and overdiagnosis debates:** Placebo-controlled effect sizes for antidepressants are modest on average, and discussion continues over thresholds for diagnosis, medicalization, and rising diagnosis rates in some conditions.
- **Long-term medication effects:** Questions about long-term antipsychotic use and dosing, antidepressant discontinuation, and polypharmacy continue to be studied.
- **Replication:** Early findings in imaging and candidate-gene studies often failed to replicate, which led to large collaborative datasets and preregistration.
- **Heterogeneity and personalization:** Identifying subtypes that predict treatment response (such as inflammatory depression) is an active goal, with limited validated clinical applications to date.
- **Cultural context:** Symptom expression, help-seeking, and diagnostic criteria vary across cultures, and most research derives from Western, educated populations.
- **Ethics:** Involuntary treatment, capacity, consent, neurotechnology, psychedelics, and the use of AI in mental health raise ongoing ethical and regulatory questions.
- **Causal inference:** Distinguishing cause, consequence, and confound in brain–behavior associations remains difficult.

**Conclusion**

Psychiatric disorders arise from the interaction of polygenic risk, neurodevelopmental processes, stress and adversity, and social context, and they manifest as disturbances of emotion, cognition, perception, and behavior mediated by distributed brain circuits and neuromodulatory systems. Diagnosis remains clinical and symptom-based, and comorbidity and shared risk across diagnoses challenge categorical boundaries, which motivates dimensional frameworks such as RDoC and HiTOP. Effective treatments exist across psychotherapy, pharmacotherapy, neuromodulation, and psychosocial care, yet benefits vary, many patients do not remit, and access is unequal. Progress depends on integrating genetics, circuit-level neuroscience, computational modeling, and rigorous clinical trials, while addressing methodological limits, stigma, and the ethics of emerging technologies.

**Related Topics**

- Neurotransmitter systems and psychopharmacology
- Stress physiology and the HPA axis
- Emotion and motivation circuits
- Neurobiology of addiction
- Neurodevelopmental disorders and brain development
- Genetics of complex traits and polygenic risk scores
- Neuromodulation: ECT, TMS, and deep brain stimulation
- Computational psychiatry
- Psychotherapy research and mechanisms of change
- Psychiatric epidemiology and global mental health