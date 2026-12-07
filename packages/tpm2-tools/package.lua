return {
  name    = "tpm2-tools",
  version = "5.8",
  summary = "Tools for the TPM 2.0 (Trusted Platform Module)",
  url     = "https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main/packages/tpm2-tools/tpm2-tools-5.8.tar.gz",
  sha256  = "497b12f349324ac77882cf1290f7b632c35cc8398b94c3ae8b781f9eac39ac4d",
  deps    = { "glibc", "tpm2-tss", "openssl", "curl", "efivar" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -x " .. p.install_root .. "/usr/bin/tpm2 && test -x " .. p.install_root .. "/usr/bin/tss2 && test -L " .. p.install_root .. "/usr/bin/tpm2_getrandom && test -L " .. p.install_root .. "/usr/bin/tpm2_quote && test -L " .. p.install_root .. "/usr/bin/tpm2_pcrread && test -L " .. p.install_root .. "/usr/bin/tpm2_createprimary && test -L " .. p.install_root .. "/usr/bin/tss2_getinfo && test -f " .. p.install_root .. "/usr/share/man/man1/tpm2.1 && test -f " .. p.install_root .. "/usr/share/man/man1/tpm2_getrandom.1 && test -f " .. p.install_root .. "/usr/share/man/man1/tss2_getinfo.1 && test -f " .. p.install_root .. "/usr/share/bash-completion/completions/tpm2_completion.bash && " .. p.install_root .. "/usr/bin/tpm2 --help=no-man 2>&1 | grep -q '^getrandom$'")
  end,
}
