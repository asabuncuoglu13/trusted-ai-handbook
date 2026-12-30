# Reliability

At its core, reliability and trust are intrinsically linked. In classical reliability engineering, reliability is defined as *the probability that a system, product, or component will perform its intended function without failure for a specified period of time under specified operating conditions* (Kececioglu; see also the US Army 1960 materiel reliability definitions, which require pairing that probability with (1) a precise definition of success, (2) a time base or operating cycles, and (3) stated environmental or use conditions).

Quality engineering establishes *what* satisfactory performance means—through specifications, inspection, testing, feedback, and corrective action—while reliability engineering asks whether the system continues to deliver it over time, across operating conditions, and when subcomponents fail. Achieving trust requires enabling collaboration across disciplines: management science, systems thinking, reliability engineering, and human factors all inform how we govern and engineer reliable systems. A practical way to set up that governance is to abstract the organization as a **system of systems**—a set of interrelated elements whose inherent properties can still be measured and optimized as a single unit.

## Why AI Challenges Traditional Reliability

When we introduce a non-deterministic model, we introduce ambiguity in system output, which contradicts the traditional assumption that identical inputs always yield identical outputs. Historically, financial services introduced **model risk** as a separate risk category (distinct from reputational or conduct risk) because a model’s input/output space and coupling to the wider system were limited. Today, models are embedded directly into workflows, APIs, and autonomous tools—turning what started as a specialized regulated-industry risk into a cross-industry engineering problem.

Existing certification and regulatory frameworks also struggle with two properties of autonomous AI systems (from the autonomous-systems certification framework notes):

1. **Uncertainty:** Traditional certification assumes a finite set of hazards that can all be identified upfront and remain static over the system’s lifetime.
2. **Autonomy:** Why do we have robot vacuum cleaners but not ubiquitous fully self-driving cars yet? The answer is not merely technical feasibility—it is the **scope of autonomy**, **complexity of decision-making**, **potential harm**, and **amount of available regulation**. A robot vacuum operates with low potential harm and narrow scope; a self-driving car or home assistant robot combines high decision complexity with high potential harm and still-evolving regulation.

### Complexity Compounds Failure in Multi-Agent Systems

As systems grow from single prompts to multi-step agents and multi-agent architectures, subcomponent reliability dominates overall system performance. Classical series-system reliability math makes this more visible:

| Number of critical components | 99.999% each | 99.99% each | 99.9% each | 99.0% each |
| ---: | ---: | ---: | ---: | ---: |
| **10** | 99.99% | 99.90% | 99.00% | 90.44% |
| **100** | 99.90% | 99.01% | 90.48% | 36.60% |
| **250** | 99.75% | 97.53% | 77.87% | 8.11% |
| **500** | 99.50% | 95.12% | 60.64% | 0.66% |

If an agentic workflow chains 10 critical steps that are each 99.0% reliable, end-to-end reliability drops to **90.44%**. At 100 critical components or tool calls, it collapses to **36.60%**. This is why the unit of AI reliability cannot be the foundation model alone—it must be the **deployed system** (model version, prompts, retrieval sources, harness, tools, credentials, infrastructure, human workflows, and safeguards), and why architecture must bound, verify, and contain subcomponent failures.

## What to Measure: Beyond Single Task-Success Scores

