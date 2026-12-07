{
  config,
  ...
}:
let
  # This flake is used from its checkout at ~/nixconfig, so out-of-store
  # symlinks can point into it. Flake-relative paths would resolve to a
  # read-only Nix store copy instead of the working tree.
  repoDir = "${config.home.homeDirectory}/nixconfig";
in
{
  # Out-of-store symlinks: editing the repo files applies immediately through
  # OmniWM's live reload. OmniWM's GUI replaces the symlink with a regular
  # file when it writes settings; force = true re-links the declarative copy
  # on the next switch. If a GUI rewrite drops the comments, do not commit
  # the stripped file: diff against this repo copy and restore them.
  xdg.configFile."omniwm/settings.luau" = {
    source = config.lib.file.mkOutOfStoreSymlink "${repoDir}/modules/omniwm/config/settings.luau";
    force = true;
  };

  # OmniShell bar overrides for the Default style. Only keys that differ from
  # the style's own shell.luau / built-in defaults are listed.
  xdg.configFile."omniwm/shell/shell.luau" = {
    source = config.lib.file.mkOutOfStoreSymlink "${repoDir}/modules/omniwm/config/shell/shell.luau";
    force = true;
  };

  # Preserves the pre-migration bar palette (wallpaper.toml [dark]).
  xdg.configFile."omniwm/shell/themes/bar.luau" = {
    source = config.lib.file.mkOutOfStoreSymlink "${repoDir}/modules/omniwm/config/shell/themes/bar.luau";
    force = true;
  };
}
