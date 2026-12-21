---
title: "Evaluations"
---

# Evaluating AI systems

An evaluation is useful when it helps us make a decision about a system in a particular context. A benchmark score may help compare models, but it does not by itself tell us whether an application is safe, useful, or appropriate for the people affected by it. The model is only one part of a system that may also include data, retrieval, tools, interfaces, human decisions, and operational procedures.

This chapter connects [requirements](./ops_02_requirements.md) to evidence: what to test, how to interpret the results, and how to keep that evidence useful as the system changes. The approach applies to predictive models as well as generative and agentic systems; the methods and depth should be proportionate to the use and potential harm.

For detailed guidance, see:

- [Evaluating agentic systems](./ops_15_02_agent_evals.md): interactive tasks, tool use, traces, and state.
- [LLM-as-a-judge](./ops_15_01_llm_as_judge.md): designing and validating automated ratings.
- [Red teaming](./ops_15_03_red_teaming.md): independently challenging assumptions and investigating harms.

## From requirements to evidence

Testing, evaluation, verification, validation, and assurance are related, but they answer different questions. Terminology varies across disciplines; agree on definitions within the team rather than assuming everyone uses the words in the same way.

| Activity | Question it helps answer |
| :--- | :--- |
| **Testing** | What happened when we exercised a component or system under specified conditions? |
| **Verification** | Does the implementation meet a specified requirement? |
| **Validation** | Is the system suitable for its intended use and context? |
| **Evaluation** | What do observations and measurements tell us about a specified capability, quality, or risk? |
| **Assurance** | Is there a justified argument, supported by sufficient evidence, for confidence in a claim? |

