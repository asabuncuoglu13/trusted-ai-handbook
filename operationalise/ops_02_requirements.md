# Requirements Engineering for Trusted AI

Requirements engineering is a core part of building any good system -- whether that system is an application, an architecture, or an organizational process. In AI-enabled systems, it is also where abstract ambitions about *trust*, *safety*, and *responsibility* either become concrete engineering decisions or dissolve into slogans.

As we argued [previously](../organise/org_00_what_do_we_want_from_ai.md), moving from *making better things* (capability and proof of concept) to *making things better* (refinement and robustness) requires bolting on security, reliability, or fairness as early as functional requirements. Because AI models are probabilistic, data-dependent, and embedded in changing environments {cite}`giddings_accommodating_1984,amershi_software_2019`, capability and trustworthiness have to be specified together from the very beginning.

And as we highlighted in our [previous chapter](./ops_01_design.md), different disciplines—backend and AI engineers, UX/product designers, domain experts, legal, risk, and security—work with different representations and vocabularies. Requirements are the shared contract that lets all of those stakeholders contribute to, challenge, and verify the same system before it is built.

## From Goal Analysis to Trust Goals

In traditional information systems, requirements engineering starts with **goal analysis**: *why do we need a change in the system?*

Consider a ticket reservation system. A top-level business goal might be to *increase turnover and profits*. A subgoal that serves it is to *increase the number of trips reserved per day*, which in turn breaks down into increasing sales presence, optimizing the client transformation rate, reducing file processing times, and facilitating order-taking. Introducing a new medium—such as web reservations, or today an AI chat or agentic interface—is a means to serve those goals, not a goal in itself.

```{mermaid}
flowchart TD
    Profit[Increase turnover and profits]
    Trips[Increase the number of trips reserved per day]
    Presence[Increase sales presence]
    Conversion[Optimize client conversion rate]
    Processing[Reduce file processing times]
    Ordering[Facilitate order-taking]

    Profit --> Trips
    Trips --> Presence
    Trips --> Conversion
    Trips --> Processing
    Trips --> Ordering

    Presence -.-> Web[Web reservations]
    Conversion -.-> Web
    Processing -.-> Web
    Ordering -.-> Web

    Presence -.-> AI[AI chat or agentic interface]
    Conversion -.-> AI
    Processing -.-> AI
    Ordering -.-> AI
```

To build a *trusted* AI system, business goals cannot be analyzed in isolation from **trust goals**. Adding an AI channel to the reservation system immediately introduces new questions:

- What if the assistant quotes an outdated fare or books the wrong date?
- Who is responsible when an automated flow cancels or modifies a booking?
- Does the interface serve customers with different accessibility needs or language backgrounds equitably?
- Can a user tell when they are interacting with an AI, contest an outcome, or fall back to a human agent?

Goal analysis for an AI use case {cite}`leone_de_castris_business_2025` must surface **technical characteristics** (quality, robustness, interpretability, safety, privacy, security), **sociotechnical aspects** (fairness, accountability, usability and inclusivity, compliance), and **social interactions** (individual and public impact). Crucially, it must also remember that *X does not guarantee Y*: optimizing a conversion goal or improving average accuracy does not guarantee safety or fairness.

## Uncertainty, Obstacles, and Boundaries

Goal models in classical software engineering already had to confront uncertainty whenever software interacted with the real world:

