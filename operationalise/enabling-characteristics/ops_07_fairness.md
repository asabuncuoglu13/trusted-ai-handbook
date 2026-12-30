---
title: "Fairness"
---

# Fairness

Fairness is a trustworthiness characteristic concerned with whether an AI system's benefits, burdens, and opportunities are distributed justly among the people it affects. A system can be accurate overall yet still produce unfair outcomes for particular individuals or groups.

Bias and fairness are related but not interchangeable. Bias can be a statistical deviation, a design choice, or a social or cognitive influence; not every bias is harmful. It becomes a fairness concern when it contributes to unjustified disparities, discrimination, or other inequitable impacts in a particular context. Conversely, meeting a statistical fairness metric alone does not establish that a system is fair or worthy of trust: the metric, the underlying data, and the system's use must all be examined with affected stakeholders.

This page moves from **fairness notions and metrics** (what to assess), to **bias types** (where unfairness can arise), to **mitigation and monitoring** (what to do throughout the lifecycle).

## Fairness Notions and Metrics

In data-driven decision-making, algorithmic systems can encode and amplify societal biases reflected in training datasets and development assumptions {cite}`jacobs_21`. Researchers and practitioners construct "measurement models" to quantify abstract concepts as combinations of observed features. This process, known as **measurement modeling**, can introduce mismatches between a concept's theoretical meaning and its operationalisation {cite}`jacobs_21`. Jacobs et al. argue that such mismatches are a major source of fairness-related harms.

This section explains common fairness notions and metrics used to evaluate them. A fairness notion is a conceptual principle describing what it means for a system to be fair, such as "equal treatment" or "equal outcomes." A fairness metric is a specific, measurable way to assess whether a system satisfies a particular notion, often using statistical methods.

The fairness notions can be broadly categorized into group fairness and individual fairness, each addressing different dimensions of fairness. **Group fairness**, also known as "statistical fairness", focuses on treating different social groups equally. **Individual fairness** advocates for similar treatment for similar individuals.

### Group Fairness

Group fairness examines outcomes or errors for groups defined by attributes such as race or education level. Different notions impose different statistical conditions: for example, demographic parity requires independence between sensitive attributes and predictions, whereas equalised odds and calibration use conditional comparisons. These notions aim to identify and prevent unfair disparities between groups. Four commonly used group fairness notions are:

1.	Demographic parity {cite}`zemel_13` (*Related metrics:* Positive Rate / Negative Rate) demands equal prediction rates across groups defined by sensitive attributes such as race or gender. It compares aggregate outcomes across groups, rather than guaranteeing equal treatment for every individual.

    In a binary classification problem, where each sample point is represented by a given feature set X, binary sensitive feature A, true outcome Y, and predictions $$\hat{Y}$$, we can define statistical parity formally as:

    $$
    Pr(\hat{Y} | A = 0) = Pr(\hat{Y} | A = 1)
    $$

    We will use the same notations for the rest of this article.

2. Equalised odds {cite}`hardt_equality_2016` (*Related metrics:* True Negative Rate / False Negative Rate or True Positive Rate / False Positive Rate) depend on the target value (Y) as a form of ground truth about the classification’s accuracy.

    $$
    Pr(\hat{Y} = 1| A = 0, Y = y) = Pr(\hat{Y} = 1| A = 1, Y = y)
    $$

3.	Equal opportunity {cite}`hardt_equality_2016` (*Related metrics:* True Positive Rate / False Negative Rate or True Negative Rate / False Positive Rate) is another group fairness metric, focuses on ensuring that individuals from different demographic groups have an equal chance of positive outcomes (true positives), such as being hired for a job or receiving a loan.

    $$
    Pr(\hat{Y} = 1|Y = 1, A = 0) = Pr(\hat{Y} = 1|Y = 1, A = 1)
    $$

