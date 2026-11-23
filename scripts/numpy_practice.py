import numpy as np
import pandas as pd

df = pd.read_csv("data/samples.csv")
#lengths = df["length"].to_numpy()

#print(np.mean(lengths))
#print(np.median(lengths))
#print(np.std(lengths))

#lengths_kb = lengths/1000
#print(lengths_kb)

#print(lengths[lengths > 1000])

import matplotlib.pyplot as plt

fig, ax = plt.subplots()             # 1. an empty canvas
ax.hist(df["gc_content"], bins=6, color = "green")    # 2. draw something
ax.set_xlabel("GC content (%)")      # 3. label it
ax.set_ylabel("Number of samples")
ax.set_title("GC content distribution")

plt.show()                           # 4. show it

#ax.scatter(df["length"], df["gc_content"])
#ax.set_xlabel("Length")
#ax.set_ylabel("CG content (%)")
#plt.show()
#fig.savefig("result/Length_to_gc1", dpi=150, bbox_inches="tight")

#mean_gc = df.groupby("organism")["gc_content"].mean()
#ax.bar(mean_gc.index, mean_gc.values)