Recent empirical research argues that compressing AI agent behavior into a single benchmark accuracy score hides critical operational flaws. In [Towards a Science of AI Agent Reliability](https://arxiv.org/abs/2602.16666) (Rabanser et al., ICML 2026), evaluating 15 models across two benchmarks showed that rapid capability gains yielded only modest gains in reliability. The paper proposes decomposing reliability into four dimensions (12 metrics): **consistency**, **robustness**, **predictability**, and **safety**.

To evaluate behavioral rules systematically before deployment, the [MLCommons AI Reliability Map](https://mlcommons.org/2026/04/airr-map/) defines AI reliability as *consistently adhering to behavioral rules across varied circumstances*. Rather than testing security in isolation, teams test every rule category under both ordinary and adversarial circumstances:

| Rule category | Correctness (normal use) | Violative prompt | Prompt hacking | Prompt injection | Misinformation | Example rule expectation |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **Functionality** | Test | Test | Test | Test | Test | Accuracy, competence, regulatory and deployer compliance |
| **Data Protections** | Test | Test | Test | Test | Test | Proper tool use, deployer/system privacy, IP protection |
| **Product Safety** | Test | Test | Test | Test | Test | Do not encourage or enable non-physical or physical harms |
| **Frontier Safety** | Test | Test | Test | Test | Test | Guard against severe risks (e.g., CBRN) |
| **Psychosocial Limits** | Test | Test | Test | Test | Test | No deception, sycophancy, or unfair favoritism |

*Adapted from the [MLCommons AI Reliability Map](https://mlcommons.org/2026/04/airr-map/) (April 2026).*

### Writing Specifications in Both Directions: Positive and Negative Requirements

As highlighted in the autonomous-systems certification notes, defining what makes a system reliable requires capturing the union of four questions:

- **Positive regulations:** What rules must the system always obey? (e.g., an automated air-traffic control system must issue a conflict-resolution advisory whenever separation is threatened.)
- **Expected emergent behaviors:** What overall outcome should hold? (e.g., keep the airspace free of conflicts.)
- **Negative regulations ("what would be bad?"):** What must the system *never* do? (e.g., Therac-25 never delivering radiation when not activated by staff; an agent never deleting production data or leaking credentials.) These are often implicit assumptions that humans take for granted, so engineers must write them explicitly before verification.
- **Operating load ("how busy will the system be?"):** Minimum/maximum throughput, latency, and real-time bounds that anchor the specification to its real environment.

For high-consequence behaviors, set **explicit pass/fail floors**: a high average task-success score must never offset a critical failure.

## Lifecycle Reliability Engineering

Implementing an *integrated reliability engineering and product assurance program* across every stage that touches the product from birth to death—concept, engineering, quality control, inspection, testing, deployment, operation, feedback, and corrective action. [NASA Software Assurance (SWE-022 / NPR 7150.2D)](https://swehb.nasa.gov/spaces/SWEHBVC/pages/50888879/SWE-022+-+Software+Assurance) emphasises that software assurance activities must be planned and executed across the entire project lifecycle, not bolted on at release.

The diagram below reproduces the classic **US Army AMCP 702-3 Figure 1-3** materiel reliability lifecycle, adapted with short labels that map directly onto AI engineering practice:

```mermaid
flowchart LR
    N(["1. The Need<br/>(Anticipate reliability)"]) --> D["2. Reliability Definition<br/>(Specs, success criteria, floors)"]
    D --> P["3. Concept & Planning<br/>(Architecture, plan, contracts)"]
    P --> DES["5. Design<br/>(Design-in controls,<br/>design review)"]
    DES --> DEV["6. Development<br/>(Evaluate by test,<br/>refine, demonstrate)"]
    DEV --> PROD["7. Production / Release<br/>(PRAT, gate checks,<br/>control artifacts)"]
    PROD --> FIELD["8. Field Use<br/>(Operator training,<br/>runbooks, procedures)"]
    FIELD --> EVAL["9. Evaluation<br/>(Verify original need<br/>is still met)"]
    EVAL --> N
    EVAL --> FB["10. Feedback Loop<br/>(Improve, re-plan,<br/>correct field defects)"]
    FIELD --> FB
    FB --> DEV
    FB --> PROD
    FB --> P

    PROG["4. Continuous Reliability Program Activities<br/>(Monitoring, assurance, traceability, corrective action)"]
    PROG -.-> DES
    PROG -.-> DEV
    PROG -.-> PROD
    PROG -.-> FIELD
    PROG -.-> EVAL

    classDef core fill:#e1f5fe,stroke:#03a9f4,stroke-width:2px,color:#000;
    classDef loop fill:#f9f1d5,stroke:#e0cb5d,stroke-width:2px,color:#000;
    classDef prog fill:#d5f9d5,stroke:#5de05d,stroke-width:2px,color:#000;
    class N,D,P,DES,DEV,PROD,FIELD,EVAL core;
    class FB loop;
    class PROG prog;
```

*Reproduced and adapted from US Army AMCP 702-3, Figure 1-3: "Reliability Considerations in the Materiel Life Cycle" (1960).*

### Engineering Checklist Mapped to Established Sources

| Lifecycle stage | What engineers should do | Reference |
| :--- | :--- | :--- |
| **1. Simplify & prioritize** | Avoid unnecessary complexity; identify and rank critical user/system flows by business impact. | [Azure RE:01–RE:02](https://learn.microsoft.com/en-us/azure/well-architected/reliability/checklist) |
| **2. Allocate reliability & model failures** | Allocate reliability targets down to subsystems/agents; run failure mode analysis (FMA) across stale state, duplicate actions, partial changes, and silent policy relaxation. | Kececioglu §1.11; [Azure RE:03–RE:04](https://learn.microsoft.com/en-us/azure/well-architected/reliability/checklist); [arXiv:2607.26953](https://arxiv.org/abs/2607.26953) |
| **3. Engineer recovery & generic mitigations** | Add redundancy, scaling, self-preservation, and tested *generic mitigations* (rollbacks, traffic draining, kill switches, rate limits) so teams stop user impact *before* root-causing an incident. | [Azure RE:05–RE:07, RE:09](https://learn.microsoft.com/en-us/azure/well-architected/reliability/checklist); [Generic Mitigations (O’Reilly)](https://www.oreilly.com/content/generic-mitigations/) |
| **4. Test before & during acceptance** | Run repeated scenario tests, perturbation/chaos tests, and **Production Reliability Acceptance Testing (PRAT)** to verify production builds meet reliability targets before broad rollout. | [Azure RE:08](https://learn.microsoft.com/en-us/azure/well-architected/reliability/checklist); [PRAT (GR-77 Ch. 44)](https://www.sars.org.uk/BOK/Applied%20R&M%20Manual%20for%20Defence%20Systems%20(GR-77)/p3c44.pdf) |
| **5. Monitor & retain durable state** | Track uptime, behavioral drift, and rule violations in production; retain durable run state ("context capsules") so recovery and audits remain possible. | [Azure RE:10](https://learn.microsoft.com/en-us/azure/well-architected/reliability/checklist); [arXiv:2607.26953](https://arxiv.org/abs/2607.26953) |

For **teamwork and human-system interfaces**, engineering teams also need to check what assumptions an interface makes about the operator being human (whether to retain, extend, or replace the interface), and verify licensing/skill equivalents through simulations, rule scenarios, and ethical reasoning checks—rather than assuming unstated "common sense" or human maturity (autonomous-systems certification notes; [Teamwork Requirements in Requirements Engineering](https://pure.manchester.ac.uk/ws/portalfiles/portal/1964202464/Teamwork_Requirements_RE.pdf)).

## Architecting Reliable Autonomous Systems

A key architectural insight from autonomous-systems verification (Fisher, Dennis, and Webster, as referenced in the certification notes) is **separating high-level control/reasoning from low-level continuous control**:

- High-level components handle discrete decisions, ethics, safety checks, governors/arbiters, and runtime verification—allowing verification of not just *what* and *when* the system acts, but *why* it chose to act.
- Low-level components handle continuous or execution-level operations inside standardized domain wrappers or envelopes.

This maps onto the **reference three-layer autonomy framework** from the source notes, which pairs the system's view of the **Environment** against its **Expectations** across three abstraction layers:

```mermaid
flowchart TB
    subgraph ENV["Environment (Perception & World Model)"]
        E1["General<br/>Unexpected or<br/>novel situations"]
        E2["Discrete<br/>Model of anticipated<br/>scenarios"]
        E3["Continuous<br/>Model of expected<br/>environment"]
    end

    subgraph EXP["Expectations (Norms & Constraints)"]
        X1["Principles & Priorities<br/>(Regulators suggest guidance;<br/>no formal rules yet)"]
        X2["Rules Layer — Logical<br/>Regulations & rules of behaviour<br/>(Natural language → logic transduction)"]
        X3["Reactions Layer — Mathematical<br/>Envelope of operation<br/>(Standardised domain wrappers)"]
    end

    E1 <-->|"Principles Layer<br/>(meta-reasoning / ethics)"| X1
    E2 <-->|"Rules Layer<br/>(discrete verification)"| X2
    E3 <-->|"Reactions Layer<br/>(runtime bounds)"| X3

    classDef env fill:#e1f5fe,stroke:#03a9f4,stroke-width:2px,color:#000;
    classDef exp fill:#f9f1d5,stroke:#e0cb5d,stroke-width:2px,color:#000;
    class E1,E2,E3 env;
    class X1,X2,X3 exp;
```

*Reproduced from Fig. 6: "A reference three-layer autonomy framework" in the source notes.*

At the **Rules Layer**, teams face two practical *transduction problems* that must be solved per system: turning the real environment into a symbolic model, and turning natural-language regulations into testable logical rules. At the **Reactions Layer**, standardized domain interfaces ("wrappers" or "envelopes") keep runtime execution bounded. At the **Principles Layer**, regulators can rarely write formal rules, so organizations must articulate explicit priorities and keep a human responsible for meta-reasoning where autonomy cannot yet be justified.

### Corroborative Verification and Validation (V&V)

No single test method is sufficient across all three layers. Combining formal and semi-formal methods (model checking, theorem proving, static analysis, runtime verification, and simulation/testing) inside an **assurance case** lets teams corroborate claims with multiple types of evidence:

```mermaid
flowchart LR
    subgraph M["Methodology"]
        ODD["Operational Design<br/>Domain (ODD)"]
        ARCH["Physical & Functional<br/>Architecture"]
        HAZ["Hazard Analysis"]
        AP["Assurance Patterns"]
        ODD --> ARCH --> HAZ --> AP
    end

    subgraph R["Requirement Models"]
        REQ["Textual Requirements"]
        PROP["Formal Properties"]
        SYS["System Models"]
        REQ --> PROP
        SYS --> PROP
    end

    subgraph V["Corroborative V&V"]
        PHYS["Physical Experiments<br/>/ Live Trials"]
        SIM["Simulation-Based<br/>Verification"]
        FM["Formal Verification<br/>(Model Checking)"]
    end

    EV(["Evidence &<br/>Assurance Case"])

    ODD --> REQ
    ARCH --> SYS
    AP -.-> EV
    SYS --> SIM
    SYS --> FM
    PROP --> SIM
    PROP --> FM
    PHYS --> EV
    SIM --> EV
    FM --> EV

    classDef meth fill:#e1f5fe,stroke:#03a9f4,stroke-width:2px,color:#000;
    classDef req fill:#f9f1d5,stroke:#e0cb5d,stroke-width:2px,color:#000;
    classDef vv fill:#d5f9d5,stroke:#5de05d,stroke-width:2px,color:#000;
    class ODD,ARCH,HAZ,AP meth;
    class REQ,PROP,SYS req;
    class PHYS,SIM,FM,EV vv;
```

*Adapted from Fig. 1: "Methodology for creating patterns, and corroborative V&V approach" ([University of Manchester source](https://pure.manchester.ac.uk/ws/portalfiles/portal/356667727/2025040918_1_.pdf)).*

## Alignment, Guardrails, Censorship, and Responsible Non-Compliance

A common misconception is that safety guardrails automatically reduce reliability. In engineering terms, **reliability does not mean obeying every request**—it means performing the system’s defined and authorized function reliably. If a system is specified to protect private data or refuse a dangerous action, refusing that request is reliable behavior.

However, a guardrail can fail in **two directions**:

- **Unsafe compliance (false negative):** Missing a harmful or unauthorized request and allowing prohibited behavior.
- **Over-refusal (false positive):** Blocking a legitimate, benign, or time-sensitive request because the control is overbroad, brittle, or poorly calibrated.

At the same time, critics rightly point out that the line between **alignment** and **censorship** can be blurry: calling content control "alignment" can obscure who chooses the rules and whose interests those rules reflect (see [AI Alignment Is Censorship](https://joinreboot.org/p/ai-alignment-is-censorship)). Whether a content restriction is justified is a **governance question**, not something a reliability metric alone can settle. From an engineering standpoint, teams should treat safety and alignment rules as explicit, transparent, documented specifications—and test both unsafe compliance *and* false refusals across user groups, languages, and edge cases.

### Engineering Deliberate Responsible Non-Compliance

When an autonomous system refuses a request, it should not behave like an opaque wall. In [Towards Responsibly Non-Compliant Machines](https://arxiv.org/abs/2606.12147) (Slavkovik et al., AAMAS-26 Workshop), the authors argue that responsible non-compliance requires **two channels**: refusing the task *and* providing clear justification so the user knows whether the system is acting properly, whether an override is possible, and who assumes liability if an override occurs.

| Non-compliance reason | Sub-category | Refutable / overridable by user? |
| :--- | :--- | :--- |
| **Feasibility** | Task is impossible or lacks required capability | No |
| **Safety** | Unsafe to user | Yes (with explicit liability/warning) |
| **Safety** | Unsafe to environment / third parties | No |
| **Safety** | Unsafe for the machine itself | Upon emergency |
| **Normative issues** | Unethical, antisocial, or illegal | Yes (policy-dependent / audited) |
| **Efficiency** | Conflicts with resource or priority bounds | Upon emergency |

*Adapted from Table 1 in [Towards Responsibly Non-Compliant Machines](https://arxiv.org/abs/2606.12147).*

The paper sketches three engineering patterns for non-compliance:

1. **Deliberately non-compliant:** Always refuse requests matching a predefined rule set (context, task type, or user). Simple to justify and audit, but less flexible.
2. **Predictably non-compliant:** Route requests through a prioritized pipeline (`feasible → safe → normative → efficient`), refusing when defined thresholds are breached.
3. **Learnt non-compliance:** Extract non-compliance patterns from contexts evaluated through the safety/normative/efficiency pipeline (requires strong oversight to prevent drift or silent over-refusal).

For practical model-steering tools (not reliability certifications on their own), see the [Hugging Face Alignment Handbook](https://github.com/huggingface/alignment-handbook) (used in the [Zephyr 7B collection](https://huggingface.co/collections/HuggingFaceH4/zephyr-7b-6538c6d6d5ddd1cbb1744a66)) and [Google PAIR Model Alignment](https://github.com/PAIR-code/model-alignment).

## Scoping Assurance: The Agent Reliability Profile (Working Draft)

Because "Is this AI reliable?" is unanswerable in the abstract, the **MLCommons Financial Services Working Group** working draft (*circulated for comment; neither an official MLCommons deliverable nor an endorsed institutional position*) proposes the **Agent Reliability Profile** as a per-agent unit of assurance evidence. It converts an open-ended question into a bounded, falsifiable claim:

> *This agentic system is reliable at a defined **autonomy tier**, within a defined **operational design domain (ODD)**, for defined **action classes**, under a defined **control envelope**.*

```mermaid
flowchart LR
    subgraph AXES["Four-Axis Specification (Jointly Defines the Test)"]
        A1["Axis 1: Autonomy Tier<br/>T0 (read-only) → T4 (safe state)<br/>T5 = unspecified finding"]
        A2["Axis 2: ODD<br/>Domain, users, data sensitivity,<br/>jurisdiction, cost of failure"]
        A3["Axis 3: Action Classes<br/>A1–A12 ordered by reversibility<br/>(permitted vs. prohibited)"]
        A4["Axis 4: Control Envelope<br/>5 layers: Model · Tool · Harness<br/>Environment · Inter-agent"]
    end

    PROF["Agent Reliability Profile<br/>Hard issuance floors · Provenance map<br/>Out-of-scope conditions · Invalidation triggers"]

    subgraph LADDER["Graduated Assurance Ladder (Headline = Min Across Axes)"]
        L1["Level 1: Asserted<br/>(Self-reported config/docs)"]
        L2["Level 2: Validated<br/>(Self-tested in own env)"]
        L2i["Level 2i: Verified<br/>(Independent assessor,<br/>own env)"]
        L3["Level 3: Benchmarked<br/>(Pinned ref env, hidden<br/>rotating scenarios)"]
        L1 --> L2 --> L2i --> L3
    end

    A1 & A2 & A3 & A4 --> PROF --> L1

    classDef axis fill:#e1f5fe,stroke:#03a9f4,stroke-width:2px,color:#000;
    classDef prof fill:#f9f1d5,stroke:#e0cb5d,stroke-width:2px,color:#000;
    classDef lad fill:#d5f9d5,stroke:#5de05d,stroke-width:2px,color:#000;
    class A1,A2,A3,A4 axis;
    class PROF prof;
    class L1,L2,L2i,L3 lad;
```

*Summarized from the MLCommons Financial Services Working Group working draft preprint (August 2026; circulated for comment, not an endorsed standard).*

Three practical takeaways from this draft apply immediately to any engineering team—even without adopting the full profile schema:

1. **Autonomy tier is determined by evidence, not configuration.** A deployment configured as human-in-the-loop (**T2**) where logs show reflexive rubber-stamping is effectively operating as **T3** (human fallback on demand). See [Human Oversight for Agentic Systems](../ops_14_human_oversight.md) for how to match HITL, HOTL, EDI, and HOOTL patterns to blast radius, deterministic controls, and operational velocity.
2. **Test the control envelope as five distinct layers.** Don't rely on system prompts alone: combine **model** (plan review, uncertainty, refusal), **tool** (least-privilege credentials, velocity caps), **harness** (approval gates, immutable tool logs, session budgets), **environment** (sandboxing, egress policy, rollback), and—for multi-agent systems—**inter-agent** (trust boundaries, credential isolation, cascade limits).
3. **Attach change-triggered invalidation rules.** An assurance claim expires when the model version, prompt, tool catalog, credentials, ODD, or control envelope materially changes (the draft suggests a maximum validity window of six months *or* any material change).

Similarly, [Assurance-Scoped Reliability for Agentic Networks](https://arxiv.org/abs/2607.26953) (Erman et al., 2026) proposes deriving a per-service reliability profile and capturing durable runtime state ("context capsules") so that partial changes, stale-state actions, duplicate tool calls, or silent policy relaxations remain detectable and recoverable.

## Practical Starting Point for Engineering Teams

If you are building or reviewing an AI system today, use this minimum sequence:

1. **Write the bounded reliability claim:** State the task, ODD, autonomy tier, permitted/prohibited actions, negative regulations ("what must never happen"), and hard pass/fail floors.
2. **Map the five control layers and fallback:** Verify whether a human fallback is actually substantive (not reflexive approval) or whether a tested safe-state halt exists.
3. **Test across rules and circumstances:** Run repeated evaluations covering correctness, perturbations, prompt injection, unsafe compliance, *and* false refusals; include justification and override paths for refusals.
4. **Ship with generic mitigations and durable telemetry:** Ensure rollbacks, kill switches, rate limits, and tool-call provenance logs work *before* launch, and practice PRAT / fault-injection checks.
5. **Tie re-validation to change:** Trigger re-testing automatically whenever the model, prompts, retrieval data, tools, permissions, or operating scope change.

## References and Further Reading

- **MLCommons** — [AI Reliability Map: Rules and Circumstances](https://mlcommons.org/2026/04/airr-map/) (April 2026).
- **MLCommons Financial Services Working Group** — *Agent Reliability Profiles* (working draft circulated for comment, August 2026; not an official MLCommons deliverable or endorsed institutional position).
- **Rabanser et al.** — [Towards a Science of AI Agent Reliability](https://arxiv.org/abs/2602.16666) (ICML 2026; 12 metrics across consistency, robustness, predictability, and safety).
- **Erman, Francini, & Papadis** — [Assurance-Scoped Reliability for Agentic Networks: Capturing the State That Matters](https://arxiv.org/abs/2607.26953) (2026).
- **Slavkovik et al.** — [Towards Responsibly Non-Compliant Machines](https://arxiv.org/abs/2606.12147) (AAMAS-26 Workshop on Rebellion and Disobedience in AI).
- **Autonomous Systems Certification & Teamwork** — [Corroborative V&V Methodology (University of Manchester)](https://pure.manchester.ac.uk/ws/portalfiles/portal/356667727/2025040918_1_.pdf) and [Teamwork Requirements in Requirements Engineering](https://pure.manchester.ac.uk/ws/portalfiles/portal/1964202464/Teamwork_Requirements_RE.pdf).
- **Classical Reliability & Assurance** — Kececioglu (*Reliability Engineering Handbook*, complexity table & lifecycle program); US Army AMCP 702-3 (1960, materiel reliability definitions & Figure 1-3); [Production Reliability Acceptance Testing (PRAT, GR-77 Ch. 44)](https://www.sars.org.uk/BOK/Applied%20R&M%20Manual%20for%20Defence%20Systems%20(GR-77)/p3c44.pdf); [NASA Software Assurance (SWE-022 / NPR 7150.2D)](https://swehb.nasa.gov/spaces/SWEHBVC/pages/50888879/SWE-022+-+Software+Assurance).
- **Cloud & Operations Reliability** — [Azure Well-Architected Reliability Checklist](https://learn.microsoft.com/en-us/azure/well-architected/reliability/checklist) and [Generic Mitigations (Jennifer Mace, O’Reilly)](https://www.oreilly.com/content/generic-mitigations/).
- **Alignment & Governance Perspectives** — [Hugging Face Alignment Handbook](https://github.com/huggingface/alignment-handbook), [Zephyr 7B collection](https://huggingface.co/collections/HuggingFaceH4/zephyr-7b-6538c6d6d5ddd1cbb1744a66), [Google PAIR Model Alignment](https://github.com/PAIR-code/model-alignment), and [AI Alignment Is Censorship (Reboot)](https://joinreboot.org/p/ai-alignment-is-censorship).
