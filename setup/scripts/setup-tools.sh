#!/usr/bin/env bash
set -euo pipefail

dry_run=false
product_name=""
product_name_supplied=false
while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) dry_run=true; shift ;;
    --product-name)
      [[ $# -ge 2 ]] || { echo "--product-name requires a value." >&2; exit 2; }
      product_name=$2; product_name_supplied=true; shift 2 ;;
    --help|-h)
      echo "Usage: bash setup/scripts/setup-tools.sh [--product-name pied-piper] [--dry-run]"
      exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done

fail() { echo "Error: $*" >&2; exit 1; }
run() {
  printf '+ '; printf '%q ' "$@"; printf '\n'
  if ! "$dry_run"; then "$@"; fi
}

case "$(uname -s)" in
  Darwin|Linux) ;;
  *) fail "Use setup/scripts/setup-tools.ps1 on Windows." ;;
esac
case "$(uname -m)" in
  x86_64|arm64|aarch64) ;;
  *) fail "Homebrew requires a supported 64-bit Intel or ARM machine." ;;
esac

repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd -P)
[[ -d "$repo_root/terragrunt" ]] || fail "Keep this script inside the repository's setup/scripts directory."
product_configs=()
for config in \
  "$repo_root"/terragrunt/aws/accounts/*/*/product/product.hcl \
  "$repo_root"/terragrunt/azure/subscriptions/*/*/product/product.hcl \
  "$repo_root"/terragrunt/gcp/projects/*/*/product/product.hcl \
  "$repo_root"/terragrunt/oracle/tenancies/*/compartments/*/*/product/product.hcl; do
  if [[ -f $config ]]; then product_configs+=("$config"); fi
done

