echo "Downloading Meta Files..."

dirs=$(curl -fsSL "$source_site/meta/dirs.txt")
files=$(curl -fsSL "$source_site/meta/files.txt")

mkdir -p "$app_root"

for dir in $dirs; do
  mkdir -p "$app_root/$dir"
done

download_file() {
  local file="$1"

  echo "Downloading source file: $file"
  curl -fsSL "$source_site/$file" > "$app_root/$file"
  status=$?

  if [ $status -ne 0 ]; then
    echo "Error downloading $file. Exiting."
  fi
}

for file in $files; do
  download_file "$file" &
done

wait

