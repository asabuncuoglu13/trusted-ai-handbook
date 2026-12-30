# Extending AI Failure Modes: From Algorithm to Governance

A failure mode is the specific way a component, process, or system fails to perform its intended function. The ability to identify and mitigate both overt and subtle failure modes has enabled humanity to accomplish highly complex tasks, including safely landing on the moon, establishing global, intercontinental infrastructure, and delivering burgers and chips to our doors. As with any system, failures are inevitable when building, deploying, and interacting with AI agents. Unlike traditional software, which breaks with predictable error codes, AI agents fail in complex, emergent, and sometimes unexpected ways because of their autonomy and reliance on LLMs. Consequently, when architecting an AI-powered system, we must extend the traditional failure mode taxonomies originally developed for deterministic, rule-based software.

Implementing a structured failure mode taxonomy offers three primary operational benefits:

1. **Proactive Preventive Controls:** Design guardrails and architectural defences before deployment.  
2. **Runtime Detective Controls:** Establish real-time monitoring and observability tailored to specific failure vectors.  
3. **Structured Incident Analysis:** Create a standardised root-cause analysis framework to triage production incidents efficiently.

There is no universal "best" taxonomy. Every framework reflects an organisation's structure, culture, and technical maturity. When designing a taxonomy across multiple stakeholders, you will naturally receive varied perspectives on how hierarchies should be presented. Similarly, academic papers on failure modes reflect the authors' specific domains and hands-on experiences with the technology.

AI failures rarely exist in isolation; they are typically part of a chain reaction. Effective AI governance requires identifying failure modes and establishing efficient mechanisms to mobilise the right resources to prevent failures throughout the system's lifecycle. For responsible AI practitioners, the essential next step is to translate and extend these failure modes through a systems-thinking perspective. This involves moving beyond model-centric errors to identifying, quantifying, and managing failures that emerge across the entire use-case adoption lifecycle, particularly those involving organisational structure and governance.

We can categorise the sources of failure into three distinct but interconnected levels of abstraction: *system-level*, *operational (process)-level*, and *governance-level*.

### Functional Failure Modes

These failures are rooted in the static, version-controlled components of the AI system and often reflect a failure to meet the initial design requirements. For example, Heim et al.'s taxonomy [^heim25] provides a solid starting point for understanding functional AI system failures by focusing on technical failure modes, primarily those rooted in reliability and robustness.

```{margin}
It is easy to focus on controls that can be measured against system-level specifications. Yet [Anthropic's postmortem of three recent issues](https://www.anthropic.com/engineering/a-postmortem-of-three-recent-issues) shows how infrastructure bugs and a compiler miscompilation can degrade model outputs. Similar issues surface in deep-learning framework repositories, and Thinking Machines has recently focused on this area too. We need pathways to connect low-level reliability evidence to high-level governance mechanisms.
```

| Static Components (Objects) | Description |
| :---- | :---- |
| **Data**  | Failure due to data quality (“garbage in, garbage out”), poor labelling, or unaddressed historical bias |
| **Model Architecture** | Selecting an architecture unsuitable for the problem domain |
| **Technical Stack** | Broken dependencies, incompatible libraries, or version instability |
| **Requirements** | Misalignment with operational conditions |


For example, the following diagram maps potential failure modes directly to functional and non-functional requirements, making it highly useful during requirements planning and testing. It categorises failures by technical dimensions such as:

* **Reliability:** Managing hallucinations, non-deterministic reasoning loops, and state desynchronisation.  
* **Safety:** Preventing reward gaming, goal drift, and unintended agent behaviour.  
* **Security:** Guarding against prompt injection, data exfiltration, and unauthorised tool access.  
* **Human factors:** Misconfigured human-in-the-loop processes and design errors

![alt text](../img/org_05_failure_modes/image-1.png)

### Operational Failure Modes

These failures result from flaws in the *dynamic processes* within the AI System Development Lifecycle (SDLC). Unlike static components, these are difficult to capture in a single version-controlled snapshot: they evolve over time and often become apparent only in production.

