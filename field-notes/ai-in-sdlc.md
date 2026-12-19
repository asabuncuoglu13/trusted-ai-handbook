# AI in SDLC

97% of developers are concerned about cloud access for AI agents, yet 79% grant them access anyway [^openreport]. That gap between concern and practice makes trust in the software development lifecycle (SDLC) both urgent and intensely practical.

Most readers of this handbook have probably configured an agentic coding environment. During setup, the IDE asks you to choose an autonomy level: *fully autonomous*, *human review at critical steps*, or *human review at every step*. These presets are likely a transitional measure; finer-grained policies and configurations will emerge over time. For now, though, the choice can feel like picking a light or dark theme. It is not. That setting shapes your entire development process, and it is fundamentally a decision about trust.

![Permission options of Antigravity](../img/fn_ai_in_sdlc/google-antigravity-permissions.png)

Do you trust the IDE vendor? Your own security setup—the containerization, the network ACLs? Will the agent stay within scope when it runs autonomously?

Building trust therefore means making and enforcing explicit decisions at every stage of the lifecycle. This field note examines that problem through two complementary questions:

1. **How do we build trust in an agentic SDLC?** We need confidence that agents operating *as actors* inside the development lifecycle stay within their authority, handle failures safely, and leave decisions auditable.
2. **How do we use the SDLC effectively to build trusted AI systems?** We need evidence that AI *as a component* of our products behaves fairly, predictably, and within agreed bounds as it moves through requirements, design, build, test, deployment, and maintenance.

```{card}
**Key Terms**

- **Software development lifecycle (SDLC):** The structured process used to plan, design, build, test, deploy, operate, and maintain software.
- **Agentic coding environment:** A development tool in which an AI agent can autonomously perform tasks such as reading or modifying code, running commands, and invoking tools.
- **Human-on-the-loop:** A governance model in which people set authority boundaries and monitor systems, intervening when necessary rather than approving every individual action.
- **AI-BOM:** An inventory of the model artefacts, data sources, base models, fine-tuning steps, and third-party components used in an AI system.
- **Drift:** A change over time in model behavior or performance caused by shifts in data, users, prompts, or the operating environment.
```



## Why AI Breaks the Traditional SDLC Contract

An effective SDLC has long been a central ambition of software engineering. Every methodology—Waterfall, Agile, DevOps, DevSecOps—involves trade-offs shaped by technological, human, and organizational dependencies. Yet regardless of methodology, an SDLC serves two core objectives:

1. Producing **robust and reliable systems**.
2. Increasing **productivity and cost efficiency**.

A foundational expectation behind those objectives is repeatability: given the same inputs, the lifecycle should produce comparable components, tests, and artifacts. AI breaks that contract. A model's output can shift because of a rephrased prompt, a subtly changed data distribution, or three weeks of quiet drift nobody noticed. And as [Learning from software engineering](../organise/org_01_learning_from_se.md) reminds us, the classical laws of software—complexity, modularity, validation, and accountability—do not disappear when generation speeds up [1](#laws-of-software).

```{tip}
Think of AI components like third-party services that can change their behavior without a version bump. You would not skip integration tests or boundary checks for an external API. Apply the same scrutiny here.
```

### From Technical Debt to Epistemic Debt