> Uncertainty is increasingly recognised as a key issue in the engineering of complex software systems such as mobile systems, human-intensive systems, applications embedded in complex environments, smart cyber-physical systems, or self-adaptive systems. The software components in such systems highly depend on their seamless interaction with a wide variety of environment components, including devices and people, whose behavior is uncertain.
> — Antoine Cailliau and Axel van Lamsweerde, *Handling Knowledge Uncertainty in Risk-Based Requirements Engineering* [3](#cailliau-uncertainty)

For AI and agentic systems, this uncertainty is compounded. Learned patterns can become outdated as the environment shifts, model outputs are probabilistic rather than deterministic, and emergent failures can occur when an agent interacts with external tools, data, and users.

That is why **goal analysis and obstacle analysis** should be paired during requirements elicitation. For each goal—whether functional or trust-related—teams should ask: *what could prevent this goal from being satisfied, under what conditions, and how severe would the consequence be?* That turns vague concerns about "hallucinations" or "misuse" into explicit, testable assumptions, failure scenarios, and fallback requirements.

This framing also reflects a broader governance question:

> ... if we are to realise those benefits *(of AI: scientific discovery, productivity and economic prosperity)* safely, we must answer one critical question: should society retain the ability to intervene, to establish the boundaries within which these systems operate and to revise those boundaries as the technology evolves?
> — Andrew Bailey, Bank of England [4](#bailey-boe)

Translated into engineering terms, requirements should not only specify *what the system should do* under normal conditions; they should also specify **where the system's operating boundaries lie, how humans can intervene, and how those boundaries can be revised** as models, data, and contexts evolve. This directly feeds the oversight choices described in [Human oversight](./ops_14_human_oversight.md).

---

## Pairing Requirements with Early Assurance Claims

A recurring theme in [Learning from software engineering](../organise/org_01_learning_from_se.md) is that testing cannot find what the tester never imagined, and shipping first to "learn from production failures" is unacceptable in consequential domains. Equally, as [Assurance mechanisms](../observe/obs_06_assurance.md) explains, assurance is not a final sign-off document assembled after deployment—it begins during requirements planning.

In practice, **goal analysis and assurance claims should develop together**:

- **Goal claim:** A clear, unambiguous statement of the desired property or trust objective (for example, *the reservation assistant shall not commit a paid booking without explicit user confirmation*).
- **Context:** The operational conditions under which the claim holds (who uses it, which jurisdictions apply, what data it accesses, and whether outputs are human-reviewed or executed autonomously).
- **Property arguments and obstacles:** The lower-level system properties—and the counter-scenarios or failure modes—that determine whether the claim holds.
- **Evidence plan:** The evaluations, tests, logs, red-team exercises, or transparency artefacts that will later substantiate the claim (linking directly to [Evaluations](./ops_15_evals.md) and [Traceability](./ops_18_traceability.md)).

Defining what *acceptable evidence* looks like at requirements time also helps satisfy the rigor facets introduced in [Defining trust and trusted AI system](../organise/org_04_definition.md) {cite}`olteanu_rigor_2025`—especially *normative rigor* (making governing values and standards explicit) and *epistemic rigor* (making background knowledge and assumptions explicit).

## Principles, Standards, Controls, and Requirements

High-level AI principles are useful for setting direction, but principles are not requirements. Asking an engineering team to "build fair, safe, and transparent AI" without translating those words into standards, controls, and verifiable criteria invites what Hollanek describes in [Evaluations](./ops_15_evals.md) as *toolkitification*—reducing complex sociotechnical choices to disconnected checklists.

A more workable translation chain moves from abstract intent to concrete engineering artifacts:

```{mermaid}
flowchart LR
    G["Goals & Principles<br/>(Why & Values)"] --> S["Standards & Policies<br/>(Rules & Benchmarks)"]
    S --> R["Requirements<br/>(Testable Specs)"]
    R --> C["Controls & Architecture<br/>(Gateways, Checkpoints, Logic)"]
    C --> E["Verification & Evidence<br/>(Evals, Audits, Telemetry)"]
```

### Principles as a Starting Point

Fisher [2](#fisher-ai) proposes a framework of 18 principles for socially responsible AI, grouped into three clusters that can serve as a structured prompt during early goal elicitation:

| Cluster | Principles |
| --- | --- |
| **AI and Humans** | 1. Human value alignment<br>2. At least as good judgment as humans in critical situations, and the ability to improve when limitations or biases are detected<br>3. Collaboration with people<br>4. Provide cognitive help<br>5. The AI can step back<br>6. Helpful, Honest, Harmless (HHH) |
| **AI Characteristics** | 7. Trustworthy, quantifiable, and improving expertise<br>8. Dependable agents<br>9. Thoroughness and consistency<br>10. Confidence and uncertainty estimates plus explainability<br>11. Improving levels of moral and legal responsibility<br>12. Transparency |
| **AI in Practice** | 13. Ability to do risky and unpleasant tasks<br>14. Focus on widely useful applications<br>15. Focus on public sector benefits<br>16. Local impact of AI actions<br>17. Rigorous engineering methodology<br>18. Training data provenance |

Principles like *"the AI can step back"*, *"confidence and uncertainty estimates"*, or *"training data provenance"* are not implementable on their own—but each one points directly to concrete requirements around escalation paths, uncertainty thresholds, abstention behavior, and data lineage.

### Essential Requirements and Safety Controls

> Everything should be made as simple as possible, but no simpler. — often attributed to Einstein

At the foundation of the requirements hierarchy sit **essential requirements**: the fundamental safety controls that prevent unacceptable, hazardous behavior. Identifying them is rarely straightforward, even in mature engineering fields. We have used electricity for more than a century and built modern infrastructure around its availability, yet the safety and stability of energy systems remain an active engineering challenge [5](#ieee-grid-safety). As Cohn, Molzahn, and Dhople observe:

> *The traditional story of electrification follows steady expansion from small central station power systems to continental-scale interconnected grids. Yet, transitions triggered by blackouts, evolving energy resource mixes and patterns of use, regulatory restructuring, and technological innovation punctuated this history. System operators faced a consistent challenge—keeping the lights on—as transitions threatened to undermine grid stability and efficiency. Today we are in the midst of another, perhaps more profound, and certainly more rapid transition.*
> — Cohn, Molzahn, & Dhople, *Calculating the Grid* [6](#cohn-grid)

The lesson for AI is direct: essential safety requirements are not defined once and forgotten. Just as power-grid safety evolves through technological shifts, regulatory restructuring, and lessons from blackouts, AI safety requirements must prioritize preventing the highest-impact harms first—remembering Leveson's distinction from [Defining trust and trusted AI system](../organise/org_04_definition.md) that *avoiding failure is not the same as preventing harm*—and evolve as capabilities and deployment patterns change.

## Trust Characteristics as System Requirements

In requirements engineering, trust characteristics are often grouped under **non-functional requirements (NFRs)**—quality attributes that govern *how well* a system performs rather than *what* it does. In AI systems, however, the boundary blurs: if unsafe, biased, or unexplainable behavior breaks the intended use or violates regulatory obligations, managing it is also a core functional and business requirement {cite}`nist_ai_rmf_2023`.

The table below maps the handbook's enabling characteristics to the kinds of requirements teams typically need to elicit:

| Enabling Characteristic | Example Requirement Focus |
| --- | --- |
| [Quality](./enabling-characteristics/ops_03_quality.md) | Task accuracy thresholds, domain-appropriate benchmarks, regression tolerances, output consistency. |
| [Reliability](./enabling-characteristics/ops_04_reliability.md) | Reproducibility expectations, bounded failure rates, handling of missing or malformed inputs. |
| [Resiliency](./enabling-characteristics/ops_04_resiliency.md) | Graceful degradation, fallback to manual/deterministic paths, recovery from tool or model outages. |
| [Security](./enabling-characteristics/ops_05_security.md) | Prompt-injection resistance, least-privilege tool access, identity and authorization boundaries. |
| [Privacy](./enabling-characteristics/ops_06_privacy.md) | Data minimization, redaction of personal data in prompts/logs, consent and retention limits. |
| [Fairness](./enabling-characteristics/ops_07_fairness.md) | Disaggregated performance across relevant groups, context-aware fairness criteria, contestability. |
| [Safety](./enabling-characteristics/ops_08_safety.md) | Hard boundaries against hazardous actions, blast-radius limits, abstention and escalation rules. |
| [Accessibility](./enabling-characteristics/ops_09_accessibility.md) | Inclusive interaction modes, assistive-technology compatibility, clear and plain language outputs. |
| [Explainability](./enabling-characteristics/ops_10_explainability.md) | Decision rationale appropriate to the audience, uncertainty cues, actionable error explanations. |
| [Transparency](./enabling-characteristics/ops_11_transparency.md) | Disclosure of AI involvement, model/data cards, provenance and audit trail records. |
| [Sustainability](./enabling-characteristics/ops_12_sustainability.md) | Compute, latency, and energy budgets; selecting the simplest model that meets the goal. |

The following chapters will deep dive into these characteristics.

## From Standards to Architecture: Gateways, Checkpoints, and Logic

Principles guide organizational standards, and **standards directly inform requirements**. For example, agentic policy requirements must be driven by concrete security standards such as the [AWS Well-Architected Generative AI Lens — Security](https://docs.aws.amazon.com/wellarchitected/latest/generative-ai-lens/security.html).

When you translate a standard into an implementable AI system, it almost always materializes as one of three architectural mechanisms:

1. **A gateway** — a boundary that intercepts inputs, tool calls, or outputs to enforce identity, scope, rate limits, redaction, or policy checks before execution (see [Guardrails](./ops_13_guardrails.md) and [Runtime controls](./ops_16_runtime_controls.md)).
2. **A checkpoint** — an explicit pause where an automated evaluation, policy decision point, or human reviewer approves, modifies, or rejects an action before the workflow proceeds (see [Human oversight](./ops_14_human_oversight.md) and [Evaluations](./ops_15_evals.md)).
3. **Logic** — deterministic rules, constraints, validation schemas, or fallback paths embedded directly in application code and orchestration (see [Governance as code](./ops_17_governance_as_code.md)).

To see what this looks like end-to-end for an agentic workflow, compare your requirements against the [Bounded Agents diagram](../diagrams/bounded_agent_flow.mmd) and [Runtime controls](./ops_16_runtime_controls.md). In that architecture, every security and governance requirement maps to an enforceable step in the hot path:

- **Authorization & delegation requirements** → Policy Enforcement Point (PEP) minting a base authorization envelope and attenuating scope and budget across delegated sub-agents.
- **Policy & safety requirements** → Policy Decision Point (PDP) evaluating principal chain validity, resource/action scope, composition closure, budget conformance, context binding, approval binding, and intent binding.
- **Auditability & accountability requirements** → Immutable, tamper-evident evidence store with fail-closed behavior when logging is unavailable.
- **Operational oversight requirements** → Explicit escalation and approval gates matched to blast radius, control determinism, and operational velocity.

Relying solely on instructions inside a model's prompt or context window is not a reliable substitute for these architectural controls—as [Runtime controls](./ops_16_runtime_controls.md) emphasizes, policies must be enforced at the boundary, not just requested of the model.

## A Practical Checklist for AI Requirements

Before committing to implementation of an AI feature or agentic workflow, walk through these six questions with engineering, product, design, risk, and domain stakeholders:

1. **Goals:** What business, user, or societal goal justifies using AI here—and what trust goals must hold alongside it?
2. **Context & stakeholders:** Who interacts with or is affected by the system, what tacit domain knowledge matters, and which assumptions define the valid operating context?
3. **Obstacles & uncertainty:** How could environmental shift, ambiguous inputs, probabilistic outputs, or misuse prevent the goals from being met?
4. **Essential boundaries:** Which harms are unacceptable regardless of average performance, and what hard controls (including human intervention or manual fallback) prevent them?
5. **Enabling characteristics & standards:** Which quality, safety, security, privacy, fairness, accessibility, explainability, transparency, and sustainability standards apply—and what gateway, checkpoint, or logic implements each one?
6. **Evidence & assurance:** What measurable, reproducible evidence (evaluations, red-team scenarios, telemetry, provenance records) will demonstrate that each requirement is satisfied pre-deployment and continuously in production?

## Further Reading

### Referenced in This Chapter

1. *Operationalizing Trust & Risk Classification* (working notes from reading card):
   - [arXiv:2512.13907](https://arxiv.org/pdf/2512.13907)
   - *A Methodology for Auditable Trustworthiness Levels in AI Lifecycle Governance* — [arXiv:2607.16130](https://arxiv.org/pdf/2607.16130)
   - *TrustX — Risk Classification* — [arXiv:2607.09586](https://arxiv.org/pdf/2607.09586)

(fisher-ai)=
2. Fisher, R. B. (2025). “What do we want from AI?” *AI Magazine*, 46: e70042. <https://doi.org/10.1002/aaai.70042>

(cailliau-uncertainty)=
3. Cailliau, A., & van Lamsweerde, A. (2017). *Handling Knowledge Uncertainty in Risk-Based Requirements Engineering*. IEEE 25th International Requirements Engineering Conference (RE). <https://doi.org/10.1109/RE.2017.16>

(bailey-boe)=
4. Bailey, A. (2026). *Frontier AI and the Question of Governance*. Bank of England — Bank Insights. <https://www.bankofengland.co.uk/bank-insights/2026/frontier-ai-and-the-question-of-governance>

(ieee-grid-safety)=
5. IEEE Computer (2026). *Safety of Energy Systems*. <https://www.computer.org/csdl/magazine/co/2026/10/11707786/2k2Vopz4328>

(cohn-grid)=
6. Cohn, J., Molzahn, D., & Dhople, S. *Calculating the Grid: A Late 20th Century Story of Innovation, Transition, and Reciprocity in Electrification and Computing*. <https://molzahn.github.io/pubs/cohn_molzahn_dhople-grid_computation.pdf>


### Foundational Requirements Engineering & Safety

- **van Lamsweerde, A. (2009).** *Requirements Engineering: From System Goals to UML Models to Software Specifications.* Wiley. — The classic text behind goal-oriented requirements engineering (KAOS) and obstacle analysis.
- **Leveson, N. G. (2011).** *Engineering a Safer World: Systems Thinking Applied to Safety.* MIT Press. — Introduces STAMP/STPA and the critical distinction between reliability (preventing component failure) and safety (enforcing hazard constraints).
- **ISO/IEC/IEEE 29148.** *Systems and software engineering — Life cycle processes — Requirements engineering.* — Standard vocabulary and process reference for functional and non-functional requirements.
- **Sommerville, I. (2015).** *Software Engineering* (10th ed., Part 1: Requirements Engineering). Pearson. — Accessible overview of eliciting, specifying, validating, and managing evolving requirements.

### Requirements Engineering for AI & ML Systems

- **Vogelsang, A., & Borg, M. (2019).** *Requirements Engineering for Machine Learning: Perspectives from Data Scientists.* IEEE 27th International Requirements Engineering Conference Workshops (REW). <https://doi.org/10.1109/REW.2019.00050> — Empirical look at why ML shifts requirements toward data quality, explainability, and evolving metrics.
- **Belani, H., Vuković, M., & Car, Ž. (2019).** *Requirements Engineering Challenges in Building AI-Based Complex Systems.* IEEE REW. <https://doi.org/10.1109/REW.2019.00051> — Maps core RE challenges across data, model, and system layers.
- **Ahmad, K., Abdelrazek, M., Arora, C., Bano, M., & Grundy, J. (2023).** *Requirements engineering for artificial intelligence systems: A systematic mapping study.* Information and Software Technology, 158, 107176. <https://doi.org/10.1016/j.infsof.2023.107176> — Broad survey of methods, notations, and gaps in RE for AI.
- **Amershi, S., et al. (2019).** *Software Engineering for Machine Learning: A Case Study.* {cite}`amershi_software_2019` — Documents how ML workflows reshape requirements, testing, and lifecycle iteration at scale.

- [Hidden Technical Debt in Machine Learning Systems](https://papers.nips.cc/paper/2015/hash/86df7dcfd896fcaf2674f757a2463eba-Abstract.html) Google's foundational paper on ML's dependency problem