library(ape)
library(phangorn)

# Read aligned FASTA
alignment <- read.phyDat("data/processed/aligned.fasta", format = "fasta")

# Compute distance matrix and NJ tree
dist_matrix <- dist.ml(alignment)
tree_nj <- NJ(dist_matrix)

# Maximum Likelihood tree
fit <- pml(tree_nj, data = alignment)
fit_opt <- optim.pml(
  fit,
  model = "GTR",
  optInv = TRUE,
  optGamma = TRUE
)

# Clean tip labels
fit_opt$tree$tip.label <- sub("\\s+.*", "", fit_opt$tree$tip.label)

# Bootstrap support
set.seed(123)
bs <- bootstrap.pml(fit_opt, bs = 100)

# Save Newick tree
write.tree(fit_opt$tree, "results/trees/phylogenetic_tree.nwk")

# Save PDF figure
pdf("results/figures/phylogenetic_tree.pdf", width = 8, height = 10)
plotBS(fit_opt$tree, bs, p = 50)
dev.off()

print("Phylogenetic tree saved to results/trees and results/figures")
