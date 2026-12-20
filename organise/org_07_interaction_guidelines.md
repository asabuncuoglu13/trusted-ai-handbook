# Interaction Guidelines

As noted in [Defining trust and trusted AI system](./org_04_definition.md), a technically trustworthy system does not automatically earn trust in practice. Trust also depends on the interactional layer: how clearly a system communicates what it can do, how well it performs, what information it captures, and how much control people retain over it. In [Trust in ubicomp](./org_02_trust_in_ubicomp.md), these concerns are framed through *feedback* and *control* {cite}`bellotti_design_1993`—countermeasures against the disembodiment and dissociation that arise when intelligent technology recedes behind seamless interfaces. Poorly designed interactions also show up as concrete [failure modes](./org_05_failure_modes.md), including misconfigured human-in-the-loop workflows and interpretation gaps between system outputs and human decisions.

The human–computer interaction (HCI) field has developed durable frameworks for designing at this interaction level. Applying them helps practitioners define system affordances clearly, set accurate expectations of AI capabilities, and reduce the risk of misplaced trust.

Gould and Lewis lay out three foundational principles for usable system design {cite}`gould_designing_1985`:

1. **Early focus on users and tasks:** Understand who the users will be by directly studying their cognitive, behavioural, and attitudinal characteristics. Observe users performing their normal tasks, study the nature of those tasks, and involve users early in the design process.
2. **Empirical measurement:** Early in development, observe and measure how intended users react to and perform with scenarios, manuals, and low-fidelity mock-ups. Later, have users interact with simulations and prototypes, and record and analyse their performance and reactions.
3. **Iterative design:** When user testing uncovers problems, fix them and run further tests and observations to verify the effects of the changes. Design and development proceed iteratively, repeating design–test–measure–redesign cycles as often as necessary.

```{note} A structured process helps with non-functional requirement design
Solution designers often struggle to define non-functional requirements (NFRs), because those requirements do not always map directly to short-term business goals. Fairness requirements are particularly challenging: they require imagining concrete edge cases and affected groups, which calls for structured scenario design. HCI frameworks help teams surface these scenarios early—for example, by checking for:

- **Hardware limitations:** If a demographic group predominantly uses a device class where your model performs worse (for example, Android vs. iOS or lower-end hardware), that disparity can exclude users from reliable access.
- **Historical bias:** Training data and algorithms may inadvertently favour certain groups over others. When data underrepresents parts of the user base—or models are not evaluated across subgroups—outcomes can systematically disadvantage underrepresented groups (see [Fairness](../operationalise/enabling-characteristics/ops_07_fairness.md)).
- **Screen accessibility:** AI systems increasingly generate dynamic content such as charts and summaries. If colour palettes and contrast do not accommodate colour-vision deficiencies or assistive technologies, some users may miss critical signals in the output.
```

By following established standards and industry guidelines, practitioners can structure their design process to build trust *by design*. This section focuses on **ISO 9241-210:2019** {cite}`iso_9241_210_2019` and Microsoft's **Guidelines for Human-AI Interaction** {cite}`amershi_guidelines_2019`, alongside pointers to Google's **People + AI Guidebook** {cite}`google_pair_guidebook`.

### ISO 9241-210:2019

ISO 9241-210:2019 is an international standard that sets out principles and activities for human-centred design (HCD) in interactive systems {cite}`iso_9241_210_2019`. Rather than prescribing a single usability metric for the finished product, it focuses on the quality of the *design process* itself—ensuring that systems, products, and services are shaped around users, their needs, and their real-world context of use.

The key principles of ISO 9241-210:2019 can be summarised as follows:

1. **Understanding and specifying the context of use:** Identify who the users are, what they want to achieve, and the environment in which the system will operate.
2. **Specifying user requirements:** Derive design requirements from a thorough understanding of users' needs, tasks, and goals.
3. **Iterative design solutions:** Produce and refine design solutions iteratively, incorporating user feedback at each stage.
4. **Evaluating designs:** Carry out ongoing, user-centred evaluation to verify that the design meets user needs and addresses emergent issues.
5. **Involving users:** Actively involve users throughout design and development so the resulting system is useful, usable, and acceptable.
6. **Multidisciplinary teams:** Bring together diverse disciplines—such as designers, engineers, product owners, domain experts, and usability specialists—to create a well-rounded solution (see [Design](../operationalise/ops_01_design.md) for how backend engineering and UX perspectives complement each other).

