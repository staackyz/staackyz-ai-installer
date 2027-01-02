#!/bin/sh
# Installs Staackyz AI for the terminal, in Linux and Mac. It only touches the folder of who runs it.
set -eu

VERSION=0.3.57
URL=https://github.com/staackyz/staackyz-ai-installer/releases/download/v0.3.57/staackyz-terminal.tar.gz
SHA256=c547c1c94f7c69fb232962f5bc3066a14b23e873f8549eb9c9acee286f7fcd0c
NODE=v24.24.0

house=${XDG_DATA_HOME:-$HOME/.local/share}/staackyz
programs=$HOME/.local/bin

say() { printf '%s\n' "$1"; }
stop() {
  printf '\n%s\n' "$1" >&2
  exit 1
}
has() { command -v "$1" >/dev/null 2>&1; }

bring() {
  if has curl; then
    curl -fsSL --retry 3 -o "$2" "$1"
  elif has wget; then
    wget -q -O "$2" "$1"
  else
    stop 'Falta o curl ou o wget para baixar.'
  fi
}
hash_of() {
  if has sha256sum; then
    sha256sum "$1" | cut -d ' ' -f 1
  elif has shasum; then
    shasum -a 256 "$1" | cut -d ' ' -f 1
  else
    stop 'Falta o sha256sum para conferir o que foi baixado.'
  fi
}
bring_safely() {
  bring "$1" "$2" || stop 'O download falhou. Confira a internet e tente de novo.'
  [ "$(hash_of "$2")" = "$3" ] || stop 'O arquivo não chegou como deveria, então nada foi instalado.'
}

case $(uname -s) in
  Linux) system=linux ;;
  Darwin) system=darwin ;;
  *) stop 'O terminal funciona em Linux e Mac. No Windows, use o app ou o WSL.' ;;
esac
case $(uname -m) in
  x86_64 | amd64) machine=x64 ;;
  arm64 | aarch64) machine=arm64 ;;
  *) stop "Este processador, $(uname -m), ainda não é atendido." ;;
esac
case $system-$machine in
  linux-x64) node_hash=dde10a3a9dc4b3a942ecd0aef322dd9ed3ad869eebe7988cfba8101efd6ea937 ;;
  linux-arm64) node_hash=b6f6681e3560e4d61ffbcd6686e25640624276f4b6b28015647bbeee0fb9a5a8 ;;
  darwin-x64) node_hash=584e8ea7a28ae61bd74d550c23883026b6febf7c0def35588a0ff62128875272 ;;
  darwin-arm64) node_hash=a729e07b7a04780eaf657544ab0a6d6c25a64a06f835cbc4caf50d9fe4126e14 ;;
esac
has tar || stop 'Falta o tar para abrir o que foi baixado.'

mkdir -p "$house/versions" "$programs"
work=$(mktemp -d "$house/.work-XXXXXX")
trap 'rm -rf "$work"' EXIT
trap 'exit 1' INT TERM HUP

# Its own Node, so nothing of the system changes and no other program is affected
opens() { [ -x "$1" ] && [ "$("$1" --version 2>/dev/null)" = "$NODE" ]; }
if ! opens "$house/node/bin/node"; then
  say 'Baixando o Node que ele usa'
  name=node-$NODE-$system-$machine
  bring_safely "https://nodejs.org/dist/$NODE/$name.tar.gz" "$work/node.tar.gz" "$node_hash"
  tar -xzf "$work/node.tar.gz" -C "$work" "$name/bin/node"
  if opens "$work/$name/bin/node"; then
    mkdir -p "$house/node/bin"
    mv -f "$work/$name/bin/node" "$house/node/bin/node"
  else
    # Alpine and others have another base, where only the Node of the system opens
    has node && node -e 'process.exit(Number(process.versions.node.split(".")[0]) < 24)' ||
      stop 'O Node oficial não abre neste sistema. Instale o Node 24 ou mais novo pelo gerenciador de pacotes e rode de novo.'
  fi
fi

say "Baixando o Staackyz AI $VERSION"
bring_safely "$URL" "$work/staackyz.tar.gz" "$SHA256"
mkdir "$work/new"
tar -xzf "$work/staackyz.tar.gz" -C "$work/new"
rm -rf "$house/versions/$VERSION"
mv "$work/new" "$house/versions/$VERSION"
[ "$("$house/versions/$VERSION/bin/staackyz" --version)" = "$VERSION" ] ||
  stop 'O programa não abriu neste computador.'
rm -f "$house/current"
ln -s "versions/$VERSION" "$house/current"
ln -sf "$house/current/bin/staackyz" "$programs/staackyz"

say ''
say "Pronto. O Staackyz AI $VERSION está instalado."
case :$PATH: in
  *:"$programs":*) say 'Entre na pasta do seu projeto e escreva: staackyz' ;;
  *)
    case ${SHELL:-} in
      */zsh) profile=$HOME/.zshrc ;;
      */bash) profile=$HOME/.bashrc ;;
      *) profile=$HOME/.profile ;;
    esac
    # shellcheck disable=SC2016
    line='export PATH="$HOME/.local/bin:$PATH"'
    grep -qsF "$line" "$profile" || printf '\n# Staackyz AI\n%s\n' "$line" >>"$profile"
    say "Coloquei ~/.local/bin no PATH, em $profile. Abra outro terminal, ou rode:"
    say ''
    say "  $line"
    say ''
    say 'Depois entre na pasta do seu projeto e escreva: staackyz'
    ;;
esac