4.	Calibration (*Related metrics:* False Discovery Rate, False Omission Rate) is a key aspect of group fairness, focuses on ensuring that the predicted probabilities align with the true probabilities of positive outcomes for different demographic groups. Calibration within groups means having equal true positive probability for the same predicted score (\(S=s\)) irrespective of the sensitive feature {cite}`kleinberg_inherent_2016`.

    $$
    Pr(Y = 1|S = s, A = 0) = Pr(Y = 1|S = s, A = 1) \quad \forall s \in [0, 1]
    $$

### Individual Fairness

Individual fairness can be seen as fine-grained fairness by demanding comparable predictions for individuals with similar characteristics. The motivation behind individual fairness is to avoid favouring less qualified individuals over more qualified ones. Examples of individual fairness notions include causal discrimination, fairness through awareness, counterfactual fairness, and no unresolved discrimination. These notions strive to ensure fairness at an individual level, promoting equal opportunities for all individuals regardless of their background.

1.	Fairness through awareness is a distance-based metric to measure the distance of probability distributions of two individuals over outcomes gives similar results for the individuals with different protected attributes {cite}`dwork_fairness_2012`.

    $$
    Dist(Pr(X_i), Pr(X_j)) \leq d(x, y) where d(x, y) denotes the max distance for all individual pairs (x, y)
    $$

    This equation represents a fairness criterion where the distance between the probability distributions $Pr(X_i)$ and $Pr(X_j)$ is less than or equal to the similarity distance between the individuals $X_i$ and $X_j$. It reflects the idea that the difference in predictions should not exceed the similarity between the individuals, ensuring fairness in the decision-making process.

2. Causal discrimination demands that individuals with similar characteristics or qualifications receive comparable treatment in decision-making processes {cite}`galhotra_fairness_2017`. For example, an algorithm is fair with respect to "sensitive attributes" if for all pairs of individuals with the same features other than these sensitive attributes.

    $$
    Pr(\hat{Y} = 1 | \text{similar}(X_i, X_j)) = Pr(\hat{Y} = 1 | \text{similar}(X_i, X_j), A = 0)
    $$

3.	Counterfactual fairness aims to ensure that individuals would receive the same outcome regardless of their sensitive attributes, had their attributes been different. It considers counterfactual scenarios where individuals' attributes are changed while keeping other factors constant.

    $$
    Pr(\hat{Y}(i, d) = y | A = a) = Pr(\hat{Y}(j, d) = y | A = a)
    $$

    Where:
    - $\hat{Y}(i, d)$ represents the predicted outcome for individual $i$ under counterfactual scenario $d$.
    - $y$ denotes the predicted outcome.
    - $A$ denotes the sensitive attribute.
    - $a$ denotes the value of the sensitive attribute.
    - $i$ and $j$ represent individuals.
    - $d$ represents the counterfactual scenario.

The technical implementation of fairness notions varies and can target different stages of the decision-making process. This includes correcting input data, exploring feasible solution spaces, representing features graphically, or leveraging fair representation learning techniques. However, combining multiple fairness notions can present challenges, such as inadvertently treating individuals unfairly despite satisfying group fairness or facing mathematical limitations in simultaneously satisfying multiple fairness criteria.

Addressing fairness technically has raised concerns about the trade-offs between accuracy and fairness. While efforts have been made to optimize both, there remains a need to ensure fairness from a societal perspective. This entails aligning the metrics used to measure fairness with societal values and operationalizing fairness in a way that reflects real-world equity concerns.

Understanding and implementing fairness notions in data-driven decision-making is essential for promoting equity and mitigating harmful biases. Group and individual fairness considerations help identify different potential harms, but their relevance depends on the context and affected stakeholders. The figure below summarises the relationship between fairness notions and metrics as an ontology diagram:

![Fairness Ontology Diagram](../../img/ops_07_fairness/fairness-ontology.png)
The figure is obtained from {cite}`franklin_ontology_2022` and is available on [Github](https://github.com/frankj-rpi/fairness-metrics-ontology).

## Bias Types in AI Pipeline

The fairness notions above help describe outcomes of concern; the bias types below help trace how those outcomes might arise. A disparity in a metric is a signal for investigation, not by itself proof of a particular bias or of discrimination. Similarly, a source of bias may cause harm that the chosen metrics do not capture.

Bias, in technical terms, refers to a deviation from the "standard" and is crucial for identifying patterns in data that fuel classification and generation algorithms. To evaluate *problematic* or *harmful* biases in algorithms, the entire development process—including modeling, training, and usage—should be assessed from a cross-disciplinary perspective {cite}`ferrer_bias_2021`.

Bias exists in many forms. The Oxford CEBM's [Catalogue of Bias](https://catalogofbias.org/biases/) identifies over 100 types of biases in medical literature, occurring across various phases of system design, such as conceptualization, selection, and even the reporting phase.

A significant challenge in bias identification is the lack of a unified language for defining biases. Researchers from different fields often use different terms for the same systemic errors. Recent efforts, such as NIST's [publication](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.1270.pdf) and initiatives by ISO and IEEE working groups, aim to standardize bias definitions. However, capturing nuanced changes across specific use cases and categorizing them into an ontology for cross-domain mapping remains a complex task. Here, we summarise potential bias sources and types found in **data**, **algorithmic design**, and **human use/interaction**, aligned with our risk management and assessment workflow (see [Monitoring](../../observe/obs_02_monitoring.md)). This is not an exhaustive list, but it explains how we used existing guidance (Oxford's catalogue, Turing Commons, NIST SP 1270, and the International AI Safety Report 2025) in our fairness evaluation and risk management workflow.

![Bias types in AI Pipeline](../../img/ops_07_fairness/system-design.png)

