# Create conda environment to run eggnog
conda create -n eggnog python=3.11 -y
conda activate eggnog
conda install pandas
conda install -c conda-forge -c bioconda eggnog-mapper -y

# Run eggnog-mapper on psychromonas faa files
screen -S psychromonas_eggnog

input_dir="/scratch/wchorlian/genomes/psychromonas_genomes/prodigal_results"
output_dir="/scratch/wchorlian/genomes/psychromonas_genomes/eggnog_results"
data_dir="/data_store/eggnog_db"
mkdir -p "$output_dir"
for faa in "$input_dir"/*.faa; do
    [ -e "$faa" ] || continue
    name=$(basename "$faa" .faa)
    echo "Processing $name"
    emapper.py \
        -i "$faa" \
        --itype proteins \
        --data_dir "$data_dir" \
        -o "$name" \
        --output_dir "$output_dir" \
        --cpu 8
done

# Compile psychromonas eggnog mapper results into csv file
cd /scratch/wchorlian/genomes/psychromonas_genomes/eggnog_results

python3 - <<'PY'
import pandas as pd
import glob
from io import StringIO
import os
files = glob.glob("*.emapper.annotations")
dfs = []
for file in files:
    with open(file) as f:
        lines = f.readlines()
    # Find the annotation column header
    header_index = next(
        i for i, line in enumerate(lines)
        if line.startswith("#query")
    )
    # Remove the leading # from the first column name
    lines[header_index] = lines[header_index].lstrip("#")
    df = pd.read_csv(
        StringIO("".join(lines[header_index:])),
        sep="\t"
    )
    df["Genome"] = os.path.basename(file).replace(
        ".emapper.annotations", ""
    )
    dfs.append(df)
combined = pd.concat(dfs, ignore_index=True)
combined.to_csv(
    "psychromonas_combined_annotations.csv",
    index=False
)
print("Files combined:", len(files))
print("Total proteins:", len(combined))
print("Output: psychromonas_combined_annotations.csv")
PY

# Run eggnog-mapper on shewanella faa files
screen -S shewanella_eggnog

input_dir="/scratch/wchorlian/genomes/shewanella_genomes/prodigal_results"
output_dir="/scratch/wchorlian/genomes/shewanella_genomes/eggnog_results"
data_dir="/data_store/eggnog_db"
mkdir -p "$output_dir"
for faa in "$input_dir"/*.faa; do
    [ -e "$faa" ] || continue
    name=$(basename "$faa" .faa)
    echo "Processing $name"
    emapper.py \
        -i "$faa" \
        --itype proteins \
        --data_dir "$data_dir" \
        -o "$name" \
        --output_dir "$output_dir" \
        --cpu 8
done

# Compile shewanella eggnog mapper results into csv file
cd /scratch/wchorlian/genomes/shewanella_genomes/eggnog_results

python3 - <<'PY'
import pandas as pd
import glob
from io import StringIO
import os
files = glob.glob("*.emapper.annotations")
dfs = []
for file in files:
    with open(file) as f:
        lines = f.readlines()
    # Find the annotation column header
    header_index = next(
        i for i, line in enumerate(lines)
        if line.startswith("#query")
    )
    # Remove the leading # from the first column name
    lines[header_index] = lines[header_index].lstrip("#")
    df = pd.read_csv(
        StringIO("".join(lines[header_index:])),
        sep="\t"
    )
    df["Genome"] = os.path.basename(file).replace(
        ".emapper.annotations", ""
    )
    dfs.append(df)
combined = pd.concat(dfs, ignore_index=True)
combined.to_csv(
    "shewanella_combined_annotations.csv",
    index=False
)
print("Files combined:", len(files))
print("Total proteins:", len(combined))
print("Output: shewanella_combined_annotations.csv")
PY

# Run eggnog-mapper on colwelia faa files
screen -S colwellia_eggnog

input_dir="/scratch/wchorlian/genomes/colwellia_genomes/prodigal_results"
output_dir="/scratch/wchorlian/genomes/colwellia_genomes/eggnog_results"
data_dir="/data_store/eggnog_db"
mkdir -p "$output_dir"
for faa in "$input_dir"/*.faa; do
    [ -e "$faa" ] || continue
    name=$(basename "$faa" .faa)
    echo "Processing $name"
    emapper.py \
        -i "$faa" \
        --itype proteins \
        --data_dir "$data_dir" \
        -o "$name" \
        --output_dir "$output_dir" \
        --cpu 8
done

# Compile colwellia eggnog mapper results into csv file
cd /scratch/wchorlian/genomes/colwellia_genomes/eggnog_results

python3 - <<'PY'
import pandas as pd
import glob
from io import StringIO
import os
files = glob.glob("*.emapper.annotations")
dfs = []
for file in files:
    with open(file) as f:
        lines = f.readlines()
    # Find the annotation column header
    header_index = next(
        i for i, line in enumerate(lines)
        if line.startswith("#query")
    )
    # Remove the leading # from the first column name
    lines[header_index] = lines[header_index].lstrip("#")
    df = pd.read_csv(
        StringIO("".join(lines[header_index:])),
        sep="\t"
    )
    df["Genome"] = os.path.basename(file).replace(
        ".emapper.annotations", ""
    )
    dfs.append(df)
combined = pd.concat(dfs, ignore_index=True)
combined.to_csv(
    "colwellia_combined_annotations.csv",
    index=False
)
print("Files combined:", len(files))
print("Total proteins:", len(combined))
print("Output: colwellia_combined_annotations.csv")
PY

# Run eggnog-mapper on moritella faa files
screen -S moritella_eggnog

input_dir="/scratch/wchorlian/genomes/moritella_genomes/prodigal_results"
output_dir="/scratch/wchorlian/genomes/moritella_genomes/eggnog_results"
data_dir="/data_store/eggnog_db"
mkdir -p "$output_dir"
for faa in "$input_dir"/*.faa; do
    [ -e "$faa" ] || continue
    name=$(basename "$faa" .faa)
    echo "Processing $name"
    emapper.py \
        -i "$faa" \
        --itype proteins \
        --data_dir "$data_dir" \
        -o "$name" \
        --output_dir "$output_dir" \
        --cpu 8
done

# Compile moritella eggnog mapper results into csv file
cd /scratch/wchorlian/genomes/moritella_genomes/eggnog_results

python3 - <<'PY'
import pandas as pd
import glob
from io import StringIO
import os
files = glob.glob("*.emapper.annotations")
dfs = []
for file in files:
    with open(file) as f:
        lines = f.readlines()
    # Find the annotation column header
    header_index = next(
        i for i, line in enumerate(lines)
        if line.startswith("#query")
    )
    # Remove the leading # from the first column name
    lines[header_index] = lines[header_index].lstrip("#")
    df = pd.read_csv(
        StringIO("".join(lines[header_index:])),
        sep="\t"
    )
    df["Genome"] = os.path.basename(file).replace(
        ".emapper.annotations", ""
    )
    dfs.append(df)
combined = pd.concat(dfs, ignore_index=True)
combined.to_csv(
    "moritella_combined_annotations.csv",
    index=False
)
print("Files combined:", len(files))
print("Total proteins:", len(combined))
print("Output: moritella_combined_annotations.csv")
PY

# Run eggnog-mapper on moritella faa files
screen -S photobacterium_eggnog

input_dir="/scratch/wchorlian/genomes/photobacterium_genomes/prodigal_results"
output_dir="/scratch/wchorlian/genomes/photobacterium_genomes/eggnog_results"
data_dir="/data_store/eggnog_db"
mkdir -p "$output_dir"
for faa in "$input_dir"/*.faa; do
    [ -e "$faa" ] || continue
    name=$(basename "$faa" .faa)
    echo "Processing $name"
    emapper.py \
        -i "$faa" \
        --itype proteins \
        --data_dir "$data_dir" \
        -o "$name" \
        --output_dir "$output_dir" \
        --cpu 8
done

# Compile photobacterium eggnog mapper results into csv file
cd /scratch/wchorlian/genomes/photobacterium_genomes/eggnog_results

python3 - <<'PY'
import pandas as pd
import glob
from io import StringIO
import os
files = glob.glob("*.emapper.annotations")
dfs = []
for file in files:
    with open(file) as f:
        lines = f.readlines()
    # Find the annotation column header
    header_index = next(
        i for i, line in enumerate(lines)
        if line.startswith("#query")
    )
    # Remove the leading # from the first column name
    lines[header_index] = lines[header_index].lstrip("#")
    df = pd.read_csv(
        StringIO("".join(lines[header_index:])),
        sep="\t"
    )
    df["Genome"] = os.path.basename(file).replace(
        ".emapper.annotations", ""
    )
    dfs.append(df)
combined = pd.concat(dfs, ignore_index=True)
combined.to_csv(
    "photobacterium_combined_annotations.csv",
    index=False
)
print("Files combined:", len(files))
print("Total proteins:", len(combined))
print("Output: photobacterium_combined_annotations.csv")
PY
