dna <- "atgcgcattagcggataa"

#1
dna <- toupper(dna)
dna

#2
nchar(dna)

#3
substr(dna, 1,3)
substr(dna, nchar(dna)-2, nchar(dna))

#4
grepl("TAA", dna)

#5
split <- strsplit(dna, "")[[1]]
count_C = 0
count_G = 0
for (char in split) {
  if (char == "C") {
    count_C <- count_C+1
  }
  if (char == "G") {
    count_G <- count_G+1
  }
}

GC <- (count_C + count_G)/nchar(dna)*100
GC

#6
cat(nchar(dna), 'b.p., CG content =', GC, "%\n")

#bonus
gsub("T", "U", dna)
rev_split <- rev(split)
reverse <- paste(c(rev_split), collapse = "")
reverse