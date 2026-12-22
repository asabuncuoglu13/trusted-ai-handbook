---
title: "AI assurance"
---

# Assurance mechanisms for AI systems

How do we know that an AI system is appropriate to use—and that it remains appropriate as its model, users, and environment change? A passing test, a model card, or a compliance checklist may provide useful evidence, but none answers that question alone.

**AI assurance** brings together evidence, reasoning, and informed judgement to support confidence in specific claims about a system in a defined context. It begins when we define the intended use and risks, continues through development and deployment, and is revisited during operation. Assurance supports decisions; it does not guarantee that a system is safe, fair, or free of harm. The UK's [DSTL guide to AI and autonomous systems assurance](https://www.gov.uk/government/publications/assurance-of-ai-and-autonomous-systems-a-dstl-biscuit-book/assurance-of-artificial-intelligence-and-autonomous-systems-a-dstl-biscuit-book) makes this distinction explicit.

Assurance is also different from **insurance**, which may provide financial protection against specified losses. Insurance does not replace efforts to understand, prevent, and respond to harm.

This chapter focuses on how to build and maintain an assurance argument. It connects [requirements](../operationalise/ops_02_requirements.md), [evaluations](../operationalise/ops_15_evals.md), [monitoring](./obs_02_monitoring.md), and [incident management](./obs_03_incident_management.md) to a decision about whether—and under what conditions—a system should operate.

## What are we assuring?

An AI system is more than a model. Depending on the use case, the system boundary may include data sources, retrieval, tools, interfaces, access controls, human reviewers, third-party services, and the procedures for responding to incidents. A model may perform well in isolation while the service fails because an operator cannot intervene or a tool acts on an unauthorised request.

Start by identifying:

- **The decision:** What is being authorised, by whom, and for how long? Is the decision to launch, expand use, continue operation, or withdraw a system?
- **The context:** Who uses and is affected by the system, for which purposes, in which environments, and with what limits on autonomy?
- **The risks and obligations:** What could go wrong, who could be harmed, and which organisational, contractual, legal, or regulatory requirements apply?
- **The level of confidence needed:** How serious and widespread could the consequences be, how reversible are they, and how strong and independent must the evidence be for this decision?

