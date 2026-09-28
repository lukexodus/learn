## Conversational Diagnostic Assistants for Technicians


### Overview

Conversational diagnostic assistants are LLM-powered interfaces that guide maintenance technicians through fault diagnosis and troubleshooting via natural, multi-turn dialogue, combining equipment knowledge, historical failure patterns, and real-time sensor context to help technicians reason through a problem in the field. Unlike static troubleshooting flowcharts, these assistants can adapt their questioning based on the technician's responses, incorporate retrieved documentation on demand, and draw on an asset's specific history rather than presenting generic guidance.

### Why Conversational Interaction Suits Diagnostic Work

**Key Points**

- Fault diagnosis is inherently iterative: a technician's initial observation often needs follow-up questions to narrow down the likely cause, which static documentation or simple search cannot replicate
- Less experienced technicians benefit from a dialogue that mimics consulting a senior colleague, asking clarifying questions and suggesting the next most informative check rather than requiring the technician to already know what to search for
- Conversational interfaces can integrate multiple information sources on the fly (equipment manuals, historical work orders, live sensor readings) in response to how the conversation unfolds, rather than requiring the technician to manually consult each source separately
- This capability builds directly on retrieval-augmented generation for equipment manuals and natural language querying of CMMS/historian data, combining both into an interactive, multi-turn diagnostic experience

### Architecture Overview

```mermaid
flowchart TD
    A[Technician Initial Symptom Report] --> B[Conversational Diagnostic Assistant]
    B --> C{Information Sufficient?}
    C -->|No| D[Ask Clarifying Question]
    D --> A
    C -->|Yes, Partial| E[Retrieve Relevant Context]
    E --> E1[Equipment Manual/SOP - RAG]
    E --> E2[Historical Work Orders - Similar Cases]
    E --> E3[Live Sensor Data - Current Readings]
    E1 --> F[Synthesize Diagnostic Hypothesis]
    E2 --> F
    E3 --> F
    F --> G[Suggest Next Diagnostic Step or Likely Cause]
    G --> H{Technician Confirms or Provides New Info}
    H --> C
    G --> I[Resolution - Log to Work Order]
```

### Multi-Turn Diagnostic Dialogue Implementation

```python
import anthropic

client = anthropic.Anthropic()

def diagnostic_conversation_turn(conversation_history, asset_context, retrieved_context=None):
    system_prompt = f"""You are a maintenance diagnostic assistant helping a technician 
troubleshoot equipment in the field. Ask focused clarifying questions when information 
is insufficient to form a hypothesis. When you have enough information, suggest the most 
likely cause(s) ranked by probability, and recommend a specific next diagnostic check. 
Always ground technical claims in the provided context; if uncertain, say so and suggest 
consulting the full manual or a senior technician.

Asset context: {asset_context}
{"Retrieved reference material: " + retrieved_context if retrieved_context else ""}"""

    response = client.messages.create(
        model="claude-sonnet-4-6",
        max_tokens=400,
        system=system_prompt,
        messages=conversation_history
    )
    return response.content[0].text

# Example conversation flow
conversation = [
    {"role": "user", "content": "Pump P-204 is making a grinding noise, started this morning"}
]

asset_context = "Pump P-204: centrifugal pump, installed 2019, 3 bearing-related work orders in past 18 months"
reply_1 = diagnostic_conversation_turn(conversation, asset_context)
# Assistant might ask: "Is the noise constant or does it vary with pump speed? 
# Have you noticed any change in vibration or temperature at the bearing housing?"

conversation.append({"role": "assistant", "content": reply_1})
conversation.append({"role": "user", "content": "Constant, and yes the bearing housing feels warmer than usual"})

reply_2 = diagnostic_conversation_turn(conversation, asset_context)
# Assistant can now narrow toward bearing wear/failure given the pattern and prior history
```

### Integrating Live Sensor Data into the Dialogue

A more advanced pattern allows the assistant to pull current sensor readings mid-conversation when the technician's answers suggest a specific check would be informative:

```python
def get_live_sensor_reading(asset_id, sensor_tag):
    # Illustrative call to a historian API or IoT platform
    return historian_client.get_current_value(asset_id=asset_id, tag=sensor_tag)

def diagnostic_turn_with_sensor_lookup(conversation_history, asset_context, asset_id):
    # LLM determines if a sensor check would help, requests specific tag
    decision_prompt = f"""Based on this conversation, would checking a specific live 
sensor reading help narrow the diagnosis? If so, respond with just the sensor type 
needed (e.g., "vibration", "bearing_temperature"). If not, respond "NONE"."""

    decision_response = client.messages.create(
        model="claude-sonnet-4-6",
        max_tokens=20,
        messages=conversation_history + [{"role": "user", "content": decision_prompt}]
    )

    sensor_needed = decision_response.content[0].text.strip()
    live_reading = None
    if sensor_needed != "NONE":
        live_reading = get_live_sensor_reading(asset_id, sensor_needed)

    context_addition = f"Live {sensor_needed} reading: {live_reading}" if live_reading else None
    return diagnostic_conversation_turn(conversation_history, asset_context, context_addition)
```

This pattern lets the assistant proactively incorporate real-time data (e.g., pulling the current bearing temperature from the historian) into its reasoning rather than relying solely on what the technician reports verbally, though it requires an integration layer connecting the LLM interaction loop to the historian/IoT platform's live data API.

### Grounding Diagnostic Suggestions in Historical Precedent

