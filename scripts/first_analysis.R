#1
vec <- c(25, 50, 120, 35, 70, 190)

#2
mean(vec)
max(vec)
sort(vec)

#3
vec[vec > 100]

#4
seqs <- data.frame(
  name = c("seq1", "seq2", "seq3", "seq4", "seq5", "seq6"),
  length <- vec,
  gc = c(0.42, 0.55, 0.6, 0.34, 0.67, 0.56)
)

#5
seqs$gc_percent <- seqs$gc * 100

#6
seqs[seqs$gc_percent > 50, ]

#7
summary(seqs)