---
title: Trusted AI Handbook
date: 2026-08-22
authors:
  - name: Alpay Sabuncuoglu
---

# Trusted AI Handbook

I've been researching and working on the responsible development and use of AI systems for over eight years now. I am currently part of the Accenture's global Responsible AI practice, and the ultimate goal of this book is to make my job prefix, _Responsible AI_, obsolete.

In most engineering disciplines, a "Responsible X" specialisation isn't common. We don't see job adverts with _responsible mechanical engineer_ title, because an engineer should follow standard engineering safety protocols, engineering ethics, and best-practices by default. These standards are often defined by their professional bodies. However, computer science disciplines are young, and AI is younger. Professional standards and ethics are still actively discussed and formed.

This handbook aims to help bringing best practices together in one place, so that practitioners at any stage of their professional journey can find the essentials in a single, practical reference.

```{note}
This handbook is a work-in-progress. You can contribute by opening issues and submitting pull requests on GitHub. Each article will have an associated HackMD link for better collaboration!
```

## Language of the book

This book assumes a baseline understanding of computing systems and enterprise operations. All contributions should mirror this scope and tone. Visualise the audience as a new STEM graduate entering an organisation. And this person is someone particularly curious about engineering best practices and ethics of technology. They want to develop the system with best practices while still care about the societal and environmental impact. The articles of this handbook will nurture that curiosity through clear guidance, accessible resources, and an appropriate level of technical detail. (This explanation should be useful for any AI proofreading as well!)

## Scope of the book

The meaning of AI trust, safety, and security varies across disciplines and organisational contexts. Three main perspectives emerge:

1. **Frontier labs** view trusted AI as providers of the technology.
2. **Enterprises** view trusted AI through the lens of deploying the technology.
3. **Public-sector organisations** view trusted AI as a foundation for critical infrastructure.

This book focuses primarily on the enterprise perspective: how organisations can deploy AI safely and responsibly. It will also address AI as critical infrastructure and connect enterprise practices with relevant frontier research as new capabilities become available to organisations at an increasing pace. However, articles will primarily focus on enterprise deployment and use of trusted AI.

## Organisation of the book

Trust is multifaceted, and building it requires collaboration across disciplines. Organising the knowledge so it is both digestible for readers and maintainable for authors is therefore challenging. To provide a practical starting point, this book will be organised into three parts: Organise, Operationalise, and Observe.

1. **Organise:** Deciding how to structure this book was difficult. Similarly, organising the knowledge, relationships, and accountabilities involved in the design, development, maintenance, and governance of AI systems is challenging. The first section focuses on conceptual understanding and clarifying roles to enable effective management and governance.
2. **Operationalise:** Turning this conceptual understanding into practice requires translating principles into process, tooling, and decision-making. This section focuses on the operational controls, workflows, and engineering practices needed to design, build, test, deploy, and maintain AI systems responsibly across their lifecycle.
3. **Observe:** Trust is not a one-time achievement; it must be continuously verified and improved. This section focuses on monitoring, evaluation, incident response, and feedback loops so teams can detect drift, risks, and harms after deployment and act before they escalate.

As the table of contents shows, building trust requires designing, developing, maintaining, and reflecting on many interconnected components and processes. All these activities must be conducted with methodological, epistemic, normative, and interpretive rigour. {cite}`olteanu_rigor_2025` (More on {doc}`./organise/org_04_definition.md`). I will slowly, but (hopefully) steadily, publish new materials here. I have organised my existing notes into the following structure and will continue to publish:

## Contents

:::{toc}
:::