# An Analysis of Frontier Safety Framework(s)

This paper started as a learning exercise, and turned into an analysis of how the frontier safety frameworks could improve. 

A frontier safety framework is a developer's published policy for deciding, on the basis of measured capabilities, whether and under what safeguards a highly capable AI model may be developed, deployed and kept secure. 

> The publication of safety frameworks coincided with commitments made at international AI safety summits. For example, Google published v1.0 four days before the Seoul summit and v2.0 about a week before the Paris summit.

I'll not make a detailed analysis of all available frameworks. So, I selected Google DeepMind's FSF. Their framework describes four core components: 
* Identifying capability levels at which a model, absent additional mitigation, could pose severe risk,
* Protocols to detect when those levels are reached across the model's lifecycle
* Mitigation plans prepared in advance, 
* Where appropriate, involvement of external parties.

The risk domains typically include assistance with chemical, biological, radiological and nuclear (CBRN) weapons, offensive cyber operations, and ML research and development (ML R\&D) capabilities that could accelerate AI progress or weaken human control. For each domain, there is a capability threshold. This threshold specifies evaluations that estimate how close a model is to that threshold, and states what must hold before the developer proceeds once the threshold is reached. The vocabulary differs between developers: Google uses Critical Capability Levels (CCLs), Anthropic ties thresholds to AI Safety Levels (ASLs), and OpenAI distinguishes High and Critical capability.

These frameworks also has terms that we might not yet include in this handbook:
- An *early warning evaluation* measures a model's proximity to a threshold. 
- An *alert threshold* is set short of the capability threshold so that a model approaching it can be flagged before the next evaluation round. 
- *Safeguards* fall into two groups: *security mitigations*, which protect model weights from theft or unauthorised modification, and *deployment mitigations*, which limit misuse or misaligned behaviour when the model is in use. 
- A *safety case* is a structured argument, supported by evidence, that the risk from a deployment is acceptably low. 
- *Residual risk* is the risk that remains after safeguards are applied.

When a new frontier AI model is published, it is not easy reliably predicting the dangerous capabilities from its training inputs. So the frameworks anchor decisions to measured evidence. Because evaluation happens at discrete points while capability improves continuously, frameworks also add margin through alert thresholds, and they require reassessment when a model changes materially.

## Google DeepMind's FSF in depth

Let's see how the framework transformed from its first version to the latest 3.1.

### Version 1.0 (17 May 2024)

The first version was explicitly exploratory and planned for implementation by early 2025. It defined seven CCLs across four domains. Autonomy had one CCL: a model able to acquire resources and run copies of itself on rented hardware. Biosecurity had two, covering enablement of a non-expert to develop known biothreats and enablement of an expert to develop novel ones. Cybersecurity had two, covering automation of opportunistic attacks on weakly defended organisations and enablement of an amateur to carry out severe attacks on targets such as critical national infrastructure. ML R\&D had two: a model that could roughly triple the pace of algorithmic progress at a leading lab, and one that could fully automate the AI R\&D pipeline at a fraction of human labour costs.

Evaluation was triggered by scale. Google aimed to evaluate every sixfold increase in effective compute and every three months of fine-tuning progress, and designed early warning evaluations to be passed well before the model was that far from a CCL, which gave the safety margin a concrete size. Mitigations were organised on two ladders: Security Levels 0 to 4, roughly aligned with RAND levels 3 to 5 at the upper rungs, and Deployment Levels 0 to 3, where Level 2 required a safety case validated by red-teaming and Level 3, prevention of access, was described as an open research problem. If mitigations were not ready when a model reached evaluation thresholds, Google would hold deployment or development.

The first version left several things undone, and its own future-work section said so. It did not map CCLs to mitigation levels. It had no governance or disclosure provisions and said only that it was exploring how to alert authorities and involve independent third parties. It did not cover chemical, radiological or nuclear risks, or misalignment, and it listed capability elicitation as work in progress.

### Version 2.0 (4 February 2025)

