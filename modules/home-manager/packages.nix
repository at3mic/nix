{ inputs, ... }:
{
  flake.modules.homeManager.at3mic = { pkgs, ... }: {
    home.packages = [
      inputs.at3mic.packages.${pkgs.system}.sklauncher4
      inputs.helium.packages.${pkgs.system}.default
      inputs.llm-agents.packages.${pkgs.system}.opencode2
      pkgs.ayugram-desktop
      pkgs.equibop
      pkgs.vscode
      pkgs.protonup-qt
      (with pkgs.dotnetCorePackages; combinePackages [
        sdk_8_0
        aspnetcore_10_0
      ])
      (pkgs.steam.override {
        extraEnv.STEAM_EXTRA_COMPAT_TOOLS_PATHS =
          "${inputs.powerofthe69.packages.${pkgs.system}.proton-cachyos-x86_64-v3.steamcompattool}";
      })
    ];
  };
}
