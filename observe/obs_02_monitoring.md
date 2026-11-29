---
title: "Post Deployment AI Monitoring"
---

**Post-Deployment AI Monitoring**

NIST published a report early on March '26 (AI 800-4) on the challenges of monitoring deployed AI systems. Setting up and maintaining these monitoring systems is a large part of my day-to-day work, so I read it with that lens in mind. It is not a research paper advancing a novel method, but a useful landscape map, synthesising three workshops with over 250 participants and a review of 87 papers. My main question going in was how the challenges it identifies compared to what I see with clients.

**A taxonomy worth having**

The report structured post-deployment monitoring in six categories: 

* Functionality (is the system still working as intended?),   
* Operational (is the infrastructure stable?),   
* Human factors (how are people actually interacting with it?),   
* Security (is it being attacked or misused?),   
* Compliance (does it meet regulatory requirements?), and   
* Large-scale impacts (is it contributing to human flourishing at a broader level?). 

Having them clearly defined and named is useful. The field has been talking past itself partly because people mean different things when they say "monitoring."

I will say I have a slightly different view on the structure. Compliance feels less like a parallel category and more like a consequence — if you fail on functionality or security, you are probably already in breach of a regulatory requirement. I would swap it out for something like accountability: a category that tries to capture the mechanisms and metrics needed to demonstrate responsible governance, rather than treating compliance as a separate monitoring target. That framing can give a cleaner picture of performance, safety, and governance together, and rather than seeing compliance as a target, it implies a continuous overarching goal.

![alt text](../img/obs_02_monitoring/image-1.png)

Monitoring cost and value is a monitoring challenge that deserves its own article. What should we include as the cost, and how should we define the value and parametrise it? These are open questions that need their own taxonomy to start answering.

**The hardest problem: defining and communicating meaningful metrics**

The challenge I find most difficult in practice — and the report captures this well — is not the engineering work of collecting data, though that is substantial and requires significant system integration. The harder problems sit upstream and downstream of that: deciding what to measure in the first place, and then communicating those measurements meaningfully to stakeholders outside the technical team.

On the definition side, the report notes there are no widely accepted standards for what to monitor or how. Practitioners are largely on their own. Metrics tend to be use-case specific, which makes sense technically but creates real problems when you try to build shared tooling or compare results across systems.

The report references two pitfalls worth naming. Goodhart's Law: when a measure becomes a target, it stops being a good measure. And the Streetlight Effect: teams end up monitoring what is easy to measure rather than what actually matters. Both are real. In practice there is often pressure to produce dashboards that look comprehensive, even when the underlying metrics are proxies for things that are genuinely hard to quantify.

The communication problem compounds this. Monitoring outputs need to reach compliance teams, executives, regulators, and sometimes the public. Translating a technical signal — say, a detected distributional shift in model outputs — into something actionable and legible for a non-technical audience is its own skill, and the field has not developed shared conventions for doing it well. The report points to the absence of standardized reporting formats and incident disclosure processes as a gap. This rings true. Right now, different organizations report differently, use different terminology, and make it hard to build any collective understanding of how deployed AI systems are actually behaving in the world.

**Monitoring and incidents belong together**

We monitor systems to take action when something goes wrong, which means it is worth thinking about incidents alongside monitoring approaches. A few questions that do not yet have clean answers: when does a failure become an incident? How do we integrate AI incidents into existing incident management mechanisms? And how do we create industry-wide collaboration for sharing incidents, similar to how CVEs work in cybersecurity?

The report notes that incentives around sharing are genuinely problematic. Organizations have limited motivation to disclose incident data publicly — competitive pressures, legal risks, reputational concerns. Much relevant information stays proprietary, and the field ends up learning slowly, in silos. Creating informal forums with trusted partners is one of the more practical responses to this, and from experience it is also one of the more underrated ones.

**Open — or rather, guiding — questions**

![alt text](../img/obs_02_monitoring/image-2.png)

The diagram above captures the five question categories from the report: why, who, what, when, and how to monitor. The report frames these as open questions the industry is still working through, which is fair — but worth a small clarification. Many organizations are working on finding answers to most of them. The answers are not always optimal, and they are not widely shared, but they exist. For a team entering this space for the first time, the more useful framing is that these are the right questions to ask, and the field has started building collective experience to start answering them — it just has not been organized well yet.

**Next steps**

A few things worth reflecting on if you work on establishing monitoring mechanisms in your organisation:

* Think about how your current monitoring and incident processes connect. Which team should you bring together to answer: "What actions do we take to improve the AI system based on recent issues?" If that question does not have a clear owner, that is worth addressing.  
* Check whether your organization has working answers to the guiding questions above — not just in principle, but operationally. Who actually monitors, at what cadence, using what methods?  
* On standards: the pace of change makes any rigid standard feel precarious. The report notes that standards produced today are unlikely to be sufficient within a year. Models update, new capabilities emerge, agentic systems introduce monitoring surfaces that did not exist before. What the field needs is not more standards documents — it is shared understanding and practical guidance that can evolve alongside the technology.

See the full report here: [https\://nvlpubs.nist.gov/nistpubs/ai/NIST.AI.800-4.pdf](https://nvlpubs.nist.gov/nistpubs/ai/NIST.AI.800-4.pdf) 