if ! "$product_name_supplied" && [[ ${#product_configs[@]} -gt 0 ]]; then
  [[ -t 0 ]] || fail "Pass --product-name pied-piper when running non-interactively."
  IFS= read -r -p 'Product name (e.g. pied-piper): ' product_name || fail "No product name supplied."
  product_name_supplied=true
fi
if "$product_name_supplied"; then
  [[ $product_name =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || fail "Product names must contain lowercase letters, numbers and hyphens between words, with no whitespace."
  [[ ${#product_name} -le 255 ]] || fail "Product names must fit within a 255-character directory name."
  case "$product_name" in
    con|prn|aux|nul|com[1-9]|lpt[1-9]) fail "'$product_name' is a reserved Windows directory name." ;;
  esac
fi

if [[ ${#product_configs[@]} -gt 0 ]]; then
  for config in "${product_configs[@]}"; do
    grep -Eq "^[[:blank:]]*product_name[[:blank:]]*=[[:blank:]]*\"(product|$product_name)\"[[:space:]]*$" "$config" || fail "Expected product_name = \"product\" or \"$product_name\" in $config."
    target="${config%/product/product.hcl}/$product_name"
    if [[ $product_name != product && ( -e $target || -L $target ) ]]; then
      fail "Directory already exists: $target. No products were changed."
    fi
  done
elif "$product_name_supplied"; then
  configured=false
  for config in \
    "$repo_root"/terragrunt/aws/accounts/*/*/"$product_name"/product.hcl \
    "$repo_root"/terragrunt/azure/subscriptions/*/*/"$product_name"/product.hcl \
    "$repo_root"/terragrunt/gcp/projects/*/*/"$product_name"/product.hcl \
    "$repo_root"/terragrunt/oracle/tenancies/*/compartments/*/*/"$product_name"/product.hcl; do
    if [[ -f $config ]] && grep -Eq "^[[:blank:]]*product_name[[:blank:]]*=[[:blank:]]*\"$product_name\"[[:space:]]*$" "$config"; then configured=true; fi
  done
  "$configured" || fail "No product template folders remain. This setup step cannot rename an existing product."
fi

configure_product() {
  if [[ ${#product_configs[@]} -eq 0 || $product_name == product ]]; then
    echo 'Product naming is already configured; keeping existing names.'
    return
  fi
  local file original updated config relative old_path match replacement count=0
  local product_pattern=$'(^|\n)[[:blank:]]*product_name[[:blank:]]*=[[:blank:]]*"product"'
  while IFS= read -r -d '' file; do
    IFS= read -r -d '' original < "$file" || true
    updated=$original
    for config in "${product_configs[@]}"; do
      relative=${config%/product.hcl}
      relative=${relative#"$repo_root/terragrunt/"}
      old_path="/${relative#*/}/"
      updated=${updated//"$old_path"/"${old_path%product/}$product_name/"}
      if [[ $file == "$config" && $updated =~ $product_pattern ]]; then
        match=${BASH_REMATCH[0]}
        replacement=${match/\"product\"/\"$product_name\"}
        updated=${updated/"$match"/"$replacement"}
      fi
    done
    if [[ $updated != "$original" ]]; then
      count=$((count + 1))
      if "$dry_run"; then echo "Update ${file#"$repo_root/"}"; else printf '%s' "$updated" > "$file"; fi
    fi
  done < <(find "$repo_root/terragrunt" -type d \( -name .terragrunt-cache -o -name .terraform \) -prune -o -type f -name '*.hcl' -print0)
  for config in "${product_configs[@]}"; do
    target="${config%/product/product.hcl}/$product_name"
    if "$dry_run"; then
      echo "Rename ${config%/product.hcl} -> $target"
    else
      mv -- "${config%/product.hcl}" "$target"
    fi
  done
  echo "Product '$product_name': ${#product_configs[@]} directories, $count HCL files."
}

check_compatibility() {
  local version major minor patch
  if command -v terraform >/dev/null 2>&1; then
    version=$(terraform --version)
    [[ $version =~ Terraform\ v([0-9]+)\.([0-9]+)\.([0-9]+) ]] || fail "Cannot read the Terraform version."
    major=${BASH_REMATCH[1]}; minor=${BASH_REMATCH[2]}; patch=${BASH_REMATCH[3]}
    if (( major != 1 || minor < 12 || (minor == 12 && patch < 2) )); then
      fail "This repo requires Terraform >= 1.12.2 and < 2.0. Upgrade your existing installation, then rerun."
    fi
  fi
  if command -v aws >/dev/null 2>&1; then
    version=$(aws --version)
    [[ $version == aws-cli/2.* ]] || fail "AWS CLI v2 is required. Upgrade your existing installation, then rerun."
  fi
}
check_compatibility

missing=false
for tool in terraform terragrunt aws gcloud az oci; do
  if ! command -v "$tool" >/dev/null 2>&1; then missing=true; fi
done

if "$missing"; then
  if [[ $EUID -eq 0 ]] && ! "$dry_run"; then
    fail "Run as your normal user, without sudo. Homebrew prompts for elevation when needed."
  fi

  brew_bin=$(command -v brew || true)
  if [[ -z $brew_bin ]]; then
    for candidate in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
      if [[ -x $candidate ]]; then brew_bin=$candidate; break; fi
    done
  fi

  if [[ -z $brew_bin ]]; then
    if [[ $(uname -s) == Linux ]]; then
      if command -v apt-get >/dev/null 2>&1; then
        run sudo apt-get update
        run sudo apt-get install -y build-essential procps curl file git ca-certificates
      elif command -v dnf >/dev/null 2>&1; then
        run sudo dnf install -y gcc gcc-c++ make procps-ng curl file git ca-certificates
      else
        fail "Install Homebrew and its build prerequisites for your distribution, then rerun: https://docs.brew.sh/Homebrew-on-Linux"
      fi
      brew_bin=/home/linuxbrew/.linuxbrew/bin/brew
    elif [[ $(uname -m) == arm64 ]]; then
      brew_bin=/opt/homebrew/bin/brew
    else
      brew_bin=/usr/local/bin/brew
    fi

    if "$dry_run"; then
      echo '+ Download and run https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh'
    else
      command -v curl >/dev/null 2>&1 || fail "Install curl, then rerun."
      installer_dir=$(mktemp -d)
      trap 'rm -rf "$installer_dir"' EXIT
      curl -fsSL --retry 3 https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh -o "$installer_dir/install.sh"
      /bin/bash "$installer_dir/install.sh"
    fi
  fi

  if ! command -v brew >/dev/null 2>&1; then
    shellenv_line="eval \"\$(\"$brew_bin\" shellenv)\""
    profile=""
    login_shell=${SHELL:-}
    case "${login_shell##*/}" in
      zsh) profile="${ZDOTDIR:-$HOME}/.zshrc" ;;
      bash)
        profile="$HOME/.bashrc"
        if [[ $(uname -s) == Darwin ]]; then
          profile="$HOME/.bash_profile"
          for candidate in "$HOME/.bash_profile" "$HOME/.bash_login" "$HOME/.profile"; do
            if [[ -f $candidate ]]; then profile=$candidate; break; fi
          done
        fi
        ;;
    esac
    if [[ -n $profile ]]; then
      if ! grep -Fqx "$shellenv_line" "$profile" 2>/dev/null; then
        if "$dry_run"; then
          printf '+ Add %s to %s\n' "$shellenv_line" "$profile"
        else
          printf '\n%s\n' "$shellenv_line" >> "$profile"
        fi
      fi
    else
      printf 'Add Homebrew to your shell PATH: %s shellenv\n' "$brew_bin"
    fi
  fi
  if ! "$dry_run"; then eval "$("$brew_bin" shellenv bash)"; fi

  run "$brew_bin" update
  export HOMEBREW_NO_AUTO_UPDATE=1
  install_tool() {
    local tool=$1
    shift
    if command -v "$tool" >/dev/null 2>&1; then
      echo "$tool is already installed; keeping it."
    else
      run "$brew_bin" install "$@"
    fi
  }
  install_tool terraform --formula hashicorp/tap/terraform
  install_tool terragrunt --formula terragrunt
  install_tool aws --formula awscli
  install_tool gcloud --cask gcloud-cli
  install_tool az --cask azure-cli
  install_tool oci --formula oci-cli
else
  echo 'All CLI tools are already installed; skipping installation.'
fi

if "$dry_run"; then configure_product; exit 0; fi
check_compatibility
for tool in terraform terragrunt aws gcloud az oci; do
  command -v "$tool" >/dev/null 2>&1 || fail "$tool is missing from PATH. Check the package manager output and rerun."
  version=$("$tool" --version)
  printf '%s: %s\n' "$tool" "${version%%$'\n'*}"
done
configure_product
echo 'Tools are ready. Open a new terminal to load PATH changes. Configure cloud authentication separately.'
