{ ... }:
{
  homebrew = {
    enable = true;
    enableZshIntegration = false;

    onActivation = {
      autoUpdate = true;
      upgrade = false;
      cleanup = "zap";
    };

    caskArgs = {
      appdir = "/Applications";
    };

    taps = [ "stablyai/orca" ];

    brews = [
      "duti"
      "node"
      "python@3.14"
    ];

    casks = [
      "android-commandlinetools"
      "azookey"
      "discord"
      "finetune"
      "ghostty@tip"
      "google-chrome"
      "lm-studio"
      "macpacker"
      "omniwm"
      "orbstack"
      "stablyai/orca/orca"
      "reqable"
      "slack"
    ];
  };
}
