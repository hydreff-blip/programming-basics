library (tidyverse)

seqs <- read.csv("data/samples.csv")

#1
seqs |> 
  filter (organism == "Mus musculus") |>
  select(sample, length)

#2
seqs |>
  slice_max(gc_content, n = 3)

#3
seqs <- seqs |>
  mutate (length_kb = length/1000)|>
  arrange(desc(length_kb))

#4
seqs |> 
  group_by(organism) |>
  summarise (n_samples = n(),
             mean_gc = mean(gc_content),
             max_length = max(length))

#5
long <- seqs |> 
  filter (length > 1000) |>
  select(sample, length)
nrow(long)

#bonus
percent <- nrow(long)/nrow(seqs)*100
percent
cat(nrow(long), "samples have length > 1000, this is", percent, "%.")