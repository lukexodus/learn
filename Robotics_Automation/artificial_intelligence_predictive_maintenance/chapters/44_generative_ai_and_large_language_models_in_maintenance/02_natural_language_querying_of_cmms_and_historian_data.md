## Natural Language Querying of CMMS and Historian Data


### Overview

Natural language querying (NLQ) allows maintenance and reliability personnel to interact with CMMS/EAM systems and industrial historians using conversational questions rather than SQL queries, historian-specific query languages (such as PI AF query syntax), or navigating multi-screen reporting interfaces. By translating natural language into structured queries or retrieving relevant context via retrieval-augmented generation, LLM-based interfaces make historically siloed operational data accessible to technicians and engineers without specialized query-writing skills.

### Why This Matters for Predictive Maintenance

**Key Points**

- CMMS and historian systems typically require SQL knowledge, vendor-specific query builders, or dedicated BI tool training to extract non-trivial insights, creating a bottleneck where only a small number of "power users" can answer ad hoc questions
- Maintenance technicians and frontline engineers, who often have the most relevant domain context to interpret results, frequently lack direct query access or the technical skill to formulate complex queries
- Natural language interfaces can reduce the time from "I have a question about this asset's history" to "I have an answer" from a multi-step reporting request to a single conversational exchange
- This capability functions as a complement to, not a replacement for, structured dashboards and reports — it is best suited to ad hoc, exploratory, and long-tail questions rather than routine, repeated reporting needs already well-served by existing dashboards

### Architecture Patterns

```mermaid
flowchart TD
    A[Natural Language Question] --> B{Query Translation Approach}
    B --> C[Text-to-SQL - Structured CMMS Database]
    B --> D[Text-to-Query-Language - Historian API]
    B --> E[RAG over Indexed Data - Unstructured/Mixed Content]
    C --> F[Execute Generated SQL Query]
    D --> G[Execute Generated Historian Query]
    E --> H[Retrieve Relevant Context Chunks]
    F --> I[Format Results as Natural Language Answer]
    G --> I
    H --> I
    I --> J[Response to User with Source Citation]
```

### Pattern 1: Text-to-SQL for Structured CMMS Data

For CMMS databases with well-defined relational schemas (work orders, assets, parts, technicians), an LLM can translate a natural language question into a SQL query, execute it against the database, and format the result conversationally.

```python
import anthropic

client = anthropic.Anthropic()

def generate_sql_from_question(question, schema_description):
    prompt = f"""Given this database schema:
{schema_description}

Translate the following question into a valid SQL query. Respond with only the SQL query, no explanation.

Question: {question}"""

    response = client.messages.create(
        model="claude-sonnet-4-6",
        max_tokens=300,
        messages=[{"role": "user", "content": prompt}]
    )
    return response.content[0].text.strip()

schema = """
Table: work_orders (id, asset_id, description, status, priority, created_date, closed_date, failure_code)
Table: assets (id, asset_name, location, asset_type, criticality)
"""

sql_query = generate_sql_from_question(
    "How many high-priority work orders were created for pumps in the last 90 days?",
    schema
)
```

**Executing and formatting the result:**

```python
import sqlite3
import pandas as pd

def execute_and_format(sql_query, db_connection, original_question):
    result_df = pd.read_sql_query(sql_query, db_connection)

    format_prompt = f"""The user asked: "{original_question}"
The query returned this data:
{result_df.to_string()}

Provide a concise, natural language answer to the user's question based on this data."""

    response = client.messages.create(
        model="claude-sonnet-4-6",
        max_tokens=200,
        messages=[{"role": "user", "content": format_prompt}]
    )
    return response.content[0].text
```

**Key Points**

- Text-to-SQL approaches require providing the model with an accurate schema description (table names, columns, relationships, and ideally sample values) to generate correct queries
- Read-only database credentials should be used for the query execution step, since a generated SQL query could theoretically include destructive statements if not properly validated or sandboxed
- Query validation (checking that only SELECT statements are generated, enforcing row limits, timeout constraints) is a necessary safeguard before executing any LLM-generated SQL against a production database

### Pattern 2: Querying Historian Data (Time-Series APIs)

Industrial historians (OSIsoft/AVEVA PI System, InfluxDB, TimescaleDB) typically expose their own query APIs or query languages rather than standard SQL, requiring a translation layer specific to that historian's interface.

```python
def generate_historian_query(question, tag_metadata):
    prompt = f"""Given these available historian tags and their descriptions:
{tag_metadata}

Translate this question into a structured query specification as JSON with fields:
tag_name, start_time, end_time, aggregation (avg/max/min/none).

Question: {question}"""

    response = client.messages.create(
        model="claude-sonnet-4-6",
        max_tokens=200,
        messages=[{"role": "user", "content": prompt}]
    )
    return response.content[0].text  # parse as JSON, then call historian's actual API
```

```mermaid
flowchart LR
    A[Natural Language Question] --> B[LLM - Extract Tag, Time Range, Aggregation]
    B --> C[Structured Query Spec - JSON]
    C --> D[Historian Client Library - PI Web API, InfluxDB Client]
    D --> E[Raw Time-Series Result]
    E --> F[LLM - Summarize/Format Answer]
```

