## Multi Language Support


### Overview

**Multi-language support** in an HMI is the set of design, configuration, and runtime mechanisms that let the same application present its text, formats, and sometimes graphics in more than one human language without duplicating screens or logic. It lets operators work in their preferred language, supports multinational plants and machine builders who ship equipment worldwide, and reduces misreading and operating errors caused by language barriers.

Several related terms are used throughout this reference:

- **Internationalization (i18n)**: designing the application so that it *can* be adapted to many languages and regions (separating text from layout, using flexible layouts, using Unicode).
- **Localization (l10n)**: adapting the application to a *specific* language and region (translating text, formatting numbers and dates, adjusting units and graphics).
- **Locale**: a combination of language and region, typically written as a tag such as `en-US`, `de-DE`, `zh-CN`, or `ar-SA`, which governs formatting conventions as well as text.
- **Text library / language table**: a structured collection of text entries, each identified by a stable key and holding one translation per language.
- **Runtime language switching**: changing the displayed language while the application is running, without a restart or project reload.

**Key Points**

- The core principle is to **separate text from design**: screens reference a text *key*, and the active language determines which translation is displayed. Hard-coded text embedded in graphics defeats this.
- Translation is more than replacing words. Text length, number and date formats, units, reading direction, fonts, and alarm text all affect the design.
- Language support must cover the **whole operator experience**: static labels, dynamic status text, alarm messages, popups, keypad prompts, reports, and help text.
- Safety-relevant text (warnings, interlock messages, emergency instructions) deserves controlled translation and review by qualified people, and some regulations and standards place requirements on warning language and content. Applicability depends on the machine, region, and regulation, so verify the requirements that apply (for example, the language requirements in machinery safety regulations).
- Feature names, object names, and configuration procedures vary by vendor and software version. Verify against the documentation of the platform in use.

### Why Multi-Language Matters

| Driver | Explanation |
| --- | --- |
| Multinational workforce | Operators in one plant may speak different languages |
| Machine builders (OEMs) | One machine design is delivered to many countries |
| Safety and error reduction | Operators act correctly when messages are understood quickly |
| Regulatory and contractual requirements | Some regions or customers require documentation and interface text in the local language |
| Maintenance and support | Service staff may need a different language from operators |
| Template reuse | A single multilingual project avoids maintaining one copy per language |

### Architecture of a Multi-Language HMI

A multilingual HMI separates content into layers so that adding a language is a data task and not a redesign.

```mermaid
flowchart TD
    A["Screen Object: Label, button, alarm text"] --> B["Text Key: e.g. TXT_PUMP_START"]
    B --> C["Text Library: One column per language"]
    D["Active Language Tag or Setting"] --> E["Runtime Language Selector"]
    C --> E
    E --> F["Rendered Text on Screen"]
    G["Locale Settings: Number, date, unit formats"] --> F
    H["Font Set: Glyph coverage per language"] --> F
```

| Layer | Role |
| --- | --- |
| Presentation objects | Labels, buttons, alarm lists, and fields that display text |
| Text keys | Stable identifiers that never change once released |
| Text library | Translations organized by key and language |
| Language selector | The mechanism that sets the active language (user profile, button, controller value) |
| Locale and formatting | Numeric, date, time, and unit conventions |
| Fonts and rendering | Glyph coverage and layout engine (including right-to-left support where applicable) |

### Categories of Translatable Content

| Category | Examples | Notes |
| --- | --- | --- |
| Static labels | Screen titles, button captions, tab names | Handled by the text library |
| Dynamic status text | `Running`, `Stopped`, `Fault`, mode names | Usually selected by an index from the PLC (enumerated state text) |
| Alarm and event text | `T-101 High Level` | Often stored in an alarm server, so translations must be configured there as well |
| Tooltips and help | Field descriptions, help pages | Often overlooked |
| Popups and dialogs | Confirmation prompts, error messages | Include system dialogs where the platform allows |
| Units and formatting | `°C`, `bar`, decimal separators | Formatting depends on locale, and unit conversion is a separate decision |
| Recipe and report text | Recipe names, column headers, printed reports | Reports may use a different mechanism from screens |
| Graphics with embedded text | Images and P&ID bitmaps containing words | Must be redrawn per language or avoided |
| Audible and speech output | Voice annunciation | Rare, but requires per-language recordings |
| User-entered text | Operator comments, batch notes | Stored as entered and generally not translated automatically |

