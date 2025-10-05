# A/B Test Analysis — Website Experiment

## Overview
This project demonstrates an end-to-end A/B test workflow using SQL, Python, and Excel.

## Files
- `data/ab_test_data.csv`: synthetic website experiment data
- `sql/ab_test_queries.sql`: SQL for group summaries
- `notebooks/`: Jupyter notebooks for each analysis step
- `src/ab_test_analysis.py`: helper for t-test summary
- `requirements.txt`: dependencies list

## How to Run
1. Install dependencies: `pip install -r requirements.txt`
2. Open and run notebooks sequentially (01 → 03)
3. Excel report saved to `data/ab_test_summary.xlsx`

## Method
Independent two-sample t-test (`scipy.stats.ttest_ind`) tests whether conversion differs significantly.

## Example Results
- Control conversion ≈ 17%
- Variant conversion ≈ 23%
- Significant if p < 0.05

Dataset is simulated for demo purposes.
