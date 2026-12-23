chmod +x "$app_root/${app_target}"

printf "\n"

add_alias() {
  echo "Adding alias to your shell configuration file..."

  shell_config="$HOME/.bashrc"

  if [ "$SHELL" = "/bin/zsh" ]; then
    shell_config="$HOME/.zshrc"
  fi

  local app_root_name=$(printf "%s" "$app_name" \
    | tr '[:lower:]' '[:upper:]'
  )

  echo "" >> "$shell_config"
  echo "# ${app_title} alias" >> "$shell_config"
  echo "" >> "$shell_config"
  echo "export ${app_root_name}_ROOT='$app_root'" >> "$shell_config"
  echo "alias ${app_name}='${app_root}/${app_target}'" >> "$shell_config"
  echo "" >> "$shell_config"

  printf "Added alias to $shell_config.\n\n"
  printf "Run: source $shell_config\n"
}

# if [ -n "$PATH_ROOT" ]; then
#   printf "Alias already exists.\n\n"
# else
#   add_alias
# fi

# echo "Run: $app_name"
# echo ""

