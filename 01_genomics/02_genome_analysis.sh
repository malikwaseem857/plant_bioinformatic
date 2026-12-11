# Installation of required tools
conda create -n plantgenome -y
conda activate plantgenome
conda install -c bioconda samtools seqkit -y


# TAIR 10.1 genome and annotation files analysis
# 1) Chromosome names and lengths
samtools faidx tair10.1_genome/tair10.1_genomic.fna
cut -f1,2 tair10.1_genome/tair10.1_genomic.fna.fai

# 2) Base composition (GC) per chromosome
seqkit fx2tab -n -g -l tair10.1_genome/tair10.1_genomic.fna 

# 3) Content protein-coding genes in the annotation file
awk -F'\t' '$3=="gene"' tair10.1_genome/tair10.1_genomic.gff \
    | grep -c 'gene_biotype=protein_coding'


# 4) Gene per chromosome
awk '$3=="gene" {print $1}' tair10.1_genome/tair10.1_genomic.gff \
    | sort | uniq -c


# TAIR12 genome and annotation file analysis
# 1) Chromosome names and lengths
samtools faidx tair12_genome/tair12_genomic.fna
cut -f1,2 tair12_genome/tair12_genomic.fna.fai

# 2) Length and GC content per chromosome
seqkit fx2tab -n -l -g tair12_genome/tair12_genomic.fna

# 3) Count protein-coding genes in the annotation file
awk -F'\t' '$3=="gene"' tair12_genome/tair12_genomic.gff \
    | grep -c 'gene_biotype=protein_coding'

# 4) Genes per chromosome
awk -F'\t' '$3=="gene" {print $1}' tair12_genome/tair12_genomic.gff \
    | sort | uniq -c



# to save the results in a file
mkdir -p results

for v in tair10.1 tair12; do
    fna=${v}_genome/${v}_genomic.fna
    gff=${v}_genome/${v}_genomic.gff

    echo "########## $v ##########"

    echo "== Chromosome names and lengths =="
    samtools faidx "$fna"
    cut -f1,2 "$fna.fai"

    echo
    echo "== Name, length and GC% =="
    seqkit fx2tab -n -l -g "$fna"

    echo
    echo "== Protein-coding genes =="
    awk -F'\t' '$3=="gene"' "$gff" | grep -c 'gene_biotype=protein_coding'

    echo
    echo "== Genes per chromosome =="
    awk -F'\t' '$3=="gene" {print $1}' "$gff" | sort | uniq -c
    echo
done | tee results/genome_summary.txt