```{mermaid}
flowchart TD
    A1["Plan the human-centred design process"]
    subgraph A2["Human-Centred Design activities in the development process"]
        B1["Understanding and specifying the context of use"]
        B2["Specifying the user requirements"]
        B3["Producing design solutions"]
        B4["Evaluating the design"]
        B4 -- Iterate, where appropriate --> B1
        B4 -- Iterate, where appropriate --> B2
        B4 -- Iterate, where appropriate --> B3
        B1 -- "e.g., user group profiles,\nas-is scenarios, personas" --> B2
        B2 -- "e.g., identified user needs,\nderived user requirements,\napplicable design guidance" --> B3
        B3 -- "e.g., scenarios of use,\nlow-fidelity prototypes,\nhigh-fidelity prototypes" --> B4
        B4 -- "e.g., usability-test report,\nfield report,\nuser survey report" --> B1
    end
    A3["Designed solution meets user requirements"]
    A1 --> A2 --> A3
```

```{note}
You can consult [ISO 9241-210:2019](https://standards.iso.org/iso/9241/210/ed-2/en) to check whether your design and development process follows a human-centred approach.
```

The diagram above illustrates the iterative lifecycle outlined in the standard. Evaluation plays a central role in identifying what needs to improve and typically draws on three complementary methods: (1) **user-based testing**, where representative users interact with prototypes of varying fidelity; (2) **inspection-based evaluation**, where experts review usability and trust properties against structured checklists; and (3) **long-term monitoring**, which surfaces issues during real-world use (connected to [Monitoring](../observe/obs_02_monitoring.md)).

### Microsoft Guidelines for Human-AI Interaction

Microsoft's [*Guidelines for Human-AI Interaction*](https://www.microsoft.com/en-us/research/project/guidelines-for-human-ai-interaction/) synthesise over two decades of HCI research into 18 design guidelines validated with 49 design practitioners across 20 AI-infused products {cite}`amershi_guidelines_2019`. They work well as a practical checklist for checking whether users can understand, collaborate with, and retain control over an AI system across four stages of interaction:

**Initially**

1. **Make clear what the system can do:** Help the user understand what the AI system is capable of doing.
2. **Make clear how well the system can do what it can do:** Help the user understand how often the AI system may make mistakes.

**During Interaction**

3. **Time services based on context:** Time when to act or interrupt based on the user's current task and environment.
4. **Show contextually relevant information:** Display information relevant to the user's current task and environment.
5. **Match relevant social norms:** Ensure the experience is delivered in a way that users would expect, given their social and cultural context.
6. **Mitigate social biases:** Ensure the AI system's language and behaviours do not reinforce undesirable and unfair stereotypes and biases.

**When Wrong**

7. **Support efficient invocation:** Make it easy to invoke or request the AI system's services when needed.
8. **Support efficient dismissal:** Make it easy to dismiss or ignore undesired AI system services.
9. **Support efficient correction:** Make it easy to edit, refine, or recover when the AI system is wrong.
10. **Scope services when in doubt:** Engage in disambiguation or gracefully degrade the AI system's services when uncertain about a user's goals.
11. **Make clear why the system did what it did:** Enable the user to access an explanation of why the AI system behaved as it did.

**Over Time**

12. **Remember recent interactions:** Maintain short-term memory and allow the user to make efficient references to that memory.
13. **Learn from user behaviour:** Personalise the user's experience by learning from their actions over time.
14. **Update and adapt cautiously:** Limit disruptive changes when updating and adapting the AI system's behaviours.
15. **Encourage granular feedback:** Enable the user to provide feedback indicating their preferences during regular interaction with the AI system.
16. **Convey the consequences of user actions:** Immediately update or convey how user actions will impact future behaviours of the AI system.
17. **Provide global controls:** Allow the user to globally customise what the AI system monitors and how it behaves.
18. **Notify users about changes:** Inform the user when the AI system adds or updates its capabilities.

For agentic and higher-autonomy systems, these guidelines pair naturally with explicit override and handoff protocols (see [Human Oversight for Agentic Systems](../operationalise/ops_14_human_oversight.md)) and clear disclosure of AI involvement and updates (see [Transparency](../operationalise/enabling-characteristics/ops_11_transparency.md), including obligations such as EU AI Act Article 50). Together, the four stages help teams turn abstract trust principles into concrete interaction checks.

### From Human-Centred Design to Equitable Design

