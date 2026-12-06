# What do we want from AI?

[![hackmd-github-sync-badge](https://hackmd.io/JKx5FYy1T8S5X9p0AAm6KQ/badge)](https://hackmd.io/c4Y8CpBjQSqZIcRr3qVYzg)

_From "Making Better AI" to "Making AI Better"_

The dominant trajectory of AI has been focused on making better things: advancing computational models, scaling hardware, expanding datasets, and demonstrating proof of concepts (PoC) with big promises. From the early days of designing neural network through various AI summers and winters, the primary benchmark of AI was capability.

However, in mature engineering disciplines, a PoC is merely a starting line. Once a system is deployed into the wild, unpredicted failure modes inevitably surface. True engineering maturity requires moving from making better things to making things better.

From an engineering standpoint, "making things better" means optimising the entire solution space. Crucially, this optimization cannot be limited to corporate metrics like cost-effectiveness or short-term ROI. A macro-engineering perspective requires optimising for the broader ecosystem—an approach often termed "beyond-human design." Rather than treating safety, reliability, and human alignment as downstream constraints, we must embed these practices directly into the professionalisation of the discipline.

The challenge begins when we apply software engineering's distinction between functional and non-functional requirements to AI. In software engineering, teams often make the mistake of developing functional capabilities before addressing requirements such as security and resilience. This sequential approach also fails in AI: there is no static or universal definition of a "perfect" or "best" non-deterministic model, so capability and safety must be developed together.

```{mermaid}
flowchart LR
    A["Making Better Things<br>(Capability & PoC)"] --> B["Making Things Better<br>(Refinement & Robustness)"]
    B --> A
```

## AI as Digital Public Infrastructure

Like railways, airports, and power grids, digital technologies can serve as public goods. The internet, for example, is a digital public infrastructure that enables a wide range of services. Berners-Lee's _Contract for the Web_ recognises that, the internet has become too important to be governed by default [1](#contract-for-the-web). It calls for positive principles—such as universal access, privacy protection, and civic responsibility—not only technical specifications.

AI is undergoing a similar transition. Open-source communities are working to keep pace with developments, while governments worldwide seek to build sovereign AI ecosystems. Although AI is not always viewed as standalone physical infrastructure, it is increasingly embedded in systems we rely on daily, including healthcare, finance, hiring, and education.

AI governance approaches—including the EU AI Act, UNESCO's recommendations, and the UK's pro-innovation approach—address risks alongside other priorities. It is easy for discussions to focus on immediate risks as AI advances rapidly, but we need both near-term solutions and long-term strategic investment. We should not focus exclusively on speed limits; we must also consider where the roads ought to lead.

### Shift Toward Positive Governance & Actionable Frameworks

Moving past pure risk mitigation requires articulating what we *positively want* AI to do. Funding bodies and research initiatives are beginning to reflect this shift. For example, _ARIA's (UK)_ [Scaling Trust](https://aria.org.uk/opportunity-spaces/trust-everything-everywhere/scaling-trust) programme allocated £59 million toward developing quantitative safety guarantees for deployment in high-stakes domains like energy and healthcare. Another UK programme, BridgeAI, provides £32 million to drive adoption across construction, transport, and agriculture around beneficial applications. Since I live the in the UK, I am more familiar with the UK-initiated programmes, however we can find more programmes investing into similar initiatives worldwide.

>_... kill switches cannot be the whole safety strategy. Good design choices lead to solid engineering practice, then practical international standards, then balanced regulation._ Sir John Lazar CBE FREng. <https://asktheengineers.substack.com/p/an-ai-kill-switch-is-no-substitute>

## So, what do we want from AI?

As with any technology, we want AI to do cool stuff that can help people and society to lead better lives. The following examples illustrate what that ambition can look like in practice:

1. **Digital brains:**  _Imagine a digital lab assistant able to read the contents and understand the semantic context in these tens of millions of papers, and with whom I could have a technical conversation. Rather than relying on keyword-based queries, DARPA's Big Mechanism is enabling computers to understand, via machine-reading technology, the scientific landscape in an important area of cancer research._ https://ieeexplore.ieee.org/document/8012285 

<div class="todo">
>TODO: Add the examples here.
</div>


In summary, we want AI to improve our lives and help society function better. In particular, systems that can plan, reason, and generate meaningful outputs could make us more creative and productive, and improve well-being. However, these benefits are not guaranteed: they depend on how AI is designed, deployed, and governed. This book provides resources for designers and developers seeking to build and operate trustworthy systems.

# References

(contract-for-the-web)=
1. *Contract for the Web*. (2026). Homepage. Retrieved 8 November 2026, from https://contractfortheweb.org/

(nelson-computer-lib)=
2. Nelson, Ted. (1987). *Computer lib; Dream machines* (rev. ed.). Tempus. ISBN 0914845497.

(weiser-computer)=
3. Weiser, Mark. (1999). The computer for the 21st century. *ACM SIGMOBILE Mobile Computing and Communications Review, 3*(3), 3–11. https://doi.org/10.1145/329124.329126