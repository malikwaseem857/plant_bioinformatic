# how to download tair10.1 genome using wget from NCBI

wget https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/001/735/GCF_000001735.4_TAIR10.1/GCF_000001735.4_TAIR10.1_genomic.fna.gz \
    -0 tair10.1_genomic.fna.gz
wget https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/001/735/GCF_000001735.4_TAIR10.1/GCF_000001735.4_TAIR10.1_genomic.gff.gz \
    -O tair10.1_genomic.gff.gz
wget https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/001/735/GCF_000001735.4_TAIR10.1/GCF_000001735.4_TAIR10.1_genomic.gtf.gz \
    -O tair10.1_genomic.gtf.gz
wget https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/001/735/GCF_000001735.4_TAIR10.1/GCF_000001735.4_TAIR10.1_protein.faa.gz \
    -O tair10.1_protein.faa.gz

gunzip tair10.1_genomic.fna.gz
gunzip tair10.1_genomic.gff.gz
gunzip tair10.1_genomic.gtf.gz
gunzip tair10.1_protein.faa.gz

# create a directory to store the genome files
mkdir -p tair10.1_genome
mv tair10.1_genomic.fna tair10.1_genome.gff tair10.1_genome.gtf tair10.1_genome/ tair10.1_protein.faa tair10.1_genome/


# download and save TRIR12
wget  https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/978/657/495/GCA_978657495.1_TAIR12/GCA_978657495.1_TAIR12_genomic.fna.gz \
    -O tair12_genomic.fna.gz
wget  https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/978/657/495/GCA_978657495.1_TAIR12/GCA_978657495.1_TAIR12_genomic.gff.gz \
    -O tair12_genomic.gff.gz
wget  https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/978/657/495/GCA_978657495.1_TAIR12/GCA_978657495.1_TAIR12_genomic.gtf.gz \
    -O tair12_genomic.gtf.gz
wget  https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/978/657/495/GCA_978657495.1_TAIR12/GCA_978657495.1_TAIR12_protein.faa.gz \
    -O tair12_protein.faa.gz

gunzip tair12_genomic.fna.gz
gunzip tair12_genomic.gff.gz
gunzip tair12_genomic.gtf.gz
gunzip tair12_protein.faa.gz
mkdir -p tair12_genome
mv tair12_genomic.fna tair12_genomic.gff tair12_genomic.gtf tair12_genome/ tair12_protein.faa tair12_genome/

