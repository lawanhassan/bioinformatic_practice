from Bio import SeqIO

input_file = "data/raw/practice_FASTA_sequences.gb"
output_file = "data/processed/sequences.fasta"

with open(output_file, "w") as out_handle:
    for record in SeqIO.parse(input_file, "genbank"):
        SeqIO.write(record, out_handle, "fasta")

print(f"FASTA file saved to {output_file}")
