{
  inputs,
  pkgs,
  system,
  ...
}:
let
  gitHooks = inputs.self.checks.${system}.git-hooks;
in
pkgs.mkShell {
  packages = gitHooks.enabledPackages;

  inherit (gitHooks) shellHook;
}