### Text Library Design

A text library is the central data structure. Design it so that it survives growth in languages and screens.

#### Key Naming

| Guideline | Example |
| --- | --- |
| Use stable, descriptive keys that do not depend on the English wording | `PUMP_BTN_START` rather than `Start_Button_Text_V2` |
| Group keys by function or screen | `ALM_`, `BTN_`, `LBL_`, `MSG_` prefixes |
| Never reuse a key for a different meaning | Translators and tests rely on key identity |
| Keep one concept per key | Do not join sentence fragments from several keys |
| Include context notes | A comment such as "Button, max 10 characters" |

#### Example Text Library

| Key | English (en-US) | German (de-DE) | Spanish (es-ES) | Context Note |
| --- | --- | --- | --- | --- |
| `BTN_START` | Start | Start | Iniciar | Button, max 10 chars |
| `BTN_STOP` | Stop | Stopp | Parar | Button, max 10 chars |
| `STS_RUNNING` | Running | Läuft | En marcha | Status field |
| `STS_FAULT` | Fault | Störung | Fallo | Status field |
| `MSG_PERM_FAIL` | Start blocked: permissive not met | Start blockiert: Freigabe fehlt | Arranque bloqueado: permiso no cumplido | Operator message |

(Translations shown are illustrative. Production text must be reviewed by qualified native speakers with domain knowledge.)

**Key Points**

- Do not build sentences by concatenating translated fragments. Word order and grammar differ between languages, so use whole-sentence entries with **placeholders** for variable parts.
- Provide a **fallback language** (often English or the site default) so a missing translation shows readable text and not a blank or raw key. Treat any fallback occurrence as a defect to track.

### Text Expansion and Layout

Translated text length differs from the source language, and layouts must accommodate it. As a commonly cited rule of thumb, translations from English into languages such as German, French, or Spanish can be roughly 20% to 40% longer, and very short strings can expand proportionally more [Inference: percentages vary by language, domain, and string length, so verify with actual translations].

A simple allowance for design purposes is:

$$L_{design} = L_{src} \times (1 + e)$$

where $L_{src}$ is the source text length in characters and $e$ is the expansion factor. For example, a 10-character English caption designed with $e = 0.4$ should be given room for $10 \times 1.4 = 14$ characters.

Layout practices:

| Practice | Rationale |
| --- | --- |
| Size buttons and fields for the longest translation, not the English text | Prevents clipping |
| Allow multi-line wrapping for labels where space permits | Handles long words |
| Avoid fixed-width text boxes tightly fitted to English | Prevents truncation |
| Use abbreviations consistently and define them per language | Saves space without ambiguity |
| Test with a **pseudo-localization** or longest-language pass | Finds clipping early |
| Right-align or left-align consistently per script direction | Preserves readability |
| Do not rely on text-only meaning when space is tight | Combine with standard icons and symbols |

### Character Sets, Encoding, and Fonts

| Topic | Guidance |
| --- | --- |
| Unicode | Use Unicode (UTF-8 or UTF-16 as the platform requires) for storing text. Legacy code pages limit the languages that can coexist in one project |
| Font coverage | A font must include the glyphs for each script. A Latin font typically lacks Chinese, Japanese, Korean, Arabic, Hebrew, Thai, or Cyrillic coverage |
| Font per language | Many platforms allow different fonts to be assigned per language |
| Font size | CJK (Chinese, Japanese, Korean) characters often need a larger size for legibility than Latin characters at the same nominal size |
| Embedded devices | Panels with limited memory may only load a subset of fonts, so confirm the font and glyph budget |
| Missing glyphs | Show as boxes or blanks, and are a common test finding |
| Combining characters and ligatures | Scripts such as Arabic and Thai need a rendering engine with complex text shaping, which some embedded HMI runtimes lack |

**Right-to-left (RTL) languages** such as Arabic and Hebrew affect more than text direction:

- Text alignment and reading order reverse.
- Layout mirroring (menus, navigation, progress bars) may be required.
- Numbers and embedded Latin text inside RTL text follow bidirectional (bidi) rules.
- Many industrial HMI runtimes have limited or no RTL support, so confirm platform capability before committing to an RTL language [Inference: support varies widely by product and version].

