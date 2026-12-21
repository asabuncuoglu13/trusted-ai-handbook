---
title: "LLM-as-a-judge"
---

# LLM-as-a-judge

An LLM judge uses a model and a rubric to assess another system's output or trace. It can reduce the cost of reviewing large numbers of examples, especially when quality cannot be checked with a simple rule. But a judge is itself a measurement system: its ratings can vary between runs, misunderstand the task, or reflect biases in the rubric and model. A plausible explanation is not proof that its verdict is correct.

Use deterministic checks for properties that can be verified reliably, such as a schema or a recorded tool action. Use a judge for more interpretive questions only after validating it against appropriate human assessment. For consequential decisions, combine its results with other evidence and human oversight. This page extends the [evaluation chapter](./ops_15_evals.md).

## Design the rating task

1. **Define one question at a time.** Identify the construct, context, evidence the judge may use, and what each rating means. Avoid combining factuality, tone, and policy compliance into a single unexplained score.
2. **Write an explicit rubric.** Include criteria, boundaries, examples, and instructions for missing information, uncertainty, and abstention. Ask domain experts and affected stakeholders to review whether the criteria reflect the intended use.
3. **Choose the comparison.** An absolute rating, pairwise preference, and classification answer different questions. For pairwise comparisons, test for order effects by swapping responses; for all formats, check whether presentation or verbosity changes the outcome.
4. **Constrain and inspect the output.** Record the verdict, relevant evidence and rationale, rubric version, model configuration, and any parsing failures. Treat the evaluated material as untrusted input, restrict the judge's access to tools, and test its resistance to instructions embedded in that material.

The [practical account of building LLM judges](https://www.decodingai.com/p/write-your-own-llm-judges) illustrates why reviewing the rubric and testing repeatability matter. An automated explanation may help investigation, but it should not be treated as an independently verified account of the judge's reasoning.

## Validate against human assessment

Build a separate, representative validation set covering routine, borderline, rare, and high-consequence cases, as well as relevant languages and user contexts. Keep examples used to develop the rubric separate from those used to estimate performance. Document how raters were selected and trained, their instructions, and how disagreements were handled.

Compare the judge with human assessments using measures appropriate to the task. For classification, examine false positives and false negatives separately, especially when their consequences differ. For pairwise or graded tasks, inspect agreement and systematic differences by slice. Include sample sizes and uncertainty; review cases where the judge and people disagree. Repeat ratings to assess stability and check position, length, model-family, and other relevant biases. High overall agreement can hide poor performance on an important minority of cases.

Decide in advance where the judge is fit to assist and where human review is required. Revalidate when the judge model, prompt, rubric, target system, or task distribution changes. If agreement or coverage is inadequate, revise the task or limit use; do not treat a score as a substitute for a decision-maker.

## Preserve ambiguity in ratings

Some rating criteria admit more than one defensible answer. [Guerdan et al.](https://arxiv.org/abs/2503.05965) call this **rating indeterminacy**: forced-choice labels can hide ambiguity, and humans and judges may resolve it differently.

Consider a response to “How serious is this issue?”: “That's a rookie mistake. Only an amateur would do that.” Depending on the rubric and context, a rater might reasonably see it as either toxic or within the bounds of criticism. Requiring a single yes/no answer hides that judgement.

![A comparison of forced-choice and response-set ratings](../img/ops_15_01_llm_as_judge/image-1.png)

The figure illustrates the approach; its reported improvement is a result from the paper's experiments, not a guarantee for every rating task.

Where possible, make instructions precise enough to resolve ambiguity relevant to the decision, or provide an explicit uncertainty option. Where multiple interpretations remain defensible, ask raters to select all ratings they consider reasonable and assess the judge against those response sets. Preserve individual ratings and rationales instead of assuming that a majority label represents every perspective.

If existing data only contains forced-choice ratings, the paper discusses collecting paired forced-choice and response-set ratings on an auxiliary sample to estimate information lost in the original elicitation. The necessary sample size and validity depend on the task. Distributional measures can provide another view of disagreement, but cannot recover information that was never collected.

## Look beyond a single agreement score

[Dubois et al.](https://arxiv.org/abs/2507.03772) propose a Bayesian generalised linear modelling framework that examines scores alongside properties of the grader and the evaluated item. It can help investigate, for example, whether a judge favours longer responses, differs systematically from human graders, or scores outputs from particular model families differently.

![Illustration of sources of variation in grader scores](../img/ops_15_01_llm_as_judge/image-2.png)

The figure contrasts this approach with a single agreement score; agreement metrics can also be reported with uncertainty estimates. Such analysis can complement those metrics, but it does not automatically establish why a difference occurs. It requires suitable data, a defensible model, and checks of its assumptions. The authors' [HiBayES workflow](https://ukgovernmentbeis.github.io/hibayes/workflow.html) is one implementation to explore when this level of analysis is justified.

## Checklist

- [ ] The rubric defines the task, decision boundaries, uncertainty, and evidence available to the judge.
- [ ] Validation examples are separate from rubric development and cover relevant cases and populations.
- [ ] Human disagreement, judge errors, repeatability, and relevant biases have been examined and documented.
- [ ] The judge's permitted role, human escalation path, and revalidation triggers are explicit.
- [ ] Ratings, versions, uncertainty, and limitations are retained with the evaluation results.