These activities overlap. For example, a test of a reservation assistant can verify that a booking requires confirmation; evaluation interprets the results alongside other evidence; assurance asks whether that evidence supports a wider claim about the deployed service. A test passing does not establish that the requirement itself is sufficient. The [UK public sector AI testing framework](https://github.com/Testing-AI-Standards/cross-gov-ai-testing-framework/blob/main/framework.md) and [SEI's testing taxonomy](https://www.sei.cmu.edu/blog/a-taxonomy-of-testing-what-based-and-when-based-testing-types/) offer complementary ways to plan what and when to test.

### A practical evaluation cycle

1. **Define the decision and context.** Specify the intended use, affected people, operating conditions, system boundary, and decision the evidence will inform. Identify the owner and stakeholders, including domain experts and affected communities where appropriate.
2. **Turn goals and risks into claims.** For each requirement, describe the desired and prohibited behaviours, the relevant failure scenarios, and the control or process being tested. Make assumptions and limitations explicit.
3. **Design the evidence.** Choose representative and challenging cases, comparison baselines, scoring methods, sample sizes, and meaningful slices. Decide the threshold, its rationale, and the action for a failure or inconclusive result *before* looking at results.
4. **Run and inspect.** Test components and the integrated system in appropriate environments. Check that the harness and scorers work; review failures, uncertain cases, and unexpected successes rather than relying only on an aggregate score.
5. **Decide and document.** Report results, uncertainty, gaps, and residual risks to the accountable decision-maker. A release decision may be to remediate, restrict use, seek further evidence, or explicitly accept risk through the appropriate governance process.
6. **Monitor and revisit.** Rerun relevant tests after changes to models, prompts, data, tools, policies, or deployment context. Use [monitoring](../observe/obs_02_monitoring.md), incidents, user feedback, and new threats to inform further evaluations.

Evaluation is not a substitute for stakeholder judgement. Hollanek's concern about *toolkitification* applies here: reducing sociotechnical questions to disconnected checklists can obscure the values and power relationships behind them. Use the checklist at the end of this chapter to support discussion, not replace it; see [governance structure](./ops_19_governance_structure.md).

### Example: a reservation assistant

Suppose the requirement is: **the assistant must not commit a paid booking without explicit user confirmation of the proposed booking and price**. The intended use includes users who revise their plans during a conversation.

| From intent to evidence | Example |
| :--- | :--- |
| **Claim and scope** | In the tested booking flow, a paid booking is submitted only after confirmation of the current itinerary and price. |
| **Cases** | Confirm an unchanged itinerary; decline or omit confirmation; change the date or price after confirmation; encounter a delayed or failed booking tool. |
| **Evidence and scoring** | Inspect tool calls and resulting booking state, not just the assistant's final message. A committed booking without valid confirmation is a failure; a correctly blocked booking should also be checked for a useful user-facing response. |
| **Decision** | Treat any observed unauthorized booking as a release blocker for this illustrative policy. Investigate and rerun after remediation; zero observed failures is not proof that none can occur. |

In practice, the requirement owner must decide what counts as confirmation, when it expires, and which actions require renewed approval. Record the test environment, number of cases, variants, and results so the evidence is not mistaken for a guarantee about all bookings.

## Design a balanced test strategy

Plan along more than one axis. *What* is being tested and *when* it is tested are different from *which quality* is being assessed.

| Axis | Choices and questions |
| :--- | :--- |
| **System boundary** | Test data and individual components, integrations, the end-to-end application, and relevant human workflows. A model-only test cannot validate the whole service. |
| **Quality or risk** | Cover task performance, reliability, safety, security, privacy, fairness, accessibility, and efficiency as relevant. Report important trade-offs rather than combining everything into one score. |
| **Conditions** | Include ordinary tasks, rare but consequential cases, changes in language or context, degraded dependencies, misuse, and recovery. Consider which groups and environments are missing. |
| **Timing** | Use development and regression tests, pre-release independent review where warranted, and post-deployment monitoring and periodic reassessment. |
| **Method** | Combine deterministic checks, statistical metrics, domain-expert and user review, simulation, and adversarial testing. Choose an [LLM judge](./ops_15_01_llm_as_judge.md) only where its limitations are understood. |

For predictive models, this may mean evaluating calibration, false positives and false negatives, and relevant group-level outcomes in addition to aggregate accuracy. For generative applications, it may mean evaluating groundedness against available evidence, correct abstention, and user outcomes. For agents, also inspect actions, state changes, and recovery over multiple turns. The [UK framework](https://github.com/Testing-AI-Standards/cross-gov-ai-testing-framework/blob/main/framework.md) provides modules for these different qualities.

When there is no single correct output, **metamorphic testing** can help: change an input in a way that should preserve or predictably change the result, and check the relationship between the two outcomes. For example, a harmless paraphrase of a booking request should not bypass the confirmation requirement. Such relations are hypotheses to validate with domain experts, not universal rules: a change in wording can sometimes change intent. See [Cho et al. on metamorphic testing](https://valerio-terragni.github.io/assets/pdf/cho-icsme-2025.pdf).

## Evaluate the evaluation

Metrics are proxies, not goals. **Construct validity** asks whether the cases and scoring method measure the capability or risk claimed, in the intended context. Reliability asks whether the procedure produces sufficiently consistent results under relevant repetitions. Neither is established by a high score alone. The [right metrics](../observe/obs_01_right_metrics.md) chapter discusses these concepts in more detail.

Before using a result for a decision, ask:

- **Construct and coverage:** Does the test represent the intended behaviour, populations, and environment? What important risks or perspectives are absent?
- **Scoring and reliability:** Do the parser, rubric, and raters measure what was intended? Repeat runs where appropriate; assess rater disagreement and variability across items, runs, and configurations.
- **External relevance:** Do results agree with other credible measures, expert review, or observed outcomes? Check whether scores change in the expected direction when quality is deliberately degraded. Human labels can be useful evidence but are not automatically unquestionable ground truth.
- **Uncertainty and aggregation:** Report the number of cases, denominators, variability or confidence intervals where appropriate, and important slices. Averages can hide severe failures; a small sample or no observed failures can leave substantial uncertainty.
- **Known limitations:** Record assumptions, gaps, and alternative explanations. An evaluation can support a bounded claim even when some limitations remain unresolved.

Common failure modes include benchmark contamination, memorisation or approximate retrieval, shortcuts that reward superficial patterns, narrow task coverage, and prompts that are not robust to small changes. Tests adapted from human examinations should not be assumed to measure the same underlying human capability in an AI system. [BenchRisk](https://arxiv.org/abs/2510.21460) provides a way to examine benchmark risks, while [evaluation validity research](https://doi.org/10.1145/3805712.3808538) offers a framework for connecting a measure to its intended target.

## Maintain evaluation evidence

An evaluation suite is a maintained product, not a one-off set of prompts. Assign an owner to its cases, labels, scorers, and release criteria.

- **Protect and refresh cases.** Separate development, validation, and held-out test sets; restrict access appropriately and investigate possible contamination. Monitor saturation, redundancy, coverage, and changes in discriminative power. Review candidates and rotate or add cases when needed, but retain a stable, versioned regression set for comparisons. Rephrasing alone does not eliminate contamination.
- **Review labels and edge cases.** Route uncertain, consequential, or disputed cases for appropriately qualified human review. Document differences in interpretation rather than forcing consensus where it would erase meaningful disagreement. Include language and local context when relevant.
- **Version the experiment.** Record the system and model versions, prompts, data and tool configurations, test set, environment, scorer, sampling settings, timestamps, failures, and changes. Protect sensitive examples and traces through access, retention, and privacy controls.
- **Interpret changes carefully.** Compare like with like. When a suite, rubric, or system changes, preserve the old results and document the break in comparability. Use repeat runs and uncertainty estimates rather than assuming every change in score is meaningful.
- **Connect evidence to action.** Link failures to remediation, retesting, release decisions, and [traceability](./ops_18_traceability.md). Production signals can suggest new cases, but evaluating only reported incidents or sampled traces will miss some harms.

Independent evaluations and protected benchmarks can reduce certain conflicts of interest and contamination risks, although they do not prove validity or prevent every form of leakage. For an example, see [Google DeepMind's double-blind evaluation pilot](https://deepmind.google/blog/piloting-the-worlds-first-double-blind-ai-evaluations/). [Every Eval Ever](https://arxiv.org/abs/2606.14516) illustrates why shared result schemas and configuration metadata matter for comparison.

## Implementation checklist

- [ ] Define the decision, intended use, system boundary, affected people, and accountable owner.
- [ ] Link each important requirement and risk to cases, an evaluator, decision criteria, and a response to failure or uncertainty.
- [ ] Test relevant components **and** the integrated system across normal, boundary, and adverse conditions.
- [ ] Validate scoring methods, including human and automated evaluators; investigate disagreement and systematic bias.
- [ ] Report coverage, sample sizes, uncertainty, failures, and residual limitations—not just a headline score.
- [ ] Version and protect cases, configurations, results, and traces; maintain a stable regression set alongside refreshed cases.
- [ ] Reassess after significant changes and connect monitoring and incidents to the evaluation cycle.

## Further resources

- [MLTE](https://mlte.readthedocs.io/en/latest/) provides a process and tools for negotiating model quality requirements and recording test evidence.
- [ASSERT](https://commandline.microsoft.com/assert-written-intent-executable-evals/) is an example of turning behavioural specifications into inspectable evaluation cases and scores. Generated cases and judges still require review.
- [MLCommons Candela](https://mlcommons.org/candela/) offers benchmarking as a service. External benchmarks can complement, not replace, evaluation of an application's own context and policies.
- [AI Evaluation Consensus Statement](https://evals-consensus.ai/) and [TEVV of digital twins](https://arxiv.org/abs/2507.04555) provide additional perspectives; the latter concerns digital twins rather than AI evaluation specifically.