Technical debt is a familiar concept for engineers. As AI accelerates code generation and automates more of the lifecycle, however, teams face a new failure mode: struggling to understand the abstractions, terminology, and architecture of the systems they ship. When developers accept plausible generated code without building a mental model of how it works, root-cause analysis during debugging becomes significantly harder. This creates **epistemic debt** [2](#epistemic-debt).

Both technical debt and epistemic debt compound into *cognitive debt*—raising the long-term cost of understanding, reviewing, and safely evolving a system [3](#tech-debt-ai-era). Faster output does not reduce engineering accountability [4](#faster-output).



## Distinguishing Exploration from Production Readiness

Before walking through the lifecycle stages, one piece of context matters for how teams judge AI-enabled development: **prototypes are not production systems**.

In 2023, Google researchers analyzed user workflows in Figma to quantify the design process [5](#google-prototyping). They observed that ideation forms a persistent, self-sustaining loop: the probability of remaining within the ideation phase was **0.93**, with designers frequently looping back after exploring downstream steps. What practitioners had long felt intuitively was suddenly measurable.

This dynamic puts widely cited headlines—such as the claim that most AI prototypes fail—into sharper perspective. Generative AI has dramatically compressed the time from concept to functional prototype, making it tempting to push ideas straight toward production before establishing real problem–solution fit. When prototypes stall or get discarded, it often means a project left the ideation loop prematurely, or belonged in exploration to begin with.

Importantly, a 0.93 transition probability reflects healthy iteration in design; it does not mean that 93% of projects fail or that only 7% are viable. Recognizing ideation as an iterative cycle helps teams distinguish productive exploration from delivery failure—and keep stricter SDLC gates for systems that actually cross into production.

![Transition probabilities between ideation and downstream design stages from Google Research (2023)](../img/fn_ai_in_sdlc/google-23-prototyping.png)



## Trust Across Every Stage of the Lifecycle

DevOps practices structured the modern SDLC and shaped MLOps and AIOps. Those foundations still apply—what changes is that **probabilistic components** and **autonomous coding agents** introduce new risk vectors at every phase. Using AI to build AI-enabled systems (for example, developing agentic workflows with agentic coding tools) amplifies those risks, so each stage needs explicit gates and evidence.

```{mermaid}
flowchart LR
    R["Requirements<br/>(Safety Envelope & Goals)"] --> D["Design<br/>(Isolate Drift & Controls)"]
    D --> B["Build<br/>(Governed Generation & BOM)"]
    B --> T["Test<br/>(Layered Evaluation)"]
    T --> Dep["Deploy<br/>(Shadow & Canary)"]
    Dep --> M["Maintain<br/>(Drift & Retraining)"]
    M -.->|"Continuous feedback"| R
```

### 1. Requirements: Define the Safety Envelope First

In traditional projects, functional requirements define what the system *does*. When AI accelerates implementation, requirements must also make explicit what the system *must never do*.

Frontier models are increasingly capable at interpreting developer prompts, yet they can still behave like overly ambitious interns given unlimited time: rather than implementing only what is requested, they often add plausible extras that expand the system's scope. Those additions do not always serve the functional requirement, and they introduce new dependencies, attack surfaces, and maintenance costs. Defining clear boundaries, constraints, and acceptance criteria before implementation begins is therefore essential.

At the same time, requirements definition is one of the earliest SDLC stages to adopt AI. Because requirements can be drafted from existing documents and involve creative synthesis, many ticket and planning workflows now use AI assistants—and with deeper integration between documentation tools and coding agents, it is increasingly common to see drafts move into implementation with minimal human editing. That convenience makes the discipline described in [Requirements](../operationalise/ops_02_requirements.md) even more important: pair business goals with trust goals, run obstacle and uncertainty analysis, and decide what evidence will substantiate each requirement *before* generation starts.

### 2. Design: Build for Drift, Not Just for Correctness

Google's foundational research on ML systems highlighted an uncomfortable truth: in AI, your dependencies live in data and configuration, not just code {cite}`sculley_hidden_2015`. A model trained on last year's data is already a different system—nothing in your codebase changed, but the world moved.

Design should assume that AI components *will* behave differently over time, and treat uncertainty as a first-class architectural constraint (see [Design](../operationalise/ops_01_design.md)):

- **Isolate AI from deterministic logic.** Your rules engine and your LLM should not be tightly entangled. When a model drifts, you want to swap, constrain, or disable it without rewriting core business logic.
- **Add policy engines and output filters.** Enforce behavioral constraints at architectural boundaries rather than relying solely on instructions inside a prompt or model context (see [Guardrails](../operationalise/ops_13_guardrails.md) and [Runtime controls](../operationalise/ops_16_runtime_controls.md)).
- **Design explicit fallback paths.** Decide in advance what happens when model confidence drops below a threshold or an output fails a constraint check—not during an incident retrospective.

```{tip}
Think of architectural guardrails—where behavioral policies sit outside the model in gateways, checkpoints, and deterministic checks—as structural safety, not friction. The goal is for the system's safety envelope to hold even when the model inside it drifts.
```

### 3. Build: Governed Generation and Supply Chain Integrity

The build stage is where both questions of this article collide: AI is simultaneously producing code, tests, and configuration *and* packaging models, prompts, and data dependencies into a deployable artifact.

Three practices keep the build stage trustworthy:

- **Separate generation from verification.** Do not let the same agent or prompt that authored a change serve as its sole reviewer. Pair agentic coding with independent human review, automated static/security analysis, and policy hooks (see [Governance as code](../operationalise/ops_17_governance_as_code.md)).
- **Version everything that shapes behavior.** Code is no longer the only source of truth. Prompts, system instructions, tool schemas, guardrails, evaluation datasets, and model parameters should all live under version control with traceable change approvals.
- **Track dependencies with SBOM and AI-BOM.** Software teams rely on a **Software Bill of Materials (SBOM)** to track external packages and vulnerabilities. AI systems need an **AI Bill of Materials (AI-BOM)** alongside it—recording training data sources, base models, fine-tuning steps, and third-party components embedded in the pipeline (see [Traceability](../operationalise/ops_18_traceability.md)). When something goes wrong in production, SBOM and AI-BOM tell you whether the root cause sits in code, data, or an upstream model.

### 4. Testing: From Pass/Fail to Statistical Confidence

Binary unit tests are necessary, but no longer sufficient. An AI system can pass every deterministic unit test and still produce consistently biased outputs for a specific demographic, or perform well on a curated test set and degrade as soon as real-world distributions shift slightly.

Building genuine confidence requires **layered evaluation** (see [Evaluations](../operationalise/ops_15_evals.md)):

- **Behavioral testing.** Does the system behave as expected across realistic inputs, not just the happy path?
- **Adversarial testing.** What happens with inputs designed to confuse or manipulate the model—prompt injection, distributional edge cases, and malformed payloads?
- **Fairness testing.** Does performance hold consistently across relevant subgroups? Aggregate accuracy can mask significant disparities.
- **Drift sensitivity.** How quickly does accuracy degrade when input distributions shift? Measure this before you need the answer.
- **Emergent behavior testing (for agents).** In multi-agent systems, individual components can each look reasonable while their interaction produces something no one intended. Test the loop, not just the nodes.

Treat testing as *continuous telemetry*, not a one-time phase gate. The NIST AI Risk Management Framework puts it plainly: evaluation is an ongoing measurement of the system's risk posture, not a milestone you pass once {cite}`nist_ai_rmf_2023`.

### 5. Deployment: Ship Like It's an Experiment

Deploying an AI system is not a launch—it is an observation with consequences. Two rollout patterns should be standard practice:

- **Shadow deployment.** Run the new model or agent in parallel with the existing system and log its outputs without acting on them. This yields real-world behavioral evidence before users bear any risk.
- **Canary rollout.** Route a small percentage of live traffic to the new version, with automatic rollback triggers if key metrics—accuracy, latency, error rate, or policy violations—cross agreed thresholds.

Both patterns depend on observability. If you cannot see what inputs the system receives, what outputs it produces, and how confidence is distributed in production, you cannot govern it. Monitoring is the enforcement mechanism for every promise made in requirements.

### 6. Maintenance: Treat Drift Like a Production Bug

AI systems do not just become stale—they actively drift. User behavior shifts, upstream data sources evolve, and prompts age poorly as underlying models update. A system that was accurate and fair at launch can degrade along both dimensions without triggering an obvious crash alert.

**A stale model is not inert.** It keeps producing outputs that no longer reflect what you designed. Treat it with the same urgency as a production bug:

- Trigger retraining or re-calibration from **monitored drift thresholds**, not arbitrary quarterly calendars.
- Re-validate **fairness, safety, and compliance criteria** after each update—not just aggregate accuracy.
- Keep **prompts and system messages under version control**, treating them as production configuration.
- Maintain a clear **audit trail** recording what changed, when, why, and who approved it.



## Agentic Systems: New Productivity, New Controls

Everything above applies when AI is a *component* inside a system. Agents raise the stakes because AI becomes an *actor* inside the development process itself—generating code, writing tests, invoking CI/CD pipelines, or analyzing production logs.

The productivity gains are real, and so are the new failure modes: autonomous decision cascades that propagate faster than humans can intervene, prompt injection crossing agent or tool boundaries, and multi-agent interactions producing emergent behaviors no one designed.

```{tip}
Treat agents as controlled entities, not trusted colleagues. Define their authority boundaries clearly and enforce them technically—not just through prose policies.
```

In practice, governing agentic SDLC workflows requires four controls (see the [Bounded Agents diagram](../diagrams/bounded_agent_flow.mmd) and [Runtime controls](../operationalise/ops_16_runtime_controls.md)):

- **Authority boundaries.** Specify exactly what an agent may do without human approval. *"Can modify feature branches"* is a boundary; *"can act on production"* is not.
- **Execution constraints.** Restrict which systems an agent can touch and with what permissions—scoped credentials, least-privilege tokens, read-only defaults, and explicit allow-lists.
- **Independent validation.** In multi-agent setups, use a separate validator agent or deterministic check under different governance to audit the primary agent's outputs. Do not let the same logic that generated an artifact also approve it.
- **Kill switches and rollback.** Automated rollback triggers and instant revocation paths are the minimum viable safety net for autonomous workflows.

As [Human oversight](../operationalise/ops_14_human_oversight.md) outlines, the operating model that scales for many enterprise workflows is **human-on-the-loop** rather than approving every single action: people set boundaries, supervise live telemetry, and retain immediate intervention rights. It is closer to managing a contractor than reviewing every keystroke of a pull request.



## Putting It Together: Expanding OWASP SAMM

Trusted AI is not a checklist completed before shipping—it is a discipline embedded across the entire lifecycle. A practical way to structure that discipline is to extend **OWASP SAMM** (Software Assurance Maturity Model), which maps governance, design, implementation, verification, and operations to measurable maturity levels:

- **Governance:** Add AI risk classification and **AI-BOM** tracking.
- **Design:** Add probabilistic threat modeling, obstacle analysis, and explicit fallback design.
- **Verification:** Add statistical, adversarial, fairness, and emergent-behavior evaluation.
- **Operations:** Add drift monitoring, canary/shadow rollouts, and threshold-driven retraining loops.

Across all four functions, the underlying shift is consistent: from *feature completeness* to *risk posture*, from *static validation* to *continuous evaluation*, and from *human-only workflows* to *supervised agentic collaboration*.

The mark of a well-engineered AI system is not that it never fails. It is that when it fails, you knew the failure was possible, designed for it, and caught it.



## Further Reading & References

- **NIST NCCoE — DevSecOps Project:** <https://pages.nist.gov/nccoe-devsecops/index.html>
- **NIST AI Risk Management Framework (AI RMF 1.0):** {cite}`nist_ai_rmf_2023`
- **Sculley et al. (2015) — *Hidden Technical Debt in Machine Learning Systems*:** {cite}`sculley_hidden_2015`
- **Amershi et al. (2019) — *Software Engineering for Machine Learning: A Case Study*:** {cite}`amershi_software_2019`
- **OWASP SAMM (Software Assurance Maturity Model):** <https://owaspsamm.org/>

(laws-of-software)=
1. *Laws of Software* — <https://www.laws-of-software.com/>

(epistemic-debt)=
2. *Epistemic Debt in AI-Assisted Software Development* — <https://arxiv.org/pdf/2602.20206>

(tech-debt-ai-era)=
3. *Technical Debt in the AI Era* — <https://pure.rug.nl/ws/portalfiles/portal/1570857496/Technical_Debt_in_the_AI_Era.pdf>

(faster-output)=
4. *Faster Output, Same Accountability: Accessible Development in the Age of AI* — DevOps Digest. <https://www.devopsdigest.com/faster-output-same-accountability-accessible-development-age-ai>

(google-prototyping)=
5. Google Research (2023). *Prototyping & Ideation Workflows Study* — <https://storage.googleapis.com/gweb-research2023-media/pubtools/1045046.pdf>

- **Keles, A.** *Vocabulary for Testing* (<https://alperenkeles.com/posts/vocab-for-testing/>) and *Abstractification* (<https://alperenkeles.com/documents/abstractification.pdf>) — useful framing for thinking carefully about testing concepts and abstraction boundaries.

### Connected Chapters in This Handbook

- [Requirements](../operationalise/ops_02_requirements.md) — Goal analysis, obstacle analysis, and translating standards into requirements.
- [Design](../operationalise/ops_01_design.md) — Designing across engineering, product, and UX perspectives.
- [Guardrails](../operationalise/ops_13_guardrails.md) & [Runtime controls](../operationalise/ops_16_runtime_controls.md) — Boundary enforcement for agents (see [bounded_agent_flow.mmd](../diagrams/bounded_agent_flow.mmd)).
- [Human oversight](../operationalise/ops_14_human_oversight.md) — Matching oversight models to blast radius, determinism, and velocity.
- [Evaluations](../operationalise/ops_15_evals.md) & [Assurance mechanisms](../observe/obs_06_assurance.md) — Layered evaluation and structured evidence.
- [Governance as code](../operationalise/ops_17_governance_as_code.md) & [Traceability](../operationalise/ops_18_traceability.md) — Automated policy checks and SBOM/AI-BOM lineage.

[^openreport]: <https://www.devopsdigest.com/97-developers-concerned-about-cloud-access-ai-agents-79-grant-access-anyway>