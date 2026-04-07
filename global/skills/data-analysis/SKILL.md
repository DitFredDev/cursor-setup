---
name: data-analysis
description: Exploratory data analysis workflow for datasets and notebooks. Use when analyzing data, creating visualizations, or building data pipelines.
---

# Exploratory Data Analysis

## Workflow

### 1. Load and Inspect

```python
import pandas as pd

df = pd.read_csv("data.csv")
print(f"Shape: {df.shape}")
print(f"Columns: {list(df.columns)}")
df.head()
```

- Check shape, columns, and first few rows.
- Identify what each column represents.

### 2. Data Quality

```python
df.info()
df.isnull().sum()
df.duplicated().sum()
df.describe()
```

- Check for nulls, duplicates, and unexpected values.
- Identify data types — are they correct?
- Look at value distributions: min, max, mean, std.

### 3. Univariate Analysis

- Plot distributions for numeric columns (histograms, box plots).
- Plot value counts for categorical columns (bar charts).
- Identify outliers and skewed distributions.

### 4. Bivariate Analysis

- Correlation matrix for numeric features.
- Scatter plots for relationships between key variables.
- Group-by aggregations for categorical vs numeric.

### 5. Hypothesize

- Based on patterns observed, form hypotheses.
- Document: "It looks like X correlates with Y, possibly because Z."
- Identify what further analysis or data would confirm/deny.

### 6. Document Findings

- Summarize key findings in markdown cells.
- Include: data quality issues found, key distributions, notable patterns, recommended next steps.
- Save cleaned data if preprocessing was done.

## Guidelines

- Always set random seeds for reproducibility.
- Use `%matplotlib inline` at the top.
- Label all chart axes and add titles.
- Don't over-plot — sample large datasets for visualization.
- Keep notebooks linear: top-to-bottom execution should work.