| Dynamic Processes | Description |
| :---- | :----  |
| **Requirements Analysis** | The initial analysis misses a critical, application-specific edge case.|
| **Testing & Evaluation** | The metrics used to assess performance are incomplete, or the test data does not adequately cover diverse scenarios.|
| **Monitoring** | Failure to capture and alert on model drift or data drift in real time. |
| **Risk Assessment** | The process fails to correctly map a technical failure (e.g., poor robustness) to a severe business or ethical risk. |

A key driver of operational failure is drift, in which real-world conditions diverge from the characteristics represented during training. For instance, a model may become obsolete as user behaviour changes over time—a continuous challenge that no single design choice can solve. Often, the root cause of an operational failure points directly to a higher-level lapse in governance.

For example, operational-level failures can be illustrated as follows:

![alt text](../img/org_05_failure_modes/image-2.png)

### Governance Failure Modes

Governance failure modes represent the highest level of abstraction and encompass organisational structure, ethical decisions, and oversight mechanisms. These failures often create the conditions for functional and operational issues to persist or escalate.

The difficulty of assigning accountability for complex AI behaviour necessitates a robust governance framework. The most catastrophic AI failures are not bugs in the code; they are aggregated flaws in design, failures in operational processes, and a lack of sound organisational oversight.

In the design phase, these failure modes are directly linked to the *trust* stakeholders place in the system: end users trust the output, managers trust its stability, and developers trust the process. A design failure in requirements analysis can cascade, making it impossible to meet operational conditions later.

### Formalisation and Quantification of Failure Modes

Building on the paper's formalisation and quantification of failure modes, we can extend that approach to governance. In the multi-stakeholder world of AI governance—where Risk and Compliance teams must communicate with ML, AI, and Data teams—quantifiable metrics can serve as a shared language.

If we adopt the paper’s formalism, a governance failure occurs when a governance metric exceeds an acceptable policy threshold:

$$
\text{Failure Condition} \equiv \text{Metric}_{\text{Governance}}(x) > \delta
$$

Here, $\text{Metric}_{\text{Governance}}(x)$ is a measured result of the governance process (for example, documentation completeness or response time), and $\delta$ is the acceptable threshold set during governance setup.

#### Example 1: Inaccurate Risk Quantification

$$
\text{RiskPredictionOffset} = \frac{1}{N} \sum_{i=1}^{N} (L_i - O_i)^2
$$

where:

* $N$: total number of identified high-severity risks
* $L_i$: the likelihood (0–1) assigned to Risk $i$ during planning
* $O_i$: the observed outcome (1 if Risk $i$ occurred, 0 otherwise)
* Lower scores indicate better calibration between predicted and observed risks.

This governance failure occurs when a project owner or developer inaccurately scores the likelihood or severity of a regulatory, reputational, or financial risk during the initial assessment, often because of limited communication or differing interpretations between Risk and Technical teams.

This failure mode is common across engineering projects but is especially relevant to AI, where risks are often novel and expertise is distributed. The objective is to assess the **calibration** of the initial risk assessment process—that is, how well predicted likelihoods align with actual outcomes.

#### Example 2: Delayed Risk Escalation

$$
\text{GovernanceLag} = T_{\text{alert resolution}} - T_{\text{alert detection}}
$$

A governance failure occurs when a model's risk alert is not escalated in time because ownership and communication protocols are unclear.

Failure happens when:

$$
\text{GovernanceLag} > \delta_{\text{response}}
$$

Here, $\delta_{\text{response}}$ can be the maximum acceptable response time based on risk criticality—for example, 48 hours for Tier 1 risks.

During production monitoring, the AI system detects early warning signals, such as drift in fairness or performance metrics. However, the escalation process between the ML team and the Risk Committee is ambiguous. As a result, the issue remains unaddressed until a compliance breach or reputational impact occurs.

