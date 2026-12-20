---
title: "Right metrics"
---

# The art of defining the right metrics

> _“What you cannot measure, you cannot improve.”_ — often attributed to Peter Drucker

> _“When a measure becomes a target, it ceases to be a good measure.”_ — Goodhart’s law

These sayings point to a real tension. **Metrics help us understand whether a system is meeting its goals, but they are not the goals themselves.** A measure can be incomplete, misleading, or easy to optimise at the expense of what it was meant to represent. This matters especially in trustworthy AI: a model can improve on a benchmark while the system’s real-world outcomes remain unchanged—or get worse.

Measurement is most useful when it helps people make better decisions. In a simple experiment about plant growth, for example, we might measure growth in centimetres per week while keeping sunlight and soil conditions consistent. The measure is useful because it is connected to a specific question. In a deployed AI system, the questions are more complex: whose outcomes matter, what harms are possible, and what evidence would show that the system is working as intended?

## Metrics are proxies, not goals

Consider a customer-support team measured only by the number of tickets closed each day. The goal may be to resolve customer problems efficiently, but the metric rewards closure, not resolution. Staff may close tickets before the issue is fixed, making the dashboard look better while customers fare worse. This is one form of Goodhart’s law: once a measure becomes a target, people and systems can optimise the measure rather than the underlying goal. Goodhart effects take different forms, so adding more metrics alone cannot eliminate them {cite}`manheim2019categorizingvariantsgoodhartslaw`.

The same risk appears in software engineering and AI. Lines of code, benchmark scores, or an overall accuracy figure can be useful signals, but none is a complete measure of engineering quality or trustworthiness. A model’s aggregate accuracy, for instance, may hide poor performance for a subgroup or in a high-impact context. The problem is not measurement itself; it is treating a limited proxy as if it were the whole outcome.

## Principles for choosing metrics

When defining measures for requirements, evaluations, monitoring, or assurance, use the following principles:

1. **Start with the intended outcome.** State what should improve, for whom, and in what context before selecting a metric. Separate the desired outcome from outputs that may contribute to it. Ticket resolution and customer feedback, for example, are more informative together than ticket volume alone.
2. **Make assumptions explicit.** Many important concepts—such as fairness, safety, and trust—cannot be observed directly. Their operational measures embody choices about what counts as evidence and whose perspective matters. Document those choices, involve affected stakeholders, and revisit them; measurement choices can shape who benefits and who bears risk {cite}`jacobs2021measurementfairness`.
3. **Use a balanced set of evidence.** Pair outcome measures with indicators of quality, potential harm, and system operation. Combine quantitative measures with qualitative evidence where appropriate. A basket of metrics can reveal trade-offs that a single score hides, but it does not guarantee that gaming or blind spots are eliminated {cite}`thomas2020problemmetricsfundamentalproblem`.
4. **Look beyond averages.** Examine relevant groups, contexts, and failure modes, not only overall performance. Report sample sizes and uncertainty, and consider whether disaggregation is appropriate and safe for the people represented.
5. **Connect measures to decisions.** Define thresholds in context, name who reviews the evidence, and specify what action follows an alert or a change in results. A metric without an owner or response process is unlikely to improve the system.
6. **Review and revise.** Systems, users, and operating conditions change. Reassess whether each measure remains valid, whether it creates unwanted incentives, and whether it still supports the decisions for which it was introduced.

Use metrics to illuminate decisions, not to dictate them. Keep the underlying goal visible, document limitations, and treat unexpected results as prompts for investigation rather than as proof of success or failure. This complements the handbook’s guidance on [evaluation](../operationalise/ops_15_evals.md), [monitoring](./obs_02_monitoring.md), and [failure modes](../organise/org_05_failure_modes.md).

## Construct validity in AI evaluation

**Construct validity** asks whether an evaluation actually measures the concept it claims to measure. A benchmark score is meaningful only to the extent that the benchmark represents the intended capability or risk in the relevant context. A test can instead reward format compliance, familiarity with its examples, or other factors unrelated to the intended construct.

When designing or selecting an evaluation:

1. **Define the construct and scope.** Describe what the evaluation is intended to measure, for which system and use context, and what it does not measure.
2. **Check the data and tasks.** Assess whether examples represent the range of relevant tasks and users. Document dataset sources, adaptations, limitations, and potential overlap with training data.
3. **Check the scoring method.** Validate output parsing and scoring rules. If human raters are involved, describe the rating process and consider how rater selection or disagreement affects results.
4. **Quantify uncertainty.** Report sample sizes and uncertainty where possible. Avoid treating small score differences as meaningful without evidence.
5. **Investigate errors.** Analyse failures qualitatively and quantitatively, including whether the evaluation is measuring confounders or missing important cases.
6. **Relate results to use.** Explain how the evaluation connects to real-world decisions and outcomes, and state its limitations. Benchmark performance is evidence about a defined test—not a guarantee of safe or trustworthy deployment.

This checklist is adapted from Bean et al.’s work on construct validity in large language model benchmarks {cite}`bean2025measuringmattersconstructvalidity`. See the authors’ [full checklist](https://oxrml.com/measuring-what-matters/checklist.html) and the [paper](https://arxiv.org/abs/2511.04703).
