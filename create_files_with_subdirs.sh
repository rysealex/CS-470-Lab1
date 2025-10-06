# Alex Ryse - Lab1 CS470

# get the current datetime
datetime=$(date +%m-%d-%Y_%H:%M)

# main directory name
main_dir=$datetime

# create main directory
mkdir $main_dir

# prefixes for subdirectories and files
sub_dir_prefix="file"
file_prefix="tuser"

# array of 10 unique programming language names
languages=("Python" "Java" "C" "C++" "C#" "JavaScript" "TypeScript" "SQL" "PHP" "Ruby")

# generate 10 subdirectories
for i in {101..110}; do
  sub_dir="$main_dir/$sub_dir_prefix$i"
  mkdir "$sub_dir"
  # for each subdirectory, create 10 files with unique programming language names
  for j in {501..510}; do
    echo "${languages[$((j-501))]}" > "$sub_dir/$file_prefix$j.txt"
  done
done