Version 2.0 executed most of that future-work list. It folded chemical, radiological and nuclear risks into a single CBRN domain, added an exploratory deceptive-alignment section, and mapped every CCL to a recommended security level using RAND's framework directly: level 2 for CBRN and cyber, level 3 for ML R\&D acceleration, and level 4 for ML R\&D automation, with the explicit caveat that level 4 must be adopted by the field as a whole. The bespoke security and deployment ladders were replaced by a single deployment process: iterate on safeguards with an accompanying safety case, obtain governance approval before general availability, and update the case after deployment. The document gives its rationale in a footnote: that process extends naturally to cases that would have required prevention of access, so it was worth applying to all CCLs.

Autonomy was removed as a domain. The footnote explains that most of its advanced risk is now covered by the misalignment section and that, for misuse, security at level 2 would suffice. Several thresholds gained numeric anchors, such as a doubling of AI progress relative to 2020 to 2024 rates and a cost reduction of an order of magnitude against a 2024 baseline. Alert thresholds replaced "pass" conditions, external evaluators were allowed, and a governance paragraph named three internal councils. The document added disclosure to government authorities at a CCL, and a two-part safety case for misalignment: an inability argument, and an argument that automated monitoring validated by a control evaluation catches malicious behaviour.

Version 2.0 also states that the safety of frontier AI systems is a global public good, a statement absent from v1.0. It added that adoption of the protocols "may depend" on whether other organisations adopt similar ones.

The v1.0 elements that disappeared are worth noting. The compute-based cadence was dropped without a numeric replacement. Deployment Level 3 was removed. The bio-expert and autonomy CCLs were removed, and only the autonomy removal comes with an explanation.

### Version 3.0 (22 September 2025)

Version 3.0 added a harmful manipulation CCL, marked exploratory, with a stated rationale that the lower velocity of such harms and the viability of social defences count against costly security measures. Misalignment was reframed around the risk that general-purpose agents become difficult to control. Google's own blog says the update covers scenarios where a misaligned model interferes with operators' ability to direct, modify or shut down its operation, and it credits collaboration with experts and lessons from implementation as inputs. Press coverage connected the update to contemporaneous research on shutdown resistance in language models, although that study was not conducted at DeepMind and Google did not attribute the change to it.

The structure gained a consolidated summary of risk acceptance criteria, which for each class of CCL states the conditions under which residual risk is acceptable. Deployment mitigations for ML R\&D now covered large-scale internal deployment, since misalignment risk can arise inside the company. The document acknowledges that others may invest more effort in eliciting capabilities than Google invests in assessing risk, and for ML R\&D it allows Google's own measured progress in accelerating research to serve as evidence of proximity to a threshold. Risk assessment became event-driven: a further assessment follows when a new version shows meaningful new capabilities or material performance increases, triggered by capability evaluations after pre-training or post-training runs.

Several elements changed in ways that matter. The cyber autonomy CCL disappeared with no stated reason. Thresholds were rewritten from capability descriptions with numeric anchors to harm-framed language, for example "additional expected harm at severe scale" in "reference scenarios". The control-evaluation structure for misalignment was not carried forward. The explicit sentence allowing a hold on deployment or development, present in v1.0 and v2.0, no longer appears. The v2.0 statement that Google's adoption of the protocols may depend on others was removed, which strengthens the commitment on paper. At the same time, deployment risk assessment gained peer-relative factors: whether other models are similarly capable with weaker mitigations, which lowers the marginal risk of release. The acceptance criteria also allow security below the recommended level if it matches that applied to comparable models or if open release is judged beneficial. The v3.0 text on updates refers to managing "systemic risk", which is the EU AI Act's terminology; I infer from this that the EU's general-purpose AI obligations influenced the document, but Google does not say so.

### Version 3.1 (17 April 2026)

