# Arabidopsis thaliana genome analysis: TAIR10.1 and TAIR12

This repository contains my first command-line analysis of plant genomes. I compare basic genome and annotation statistics for two assemblies of *Arabidopsis thaliana*, TAIR10.1 and TAIR12.

## Learning source and thanks

I am learning plant bioinformatics from Dr. Muhammad Aammar Tufail (Codanics). Thank you, Dr. Aammar, for teaching this course. The course material is courtesy of Dr. Aammar Tufail and Codanics.

Playlist (Urdu/Hindi): [Plant Bioinformatics Complete Course](https://www.youtube.com/playlist?list=PLbzomDKmnHgY)

The series is ongoing, and I will update this repository as I learn.

## Workflow

```mermaid
flowchart TD
    A[Download genome and annotation files] --> B[Set up conda environment with samtools and seqkit]
    B --> C[Index FASTA with samtools faidx]
    C --> D[Sequence names and lengths]
    C --> E[GC content with seqkit]
    B --> F[Count genes from GFF with awk]
    D --> G[results/genome_summary.txt]
    E --> G
    F --> G
```

## What I did

1. Downloaded the genome (FASTA), annotation (GFF, GTF) and protein (FAA) files.
2. Created a conda environment and installed samtools and seqkit.
3. Indexed each genome and listed sequence names and lengths.
4. Calculated the length and GC content of each sequence.
5. Counted protein-coding genes and genes per chromosome from the GFF files.
6. Saved the results for both assemblies to one text file.

## Repository contents

| File | Purpose |
|---|---|
| `01_script_download.sh` | Downloads the data |
| `02_genome_analysis.sh` | Runs the analysis for both assemblies |
| `results/genome_summary.txt` | Output of the analysis |

Genome files are not included because of their size.

## How to run

```bash
conda create -n plantgenome -y
conda activate plantgenome
conda install -c conda-forge -c bioconda samtools seqkit -y

bash 01_script_download.sh
bash 02_genome_analysis.sh
```

The analysis script expects these files:

```
tair10.1_genome/tair10.1_genomic.fna
tair10.1_genome/tair10.1_genomic.gff
tair12_genome/tair12_genomic.fna
tair12_genome/tair12_genomic.gff
```

## Author

Waseem Akram, plant bioinformatics enthusiast
