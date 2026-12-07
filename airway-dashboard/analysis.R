# from Bioconductor (BiocManager::install):
library(airway)           # the DATA: 8 RNA-seq samples, ready in R
library(DESeq2)           # the STATISTICS: normalising, PCA, changed genes
library(org.Hs.eg.db)     # a DATABASE of human genes: ID <-> name
library(clusterProfiler)  # what do the genes DO? (next class)
# from CRAN (install.packages):
library(dplyr)            # tables: filter(), arrange()... load it LAST!

dir.create("data", showWarnings = FALSE)   # a folder for the results

data(airway)
airway

assay(airway)[1:3, 1:4]     # the counts: genes × samples (a matrix)
colData(airway)             # the samples: one row per column of the matrix
airway$dex                  # one column of colData: untrt / trt

samples <- data.frame(sample = colnames(airway),
                      cell   = airway$cell,
                      dex    = airway$dex)
samples                                   # 8 rows: look before you save 👀
saveRDS(samples, "data/samples.rds")

colSums(assay(airway)) / 1e6                  # million reads per sample
sum(rowSums(assay(airway)) == 0)              # 30208 genes never seen 🙈

library_sizes <- data.frame(sample        = colnames(airway),
                            million_reads = colSums(assay(airway)) / 1e6,
                            cell          = airway$cell,
                            dex           = airway$dex)
saveRDS(library_sizes, "data/library_sizes.rds")s

dds <- DESeqDataSet(airway, design = ~ cell + dex)   # dds = DESeq data set
dds$dex <- relevel(dds$dex, ref = "untrt")           # untreated = the baseline
vsd <- vst(dds)                                      # variance-stabilised counts
pca <- plotPCA(vsd, intgroup = c("dex", "cell"), returnData = TRUE)
attr(pca, "percentVar")                              # 0.41 0.26
saveRDS(pca, "data/pca.rds")

dds <- DESeq(dds)                       # the statistics, ~10 s
de_table <- as.data.frame(results(dds)) # one row per gene
de_table$gene_id <- rownames(de_table)
de_table$symbol  <- mapIds(org.Hs.eg.db, keys = de_table$gene_id,
                           keytype = "ENSEMBL", column = "SYMBOL")
de_table <- de_table |>
  filter(!is.na(padj), !is.na(symbol)) |>   # drop untestable / unnamed genes
  arrange(padj) |>                          # most significant first
  distinct(symbol, .keep_all = TRUE) |>
  select(symbol, gene_id, baseMean, log2FoldChange, padj)
rownames(de_table) <- NULL
saveRDS(de_table, "data/de_table.rds")

gene_counts <- counts(dds, normalized = TRUE)[de_table$gene_id, ]   # for step 9
saveRDS(gene_counts, "data/gene_counts.rds")

head(de_table, 3)
nrow(de_table)              # 14989 genes
sum(de_table$padj < 0.05)   # 3750 significant

up_genes   <- de_table$gene_id[de_table$padj < 0.05 & de_table$log2FoldChange > 1]
down_genes <- de_table$gene_id[de_table$padj < 0.05 & de_table$log2FoldChange < -1]

go_up   <- enrichGO(up_genes,   universe = de_table$gene_id, OrgDb = org.Hs.eg.db,
                    keyType = "ENSEMBL", ont = "BP")
go_down <- enrichGO(down_genes, universe = de_table$gene_id, OrgDb = org.Hs.eg.db,
                    keyType = "ENSEMBL", ont = "BP")
go_terms <- bind_rows(up   = as.data.frame(go_up),
                      down = as.data.frame(go_down), .id = "direction")
saveRDS(go_terms, "data/go_terms.rds")