### Locale-Specific Formatting

Locale affects how values are presented, and misreading a number can be dangerous.

| Item | Variation | Example |
| --- | --- | --- |
| Decimal separator | Period or comma | `1,234.5` (en-US) vs. `1.234,5` (de-DE) |
| Thousands separator | Comma, period, space, or none | `1,000` vs. `1.000` vs. `1 000` |
| Date order | Month/day/year, day/month/year, year-month-day | `11/15/2026` vs. `15.11.2026` vs. `2026-11-15` |
| Time format | 12-hour or 24-hour | `3:45 PM` vs. `15:45` |
| First day of week | Sunday or Monday | Affects calendar pickers |
| Currency | Symbol and position | `$100` vs. `100 €` |
| Numerals | Western or other digit sets in some locales | Platform-dependent |

**Key Points**

- Ambiguous date formats such as `03/04/2026` are a known risk in multinational plants. For logs, reports, and audit trails, prefer an unambiguous format such as ISO 8601 (`2026-11-15`) and consistent UTC storage, as noted in time-synchronization best practice.
- Decimal separator confusion in **data entry** is high-risk. A value entered as `1,5` may be read as 1.5 or 15 depending on the parser. Make sure the entry field and the stored value follow the same locale rules, and validate ranges authoritatively in the controller.
- Separate **display formatting** from **stored values**. Store numbers as numeric types in a neutral form, and format only at presentation.

### Units of Measure

Language and units are separate concerns. Translating a label does not convert a value.

| Approach | Description | Consideration |
| --- | --- | --- |
| Fixed engineering units | The process always uses one unit set (for example, SI) | Simplest and safest, with unit labels translated only |
| Display-unit conversion | HMI converts values to the user's preferred units | Risk of confusion, rounding, and inconsistent limits |
| Dual display | Both units shown | Uses more space, and avoids ambiguity |

If display conversion is used, the conversion must be applied consistently to values, limits, setpoints entered by the user (converted back to the controller unit), trends, and alarm text. For example, a temperature conversion from degrees Celsius to degrees Fahrenheit is:

$$T_F = T_C \times \frac{9}{5} + 32$$

For instance, $T_C = 70$ gives $T_F = 70 \times 1.8 + 32 = 158$. A conversion error in one place (for example, an alarm limit still shown in the original unit) can mislead operators. Where possible, keep the controller and recipe data in a single unit system and limit conversions to the display layer, with clear unit labels.

### Language Selection Mechanisms

| Mechanism | Description | Best For |
| --- | --- | --- |
| Manual selector (flag, name, or code list) | Operator picks from a list | Shared stations |
| Per-user language | Language stored in the user profile and applied at login | Individual accounts, supports multilingual shifts |
| Controller-driven | A PLC value (index) sets the language | Machines with a local selector or recipe-driven setting |
| Operating system locale | HMI follows the workstation language setting | Single-language stations |
| Browser/device locale | Web-based HMI follows the client | Remote and mobile clients |
| Persistent default | A configured start-up language | After restart |

**Design guidance**

- Label each language choice **in its own language** (for example, "Deutsch", "Español", "中文"), not a flag icon alone. Flags represent countries rather than languages, and several languages share a country (and vice versa).
- Make language switching available **from every screen** or from a fixed header, so an operator facing an unfamiliar language can find it. A recognizable icon (such as a globe) alongside text helps.
- Decide the **scope** of switching: per client session (one operator's choice does not change another's) or global for the whole system. For alarm servers and shared services, confirm whether language is per client or per server.
- Persist the preference where appropriate (user profile or local setting), and define the default after restart.

```mermaid
flowchart TD
    A["User logs in or opens selector"] --> B{"Language source"}
    B -- "User profile" --> C["Load stored language code"]
    B -- "Manual selector" --> D["Operator selects language"]
    B -- "PLC value" --> E["Read language index tag"]
    C --> F["Set active language"]
    D --> F
    E --> F
    F --> G["Refresh text bindings and formats"]
    G --> H["Update fonts, alarm text, reports"]
```

### Implementation Patterns

#### Pattern 1: Native Text Library with Language Switch

Most platforms provide a built-in text table in which each text entry holds one translation per project language, and a global setting selects the active language. Configuration generally involves:

