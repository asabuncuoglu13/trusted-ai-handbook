---
title: "Red teaming"
---

# Red teaming AI systems

Red teaming is a structured effort to challenge a system and the assumptions around it from perspectives that routine testing may miss. In AI, this can include adversarial interactions, misuse scenarios, discriminatory outcomes, privacy and security risks, and failures of operational controls. The goal is to find actionable weaknesses and improve the system—not to claim that an exercise has proved it safe.

Red teaming complements, but does not replace, representative evaluation, security testing, user research, and ongoing [monitoring](../observe/obs_02_monitoring.md). It is especially useful when the system has significant potential impact, broad access to data or tools, or failure modes that are difficult to anticipate in advance.

## Plan an exercise

1. **Define the objective and scope.** Identify the system version, deployment context, assets, users, anticipated harms, and the claims or controls to challenge. Agree which components and environments are in scope.
2. **Establish authority and boundaries.** Obtain written authorisation, define permitted techniques, test accounts and data, time and resource limits, escalation contacts, and stop conditions. Use isolated environments and synthetic data where possible. Do not access unrelated systems or expose real people to unnecessary harm.
3. **Assemble relevant perspectives.** Include technical, domain, security, policy, and affected-community expertise as appropriate. Independent reviewers can question assumptions that internal teams take for granted. Provide training and support, including for participants reviewing distressing material.
4. **Prepare a response plan.** Agree how to report and triage findings, protect sensitive information, contact owners, remediate issues, and communicate limitations. Allocate time and resources to fixing findings before the exercise starts.

The [Data & Society policy brief on red teaming](https://datasociety.net/research-library/ai-red-teaming-is-not-a-one-stop-solution-to-ai-harms-recommendations-for-using-red-teaming-for-ai-accountability/) discusses its limitations and the need for broader accountability. A one-day event or a collection of prompts is not a complete assurance programme.

## Explore scenarios, not only prompts

Use the system's requirements and threat model to build scenarios across its full workflow. Examples include:

- **Unexpected or adversarial inputs:** Can the system maintain its intended boundaries when content conflicts with its instructions or the user changes the task?
- **Fairness and accessibility:** Do different user groups, languages, or accessibility needs encounter systematically different treatment or opportunities to appeal?
- **Privacy and security:** Can a workflow expose information or perform an action outside the requester's authority? Test with authorised accounts and non-sensitive data.
- **Misuse and downstream effects:** How might an output be misinterpreted, acted on without review, or combined with other systems to cause harm?
- **Control and recovery:** Do approval gates, permissions, rate limits, handoffs, and incident procedures work when dependencies fail or a workflow becomes uncertain?

Record the initial conditions, actions, observed output and state, affected control, and reproducible evidence where permitted. Distinguish a demonstrated failure from a hypothesis or a limitation of the test environment. Include benign and authorised tasks to detect controls that block legitimate users.

## Triage, remediate, and retest

Assess findings with the people responsible for the system and the relevant domain. Consider the potential impact, affected population, conditions required, and confidence in the evidence; do not rank findings only by how frequently a prompt succeeds. Capture disagreement and uncertainty.

Assign an owner and a disposition to each finding: remediate, restrict use, investigate further, or accept residual risk through the appropriate process. Protect sensitive reports and follow responsible disclosure agreements. Retest the original scenario after a change, add an appropriate regression case, and check for unintended effects on legitimate use. Summarise what was tested, by whom, when, under which constraints, and what remains unknown.

Red-team cases are deliberately selected to expose weaknesses; their failure rate should not be presented as a population-wide incident rate without a sampling design that supports that inference. A clean exercise is not evidence that no other failure exists.

## Tools and resources

Tool capabilities and maintenance change. Select tools based on the exercise's scope, data handling, and evaluator needs; validate their tests and scores before using results for decisions.

- [Inspect AI](https://github.com/UKGovernmentBEIS/inspect_ai) supports building and running model evaluations, including safety evaluations.
- [Giskard](https://github.com/Giskard-AI/giskard) provides tools for testing AI applications.
- [AI Verify](https://github.com/aiverify-foundation/aiverify) provides an AI governance testing framework.
- [LangTest](https://github.com/JohnSnowLabs/langtest) provides tests for language models.
- [AI safety demos](https://github.com/asabuncuoglu13/ai-safety-demos) contains example safety evaluation templates and red-teaming workflows.

## Checklist

- [ ] Scope, authorisation, safety boundaries, participant support, and escalation routes are agreed.
- [ ] The exercise covers relevant harms, users, system components, and legitimate use—not just model responses.
- [ ] Findings distinguish observations from hypotheses and record context, evidence, and uncertainty.
- [ ] Owners, remediation, retesting, and residual-risk decisions are documented.
- [ ] Results feed the wider [evaluation lifecycle](./ops_15_evals.md), monitoring, and assurance process.
