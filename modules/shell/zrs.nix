{ ... }:
{
  programs.zrs-zsh = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      abbreviations = [
        {
          keyword = "gs";
          expand = "git status --short --branch";
        }
        {
          keyword = "ga";
          expand = "git commit --amend --no-edit";
        }
        {
          keyword = "gls";
          expand = "git ls-files";
        }
        {
          keyword = "cpwd";
          expand = "pwd | pbcopy";
        }
        {
          keyword = "pv";
          expand = "pnpm version '{{patch}}' -m 'chore(release): bump version to v%s'";
        }
        {
          keyword = "gcm";
          expand = "generate-commit-message";
        }
      ];
    };
  };
}