Tracked Capability Levels were introduced for CBRN risk and for misalignment, to capture significant but not severe harm at lower capability. The exploratory misalignment domain was merged with ML R\&D, and the Stealth and Situational Awareness TCL gained a mitigation and acceptance process where the earlier version had none. Security Level 2+ became the recommendation for the CBRN, cyber and harmful manipulation CCLs, adding measures against insiders and well-resourced non-state actors: dedicated insider-risk teams, personnel checks, review of training data for tampering, sandboxed handling of untrusted inputs, advanced red-teaming and 24/7 incident response. The document describes a five-step risk management process (identification, inherent risk assessment, mitigation, residual risk assessment, acceptance), introduces material capability change assessments as a gate for new versions, describes the internal governance structure, adds post-market monitoring and incident learning, and adds a glossary.

It also relaxed some provisions. Safety cases are required only where a CCL is reached. A critical capability assessment may be skipped for low-risk external deployments, such as a small number of trusted testers, if governance accepts the residual risk. The test for high-risk internal deployment is defined by use (for example, building security infrastructure or automating ML R\&D) and no longer by scale. The highest misalignment level in v3.0, in which instrumental reasoning is not monitorable, does not appear. TCL acceptance can rely on an argument that the model is very unlikely to have the propensities required for harm.

The surrounding context points towards statutory compliance: v3.1 adds material that SB 53-style frameworks are expected to contain, including governance description, incident learning and a defined risk process, uses "post-market monitoring" language familiar from EU regulation, and Anthropic's SB 53 compliance framework among the reference documents.

### **4.5 Evolution across versions**

The threshold inventory shows what each version defined.

| Threshold | v1.0 | v2.0 | v3.0 | v3.1 |
| ----- | ----- | ----- | ----- | ----- |
| Autonomy / self-replication | CCL | Removed | None | None |
| Bio/CBRN, non-expert uplift | CCL | Merged into CBRN uplift 1 | CBRN uplift 1 (low-to-medium resourced actors) | Same, plus CBRN TCL |
| Bio, expert/novel agents | CCL | None | None | None |
| Cyber autonomy | CCL | CCL | None | None |
| Cyber uplift | CCL (amateur enabled) | CCL (about 10× cost reduction) | CCL (harm-framed) | Same, SL2+ |
| ML R\&D acceleration | About 3× algorithmic progress | About 2× vs 2020–24 rates | "Substantially accelerating" | Same |
| ML R\&D automation | Full automation at fraction of labour cost | Competitive cost vs humans with AI tools | Any Google research team, comparable all-in cost | Same |
| Harmful manipulation | None | None | CCL (exploratory) | CCL (exploratory) |
| Instrumental reasoning L1 | None | CCL (exploratory) | CCL (illustrative, no acceptance criteria) | TCL, with acceptance process |
| Instrumental reasoning L2 | None | CCL ("future work") | CCL ("future work") | None |

The process mechanics changed as follows.

|  | v1.0 | v2.0 | v3.0 | v3.1 |
| ----- | ----- | ----- | ----- | ----- |
| Evaluation trigger | Compute multiples and fine-tuning time | Regular, plus exceptional jumps; alert thresholds | After training runs; reassess on material change | Material capability change assessments gate full assessments |
| Security scale | Own 0–4 scale, unmapped to CCLs | RAND SL2/3/4 per CCL | Same | SL2+ for misuse CCLs |
| Deployment gate | Levels 0–3 | Single safety-case process | Same, plus large-scale internal ML R\&D deployment | Residual risk assessment; safety case at CCLs only; high-risk internal deployment defined by use |
| Explicit hold language | Yes | Yes | No | No |
| Governance | None | Three named councils | "Corporate governance bodies" | Structure described, no bodies named |
| Peer-relative reasoning | None | Security caveat; adoption "may depend" on the field | In deployment and security acceptance tests | Same, explicit in acceptance tests |

Between the versions, we observe:
1. The process improved with each version while explicit commitments loosened: alert thresholds, residual risk assessment, TCLs and a defined governance description were added, while hold language, numeric triggers, numeric threshold anchors and named governance bodies were dropped. 
2. Thresholds moved from descriptions of capability with numeric anchors towards framings in terms of expected harm in reference scenarios. This follows the principle that thresholds should derive from threat pathways, but it makes them harder to test unless the scenarios are published. 
3. Flexibility moved from caveat paragraphs into the acceptance tests themselves, so that exceptions (peer equivalence, open-release benefits, propensity arguments) are now part of the definition of "acceptable". 
4. The document grew towards a shared template with the other developers, with intermediate tiers, residual risk assessment and periodic reporting.

