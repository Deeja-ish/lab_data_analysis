# Chemical Laboratory Batch & Purity Data Analysis in R

An exploratory data analysis (EDA) and data wrangling pipeline in R for chemical synthesis logs, HPLC/GC-MS analytical measurements, and batch purity correlations.

---

## 📌 Table of Contents

1. [Overview](#-overview)
2. [Key Features](#-key-features)
3. [Data Wrangling & Cleaning Pipeline](#-data-wrangling--cleaning-pipeline)
4. [Statistical Analysis & Data Visualization](#-statistical-analysis--data-visualization)
5. [Project Structure](#-project-structure)
6. [Setup & Execution](#-setup--execution)

---

## 🔬 Overview

This project analyzes synthetic chemical manufacturing sample logs and analytical chromatography data (HPLC and GC-MS) using **R** and the **tidyverse** ecosystem. It merges multi-table lab logs, handles missing values and inconsistent casing, performs statistical summaries, and explores correlations between chemical process parameters (temperature, reaction time, pressure, catalyst loading) and output purity percentage.

---

## ✨ Key Features

- **Synthetic Lab Data Generation**: Generates 80 sample chemical synthesis records across 5 distinct reaction types (*Esterification*, *Oxidation*, *Neutralisation*, *Polymerisation*, *Hydrogenation*).
- **Data Wrangling & Sanitization**:
  - Removes leading/trailing whitespace (`trimws()`) in tracking IDs.
  - Standardizes casing discrepancies (e.g., `'hplc'` vs. `'HPLC'`).
  - Handles missing purity values by imputing relative peak areas derived from HPLC/GC-MS total peak ratios.
  - Deduplicates records and joins sample logs with analysis logs via `left_join()`.
- **Exploratory Data Analysis (EDA)**:
  - Purity distribution analysis via histograms and boxplots.
  - Reaction type yield summaries (mean, median, standard deviation).
  - Scatter plots examining temperature, pressure, catalyst loading, and reaction time dependencies.
  - Pearson correlation matrix calculation across numerical process features.

---

## 🛠 Data Wrangling & Cleaning Pipeline

The `create_sample_Log.R` script executes the following workflow:

```mermaid
graph TD
    A[Raw Sample Log] --> C1[Sanitize Whitespace trimws]
    B[Raw Analysis Log] --> C2[Standardize Casing UPPER/TRIM]
    C2 --> C3[Impute Missing Purity from Peak Areas]
    C1 & C3 --> JOIN[left_join by Sample_ID]
    JOIN --> CLEAN[Cleaned Dataset sample_analysis_log.csv]
    CLEAN --> EDA[ggplot2 Visualizations & Pearson Correlation]
```

---

## 📊 Statistical Analysis & Data Visualization

The script builds several **ggplot2** visualizations:
- **Purity Percentage Distribution**: Histogram showing overall chemical batch purity spread.
- **Reaction Type Comparison**: Bar plot & boxplots comparing mean purity and variance across reaction categories.
- **Parametric Scatter Plots**: Evaluates individual effects of:
  - Reaction Temperature (°C) vs. Purity (%)
  - Reactor Pressure (atm) vs. Purity (%)
  - Catalyst Loading (%) vs. Purity (%)
  - Reaction Duration (min) vs. Purity (%)
- **Pearson Correlation Matrix**: Quantifies linear relationships across all numerical process parameters.

---

## 📁 Project Structure

```text
lab_data_analysis/
│
├── create_sample_Log.R       # Complete R script (Data generation, cleaning, joins & ggplot2 visualizations)
├── sample_log.csv            # Processed sample log table
├── analysis_log.csv          # Processed HPLC/GC-MS analytical log table
├── sample_analysis_log.csv   # Merged dataset used for final visualization
└── lab_data_analysis.Rproj   # RStudio Project File
```

---

## 🚀 Setup & Execution

### Prerequisites

- **R (v4.0+)**
- **RStudio** (recommended)

### Required R Packages

Install the required R packages via console:

```R
install.packages(c("tidyverse", "dplyr", "ggplot2", "readr"))
```

### Running the Analysis

Open RStudio or execute from your terminal:

```bash
Rscript create_sample_Log.R
```

---

## 📄 License

Maintained for chemical data analytics and quality assurance research.
