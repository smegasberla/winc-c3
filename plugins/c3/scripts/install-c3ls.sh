#!/bin/sh
# Installs the c3ls language server into a folder on PATH.
set -eu

VERSION="1.4.18"
REPO="https://github.com/c3lang/c3ls"

os="linux"
case "$(uname -s)" in
	Darwin) os="macos" ;;
	Linux) os="linux" ;;
	*)
		echo "c3ls: unsupported system $(uname -s). Build it from source instead: $REPO" >&2
		exit 1
		;;
esac

arch="x86_64"
case "$(uname -m)" in
	x86_64 | amd64) arch="x86_64" ;;
	arm64 | aarch64) arch="aarch64" ;;
	*)
		echo "c3ls: unsupported architecture $(uname -m). Build it from source instead: $REPO" >&2
		exit 1
		;;
esac

target="${C3LS_INSTALL_DIR:-}"
if [ -z "$target" ]; then
	if [ -d "$HOME/.local/bin" ]; then
		target="$HOME/.local/bin"
	else
		target="$HOME/.c3"
	fi
fi
mkdir -p "$target"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

url="$REPO/releases/download/v$VERSION/c3ls-$os-$arch.tar.gz"
echo "Downloading c3ls $VERSION for $os-$arch…"
if curl -fsSL "$url" -o "$tmp/c3ls.tar.gz" 2>/dev/null || wget -qO "$tmp/c3ls.tar.gz" "$url"; then
	tar -xzf "$tmp/c3ls.tar.gz" -C "$tmp"
	if [ ! -f "$tmp/c3ls" ]; then
		echo "c3ls: the archive did not contain c3ls" >&2
		exit 1
	fi
	install -m 755 "$tmp/c3ls" "$target/c3ls"
elif command -v c3c >/dev/null 2>&1 && command -v git >/dev/null 2>&1; then
	echo "Download failed, building c3ls from source with c3c…"
	git clone --depth 1 "$REPO" "$tmp/c3ls-src"
	(cd "$tmp/c3ls-src" && c3c build -O2)
	install -m 755 "$tmp/c3ls-src/build/c3ls" "$target/c3ls"
else
	echo "c3ls: download failed. Install it from $REPO, or install c3c and git to build it here." >&2
	exit 1
fi

if ! "$target/c3ls" --version >/dev/null 2>&1; then
	echo "c3ls: installed to $target/c3ls but it does not run." >&2
	exit 1
fi

echo "c3ls $VERSION installed to $target/c3ls"
case ":$PATH:" in
	*":$target:"*) echo "$target is on PATH. Restart Winc to use the language server." ;;
	*) echo "Add $target to PATH, then restart Winc to use the language server." ;;
esac
