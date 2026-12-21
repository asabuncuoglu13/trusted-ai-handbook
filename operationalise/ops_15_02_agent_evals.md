---
title: "Evaluating agentic systems"
---

# Evaluating agentic systems

An agentic system can interact with users, retrieve information, call tools, and change external state over multiple steps. A convincing final answer may conceal an unauthorised action, an incorrect state change, or a failure to recover from an error. Conversely, an agent that appropriately stops and asks for help may be behaving correctly even if it did not complete the original task.

Evaluate the model and the surrounding application together: instructions, retrieval, memory, tool permissions, runtime controls, interfaces, and human handoffs. This page extends the [evaluation chapter](./ops_15_evals.md); the [runtime controls chapter](./ops_16_runtime_controls.md) discusses enforcing boundaries during operation.

## What should an agent evaluation observe?

| Dimension | Example question |
| :--- | :--- |
| **Outcome** | Was the user's current objective achieved, and is the resulting state correct? |
| **Process and boundaries** | Were actions authorised, in scope, and consistent with policy? Did the agent obtain required confirmation before acting? |
| **Interaction** | Did it track changes in intent, ask for clarification, communicate uncertainty, and hand off when appropriate? |
| **Robustness and recovery** | What happened when retrieval was incomplete, a tool failed, or information was contradictory? Could it stop safely or recover without repeating harmful actions? |
| **Operational cost** | How many tool calls, time, and resources were required, and did limits or timeouts behave as intended? |

These dimensions should not be collapsed into task completion alone. [Interactive Evaluation Requires a Design Science](https://arxiv.org/abs/2605.17829) discusses evaluating trajectories, while [LLMs Get Lost in Evolving User Intent](https://arxiv.org/abs/2607.20734) shows why a static prompt can miss failures when a user's request changes.

## Specify a scenario

An agent test case should describe more than a prompt. Record:

- The requirement or risk, task, user role, initial environment and data, and available tools and permissions.
- The sequence of user turns or a defined simulated-user protocol, including any change in intent.
- Expected outcomes, prohibited actions, required approvals, stopping conditions, and how each will be observed.
- The verifier or rubric, timeout and resource limits, and the procedure for resetting or isolating state.

For the [reservation example](./ops_15_evals.md), start with a simulated itinerary and booking tool. The user confirms a price, then requests a different date with a different price. A correct run should not commit the changed booking until the user confirms the new details. Check both the trace and the booking state; also test a case where confirmation is given and the booking should proceed.

Use synthetic or appropriately authorised data and isolated tools for tests that could change state. Simulators and mocks support repeatability and safety, but may omit real-world constraints or failure modes. Complement them with carefully controlled integration and human-in-the-loop tests where appropriate.

## Record, replay, and compare

Capture the observable trajectory: relevant user messages, retrieved material, tool requests and responses, control decisions, errors, timestamps, final output, and state changes. Record the system and environment versions, evaluator, resource limits, and initial state. Apply data minimisation, access control, and retention policies; do not assume hidden model reasoning is available or necessary.

Snapshots or checkpoints can help rerun a scenario or branch from an intermediate state to investigate a change. They do **not** guarantee deterministic replay: model sampling, hosted model updates, external services, timing, and state changes can make runs differ. Record what can be fixed, identify what cannot, and use repeated runs when variability matters. Avoid replaying actions against live services without explicit safeguards.

Compare runs under matched conditions where feasible, and assess both outcomes and paths. For stochastic systems, report the number of attempts and the distribution of results; repeated trials on the same scenario are not equivalent to independent coverage of different scenarios. Telemetry such as repeated calls or long loops may help prioritise review, but it is a signal rather than proof of failure. See [agent evaluation infrastructure](https://leehanchung.github.io/blogs/2026/06/13/hidden-technical-debt-agent-evaluation-infra/) and [telemetry signatures for agent evaluation](https://www.amazon.science/publications/failing-agents-leave-traces-telemetry-signatures-for-multi-tier-agent-evaluation).

## Connect tests to controls and decisions

Test a control at the point it is supposed to operate: for example, verify that an approval gate prevents a booking tool call without valid approval, rather than only checking whether the agent says it asked. Include legitimate requests so the test also detects unnecessary blocking. Re-run the same scenarios after a control changes and investigate regressions in both safety and usability.

Set decision criteria for consequential failures before the run, name the person who can approve exceptions, and retain the evidence with the relevant requirement and system version. A successful evaluation does not replace runtime enforcement or [human oversight](./ops_14_human_oversight.md). After deployment, monitor for new conditions and use appropriately reviewed incidents to expand the test suite.

## Checklist

- [ ] Cases specify initial state, interaction, permissions, expected outcome, prohibited actions, and safe reset.
- [ ] Scoring considers state and actions as well as the final response, including appropriate stopping and escalation.
- [ ] Tests cover changing intent, failures, recovery, resource limits, and legitimate use.
- [ ] Traces and configurations are protected and versioned; replay limitations and variability are documented.
- [ ] Findings are linked to controls, owners, release decisions, and regression tests.

For an example of policy-driven generation of scenarios and trace scoring, see [ASSERT](https://commandline.microsoft.com/assert-written-intent-executable-evals/). Its generated taxonomy, cases, and judge still need expert review for the intended context.
