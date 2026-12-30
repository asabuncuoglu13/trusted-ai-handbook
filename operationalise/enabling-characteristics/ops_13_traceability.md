# Traceability and Dependency Management

We should aim for developing a tracable supply chain management for our ML codebase, so that we can easily identify the source when a vulnerability occurs. To create a "traceability" plan for effectively tracing vulnerabilities, an interdisciplinary ML team can follow these steps:

1. **Establish Version Control and Logging:** Use tools like Git for code and DVC for data checkpoints. You should ensure logging key steps in the ML lifecycle, including data preprocessing, training runs, hyperparameters, and results.
2. **Document End-to-End Processes:** Maintain detailed records of data sources, preprocessing steps, model architectures, and evaluation protocols. Use lineage tools (such as W&B, MLflow, Neptune) to track experiments.
3. **Data Provenance Tracking:** Log the origin, transformations, and usage of datasets. Ensure metadata includes timestamps, contributors, and dataset versions. Choose a dataset recording format and stick with it for all datasets used in the training process.
4. **Dependency Management:** Use standardised approaches such as Bill of Materials (SBOM, AIBOM) to manage dependencies of codebase. Run regular vulnerability analysis for these dependencies.
5. **Monitor and Audit Changes:** Implement change logs for updates to data, model parameters, or deployment environments. Regularly audit changes to identify potential vulnerability sources.
6. **Enable Root Cause Analysis:** Build diagnostic tools to reproduce model predictions, including intermediate outputs, feature importance, and model decision pathways. Include input-output mappings in the logging system for debugging.

**TODO:**

- [ ] AI Supply Chain Management is a complex topic that links engineering practices, risk management, and sovereignity. Add those perspectives with a digital public infrastructure focus.