1. Define the project languages.
2. Assign object text to **text list entries** or **text keys** instead of typing literal strings.
3. Translate the text library (often through an export and import cycle using spreadsheet-style files).
4. Configure the language-switch control and the default language.
5. Assign fonts per language.
6. Test each language at runtime.

#### Pattern 2: Enumerated State Text from a PLC Value

Status text is driven by an integer state, so the HMI shows a translated string for each value.

**Example: PLC State Enumeration (IEC 61131-3 Structured Text)**

```iecst
TYPE E_PumpState :
(
    Stopped  := 0,
    Starting := 1,
    Running  := 2,
    Stopping := 3,
    Faulted  := 4
);
END_TYPE

VAR
    PumpState : E_PumpState;   // HMI maps this integer to translated text
END_VAR
```

The HMI keeps a text list with one translated entry per state value:

| State Value | Key | English | German | Spanish |
| --- | --- | --- | --- | --- |
| 0 | `PS_STOPPED` | Stopped | Gestoppt | Parado |
| 1 | `PS_STARTING` | Starting | Startet | Arrancando |
| 2 | `PS_RUNNING` | Running | Läuft | En marcha |
| 3 | `PS_STOPPING` | Stopping | Stoppt | Deteniéndose |
| 4 | `PS_FAULTED` | Faulted | Gestört | Averiado |

**Key Points**

- Keep the PLC free of display strings. The PLC provides a **state code**, and the HMI maps it to language-specific text. This keeps the controller language-neutral and avoids storing multiple language strings in controller memory.
- Treat the enumeration values as an interface contract. Reordering or renumbering without a coordinated HMI update shows wrong text.

#### Pattern 3: Language Index Written to the Controller

When the machine itself must know the operator language (for example, for a display on a local panel, or for generating reports), the HMI can write the active language index to a controller tag.

```iecst
VAR
    LangIndex : INT;      // 0 = en-US, 1 = de-DE, 2 = es-ES (documented interface)
END_VAR

// Defensive handling of out-of-range values written by any client
IF (LangIndex < 0) OR (LangIndex > 2) THEN
    LangIndex := 0;       // fall back to default language
END_IF;
```

#### Pattern 4: Scripted Translation Lookup (Scripting-Capable Platforms)

Some platforms provide a translation function or let scripts look up a dictionary. The following illustrates the idea in Ignition-style Python, and function behavior varies by version.

```python
# Illustrative: look up a translated string from a dictionary keyed by language
TEXT = {
    "BTN_START":  {"en": "Start", "de": "Start",  "es": "Iniciar"},
    "STS_FAULT":  {"en": "Fault", "de": "Störung", "es": "Fallo"},
}

def tr(key, lang, fallback="en"):
    entry = TEXT.get(key)
    if entry is None:
        return "[" + key + "]"            # visible marker for a missing key
    return entry.get(lang, entry.get(fallback, "[" + key + "]"))

label = tr("STS_FAULT", "de")             # returns the German text
```

A visible marker for missing keys (such as `[KEY]`) is helpful during testing, while production behavior should fall back to the default language.

#### Pattern 5: Placeholders for Dynamic Messages

Messages that contain values use placeholders so each language controls word order.

| Language | Template |
| --- | --- |
| English | `Tank {0} level is {1} %` |
| German | `Behälter {0}: Füllstand {1} %` |
| Spanish | `Nivel del tanque {0}: {1} %` |

```python
def formatMessage(template, *args):
    # Replace {0}, {1}, ... with values; translators may reorder placeholders
    result = template
    for i, a in enumerate(args):
        result = result.replace("{" + str(i) + "}", str(a))
    return result

msg = formatMessage("Tank {0} level is {1} %", "T-101", 82.5)
```

Translators must be told what each placeholder represents, and templates must not break if a placeholder is moved.

### Alarm and Event Text

Alarm text is critical and is frequently stored in a separate subsystem from screen text.

| Concern | Guidance |
| --- | --- |
| Location of alarm text | Alarm server, tag configuration, or controller. Confirm where translations live |
| Per-language alarm messages | Provide every alarm message in each supported language, including advisory and response text |
| Historical alarm records | Decide whether stored alarm text is saved in the language at the time of the event, or re-translated on display from a key. Storing the **key or code** with the event allows re-display in any language |
| Consistency | Use a controlled terminology list (for example, `High`, `High-High`, `Low`) across languages |
| Audit and reporting | Reports may need to show alarm text in a specific language regardless of the viewer |

