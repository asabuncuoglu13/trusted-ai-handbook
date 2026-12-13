
https://catless.ncl.ac.uk/Risks/ -- risks register


# How AI Risks Differ from Traditional Software Risks

> The key source: NIST AI RMF (NIST.SP.2400-101), but risk factors should have their individual references. (Let's also link them with failure modes.)

## Overview

In previous sections, we introduced how we can benefit from [software engineering](./org_01_learning_from_se.md), [UbiComp](./org_02_trust_in_ubicomp.md), and other disciplines. However, the risks of AI systems  extend beyond traditional information systems. Hence, we introduce new techniques, models, and processes. AI systems offer potential benefits, but they can also introduce risks that are not always present in traditional software.

A useful starting point is to identify the context in which an AI system will be used. Its deployment context, intended purpose, affected stakeholders, and uncertainty determine acceptable risk and guide risk-management decisions. For example, a pre-trained model may reveal useful patterns in data, yet it may produce inaccurate results if the training data is incomplete or distorted.

## AI-specific risk characteristics

- **Scale and complexity:** AI systems can be substantially more complex than traditional applications and may contain billions or trillions of decision points.
- **Data representativeness:** Training data may not accurately or appropriately represent the deployment context or intended use.
- **Context and environmental change:** Learned patterns and system behavior may become outdated or less effective as conditions change.
- **Probabilistic behavior:** Machine-learning outputs may be uncertain, inconsistent, difficult to reproduce, or highly variable.
- **Emergent and unpredictable failures:** Failure modes, especially in large-scale models, may be difficult to anticipate.
- **Privacy exposure:** Broad data aggregation may increase privacy and data-protection risks.
- **Opacity:** Limited interpretability or observability can make debugging, reproduction, and impact assessment harder.

## Risks requiring further analysis

- [ ] Risks specific to generative AI systems.
- [ ] Risks specific to agentic AI systems.
- [ ] Model and system attacks, including:
  - [ ] Evasion
  - [ ] Model extraction
  - [ ] Membership inference
  - [ ] Availability attacks
  - [ ] Other machine-learning attacks
- [ ] Expanded or complex attack surfaces, including risks enabled by AI systems.
- [ ] Risks from third-party AI technologies.
- [ ] Risks from transfer learning.
- [ ] Risks from off-label use or operation outside organizational controls.
- [ ] [Add another emerging AI risk]

## Risk management techniques

### Existing techniques applicable to AI systems

Here, I don't want to deep dive into management techniques. Let's just give a summary of existing frameworks. And it will be NIST RMF.  

- [ ] Map and document system purpose, context, stakeholders, and intended use.
- [ ] Apply established cybersecurity and privacy standards and controls.
- [ ] Assess data quality, representativeness, provenance, and suitability.
- [ ] Measure uncertainty, variance, reproducibility, and model performance.
- [ ] Monitor performance and impacts under changing conditions.
- [ ] Use testing, incident response, audit, and governance practices.
- [ ] [Add a relevant risk management technique]

### AI-specific techniques to develop

We can give a few examples.

- [ ] [Technique for complex or large-scale systems]
- [ ] [Technique for generative systems]
- [ ] [Technique for agentic systems]
- [ ] [Technique for model attacks]
- [ ] [Technique for third-party or transfer-learning risks]
- [ ] [Add another AI-specific technique]

## Open questions

- [ ] How does the risk differ across the AI system lifecycle?
- [ ] Which stakeholders are exposed to the risk?
- [ ] What evidence is needed to demonstrate effective risk treatment?
- [ ] [Add an open question]