When integrating opaque models such as large language models (LLMs) into user-facing applications, practitioners need to pair technical safeguards with human-centred interaction design. Embedding HCD practices into the workflow helps teams align development with equitable AI principles proactively rather than retrofitting fixes after harm occurs.

To apply HCI standards and guidelines specifically to equity, teams can evaluate four entities at the interaction level: **users**, **model**, **data**, and **system**.

*Note that these questions focus on interaction-level design choices. For example, model transparency can be strengthened technically by choosing an inherently interpretable model family; here, the focus is on how interface and workflow design communicate the model's reasoning, limits, and uncertainty to people—reflecting epistemic, reporting, and interpretative rigour {cite}`olteanu_rigor_2025`.*

**Users**
- *(Persona)* Who will use or be affected by the AI system (for example, customers, employees, and downstream stakeholders)?
- *(Persona)* What are the diverse demographics, access needs, and contexts of these users?
- *(Skills)* How are users informed about the AI system's capabilities, limitations, and potential biases?
- *(Skills)* What guidance or educational resources help users understand and interact with the system effectively?

**Model**
- *(Transparency)* Can the model's outputs be explained clearly in a form suited to the audience (see [Explainability](../operationalise/enabling-characteristics/ops_10_explainability.md))?
- *(Transparency)* What interaction patterns make the model's reasoning, confidence, or uncertainty visible without overwhelming users?
- *(Bias)* What criteria define fairness in this context (for example, equal error rates vs. equitable outcomes)?
- *(Bias)* What metrics and tools are used to measure fairness and detect bias in the model (see [Fairness](../operationalise/enabling-characteristics/ops_07_fairness.md))?

**Data**
- *(Inclusivity)* Does the system communicate whether the underlying data adequately represents the diversity of the user base?
- *(Logging and monitoring)* What strategies are in place to investigate and rectify disparities observed in production decisions, and how is their long-term effectiveness tracked?

**System**
- *(Harms)* What are the potential negative impacts of unfair, erroneous, or biased decisions on affected individuals and groups?
- *(Perception)* Do users perceive the AI system as fair and reliable, and does that perception vary across demographic groups?
- *(Feedback)* How can users contest outcomes or provide feedback on performance and fairness?
- *(Feedback)* How is that feedback routed back into ongoing system evaluation and improvement?
- *(Regulation)* How does the AI system meet applicable legal and regulatory requirements on fairness, transparency, and non-discrimination?

### Other Angles Worth Exploring

- **Fun as part of usability and trust:** Playfulness and delight can signal a healthy trust relationship. When a system surprises users in a context where they feel safe and in control, that surprise can turn into enjoyment rather than anxiety. Exploring this dynamic remains an interesting frontier for human–AI interaction design—see Carroll's *Beyond Fun* {cite}`carroll_beyond_fun_2004`.

### Conclusion

Fairness, transparency, and usability are not one-time design checks; they are ongoing sociotechnical commitments. Teams building AI systems—especially in high-stakes domains such as financial services, healthcare, or public services—should pair proactive interaction design with continuous monitoring, periodic audits, user feedback channels, and model updates as real-world conditions evolve.

Interpretability sits at the centre of this interaction dynamic. Adding interpretability cues such as word-importance highlights or saliency maps can *enable users to more easily identify consistencies and ambiguities across system outputs* {cite}`thieme_interpretability_2020`. For a deeper look at the potentials and limitations of these techniques—including counterfactuals and audience-specific explanations—see [Explainability](../operationalise/enabling-characteristics/ops_10_explainability.md).

Equally important is involving diverse stakeholders throughout development and evaluation, particularly when an AI system serves the general public. Engaging regulators, customer advocacy groups, domain experts, and internal multidisciplinary teams helps ensure that interaction patterns align with societal values as well as operational goals.

By drawing on established standards and checklists—such as ISO 9241-210:2019 {cite}`iso_9241_210_2019`, Microsoft's Guidelines for Human-AI Interaction {cite}`amershi_guidelines_2019`, and Google's [People + AI Guidebook](https://pair.withgoogle.com/guidebook/) {cite}`google_pair_guidebook`—practitioners can design AI applications that are equitable, accessible, and calibrated to realistic human capabilities and limits. Pairing these design-time practices with [Human Oversight for Agentic Systems](../operationalise/ops_14_human_oversight.md) and continuous [Monitoring](../observe/obs_02_monitoring.md) turns trust from a static aspiration into a sustainable engineering practice.