Using alarm keys or IDs rather than stored literal strings lets the same journal be reviewed by users who speak different languages. For presentation rules covering alarm banners, summaries, and priorities, see the topic *Alarm Displays on HMI*, which describes the alarm lifecycle and display components.

### Per-User Language and Access Control

When each user has a language preference, tie it to the user account.

| Design Choice | Guidance |
| --- | --- |
| Store language in the user profile | Applied automatically at login, supports shift changes |
| Default for anonymous (view-only) access | Use the site default language |
| Permission to change language | Usually allowed for all users, since it does not alter the process. Log changes if policy requires |
| Audit records | Store keys, codes, and UTC timestamps so records are meaningful in any language |

For user, role, and audit design, see the topic *User Management and Access Control*, which describes authentication, authorization, and audit trails that support per-user preferences.

### Translation Workflow

```mermaid
flowchart TD
    A["Finalize source text and keys"] --> B["Export text library"]
    B --> C["Send to translators with context and character limits"]
    C --> D["Translate and review by domain experts"]
    D --> E["Import translations"]
    E --> F["Run missing-key and placeholder checks"]
    F --> G["Linguistic and layout testing on target hardware"]
    G --> H{"Pass?"}
    H -- No --> C
    H -- Yes --> I["Release and version the text library"]
    I --> J["Change control for later text updates"]
```

| Step | Purpose |
| --- | --- |
| Source text freeze | Reduces rework, because every change triggers re-translation |
| Context provision | Provides screenshots, character limits, and meaning notes, since short strings like `Open` can mean a verb or an adjective |
| Domain review | Technical terms (for example, `permissive`, `interlock`, `shelve`) need correct industry terminology and not literal translation |
| Glossary and translation memory | Maintains consistent terms across projects |
| Automated checks | Detect missing translations, duplicate keys, placeholder mismatches, and over-length strings |
| In-situ review | Verify text in the real screen layout |
| Version control | Track which text library version is deployed |

**Key Points**

- Machine translation can help produce first drafts, but safety-relevant and operator-critical text should be reviewed by qualified human translators with process knowledge.
- Translators need **context**. A key with no context note leads to ambiguous or wrong translations.

### Graphics, Symbols, and Cultural Considerations

| Topic | Guidance |
| --- | --- |
| Text in images | Avoid text baked into bitmaps. Use text objects bound to the library |
| Standard symbols | Use internationally recognized pictograms where possible (for example, ISO 7010 safety signs), which reduce dependence on words |
| Color meaning | Color associations differ across cultures, and alarm color conventions should follow the site standard and be reinforced by shape or text |
| Icons with cultural bias | Hand gestures, animals, and mailbox or checkmark conventions may be interpreted differently |
| Reading direction | Process flow arrows and left-to-right layouts may need review for RTL audiences |
| Names and addresses | Support longer names and varied formats in user and contact fields |

Combining icons with text improves recognition across languages, and consistent display design supports the ISA-101-style principle of clear, consistent operator displays.

### Performance and Memory Considerations

| Concern | Mitigation |
| --- | --- |
| Panel memory limits | Fonts for several scripts, especially CJK, can be large, so verify the memory budget on target devices |
| Project load time | Large text libraries and many fonts increase load time, so test on target hardware |
| Language switch latency | Refreshing all bound text can take noticeable time on large screens, so measure on target hardware |
| Alarm server storage | Storing multiple language strings per alarm increases database size |
| Network use | Web clients that download all languages at once load more data, so consider loading languages on demand |

### Testing and Validation

