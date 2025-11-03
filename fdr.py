import pandas as pd
from statsmodels.stats.multitest import multipletests

# read
df = pd.read_csv("positive.txt", sep=r"\s+")

#BH
pvals = df["p_value"].values
reject, pvals_corrected, _, _ = multipletests(pvals, method='fdr_bh')

# add
df["FDR"] = pvals_corrected
df["Significant(FDR<0.05)"] = reject

# output
df.to_csv("positive_fdr.txt", sep="\t", index=False)