### Two Main Goals: Meaningful and Representative

After any metric creation exercise, two key questions arise:

1. Is the metric meaningful: does it measure something that truly reflects governance performance?
2. Is it representative: does it capture the right thresholds or ranges to drive useful action?

Across both examples, we see that these metrics serve a similar purpose: they promote accountability by forcing clearer justification of decisions (e.g., likelihood scores, escalation timing) and directly link governance processes to operational outcomes. The metrics are interpretable, actionable, and capable of highlighting where governance mechanisms are weak or slow.

Thresholds should align with the organisation's risk appetite and historical incident data and may be tiered by criticality—for instance, setting stricter thresholds for Tier 1 (critical) risks than for lower-tier risks.

### **Final Remark**

Although these metrics are imperfect, they highlight key governance challenges such as inaccurate risk scoring or delays in communication. We should use these metrics to identify potential issues rather than treat them as end goals.

Formalising and quantifying failure modes is challenging for most organisations because it requires skills, time, and cross-functional coordination. It is therefore an advanced step for many companies. However, exploring potential failure modes and developing preliminary definitions as a thought exercise can help teams identify weaknesses in their governance processes and strengthen their systems. Often, the act of defining these metrics—linking risk, development, and monitoring—is more valuable than the metrics themselves.


### **Examples of Governance Failure Modes**

The following are potential governance failure modes identified while developing this article. A good next step might be to create a shared database.

| Lifecycle Stage | Governance Failure Mode | Potential Root Cause |
| :----- | :----- | :----- |
| **Requirements & Design** | Misaligned Failure Thresholds | The Risk Team’s application-dependent failure threshold ($\delta$) for critical subpopulations is not translated into a model-level requirement, or the Developer assumes a lower, average threshold.|
| **Development & Testing** | Latent Robustness Failure (Undocumented ODD) | The Developer discovers a specific Out-of-Distribution (OOD) condition that causes model failure but fails to document it for the Risk Team’s Operational Design Domain (ODD) approval. |
| **Monitoring & Operations** | Alert Inaction Due to Interpretation Gap | The monitoring system flags a drift using an advanced ML metric (e.g., epistemic uncertainty), but the Risk Team does not understand its practical meaning, leading to alert fatigue and delayed remediation. |
| **Documentation & Hand-Off** | Unvalidated Surrogate Explanations | The Developer provides model explanations (e.g., SHAP, LIME) for audit but fails to communicate the fidelity of the local explanation method, leading to decisions based on misleading outputs. |

As seen here, most governance failure modes stem from not enabling the right channels to share information.

[^heim25]: Heim, Eric, Oren Wright, and David Shriver. "A guide to failure in machine learning: reliability and robustness from foundations to practice." arXiv preprint [arXiv:2503.00563](https://arxiv.org/abs/2503.00563) (2025).

# Useful Resources

When navigating this space, I frequently rely on the following foundational research and industry frameworks:

- Of course, NASA’s SE Handbook: SW Failure Modes and Effect Analysis (This gives the fundamentals. I always check aviation, energy, and any other critical infrastructure guidelines when it comes to failure modes. They invest a lot in identifying failure modes and analysing them effectively!)
- Why do multi-agent LLM systems fail? (https://arxiv.org/abs/2503.13657)
- A guide to failure in machine learning: reliability and robustness from foundations to practice (https://arxiv.org/abs/2503.00563) 
- Taxonomy of failure mode in agentic AI systems ([Microsoft Whitepaper Link](https://cdn-dynmedia-1.microsoft.com/is/content/microsoftcorp/microsoft/final/en-us/microsoft-brand/documents/Taxonomy-of-Failure-Mode-in-Agentic-AI-Systems-Whitepaper.pdf))
- Dissecting bug triggers and failure modes in modern agentic frameworks (https://arxiv.org/abs/2604.08906)
- Failures and Fault Modes in AI Engineering: <https://arxiv.org/html/2407.00125v1>
