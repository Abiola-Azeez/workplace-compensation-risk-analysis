# Workplace Compensation and Risk Analysis

## Project Overview
This project analyzes workforce compensation data to examine salary distributions, experience-related trends, and variability across organizational departments. Using exploratory data analysis, comparative statistical methods, and regression modeling, the analysis provides a structured assessment of compensation patterns and frames observed variability from a risk monitoring perspective.

## Objectives
- Examine the distributional characteristics of salary and benefits
- Assess compensation variability across departments
- Analyze the relationship between employee experience and compensation
- Interpret outliers and variability as monitoring signals rather than anomalies

## Dataset Description
The dataset contains employee-level information, including:
- Department
- Salary
- Years of experience
- Benefits
- Selected demographic attributes

Prior to analysis, the data was cleaned and standardized to correct categorical inconsistencies, validate numeric fields, and remove incomplete records.

## Methods and Analytical Approach
The analysis follows a structured workflow:

### 1. Data Preparation
- Standardization of categorical variables  
- Numeric validation and coercion  
- Removal of incomplete observations  

### 2. Exploratory Data Analysis
- Histograms and density overlays to assess distribution shape  
- Identification of skewness and non-normality  
- Justification for robust summary techniques  

### 3. Analytical Findings
- Boxplots to compare salary distributions across departments  
- Scatterplots with regression lines to evaluate salary–experience relationships  
- Two-sample t-test comparing Engineering and HR compensation  
- Regression modeling to assess experience as an explanatory factor  

### 4. Risk Interpretation
- Compensation variability and outliers interpreted as contextual review signals  
- Emphasis on monitoring patterns rather than prescriptive intervention  

## Key Findings
- Salary and benefits distributions are right-skewed, with clustering around central compensation bands and extended upper tails.
- Compensation varies across departments, with differences in median levels and dispersion reflecting functional roles and workforce composition.
- A strong positive association exists between employee experience and compensation, consistent with structured progression models.
- Observed outliers are interpreted as expected outcomes of seniority or specialization rather than data errors.

## Risk Perspective
From a risk monitoring standpoint, compensation variability is treated as an indicator for contextual review rather than evidence of irregularity. Differences in dispersion and extreme values may reflect organizational structure, role seniority, or specialized skill premiums. The analysis emphasizes ongoing monitoring to detect structural shifts over time.

## Tools & Technologies
- R
- ggplot2
- Exploratory Data Analysis
- Statistical Testing (t-test)
- Regression Modeling

## Requirements
To run the analysis locally, the following software and R packages are required:
- **R** (version 4.0 or later)
- R packages:
  - dplyr
  - ggplot2
  - psych
  - e1071

Packages can be installed in R using:
```r
install.packages(c("dplyr", "ggplot2", "psych", "e1071"))

```

## How to Run the Analysis

1. Clone or download this repository.
2. Ensure the directory structure is preserved:
   - `data/` contains the dataset
   - `analysis/` contains the R script
3. Open `analysis/workplace_compensation.R` in R or RStudio.
4. Set the working directory to the `analysis/` folder.
5. Run the script sequentially to reproduce the analysis and figures.

The script performs data cleaning, exploratory analysis, comparative analysis, and regression modeling. Figures referenced in the report are generated directly from this workflow.


## Repository Structure

```
├── data/
│ └── workforce_compensation.csv
├── analysis/
│ └── workplace_compensation.R
├── report/
│ └── Workplace_Compensation_and_Risk_Analysis.pdf
└── README.md
```

## Notes

This project is intended to demonstrate analytical reasoning, data preparation, and risk-aware interpretation. Findings are descriptive and do not imply causal relationships or organizational policy recommendations.
