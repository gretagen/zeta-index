#!/bin/sh
# fzf 0.74.4: mirror Arch's prepare (external link mode for the PIE
# build) and build, then package() by hand — the stock make flow only
# stages what `make` produces, not the man pages and keybindings.
set -e
sed -i 's/-w /-w -linkmode external /' Makefile
export CGO_LDFLAGS="${LDFLAGS:-}" CGO_CFLAGS="${CFLAGS:-}"
export CGO_CPPFLAGS="${CPPFLAGS:-}" CGO_CXXFLAGS="${CXXFLAGS:-}"
export GOFLAGS="-buildmode=pie -trimpath -mod=readonly -modcacherw"
# FZF_VERSION and FZF_REVISION must come from outside: the Makefile
# would otherwise run `git describe` / `git rev-parse`, which do not
# work in a release tarball. The revision is the commit v0.74.4's
# annotated tag points at.
make FZF_VERSION=0.74.4 FZF_REVISION=a140afeb4d733cad3c96a56bf6db7e26853b6757
make FZF_VERSION=0.74.4 FZF_REVISION=a140afeb4d733cad3c96a56bf6db7e26853b6757 bin/fzf

install -Dm755 bin/fzf "$DESTDIR/usr/bin/fzf"
install -Dm755 bin/fzf-tmux "$DESTDIR/usr/bin/fzf-tmux"
install -Dm644 man/man1/fzf.1 "$DESTDIR/usr/share/man/man1/fzf.1"
install -Dm644 man/man1/fzf-tmux.1 "$DESTDIR/usr/share/man/man1/fzf-tmux.1"
install -Dm644 LICENSE "$DESTDIR/usr/share/licenses/fzf/LICENSE"
mkdir -p "$DESTDIR/usr/share/fzf"
install -m644 shell/*.bash shell/*.zsh "$DESTDIR/usr/share/fzf/"
install -m755 bin/fzf-preview.sh "$DESTDIR/usr/share/fzf/fzf-preview.sh"
install -Dm644 shell/key-bindings.fish \
  "$DESTDIR/usr/share/fish/vendor_functions.d/fzf_key_bindings.fish"
install -Dm644 doc/fzf.txt "$DESTDIR/usr/share/vim/vimfiles/doc/fzf.txt"
install -Dm644 plugin/fzf.vim "$DESTDIR/usr/share/vim/vimfiles/plugin/fzf.vim"