**Key Points**

- Mapping natural language equipment references ("the feed pump on line 3") to exact historian tag names ("FEED_PUMP_L3_VIB_01") typically requires a tag metadata lookup or embedding-based fuzzy matching layer, since historian tag naming conventions rarely match how people describe equipment conversationally
- Time range parsing ("last week," "during the outage in March," "since the last PM") needs to be resolved to concrete timestamps, which the LLM can generally handle for common phrasings but should be validated for edge cases (e.g., ambiguous relative dates)
- Aggregation requests ("average temperature," "peak vibration") should map to the historian's native aggregation functions rather than pulling raw high-frequency data and aggregating client-side, for performance reasons at scale

### Pattern 3: Retrieval-Augmented Generation (RAG) for Mixed/Unstructured Content

For questions that span both structured records and unstructured content (maintenance notes, inspection reports, equipment manuals), RAG retrieves relevant context chunks from a vector database before generating an answer, rather than translating the question into a structured query.

```python
def rag_query_cmms_and_logs(question, vector_db, sql_results=None):
    query_embedding = get_text_embedding(question)
    relevant_chunks = vector_db.similarity_search(query_embedding, k=5)

    context_parts = [f"[Source: {c['source_id']}]: {c['text']}" for c in relevant_chunks]
    if sql_results is not None:
        context_parts.append(f"[Structured query result]: {sql_results.to_string()}")

    context = "\n\n".join(context_parts)
    prompt = f"""Answer the question using only the provided context. Cite sources.

Context:
{context}

Question: {question}"""

    response = client.messages.create(
        model="claude-sonnet-4-6",
        max_tokens=500,
        messages=[{"role": "user", "content": prompt}]
    )
    return response.content[0].text
```

This hybrid pattern — combining a structured query result with retrieved unstructured context in a single prompt — is well-suited to questions like "why does the maintenance team keep flagging this valve, and what does the vibration trend show," which spans both a CMMS work order history query and a historian trend lookup.

### Handling Ambiguity and Asset Identity Resolution

**Key Points**

- Equipment can be referred to by multiple names across systems (a functional location code in the CMMS, a different tag prefix in the historian, and yet another colloquial name used by technicians); a canonical asset mapping layer, similar to the asset ID reconciliation needed for CMMS/EAM integration generally, is often a prerequisite for reliable natural language querying across systems
- When a question is genuinely ambiguous (e.g., multiple assets match "the compressor"), the system should ask a clarifying question rather than silently guessing and returning results for the wrong asset
- Confidence signaling — indicating when the system is uncertain about which asset, tag, or time range was intended — helps prevent users from acting on a misinterpreted query result

### Safety and Governance Considerations

**Key Points**

- **Read-only access enforcement** — natural language querying interfaces for reporting and analysis should generally be restricted to read-only database/API access, with any write actions (creating or modifying work orders) requiring explicit, separately-gated confirmation steps, consistent with a broader principle that read operations can be more freely automated than write operations
- **Query result validation** — for critical decisions (e.g., safety-related equipment status), results derived from natural language queries should be cross-checked against the source system directly rather than trusted blindly, particularly during initial deployment while the translation layer's reliability is still being established
- **Audit logging** — logging the natural language question, the generated structured query, and the returned result supports both debugging translation errors and maintaining an audit trail for how operational decisions were informed
- **Access control inheritance** — the natural language interface should respect the same role-based access controls as the underlying CMMS/historian systems, rather than providing a backdoor that bypasses existing data governance

### Common Pitfalls

- **Trusting generated SQL without validation**: an LLM-generated SQL query can be syntactically valid but semantically incorrect (e.g., joining tables incorrectly, misinterpreting a date range), producing a confident-sounding but wrong answer; spot-checking translated queries against known-answer test questions during deployment is a necessary validation step
- **Inadequate schema/tag context in prompts**: providing an incomplete or outdated schema/tag description leads to systematically incorrect query generation; this context should be kept synchronized with the actual underlying system structure
- **Silent misinterpretation of ambiguous asset references**: without an asset identity resolution layer, natural language queries can silently return results for the wrong piece of equipment when naming is ambiguous across systems
- **Treating natural language answers as infallible**: LLM-generated summaries of query results can occasionally misstate or oversimplify the underlying data; for consequential decisions, the underlying structured data should be reviewed directly rather than relying solely on the natural language summary
- **Allowing unrestricted write access via natural language commands**: enabling natural language-triggered work order creation or data modification without strict confirmation and validation steps introduces meaningful operational risk if the translation layer misinterprets intent

### Related Topics

- Large Language Models for maintenance log analysis
- Retrieval-Augmented Generation (RAG) architectures for industrial knowledge bases
- CMMS and EAM system integration architecture
- Master data management for canonical asset identity across systems
- Industrial historian systems (PI System, InfluxDB, TimescaleDB) query interfaces
- Text-to-SQL techniques and validation strategies
- Governance, RBAC, and audit logging for AI-assisted operational tools