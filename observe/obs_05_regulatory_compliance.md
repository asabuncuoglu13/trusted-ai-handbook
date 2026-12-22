---
title: "Regulatory Compliance"
---

# Regulatory Compliance

This book focuses on engineering trustworthy AI: the practices that help teams build, evaluate, operate, and improve AI systems, and the governance, engineering, and compliance operations that enable those practices. It is not a guide to meeting any one law or regulation.

Regulation is still useful context. The EU AI Act and the UK's regulatory approach illustrate how legal and sector-specific obligations can shape AI development and operation. Considering approaches from different jurisdictions can also provide valuable perspectives on trust requirements. These examples do not cover the full scope of global regulation. Applicable requirements depend on factors such as the system's purpose, risk, location, sector, and the organisation's role, and they may change over time. Use current legal and regulatory advice to determine your obligations.

## Regulation and engineering practice

Many regulatory expectations reinforce sound engineering: understand intended use and risks, define requirements, evaluate the system, keep useful records, and monitor it after release. For example, the EU AI Act sets specific obligations for AI systems within its scope, including requirements for high-risk systems. The UK's approach has generally relied on existing laws and sector regulators, alongside cross-sector principles and guidance. The details differ, but both contexts make clear that responsibility does not end at deployment.

| Lifecycle stage | Engineering practices | Regulatory context |
| :--- | :--- | :--- |
| **Before deployment** | Define intended use and system boundaries; identify risks and affected people; set measurable acceptance criteria; decide who can approve release. | The EU AI Act includes risk-management and conformity-assessment obligations for applicable high-risk systems. Other duties may apply under sectoral laws and guidance in the UK and elsewhere. |
| **During development** | Check data quality; evaluate representative and challenging cases; assess performance, fairness, robustness, and security; test human oversight; record decisions and versions. | Depending on scope and role, requirements may cover data governance, technical documentation, logging, transparency, and human oversight. |
| **In operation** | Monitor outcomes and changes in use; investigate incidents; maintain escalation, rollback, and update processes; feed findings back into development. | Applicable rules may require post-market monitoring, record-keeping, or incident reporting. Sector-specific expectations—such as model-risk management in financial services—may also apply. |

This table is a high-level illustration, not a compliance checklist. A regulatory label or standard does not by itself show that a system works safely or well in its actual context. Conversely, good engineering practices do not automatically satisfy every legal obligation.

```{card} Standards that can support compliance
Check:
- <https://aiforgood.itu.int/ai-standards-exchange/ai-standards-exchange-database/>, and 
- <https://aistandardshub.org/>
for the standards that can support the compliance with the regulatory requirements.
```

## Applying the context

Start with the system and its use, then identify the obligations that apply. Work with legal, compliance, risk, and domain specialists to translate those obligations into requirements, controls, evidence, and accountable owners. Keep the mapping current as the system, its use, and the regulatory environment change.

The practices discussed throughout this book help teams do that work:

- [Requirements](../operationalise/ops_02_requirements.md) connect intended use and risks to testable expectations.
- [Governance structure](../operationalise/ops_19_governance_structure.md) and [governance as code](../operationalise/ops_17_governance_as_code.md) help assign responsibility and make controls repeatable.
- [Evaluation](../operationalise/ops_15_evals.md) and [monitoring](./obs_02_monitoring.md) provide evidence about system behaviour before and after release.
- [Traceability](../operationalise/ops_18_traceability.md), [incident management](./obs_03_incident_management.md), and [assurance](./obs_06_assurance.md) help teams preserve evidence, respond to problems, and make informed decisions.

## Further reading

- [EU AI Act: official text and supporting information](https://eur-lex.europa.eu/eli/reg/2024/1689/oj/eng)
- [UK government: A pro-innovation approach to AI regulation](https://www.gov.uk/government/publications/ai-regulation-a-pro-innovation-approach/white-paper)
- [PRA Supervisory Statement SS1/23: Model risk management principles for banks](https://www.bankofengland.co.uk/prudential-regulation/publication/2023/may/model-risk-management-principles-for-banks-ss)
- [Emerging AI Edge Cases and Risks from BoE](https://www.bankofengland.co.uk/report/2026/artificial-intelligence-consortium-report-2026)

Check the current texts and guidance for the jurisdictions and sectors relevant to your system.