| Test Case | Expected Result |
| --- | --- |
| Switch to each language at runtime | All text updates without restart, and no screen retains the previous language |
| Missing translation check | No empty fields or raw keys appear. Fallback occurrences are logged and corrected |
| Text length and clipping | Longest translations fit in every control, label, and column |
| Special characters and accents | All glyphs render correctly, with no boxes or question marks |
| Fonts and sizes | Legible at normal viewing distance on target hardware, including CJK |
| RTL layout (if supported) | Alignment, order, and mirrored layout are correct |
| Number entry with locale | Decimal and thousands separators are parsed and displayed correctly, and ranges are validated |
| Date and time display | Formats match locale, with unambiguous formats in logs and reports |
| Unit handling | Displayed units are correct, with consistent conversion if used |
| Alarm text | Every alarm appears in each language, with correct priority and meaning |
| Alarm history in another language | Stored events display correctly after a language change |
| Dynamic messages with placeholders | Values appear in the right positions in every language |
| Per-user language | Correct language is applied at login and persists as designed, and other sessions are unaffected where intended |
| Restart behavior | Default or last-used language is restored as designed |
| Reports and exports | Output uses the intended language and format |
| Keyboard and input methods | On-screen keyboards support required alphabets and input methods |
| Safety-relevant text review | Warnings are accurate, approved, and complete in all languages |
| Target hardware | Memory, load time, and rendering are acceptable on the real panel |

Test on the deployed architecture (clients, servers, alarm services, and panels), because language handling can differ between development tools and runtime clients.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Hard-coded text in screens or scripts | Text stays in the original language | Use text keys everywhere, and review scripts for literals |
| Concatenating fragments to build sentences | Grammatically wrong translations | Use whole-sentence templates with placeholders |
| English-only layout sizing | Clipped or overlapping text | Size for the longest translation and test early |
| Missing font coverage | Boxes or blanks instead of characters | Verify glyph coverage and font assignment per language |
| Translating without context | Wrong or ambiguous meaning | Provide screenshots, notes, and glossaries |
| Machine translation of safety text without review | Misleading warnings | Qualified human review and approval |
| Using flags as language selectors | Misleading, and excludes multilingual countries | Use language names in their own language |
| Reusing or renumbering keys | Wrong text appears after updates | Treat keys as stable identifiers, and use change control |
| Storing translated strings in alarm history | Records unreadable by other-language users | Store keys or codes alongside text |
| Locale-dependent number parsing without validation | Wrong values entered (for example, `1,5`) | Controlled input formats and authoritative range checks in the PLC |
| Text embedded in images | Untranslatable graphics | Use text objects bound to the library |
| Unit conversion applied inconsistently | Operators misread values or limits | Convert in one layer, and label units clearly |
| Ignoring RTL requirements until late | Major rework or platform limitation | Confirm RTL capability at project start |
| Language switch unavailable on some screens | Operators cannot recover from the wrong language | Place a persistent selector in the header |
| Language change affecting other operators unexpectedly | Confusion on shared servers | Define per-session versus global scope and test it |
| Untracked text library versions | Different stations show different wording | Version and deploy the library with the project |

### Documentation Checklist for Multi-Language Design

- Supported languages and locale codes, with default and fallback languages
- Text library structure, key naming convention, and ownership
- Glossary of approved technical terms per language
- Translation workflow, reviewers, and approval records
- Font and glyph coverage per language, and hardware memory budget
- Layout rules, text length limits, and expansion allowances
- Locale formatting rules (numbers, dates, times, units)
- Alarm and event text handling, including how keys are stored in history
- Language selection and persistence design (per user, per session, or global)
- Safety-relevant text list and review evidence
- Reports and exports language handling
- Test records for each language and each target device
- Change history and version of the text library

**Conclusion**

Multi-language support is an architectural property of the HMI. It rests on separating text from design through stable keys and a managed text library, building layouts that tolerate text expansion, using Unicode with fonts that cover every script, and treating locale formatting and units as distinct concerns from translation. Alarm text, enumerated states, placeholders for dynamic messages, and per-user language selection extend the design across the whole operator experience, while a controlled translation workflow with domain review protects accuracy, especially for safety-relevant messages. Verify the complete design on the actual target hardware and deployed architecture in every language, and manage the text library under version and change control.

**Related Topics**

- Internationalization (i18n) and localization (l10n) principles
- Unicode, UTF-8, and font coverage for industrial displays
- Right-to-left language support in HMI runtimes
- Locale-aware number, date, and time formatting
- Engineering unit management and conversion
- Alarm message design and rationalization
- Translation management, glossaries, and translation memory
- ISO 7010 safety signs and pictogram use
- Machinery safety documentation language requirements
- Per-user preferences and role-based access
- Pseudo-localization testing techniques
- Text expansion and responsive layout design