```mermaid
flowchart LR
    A[Current Symptom Description] --> B[Semantic Search - Similar Past Work Orders]
    B --> C[Retrieved Similar Cases with Outcomes]
    C --> D[LLM - Weigh Current Case Against Historical Precedent]
    D --> E[Ranked Hypothesis List with Historical Base Rates]
```

```python
def find_similar_historical_cases(symptom_description, vector_db, asset_type_filter, top_k=5):
    query_embedding = get_text_embedding(symptom_description)
    similar_cases = vector_db.similarity_search(
        query_embedding, k=top_k, filter={"asset_type": asset_type_filter}
    )
    return similar_cases  # includes historical failure mode found and resolution

similar_cases = find_similar_historical_cases(
    "grinding noise, warm bearing housing, centrifugal pump",
    vector_db, asset_type_filter="centrifugal_pump"
)
```

Surfacing retrieved similar historical cases and their confirmed outcomes (what the actual failure mode turned out to be) allows the diagnostic assistant to weight its hypothesis ranking based on empirical base rates from the specific plant's own history, rather than relying purely on generic domain knowledge.

### Escalation and Uncertainty Handling

**Key Points**

- When the conversation does not converge on a confident hypothesis after reasonable clarifying questions, the assistant should explicitly recommend escalation to a senior technician or engineer rather than continuing to guess
- Safety-relevant symptoms (unusual electrical smells, signs of structural failure, pressure system anomalies) should trigger an immediate recommendation to follow established safety protocols and stop work, rather than continued conversational troubleshooting
- The assistant should distinguish between confidently grounded suggestions (backed by retrieved manual content or clear historical precedent) and more speculative reasoning, being transparent with the technician about which category a given suggestion falls into

```python
SAFETY_TRIGGER_KEYWORDS = ["burning smell", "smoke", "sparking", "structural crack", "pressure relief"]

def check_safety_escalation(user_message):
    if any(keyword in user_message.lower() for keyword in SAFETY_TRIGGER_KEYWORDS):
        return ("SAFETY ESCALATION: This symptom may indicate an immediate safety hazard. "
                "Stop diagnostic conversation and follow plant safety protocol / lockout-tagout "
                "procedure immediately. Contact your safety officer or supervisor.")
    return None
```

[Inference] A simple keyword-based safety trigger is a basic first-line safeguard; a more robust production implementation would likely combine this with the LLM's own judgment of conversational context to catch safety-relevant situations not captured by a fixed keyword list, though keyword triggers provide a deterministic, auditable safety net that purely model-based judgment alone may not guarantee.

### Logging Diagnostic Sessions to the CMMS

```python
def log_diagnostic_session(work_order_id, conversation_history, final_hypothesis, cmms_client):
    session_summary = {
        "work_order_id": work_order_id,
        "diagnostic_transcript": conversation_history,
        "ai_suggested_hypothesis": final_hypothesis,
        "session_timestamp": datetime.utcnow().isoformat()
    }
    cmms_client.attach_diagnostic_session(work_order_id, session_summary)
```

Attaching the full diagnostic conversation transcript to the associated work order preserves the reasoning trail, supporting both auditability and future model improvement by comparing the AI-suggested hypothesis against the failure mode the technician ultimately confirmed.

### Comparison to Static Troubleshooting Approaches

| Dimension | Static Flowchart/Manual | Conversational Diagnostic Assistant |
| --- | --- | --- |
| Adaptability | Fixed decision tree, same path for all users | Adapts questions based on technician's specific responses |
| Historical context integration | None, generic guidance only | Can incorporate asset-specific failure history |
| Live data integration | Requires manual lookup by technician | Can pull relevant sensor readings mid-conversation |
| Accessibility for novice technicians | Requires technician to navigate the flowchart correctly | Mimics guided conversation with an experienced colleague |
| Auditability | Static document, no session-specific record | Full conversation transcript can be logged per work order |
| Risk of incorrect guidance | Limited to what was pre-authored and reviewed | Requires ongoing validation since generated responses vary by conversation |

### Common Pitfalls

- **Insufficient grounding leading to fabricated technical claims**: a conversational assistant without adequate retrieval grounding risks generating plausible-sounding but unverified technical guidance (e.g., an incorrect torque value or an invented failure mechanism); RAG grounding and explicit uncertainty acknowledgment are important safeguards
- **Failing to escalate safety-relevant symptoms promptly**: an assistant overly focused on continuing diagnostic dialogue could delay a needed safety escalation if not designed with explicit safety-trigger logic
- **Overconfidence in low-information scenarios**: presenting a ranked hypothesis list with unwarranted confidence when the underlying evidence (technician's brief description, limited sensor context) is genuinely ambiguous can mislead a technician toward the wrong repair
- **Ignoring the value of the diagnostic transcript**: failing to log the full conversation to the work order loses valuable data for later comparing AI-suggested hypotheses against confirmed outcomes, missing an opportunity to measure and improve the assistant's diagnostic accuracy over time
- **Treating the assistant as a replacement for technician judgment and experience**: the assistant should function as a decision-support tool that augments technician expertise, not as an authority that overrides a technician's own observations or a senior colleague's judgment in ambiguous or safety-relevant situations

### Related Topics

- Retrieval-Augmented Generation for equipment manuals and SOPs
- Natural language querying of CMMS and historian data
- AI-assisted work order and failure report generation
- Large Language Models for maintenance log analysis
- Safety-critical AI system design principles for industrial applications
- Human-in-the-loop validation workflows for AI-assisted technical guidance
- Mobile CMMS interfaces and field technician workflow design