### The framework in practice

Google publishes per-model FSF reports and summarises their results in model cards. Reporting on the Gemini 3 release indicates that the cyber alert threshold had already been crossed by Gemini 2.5 Pro, and the Gemini 3.1 Pro model card says the model reached the cyber alert threshold while the CCL was not reached and mitigations were deployed. The model cards state the buffer logic: a model that does not reach an alert threshold implies that models developed before the next evaluation cycle will not reach the CCL.

Google also reuses evaluations across models by dominance reasoning. The Gemini 3.8 Flash card says that, because the model has no meaningful new capabilities over Gemini 3.7 Flash, the earlier results apply. Another Flash card relies on Gemini 3.1 Pro as the more capable model. This is efficient and consistent with the material capability change design, and it assumes that capability ordering holds across every risk domain, which specialised or fine-tuned derivatives might violate.

## Limitations

**Thresholds are hard to test.** The framework itself acknowledges that assessments will often involve some subjective analysis. In v3.x the thresholds are expressed as expected harm in reference scenarios that are not published, and the numeric anchors present in v2.0 have been removed. Without published scenarios or pre-registered scoring, a statement that a model has not reached a CCL cannot be independently checked.

**Coverage has narrowed without explanation.** Four items present in earlier versions are absent from v3.1: the bio-expert CCL, the cyber autonomy CCL, the autonomy CCL and the second instrumental-reasoning level. Only the autonomy removal has a stated reason. OpenAI's Critical cyber threshold centres on a model independently identifying and carrying out attacks against well-protected systems, which is the capability that Google's removed cyber autonomy CCL targeted. The v3.1 cyber rationale also argues that automated cyber defence and social adaptation reduce the case for higher security, an assumption that predates, and has not been tested against, the incidents reported in July and August 2026\.

**Evaluation validity and infrastructure.** Evaluations give lower bounds on capability, and the framework seeks to address elicitation by using scaffolding and inference compute. It does not specify an elicitation budget, a procedure for detecting deliberate underperformance, or an independent check of evaluation quality. It also contains no requirement on the containment of evaluation environments. The nearest provision is the SL2+ measure of processing untrusted inputs in sandboxes, which concerns attacks from outside. The reported Hugging Face episode shows that the environment in which a model is tested can itself be where harm occurs.

**Flexible decision rules.** The acceptance tests allow lower security if it matches that of comparable models or if open release is judged beneficial, allow deployment mitigations to be judged by reference to peers, allow alert thresholds to be raised when risk is assessed as acceptable, allow a TCL to be accepted on a propensity argument, and allow the critical capability assessment to be waived for low-risk external deployments. Each exception is individually defensible. Together they make "acceptable" a determination by the developer's governance function against criteria that the developer can adjust.

**No explicit stop provision.** Hold language present in v1.0 and v2.0 does not appear in v3.0 or v3.1. The acceptance criteria still condition deployment on mitigations, but they state that deployment mitigations are required only for external and high-risk internal deployment, not for further development. Anthropic's equivalent change was announced and explained; Google's is visible only by comparing versions.

**Weak governance transparency.** v3.1 describes legal, compliance and safety reviews with escalation, without naming decision-makers, defining a quorum, or giving anyone a veto. The annual review of the framework and of adherence is internal. v2.0 named three councils; later versions do not.

**The public-good principle has little operational content.** The framework says the safety and security of frontier models is a global public good and that some mitigations are effective only if applied across the field. The operational counterpart is discretionary: disclosure to governments "where appropriate" and only when a CCL poses unmitigated material risk; sharing with other organisations that Google "may consider"; external experts "as needed"; and annual review that draws on industry forums as an inbound source. There is no commitment to publish artefacts, no clock, no named recipient, and no disclosure at TCL or alert-threshold level. The peer-relative acceptance tests also make Google's obligations depend on other developers' behaviour, yet nothing in the framework allows Google to verify that behaviour. Unlike Anthropic's v3.0, it does not state which mitigations Google applies unconditionally.

