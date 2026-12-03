{
  inputs,
  lib,
  stdenv,
  buildPackages,
  rustPlatform,
  installShellFiles,
  nushell,
}:
(import "${inputs.inshellah}/package.nix" {inherit lib stdenv buildPackages rustPlatform installShellFiles nushell;}).overrideAttrs {
  postInstall = ''
    installShellCompletion --cmd inshellah \
      --nushell ${inputs.inshellah}/inshellah-completer.nu
  '';
}
