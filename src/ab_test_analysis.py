import pandas as pd
from scipy import stats

def ab_test_summary(df):
    summary = df.groupby('Group')['Clicked'].agg(['mean','count'])
    control_conv = summary.loc['control','mean']
    variant_conv = summary.loc['variant','mean']
    control_data = df.loc[df['Group']=='control','Clicked']
    variant_data = df.loc[df['Group']=='variant','Clicked']
    t_stat, p_val = stats.ttest_ind(control_data, variant_data)
    return control_conv, variant_conv, t_stat, p_val