The below timeline demonstrates bias sources with the corresponding most likely AI stages. The bias list is obtained from the recent [International AI Safety Report](https://www.gov.uk/government/publications/international-ai-safety-report-2025):


```{mermaid}
timeline
    title AI Lifecycle Bias Sources
    Data Collection : Sampling Bias
                    : Selection Bias
    Data Annotation : Labeller Bias
    Data Curation : Historical Bias
    Data Pre-processing : Feature Selection Bias
    Model Training : Label Imbalance
    Deployment Context : Contextual Bias
    Evaluation and Validation : Benchmark Bias
    Feedback Mechanisms : Feedback Loop Bias
```


### Bias in the Data

The following sections map these biases and others to NIST's Bias Taxonomy ([Towards a Standard for Identifying and Managing Bias in Artificial Intelligence](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.1270.pdf)).

#### NIST: Statistical Bias > Selection and Sampling

**Measurement bias:** The bias in the data might stem from errors or inconsistencies in how data is collected, measured, or stored. While measurement bias can affect data generally, it may disproportionately impact certain groups. A type of sampling bias is **"bias in the tail"**. When we train our models using large datasets, there is a risk of prioritizing accuracy/fairness on the data-rich head of the distribution. In this case, we forgot the tail of the distribution, which can potentially have a large impact in the bias.

**Representation/Sample Bias:** Even after reducing the impact of historical bias, representation bias can occur when the data is misaligned with the real-life state. This bias occurs when the data used to train an AI is not representative of the population it's meant to serve.  For instance, an insurance algorithm trained on a dataset primarily composed of claimants from a particular region might inappropriately inflate premiums for individuals from that area. Another example is when a facial recognition system is primarily trained on images of light-skinned individuals, it may perform poorly on darker-skinned individuals. Ensuring diverse and representative training data is crucial for reducing this type of bias. So, it is essential to ask which communities will be affected after deploying our solution.

**Bias in Feature Selection:** Bias can also be introduced during the feature selection process, where certain features might be chosen or discarded in a way that introduces or exacerbates bias. This can be intentional or unintentional. For example, excluding features that are correlated with protected attributes might reduce apparent bias but also remove valuable context that could lead to better decision-making. Transparent and careful feature selection processes are necessary to balance fairness and performance.

#### NIST: Systemic Bias > Historical

This bias arises from past societal inequalities or prejudices reflected in historical data. For example, if residents in a specific area historically experienced higher loan default rates, an algorithm trained on this data might unfairly penalize loan applicants from that area. This bias can be perpetuated in a feedback loop, where biased outcomes further reinforce the bias in subsequent data iterations. Addressing historical bias requires not only debiasing techniques but also critical examination of the data sources (distribution) and the societal context (contacting with all stakeholders) in which they were generated.

#### NIST: Statistical Bias > Processing and Validation

Proxy bias occurs when seemingly neutral variables used in an algorithm correlate with sensitive attributes. Even when protected characteristics are excluded from the data, using proxy variables like geographic location, which might be correlated with ethnicity, can lead to discriminatory outcomes. Intersectional bias refers to the compounded disadvantage that individuals may face when they belong to multiple marginalized groups. For example, an algorithm might be biased against women of color in a way that is not evident when examining gender or race in isolation. Addressing intersectional bias requires a nuanced approach that considers the interactions between multiple protected attributes.

#### NIST: Statistical Bias > Use and Interpretation

**Emergent Bias:** This bias arises after an algorithm is deployed due to shifts in societal values, knowledge, or population dynamics. The COVID-19 pandemic provides a relevant example. Algorithms relying on income data must now account for factors like furlough payments, while insurance algorithms need to adapt to changing risk profiles associated with different occupations. Failing to adjust for these emergent biases can lead to unfair outcomes, potentially favoring those least impacted by societal changes.

**Feedback loop bias:** happens when the output of a biased model influences the future data that is collected, creating a cycle of increasing bias. For example, if a predictive policing algorithm disproportionately targets certain neighborhoods based on biased historical data, it will lead to more arrests in those areas, further reinforcing the initial bias. Breaking this cycle requires intervention strategies that monitor and adjust for bias continuously.

#### NIST: Human Bias > Individual

**Bias in Data Labeling:** Bias can be introduced during the data labeling process, where human annotators may bring their own prejudices and biases into the labels they assign. This is particularly problematic in tasks requiring subjective judgments, such as sentiment analysis or facial emotion recognition. Ensuring diverse and unbiased labeling practices, along with regular audits, can help mitigate this issue.

### Bias in the Algorithmic Design

#### NIST: Statistical Bias > Processing and Validation

**Objective Bias:** This bias stems from the algorithm's primary goal. An algorithm focused on maximizing the overall accuracy of credit default predictions might achieve high overall accuracy but still exhibit bias by being more accurate for certain groups, disadvantaging others.

**Evaluation Bias:** Evaluation bias arises when the metrics and benchmarks used to assess model performance do not adequately capture fairness or bias. Standard accuracy metrics might not reflect disparate impacts on different demographic groups. Consequently, models might appear to perform well overall while still being biased. Developing and using fairness-aware evaluation metrics is essential to identify and mitigate this issue.

**Weighting Bias:** In algorithms, different features are assigned weights to indicate their importance in predicting the outcome. If these weights are not carefully calibrated, it can introduce bias. For example, an auto insurance algorithm that heavily weights credit scores over driving records might result in customers with good credit scores but poor driving records paying less than those with excellent driving records but lower credit scores, even if their overall risk is statistically similar.

#### NIST: Statistical Bias > Use and Interpretation

**Algorithmic Transparency and Interpretability:** A major challenge in addressing bias is the lack of transparency and interpretability in many machine learning models, especially complex ones like deep learning networks. Without understanding how decisions are made, it is difficult to identify and correct sources of bias. Developing methods for explaining model decisions and making algorithms more interpretable can help stakeholders trust and verify the fairness of the models.

**Bias in Human Use and Interaction:** As AI systems often learn from data labeled or generated by humans, they can inherit and amplify existing conscious or unconscious biases. If an algorithm learns from insurance underwriters' decisions, it might perpetuate those underwriters' biases, regardless of whether they are intentional.

#### NIST: Human Bias > Group

**Sunk Cost Fallacy:** It is a cognitive bias where people continue investing in a decision, project, or activity based on the time, money, or effort they've already spent, rather than on its current value or future benefits. This happens even if the rational choice would be to cut losses and stop. For example, staying in a failing project because you've already spent a lot on it, even though continuing adds no value, reflects the sunk cost fallacy.

#### NIST: Human Bias > Individual

**Availability Bias:** This bias is a mental shortcut where people judge the likelihood of an event based on how easily examples of it come to mind. If something is more available, memorable or recent, we tend to think it’s more common or likely, even if that’s not the case. For example, after hearing about a plane crash on the news, someone might overestimate the risk of flying, even though air travel is statistically very safe.

### Bias and Mitigation Cards

A useful activity for mapping bias together with diverse stakeholders is using a set of cards as conversation starters. The *Bias and Mitigation Cards*, developed by the Turing Commons project, outlines various types of biases that can arise throughout the lifecycle of an AI project.  It categorizes biases into social, statistical, and cognitive types. Each bias is described with prompts to encourage careful consideration of its possible presence within the project.  Furthermore, the cards suggests potential mitigation techniques and useful prompts to have a fruitful conversation.

The categories of biases and their types are:

- **Social Biases**: Historical Bias, Representation Bias, Label Bias, Annotation Bias, Chronological Bias, Selection Bias, Implementation Bias, Status Quo Bias, De-Agentification Bias, Missing Data Bias
- **Statistical Biases**: Measurement Bias, Wrong Sample Size Bias, Aggregation Bias, Evaluation Bias, Confounding, Training-Serving Skew
- **Cognitive Biases**: Confirmation Bias, Self-Assessment Bias, Availability Bias, Naïve Realism, Law of the Instrument (Maslow’s Hammer), Optimism Bias, Decision-Automation Bias, Automation-Distrust Bias

## Mitigating Bias

The [bias types](#bias-types-in-ai-pipeline) above illustrate the challenges of identifying harmful bias in a complex sociotechnical pipeline. Models developed for prediction or generation can produce false predictions or unexpected outputs that disproportionately harm disadvantaged or protected groups. Mitigation aims to reduce these harms, including through active human involvement in identifying misrepresented individuals and assessing impacts.

Choose mitigation measures in light of the relevant [fairness notions](#fairness-notions-and-metrics), the bias sources identified, and the experiences of affected people. Test whether the measures reduce the intended harms and monitor for unintended consequences; human oversight and a favourable metric are not, on their own, guarantees of fairness.

### Potential Approaches for Bias Mitigation in AI Lifecycle

Practitioners can mitigate bias in AI systems by applying a variety of approaches throughout the entire AI lifecycle, from project planning to deployment and monitoring. It's crucial to adopt a context-based and society-centered approach to understanding AI fairness, acknowledging the plurality of views on its meaning. A multi-pronged approach that integrates formal and substantive/transformative approaches to non-discrimination is necessary.

The [Monitoring](../../observe/obs_02_monitoring.md) chapter presents our evaluation and monitoring approach. Follow a similar structure to shape your mitigation process and align it with your risk management process.

#### Project Planning and Problem Formulation

In this stage, understanding the stakeholder needs and equity considerations is crucial:

*   **Equity Considerations:** At the earliest stage, consider the real-world context of the problem and how existing social and economic patterns of disadvantage, injustice, and discrimination might lead to unequal distribution of risks and benefits of the AI system.
*   **Stakeholder Engagement:** Conduct a stakeholder impact analysis in partnership with impacted communities to ensure that the project objectives account for the social and economic conditions of stakeholders and align with their sense of justice.
*   **Fairness-Aware Objectives:** Ensure the objectives of the AI project are nondiscriminatory and acceptable to those affected.
*   **Problem Formulation with Fairness in Mind:** Technical and non-technical team members should collaboratively translate project goals into measurable targets, considering how vulnerable groups might be negatively impacted by the specification of outcome variables and proxies. Diversity and inclusive participation are crucial from the start.
*   **Bias Self-Assessment and Risk Management:** Begin a collaborative [Bias Self-Assessment and Risk Mitigation Plan](https://alan-turing-institute.github.io/rrp-selfassessment/bias/bias-intro.html), informed by potential biases relevant to this stage.

#### Data Extraction, Procurement, and Analysis

*   **Data Fairness:** Prioritise responsible data acquisition, handling, and management.
*   **Representativeness:** Ensure datasets are properly representative of the underlying population to be modeled to avoid systematic disadvantaging of vulnerable groups due to underrepresentation or overrepresentation. Domain expertise is crucial here.
> Use Exploratory Analysis tools in this stage such as [What-If Tool](https://pair-code.github.io/what-if-tool/).
*   **Fit-For-Purpose and Sufficiency:** Collect a sufficient quantity of data that adequately represents the significant attributes of the population to avoid unfair outcomes.
*   **Source Integrity and Measurement Accuracy:** Scrutinise the sources and instruments of measurement to prevent the introduction of discriminatory factors. Be aware that biased prior human decisions can become the 'ground truth' of the model.
*   **Timeliness and Recency:** Ensure the timeliness and recency of all data elements.
*   **Relevance and Appropriateness:** Utilise the most appropriate sources and types of data, guided by solid domain knowledge.
*   **Addressing Historical Bias:** Recognise that pre-existing societal discrimination can be drawn into this stage and perpetuated.
*   **Mitigating Missing Data Bias:** Be aware that missing data can lead to inaccurate inferences, especially if the missingness is statistically informative and related to social factors.

#### Preprocessing and Feature Engineering

*   **Fairness-Aware Categorisation:** Make choices about how to classify, categorise, and structure raw inputs in a fairness-aware manner, considering social contexts that might introduce bias. Review automated or outsourced classifications.
*   **Careful Feature Selection:** Select attributes or features that are relevant and rationally required for unbiased classification or prediction. Be mindful of how grouping or disaggregating features or excluding them can impact historically marginalised groups. Discrimination awareness, domain knowledge, and policy expertise are essential.
*   **Counterfactual Data Augmentation:** Balance labels across different demographic groups in the training data by augmenting the original corpus with causal interventions, replacing sensitive attributes with those of the opposite demographic. Combine CDA with other debiasing strategies for better results.
*   **Data Calibration:** Create fairer training corpora by calibrating harmful information in the data, potentially by removing biased texts or creating counterfactual biased text from fair text.

#### Model Selection and Training

*   **Explainability vs. Performance:** Consider the trade-offs between model performance and explainability, especially when dealing with sensitive data, as interpretability can help detect discriminatory elements.
*   **Differential Performance for Subgroups:** Pay attention to how the chosen algorithm performs for different subgroups of the population and mitigate any possible discriminatory effects of choosing one model over another. Consult with the wider team and impacted stakeholders about acceptability of trade-offs.
*   **Bias Risks in Hyperparameter Tuning:** Be attentive to bias risks during hyperparameter tuning, setting metrics, and resampling data. Encourage peer review and consultation to align choices with bias mitigation goals.
*   **In-processing Debiasing:** Incorporate fairness into the LLM's design by tuning parameters through retraining optimisation, disentanglement, alignment constraints, and contrastive learning. Retraining can directly reduce bias, and techniques like dropout regularisation can help. Disentanglement methods remove biases while preserving useful information by projecting representations into orthogonal subspaces.
*   **Empirical Risk Minimisation under Fairness Constraints:** Adapt algorithms with built-in safeguards to avoid discrimination by design.

#### Model Testing and Validation

*   **Evaluate for Fairness:** Alongside accuracy, explicitly test and validate models for fairness across different demographic groups.
*   **Metric-Based Fairness:** Operationalise lawful, clearly defined, and justifiable formal metrics of fairness to allocate the distribution of outcomes and error rates for relevant groups. Ensure transparency of these metrics to stakeholders. Understand the difference between group and individual fairness.
*   **Consider Differential Performance:** Justify any differences in the distribution of model outputs or error rates across different groups.
*   **Design Bias Reports:** Practice assessing how bias may play out throughout the different stages of designing AI systems and document findings.

#### System Implementation and Deployment

*   **Implementer Training:** Provide adequate training and support to on-the-ground users for responsible and unbiased deployment. Training should cover the statistical nature and limitations of AI, avoid anthropomorphic portrayals, and emphasise AI's role in assisting, not replacing, human judgment.
*   **Awareness of Implementation Biases:** Train implementers on potential _decision-automation bias (overreliance)_ and _automation-distrust bias_.
*   **Contextual Awareness:** Train implementers to think contextually and holistically about how statistical generalisations apply to individual situations and to consider the unique life circumstances of decision subjects.
*   **User-System Interface Design:** Design user interfaces that encourage active user judgment and situational awareness and make the system's rationale clear and accessible.
*   **Taking Account of Individual Context:** Fair implementation should include considerations of the specific context of each impacted individual when using decision-support systems based on statistical inferences.
*   **Develop a Fairness Position Statement:** Prepare a statement that makes explicit the chosen formal fairness metrics and the rationale behind them in plain language, making it publicly available for review.

#### System Use and Monitoring

*   **Continuous Monitoring:** Continuously monitor the AI system for any new or unforeseen negative effects on people with protected characteristics.
*   **Data Collection and Analysis:** Collect and analyse data to understand and monitor whether the intended benefits are realised, negative impacts are mitigated, and new negative effects have emerged.
*   **Feedback Mechanisms:** Establish mechanisms for feedback from users and affected individuals to identify and address potential biases in practice.
*   **Iterative Improvement:** Be prepared to adapt the way the AI system is used or even stop its use if it leads to unlawful discrimination or unmitigated negative impacts.

#### Ecosystem Considerations

*   **Address Ecosystem-Level Inequities:** Recognise that the AI lifecycle is embedded in wider social systems and that ecosystem-level inequities can steer AI research and innovation in biased ways.
*   **Promote Diversity and Inclusion:** Foster diversity and inclusion on AI project teams to mitigate biases in application decisions and resource allocation.
*   **Consider Research Bias:** Be aware of potential biases in how AI research is funded, conducted, and disseminated, which can lead to gaps in public interest research.

Throughout all stages, it's essential to remember that fairness is not a purely technical construct and requires interdisciplinary analysis involving social, philosophical, and legal perspectives. Abstraction in technical solutions alone can be ineffective if it doesn't account for the broader sociotechnical system. A shift towards a process-oriented and risk-based design that includes social actors with a clear understanding of potential harms is crucial. By embracing a culture of continuous and proactive approach about overall AI safety, practitioners can achieve "safety-by-design".

### Bias Detection throughout the Pipeline

The lifecycle approaches above need evidence and follow-up. Monitoring, detecting and evaluating bias throughout an AI pipeline helps practitioners check whether mitigation measures work and whether new harms emerge. The following guidance describes bias evaluation, continuous monitoring, and recommended tools and libraries.

### Proactive Fairness Monitoring

We view harmful bias as a systemic issue with multiple components. To evaluate bias in a machine learning model, practitioners typically use "protected attributes" to divide a population into groups. According to the EHRC guide, these attributes include age, disability, gender reassignment, pregnancy and maternity (including breastfeeding), race, religion or belief, sex, and sexual orientation {cite}`ehrc_24`. For each protected attribute, we can identify privileged and underprivileged groups based on whether the group has a systematic advantage. Our goal throughout the pipeline is to assess whether any bias occurs that could lead to discrimination at the individual or group level (see [Fairness Notions](#fairness-notions-and-metrics)).

The below table demonstrates bias sources listed in the recent [International AI Safety Report](https://www.gov.uk/government/publications/international-ai-safety-report-2025). The bias sources and descriptions are directly obtained from the report:

| Lifecycle Stage          | Bias Source              | Description  | Example (Credit Scoring Risk) |
|-------------------------|-------------------------|-------------|--------------------------------|
| **Data Collection**      | Sampling Bias          | Certain perspectives, demographics, or groups are overrepresented or underrepresented in the data. | Credit scoring data primarily collected from urban customers may not generalize well to rural populations. |
|                         | Selection Bias         | Only certain data types or contexts are included, limiting representativeness. | Excluding alternative credit data, such as rent or utility payments, may disadvantage individuals without traditional credit history. |
| **Data Annotation**      | Labeller Bias         | Annotators' backgrounds, perspectives, and cultural biases affect their classification of data, influencing the labeling process. | Loan officers manually classifying high-risk applicants may unconsciously rate applicants from certain backgrounds as riskier. |
| **Data Curation**        | Historical Bias        | Reflecting or perpetuating past societal biases within curated data. | Using past loan approval data that historically favored certain demographics may lead to models reinforcing systemic discrimination. |
| **Data Pre-processing**  | Feature Selection Bias | Excluding relevant features from a dataset. | Removing non-traditional financial indicators, like employment stability, can reduce the accuracy of risk assessments for self-employed individuals. |
| **Model Training**       | Label Imbalance       | Unequal representation in labeled data, leading to biased model outputs. | Training a credit scoring model primarily on high-income applicants may cause it to inaccurately assess low-income borrowers. |
| **Deployment Context**   | Contextual Bias       | A model is trained on data from a context that differs from its application, leading to worse outcomes for certain groups. | A credit scoring model trained in a high-income country may not perform well in a developing economy with different financial behaviors. |
| **Evaluation & Validation** | Benchmark Bias      | Evaluation benchmarks favor certain groups or knowledge bases over others. | Testing a credit model primarily on data from prime borrowers may result in poor predictions for subprime borrowers. |
| **Feedback Mechanisms**  | Feedback Loop Bias   | Models learn from biased user feedback, reinforcing initial biases. | A credit scoring system that lowers scores for rejected applicants (assuming they are high-risk) may prevent them from improving their credit over time. |

## Useful Resources

- Tensorflow's Fairness Guidance (https://www.tensorflow.org/responsible_ai/fairness_indicators/guide/guidance) has some practical information on using different notions for different applications.
- Fair ML Book to deep dive into the concepts discussed in this article https://fairmlbook.org/classification.html and https://fairlearn.org/v0.7.0/user_guide/fairness_in_machine_learning.html
- Also Varshney's book: http://www.trustworthymachinelearning.com/
- Visit this course materials: https://github.com/alan-turing-institute/bias-in-AI-course
- Bias and Discrimination in AI: A Cross-Disciplinary Perspective {cite}`ferrer_bias_2021`
- [KPMG, Algorithmic Bias and Financial Services: A Report prepared for Finastra International](https://www.finastra.com/sites/default/files/documents/2021/03/market-insight_algorithmic-bias-financial-services.pdf)
- Bias in AI Course by the Alan Turing Institute: https://github.com/alan-turing-institute/bias-in-AI-course/tree/main
- Bias Self-Assessment Chapter of Turing Commons: https://alan-turing-institute.github.io/turing-commons/skills-tracks/aeg/chapter4/bias/
- Alan Turing Institute has also a set of activity cards to identify bias in early stages of development. https://github.com/alan-turing-institute/turing-commons/blob/resources/resources/activities/bias-and-mitigation-cards.pdf

### Fairness Tools

Fairness in DL development is a major area of interest, but available solutions remain limited. This is generally because achieving fairness requires specialised knowledge and customised solutions.

- For example, [Microsoft RAI Toolbox](https://github.com/microsoft/responsible-ai-toolbox), and 
- [IBM Fair360](https://aif360.res.ibm.com/) provide an all-in-one marketplace for reactive methods rather than offering a proactive monitoring solution. 
- [Fairlearn](https://github.com/fairlearn/fairlearn) is a useful library to quickly and easily call common fairness metrics in fairness assessments.
- [Aequitas](https://github.com/dssg/aequitas.git) easily integrates common fairness techniques into ML code.
- An essential step in identifying bias is checking the data distribution in both raw and processed data. There are effective tools available to analyze feature distribution and identify imbalances. For instance, [**ydata-profiling**](https://github.com/ydataai/ydata-profiling) can generate profiling reports from a pandas DataFrame, and the [**Great Expectations**](https://github.com/great-expectations/great_expectations) library can validate, document, and profile data.