**Misalignment provisions rest on monitorability.** The mitigation for the Stealth and Situational Awareness TCL is chain-of-thought monitoring, which works while the monitored reasoning is informative. The control-evaluation procedure that v2.0 described for testing such monitoring is no longer in the text, and the level at which monitoring fails has been removed.

**Reuse of evaluations across models.** The dominance reasoning in the model cards relies on a definition of "same model" based on the foundational training run and on judgement about when a change is "material", neither of which has a numeric test.

## Suggested improvements

The proposals below address the limitations above. The central proposal pairs tiered disclosure with shared verification infrastructure, since disclosure delivers value quickly and verification infrastructure makes conditional commitments enforceable.

**Tiered disclosure with clocks.** The framework should define who receives what and when. Per-model FSF reports, which Google already publishes, should be a framework commitment. Crossing an alert threshold or reaching a TCL should trigger notification to a named authority within a fixed number of days, with evaluation design shared under confidentiality. Reaching a CCL should add the residual risk assessment and a summary of the safety case. Incidents should be reported against a common taxonomy with their own clock. Statutory reporting deadlines already exist in some jurisdictions, and the framework's clocks should be at least as strict as the law. Committing to these in the framework text makes them subject to the same enforcement logic that SB 53 applies to published frameworks.

**Shared verification infrastructure.** Developers, the Frontier Model Forum and national AI safety institutes could pool third-party evaluator capacity, publish common evaluation protocols, and accredit assessors who attest security levels against a RAND-style scale. Once attestations exist, peer-relative clauses can be limited to attested facts, so that "comparable models with weaker security" is a checkable statement. Attestation also lets the framework draw the line Anthropic's v3.0 draws: a unilateral floor, plus conditional commitments whose trigger is an attested event with a sunset, so that a lowered requirement lapses unless the condition persists.

**Threshold specification.** Google should publish reference scenarios, or at least pre-registered evaluation suites with scoring and decision rules, and restore the numeric anchors that v2.0 contained. Alert thresholds should be set from evaluation uncertainty and release cadence. A scale-based or time-based reassessment cadence, as v1.0 had, should supplement event-driven assessment so that rapid change between releases is not missed.

**Evaluation integrity.** The framework should treat evaluation environments as a security boundary: containment requirements, egress control, monitoring with a stated maximum detection latency, and canary credentials that signal an escape attempt. Independent parties should periodically re-run a sample of evaluations, test the elicitation effort, and check for deliberate underperformance. OpenAI's reported move to alerting within 30 minutes provides a reference point for a latency target.

**Separation of measurement from decision.** Anthropic's reasoning that costly consequences give developers an incentive not to declare thresholds reached applies equally to Google. An independent party should make the capability determination, with the developer retaining the decision about what follows. This removes the incentive without forcing a halt, though it depends on assessor capacity that the shared infrastructure above would create.

**Restore explicit stop semantics and governance specificity.** The framework should say what happens when mitigations are not ready: whether development, deployment or both are held, who may order it, and who may lift it. It should name the decision-making body, state its composition and quorum, and give at least one member independence from product responsibility. Framework revisions should publish a redline and a rationale for each removed element, so that readers do not need to compare versions by hand.

**Restore or justify removed coverage.** Where a CCL has been removed (bio-expert, cyber autonomy, the highest misalignment level), the changelog should say why. If a risk is covered elsewhere, the document should point to where. For misalignment, v2.0's control-evaluation commitment should return, together with a statement of what the developer will do if monitoring ceases to be informative.

**Operational mechanics for development teams.** Release gates can be expressed as policy that machines check. Each candidate release would carry an evidence bundle containing evaluation results against thresholds, alert-threshold status, material-change assessment, safety case where required, security attestation and governance sign-offs. A release should fail closed when any element is missing. Named roles, service-level targets for detection and notification, and a versioned policy repository reduce the interpretive load on teams and make adherence auditable, which also serves the annual adherence assessment the framework already requires.