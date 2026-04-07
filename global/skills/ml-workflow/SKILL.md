---
name: ml-workflow
description: End-to-end machine learning pipeline workflow. Use when building ML models, training pipelines, running experiments, evaluating models, or deploying ML systems. Covers data preparation, feature engineering, model selection, training, evaluation, and deployment.
---

# ML Pipeline Workflow

## 1. Data Preparation

- Load data and check quality: nulls, duplicates, class imbalance.
- Split into train/val/test with fixed seeds BEFORE any preprocessing.
- Document assumptions: expected schema, value ranges, known issues.
- Never look at test data during development. Use validation set for tuning.

## 2. Feature Engineering

- Create features from domain knowledge first, automated methods second.
- Normalize/scale numeric features. Encode categoricals (one-hot, label, target encoding).
- Handle missing values explicitly: impute, flag, or drop with documented rationale.
- Keep all transformations as reproducible pipeline steps (sklearn Pipeline, or equivalent).
- Fit transformers on training data only, then transform val/test.

## 3. Model Selection

- Start with a simple baseline (logistic regression, decision tree, mean predictor).
- Always compare against the baseline. Report relative improvement.
- Document why each model was tried and what you learned.
- Don't jump to complex models before simple ones have been evaluated.

## 4. Training

- Pin ALL random seeds: Python, NumPy, framework (PyTorch/TF), CUDA.
- Log hyperparameters BEFORE training starts.
- Save checkpoints at regular intervals.
- Use early stopping when appropriate to prevent overfitting.
- Monitor training and validation metrics in real-time.

## 5. Evaluation

- Use metrics appropriate to the problem:
  - Classification: precision, recall, F1, AUC-ROC, confusion matrix
  - Regression: MAE, RMSE, R-squared
  - Ranking: NDCG, MAP
- Look at failure cases, not just aggregate numbers.
- Check for data leakage: is test performance suspiciously close to training?
- Evaluate on test set only once, at the very end.

## 6. Experiment Tracking

- Log for every experiment: config, hyperparameters, metrics, observations.
- Use MLflow, Weights & Biases, or even a simple CSV — anything beats nothing.
- Record negative results: "Tried X, didn't work because Y."
- Tag experiments with dates and descriptions.

## 7. Deployment

- Version the model artifact (file, registry, or model store).
- Add input validation: check types, ranges, required fields before inference.
- Monitor for data drift: compare production input distributions to training data.
- Have a rollback plan: keep the previous model version available.
- Log predictions for debugging and future retraining.

## Anti-patterns

- Don't tune on test data. Ever.
- Don't use accuracy as the sole metric for imbalanced datasets.
- Don't skip the baseline. You need something to compare against.
- Don't hardcode hyperparameters. Use config files or argument parsers.
- Don't train without version-controlling the code AND data.