In [Where AI Assurance Might Go Wrong](https://arxiv.org/abs/2502.03467), Bloomfield and Rushby warn against drawing system boundaries too narrowly, failing to explain which risks are tolerable, and using assurance methods that are not strong enough for the decision. An assurance activity should therefore be proportionate to the system **and** the decision being made; a low-stakes trial and a consequential, large-scale deployment do not require the same evidence.

## Build an assurance case

An **assurance case** is a structured argument that connects claims about a system to supporting evidence, within an explicitly stated context {cite}`bloomfield_safety_2010`. It should show *why* the evidence supports the claim—not merely list documents or test results.

| Element | Question |
| :--- | :--- |
| **Claim** | What property are we arguing for? Is it specific enough to assess? |
| **Context and assumptions** | For which system version, users, operating conditions, and dependencies is the claim intended to hold? What are we relying on? |
| **Argument and subclaims** | How do the subclaims, controls, and evidence together support the claim? Are any steps in the reasoning missing? |
| **Evidence** | What observations, test results, reviews, or operational records support or challenge the subclaims? |
| **Defeaters and limitations** | What could undermine the claim or argument? What is unknown, disputed, or outside the scope of the evidence? |
| **Decision** | Who reviewed the case, what was decided, what conditions apply, and when must it be revisited? |

Claims should be grounded in evidence, realistic about operating conditions, robust to challenge, and balanced in their treatment of supporting and contrary evidence. A claim such as “the system is explainable” is too broad on its own: explainable to whom, for what decision, and with what opportunity to question or contest it?

### Example: an assistant that makes bookings

The [evaluation chapter](../operationalise/ops_15_evals.md) uses a reservation assistant that must not commit a paid booking without explicit confirmation of the current itinerary and price. The following is an **illustrative** assurance case for that requirement—not evidence that a real system satisfies it.

| Element | Illustrative case |
| :--- | :--- |
| **Claim and context** | For the specified version and booking flow, paid bookings are committed only after the user confirms the current itinerary and price. This claim does not cover other channels or changes outside the stated flow. |
| **Argument** | A booking gateway checks that a valid confirmation matches the current booking details before a payment or booking action. The service records the result and provides a safe response when approval is missing or outdated. |
| **Evidence to collect** | Review the gateway's design and permissions; test unconfirmed requests, changes after confirmation, tool failures, and legitimate confirmed bookings; inspect tool calls and resulting booking state; and verify monitoring and escalation procedures. |
| **Assumptions and challenge** | The gateway cannot be bypassed, confirmation records cannot be reused for changed details, and the external booking service behaves as specified. Test those assumptions; an unguarded integration or a failed gateway check would undermine the argument. |
| **Decision and limits** | The accountable owner reviews results and outstanding risks before authorising the defined use. An observed unauthorised booking blocks release under this example policy; zero failures in a finite test set does not establish that the failure is impossible. |

The example shows the difference between **a control existing** and **a reason to believe it is effective**. Evidence about an LLM's response alone would not demonstrate that the booking tool was prevented from acting. It is also important to test legitimate bookings, so that a control does not simply reject every request.

### Look for reasons the case could be wrong

An assurance case can become a persuasive document that only collects supporting evidence. [Assurance 2.0](https://arxiv.org/html/2004.10474v3) proposes making doubts, counterevidence, and *defeaters* explicit and examining the reasoning between claims. A defeater might be an untested integration, a dataset that does not represent actual users, or an assumption that a reviewer will always detect a model error.

For each important claim, ask:

1. What observation would weaken or contradict it?
2. Are we relying on a control, person, supplier, or environment without evidence that it works as assumed?
3. Could the same evidence also be consistent with the system failing?
4. Which doubts have been resolved, and which remain open for the decision-maker?

Invite challenge from people who did not build the system, with domain and affected-community perspectives where appropriate. Independence is a matter of access, competence, authority, and freedom to report findings—not simply the label “third party.” For example, [Amazon describes an external review](https://www.amazon.science/blog/strengthening-ai-safety-evaluation-through-independent-third-party-review) in which AVERI examined a sample of its internal safety-evaluation prompts and identified areas for improvement. That review concerned the evaluation set; it was not a comprehensive assurance of every deployment.

## Collect evidence that matches the claim

The evidence needed depends on the claim and the operating context. A safety claim may need architectural and operational evidence as well as model evaluations; a fairness claim may need evidence about impacts on different groups and the process for contesting decisions.

| Evidence | What it can contribute | What to check |
| :--- | :--- | :--- |
| **Tests and evaluations** | Results for specific behaviours, populations, and conditions, including adverse scenarios. | Coverage, sample size, uncertainty, scoring validity, system version, and whether the test represents actual use. |
| **Design and control evidence** | Architecture, permissions, threat analysis, and tests of controls and recovery. | Whether controls are enforced at the relevant boundary, can be bypassed, or depend on the same components they protect. |
| **Human and independent review** | Domain expertise, user experience, challenge to assumptions, and investigation of harms. | Reviewers' expertise, access, independence, scope, disagreements, and outstanding findings. |
| **Operational evidence** | Monitoring, incidents, complaints, overrides, and evidence that response procedures work. | Timeliness, missing observations, reporting bias, and whether alerts result in action. |
| **Documentation and records** | Model and data cards, provenance, approvals, change records, and audit trails. | Currency, completeness, applicability to the deployed configuration, and links to the underlying observations. |

Documentation can show what was recorded or what process was followed; it is not automatically proof that an outcome was achieved. Likewise, an evaluation score or vendor assertion needs to be interpreted against the claim it is supposed to support. Retain the source, date, method, owner, system configuration, limitations, and links to the underlying evidence. See [traceability](../operationalise/ops_18_traceability.md).

### Choose measures and benchmarks in context

Metrics are proxies. A threshold has meaning only when the team explains what is measured, for whom, under what conditions, and why that threshold is appropriate. For example, a small delay may be acceptable for a casual meeting but consequential for an emergency response. The clock measures time in both cases; the acceptable outcome depends on context.

The same applies to AI fairness and safety. Aggregate accuracy can hide harms to a smaller group, and a benchmark can measure a capability without establishing that it is appropriate for a particular decision. [Wang et al.'s DiffAware benchmark](https://aclanthology.org/2025.acl-long.341/) illustrates the importance of context when examining whether group differences are relevant; its results are not a general certification of fairness.

Public benchmarks can provide comparison points for capabilities, task performance, and safety, but their scope, test data, scoring, and transfer to the intended use must be examined. [Inspect's evaluation catalogue](https://inspect.aisi.org.uk/evals/) and [tinyBenchmarks](https://github.com/felipemaiapolo/tinyBenchmarks) are examples of resources to consider. Smaller benchmarks can reduce evaluation cost, but their uncertainty and suitability for the specific decision still need assessment. See [the right metrics](./obs_01_right_metrics.md) and [evaluations](../operationalise/ops_15_evals.md) for practical guidance.

## Design for assurance, not only assessment

The system's architecture affects what can be credibly assured. Instead of relying solely on a model to behave correctly, teams can limit what it is authorised to do, add independent checks, require approval for consequential actions, and provide safe stopping and recovery paths.

[Bloomfield and Rushby's dependability perspective](https://arxiv.org/abs/2407.13948) emphasises defence in depth and, where feasible, using simpler, conventionally engineered components to constrain AI behaviour. This is not a universal solution: a guard can fail, be bypassed, share dependencies with the component it guards, or itself rely on uncertain AI perception. Those dependencies and assumptions need their own evidence. See [runtime controls](../operationalise/ops_16_runtime_controls.md) and [human oversight](../operationalise/ops_14_human_oversight.md).

### Connect the case to organisational governance

[OWASP SAMM](https://owaspsamm.org/model/) offers a useful software-security governance backbone: governance, design, implementation, verification, and operations. Its structure can help teams assign ownership, build repeatable practices, and identify evidence across the lifecycle:

| SAMM function | Example contribution to an AI assurance programme |
| :--- | :--- |
| **Governance** | Assign risk owners, policies, training, review responsibilities, and escalation routes. |
| **Design** | Document system boundaries, security requirements, threat scenarios, and control assumptions. |
| **Implementation** | Capture secure build and deployment evidence and track defects and dependencies. |
| **Verification** | Test requirements, architecture, and security controls and review the results. |
| **Operations** | Monitor the deployed environment, respond to incidents, and feed changes back into the case. |

SAMM addresses **software security maturity**, not every AI trustworthiness issue. Use it alongside context-specific work on fairness, privacy, accessibility, human oversight, and other relevant harms; a maturity score is not itself proof that an individual AI system is trustworthy. See [governance structure](../operationalise/ops_19_governance_structure.md) and [governance as code](../operationalise/ops_17_governance_as_code.md).

## Keep assurance current

An approval is tied to the system and conditions reviewed at that time. A new model version, changed prompt or tool permission, new user population, supplier change, incident, or change in requirements can invalidate part of the argument. Continuous assurance means maintaining the connection between evidence and decisions—not assuming that automated checks establish continuous compliance.

1. **Assign ownership.** Name an accountable decision-maker, case owner, control and evidence owners, operational responders, and reviewers with appropriate independence.
2. **Link and version.** Connect claims to requirements, risks, controls, evidence, and the deployed configuration. Preserve previous decisions and identify which claims depend on each component.
3. **Set review triggers.** Agree a review cadence and define material-change, alert, incident, and supplier-change triggers. Record who decides whether evidence remains applicable.
4. **Respond to gaps.** Investigate failed controls, weak or stale evidence, and untested changes. Depending on the risk, pause or restrict use, apply compensating controls, obtain further evidence, or return the decision for review.
5. **Record residual risk.** If the organisation accepts a remaining risk, document its scope, affected parties, rationale, actual controls and assumptions, accountable approver, review date, and triggers for reconsideration. Acceptance does not erase the harm or authorise an otherwise prohibited use. This [residual-risk acceptance template](https://github.com/zhongnz/agent_assurance/blob/main/assurance_kit/residual_risk_acceptance_template.md) illustrates the information to capture.

Automation can collect evidence, check versions, and flag changes, but people still need to assess the quality of the evidence, its limitations, and whether continued use is justified. Monitoring also has blind spots: absence of alerts or complaints is not proof that no harm has occurred.

## Examples from practice

The UK's [portfolio of AI assurance techniques](https://www.gov.uk/ai-assurance-techniques) includes examples contributed by organisations. They illustrate approaches rather than independent proof that all risks have been eliminated:

- **[ClearBank](https://www.gov.uk/ai-assurance-techniques/clearbank-safeguarding-generative-ai-use-cases-in-a-regulated-fintech-banking-api)** describes evaluating retrieval and responses for internal generative AI use cases, tracking model versions and source documents, and involving domain experts in feedback. Its case study notes the operational effort of interpreting and improving the evaluations.
- **[A reinsurance provider using Credo AI](https://www.gov.uk/ai-assurance-techniques/credo-ai-governance-platform-reinsurance-provider-algorithmic-bias-assessment-and-reporting)** describes integrating bias and performance checks into model development and generating governance reports. The reported demographic data was available quarterly, limiting how current the bias testing could be; inferring protected attributes also introduces privacy and bias risks.

These examples show why evidence must be interpreted in context: automation and human feedback can strengthen an assurance process, but neither establishes fairness or safety on its own.

## Checklist

- [ ] The decision, system boundary, intended use, affected people, and accountable owner are clear.
- [ ] Claims are specific and linked to requirements, risks, controls, evidence, and stated assumptions.
- [ ] Evidence covers the deployed system and relevant human and organisational processes, not only the model.
- [ ] Counterevidence, independent challenge, limitations, and unresolved doubts are recorded and reviewed.
- [ ] The decision, residual risks, conditions of use, approver, and review triggers are documented.
- [ ] Changes, monitoring, incidents, and user feedback can trigger reassessment and action.

## Further reading

- [Dstl's guide to assurance of AI and autonomous systems](https://www.gov.uk/government/publications/assurance-of-ai-and-autonomous-systems-a-dstl-biscuit-book/assurance-of-artificial-intelligence-and-autonomous-systems-a-dstl-biscuit-book) introduces assurance and its relationship with testing, verification, and validation.
- [Assurance 2.0](https://arxiv.org/html/2004.10474v3), [Assurance of AI Systems From a Dependability Perspective](https://arxiv.org/abs/2407.13948), and [Where AI Assurance Might Go Wrong](https://arxiv.org/abs/2502.03467) discuss structured arguments, architectural choices, and limits of assurance.
- The [Bletchley Declaration](https://www.gov.uk/government/publications/ai-safety-summit-2023-the-bletchley-declaration/the-bletchley-declaration-by-countries-attending-the-ai-safety-summit-1-2-november-2023) provides international context for cooperation on AI risks.
- [AI-Assurance Ecosystems](https://institute.global/insights/tech-and-digitalisation/ai-assurance-ecosystems-building-infrastructure-to-enable-confident-adoption-of-safe-ai) provides a further perspective on the infrastructure for AI assurance.