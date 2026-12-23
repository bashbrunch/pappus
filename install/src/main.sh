#!/bin/bash

set -e

export app_name="pappus"
export app_title="Pappus"
export app_target="pappus.sh"
export app_root="./pappus"
export PATH_ROOT=$PAPPUS_ROOT

if [ -n "$PATH_ROOT" ]; then
  export app_root="$PATH_ROOT"
fi

export brunch_site="https://bashbrunch.attaditya.space/${app_name}"
export source_site="$brunch_site"

printf "${app_title} Installer Script\n\n"

if [ -d "$app_root/data" ]; then
  mv "$app_root/data" "$app_root.data"
fi

if [ -d "$app_root/extensions" ]; then
  mv "$app_root/extensions" "$app_root.extensions"
fi

rm -rf "$app_root"
mkdir -p "$app_root"

if [ -d "$app_root.data" ]; then
  mv "$app_root.data" "$app_root/data"
fi

if [ -d "$app_root.extensions" ]; then
  mv "$app_root.extensions" "$app_root/extensions"
fi

mkdir -p "$app_root"
script_site="$brunch_site/install/src"

curl -fsSL "$script_site/pre.sh" | bash -s -- $@
curl -fsSL "$script_site/download.sh" | bash -s -- $@
curl -fsSL "$script_site/post.sh" | bash -s -- $@

printf "Installation complete!\n\n"

