rule all:
    input:
        "results/trees/phylogenetic_tree.nwk",
        "results/figures/phylogenetic_tree.pdf"

rule gb_to_fasta:
    input:
        "data/raw/practice_FASTA_sequences.gb"
    output:
        "data/processed/sequences.fasta"
    conda:
        "environment.yml"
    shell:
        "python scripts/gb_to_fasta.py"

rule align:
    input:
        "data/processed/sequences.fasta"
    output:
        "data/processed/aligned.fasta"
    conda:
        "environment.yml"
    shell:
        "mafft --auto {input} > {output}"

rule phylogeny:
    input:
        "data/processed/aligned.fasta"
    output:
        "results/trees/phylogenetic_tree.nwk",
        "results/figures/phylogenetic_tree.pdf"
    conda:
        "environment.yml"
    shell:
        "Rscript scripts/phylogeny.R"
